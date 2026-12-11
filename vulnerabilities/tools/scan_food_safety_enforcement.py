"""Replay food-safety enforcement source checks and screen the India Law corpus."""

import argparse
from collections import Counter, defaultdict
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources, index_units
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\bFood\s+Safety\s+(?:and\s+Standards|Officer|Appellate\s+Tribunal)\b|\bFSSAI\b",
    re.I,
)
CHECKS = {
    "adjudication and appeal": re.compile(
        r"\bAdjudicating\s+Officers?\b|\bFood\s+Safety\s+Appellate\s+Tribunal\b",
        re.I,
    ),
    "laboratory and sample analysis": re.compile(
        r"\bFood\s+Analysts?\b|\b(?:notified|referral)\s+(?:food\s+)?laborator(?:y|ies)\b",
        re.I,
    ),
    "officer designation": re.compile(
        r"\bFood\s+Safety\s+Officers?\s+(?:for|appointed|designated|under)\b"
        r"|\bsection\s+37\b.{0,70}\bFood\s+Safety\s+and\s+Standards",
        re.I | re.S,
    ),
    "public health prohibition": re.compile(
        r"\bsection\s+30\s*\(\s*2\s*\)\s*\(\s*a\s*\)", re.I,
    ),
    "food import review": re.compile(
        r"\bFood\s+Safety\s+and\s+Standards\s+\(Import\)"
        r"|\b(?:Food\s+Import\s+Clearance|non[- ]conformance\s+report)\b", re.I,
    ),
}
REGISTRATION = re.compile(
    r"(?<!\w)(\d{1,3}/[NESW]/FSSAI/20\d{2})\s+"
    r"(TC\s*[-–]?\s*\d{3,6}|NABLT[A-Z0-9]+)(?!\w)",
    re.I,
)
REGISTERS = ("lab-validity-november-2026.pdf", "lab-validity-december-2026.pdf")


def registration_collisions(selected):
    for source in REGISTERS:
        records = defaultdict(set)
        for page, body in selected[source].items():
            for registration, certificate in REGISTRATION.findall(body):
                certificate = re.sub(r"^TC\s*[-–]?\s*", "TC-", certificate.upper())
                records[registration.upper()].add((page, certificate))
        for registration, locations in sorted(records.items()):
            certificates = {certificate for _, certificate in locations}
            if len(certificates) > 1:
                for page, certificate in sorted(locations):
                    yield source, registration, certificate, page


def scan(corpus, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    numbered = list(index_units(selected, data / "numbered-pages.csv"))
    numbered.extend(labelled_units(selected, data / "labelled-units.csv"))
    collisions = list(registration_collisions(selected))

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
    write_csv(output / "numbered-units.csv", ("document", "kind", "label", "pdf_page"), numbered)
    write_csv(output / "lab-registration-collisions.csv",
              ("document", "fssai_registration", "nabl_certificate", "pdf_page"), collisions)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(category, counts[category]) for category, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "check", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    arguments = parser.parse_args()
    scan(arguments.corpus, arguments.documents, arguments.data, arguments.output)
