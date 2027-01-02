"""Resolve citations to the Motor Vehicles Act against a reviewed section register."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import DIRECT, normalized, write_csv


ACT_NUMBER = re.compile(r"[\s,]*\(\s*(?:Central\s+)?(?:Act\s+)?(\d+\s+of\s+\d{4})\s*\)", re.I)
LABEL = re.compile(r"\(\s*([a-z0-9]+)\s*\)", re.I)


def resolve(authorities, registry, observations):
    sections = {row["section"]: row for row in csv_records(registry)}
    original_findings = {row["source"]: row["observation"] for row in csv_records(observations)}
    for row in csv_records(authorities):
        if row["snapshot_result"] != "parent_outside_index":
            continue
        citation = row["citation"]
        match = DIRECT.fullmatch(citation.strip())
        if not match or normalized(f"{match[3]} {match[4]}") != "motor vehicles act 1988":
            continue
        section = match[1].upper()
        inline = LABEL.findall(match[2].upper())
        subsection = inline[0] if inline else row["cited_subsection"].upper()
        clause = inline[1] if len(inline) == 2 else ""
        entry = sections[section]
        if len(inline) > 2 or subsection and subsection not in entry["subsections"].split():
            raise ValueError(f"Unreviewed subsection in {row['source']}: {citation}")
        if clause and f"{subsection}.{clause}" not in entry["nested_addresses"].split():
            raise ValueError(f"Unreviewed nested address in {row['source']}: {citation}")
        _, found, rest = row["recital"].partition(citation)
        if not found:
            raise ValueError(f"Missing citation in {row['source']}")
        number = ACT_NUMBER.match(rest)
        yield (row["source"], citation, section, subsection, clause, entry["subject"], entry["pdf_pages"],
               " ".join(number[1].split()) if number else "", original_findings.get(row["source"], ""))


def scan(authorities, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    rows = list(resolve(authorities, data / "parent-addresses.csv", data / "original-observations.csv"))
    totals = Counter(row[2:5] for row in rows)
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "authority-resolutions.csv", ("source", "citation", "section", "subsection", "clause",
              "subject", "principal_act_pdf_pages", "recital_act_number", "source_observation"), rows)
    write_csv(output / "authority-group-totals.csv", ("section", "subsection", "clause", "mentions"),
              ((*key, count) for key, count in sorted(totals.items())))
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("authorities", "documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
