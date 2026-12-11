"""Index railway amendments and compare selected passenger and claims provisions."""

import argparse
from collections import Counter
import csv
import hashlib
import html
from pathlib import Path
import re

from scan_civil_aviation_transition import index_units
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, inventory
from scan_telecom_authorisation import SCOPES, flattened


NUMBERED = {
    "amendment-2025.pdf": ("Railways Act amending section", 1, 3, 4),
    "refund-amendment-2026.pdf": ("refund amending rule", 3, 3, 5),
    "claims-venue-rule-2020.pdf": ("claims venue amending rule", 3, 3, 2),
    "claims-amendment-2024.pdf": ("claims territory amending rule", 3, 4, 3),
    "cleanliness-amendment-2026.pdf": ("cleanliness amending rule", 2, 2, 2),
}
SUBJECT = re.compile(
    r"\bRailway\s+Claims\s+Tribunal\b|\bRailways\s*\(\s*Amendment\s*\)\s*Act\s*,?\s*2025\b"
    r"|\bIndian\s+Railway\s+Board\s+Act\s*,?\s*1905\b"
    r"|\bRailway\s+Passengers\s*\(\s*Cancellation\s+of\s+Tickets?\s+and\s+Refund\s+of\s+Fare\s*\)",
    re.I,
)
REFUND_HTML = {
    "irctc-cancellation.html": (
        "IRCTC general e-ticket help",
        (
            r"more than\s+(\d+)\s+hrs",
            r"within\s+48\s+hrs\s+and\s+up\s+to\s+(\d+)\s+hours",
            r"TDR\s+not\s+filed\s+online\s+upto\s+(four)\s+hours",
        ),
    ),
    "refund-english-guide.html": (
        "New India Samachar English",
        (r"have been revised\s+to\s+(\d+),\s*(\d+),\s*and\s*(\d+)\s+hours",),
    ),
    "pib-refund-announcement.html": (
        "March Ministry of Railways announcement",
        (r"revised to (\d+), (\d+), and (\d+) hours",),
    ),
}
TEXT_CHECKS = {
    "pib-refund-announcement.html": (
        (None, "general e-ticket announcement", r"TDR\) for e-tickets has been removed"),
    ),
    "irctc-refund-guide.pdf": (
        (4, "delay claim requires TDR", r"TDR is filed online before the actual departure of the train"),
    ),
    "claims-venue-rule-2020.pdf": (
        (3, "Rule 8 compensation references", r"under section 124 or 124-A of the Railways Act"),
    ),
    "railways-act-current.pdf": (
        (13, "section 2(36) regulations", r"regulations made by the Railway Rates Tribunal"),
        (14, "section 2(40) Tribunal", r"Tribunal referred to in section 33"),
        (27, "section 33 Chapter VII tribunal", r"Tribunal.—The Railway Claims Tribunal established"),
        (29, "section 48 regulation power", r"make regulations consistent with this Act and rules"),
    ),
}
WORDS = {"four": 4, "eight": 8, "twelve": 12, "forty eight": 48, "seventy-two": 72}


def source_hours(text, patterns):
    values = []
    for pattern in patterns:
        match = re.search(pattern, text, re.I)
        if not match:
            raise ValueError(f"Missing passenger instruction: {pattern}")
        values.extend(int(value) if value.isdecimal() else WORDS[value.lower()] for value in match.groups())
    return values


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        sources = list(csv.DictReader(stream))
    coverage, headings, windows, checks = [], [], [], []
    for record in sources:
        name = record["document"]
        path = documents / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected source bytes: {name}")
        if name in REFUND_HTML:
            raw = path.read_text(encoding="utf-8", errors="replace")
            document = {None: flattened(html.unescape(re.sub(r"<[^>]+>", " ", raw)))}
            label, patterns = REFUND_HTML[name]
            windows.append((label, *source_hours(document[None], patterns)))
        else:
            pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
            first, last = int(record["first_page"]), int(record["last_page"])
            selection = {page: pages[page] for page in range(first, last + 1)}
            document = {page: flattened(body) for page, body in selection.items()}
            live = sum(bool(body) for body in document.values())
            coverage.append((name, len(pages), first, last, live))
            if name in NUMBERED:
                kind, begin, end, count = NUMBERED[name]
                items, _ = index_units(name, selection, kind, begin, end, count)
                headings.extend(items)
        if name == "refund-amendment-2026.pdf":
            values = source_hours(document[3], (r"more than (seventy-two) hours", r"upto (eight) hours"))
            windows.append(("Vande Bharat Sleeper confirmed ticket rule", values[0], "", values[1]))
        if name == "irctc-refund-guide.pdf":
            values = source_hours(f"{document[1]} {document[2]}", (
                r"more than (forty eight) hours", r"and upto (twelve) hours", r"and upto (four) hours",
            ))
            windows.append(("IRCTC guide for ordinary confirmed tickets", *values))
        for page, label, pattern in TEXT_CHECKS.get(name, ()):
            match = re.search(pattern, document[page], re.I)
            if not match:
                raise ValueError(f"Missing source wording in {name}: {label}")
            checks.append((name, page, label, match[0]))

    scopes = Counter()
    mentions = []
    for category, path, body in inventory(corpus, SCOPES):
        scopes[category] += 1
        if matches := SUBJECT.findall(body):
            published = DATE.search(body.split("\n---\n", 1)[0])
            mentions.append((category, path, published[1] if published else "", len(matches)))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv", ("document", "pdf_pages", "first_page", "last_page", "pages_with_extracted_text"),
              coverage)
    write_csv(output / "numbered-index.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "refund-windows.csv", ("source", "first_window_hours", "middle_window_hours", "last_window_hours"),
              windows)
    write_csv(output / "text-checks.csv", ("document", "pdf_page", "provision", "matched_text"), checks)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(group, scopes[group]) for group, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
