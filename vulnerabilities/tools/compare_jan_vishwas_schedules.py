"""Join the 2023 and 2026 Union Jan Vishwas schedules by principal Act identity."""

import argparse
import csv
import re
from bisect import bisect_right
from itertools import accumulate
from pathlib import Path

from pypdf import PdfReader

from scan_jan_vishwas_omissions import DIRECT, HEADING, listed_sections, schedule_text
from scan_jan_vishwas_transitions import AMENDED


EARLIER_ENTRY = re.compile(r"(?m)^[ \t]*(\d{1,2})\.[ \t]{2,}(\d{4})[ \t]{2,}(\d+)\b")
EARLIER_COLUMNS = re.compile(r"(?m)^.*?[ \t]{3,}(?=(?:\([A-Z]+\)[ \t]+)?(?:in|for)[ \t]+sections?\b)", re.I)


def earlier_entries(pdf):
    pages = [HEADING.sub("", page.extract_text(extraction_mode="layout") or "") for page in PdfReader(pdf).pages]
    offsets = [0, *accumulate(len(page) + 1 for page in pages)]
    body = "\n".join(pages)
    entries = list(EARLIER_ENTRY.finditer(body))
    if [int(match[1]) for match in entries] != list(range(1, 43)):
        raise ValueError("The Gazette extraction did not recover all 42 earlier schedule entries")
    for start, end in zip(entries, entries[1:] + [None]):
        # Keep the row's visual order and drop the adjoining title columns
        # when an amendment starts on the same line as its item number.
        text = EARLIER_COLUMNS.sub("", body[start.end():end.start() if end else len(body)])
        yield (int(start[1]), start[2], start[3], bisect_right(offsets, start.start()),
               text)


def named_sections(text):
    return {section for pattern in (AMENDED, DIRECT) for match in pattern.finditer(text)
            for section in listed_sections(match[1])}


def compare(earlier_pdf, later_pdf):
    later = {(year, number): (item, title, page, text)
             for item, year, number, title, page, text in schedule_text(later_pdf)}
    for old_item, year, number, old_page, old_text in earlier_entries(earlier_pdf):
        if (year, number) in later:
            new_item, title, new_page, new_text = later[year, number]
            old_targets = named_sections(old_text)
            new_targets = named_sections(new_text)
            yield (year, number, title, old_item, new_item, old_page, new_page,
                   " ".join(sorted(old_targets)), " ".join(sorted(new_targets)),
                   " ".join(sorted(old_targets & new_targets)))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("earlier_gazette", type=Path)
    parser.add_argument("later_gazette", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    with args.output.open("w", encoding="utf-8", newline="") as file:
        writer = csv.writer(file, lineterminator="\n")
        writer.writerow(("act_year", "act_number", "title", "item_2023", "item_2026", "pdf_page_2023",
                         "pdf_page_2026", "named_sections_2023", "named_sections_2026", "shared_named_sections"))
        writer.writerows(compare(args.earlier_gazette, args.later_gazette))


if __name__ == "__main__":
    main()
