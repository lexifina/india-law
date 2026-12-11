"""Replay the plastic-waste rule, schedule and official source checks."""

import argparse
from pathlib import Path

from scan_competition_procedure import check_anchors, collect_sources
from scan_delegated_rules import write_csv
from scan_public_service_delivery import index_units


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    units = list(index_units(selected, data))
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "indexed-units.csv", ("group", "label", "document", "pdf_page"), units)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("documents", "data", "output"):
        parser.add_argument(name, type=Path)
    scan(**vars(parser.parse_args()))
