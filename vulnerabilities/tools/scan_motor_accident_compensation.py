"""Replay source checks for motor-accident claims and the Motor Vehicle Accident Fund."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\b(?:motor\s+vehicle(?:s|\s*\(amendment\))\s+act|motor\s+vehicles?\s+accident\s+fund|"
    r"motor\s+accidents?\s+claims?\s+tribunals?|"
    r"hit[\s-]+and[\s-]+run\s+(?:motor\s+)?accidents?|pm[\s-]*rahat|"
    r"cashless\s+treatment\s+(?:of|for)\s+road\s+accident)\b",
    re.I,
)
CHECKS = {
    "accident reports and claim filing": re.compile(
        r"\b(?:first\s+accident\s+report|interim\s+accident\s+report|detailed\s+accident\s+report|"
        r"e[-\s]*dar|annexure\s*[-–]?\s*xiii|limitation|claim\s+petition)\b", re.I,
    ),
    "compensation and offsets": re.compile(
        r"\b(?:compensation|ex\s+gratia|grievous\s+hurt|solatium|no[-\s]+fault|refun\w+|"
        r"reimbursement|insurer|insurance\s+company)\b", re.I,
    ),
    "treatment and interim relief": re.compile(
        r"\b(?:cashless|golden\s+hour|hospital|stabili[sz]ation|"
        r"interim\s+(?:relief|compensation)|uninsured\s+vehicles?)\b", re.I,
    ),
    "legal changes and procedure": re.compile(
        r"\b(?:shall\s+be\s+omitted|shall\s+be\s+substituted|come\s+into\s+force|"
        r"jurisdiction|limitation|appeal|commencement|claimant)\b", re.I,
    ),
}


def scan(corpus, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    units = list(labelled_units(selected, data / "labelled-units.csv"))

    counts = Counter()
    mentions = []
    for category, path, body in inventory(corpus, SCOPES):
        counts[category] += 1
        if not SUBJECT.search(body):
            continue
        published = DATE.search(body.split("\n---\n", 1)[0])
        for check, pattern in CHECKS.items():
            frequency = sum(1 for _ in pattern.finditer(body))
            if frequency:
                mentions.append((category, path, published[1] if published else "", check, frequency))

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
