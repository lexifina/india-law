"""Index gazetted mutual fund regulations, circular paragraphs and published references."""

import argparse
from collections import Counter
import csv
import hashlib
from pathlib import Path
import re

from scan_civil_aviation_transition import index_units
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, excerpt, inventory
from scan_telecom_authorisation import SCOPES, flattened


MASTER = "master-circular.pdf"
REGULATIONS = {
    "enacted.pdf": (122, 188),
    "july-consolidated.pdf": (1, 66),
    "october-consolidated.pdf": (1, 66),
}
PARAGRAPH = re.compile(r"^\s*(\d+(?:\.\d+){1,4})\.(?:[ \t]|$)", re.M)
REFERENCE = re.compile(r"\bpara(?:graph)?s?\.?\s+(\d+(?:\.\d+){1,4})(?!\d|\.\d)", re.I)
NOTIFICATION = re.compile(r"\bSEBI/LAD-?\s*NRO/GN/2026/\d+\b", re.I)
SUBJECT = re.compile(
    r"\bmutual\s+funds?\s*\)\s*(?:\((?:second\s+)?amendment\)\s*)?regulations\s*,?\s*(?:1996|2026)\b"
    r"|\bMaster\s+Circular\s+for\s+Mutual\s+Funds\b"
    r"|\binfrastructure\s+debt\s+fund\s+schemes?\b",
    re.I,
)


def check_master(pages):
    headings = [
        (MASTER, "master circular paragraph", match[1], page, body.count("\n", 0, match.start(1)) + 1)
        for page, body in pages.items() if 8 <= page <= 315
        for match in PARAGRAPH.finditer(body)
    ]
    indexed = {row[2] for row in headings}
    references = []
    for page, body in pages.items():
        if not 8 <= page <= 315:
            continue
        text = flattened(body)
        for match in REFERENCE.finditer(text):
            references.append((page, match[1], match[1] in indexed, excerpt(text, *match.span())))
    return headings, references


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        sources = list(csv.DictReader(stream))
    coverage, headings, references, notifications = [], [], [], []
    for record in sources:
        name = record["document"]
        path = documents / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected PDF bytes: {name}")
        pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
        first, last = int(record["first_page"]), int(record["last_page"])
        selection = {page: pages[page] for page in range(first, last + 1)}
        live = sum(bool(body.strip()) for body in selection.values())
        coverage.append((name, len(pages), first, last, live))
        if name in REGULATIONS:
            indexed, _ = index_units(name, selection, "regulation", *REGULATIONS[name], 85)
            headings.extend(indexed)
        if name == MASTER:
            indexed, references = check_master(selection)
            headings.extend(indexed)
        for page, body in selection.items():
            for match in NOTIFICATION.finditer(flattened(body)):
                notifications.append((name, page, match[0].replace(" ", "")))

    scopes = Counter()
    mentions = []
    for category, source, body in inventory(corpus, SCOPES):
        scopes[category] += 1
        if count := len(SUBJECT.findall(body)):
            published = DATE.search(body.split("\n---\n", 1)[0])
            mentions.append((category, source, published[1] if published else "", count))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "numbered-index.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "pdf-coverage.csv", ("document", "pdf_pages", "first_page", "last_page", "pages_with_extracted_text"),
              coverage)
    write_csv(output / "paragraph-references.csv", ("pdf_page", "target", "heading_indexed", "context"), references)
    write_csv(output / "notification-identities.csv", ("document", "pdf_page", "identifier"), notifications)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(group, scopes[group]) for group, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(argument, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
