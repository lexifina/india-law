"""Match Gazette citations to verified statutory addresses and exact case reviews."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import DIRECT, normalized, write_csv
from scan_trai_authority import check_addresses


ACT_NUMBER = re.compile(
    r"\s*\(\s*(?:(?:central|tamil nadu|karnataka|punjab|haryana|telangana)\s+)?"
    r"(?:act\s+)?(?:no\.?\s+)?(\d+)\s+of\s+(\d{4})\s*\)", re.I,
)

AUTHORITY_COLUMNS = (
    "source", "citation", "act", "section", "cited_subsection", "verified_section", "verified_subsection",
    "extracted_act_number", "parent_document", "parent_pdf_page", "subject", "result",
    "finding", "gazette_document", "gazette_pdf_page",
)


def review_key(row):
    return row["source"], row["citation"], row["cited_subsection"]


def resolve(authorities, families, addresses, manual):
    for row in authorities:
        if row["snapshot_result"] != "parent_outside_index":
            continue
        match = DIRECT.fullmatch(row["citation"].strip())
        if not match:
            continue
        title = normalized(f"{match[3]} {match[4]}")
        family = families.get(title)
        if family is None:
            continue
        source, citation, subsection = review_key(row)
        if family["source_prefix"] and not source.startswith(family["source_prefix"]):
            continue
        act, section = family["act"], match[1].upper()
        _, found, rest = row["recital"].partition(citation)
        if not found:
            raise ValueError(f"Citation missing from the recital in {source}")
        number = ACT_NUMBER.match(rest)
        recital_number = f"{number[1]} of {number[2]}" if number else ""
        review = manual.get(review_key(row))
        verified_section = review["verified_section"] if review else section
        verified_subsection = review["verified_subsection"] if review else subsection.upper()
        address = addresses.get((act, verified_section, verified_subsection, family["version"]))
        # Some Gazette recitals space and bracket a letter in the section number.
        suffix = re.fullmatch(r"\s*\(([A-Z])\)\s*", match[2])
        if address is None and review is None and not subsection and suffix:
            verified_section = section + suffix[1]
            address = addresses.get((act, verified_section, "", family["version"]))
        if address is None:
            yield False, (source, citation, act, section, subsection, recital_number, "parent address unverified")
            continue
        if (review is None and recital_number and family["act_number"]
                and recital_number != family["act_number"]):
            yield False, (source, citation, act, section, subsection, recital_number, "Act number requires Gazette image")
            continue
        result = review["result"] if review else "section address located"
        yield True, (source, citation, act, section, subsection, verified_section, verified_subsection,
               recital_number, address["document"], address["pdf_page"], address["subject"], result,
               review["finding"] if review else "", review["document"] if review else "",
               review["pdf_page"] if review else "")


def scan(authorities, documents, data, output):
    sources, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(sources, data / "source-checklist.csv"))
    addresses = check_addresses(sources, csv_records(data / "parent-addresses.csv"))
    families = {row["title"]: row for row in csv_records(data / "families.csv")}
    manual_rows = csv_records(data / "manual-review.csv")
    manual = {review_key(row): row for row in manual_rows}
    anchor_locations = {(row[0], row[1], str(row[2])) for row in anchors}
    if len(manual) != len(manual_rows) or any(
        (row["finding"], row["document"], row["pdf_page"]) not in anchor_locations for row in manual_rows
    ):
        raise ValueError("Manual review requires a unique citation and a checked Gazette anchor")

    resolutions, open_rows = [], []
    for resolved, item in resolve(csv_records(authorities), families, addresses, manual):
        if resolved:
            resolutions.append(item)
        else:
            open_rows.append(item)
    used_manual = {(r[0], r[1], r[4]) for r in resolutions if r[12]}
    if used_manual != set(manual):
        raise ValueError(f"Manual review rows missing from resolutions: {set(manual) - used_manual}")

    counts = Counter((row[2], row[11]) for row in resolutions)
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "authority-resolutions.csv", AUTHORITY_COLUMNS, resolutions)
    write_csv(output / "open-cohort-citations.csv", (
        "source", "citation", "act", "section", "cited_subsection", "extracted_act_number", "reason",
    ), open_rows)
    write_csv(output / "authority-totals.csv", ("act", "result", "citations"),
              ((*key, count) for key, count in sorted(counts.items())))
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", (
        "document", "total_pages", "selected_pages", "selected_page_count", "pages_with_searchable_english",
    ), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("authorities", "documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
