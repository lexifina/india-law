"""Replay the public-service instrument and pinned Gazette checks."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_delegated_rules import write_csv


GAZETTE_TERMS = {
    "punjab": "punjab transparency and accountability in delivery of public service",
    "haryana": "haryana right to service",
}


def index_units(selected, data):
    entries = csv_records(data / "unit-checklist.csv")
    expected = {row["group"]: int(row["count"]) for row in csv_records(data / "unit-counts.csv")}
    if Counter(row["group"] for row in entries) != expected:
        raise ValueError("Incorrect numbers of sections, rules or schedule rows")
    if len({(row["group"], row["label"]) for row in entries}) != len(entries):
        raise ValueError("Repeated unit identifiers in the checklist")
    for row in entries:
        document, page = row["document"], int(row["pdf_page"])
        if not re.search(row["pattern"], selected[document][page], re.I):
            raise ValueError(f"Missing {row['group']} {row['label']} in {document}, page {page}")
        yield row["group"], row["label"], document, page


def index_gazette_mentions(corpus):
    for state, term in GAZETTE_TERMS.items():
        for path in sorted((corpus / "states" / state / "gazette").rglob("*.md")):
            body = path.read_text(encoding="utf-8")
            if term not in " ".join(body.lower().split()):
                continue
            front_matter = body.split("\n---\n", 1)[0]
            values = []
            for field in ("published", "number", "subject"):
                hit = re.search(rf"^{field}:[ \t]*(.+)$", front_matter, re.M)
                values.append(hit[1].strip().strip('"') if hit else "")
            yield state, path.relative_to(corpus).as_posix(), *values


def scan(documents, corpus, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    units = list(index_units(selected, data))
    mentions = list(index_gazette_mentions(corpus))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "indexed-units.csv", ("group", "label", "document", "pdf_page"), units)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)
    write_csv(output / "gazette-mentions.csv", ("state", "path", "published", "number", "subject"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("documents", "corpus", "data", "output"):
        parser.add_argument(name, type=Path)
    scan(**vars(parser.parse_args()))
