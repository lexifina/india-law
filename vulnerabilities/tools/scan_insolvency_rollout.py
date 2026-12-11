"""Index the 2026 IBC amendment, appointment order and reissued filing forms."""

import argparse
from collections import Counter
import csv
import hashlib
from pathlib import Path
import re

from scan_civil_aviation_transition import index_units
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, excerpt, inventory
from scan_telecom_authorisation import SCOPES, flattened, numbered_units


ACT = "amendment-2026.pdf"
NOTICE = "commencement-2026.pdf"
FORMS = {
    "forms-cirp.pdf": (3, set("A AA AB AC B C CA D E F FA G GA H".split())),
    "forms-ppirp.pdf": (3, {f"P{number}" for number in range(1, 15)}),
    "forms-liq.pdf": (3, set("AA B C G H I J".split())),
    "forms-vl.pdf": (3, set("ABCDEFGHIJ")),
    "forms-iirp.pdf": (2, set("ABC")),
    "forms-birp.pdf": (2, set("AB")),
}
FORM = re.compile(r"^\s*(?:(?:\d+\.\s*)+)?FORM[ -]+([A-Z]{1,3}\d*)(?=\s*(?:\[|\(|$))", re.I)
FORM_REF = re.compile(r"\b(?:in|use|under|as set out in)\s+Form[ -]+([A-Z]{1,3}\d*)\b", re.I)
SUBJECT = re.compile(r"\bInsolvency\s+and\s+Bankruptcy\s+Code\s*,?\s*2016\b"
                     r"|\bInsolvency\s+and\s+Bankruptcy\s+Code\s*\(Amendment\)\s*Act\s*,?\s*2026\b", re.I)
TARGETS = {
    "fund": re.compile(r"\b(?:section\s+224\b|Insolvency and Bankruptcy Fund)", re.I),
    "fast track": re.compile(r"\b(?:Chapter IV of Part II|section\s+5[5-8]\b|fast[- ]track corporate insolvency)", re.I),
    "liquidation appeal": re.compile(r"\b(?:appeal.{0,100}under section 42\b|section 42\b.{0,100}appeal)", re.I),
    "pre-pack filing": re.compile(r"\bsection 54C\s*\(3\)\s*\([a-c]\)", re.I),
    "information requirement": re.compile(r"\bclause \(e\) of sub-section \(3\) of section 9\b", re.I),
}
AMENDMENT_TARGET = re.compile(r"\b(?:sections?\s+[0-9]+[A-Z]*(?: to [0-9]+)?|(?:Part II, )?Chapter [IVX-]+(?: of Part II)?)", re.I)
ROMAN = "i ii iii iv v vi vii viii ix x xi xii xiii xiv xv xvi xvii xviii xix xx xxi xxii xxiii xxiv xxv xxvi".split()


def appointment_register(pages, headings):
    body = pages[2].split("S.O. 2625(E)", 1)[1]
    if "26th day of May, 2026" not in flattened(body):
        raise ValueError("Appointment date not found in S.O. 2625(E)")
    operative = body.split("namely:", 1)[1].split("[F.", 1)[0]
    items = re.split(r"(?m)^\d{1,2}\.\s+", operative)[1:]
    if len(items) != 14:
        raise ValueError("The May appointment does not contain 14 numbered items")
    whole = set()
    for item in items:
        if re.match(r"sections? ", item):
            for start, end in re.findall(r"(\d+)(?: to (\d+))?", item):
                whole.update(range(int(start), int(end or start) + 1))
    partial = {
        34: {"(a)(i)": False, "(a)(ii)": False, "(a)(iii)": True, "(b)": True},
        69: {"(a)": True, **{f"(b)({part})": False for part in ROMAN[:5]}},
        70: {"(a)": True, **{f"(b)({part})": part != "xx" for part in ROMAN}},
    }
    for key in ("sub-clause (iii) of clause (a) and clause (b) of section 34",
                "clause (a) of section 69", "clause (a) of section 70",
                "sub-clause (i) to sub-clause (xxvi) of clause (b) of section 70",
                "Except sub-clause (xx) of clause (b)"):
        if key not in flattened(operative):
            raise ValueError(f"Missing partial appointment text: {key}")
    for _, _, label, page, _ in headings:
        section = int(label)
        for subunit, appointed in partial.get(section, {"": section in whole}).items():
            date = "2026-05-26" if appointed else ""
            status = "commencement machinery" if section == 1 else "appointed" if appointed else "no appointment located"
            yield label + subunit, page, date, status


def index_forms(papers):
    labels, links = [], []
    for name, (first, expected) in FORMS.items():
        headings = []
        for page, body in papers[name].items():
            if page < first:
                continue
            for line, text in enumerate(body.splitlines(), 1):
                match = FORM.match(text)
                if match and match[1].upper() in expected:
                    headings.append((name, "form", match[1].upper(), page, line))
        if Counter(row[2] for row in headings) != Counter(expected):
            raise ValueError(f"Unresolved heading layout in {name}: {headings}")
        labels.extend(headings)
        for label, page, lines in numbered_units(papers[name], headings):
            body = flattened(lines)
            for match in FORM_REF.finditer(body):
                target = match[1].upper()
                # Ignore ordinary prose such as “in form of”.
                if len(target) <= 2 and not match[1].isupper() and target not in expected:
                    continue
                links.append((name, label, page, target, target in expected, excerpt(body, match.start(), match.end())))
    return labels, links


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        sources = list(csv.DictReader(stream))
    papers, coverage = {}, []
    for source in sources:
        name = source["document"]
        path = documents / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != source["sha256"]:
            raise ValueError(f"Unexpected PDF bytes: {name}")
        pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
        first, last = int(source["first_page"]), int(source["last_page"])
        selected = {page: pages[page] for page in range(first, last + 1)}
        papers[name] = selected
        coverage.append((name, len(pages), first, last, sum(bool(body.strip()) for body in selected.values())))

    headings, _ = index_units(ACT, papers[ACT], "amendment section", 1, 37, 72)
    targets = []
    heading_pages = {row[2]: row[3] for row in headings}
    for label, page, body in numbered_units(papers[ACT], headings):
        if page == heading_pages[label]:
            citation = AMENDMENT_TARGET.search(flattened(body)[:138])
            targets.append((label, page, citation[0] if citation else ""))
    appointments = list(appointment_register(papers[NOTICE], headings))
    form_labels, form_links = index_forms(papers)

    # Gazette and consolidation hits include footnotes and provisions of other Acts.
    residue = []
    for name, pages in papers.items():
        for page, lines in pages.items():
            body = flattened(lines)
            for topic, pattern in TARGETS.items():
                for match in pattern.finditer(body):
                    residue.append((name, page, topic, match[0], excerpt(body, match.start(), match.end())))

    scope = dict.fromkeys((name for name, _ in SCOPES), 0)
    contacts = []
    for category, source, text in inventory(corpus, SCOPES):
        scope[category] += 1
        if matches := list(SUBJECT.finditer(text)):
            date = DATE.search(text.split("\n---\n", 1)[0])
            first = matches[0]
            contacts.append((category, source, date[1] if date else "", len(matches), excerpt(text, first.start(), first.end())))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "amendment-index.csv", ("amendment_section", "pdf_page", "first_target_mentioned"), targets)
    write_csv(output / "commencement.csv", ("amendment_provision", "pdf_page", "appointed_date", "status"), appointments)
    write_csv(output / "form-index.csv", ("document", "kind", "label", "pdf_page", "line"), form_labels)
    write_csv(output / "form-addresses.csv", ("document", "citing_form", "pdf_page", "target_form", "in_same_package", "context"), form_links)
    write_csv(output / "dependency-candidates.csv", ("document", "pdf_page", "topic", "printed_address", "context"), residue)
    write_csv(output / "pdf-coverage.csv", ("document", "pdf_pages", "first_page", "last_page", "pages_with_extracted_text"), coverage)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), scope.items())
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions", "first_context"), contacts)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(argument, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
