"""Index published biodiversity rules, forms and administrative references."""

import argparse
from collections import Counter
import csv
import hashlib
from pathlib import Path
import re

from scan_civil_aviation_transition import index_units
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, inventory
from scan_telecom_authorisation import SCOPES, flattened


NUMBERED = {
    "amendment-2023.pdf": ("amendment section", 1, 15, 43),
    "rules-2024.pdf": ("central rule", 50, 60, 26),
    "benefit-sharing-2025.pdf": ("benefit-sharing regulation", 16, 22, 14),
}
FORMS = {
    "rules-2024.pdf": (61, {str(n) for n in range(1, 17)}),
    "rules-amendment-2025.pdf": (4, {"11", "11A", "12"}),
    "benefit-sharing-2025.pdf": (22, set("ABCDEF")),
}
FORM = re.compile(r"^\s*[“\"]?FORM[ \t]*[-–—]?[ \t]*(\d{1,2}[ \t]*[A-Z]?|[A-F])(?=\s|\(|$)", re.I)
SUBJECT = re.compile(r"\bBiological\s+Diversity\s+(?:\(Amendment\)\s+)?(?:Act|Rules)\s*,?\s*20(?:02|23|24|25)\b"
                     r"|\bNational\s+Biodiversity\s+Authority\b|\bState\s+Biodiversity\s+Board\b", re.I)
REFERENCES = {
    "appeal address": re.compile(r"\bsection\s+52A\b|\bsection\s+55A\b", re.I),
    "notice and penalty references": re.compile(r"\bsub-rule\s*\([236789]\)|\bsection\s+61\b", re.I),
    "fund routing": re.compile(r"\b(?:National Biodiversity Fund|Biodiversity Fund of the State Biodiversity Board)\b", re.I),
    "state filing form": re.compile(r"\bForm[ -]+(?:B|I)\b", re.I),
    "certificate form": re.compile(r"\bForm[ -]+(?:11A|12)\b", re.I),
}


def form_labels(name, pages, first, expected):
    found = []
    for page, body in pages.items():
        if page < first:
            continue
        for number, line in enumerate(body.splitlines(), 1):
            if match := FORM.match(line):
                label = "".join(match[1].upper().split())
                if label in expected:
                    found.append((name, label, page, number))
    if Counter(row[1] for row in found) != Counter(expected):
        raise ValueError(f"Unexpected form layout in {name}: {found}")
    return found


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        sources = list(csv.DictReader(stream))
    coverage, headings, forms, references = [], [], [], []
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
        if name in NUMBERED:
            kind, start, stop, count = NUMBERED[name]
            indexed, _ = index_units(name, selection, kind, start, stop, count)
            headings.extend(indexed)
        if name in FORMS:
            forms.extend(form_labels(name, selection, *FORMS[name]))
        if name == "rules-amendment-2025.pdf":
            for page, body in selection.items():
                for number, line in enumerate(body.splitlines(), 1):
                    if match := re.match(r"^\s*([234])\.\s+(?:For Rule|In the)", line):
                        headings.append((name, "amending entry", match[1], page, number))
        for page, body in selection.items():
            text = flattened(body)
            for topic, pattern in REFERENCES.items():
                for address, total in sorted(Counter(" ".join(hit[0].split()) for hit in pattern.finditer(text)).items()):
                    references.append((name, page, topic, address, total))

    scopes = Counter()
    mentions = []
    for category, source, body in inventory(corpus, SCOPES):
        scopes[category] += 1
        if count := len(SUBJECT.findall(body)):
            published = DATE.search(body.split("\n---\n", 1)[0])
            mentions.append((category, source, published[1] if published else "", count))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "numbered-index.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "form-index.csv", ("document", "form", "pdf_page", "line"), forms)
    write_csv(output / "pdf-coverage.csv", ("document", "pdf_pages", "first_page", "last_page", "pages_with_extracted_text"), coverage)
    write_csv(output / "administrative-references.csv", ("document", "pdf_page", "topic", "address", "occurrences"), references)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(group, scopes[group]) for group, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(argument, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
