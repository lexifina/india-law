"""Replay Punjab, Chandigarh and Haryana business-approval source checks."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_delegated_rules import write_csv


EXPECTED_UNITS = {
    "Punjab 2020 Act sections": 19,
    "Punjab 2021 amendment sections": 6,
    "Punjab 2025 amendment sections": 13,
    "Punjab 2025 rules": 8,
    "Punjab 2025 forms": 6,
    "Punjab scrutiny committee seats": 9,
    "Punjab approval table rows": 10,
    "Chandigarh English modifications": 15,
    "Chandigarh Hindi modifications": 15,
    "Chandigarh English approval table rows": 10,
    "Chandigarh Hindi approval table rows": 10,
    "Haryana 2026 Act sections": 21,
    "Haryana approval table rows": 6,
    "Haryana approval table services": 13,
}


def index_units(selected, path):
    entries = csv_records(path)
    counts = Counter(row["group"] for row in entries)
    if counts != EXPECTED_UNITS or len({(row["group"], row["label"]) for row in entries}) != len(entries):
        raise ValueError("Wrong counts or duplicate identifiers in the unit checklist")

    for row in entries:
        document, page = row["document"], int(row["pdf_page"])
        if not re.search(row["pattern"], selected[document][page], re.I):
            raise ValueError(f"Missing {row['group']} {row['label']} in {document}, page {page}")
        yield row["group"], row["label"], document, page


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    units = list(index_units(selected, data / "unit-checklist.csv"))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "indexed-units.csv", ("group", "label", "document", "pdf_page"), units)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("documents", "data", "output"):
        parser.add_argument(name, type=Path)
    scan(**vars(parser.parse_args()))
