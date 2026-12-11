"""Reproduce the TRAI and telecommunications enabling-citation review."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import DIRECT, normalized, write_csv


ACT_NUMBER = re.compile(r"^[\s,]*(?:\(\s*)?(?:Act\s+(?:No\.?\s*)?)?(\d+\s+of\s+\d{4})", re.I)


def check_addresses(pages, records):
    addresses = {}
    for record in records:
        key = record["act"], record["section"], record["subsection"], record["version"]
        evidence = pages[record["document"]][int(record["pdf_page"])]
        if key in addresses or not re.search(record["pattern"], evidence, re.I):
            raise ValueError(f"Unverified or duplicate section address {key}")
        addresses[key] = record
    return addresses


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
        source = row["source"]
        version = "original" if source.startswith("regulators/trai/notifications/1999/") else ""
        subsection = row["cited_subsection"].upper()
        address = addresses.get((act, section, subsection, version)) or addresses.get((act, section, subsection, ""))
        heading = addresses.get((act, section, "", version)) or addresses[(act, section, "", "")]
        _, found, rest = row["recital"].partition(row["citation"])
        if not found:
            raise ValueError(f"Citation is not present in the recital for {source}")
        number = ACT_NUMBER.match(rest)
        printed = " ".join(number[1].lower().split()) if number else ""

        result = "section address located"
        if address is None:
            result = "subsection absent from stated Act"
        elif printed and printed != family["act_number"]:
            result = "Act number in recital differs from named Act"
        elif family["title_status"] == "wrong year":
            result = "recital names wrong short-title year"

        address = address or heading
        yield (source, row["citation"], title, act, section, subsection, printed,
               address["document"], address["pdf_page"], address["subject"], result)


def scan(authorities, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    addresses = check_addresses(selected, csv_records(data / "parent-addresses.csv"))
    families = {r["title"]: r for r in csv_records(data / "families.csv")}
    review = list(resolve(csv_records(authorities), families, addresses))
    counts = Counter((row[3], row[-1]) for row in review)
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "authority-resolutions.csv", ("source", "citation", "extracted_act_title", "act", "section",
              "cited_subsection", "recital_act_number", "parent_document", "parent_pdf_page", "subject", "result"), review)
    write_csv(output / "authority-totals.csv", ("act", "result", "citations"),
              ((*key, count) for key, count in sorted(counts.items())))
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("authorities", "documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
