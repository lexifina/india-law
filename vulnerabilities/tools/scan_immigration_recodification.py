"""Index the 2025 immigration instruments and screen citations to superseded law."""

import argparse
import csv
import hashlib
import re
from bisect import bisect_right
from pathlib import Path

from scan_cross_act import HISTORY, write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import CORPUS, DATE, excerpt, inventory


SUBJECT = re.compile(r"Immigration\s+and\s+Foreigners\s+(?:Act|Rules|Order|\(Exemption\)\s+Order)"
                     r"\s*,?\s*2025\b", re.I)
OLD = re.compile(
    r"\b(?:Passport\s*\(Entry into India\)\s+Act\s*,?\s*1920"
    r"|Registration of Foreigners Act\s*,?\s*1939|Foreigners Act\s*,?\s*1946"
    r"|Immigration\s*\(Carriers['’]? Liability\)\s+Act\s*,?\s*2000"
    r"|Passport\s*\(Entry into India\)\s+Rules\s*,?\s*1950"
    r"|Registration of Foreigners Rules\s*,?\s*1992|Foreigners Order\s*,?\s*1948"
    r"|Foreigners\s*\(Tribunals\)\s+Order\s*,?\s*1964"
    r"|Immigration\s*\(Carriers['’]? Liability\)\s+Rules\s*,?\s*2007"
    r"|Foreigners\s*\(Protected Areas\)\s+Order\s*,?\s*1958"
    r"|Foreigners\s*\(Restricted Areas\)\s+Order\s*,?\s*1963)\b",
    re.I,
)
COMMENCEMENT = "2025-09-01"
NUMBER = re.compile(r"^[ \t]*([1-9]\d?)\.[ \t]*(?=[A-Z])")
FORM = re.compile(r"^[ \t]*FORM\s*[-–—]?[ \t]+(VIII|VII|VI|IV|V|III|II|I)\b")
SCHEDULE = re.compile(r"^[ \t]*(?:The\s+)?(First|Second|Third|Fourth|Fifth|Sixth|Seventh|Eighth)"
                      r"\s+Schedule\s*$", re.I)
REF = re.compile(r"(?<![\w-])(sections?|rules?|paragraphs?)\s+(\d{1,3})\b"
                 r"(?:\s*\(\s*([0-9]+)\s*\))?", re.I)
TO_ACT = re.compile(r"^\s*(?:,\s*)?of\s+(?:the\s+|this\s+)?Act\b", re.I)
EXTERNAL = re.compile(
    r"^\s*(?:(?:\(\s*[\da-z]+\s*\)|,)\s*)*of\s+(?:the\s+)?(?!this\b|these\b)"
    r"[\w '(’-]{2,85}\b(?:Rules|Act|Order)\s*,?\s*(?:18|19|20)\d{2}\b", re.I,
)
SUBUNIT = re.compile(r"\(\s*([1-9]\d?)\s*\)")
NOTIFICATION = re.compile(r"(?m)^notification_no:[ \t]*(.+)$")
SOURCE_TITLE = re.compile(r"(?m)^title:[ \t]*(.+)$")


def entries(csv_path):
    with csv_path.open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))


def index_principal(record, pages):
    kind = record["index_kind"]
    if not kind:
        return []
    first = int(record["first_english_page"])
    stop = int(record["last_numbered_page"])
    total = int(record["numbered_units"])
    number = 1
    rows = []
    for page in range(first, int(record["last_english_page"]) + 1):
        for line_number, line in enumerate(pages[page].splitlines(), 1):
            label = NUMBER.match(line)
            if page <= stop and number <= total and label and int(label[1]) == number:
                rows.append((record["document"], kind, str(number), page, line_number))
                number += 1
            if kind == "rule" and (label := FORM.match(line)):
                rows.append((record["document"], "form", label[1], page, line_number))
            if kind == "paragraph" and (label := SCHEDULE.match(line)):
                rows.append((record["document"], "schedule", label[1].title(), page, line_number))
    if number != total + 1:
        raise ValueError(f"{record['document']}: recovered {number - 1} of {total} units")
    return rows


def legacy(category, source, body, date=""):
    for match in OLD.finditer(body):
        nearby = excerpt(body, match.start(), match.end())
        time = ("on or after transition" if date >= COMMENCEMENT else "before transition") if date else "undated"
        yield (category, source, date, time, " ".join(match[0].split()),
               body.count("\n", 0, match.start()) + 1, bool(HISTORY.search(nearby)), nearby)


def address_checks(name, body, section_units, tables):
    flags = []
    counts = {"section": 0, "rule": 0, "paragraph": 0}
    line_breaks = [match.start() for match in re.finditer("\n", body)]
    for match in REF.finditer(body):
        kind = match[1].lower().rstrip("s")
        number, sub = int(match[2]), match[3]
        tail = body[match.end():match.end() + 130]
        if EXTERNAL.match(tail):
            continue
        if kind == "section":
            if not TO_ACT.match(tail):
                continue
            valid = number in section_units
            has_unit = valid and sub in section_units[number]
        else:
            valid = number in tables[kind]
            has_unit = True   # The subtitle index establishes whole units only.
        counts[kind] += 1
        if not valid or sub and not has_unit:
            flags.append((name, kind, number, sub or "", "unindexed unit" if not valid else "subsection marker absent",
                          bisect_right(line_breaks, match.start()) + 1, excerpt(body, match.start(), match.end())))
    return (name, *counts.values()), flags


def scan(corpus, documents, manifest, output):
    sections = corpus / "central/acts/immigration-and-foreigners-act-2025"
    section_units = {int(path.stem[4:]): set(SUBUNIT.findall(path.read_text(encoding="utf-8")))
                     for path in sorted(sections.glob("sec-*.md"))}
    if list(section_units) != list(range(1, 37)):
        raise ValueError("Expected all 36 sections of Act 13 of 2025 in the pinned corpus")
    legacy_rows = []
    structural_rows = []
    pdf_rows = []
    checks = []
    flags = []
    texts = {}
    scope = dict.fromkeys((category for category, _ in CORPUS), 0)
    scope["official_pdfs"] = 0
    gazettes = []
    for category, source, body in inventory(corpus):
        scope[category] += 1
        date = match[1] if (match := DATE.search(body[:1200])) else ""
        legacy_rows.extend(legacy(category, source, body, date))
        if category.endswith("gazettes") and SUBJECT.search(body):
            citation = NOTIFICATION.search(body[:1200])
            title = SOURCE_TITLE.search(body[:1200])
            fields = [match[1].strip().strip('"') if match else "" for match in (citation, title)]
            gazettes.append((category, source, date, *fields))
    for record in entries(manifest):
        name = record["document"]
        path = documents / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected PDF bytes: {name}")
        pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
        first, last = int(record["first_english_page"]), int(record["last_english_page"])
        if last > len(pages) or first > last:
            raise ValueError(f"Invalid page range: {name}")
        structural_rows.extend(index_principal(record, pages))
        scope["official_pdfs"] += 1
        pdf_rows.append((name, record["published"], len(pages), last - first + 1 if first else 0))
        if first:
            body = "\n".join(pages[page] for page in range(first, last + 1))
            legacy_rows.extend(legacy("official_pdfs", name, body, record["published"]))
            if record["check_addresses"] == "yes":
                texts[name] = body
    tables = {kind: {int(number) for _, tag, number, _, _ in structural_rows if tag == kind}
              for kind in ("rule", "paragraph")}
    for name, body in texts.items():
        checked, candidates = address_checks(name, body, section_units, tables)
        checks.append(checked)
        flags.extend(candidates)
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), scope.items())
    write_csv(output / "pdf-coverage.csv", ("document", "published", "pdf_pages", "english_pages"), pdf_rows)
    write_csv(output / "headings.csv", ("document", "kind", "name", "pdf_page", "line"), structural_rows)
    write_csv(output / "legacy-citations.csv",
              ("category", "source", "published", "relative_to_transition", "cited_text", "line",
               "historical_word_nearby", "context"), legacy_rows)
    write_csv(output / "gazette-mentions.csv", ("category", "source", "published", "notification", "title"), gazettes)
    write_csv(output / "address-coverage.csv", ("document", "section_mentions", "rule_mentions", "paragraph_mentions"),
              checks)
    write_csv(output / "address-candidates.csv",
              ("document", "kind", "number", "subunit", "check", "line", "context"), flags)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("corpus", "documents", "sources", "output"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.sources, args.output)
