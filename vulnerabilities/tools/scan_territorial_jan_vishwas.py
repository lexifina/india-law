"""Index the four December 2026 territorial Jan Vishwas schedules."""

import argparse
from pathlib import Path
import re
import unicodedata

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_jan_vishwas_omissions import DIRECT as OMISSION, listed_sections


ROW = re.compile(r"^[ \t]{0,26}(\d{1,2})\.[ \t]+((?:18|19|20)\d{2})[ \t]+([IVXLCDM0-9]+)\b")
TABLE_HEADER = re.compile(r"\s*\(1\)\s+\(2\)\s+\(3\)\s+\(4\)\s+\(5\)\s*")
REF = re.compile(r"\bsections?\s+(\d+[A-Z]{0,3})\b", re.I)
INCREASE = re.compile(r"\(([abc])\)\s+the (minimum|maximum|fixed) amount of penalty, where", re.I)
COMPLETE_REPEAL = re.compile(r"(?<![a-z])Repealed\.(?:\s|$)")
REFERENCES = {
    "adjudication target": re.compile(
        r"\badjudicating\s+(?:the\s+)?(?:fines?|penalt(?:y|ies)).{0,90}?\bunder\s+section\s+(\d+[A-Z]{0,3})\b", re.I),
    "recovery target": re.compile(
        r"\bIf (?:the )?penalty imposed(?:\s+[a-z]+){0,14}\s+under\s+section\s+(\d+[A-Z]{0,3})\b", re.I),
    "appeal target": re.compile(
        r"\baggrieved by an order of the adjudicating officer under\s+(?:sub-section \([0-9]+\) of )?"
        r"section\s+(\d+[A-Z]{0,3})\b", re.I),
    "rules target": re.compile(
        r"\b(?:adjudicating officer|appellate authority|impos(?:e|ing) penalty|imposing penalties)\s+under\s+"
        r"(?:sub-section\s*\([0-9]+\)\s+of\s+)?section\s+(\d+[A-Z]{0,3})\b", re.I),
}


def compact(text):
    normalized = unicodedata.normalize("NFKC", text)
    normalized = re.sub(r"[\x00-\x08\x0b\x0c\x0e-\x1f]", " ", normalized)
    return " ".join(normalized.split())


def schedule_rows(pages, first, expected):
    headings, blocks = [], []
    for page in range(first, len(pages) + 1):
        for line in pages[page].splitlines():
            if "THE GAZETTE OF INDIA" in line or TABLE_HEADER.fullmatch(line):
                continue
            if match := ROW.match(line):
                headings.append((int(match[1]), match[2], match[3], page))
                blocks.append([])
            if blocks:
                blocks[-1].append(line)
    if [row[0] for row in headings] != list(range(1, expected + 1)):
        raise ValueError(f"Expected contiguous rows 1 through {expected}, found {headings}")
    return zip(headings, blocks, strict=True)


def typed_references(text):
    omitted = list(OMISSION.finditer(text))
    targets = {section.upper() for match in omitted for section in listed_sections(match[1])}
    for match in REF.finditer(text):
        section = match[1].upper()
        if section in targets and not any(start.start() <= match.start() < start.end() for start in omitted):
            yield "reference to an omitted section", section, text[max(0, match.start() - 80):match.end() + 100]
    for kind, pattern in REFERENCES.items():
        for match in pattern.finditer(text):
            yield kind, match[1].upper(), text[max(0, match.start() - 40):match.end() + 50]


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    rows, signals, revision = [], [], []
    qualifications = {(r["document"], int(r["item"])): (r["identifier"], r["calendar"])
                      for r in csv_records(data / "identifier-checklist.csv")}
    for record in csv_records(data / "regulations.csv"):
        document = record["document"]
        pages = read_pages((documents / document).with_suffix(".txt").read_text(encoding="utf-8"))
        first, count = int(record["first_schedule_page"]), int(record["schedule_entries"])
        header = compact("\n".join(pages[page] for page in range(1, first)))
        bases = dict(INCREASE.findall(header))
        if bases.keys() != {"a", "b", "c"}:
            raise ValueError(f"Incomplete penalty revision branches for {document}")
        revision.append((record["territory"], document, bases["a"], bases["b"], bases["c"]))
        for (item, year, number, page), block in schedule_rows(pages, first, count):
            # Several narrow table cells continue the Act identifier on a second line.
            identifier, calendar = qualifications.get((document, item), (number, "Gregorian"))
            if not identifier.startswith(number):
                raise ValueError(f"Identifier {identifier} does not match the first line of {document} item {item}")
            text = compact("\n".join(block))
            action = "whole repeal" if COMPLETE_REPEAL.search(text) else "amend"
            rows.append((record["territory"], document, item, year, identifier, calendar, page, action))
            signals.extend((record["territory"], item, page, kind, section, excerpt.strip())
                           for kind, section, excerpt in typed_references(text))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "schedule-coverage.csv", ("territory", "document", "item", "printed_year", "printed_identifier",
              "year_calendar", "first_pdf_page", "action"), rows)
    write_csv(output / "revision-bases.csv", ("territory", "document", "with_minimum", "maximum_only", "fixed"), revision)
    write_csv(output / "reference-signals.csv", ("territory", "item", "first_pdf_page", "check", "reference", "excerpt"), signals)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    scan(**vars(parser.parse_args()))
