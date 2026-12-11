"""Index the parent Acts named in the two Chhattisgarh Jan Vishwas schedules."""

import argparse
import csv
import json
import re
from pathlib import Path

from scan_rajasthan_jan_vishwas_schedule import PAGE


ITEM = re.compile(
    r"^(?:(?P<ordinal>\d{1,2})\.[ \t]+)?In the Chhattisgarh\s+"
    r"(?P<title>.{1,160}?)\s+\(No\.\s*(?P<number>\d+)\s+of\s+(?P<year>\d{4})\)",
    re.M | re.S,
)


def schedule(raw, document, expected_items):
    start = raw.index("\nSCHEDULE\n")
    entries = list(ITEM.finditer(raw, start))
    if len(entries) != expected_items:
        raise ValueError(f"{document} contains {len(entries)} matches, expected {expected_items}")

    for number, item in enumerate(entries, 1):
        if item["ordinal"] and int(item["ordinal"]) != number:
            raise ValueError(f"{document} item {number} has printed number {item['ordinal']}")
        page = list(PAGE.finditer(raw, 0, item.start()))[-1][1]
        title = "Chhattisgarh " + " ".join(item["title"].split())
        yield document, number, page, item["year"], int(item["number"]), title


def index(first_text, second_ocr, output):
    first = first_text.read_text(encoding="utf-8")
    pages = [json.loads(line) for line in second_ocr.read_text(encoding="utf-8").splitlines()]
    second = "\n".join(
        "--- PDF {} ---\n{}".format(page["page"] + 1, page["text"])
        for page in sorted(pages, key=lambda page: page["page"])
        if 11 <= page["page"] <= 19
    )
    rows = list(schedule(first, "20-of-2025", 8)) + list(schedule(second, "1-of-2026", 14))
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(("document", "item", "pdf_page", "act_year", "act_number", "short_title"))
        writer.writerows(rows)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("first_text", type=Path, help="Paginated Gazette text for Act 20 of 2025")
    parser.add_argument("second_ocr", type=Path, help="OCR page records for Act 1 of 2026")
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    index(args.first_text, args.second_ocr, args.output)
