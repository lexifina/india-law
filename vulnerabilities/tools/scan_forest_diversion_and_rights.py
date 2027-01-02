"""Replay forest diversion and forest-rights source checks."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\b(?:forest\s+rights|forest\s+land\s+diversion|forest\s+clearance|forest\s+conservation|"
    r"van\s*\(sanrakshan\s+evam\s+samvardhan|compensatory\s+afforestation|deemed\s+forest|"
    r"godavarman|community\s+forest\s+resourc(?:e|es))\b",
    re.I,
)
CHECKS = {
    "land status and exclusions": re.compile(
        r"\b(?:government\s+records?|deemed\s+forest|notified\s+forest|master\s+plan|exempt(?:ions?|ed)?)\b", re.I,
    ),
    "approval and supervision": re.compile(
        r"\b(?:in[- ]principle|working\s+permission|stage\s*[-–]?\s*(?:I|II)|inspection|re[- ]listing)\b", re.I,
    ),
    "rights and petitions": re.compile(
        r"\b(?:gram\s+sabha|forest\s+rights\s+committee|petition|vesting|verification|resettlement)\b", re.I,
    ),
    "funds and records": re.compile(
        r"\b(?:compensatory\s+afforestation|canopy\s+density|land\s+bank|mutation|record\s+updation)\b", re.I,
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
