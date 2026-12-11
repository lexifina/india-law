"""Replay insurance transition checks and locate subject references in India Law."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources, index_units
from scan_cross_act import write_csv
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\b(?:Sabka\s+Bima\s+Sabki\s+Raksha|Insurance\s+Act\s*,?\s*1938"
    r"|Life\s+Insurance\s+Corporation\s+Act\s*,?\s*1956"
    r"|Insurance\s+Regulatory\s+and\s+Development\s+Authority\s+Act\s*,?\s*1999"
    r"|Insurance\s+Ombudsman|foreign\s+reinsurer(?:’s|'s|s)?\s+branch)\b",
    re.I,
)


def scan(corpus, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    numbered = list(index_units(selected, data / "numbered-pages.csv"))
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
