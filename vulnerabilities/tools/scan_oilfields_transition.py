"""Index the petroleum rulebook and screen oilfields references in a pinned corpus."""

import argparse
import csv
import hashlib
import re
from pathlib import Path

from scan_civil_aviation_transition import EXTERNAL, PARENT, SCOPES, index_units
from scan_cross_act import HISTORY, write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, excerpt, inventory


RULEBOOK = "png-rules-2025.pdf"
TITLE = re.compile(
    r"\b(?:Oil\s*fields\s*\(Regulations?\s+(?:and|&)\s+Development\)"
    r"|Petroleum\s+(?:and|&)\s+Natural\s+Gas\s+Rules\s*,?\s*(?:1959|2025)\b"
    r"|Petroleum\s+Concession\s+Rules\s*,?\s*1949\b|Mediation Act\s*,?\s*2023\b)",
    re.I,
)
SUPERSEDED = re.compile(
    r"\b(Petroleum\s+(?:and|&)\s+Natural\s+Gas\s+Rules\s*,?\s*1959|"
    r"Petroleum\s+Concession\s+Rules\s*,?\s*1949)\b", re.I,
)
ADDRESS = re.compile(
    r"\b(?:sub[- ](?:rules?|sections?)\s+(\(\s*\d+\s*\)|\d+)\s+of\s+)?"
    r"(rule|section)\s+(\d{1,3}[a-z]?)\b(?:\s*\(\s*(\d+)\s*\))?", re.I,
)
SCHEDULE = re.compile(r"\bSchedule[ \t]*[-–—]?[ \t]*(VIII|VII|VI|IV|III|II|V|I)\b", re.I)
CHAPTER = re.compile(r"^CHAPTER\s+(\w+)\s*$")
LEASE_FORMAT = re.compile(r"^FORMAT OF (ONSHORE|OFFSHORE) PETROLEUM LEASE\s*$", re.I)


def publisher_date(front):
    return date[1] if (date := DATE.search(front)) else ""


def legacy_matches(category, path, date, body):
    for match in SUPERSEDED.finditer(body):
        context = excerpt(body, match.start(), match.end())
        position = "undated" if not date else "before" if date < "2025-12-11" else "on or after"
        yield (category, path, date, " ".join(match[0].split()), position,
               body.count("\n", 0, match.start()) + 1, bool(HISTORY.search(context)), context)


def address_screen(pages, first, last, rules, act, schedules):
    counts = dict.fromkeys(("rule", "section", "schedule"), 0)
    flags = []
    for page in range(first, last + 1):
        text = " ".join(pages[page].split())
        for match in ADDRESS.finditer(text):
            before, kind, label, after = match.groups()
            kind, label = kind.lower(), label.upper()
            tail = text[match.end():match.end() + 120]
            if EXTERNAL.match(tail) or (kind == "section" and not PARENT.match(tail)):
                continue
            targets = rules if kind == "rule" else act
            subunit = after or (re.sub(r"\D", "", before) if before else "")
            counts[kind] += 1
            reason = "missing number" if label not in targets else ""
            if kind == "rule" and not reason and subunit and subunit not in targets[label]:
                reason = "subrule not indexed"
            if reason:
                flags.append((page, kind, label, subunit, reason, excerpt(text, match.start(), match.end())))
        for match in SCHEDULE.finditer(text):
            label = match[1].upper()
            counts["schedule"] += 1
            if label not in schedules:
                flags.append((page, "schedule", label, "", "missing schedule",
                              excerpt(text, match.start(), match.end())))
    return counts, flags


def paper_index(pages):
    rows, units = index_units(RULEBOOK, pages, "rule", 68, 94, 65)
    chapters, schedules = set(), set()
    for page in range(68, 128):
        for number, raw in enumerate(pages[page].splitlines(), 1):
            line = raw.strip()
            if page <= 94 and (match := CHAPTER.fullmatch(line)):
                chapters.add(match[1])
                rows.append((RULEBOOK, "chapter", match[1], page, number))
            if page >= 95 and (match := SCHEDULE.fullmatch(line)):
                schedules.add(match[1])
                rows.append((RULEBOOK, "schedule", match[1], page, number))
            if page >= 97 and (match := LEASE_FORMAT.fullmatch(line)):
                rows.append((RULEBOOK, "lease form", match[1].lower(), page, number))
    if len(chapters) != 12 or len(schedules) != 8:
        raise ValueError(f"Incomplete index: chapters {chapters}, schedules {schedules}")
    return rows, {str(label): subunits for label, subunits in units.items()}, schedules


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        records = list(csv.DictReader(stream))
    coverage, citations, mentions = [], [], []
    rule_pages = None
    for record in records:
        path = documents / record["document"]
        if hashlib.sha256(path.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected PDF bytes: {path.name}")
        pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
        first, last = int(record["first_page"]), int(record["last_page"])
        selected = [pages[n] for n in range(first, last + 1)]
        coverage.append((path.name, record["date"], len(pages), first, last,
                         sum(bool(body.strip()) for body in selected)))
        citations.extend(legacy_matches("official_pdfs", path.name, record["date"], "\n".join(selected)))
        if path.name == RULEBOOK:
            rule_pages = pages
    if rule_pages is None:
        raise ValueError(f"Missing {RULEBOOK} from the source manifest")
    headings, rules, schedules = paper_index(rule_pages)
    # The arrangement in the India Code consolidation marks sections 2 and 15 as omitted or repealed.
    act = {"1", "3", "4", "4A", "5", "6", "6A", "7", "8", "9", "9A", "9B", "10", "11",
           "12", "13", "13A", "14"}
    counts, flags = address_screen(rule_pages, 68, 127, rules, act, schedules)
    scope = dict.fromkeys((category for category, _ in SCOPES), 0)
    for category, path, text in inventory(corpus, SCOPES):
        scope[category] += 1
        front = text.split("\n---\n", 1)[0]
        date = publisher_date(front)
        citations.extend(legacy_matches(category, path, date, text))
        if category.endswith("gazettes") and TITLE.search(text):
            title = re.search(r"(?m)^title:\s*(.+)$", front)
            mentions.append((category, path, date, title[1].strip('"') if title else ""))
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "headings.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "pdf-coverage.csv", ("document", "date", "pdf_pages", "first_page", "last_page",
                                            "pages_with_extracted_text"), coverage)
    write_csv(output / "address-coverage.csv", ("kind", "addresses_screened"), counts.items())
    write_csv(output / "address-candidates.csv", ("pdf_page", "kind", "label", "subunit", "check",
                                                   "context"), flags)
    write_csv(output / "gazette-mentions.csv", ("category", "source", "date", "title"), mentions)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), scope.items())
    write_csv(output / "legacy-citations.csv", ("category", "source", "date", "instrument",
                                               "relative_to_supersession", "line", "historical_word_nearby",
                                               "context"), citations)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(argument, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
