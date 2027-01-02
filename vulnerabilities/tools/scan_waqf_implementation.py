"""Index the Waqf amendment and Central rules and screen selected legacy references."""

import argparse
from collections import Counter
import csv
import hashlib
import html
from pathlib import Path
import re

from scan_civil_aviation_transition import index_units
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, inventory
from scan_telecom_authorisation import SCOPES, flattened


AMENDMENT = "waqf-amendment-2025.pdf"
RULES = "umeed-rules-2025.pdf"
CURRENT_ACT = "waqf-current-act.pdf"
OLD_ACT = "waqf-act-before-2025.pdf"
UTTARAKHAND = "uttarakhand-waqf-rules-2017.pdf"
SUBJECT = re.compile(
    r"\b(?:the\s+)?(?:Mussalman\s+)?(?:Waqf|Wakf)\s+(?:(?:\(\s*Amendment\s*\)|"
    r"\(\s*Repeal\s*\))\s+)?(?:Act|Rules|Board|Tribunal)\b"
    r"|\bUnified\s+Waqf\s+Management\b|\bUMEED\s+(?:Central\s+)?Portal\b",
    re.I,
)
REMOVED_SECTIONS = {"20A", "40", "104", "108", "108A"}
REMOVED_SUBSECTIONS = {("4", "1A"), ("4", "2"), ("4", "3"), ("4", "6"),
                       ("14", "8"), ("33", "6"), ("52A", "2"), ("52A", "4")}
LEGACY_REFERENCE = re.compile(
    r"(?:\bsub[- ]section\s*\(\s*(\d{1,2}[A-Z]?)\s*\)\s+of\s+)?\bsection\s+(\d{1,3}[A-Z]?)\b",
    re.I,
)
FORM = re.compile(r"^FORM (\d+)$")
SCHEDULE = re.compile(r"^THE (FIRST|SECOND) SCHEDULE$")
ANCHORS = {
    "commencement-2025.pdf": (
        (1, "amendment commencement", r"appoints the 8th day of April, 2025"),
    ),
    "pib-upload-cutoff.html": (
        (None, "existing-waqf portal closure", r"officially closed for uploads on 6 December 2025"),
    ),
    "pib-march-parliament.html": (
        (None, "Ministry deadline trigger", r"from the launch of the UMEED Central Portal on 06\.06\.2025"),
    ),
    "lok-sabha-march-2026.pdf": (
        (1, "existing-waqf module", r"Uploading of details of existing waqf 06\.06\.2025"),
        (1, "new registration module", r"Collector Module \(new waqf registration module\) 04\.07\.2025"),
        (1, "survey module", r"Survey Module 30\.01\.2026"),
    ),
    AMENDMENT: (
        (3, "section 3B legacy filing trigger", r"within a period of six months from such commencement"),
        (4, "section 4 report removal", r"sub-sections \(1A\), \(2\) and \(3\) shall be omitted"),
        (8, "section 20A omission", r"Section 20A of the principal Act shall be omitted"),
        (8, "Chief Executive Officer rank", r"not below the rank of Joint Secretary to the State Government"),
        (9, "section 40 omission", r"Section 40 of the principal Act shall be omitted"),
        (12, "section 67 replacement", r"within ninety days from the date of the order, appeal to the Tribunal"),
        (13, "section 83 replacement", r"of ninety days from the date of receipt of the order of the Tribunal"),
    ),
    RULES: (
        (18, "grievance decision cross-reference", r"decision of the Joint Secretary under Sub-Rule \(3\)"),
        (19, "Rule 6 legacy scope", r"a waqf, existing on or before the date of commencement"),
        (21, "Rule 10 property photograph", r"demarcation and area of waqf property and photograph of the property"),
        (22, "Rule 10 annual audit", r"audited statement of income and expenditure"),
        (22, "Rule 11 register succession", r"rule of succession to the office of mutawalli"),
        (22, "Rule 12 accounts deadline", r"on or before the 1st October"),
        (23, "Rule 14 audit order notice", r"order made under sub-section \(2\) of section 48"),
        (23, "Rule 15 contribution cap", r"section 72 of the Act shall be one crore rupees"),
        (28, "Form 4 area item", r"19\. The demarcation and area of waqf property;\s*20\."),
    ),
    CURRENT_ACT: (
        (11, "consolidated survey proviso", r"previous survey was submitted under sub-section \(3\)"),
        (25, "section 37 register succession", r"rule of succession to the office of mutawalli"),
        (28, "section 46 accounts deadline", r"Before the \d?\[?1st day of \d?\[?October"),
        (28, "section 47 audit sample", r"accounts of two per cent\. of such"),
        (29, "section 48 review trigger", r"within thirty days of the receipt by him of the order"),
        (34, "section 61 accounts penalty", r"provide statement of accounts under section 46"),
        (35, "section 62 subject", r"62\. Mutawalli not to spend any money belonging to"),
        (37, "consolidated old appeal time", r"within sixty days from the date of the order, appeal to the Tribunal"),
        (39, "amended contribution rate", r"five per cent\. subject to a maximum amount"),
        (45, "consolidated former review route", r"Provided that a High Court may, on its own motion"),
    ),
    OLD_ACT: (
        (8, "former second-survey proviso", r"no such second or subsequent survey shall be made"),
        (34, "former committee appeal", r"within sixty days from the date of the order, appeal to the Tribunal"),
        (42, "former section 83 revision", r"Provided that a High Court may, on its own motion"),
    ),
    UTTARAKHAND: (
        (1, "Chairperson definition", r"elected under sub-section \(8\) of section 14"),
        (3, "survey report citation", r"by the Survey Commissioner to the Government under sub-section \(3\) of section 4"),
        (21, "State contribution rate", r"seven per cent of such annual income"),
        (21, "committee removal rule reference", r"managing committee under sub-section \(6\) of section 62"),
        (65, "committee removal form reference", r"from a committee under Sec\. 67\(6\)"),
    ),
}


def requested_pages(specification):
    for window in specification.split(","):
        start, _, end = window.partition("-")
        yield from range(int(start), int(end or start) + 1)


def numbered_items(name, pages):
    if name == AMENDMENT:
        return index_units(name, pages, "amending section", 1, 15, 48)[0]
    if name != RULES:
        return []
    items, _ = index_units(name, pages, "central rule", 17, 23, 15)
    for page, content in pages.items():
        if page < 23:
            continue
        for line, body in enumerate(content.splitlines(), 1):
            if match := FORM.fullmatch(body.strip()):
                items.append((name, "central form", match[1], page, line))
            if match := SCHEDULE.fullmatch(body.strip()):
                items.append((name, "central schedule", match[1], page, line))
    counts = Counter(kind for _, kind, *_ in items)
    if counts != {"central rule": 15, "central form": 6, "central schedule": 2}:
        raise ValueError(f"Unexpected Central rule and form index: {counts}")
    return items


def legacy_references(name, pages):
    for page, content in pages.items():
        for match in LEGACY_REFERENCE.finditer(content):
            subsection, section = (part.upper() if part else "" for part in match.groups())
            if section in REMOVED_SECTIONS or (section, subsection) in REMOVED_SUBSECTIONS:
                yield name, page, section, subsection, match[0]


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        sources = list(csv.DictReader(stream))

    coverage, headings, anchors, legacy = [], [], [], []
    for record in sources:
        name = record["document"]
        path = documents / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected source bytes: {name}")
        if path.suffix == ".pdf":
            pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
            selection = {number: pages[number] for number in requested_pages(record["pdf_pages"])}
            headings.extend(numbered_items(name, selection))
            searchable = sum(bool(re.search(r"\b[A-Za-z]{3,}\b", page)) for page in selection.values())
            coverage.append((name, len(pages), record["pdf_pages"], len(selection), searchable))
            source_text = {number: flattened(content) for number, content in selection.items()}
        else:
            raw = path.read_text(encoding="utf-8", errors="replace")
            source_text = {None: flattened(html.unescape(re.sub(r"<[^>]+>", " ", raw)))}
        if name == UTTARAKHAND:
            legacy.extend(legacy_references(name, source_text))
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
            date = DATE.search(body.split("\n---\n", 1)[0])
            mentions.append((group, path, date[1] if date else "", len(matches)))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "numbered-index.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "text-checks.csv", ("document", "pdf_page", "subject", "matched_text"), anchors)
    write_csv(output / "legacy-references.csv", ("document", "pdf_page", "act_section", "subsection",
              "candidate_reference"), legacy)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(group, scopes[group]) for group, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
