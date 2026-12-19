"""Index BIS instruments and compare published product, transition and import tables."""

import argparse
from collections import Counter
import csv
from datetime import date, datetime, timedelta
import hashlib
import html
from pathlib import Path
import re

from scan_civil_aviation_transition import index_units
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, inventory
from scan_telecom_authorisation import SCOPES, flattened


APRIL = "appliances-qco-2026.pdf"
DECEMBER = "december-gazette-2026.pdf"
TRANSITION = "transition-order-2026.pdf"
CONFORMITY = "conformity-amendment-2026.pdf"
IMPORT = "qco-import-exemption-2026.pdf"
REGISTER = "bis-scheme-one-current.html"
NUMBERED = {
    APRIL: ("April appliance clause", 6, 8, 4),
    DECEMBER: ("December appliance clause", 9, 14, 5),
    TRANSITION: ("transition clause", 4, 5, 7),
    CONFORMITY: ("conformity amending clause", 38, 40, 13),
    "bis-rules-amendment-2026.pdf": ("BIS rule amending clause", 2, 2, 2),
}
SUBJECT = re.compile(
    r"\bBureau\s+of\s+Indian\s+Standards\b|\bQuality\s+Control\s+(?:Amendment\s+)?Orders?\b"
    r"|\bConformity\s+Assessment\s+Regulations\b",
    re.I,
)
TABLE_ITEM = re.compile(r"(?<![\d.])(\d{1,3})\.(?=\s+|$)")
FORM = re.compile(r"^Form\s*[-–]\s*([IVX]+(?:\s+[ABC])?)$", re.I)
TRANSITION_ROW = re.compile(r"(\d{1,2})\.\s+(.+?)\s+(\d\d\.\d\d\.\d{4})\s+(\d\d\.\d\d\.\d{4})")
ENGLISH_DATE = r"\d{1,2}(?:st|nd|rd|th)?\s+[A-Za-z]+,?\s+\d{4}"
IMPORT_ROW = re.compile(rf"(\d{{1,2}})\.\s+(.+?)\s+({ENGLISH_DATE})\s+({ENGLISH_DATE})")
ANCHORS = {
    DECEMBER: (
        (9, "December supersession", r"in supersession of the Safety of Household, Commercial and Similar Electrical Appliances \(Quality Control\) Order, 2026"),
        (9, "December listed-products scope", r"It shall apply only to Goods or articles specified in column \(2\)"),
        (9, "December conformity timing", r"shall conform to the corresponding Indian Standard from the date specified in columns \(6\) and \(7\)"),
        (10, "blanket appliance table description", r"All electrical appliance intended for household, commercial or similar application"),
        (10, "enterprise implementation dates", r"1st January, 2027 1st April, 2027"),
        (14, "new product example", r"120\. Yogurt Maker"),
    ),
    TRANSITION: (
        (4, "transition scope tied to named orders", r"goods or articles covered under the Quality Control Orders specified in"),
        (5, "compliance history", r"continuous period of three years without any default"),
        (5, "application window", r"within twenty-four months from the date of commencement"),
        (6, "appliance row issue and implementation dates", r"20\.09\.2024 01\.10\.2026"),
    ),
    CONFORMITY: (
        (38, "due date location", r"before the due date as specified in the applicable scheme"),
        (41, "new initial Scheme I maximum", r"The licence to use Standard Mark shall be granted initially upto five years"),
        (44, "Scheme II annual timing", r"The requisite fee shall be paid in advance on an annual basis before the due date"),
        (44, "Scheme II renewal application timing", r"before three months of its expiration"),
        (70, "initial Scheme VII maximum", r"The certificate of conformity shall be granted initially upto five years"),
        (71, "Scheme IX English automatic suspension", r"licence shall stand suspended due to non-payment of annual fees"),
    ),
    "conformity-corrigendum-2026.pdf": (
        (1, "Hindi Scheme VII correction", r"VII के पैरा 8"),
        (1, "Hindi Scheme IX correction", r"IX के पैरा 8"),
        (2, "English Scheme IV correction", r"paragraph 8 in Scheme-IV in Schedule-II"),
    ),
    "standards-formulation-manual-2022.pdf": (
        (40, "manual provisional standard decision", r"The Sectional Committee shall decide the period of validity"),
        (40, "manual first extension", r"The period of validity may be extended by not more than two years"),
    ),
    "bis-rules-base.pdf": (
        (45, "provisional standard marking", r"The provisional Indian Standard shall not be used for Standard Mark"),
    ),
    "bis-rules-amendment-2026.pdf": (
        (2, "Bureau decides on recommendation", r"as may be determined by the Bureau on the recommendations of the sectional committee"),
        (2, "approval for further extension", r"with the prior approval of the Central Government"),
    ),
    "hallmarking-amendment-2026.pdf": (
        (3, "new gold charge", r"Rs\. 75/- per article"),
        (3, "continuing consignment minimum", r"minimum fee for a consignment as Rs\. 200"),
    ),
    "hallmarking-general-faq.html": (
        (None, "former gold charge", r"Rs\. 45/- per article"),
    ),
    "product-certification-faq.html": (
        (None, "domestic Scheme I FAQ maximum", r"Scheme-I may be granted initially upto two years"),
    ),
    "foreign-certification-faq.html": (
        (None, "foreign Scheme I FAQ maximum", r"Scheme-I may be granted initially upto two years"),
    ),
    IMPORT: (
        (1, "import exemption publication", r"CG-DL-E-13022026-270117"),
        (3, "operative shipping document", r"Bill of Landing having shipped"),
        (4, "older water-heating title", r"Electrical Appliances for Domestic Water Heating \(Quality Control\) Order, 2023"),
        (4, "supporting document name", r"a copy of the Bill of Lading and Bill of Entry"),
    ),
    "water-heating-qco-2025.pdf": (
        (3, "water-heating replacement", r"in supersession of the Electrical Appliance for domestic water heating \(Quality Control\) Order, 2023"),
        (3, "new water-heating title", r"Electrical Appliances for domestic water heating \(Quality Control\) Order, 2025"),
    ),
    "machinery-otr-withdrawal-2026.pdf": (
        (1, "machinery rescission", r"Machinery and Electrical Equipment Safety \(Omnibus Technical Regulation\) Order, 2024, with immediate effect"),
    ),
}


def requested_pages(specification):
    for window in specification.split(","):
        start, _, end = window.partition("-")
        yield from range(int(start), int(end or start) + 1)


def appliance_products(pages):
    exclusions = {}
    scope = flattened(pages[9])
    for paragraph, condition in (("iii", "one-year product exemption"), ("iv", "one-year medical-device exemption")):
        match = re.search(rf"\({paragraph}\) to .*?serial numbers ((?:\d+[, ]+)*(?:and )?\d+) of the Table below", scope)
        if not match:
            raise ValueError(f"Missing appliance exemption in clause 3({paragraph})")
        for item in re.findall(r"\d+", match[1]):
            exclusions[int(item)] = condition
    expected = 1
    result = []
    for page in range(10, 15):
        for match in TABLE_ITEM.finditer(pages[page]):
            if expected <= 120 and int(match[1]) == expected:
                result.append((expected, page, exclusions.get(expected, "")))
                expected += 1
    if expected != 121 or len(exclusions) != 13 or not set(exclusions) <= set(range(1, 121)):
        raise ValueError("Unexpected December appliance table or exemption count")
    return result


def transition_table(pages):
    text = flattened(pages[5].rsplit("SCHEDULE", 1)[1] + "\n" + pages[6].split("\n", 1)[1])
    rows = [(int(row), title, issued, starts) for row, title, issued, starts in TRANSITION_ROW.findall(text)]
    if [row[0] for row in rows] != list(range(1, 11)):
        raise ValueError("Unexpected Transition Facilitation schedule")
    return rows


def import_windows(pages):
    text = pages[3].split("(1) (2) (3) (4)", 1)[1] + "\n" + pages[4].split("\n", 1)[1]
    rows = []
    published = date(2026, 2, 13)
    for number, title, notified, implementation in IMPORT_ROW.findall(flattened(text)):
        raw_date = re.sub(r"(?<=\d)(?:st|nd|rd|th)", "", implementation).replace(",", "")
        begins = datetime.strptime(raw_date, "%d %B %Y").date()
        end = begins + timedelta(days=180)
        rows.append((int(number), title, notified, begins.isoformat(), end.isoformat(), end < published))
    if [row[0] for row in rows] != list(range(1, 27)):
        raise ValueError(f"Unexpected import exemption table: recovered {len(rows)} rows")
    return rows


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        sources = list(csv.DictReader(stream))
    coverage, headings, anchors = [], [], []
    appliances, transitions, imports = [], [], []
    for record in sources:
        name = record["document"]
        path = documents / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected source bytes: {name}")
        if path.suffix == ".pdf":
            pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
            selection = {number: pages[number] for number in requested_pages(record["pdf_pages"])}
            if name in NUMBERED:
                kind, start, end, count = NUMBERED[name]
                items, _ = index_units(name, selection, kind, start, end, count)
                headings.extend(items)
            if name == DECEMBER:
                appliances.extend(appliance_products(selection))
            if name == TRANSITION:
                transitions.extend(transition_table(selection))
            if name == IMPORT:
                imports.extend(import_windows(selection))
            if name == CONFORMITY:
                for number in range(45, 70):
                    for line_number, body in enumerate(selection[number].splitlines(), 1):
                        if match := FORM.fullmatch(body.strip()):
                            headings.append((name, "Scheme II form", match[1], number, line_number))
            searchable = sum(bool(re.search(r"\b[A-Za-z]{3,}\b", page)) for page in selection.values())
            coverage.append((name, len(pages), record["pdf_pages"], len(selection), searchable))
            source_text = {number: flattened(content) for number, content in selection.items()}
        else:
            raw = path.read_text(encoding="utf-8", errors="replace")
            if name == REGISTER:
                start = raw.index("607.")
                end = raw.index("608.", start)
                raw = raw[start:end]
            source_text = {None: flattened(html.unescape(re.sub(r"<[^>]+>", " ", raw)))}
            if name == REGISTER:
                entry = source_text[None]
                if "S.O. 1739" not in entry or "6560(E)" in entry or "Yogurt Maker" in entry:
                    raise ValueError("The appliance register no longer matches the captured older entry")
                anchors.append((name, None, "Scheme I entry 607 appliance locator", "S.O. 1739"))
        for page, label, pattern in ANCHORS.get(name, ()):
            match = re.search(pattern, source_text[page], re.I)
            if not match:
                raise ValueError(f"Missing source wording in {name}, page {page}: {label}")
            anchors.append((name, page, label, match[0]))

    scopes = Counter()
    mentions = []
    for group, path, body in inventory(corpus, SCOPES):
        scopes[group] += 1
        if matches := SUBJECT.findall(body):
            published = DATE.search(body.split("\n---\n", 1)[0])
            mentions.append((group, path, published[1] if published else "", len(matches)))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "numbered-index.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "text-checks.csv", ("document", "pdf_page", "subject", "matched_text"), anchors)
    write_csv(output / "appliance-schedule.csv", ("item", "pdf_page", "temporary_exemption"), appliances)
    write_csv(output / "transition-schedule.csv", ("item", "order_title", "stated_issue_date", "implementation_date"), transitions)
    write_csv(output / "import-windows.csv", ("item", "order_title", "stated_notification_date",
              "implementation_date", "entry_cutoff", "cutoff_precedes_publication"), imports)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(group, scopes[group]) for group, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
