"""Replay groundwater permit, compensation and State authority checks."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\b(?:ground[-\s]*water|bhu[-\s]?neer|central\s+ground\s+water\s+authority|"
    r"water\s+resources\s*\(conservation,?\s+regulation\s+and\s+management\)\s+authority)\b",
    re.I,
)
CHECKS = {
    "territorial scope and authority": re.compile(
        r"\b(?:assessment\s+units?|over[-\s]+exploited|ground[-\s]*water\s+authorit\w+|"
        r"notified\s+areas?|district\s+ground\s+water|commencement|jurisdiction)\b", re.I,
    ),
    "permission and renewal": re.compile(
        r"\b(?:no[-\s]+objection\s+certificate|NOC|registration|renewal|exemp\w+|deemed\s+issued|"
        r"piezometers?|water\s+audit|telemetry)\b", re.I,
    ),
    "charges and settlement": re.compile(
        r"\b(?:environmental\s+compensation|ground[-\s]*water\s+charges|"
        r"dispute\s+resolution|relief\s+matrix|late\s+fees?|provisional\s+settlement|tariff)\b", re.I,
    ),
    "process and timing": re.compile(
        r"\b(?:deficiency\s+memo|withdrawal|undertaking|from\s+the\s+date|"
        r"(?:sixty|ninety)\s+days|representation|appeal)\b", re.I,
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
