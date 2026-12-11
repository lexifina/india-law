"""Index the Water Act rollout, consent instruments and state adoption dates."""

import argparse
from collections import Counter
import csv
from datetime import date
import hashlib
from pathlib import Path
import re

from scan_civil_aviation_transition import index_units
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, excerpt, inventory
from scan_telecom_authorisation import SCOPES, flattened


NUMBERED = {
    "water-amendment-2024.pdf": ("amendment section", 15),
    "water-inquiry-2024.pdf": ("inquiry rule", 7),
    "water-consent-2025.pdf": ("consent paragraph", 18),
    "water-consent-amendment-2026.pdf": ("amendment paragraph", 16),
    "fund-rules-2026.pdf": ("fund rule", 9),
}
FORM_LABELS = {
    "water-inquiry-2024.pdf": {"I", "II", "III"},
    "water-consent-2025.pdf": {"I", "II"},
    "fund-rules-2026.pdf": {"I", "II(A)", "II(B)", "III"},
}
FORM = re.compile(r"^\s*FORM\s*[-–—]?\s*(III|II|I)(\s*\([ab]\))?\s*$", re.I)
WATER_TITLE = r"\bWater\s*\(Prevention\s+(?:and|&)\s+Control\s+of\s+Pollution\)\s*"
SUBJECT = re.compile(WATER_TITLE + r"(?:(?:Amendment\s+)?Act\s*,?\s*(?:1974|2024)|\(Manner of Holding Inquiry)", re.I)
ADOPTION = re.compile(WATER_TITLE + r"Amendment\s+Act\s*,?\s*2024", re.I)
DEPENDENCIES = {
    "adoption trigger": re.compile(r"\b(?:date of such adoption|from the date of publication of this notification)\b", re.I),
    "consent authority": re.compile(r"\b(?:section\s*27A|all states and union territories)\b", re.I),
    "consent time or fee reference": re.compile(r"\b(?:before expiry of the period|until it is cancelled|till it is cancelled|limit prescribed in para 5\(1\))", re.I),
    "appeal or non-payment": re.compile(r"\b(?:section\s*45[CE]|ninety days of such imposition)\b", re.I),
    "fund cross-reference": re.compile(r"\b(?:section\s+16 of the (?:Act|Environment)|respective State Legislatures)\b", re.I),
}


def jurisdiction_dates(path):
    with path.open(encoding="utf-8", newline="") as stream:
        records = list(csv.DictReader(stream))
    kinds = Counter(row["kind"] for row in records)
    if kinds != {"state": 28, "union territory": 8} or len({row["jurisdiction"] for row in records}) != 36:
        raise ValueError("Expected all 28 states and 8 Union territories, each listed once")
    for row in records:
        adoption, notification, gazette, executive = (
            date.fromisoformat(row[key]) if row[key] else None
            for key in ("recorded_adoption_date", "notification_date", "printed_gazette_date", "executive_effective_date")
        )
        if not adoption:
            continue
        gaps = tuple((event - adoption).days if event else "" for event in (notification, gazette, executive))
        yield row["jurisdiction"], row["recorded_adoption_date"], *gaps, row["source"]


def scan(corpus, documents, manifest, jurisdictions, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        sources = list(csv.DictReader(stream))
    coverage, units, forms, candidates = [], [], [], []
    for record in sources:
        name = record["document"]
        path = documents / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected PDF bytes: {name}")
        pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
        start, stop = int(record["first_page"]), int(record["last_page"])
        coverage.append((name, len(pages), start, stop, sum(bool(pages[n].strip()) for n in range(start, stop + 1))))
        if name in NUMBERED:
            kind, count = NUMBERED[name]
            headings, _ = index_units(name, pages, kind, start, stop, count)
            units.extend(headings)
        found = []
        for number in range(start, stop + 1):
            if name in FORM_LABELS:
                for line, body in enumerate(pages[number].splitlines(), 1):
                    if match := FORM.fullmatch(body):
                        label = (match[1] + (match[2] or "").strip()).upper()
                        found.append((name, label, number, line))
            text = flattened(pages[number])
            for topic, pattern in DEPENDENCIES.items():
                for match in pattern.finditer(text):
                    candidates.append((name, number, topic, excerpt(text, match.start(), match.end())))
        if name in FORM_LABELS and Counter(row[1] for row in found) != Counter(FORM_LABELS[name]):
            raise ValueError(f"Unexpected form layout in {name}: {found}")
        forms.extend(found)

    date_rows = list(jurisdiction_dates(jurisdictions))
    corpus_counts = Counter()
    mentions = []
    for category, source, body in inventory(corpus, SCOPES):
        corpus_counts[category] += 1
        if matches := list(SUBJECT.finditer(body)):
            first = matches[0]
            published = DATE.search(body.split("\n---\n", 1)[0])
            mentions.append((category, source, published[1] if published else "", len(matches),
                             bool(ADOPTION.search(body)), excerpt(body, first.start(), first.end())))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "numbered-index.csv", ("document", "kind", "label", "pdf_page", "line"), units)
    write_csv(output / "form-index.csv", ("document", "form", "pdf_page", "line"), forms)
    write_csv(output / "pdf-coverage.csv", ("document", "pdf_pages", "first_page", "last_page", "pages_with_extracted_text"), coverage)
    write_csv(output / "dependency-candidates.csv", ("document", "pdf_page", "topic", "context"), candidates)
    write_csv(output / "date-comparisons.csv", ("jurisdiction", "recorded_adoption_date", "days_to_notification",
                                                "days_to_printed_gazette", "days_to_executive_effective_date", "source"), date_rows)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(group, corpus_counts[group]) for group, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions", "names_2024_amendment", "first_context"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("corpus", "documents", "manifest", "jurisdictions", "output"):
        parser.add_argument(argument, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.jurisdictions, args.output)
