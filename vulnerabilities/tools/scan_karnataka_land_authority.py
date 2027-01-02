"""Reproduce the Karnataka land Gazette address and evidence review."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import DIRECT, normalized, write_csv
from scan_trai_authority import check_addresses


SEPARATED_SUBSECTION = re.compile(r"sub\s*-?\s*section\s*\((\d+[a-z]?)\)\s+of\s*$", re.I)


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
        expected_source = "states/karnataka/gazette/"
        if not row["source"].startswith(expected_source):
            continue

        act, raw_section = family["act"], match[1].upper()
        section, subsection = raw_section, row["cited_subsection"].upper()
        prefix, found, _ = row["recital"].partition(row["citation"])
        if not found:
            raise ValueError(f"Missing citation in recital for {row['source']}")
        if not subsection and (indirect := SEPARATED_SUBSECTION.search(prefix)):
            subsection = indirect[1].upper()

        result = "section address located"
        if act == "Karnataka Land Reforms Act 1961" and section == "38" and match[2].strip().upper() == "(A)":
            section = "38A"
            result = "section suffix restored"
        if family["title_status"] == "printed title discrepancy":
            result = "printed title differs from identified Act"
        elif family["title_status"] == "text-layer variation":
            result = "title corrected from Gazette image"
        address = addresses[(act, section, subsection, "")]
        yield (row["source"], row["citation"], title, act, raw_section, section, subsection,
               address["document"], address["pdf_page"], address["subject"], result)


def scan(authorities, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    addresses = check_addresses(selected, csv_records(data / "parent-addresses.csv"))
    families = {r["title"]: r for r in csv_records(data / "families.csv")}
    review = list(resolve(csv_records(authorities), families, addresses))
    totals = Counter((r[3], r[-1]) for r in review)
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "authority-resolutions.csv", ("source", "citation", "extracted_act_title", "act",
              "extracted_section", "section", "cited_subsection", "parent_document", "parent_pdf_page",
              "subject", "result"), review)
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
