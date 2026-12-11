"""Reproduce the State and Union territory GST citation review."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import DIRECT, normalized, write_csv
from scan_delegated_rules import read_pages


RECITAL_NUMBER = re.compile(r"[\s,.]*\(\s*(?:(?:Karnataka|Goa|State|Act)\s+)*(?:No\.?\s*)?(\d+\s+of\s+\d{4})", re.I)
TARGET = re.compile(r"^\s*(\d+)\.\s+in page\s+(\d+)\b", re.I | re.M)


def cite(authorities, family_file, address_file):
    families = {row["title"]: row["jurisdiction"] for row in csv_records(family_file)}
    addresses = {(row["jurisdiction"], row["section"]): row for row in csv_records(address_file)}
    for row in csv_records(authorities):
        if row["snapshot_result"] != "parent_outside_index":
            continue
        citation = row["citation"]
        match = DIRECT.fullmatch(citation.strip())
        if not match:
            continue
        title = normalized(f"{match[3]} {match[4]}".replace("&", " and "))
        jurisdiction = families.get(title)
        if not jurisdiction:
            continue
        source = row["source"]
        if title == "state goods and services tax act 2017" and not source.startswith("states/jharkhand/gazette/"):
            continue
        section = match[1].upper()
        entry = addresses.get((jurisdiction, section), {})
        _, found, tail = row["recital"].partition(citation)
        if not found:
            raise ValueError(f"Missing citation in recital in {source}")
        number = RECITAL_NUMBER.match(tail)
        yield (source, citation, title, jurisdiction, section, row["cited_subsection"].upper(),
               " ".join(number[1].split()) if number else "",
               entry.get("document", ""), entry.get("pdf_page", ""), entry.get("topic", ""),
               entry.get("result", "dated statute or amendment required"))


def scan(authorities, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    for row in csv_records(data / "parent-addresses.csv"):
        if row["document"] and not re.search(row["pattern"], selected[row["document"]][int(row["pdf_page"])], re.I):
            raise ValueError(f"Unmatched statute evidence {row['jurisdiction']} {row['section']}")
    addresses = list(cite(authorities, data / "families.csv", data / "parent-addresses.csv"))
    totals = Counter((r[3], r[-1]) for r in addresses)
    corrigendum = read_pages((documents / "karnataka-2026-corrigendum.txt").read_text())
    changed = [(int(match[1]), page, int(match[2])) for page, body in corrigendum.items() for match in TARGET.finditer(body)]
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "authority-resolutions.csv", ("source", "citation", "extracted_act_title", "jurisdiction",
              "section", "cited_subsection", "recital_act_number", "parent_document", "parent_pdf_page", "subject",
              "result"), addresses)
    write_csv(output / "authority-totals.csv", ("jurisdiction", "result", "citations"),
              ((*key, count) for key, count in sorted(totals.items())))
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "corrigendum-targets.csv", ("item", "corrigendum_page", "original_rules_page"), changed)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("authorities", "documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
