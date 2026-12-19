"""Reproduce the securities and IFSC Gazette citation review."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import DIRECT, normalized
from scan_cross_act import write_csv
from scan_trai_authority import ACT_NUMBER, check_addresses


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
        act, section = family["act"], match[1].upper()
        subsection = row["cited_subsection"].upper()
        address = addresses[(act, section, subsection, "")]
        _, found, rest = row["recital"].partition(row["citation"])
        if not found:
            raise ValueError(f"Citation missing in {row['source']}")
        number = ACT_NUMBER.match(rest)
        extracted_number = " ".join(number[1].lower().split()) if number else ""
        result = "section address located"
        if family["title_status"] == "year misread" or row["source"].endswith("/e.1961.177.md"):
            result = "year corrected from Gazette image"
        elif extracted_number and extracted_number != family["act_number"]:
            result = "printed Act number differs from Act"

        yield (row["source"], row["citation"], title, act, section, subsection, extracted_number,
               address["document"], address["pdf_page"], address["subject"], result)


def scan(authorities, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    addresses = check_addresses(selected, csv_records(data / "parent-addresses.csv"))
    families = {r["title"]: r for r in csv_records(data / "families.csv")}
    review = list(resolve(csv_records(authorities), families, addresses))
    totals = Counter((row[3], row[-1]) for row in review)
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "authority-resolutions.csv", ("source", "citation", "extracted_act_title", "act",
              "section", "cited_subsection", "extracted_recital_act_number", "parent_document",
              "parent_pdf_page", "subject", "result"), review)
    write_csv(output / "authority-totals.csv", ("act", "result", "citations"),
              ((*key, count) for key, count in sorted(totals.items())))
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("authorities", "documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
