"""Check additional Gazette occurrences against documented statute pages."""

import argparse
from collections import Counter
from pathlib import Path

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import AUTHORITY_CANDIDATES, write_csv
from scan_gazette_authority_cohorts import AUTHORITY_COLUMNS, resolve, review_key
from scan_trai_authority import check_addresses


def occurrence(row):
    return row["source"], row["offset"]


def scan(authorities, documents, data, output):
    sources, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(sources, data / "source-checklist.csv"))
    families = {row["title"]: row for row in csv_records(data / "families.csv")}
    addresses = check_addresses(sources, csv_records(data / "parent-addresses.csv"))
    manual_rows = csv_records(data / "manual-review.csv")
    manual = {occurrence(row): row for row in manual_rows}
    evidence = {(row[0], row[1], str(row[2])) for row in anchors}
    if len(manual) != len(manual_rows) or any(
        (row["finding"], row["document"], row["pdf_page"]) not in evidence for row in manual_rows
    ):
        raise ValueError("A manual review needs a distinct occurrence and a checked source page")

    matched, used_manual = [], set()
    status_counts = Counter()
    for row in csv_records(authorities):
        if row["snapshot_result"] not in AUTHORITY_CANDIDATES | {"parent_outside_index"}:
            continue
        specific = manual.get(occurrence(row))
        overrides = {review_key(specific): specific} if specific else {}
        if specific is not None and review_key(specific) != review_key(row):
            raise ValueError(f"Reviewed citation changed: {occurrence(row)}")
        # The historical-corpus status is retained in the output. The page-based
        # resolver independently matches a citation to the identified Act.
        for resolved, result in resolve([{**row, "snapshot_result": "parent_outside_index"}], families, addresses, overrides):
            if not resolved:
                continue
            matched.append((row["offset"], row["recital_number"], row["snapshot_result"], *result))
            status_counts[row["snapshot_result"], result[2], result[11]] += 1
            if specific:
                used_manual.add(occurrence(row))
    if used_manual != set(manual):
        raise ValueError(f"Reviewed occurrences missing from output: {set(manual) - used_manual}")

    output.mkdir(parents=True, exist_ok=True)
    header = ("offset", "recital_number", "snapshot_result", *AUTHORITY_COLUMNS)
    write_csv(output / "reviewed-occurrences.csv", header, matched)
    write_csv(output / "structural-dispositions.csv", header, (row for row in matched if row[2] in AUTHORITY_CANDIDATES))
    write_csv(output / "review-totals.csv", ("original_status", "act", "result", "citations"),
              ((*key, count) for key, count in sorted(status_counts.items())))
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", (
        "document", "total_pages", "selected_pages", "selected_page_count", "pages_with_searchable_english",
    ), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("authorities", "documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
