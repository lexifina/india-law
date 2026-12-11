"""Resolve enabling-authority addresses in four central Gazette citation families."""

import argparse
from collections import Counter
import json
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import normalized, write_csv


PARENTS = {
    "environment protection act 1986": ("environment", (29, 1986)),
    "bureau of indian standards act 2016": ("bis", (11, 2016)),
    "foreign trade development and regulation act 1992": ("foreign-trade", (22, 1992)),
    "essential commodities act 1955": ("essential-commodities", (10, 1955)),
}
CITATION = re.compile(r"section\s+(\d+[a-z]*)\s*(?:\([^)]*\))?\s*,?\s+of\s+(?:the\s+)?(.+)", re.I)
NUMBER_YEAR = re.compile(r"\s*\(\s*(?:(?:Central\s+)?Act\s+|No\.?\s*)*(\d+)\s+of\s+(\d{4})\s*\)", re.I)


def act_number(row):
    recital = row["recital"]
    citation = row["citation"]
    offset = recital.find(citation)
    if offset == -1:
        raise ValueError(f"Missing citation in recital in {row['source']}")
    match = NUMBER_YEAR.match(recital, offset + len(citation))
    return tuple(map(int, match.groups())) if match else None


def resolve(authorities, registry, observations):
    sections = {(row["family"], row["section"]): row for row in csv_records(registry)}
    original_numbers = {row["source"]: row["printed_act_number"] for row in csv_records(observations)}
    for row in csv_records(authorities):
        if row["snapshot_result"] != "parent_outside_index" or not row["source"].startswith("central/gazette/"):
            continue
        parsed = CITATION.fullmatch(row["citation"].strip())
        if not parsed:
            continue
        parent = normalized(parsed[2].replace("&", " and "))
        if parent not in PARENTS:
            continue
        family, expected_number = PARENTS[parent]
        section = parsed[1].lower()
        record = sections.get((family, section))
        if record is None:
            raise ValueError(f"Unreviewed section {family} {section} in {row['source']}")
        subsection = row["cited_subsection"]
        if subsection and subsection.casefold() not in record["reviewed_subsections"].casefold().split():
            raise ValueError(f"Unreviewed subsection in {row['source']}: {row['citation']}")
        citation_number = act_number(row)
        printed_number = original_numbers.get(row["source"], "")
        if citation_number is None:
            number_status = "no Act number extracted"
        elif citation_number == expected_number:
            number_status = "extracted Act number agrees"
        elif printed_number == " of ".join(map(str, expected_number)):
            number_status = "printed number agrees; extracted year differs"
        elif printed_number:
            number_status = "original Gazette confirms mismatched number"
        else:
            number_status = "Act number in extracted text requires original"
        yield (family, row["source"], row["citation"], section, subsection, record["printed_subject"],
               record["source_locator"], record["address_result"],
               " of ".join(map(str, citation_number)) if citation_number else "", printed_number, number_status)


def scan(authorities, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    resolutions = list(resolve(authorities, data / "parent-address-checklist.csv", data / "original-number-observations.csv"))
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "authority-resolutions.csv", ("family", "source", "citation", "section", "subsection",
              "printed_subject", "source_locator", "address_result", "extracted_act_number", "printed_act_number",
              "act_number_status"), resolutions)
    summary = Counter((row[0], row[3], row[4], row[7]) for row in resolutions)
    write_csv(output / "authority-group-totals.csv", ("family", "section", "subsection", "result", "mentions"),
              ((*key, count) for key, count in sorted(summary.items())))
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)
    print(json.dumps({"family_counts": dict(Counter(row[0] for row in resolutions)), "section_groups": len(summary),
                      "number_status": dict(Counter(row[-1] for row in resolutions))}, sort_keys=True))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("authorities", "documents", "data", "output"):
        parser.add_argument(name, type=Path)
    scan(**vars(parser.parse_args()))
