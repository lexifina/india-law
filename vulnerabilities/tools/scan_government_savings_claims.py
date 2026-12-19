"""Replay government savings claims source checks against the pinned legal corpus."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\b(?:Government\s+Savings\s+(?:Promotion|Banks?)\b|Public\s+Provident\s+Fund"
    r"|Sukanya\s+Samriddhi|Senior\s+Citizen.{0,5}\s+Savings\s+Scheme|Kisan\s+Vikas\s+Patra"
    r"|National\s+Savings\s+(?:Certificates?|Time\s+Deposit|\(?Monthly\s+Income|Recurring\s+Deposit)"
    r"|Mahila\s+Samman\s+Savings\s+Certificate|Post\s+Office\s+Savings\s+(?:Bank|Account))",
    re.I,
)
CHECKS = {
    "nomination and guardianship": re.compile(r"\b(?:nomination|nominee|guardian|trustee)\b", re.I),
    "deceased and missing holders": re.compile(
        r"\b(?:deceased|death of (?:the )?(?:depositor|account holder)|missing (?:person|depositor)s?)\b", re.I
    ),
    "claim documents": re.compile(
        r"\b(?:succession certificate|heir certificate|bond of indemnity|Form\s*[-–]?\s*(?:10|11|13|14|15|60|97))\b",
        re.I,
    ),
    "maturity and continuation": re.compile(
        r"\b(?:premature closure|after maturity|eligible balance|non-repatriation)\b", re.I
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
    for argument in ("corpus", "documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    arguments = parser.parse_args()
    scan(arguments.corpus, arguments.documents, arguments.data, arguments.output)
