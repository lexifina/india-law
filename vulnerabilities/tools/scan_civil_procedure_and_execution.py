"""Replay civil service and decree execution source checks."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\b(?:Code\s+of\s+Civil\s+Procedure|civil\s+procedure\s+code|"
    r"Commercial\s+Courts\s+Act|Order\s+XXI|district\s+execution\s+cell|"
    r"execution\s+of\s+(?:a\s+)?decree|execution\s+petition)\b", re.I,
)
CHECKS = {
    "service and postal evidence": re.compile(
        r"\b(?:summons|caveat|speed\s+post|registered\s+post|"
        r"proof\s+of\s+delivery|substituted\s+service)\b", re.I,
    ),
    "procedure and limitation": re.compile(
        r"\b(?:limitation|time[-\s]*limit|written\s+statement|"
        r"interim\s+relief|summary\s+judg[em]+nt|injunction|appeal)\b", re.I,
    ),
    "execution measures": re.compile(
        r"\b(?:execution\s+court|executing\s+court|judg[em]+nt[-\s]+debtor|"
        r"decree[-\s]+holder|attachment|sale[-\s]+certificate|delivery\s+of\s+possession)\b", re.I,
    ),
    "versions and court directions": re.compile(
        r"\b(?:omitted|substituted|repealed|amend\w+|notification|"
        r"form\s+no\.?\s*16A|six\s+months|district\s+execution\s+cell)\b", re.I,
    ),
}


def scan(corpus, documents, data, output):
    sources, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(sources, data / "source-checklist.csv"))
    units = list(labelled_units(sources, data / "labelled-units.csv"))

    counts = Counter()
    mentions = []
    for category, path, body in inventory(corpus, SCOPES):
        counts[category] += 1
        if not SUBJECT.search(body):
            continue
        published = DATE.search(body.split("\n---\n", 1)[0])
        for label, pattern in CHECKS.items():
            frequency = sum(1 for _ in pattern.finditer(body))
            if frequency:
                mentions.append((category, path, published[1] if published else "", label, frequency))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "numbered-units.csv", ("document", "kind", "label", "pdf_page"), units)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(category, counts[category]) for category, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "check", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    arguments = parser.parse_args()
    scan(arguments.corpus, arguments.documents, arguments.data, arguments.output)
