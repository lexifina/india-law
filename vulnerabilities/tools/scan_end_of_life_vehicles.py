"""Replay vehicle scrapping source, rule and steel-target table checks."""

import argparse
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources
from scan_delegated_rules import write_csv
from scan_public_service_delivery import index_units


TARGET_ROW = re.compile(
    r"\b(\d{4}-\d{2})(?: and onwards)?\s+Min(?:imum)?\.?\s+(\d+)% "
    r"of the steel used in vehicles in (\d{4}-(?:\d{2})?)",
    re.I,
)
TABLES = (
    ("enacted", "non-transport", "end-of-life-vehicles-rules-2025.pdf", (30,), 15),
    ("enacted", "transport", "end-of-life-vehicles-rules-2025.pdf", (31,), 15),
    ("draft", "non-transport", "end-of-life-vehicles-draft-2026-03-27.pdf", (16,), 31),
    ("draft", "transport", "end-of-life-vehicles-draft-2026-03-27.pdf", (17, 18), 26),
)


def is_consecutive_financial_year(label):
    first, second = label.split("-")
    return len(second) == 2 and (int(first) + 1) % 100 == int(second)


def index_target_tables(selected):
    for status, vehicle_class, document, pages, expected in TABLES:
        rows = [(page, target, percent, base) for page in pages
                for target, percent, base in TARGET_ROW.findall(selected[document][page])]
        if len(rows) != expected:
            raise ValueError(f"{status} {vehicle_class} table has {len(rows)} rows, expected {expected}")
        for page, target, percent, base in rows:
            yield (status, vehicle_class, document, page, target, percent, base,
                   is_consecutive_financial_year(target), is_consecutive_financial_year(base))


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    units = list(index_units(selected, data))
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    targets = list(index_target_tables(selected))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "indexed-units.csv", ("group", "label", "document", "pdf_page"), units)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "schedule-targets.csv", ("status", "vehicle_class", "document", "pdf_page", "target_year",
              "percent", "base_year", "target_year_valid", "base_year_valid"), targets)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("documents", "data", "output"):
        parser.add_argument(name, type=Path)
    scan(**vars(parser.parse_args()))
