"""Replay the six-entry Assam Jan Vishwas amendment and source checks."""

import argparse
from datetime import date
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_delegated_rules import write_csv


AMENDMENT = "assam-jan-vishwas-2026.pdf"
ENTRY_COUNT = 6


def check_schedule_text(rows, amendment):
    for row in rows:
        page = int(row["pdf_page"])
        if not re.search(row["pattern"], amendment[page], re.I):
            raise ValueError(f"Unexpected Assam schedule text for item {row['item']} on page {page}")


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    amendment = selected[AMENDMENT]

    entries = list(csv_records(data / "schedule-checklist.csv"))
    if [int(row["item"]) for row in entries] != list(range(1, ENTRY_COUNT + 1)):
        raise ValueError("Expected one record per printed Assam schedule item")
    check_schedule_text(entries, amendment)

    directions = list(csv_records(data / "directions-checklist.csv"))
    check_schedule_text(directions, amendment)
    for entry in entries:
        numbers = [int(row["direction"]) for row in directions if row["item"] == entry["item"]]
        count = int(entry["direction_count"])
        if numbers != list(range(1, count + 1)):
            raise ValueError(f"Unexpected amendment instruction sequence in item {entry['item']}")

    dates = []
    for row in csv_records(data / "date-checklist.csv"):
        first, last = (date.fromisoformat(row[field]) for field in ("start", "end"))
        dates.append((row["comparison"], first, last, (last - first).days))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "schedule-entries.csv", ("item", "printed_year", "printed_act_number", "short_title",
              "first_pdf_page", "direction_count"), [
        (r["item"], r["year"], r["act_number"], r["short_title"], r["pdf_page"], r["direction_count"])
        for r in entries
    ])
    write_csv(output / "amendment-directions.csv", ("item", "direction", "target", "pdf_page"), [
        (r["item"], r["direction"], r["target"], r["pdf_page"]) for r in directions
    ])
    write_csv(output / "date-comparisons.csv", ("comparison", "start", "end", "elapsed_days"), dates)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
