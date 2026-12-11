"""Replay electricity consumer protection and metering source checks."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\b(?:electricity|power\s+supply|power\s+distribution|cgrf|"
    r"smart\s+meters?|time\s+of\s+day\s+tariff|net[-\s]+metering)\b",
    re.I,
)
CHECKS = {
    "connections and parties": re.compile(
        r"\b(?:new\s+connection|reconnection|supply\s+code|distribution\s+licensee|"
        r"sanctioned\s+load|prosumer|auction\s+purchaser|ev\s+charging)\b", re.I,
    ),
    "billing and meter safeguards": re.compile(
        r"\b(?:smart\s+meters?|pre[-\s]*payment|time\s+of\s+day|arrears|"
        r"provisional\s+bill|meter\s+test(?:s|ing)?|net[-\s]+metering|first\s+due)\b", re.I,
    ),
    "timing and commencement": re.compile(
        r"\b(?:days?\s+from|publication|coming\s+into\s+force|"
        r"working\s+hours|amended\s+regulation|draft\s+rules)\b", re.I,
    ),
    "remedies and oversight": re.compile(
        r"\b(?:disconnection|ombudsman|grievance\s+redressal|cgrf|"
        r"compensation|appeal|security\s+deposit|demand\s+note)\b", re.I,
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
