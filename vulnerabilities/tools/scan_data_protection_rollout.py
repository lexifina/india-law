"""Index DPDP commencement, corrected texts and references in a pinned corpus."""

import argparse
from calendar import monthrange
import csv
from datetime import date, datetime
import hashlib
import re
from pathlib import Path

from scan_civil_aviation_transition import SCOPES, index_units
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, excerpt, inventory
from scan_oilfields_transition import address_screen


ACT = "dpdp-act-2023.pdf"
RULES = "dpdp-rules-2025.pdf"
DATED_GAZETTES = {
    "commencement-2025.pdf", "board-establishment-2025.pdf", "board-strength-2025.pdf",
    RULES, "rules-corrigenda-2025.pdf",
}
ISSUE = "2025-11-13"
ELECTRONIC_COPY = "2025-11-14"
AS_OF = "2026-12-09"
IMMEDIATE_ACT = {2, *range(18, 27), 35, *range(38, 44)}
IMMEDIATE_RULES = {1, 2, *range(17, 22)}
ACT_HEADING = re.compile(r"^\s*(\d{1,2})\.\s*\S")
SCHEDULE = re.compile(r"\b(?:THE\s+)?(FIRST|SECOND|THIRD|FOURTH|FIFTH|SIXTH|SEVENTH) SCHEDULE\s*$")
SUBJECT = re.compile(
    r"\bDigital\s+Personal\s+Data\s+Protection\s+(?:Act|Rules)\s*,?\s*(?:2023|2025)\b"
    r"|\bData\s+Protection\s+Board\s+of\s+India\b", re.I,
)


def shift_months(value, count):
    start = date.fromisoformat(value)
    year, month = divmod(start.month - 1 + count, 12)
    return date(start.year + year, month + 1,
                min(start.day, monthrange(start.year + year, month + 1)[1])).isoformat()


def indexed_act(pages):
    expected = 1
    for page in range(1, 21):
        for line_number, line in enumerate(pages[page].splitlines(), 1):
            match = ACT_HEADING.match(line)
            if match and int(match[1]) == expected:
                yield ACT, "section", str(expected), page, line_number
                expected += 1
                if expected == 45:
                    return
    raise ValueError(f"Recovered only {expected - 1} Act sections")


def gazette_date_row(name, first_page, pdf):
    identifier = re.search(r"\bCG-DL-E-(\d{8})-\d{6}\b", first_page)
    issue_line = re.search(r"(?m)^NEW DELHI,[^\n]+", first_page)
    signature = re.search(rb"/M\s*\((D:\d{14}[^)]*)\)", pdf)
    if not (identifier and issue_line and signature):
        raise ValueError(f"Missing issue, identifier or signature date in {name}")
    electronic_date = datetime.strptime(identifier[1], "%d%m%Y").date().isoformat()
    return name, issue_line[0].strip(), identifier[0], electronic_date, signature[1].decode("ascii")


def phase_rows():
    for section in range(2, 44):
        if section not in {6, 27}:
            yield ACT, str(section), 0 if section in IMMEDIATE_ACT else 18
    yield ACT, "1(2)", 0
    yield ACT, "6(1)–(8), (10)", 18
    yield ACT, "6(9)", 12
    yield ACT, "27(1)(d)", 12
    yield ACT, "27 other than 27(1)(d)", 18
    yield ACT, "44(1)", 0
    yield ACT, "44(2)", 18
    yield ACT, "44(3)", 0
    for rule in range(1, 24):
        yield RULES, str(rule), 12 if rule == 4 else 0 if rule in IMMEDIATE_RULES else 18


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        records = list(csv.DictReader(stream))
    papers, coverage, gazette_dates = {}, [], []
    for record in records:
        name = record["document"]
        path = documents / name
        pdf = path.read_bytes()
        if hashlib.sha256(pdf).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected PDF bytes: {name}")
        pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
        first, last = int(record["first_page"]), int(record["last_page"])
        papers[name] = pages
        coverage.append((name, record["date"], len(pages), first, last,
                         sum(bool(pages[n].strip()) for n in range(first, last + 1))))
        if name in DATED_GAZETTES:
            gazette_dates.append(gazette_date_row(name, pages[1], pdf))

    headings = list(indexed_act(papers[ACT]))
    rule_headings, rule_units = index_units(RULES, papers[RULES], "rule", 24, 32, 23)
    checked, flags = address_screen(papers[RULES], 24, 41,
                                    {str(number): subunits for number, subunits in rule_units.items()},
                                    {row[2] for row in headings}, set())
    headings.extend(rule_headings)
    schedules = set()
    for page in range(32, 42):
        for line, body in enumerate(papers[RULES][page].splitlines(), 1):
            if match := SCHEDULE.search(body):
                title = match[1].title()
                schedules.add(title)
                headings.append((RULES, "schedule", title, page, line))
    if len(schedules) != 7:
        raise ValueError(f"Incomplete DPDP rule schedule index: {sorted(schedules)}")

    # The register uses the clause assignments in G.S.R. 843(E) and rule 1 of G.S.R. 846(E).
    # Require the two source markers and the December amendment to rule 1's wording.
    markers = [
        ("commencement-2025.pdf", 2, "one year from the date of publication"),
        ("commencement-2025.pdf", 2, "eighteen months from the date of publication"),
        (RULES, 24, "Rules 1, 2 and 17 to 21"),
        ("rules-corrigenda-2025.pdf", 1, "in the Official Gazette"),
    ]
    for name, page, fragment in markers:
        if fragment not in " ".join(papers[name][page].split()):
            raise ValueError(f"Missing commencement marker in {name} page {page}: {fragment}")
    register = []
    for name, label, months in phase_rows():
        issue_basis, electronic_basis = (shift_months(value, months) for value in (ISSUE, ELECTRONIC_COPY))
        status = "elapsed on both bases" if electronic_basis <= AS_OF else "future on both bases"
        register.append((name, label, months, issue_basis, electronic_basis, status))

    patterns = tuple((category, glob.replace("202[456]", "202[3456]")) for category, glob in SCOPES)
    counts = dict.fromkeys((category for category, _ in patterns), 0)
    mentions = []
    for category, source, text in inventory(corpus, patterns):
        counts[category] += 1
        matches = list(SUBJECT.finditer(text))
        if matches:
            front = text.split("\n---\n", 1)[0]
            published = match[1] if (match := DATE.search(front)) else ""
            first = matches[0]
            mentions.append((category, source, published, len(matches), excerpt(text, first.start(), first.end())))
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "headings.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "phase-register.csv", ("document", "provision", "months_after_publication",
                                               "issue_date_basis", "electronic_copy_date_basis",
                                               "status_on_2026_12_09"), register)
    write_csv(output / "gazette-date-evidence.csv", ("document", "printed_issue_line", "electronic_identifier",
                                                      "electronic_identifier_date", "signature_timestamp"),
              gazette_dates)
    write_csv(output / "rule-address-coverage.csv", ("kind", "addresses_screened"),
              ((kind, checked[kind]) for kind in ("rule", "section")))
    write_csv(output / "rule-address-candidates.csv", ("pdf_page", "kind", "label", "subunit", "check",
                                                       "context"),
              (flag for flag in flags if flag[1] != "schedule"))
    write_csv(output / "pdf-coverage.csv", ("document", "date", "pdf_pages", "first_page", "last_page",
                                            "pages_with_extracted_text"), coverage)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), counts.items())
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "match_count", "first_context"),
              mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(argument, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
