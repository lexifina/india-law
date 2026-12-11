"""Index both enacted schedules and replay Delhi Jan Vishwas source checks."""

import argparse
from bisect import bisect_right
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources
from scan_delegated_rules import join_pages, read_pages, write_csv


ACT = "delhi-act-egazette.pdf"
BILL = "delhi-bill-egazette.pdf"
ENTRY = re.compile(r"(?m)^[ \t]*([1-8])\.[ \t]+(\d{4})[ \t]+(\d+)\b")
ENGLISH_DIRECTION = re.compile(r"(?m)^[ \t]*(?:\(([A-P])\)|([A-P])\.)[ \t]+")
HINDI_LETTERS = ("ए", "बी", "सी", "डी", "ई", "एफ", "िी", "एच", "आई", "िे", "के", "एल", "एम", "एन", "ओ", "पी")
HINDI_DIRECTION = re.compile(r"(?m)^[ \t]*\((" + "|".join(HINDI_LETTERS) + r")[ \t]*\)[ \t]+")
SCHEDULES = (
    ("act-en", ACT, 19, 36, (5, 4, 11, 9, 15, 7, 6, 6)),
    ("act-hi", ACT, 2, 18, (5, 4, 11, 9, 16, 7, 6, 6)),
    ("bill-en", BILL, 32, 53, (5, 4, 11, 9, 15, 7, 6, 6)),
)
ENGLISH_WATER = re.compile(
    r"\bSection\s+(\d+)(?:\s+sub-\s*section\s+(\([^)]+\)(?:\([^)]+\))?(?:\s*&\s*\(\d+\))?))?"
)
HINDI_WATER = re.compile(
    r"(?m)\bधारा\s+(\d+)(?:\s+उपधारा\s+(\([^)]+\)(?:\([^)]+\))?(?:\s+और\s+\(\d+\))?))?"
    r"|^[ \t]*(\(ि\))[ \t]+िानबूझकर"
)


def index_schedule(pages, first, last, edition, expected):
    body, offsets = join_pages(pages, first, last)
    body = body.split("STATEMENT OF OBJECTS AND REASONS", 1)[0]
    entries = list(ENTRY.finditer(body))
    if [int(match[1]) for match in entries] != list(range(1, 9)):
        raise ValueError(f"{edition} does not contain the expected eight items")
    direction_pattern = HINDI_DIRECTION if edition == "act-hi" else ENGLISH_DIRECTION
    entry_rows, direction_rows = [], []
    stops = [match.start() for match in entries[1:]] + [len(body)]
    for entry, stop, count in zip(entries, stops, expected):
        item, year, act_number = entry.groups()
        page = first + bisect_right(offsets, entry.start()) - 1
        directions = list(direction_pattern.finditer(body, entry.end(), stop))
        labels = [match[1] if edition == "act-hi" else match[1] or match[2] for match in directions]
        expected_labels = list(HINDI_LETTERS[:count]) if edition == "act-hi" else list("ABCDEFGHIJKLMNOP"[:count])
        if labels != expected_labels:
            raise ValueError(f"Unexpected directions in {edition}, item {item}: {labels}")
        entry_rows.append((edition, item, year, act_number, page, len(directions)))
        for index, (match, label) in enumerate(zip(directions, labels), 1):
            page = first + bisect_right(offsets, match.start()) - 1
            direction_rows.append((edition, item, index, label, page))
    return entry_rows, direction_rows


def index_water(pages, first, last, edition):
    cleaned = {page: re.sub(r"(?m)^.*DELHI GAZETTE.*$", "", pages[page]) for page in range(first, last + 1)}
    body, offsets = join_pages(cleaned, first, last)
    if edition == "act-en":
        start = body.index("\nTABLE")
        stop = body.index("(D) After section 91", start)
        pattern = ENGLISH_WATER
    else:
        start = body.index("\nताजलका")
        stop = body.index("(डी) धारा 91", start)
        pattern = HINDI_WATER
    for match in pattern.finditer(body, start, stop):
        page = first + bisect_right(offsets, match.start()) - 1
        label = " ".join((match[2] or "").split()) if match[1] else match[3]
        if not label and re.match(r"\s+(?:sub-|उपधारा)(?=\s)", body[match.end():]):
            following = cleaned[page + 1]
            continuation = re.match(r"\s*(?:section\s+)?(\(\d+\))", following)
            if continuation is None:
                raise ValueError(f"Unmatched Fourth Schedule continuation in {edition}, page {page}")
            label = continuation[1]
        yield edition, page, match[1] or "", label


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    pages = {name: read_pages((documents / name).with_suffix(".txt").read_text(encoding="utf-8"))
             for name in (ACT, BILL)}
    entries, directions = [], []
    for edition, name, first, last, counts in SCHEDULES:
        entry_rows, direction_rows = index_schedule(pages[name], first, last, edition, counts)
        entries.extend(entry_rows)
        directions.extend(direction_rows)

    water = [*index_water(pages[ACT], 28, 32, "act-en"), *index_water(pages[ACT], 10, 14, "act-hi")]
    if [sum(row[0] == edition for row in water) for edition in ("act-en", "act-hi")] != [30, 31]:
        raise ValueError("Unexpected Fourth Schedule row count")

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "schedule-entries.csv", ("edition", "item", "printed_year", "printed_act_number",
              "first_pdf_page", "direction_count"), entries)
    write_csv(output / "amendment-directions.csv", ("edition", "item", "direction", "printed_letter", "pdf_page"),
              directions)
    write_csv(output / "water-schedule-addresses.csv", ("edition", "pdf_page", "printed_section", "printed_subdivision"),
              water)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
