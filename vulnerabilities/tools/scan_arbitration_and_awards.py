"""Replay arbitration source checks and screen the pinned India Law texts."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources, csv_records
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\b(?:arbitration(?:\s+and\s+conciliation)?\s+act|arbitral\s+award|arbitral\s+tribunal|"
    r"arbitration\s+(?:agreement|clause)|sole\s+arbitrator)\b", re.I,
)
CHECKS = {
    "1940 Act": re.compile(r"\b(?:indian\s+)?arbitration\s+act\s*,?\s+1940\b", re.I),
    "appointment and independence": re.compile(
        r"\b(?:sole\s+arbitrator|unilateral(?:ly)?\s+appoint\w*|private\s+panel|"
        r"fifth\s+schedule|seventh\s+schedule|declaration\s+of\s+independence)\b", re.I,
    ),
    "award challenge and appeal": re.compile(
        r"\b(?:set\s+aside\s+(?:an?|the)\s+(?:arbitral\s+)?award|"
        r"section\s+34\s*\(3\)|post[-\s]+award\s+interest|arbitral\s+award\s+shall\s+be\s+final)\b",
        re.I,
    ),
    "time and transition": re.compile(
        r"\b(?:section\s+29A|arbitral\s+proceedings\s+(?:shall\s+)?commenc\w*|"
        r"section\s+85\s*\(2\)|later\s+commencement|remain(?:s|ed)?\s+in\s+force)\b", re.I,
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
            matches = list(pattern.finditer(body))
            if matches:
                start, end = matches[0].span()
                excerpt = " ".join(body[max(0, start - 80):end + 100].split())
                mentions.append((category, path, published[1] if published else "", label, len(matches), excerpt))

    dispositions = list(csv_records(data / "legacy-reference-review.csv"))
    recorded = [row["source"] for row in dispositions]
    flagged = {row[1] for row in mentions if row[3] == "1940 Act"}
    if len(recorded) != len(flagged) or set(recorded) != flagged:
        raise ValueError("The 1940 Act review must account for every matched file once")

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "numbered-units.csv", ("document", "kind", "label", "pdf_page"), units)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(category, counts[category]) for category, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "check", "mentions", "excerpt"),
              mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    arguments = parser.parse_args()
    scan(arguments.corpus, arguments.documents, arguments.data, arguments.output)
