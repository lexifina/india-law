"""Replay the source checks for bank nominations and deceased-customer claims."""

import argparse
from collections import Counter
from html import unescape
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources, csv_records
from scan_cross_act import write_csv
from scan_maritime_recodification import DATE, inventory
from scan_telecom_authorisation import flattened


SUBJECT = re.compile(
    r"\b(?:Banking\s+Regulation\s+Act|Banking\s+Laws\s*\(Amendment\)\s*Act"
    r"|Banking\s+Companies\s*\(Nomination\)\s*Rules|safe\s+deposit\s+locker"
    r"|deceased\s+(?:depositor|customer)s?)\b",
    re.I,
)
CHECKS = {
    "nomination": re.compile(r"\b(?:nomination|45Z[A-G]|nominee)\b", re.I),
    "settlement or survivorship": re.compile(
        r"\b(?:settlement of claims|survivorship|civil death|safe custody|safe deposit locker)\b", re.I
    ),
    "evidence and discharge": re.compile(
        r"\b(?:succession certificate|letter of administration|bond of surety|full discharge)\b", re.I
    ),
}
PARAGRAPH = re.compile(r"^(\d+)\.\s*(?!\d)(.+)$")
AMOUNT = re.compile(r"Threshold limit.{0,15}means ₹\s*(\d+)\s+lakh", re.I)
ANNEX_TITLE = re.compile(r">Annex\s+([IVX]+)\s*[-–—]\s*([^<]+)</a>", re.I)
FORM_CHECKS = (
    ("non-claiming heir disclaimer", r"Letter of disclaimer\s*/\s*no objection,?\s+as given in",
     r"Letter of disclaimer\s*/\s*no objection"),
    ("deposit surety", r"may also call for a bond of surety,?\s+as given in",
     r"Bond of indemnity\s*/\s*Surety for Deposit Accounts"),
    ("safe custody inventory", r"However, inventory form given in",
     r"Form for Inventory of Articles kept in Safe Custody"),
    ("locker or safe custody indemnity", r"recorded in the Bond of Indemnity as given in",
     r"Bond of Indemnity with respect to delivery of contents"),
)


def rbi_paragraphs(markup, first, last):
    paragraphs = re.findall(r"<p\b[^>]*>(.*?)</p\s*>", markup, re.I | re.S)
    units = {}
    current = None
    for paragraph in paragraphs:
        line = flattened(unescape(re.sub(r"<[^>]+>", " ", paragraph)))
        match = PARAGRAPH.fullmatch(line)
        if match:
            current = int(match[1])
            if current == last + 1:
                break
            if first <= current <= last:
                if current in units:
                    raise ValueError(f"Repeated RBI paragraph {current}")
                units[current] = []
        if current in units:
            units[current].append(line)
    if set(units) != set(range(first, last + 1)):
        raise ValueError(f"Missing RBI paragraphs in {first}–{last}: {set(range(first, last + 1)) - units.keys()}")
    return {number: " ".join(lines) for number, lines in units.items()}


def check_rbi_editions(documents, editions):
    units, thresholds, annexes = [], [], []
    for row in csv_records(editions):
        name = row["document"]
        source = (documents / name).read_text(encoding="utf-8")
        paragraphs = rbi_paragraphs(source, int(row["first_paragraph"]), int(row["last_paragraph"]))
        units.extend((row["bank_class"], name, number) for number in paragraphs)
        all_paragraphs = " ".join(paragraphs.values())
        amount = AMOUNT.search(all_paragraphs)
        if amount is None:
            raise ValueError(f"Missing deposit threshold in {name}")
        wording = [
            next((number for number, body in paragraphs.items() if re.search(pattern, body, re.I)), "")
            for pattern in (
                r"\bis less than the threshold limit\s*, provided",
                r"shall settle the claim up to the threshold limit",
                r"claim amount is above the threshold limit",
            )
        ]
        thresholds.append((row["bank_class"], int(amount[1]) * 100000, *wording))

        titles = {number: unescape(title) for number, title in ANNEX_TITLE.findall(source)}
        for purpose, citation, title in FORM_CHECKS:
            matching_titles = [annex for annex, heading in titles.items() if re.search(title, heading, re.I)]
            if len(matching_titles) != 1:
                raise ValueError(f"Cannot identify table of contents annex for {purpose} in {name}")
            expected, = matching_titles
            for paragraph, body in paragraphs.items():
                for cited in re.findall(citation + r"\s+Annex\s+([IVX]+)\b", body, re.I):
                    annexes.append((row["bank_class"], paragraph, purpose, cited, expected,
                                    "matches" if cited == expected else "mismatch"))
    return units, thresholds, annexes


def scan(corpus, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    units, thresholds, annexes = check_rbi_editions(documents, data / "rbi-editions.csv")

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
    write_csv(output / "rbi-numbered-paragraphs.csv", ("bank_class", "document", "paragraph"), units)
    write_csv(output / "rbi-thresholds.csv", ("bank_class", "default_threshold_rupees",
              "strict_opening_paragraph", "inclusive_document_paragraph", "above_limit_paragraph"), thresholds)
    write_csv(output / "rbi-annex-checks.csv", ("bank_class", "paragraph", "purpose",
              "cited_annex", "annex_by_official_title", "result"), annexes)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(category, counts[category]) for category, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "check", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    arguments = parser.parse_args()
    scan(arguments.corpus, arguments.documents, arguments.data, arguments.output)
