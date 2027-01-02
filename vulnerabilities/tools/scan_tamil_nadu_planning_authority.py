"""Replay the Tamil Nadu planning Gazette citation and source checks."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import DIRECT, normalized, write_csv
from scan_trai_authority import check_addresses


ACT_NUMBER = re.compile(r"\s*\(\s*(?:Tamil Nadu Act\s+)?(\d+)\s+of\s+(\d{4})", re.I)


def resolve(authorities, families, addresses):
    for row in authorities:
        if row["snapshot_result"] != "parent_outside_index":
            continue
        match = DIRECT.fullmatch(row["citation"].strip())
        if not match:
            continue
        title = normalized(f"{match[3]} {match[4]}")
        if title not in families:
            continue
        family = families[title]
        act = family["act"]
        section = match[1].upper()
        subsection = row["cited_subsection"].upper()
        address = addresses[(act, section, subsection, "")]
        _, citation, rest = row["recital"].partition(row["citation"])
        if not citation:
            raise ValueError(f"Citation missing in {row['source']}")
        number = ACT_NUMBER.match(rest)
        recital_number = f"{number[1]} of {number[2]}" if number else ""
        result = "section address located"
        if recital_number and recital_number != family["act_number"]:
            result = "recital Act number differs from named Act"
        yield (row["source"], citation, title, act, section, subsection, recital_number,
               address["document"], address["pdf_page"], address["subject"], result)


def scan(authorities, documents, data, output):
    sources, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(sources, data / "source-checklist.csv"))
    addresses = check_addresses(sources, csv_records(data / "parent-addresses.csv"))
    families = {row["title"]: row for row in csv_records(data / "families.csv")}
    review = list(resolve(csv_records(authorities), families, addresses))
    counts = Counter((row[3], row[-1]) for row in review)

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "authority-resolutions.csv", (
        "source", "citation", "extracted_act_title", "act", "section", "cited_subsection",
        "extracted_recital_act_number", "parent_document", "parent_pdf_page", "subject", "result",
    ), review)
    write_csv(output / "authority-totals.csv", ("act", "result", "citations"),
              ((*key, count) for key, count in sorted(counts.items())))
    write_csv(output / "checked-anchors.csv", (
        "finding", "document", "pdf_page", "label", "presence",
    ), anchors)
    write_csv(output / "pdf-coverage.csv", (
        "document", "total_pages", "selected_pages", "selected_page_count", "pages_with_searchable_english",
    ), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("authorities", "documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
