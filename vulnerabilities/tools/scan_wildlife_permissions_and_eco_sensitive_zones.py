"""Replay wildlife permission and Eco-Sensitive Zone source checks."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\b(?:wild\s*life\s*\(protection\)\s+(?:amendment\s+)?act|national\s+board\s+for\s+wild\s*life|"
    r"eco[-\s]+sensitive\s+zones?|tiger\s+(?:reserves?|conservation)|"
    r"(?:wildlife|wild\s+life)\s+sanctuar(?:y|ies)|living\s+animal\s+species\s*\(reporting|"
    r"breeders\s+of\s+species\s+licen[cs]e|scheduled\s+specimen)\b",
    re.I,
)
CHECKS = {
    "territorial coverage and designation": re.compile(
        r"\b(?:intention|notifi(?:ed|cation)|buffer|fringe|boundar(?:y|ies)|linking\s+area)\b", re.I,
    ),
    "permission and authority": re.compile(
        r"\b(?:wild\s*life\s+(?:warden|clearance)|prior\s+approval|permit|consultation|"
        r"standing\s+committee|scientific\s+authority)\b", re.I,
    ),
    "phase and time limit": re.compile(
        r"\b(?:within\s+(?:a\s+period\s+of\s+)?(?:\d+|one|seven|fifteen|thirty|sixty|ninety)|"
        r"on\s+receipt|commencement|from\s+the\s+date|appeal)\b", re.I,
    ),
    "registration and review": re.compile(
        r"\b(?:registration\s+certificate|scheduled\s+specimen|physical\s+verification|"
        r"pre[- ]convention|non[- ]detriment|introduction\s+from\s+(?:the\s+)?sea|"
        r"opportunity\s+of\s+being\s+heard)\b", re.I,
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
