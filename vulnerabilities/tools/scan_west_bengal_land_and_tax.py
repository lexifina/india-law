"""Replay the selected West Bengal text checks and catalogue title comparison."""

import argparse
from pathlib import Path

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_delegated_rules import write_csv
from scan_karnataka_services_and_governance import comparable_title


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    prior = {
        comparable_title(row["title"])
        for row in csv_records(data.parent / "state-text-continuation/sources.csv")
        if row["jurisdiction"] == "west-bengal"
    }
    catalogued = [
        (row["filename"], row["title"], comparable_title(row["title"]) in prior)
        for row in csv_records(data / "catalogue-sources.csv")
    ]
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)
    write_csv(output / "catalogue-title-overlap.csv",
              ("filename", "title", "exact_normalized_title_in_prior_catalogue"), catalogued)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
