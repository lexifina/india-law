"""Reproduce an election-law Gazette citation review from dated source files."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import DIRECT, normalized, write_csv
from scan_trai_authority import check_addresses


ACT_NUMBER = re.compile(r"^[\s,]*(?:\(\s*)?(?:Act\s+(?:No\.?\s*)?)?(\d+\s+of\s+\d+)\b", re.I)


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
        reported_section = section
        subsection = row["cited_subsection"].upper()
        source = row["source"]
        # The official copies print a letter in brackets between 13 and the Act name.
        if act == "RP Act 1950" and section == "13" and match[2].strip().upper() in {"(B)", "(C)"}:
            section += match[2].strip()[1].upper()
        address = addresses.get((act, section, subsection, ""))
        heading = addresses.get((act, section, "", ""))
        if address is None and heading is None:
            raise ValueError(f"No source for {act} {section} {subsection} in {source}")
        _, found, rest = row["recital"].partition(row["citation"])
        if not found:
            raise ValueError(f"Citation is not present in the recital for {source}")
        number = ACT_NUMBER.match(rest)
        printed_number = " ".join(number[1].lower().split()) if number else ""
        if source.endswith("/e.1956.208.md") and section == "147":
            printed_number = "42 of 1951"

        result = "section address located"
        if address is None:
            result = "subsection absent from cited Act"
        elif address["basis"] == "historical":
            result = "historical address verified"
        if reported_section != section:
            result = "section suffix restored"
        if family["title_status"] == "year misread" or source.endswith("/e.1956.220.md"):
            result = "year corrected from Gazette image"
        if printed_number and printed_number != family["act_number"]:
            if address is not None:
                result = "printed Act number differs from Act"
        if source == "states/goa/gazette/2023/09/26/goa-egaz-2324-26-sii.md":
            result = "record and copies identify different issue dates"

        address = address or heading
        yield (source, row["citation"], title, act, reported_section, section, subsection, printed_number,
               address["document"], address["pdf_page"], address["subject"], result)


def scan(authorities, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    addresses = check_addresses(selected, csv_records(data / "parent-addresses.csv"))
    families = {r["title"]: r for r in csv_records(data / "families.csv")}
    review = list(resolve(csv_records(authorities), families, addresses))
    counts = Counter((row[3], row[-1]) for row in review)
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "authority-resolutions.csv", ("source", "citation", "extracted_act_title", "act", "extracted_section",
              "section", "cited_subsection", "recital_act_number", "parent_document", "parent_pdf_page", "subject", "result"), review)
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
