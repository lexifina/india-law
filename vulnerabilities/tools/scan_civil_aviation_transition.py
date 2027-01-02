"""Index gazetted aviation texts and screen explicit references and penalty rows."""

import argparse
import csv
import hashlib
import re
from pathlib import Path

from scan_cross_act import HISTORY, write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import CORPUS, DATE, excerpt, inventory


SCOPES = tuple((name, glob.replace("202[56]", "202[456]")) for name, glob in CORPUS)
NAMES = {
    "Aircraft Act, 1934": "2025-01-01",
    "Aircraft Rules, 1920": "2027-01-01",
    "Aircraft Rules, 1937": "2027-01-01",
    "Radio Telephone Operator (Restricted) Certificate and Licence Rules, 2025": "2027-01-01",
    "Merchant Shipping Act, 1958": "2026-03-15",
}
NAMES_PATTERN = "|".join(
    "(" + re.escape(name).replace(r"\ ", r"\s+").replace(",", ",?") + r"\b)"
    for name in NAMES
)
LEGACY = re.compile(r"\b(?:" + NAMES_PATTERN + ")", re.I)
SUBJECT = re.compile(
    r"Bharatiya\s+Vayuyan|Aircraft\s+(?:Rules\s*,?\s*1937|\((?:Carriage of Dangerous Goods|"
    r"Investigation of Accidents and Incidents|Demolition of Obstructions?)\b)"
    r"|Radio\s+Telephone\s+Operator\s*\(Restricted\)|Protection\s+of\s+Interests\s+in\s+Aircraft",
    re.I,
)
HEADING = re.compile(r"^\s*([1-9]\d{0,2})\.[ \t]*(?=[A-Z(])")
SCHEDULE = re.compile(r"^THE (FIRST|SECOND|THIRD|FOURTH|FIFTH|SIXTH) SCHEDULE$")
FORM = re.compile(r"^FORM\s*[-–—]?[ \t]+(IV|III|II|I|A|B)\b", re.I)
SUBUNIT = re.compile(r"(?:^[ \t]*(?:\d{1,3}\.[ \t]*)?|[─–—―-][ \t]*)\(\s*(\d{1,2})\s*\)", re.M)
REF = re.compile(
    r"\b(?:sub[- ](?:rules?|sections?)\s+((?:\(\s*\d{1,2}\s*\)\s*(?:(?:,|and|or)\s*)?)+)"
    r"of\s+)?(rules?|sections?)\s+(\d{1,3})\b(?:\s*\(\s*(\d{1,2})\s*\))?",
    re.I,
)
PARENT = re.compile(r"^\s*of\s+(?:the\s+|this\s+|the\s+said\s+)?(?:Act|Adhiniyam)\b", re.I)
EXTERNAL = re.compile(
    r"^\s*of\s+(?:the\s+)?(?!these\b|this\b|the\s+said\b)"
    r"[^,;.]{2,75}\b(?:Rules|Act|Order)\s*,?\s*\d{4}\b", re.I,
)
NIYAM = "niyam-2026.pdf"
ACT = "act-gazette.pdf"


def legacy_rows(category, source, body, date):
    for match in LEGACY.finditer(body):
        instrument = list(NAMES)[match.lastindex - 1]
        if category != "official_pdfs" and instrument == "Merchant Shipping Act, 1958" and not SUBJECT.search(body):
            continue
        transition = NAMES[instrument]
        relation = ("before" if date < transition else "on or after") if date else "undated"
        context = excerpt(body, match.start(), match.end())
        yield (category, source, date, instrument, transition, relation,
               body.count("\n", 0, match.start()) + 1, bool(HISTORY.search(context)), context)


def index_units(name, pages, kind, first, last, count):
    expected = 1
    rows = []
    bodies = {}
    if name == NIYAM:
        # Rule 1(1) and (2) are in the page image. Rule 1(3) and (4) are selectable.
        rows.append((name, kind, "1", 240, 0))
        bodies[1] = ["(1) Short title", "(2) Commencement"]
        expected = 2
    for page in range(first, last + 1):
        for number, line in enumerate(pages[page].splitlines(), 1):
            heading = HEADING.match(line)
            if expected <= count and heading and int(heading[1]) == expected:
                rows.append((name, kind, str(expected), page, number))
                bodies[expected] = []
                expected += 1
            if expected > 1:
                bodies[expected - 1].append(line)
    if expected != count + 1:
        raise ValueError(f"{name}: recovered {expected - 1} of {count} {kind} headings")
    return rows, {number: set(SUBUNIT.findall("\n".join(lines))) for number, lines in bodies.items()}


def penalty_rows(pages, schedule, table, first, last, count):
    index = 0
    # The first Sixth Schedule table has a caption without a table number.
    started = schedule == 6 and table == 1
    for page in range(first, last + 1):
        for line_number, line in enumerate(pages[page].splitlines(), 1):
            if line.strip() == f"Table {table}":
                started = True
            row = HEADING.match(line)
            if started and row and int(row[1]) == index + 1:
                if index == 0 and schedule == 6 and table == 1 and "Level 1" not in line:
                    continue
                index += 1
                yield schedule, table, index, page, line_number
                if index == count:
                    return
    raise ValueError(f"Schedule {schedule} Table {table}: recovered {index} of {count} rows")


def address_screen(pages, first, last, indexed, parent, local_sections=False):
    checked = 0
    flags = []
    for page in range(first, last + 1):
        text = " ".join(pages[page].split())
        for mention in REF.finditer(text):
            before, unit, number, after = mention.groups()
            kind = unit.lower().rstrip("s")
            tail = text[mention.end():mention.end() + 130]
            if EXTERNAL.match(tail):
                continue
            if kind == "section" and (not parent or not (local_sections or PARENT.match(tail))):
                continue
            targets = parent if kind == "section" else indexed
            expected = {after} if after else set(re.findall(r"\d+", before or ""))
            missing = expected - targets.get(int(number), set())
            reason = "number absent" if int(number) not in targets else "subunit not indexed" if missing else ""
            checked += 1
            if reason:
                flags.append((page, kind, number, ", ".join(sorted(missing)), reason,
                              excerpt(text, mention.start(), mention.end())))
    return checked, flags


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        sources = list(csv.DictReader(stream))
    headings, penalties, references, flags, old, gazettes, coverage = [], [], [], [], [], [], []
    units = {}
    texts = {}
    for record in sources:
        name = record["document"]
        path = documents / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected PDF bytes: {name}")
        pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
        first, last = int(record["first_page"]), int(record["last_page"])
        if not (1 <= first <= last <= len(pages)):
            raise ValueError(f"Invalid page range: {name}")
        body = "\n".join(pages[page] for page in range(first, last + 1))
        old.extend(legacy_rows("official_pdfs", name, body, record["publication_date"]))
        text_pages = sum(bool(pages[page].strip()) for page in range(first, last + 1))
        coverage.append((name, record["publication_date"], len(pages), first, last, text_pages))
        if kind := record["unit"]:
            rows, units[name] = index_units(
                name, pages, kind, first, int(record["last_numbered_page"]), int(record["numbered_units"]),
            )
            headings.extend(rows)
            texts[name] = pages, first, last, record["parent"]
        if name == NIYAM:
            for page in range(398, last + 1):
                for line_number, line in enumerate(pages[page].splitlines(), 1):
                    if tag := SCHEDULE.fullmatch(line.strip()):
                        headings.append((name, "schedule", tag[1].title(), page, line_number))
                    if tag := FORM.fullmatch(line.strip()):
                        headings.append((name, "form", tag[1], page, line_number))
            for table in [(5, 1, 499, 500, 21), (5, 2, 501, 502, 18),
                          (6, 1, 505, 506, 10), (6, 2, 506, 515, 150)]:
                penalties.extend(penalty_rows(pages, *table))
    for name, (pages, first, last, parent) in texts.items():
        checked, candidates = address_screen(pages, first, last, units[name], units.get(parent, {}),
                                             local_sections=name == ACT)
        references.append((name, checked, len(candidates)))
        flags.extend((name, *row) for row in candidates)
    counts = dict.fromkeys((category for category, _ in SCOPES), 0)
    for category, path, text in inventory(corpus, SCOPES):
        counts[category] += 1
        metadata = text.split("\n---\n", 1)[0]
        date = match[1] if (match := DATE.search(metadata)) else ""
        old.extend(legacy_rows(category, path, text, date))
        if category.endswith("gazettes") and SUBJECT.search(text):
            title = re.search(r"(?m)^title:\s*(.+)$", metadata)
            gazettes.append((category, path, date, title[1].strip('"') if title else ""))
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "headings.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "penalty-rows.csv", ("schedule", "table", "row", "pdf_page", "line"), penalties)
    write_csv(output / "pdf-coverage.csv", ("document", "date", "pdf_pages", "first_page", "last_page",
                                            "pages_with_extracted_text"), coverage)
    write_csv(output / "address-coverage.csv", ("document", "addresses_screened", "flags"), references)
    write_csv(output / "address-candidates.csv", ("document", "page", "kind", "number", "subunit", "check",
                                                   "context"), flags)
    write_csv(output / "gazette-mentions.csv", ("category", "source", "date", "title"), gazettes)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), counts.items())
    write_csv(output / "legacy-citations.csv", ("category", "source", "date", "instrument", "transition",
                                               "relative_to_transition", "line", "historical_word_nearby",
                                               "context"), old)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(argument, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
