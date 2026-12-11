"""Replay signed Kerala source checks and dates from the pinned Gazette files."""

import argparse
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_delegated_rules import read_pages, write_csv
from scan_snapshot import text_and_metadata


META_FIELD = re.compile(r'^([a-z_]+):\s*"([^"\n]*)"\s*$', re.M)
REPEAL_ROW = re.compile(r"(?m)^[ \t]*(\d+)[ \t]+(20\d{2})[ \t]+(\d{1,3})[ \t]+[^\n]+")
REPEAL_SCHEDULES = (
    ("2024", "kerala-repealing-saving-2024.pdf", (4, 5, 6, 7, 8), 110),
    ("2026", "kerala-repealing-saving-2026-gazette.pdf", (6,), 5),
)
BILL = "kerala-repealing-saving-bill-2026.pdf"


def checked_dates(corpus, checklist, prefix="states/kerala/gazette/"):
    for row in csv_records(checklist):
        file = row["source"]
        if not file.startswith(prefix) or ".." in Path(file).parts:
            raise ValueError(f"Unexpected Gazette input {file}")
        body, metadata = text_and_metadata((corpus / file).read_text(encoding="utf-8"))
        fields = dict(META_FIELD.findall(metadata))
        expected = row["published"], row["catalogued_in_force"]
        if (fields.get("published"), fields.get("in_force")) != expected:
            raise ValueError(f"Gazette metadata changed for {file}")
        if not re.search(row["body_pattern"], " ".join(body.split()), re.I):
            raise ValueError(f"Gazette operative text changed for {file}")
        yield row["finding"], file, *expected, row["gazette_reading"], row["source_status"]


def repeal_rows(documents, selected):
    for instrument, name, locations, count in REPEAL_SCHEDULES + (("2026 bill", BILL, (3,), 5),):
        source = read_pages((documents / name).with_suffix(".txt").read_text(encoding="utf-8"))
        rows = [(page, *values) for page in locations for values in REPEAL_ROW.findall(source[page])]
        if [int(values[1]) for values in rows] != list(range(1, count + 1)):
            raise ValueError(f"Schedule ordinals changed in {name}")
        for page, ordinal, year, number in rows:
            yield instrument, name, page, ordinal, year, number
    last_2022 = selected["kerala-repealing-saving-2022.pdf"][9]
    if not re.search(r"\b103\s+104\s+105\b", last_2022):
        raise ValueError("Cannot locate the last three ordinals in the 2022 Gazette scan")


def scan(corpus, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    metadata = list(checked_dates(corpus, data / "gazette-metadata-checklist.csv"))
    schedule = list(repeal_rows(documents, selected))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)
    write_csv(output / "gazette-metadata.csv", ("finding", "source", "published", "catalogued_in_force",
              "gazette_reading", "source_status"), metadata)
    write_csv(output / "repeal-schedule-rows.csv", ("instrument", "document", "pdf_page", "ordinal",
              "act_year", "act_number"), schedule)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("corpus", "documents", "data", "output"):
        parser.add_argument(name, type=Path)
    scan(**vars(parser.parse_args()))
