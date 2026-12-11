"""Replay Karnataka service and Bengaluru source checks and compare catalogue scope."""

import argparse
from pathlib import Path
import re
import unicodedata

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_delegated_rules import write_csv
from scan_kerala_legislative_audit import checked_dates


RATES = "sakala-rate-notice-2026.pdf"
BAND = re.compile(r"(?<!\d)([1-5])\s+(\d{1,2}) to (\d{1,2}) days\s+₹(\d+)\s+Maximum ₹([\d,]+)")


def ordinary_compensation_bands(selected):
    rows = [(page, *item) for page in (31, 32) for item in BAND.findall(selected[RATES][page])]
    if [int(row[1]) for row in rows] != list(range(1, 6)):
        raise ValueError("Cannot locate five ordered compensation bands")
    return [(RATES, page, number, first, last, daily, maximum.replace(",", ""))
            for page, number, first, last, daily, maximum in rows]


def comparable_title(title):
    normalized = unicodedata.normalize("NFKC", title).casefold().strip()
    normalized = re.sub(r"^the\s+", "", normalized)
    return "".join(character for character in normalized if character.isalnum())


def compare_catalogues(data):
    prior = {comparable_title(row["title"]) for row in csv_records(data.parent / "state-text-audit/sources.csv")
             if row["jurisdiction"] == "karnataka"}
    for row in csv_records(data / "catalogue-sources.csv"):
        yield row["filename"], row["title"], comparable_title(row["title"]) in prior


def scan(corpus, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    metadata = list(checked_dates(corpus, data / "gazette-metadata-checklist.csv", "states/karnataka/gazette/"))
    bands = ordinary_compensation_bands(selected)
    titles = list(compare_catalogues(data))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)
    write_csv(output / "gazette-metadata.csv", ("finding", "source", "published", "catalogued_in_force",
              "gazette_reading", "source_status"), metadata)
    write_csv(output / "sakala-compensation-bands.csv", ("document", "pdf_page", "band", "first_delay_day",
              "last_delay_day", "rupees_per_day", "cumulative_rupees"), bands)
    write_csv(output / "catalogue-title-overlap.csv", ("filename", "title", "exact_normalized_title_in_prior_catalogue"),
              titles)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("corpus", "documents", "data", "output"):
        parser.add_argument(name, type=Path)
    scan(**vars(parser.parse_args()))
