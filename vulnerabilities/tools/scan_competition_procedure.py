"""Replay Competition Act source checks and screen the pinned India Law texts."""

import argparse
from collections import Counter
import csv
import hashlib
import html
from pathlib import Path
import re

from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import CORPUS, DATE, inventory
from scan_telecom_authorisation import flattened


SCOPES = tuple((category, pattern.replace("202[56]/", "")) for category, pattern in CORPUS)
SUBJECT = re.compile(
    r"\bCompetition\s+(?:\(Amendment\)\s+)?Act\s*,?\s*(?:2002|2023)\b"
    r"|\bCompetition\s+Commission\s+of\s+India\b"
    r"|\bCompetition\s+\(Criteria\s+(?:for\s+Exemption\s+of|of)\s+Combinations?\)",
    re.I,
)


def csv_records(path):
    with path.open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))


def numbered_ranges(specification):
    for group in specification.split(","):
        first, _, last = group.partition("-")
        yield from range(int(first), int(last or first) + 1)


def collect_sources(documents, manifest):
    selected, coverage = {}, []
    for record in csv_records(manifest):
        name = record["document"]
        path = documents / name
        raw = path.read_bytes()
        if hashlib.sha256(raw).hexdigest() != record["sha256"]:
            raise ValueError(f"Source changed: {name}")
        if path.suffix == ".pdf":
            pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
            page_numbers = list(numbered_ranges(record["pdf_pages"]))
            selected[name] = {number: flattened(pages[number]) for number in page_numbers}
            searchable = sum(bool(re.search(r"[A-Za-z]{3,}", body)) for body in selected[name].values())
            coverage.append((name, len(pages), record["pdf_pages"], len(page_numbers), searchable))
        else:
            markup = raw.decode("utf-8")
            markup = re.sub(r"<(script|style)\b[^>]*>.*?</\1\s*>", " ", markup, flags=re.I | re.S)
            selected[name] = {None: flattened(html.unescape(re.sub(r"<[^>]*>", " ", markup)))}
    return selected, coverage


def check_anchors(selected, checklist):
    for row in csv_records(checklist):
        name = row["document"]
        page = int(row["pdf_page"]) if row["pdf_page"] else None
        found = re.search(row["pattern"], selected[name][page], re.I) is not None
        if found != (row["expect"] == "present"):
            raise ValueError(f"Unexpected source wording: {name}, page {page}, {row['label']}")
        yield row["finding"], name, page, row["label"], row["expect"]


def index_units(selected, numbering):
    for row in csv_records(numbering):
        name, kind, page = row["document"], row["kind"], int(row["pdf_page"])
        body = selected[name][page]
        identifiers = row["labels"]
        if kind == "form":
            labels = [identifiers]
            locator = re.compile(rf"\bFORM {identifiers}\b")
            if not locator.search(body):
                raise ValueError(f"Missing Form {identifiers} in {name}, page {page}")
        else:
            labels = list(numbered_ranges(identifiers))
            for number in labels:
                if not re.search(rf"(?<![\d.])\b{number}\.(?!\d)\s", body):
                    raise ValueError(f"Missing {kind} {number} in {name}, page {page}")
        for label in labels:
            yield name, kind, label, page


def scan(corpus, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    numbered = list(index_units(selected, data / "numbered-pages.csv"))

    counts = Counter()
    mentions = []
    for category, path, body in inventory(corpus, SCOPES):
        counts[category] += 1
        frequency = sum(1 for _ in SUBJECT.finditer(body))
        if frequency:
            published = DATE.search(body.split("\n---\n", 1)[0])
            mentions.append((category, path, published[1] if published else "", frequency))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "numbered-units.csv", ("document", "kind", "label", "pdf_page"), numbered)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(category, counts[category]) for category, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    arguments = parser.parse_args()
    scan(arguments.corpus, arguments.documents, arguments.data, arguments.output)
