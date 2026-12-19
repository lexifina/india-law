"""Replay medical-products source checks and screen the India Law corpus."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources, index_units
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\b(?:Drugs\s+and\s+Cosmetics\s+Act|Drugs\s+Rules\s*,?\s*1945"
    r"|Medical\s+Devices\s+Rules|Cosmetics\s+Rules\s*,?\s*2020|CDSCO)\b",
    re.I,
)
CHECKS = {
    "statutory penalties and compounding": re.compile(
        r"\b(?:section\s+32B|section\s+30A|section\s+33[- ]?I|section\s+33J"
        r"|compounding\s+authorit(?:y|ies)|adjudicating\s+officer)\b",
        re.I,
    ),
    "debarment": re.compile(r"\b(?:debarment|122\s*DBA|150L)\b", re.I),
    "device licensing and application": re.compile(
        r"\b(?:loan\s+licen[cs]e|Ninth\s+Schedule|Form\s+MD\s*[-–]?\s*\d+"
        r"|medical\s+devices?\s+testing\s+laborator(?:y|ies))\b",
        re.I,
    ),
    "cosmetic registration and appeal": re.compile(
        r"\b(?:Form\s+COS\s*[-–]?\s*\d+[A-Z]?|cosmetic.{0,35}registration\s+certificate)",
        re.I,
    ),
}
DEBARMENT_RULE = re.compile(
    r"\b(29B|66B|84F|93A|122\s*DBA|122Q|150L)\.\s+Debarment of applicant under this Part\.",
    re.I,
)
APPEAL = re.compile(r"within thirty days from the receipt of the order", re.I)
DEBARMENT_GAZETTE = "drugs-debarment-2026.pdf"


def debarment_inventory(selected):
    for page, text in selected[DEBARMENT_GAZETTE].items():
        parts = DEBARMENT_RULE.split(text)
        for rule, wording in zip(parts[1::2], parts[2::2]):
            label = rule.replace(" ", "").upper()
            appeal = "present" if APPEAL.search(wording) else "absent"
            yield DEBARMENT_GAZETTE, page, label, appeal


def scan(corpus, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    numbered = list(index_units(selected, data / "numbered-pages.csv"))
    numbered.extend(labelled_units(selected, data / "labelled-units.csv"))
    appeals = list(debarment_inventory(selected))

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
    write_csv(output / "debarment-appeal-inventory.csv", ("document", "pdf_page", "rule",
              "express_thirty_day_appeal"), appeals)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(category, counts[category]) for category, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "check", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    arguments = parser.parse_args()
    scan(arguments.corpus, arguments.documents, arguments.data, arguments.output)
