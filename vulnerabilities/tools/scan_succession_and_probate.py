"""Replay succession source checks and screen the pinned Indian legislation corpus."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\b(?:Indian\s+Succession\s+Act|Hindu\s+Succession\s+Act|"
    r"letters\s+of\s+administration|succession\s+certificate|"
    r"testamentary\s+(?:succession|jurisdiction)|inventory\s+proceedings?|"
    r"probate\s+(?:of\s+(?:(?:a|the)\s+)?will|proceedings?)|"
    r"administrator[s’'\-\s]+general)\b",
    re.I,
)
CHECKS = {
    "repeal and territorial scope": re.compile(
        r"\b(?:omitted|repealed|amend\w+|domicile|Jammu\s+and\s+Kashmir|"
        r"commenc\w+|crystalli[sz]\w+)\b", re.I,
    ),
    "proof and attestation": re.compile(
        r"\b(?:probate|attest\w+|witness\w*|registered\s+will|"
        r"codicil|letters\s+of\s+administration|representative\s+title)\b", re.I,
    ),
    "certificate and procedure": re.compile(
        r"\b(?:certificate|revok\w+|debts?\s+or\s+securities|"
        r"citation|administration|notar\w+|inventory|jurisdiction)\b", re.I,
    ),
    "intestate distribution": re.compile(
        r"\b(?:intestat\w+|coparcen\w+|partition|survivorship|"
        r"pre[-\s]deceased|heirship|inherit\w+)\b", re.I,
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
