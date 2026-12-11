"""Replay the food-safety licensing audit and find related texts in India Law."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources, csv_records, index_units
from scan_cross_act import write_csv
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\bFood\s+Safety\s+and\s+Standards\s+(?:Authority\s+of\s+India|Act\s*,?\s*2006)"
    r"|\bFood\s+Safety\s+and\s+Standards\s*\(Licensing\s+and\s+Registration"
    r"|\b(?:FoSCoS|FSSAI)\b"
    r"|\bStreet\s+Vendors\s*\(Protection\s+of\s+Livelihood",
    re.I,
)


def labelled_units(selected, manifest):
    for row in csv_records(manifest):
        name = row["document"]
        page = int(row["pdf_page"])
        if not re.search(row["pattern"], selected[name][page], re.I):
            raise ValueError(f"Missing {row['kind']} {row['label']} in {name}, page {page}")
        yield name, row["kind"], row["label"], page


def scan(corpus, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    numbered = list(index_units(selected, data / "numbered-pages.csv"))
    numbered.extend(labelled_units(selected, data / "labelled-units.csv"))

    counts = Counter()
    mentions = []
    for category, path, body in inventory(corpus, SCOPES):
        counts[category] += 1
        frequency = sum(1 for _ in SUBJECT.finditer(body))
        if frequency:
            published = DATE.search(body.split("\n---\n", 1)[0])
            mentions.append((category, path, published[1] if published else "", frequency))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "numbered-units.csv", ("document", "kind", "label", "pdf_page"), numbered)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(category, counts[category]) for category, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    arguments = parser.parse_args()
    scan(arguments.corpus, arguments.documents, arguments.data, arguments.output)
