"""Index the 2025 maritime Acts and screen their Gazettes and legacy references."""

import argparse
import csv
import hashlib
import re
from bisect import bisect_right
from pathlib import Path

from scan_cross_act import HISTORY, write_csv
from scan_delegated_rules import read_pages


ACTS = {
    "bills-of-lading": (18, 6, "Bills of Lading Act"),
    "carriage-of-goods": (19, 12, "Carriage of Goods by Sea Act"),
    "coastal-shipping": (20, 42, "Coastal Shipping Act"),
    "merchant-shipping": (24, 324, "Merchant Shipping Act"),
    "indian-ports": (27, 85, "Indian Ports Act"),
}
INSERTED = {"merchant-shipping": {"282a"}, "indian-ports": {"53a"}}
LEGACY = {
    "1856": (r"Indian Bills of Lading Act", "2025-09-10"),
    "1925": (r"(?:Indian )?Carriage of Goods by Sea Act", "2025-09-10"),
    "1838": (r"Coasting Vessels Act", "2026-03-15"),
    "1958": (r"Merchant Shipping Act", "2026-03-15"),
    "1908": (r"Indian Ports Act", "2026-04-01"),
}
CORPUS = (
    ("central_acts", "central/acts/*/sec-*.md"),
    ("state_acts", "states/*/acts/*/sec-*.md"),
    ("territory_acts", "union-territories/*/acts/*/sec-*.md"),
    ("regulators", "regulators/**/*.md"),
    ("central_gazettes", "central/gazette/202[56]/**/*.md"),
    ("state_gazettes", "states/*/gazette/202[56]/**/*.md"),
    ("territory_gazettes", "union-territories/*/gazette/202[56]/**/*.md"),
)
OLD_TITLE = re.compile(r"\b(?:" + "|".join(rf"({name})\s*,?\s*{year}\b" for year, (name, _) in LEGACY.items())
                       + ")", re.I)
SECTION_START = re.compile(r"(?<!\S)([1-9]\d{0,2})(?:\s*\.(?:[ \t]*\.)?(?!\d)\s*(?=\(\s*\d|[A-Z])|"
                           r"[ \t]{2,}(?=\(\s*1\s*\)\s*[A-Z]))")
TITLE = re.compile(r"\bthese rules may be called(?: as)?\s+(?:the\s+)?"
                   r"((?:Merchant Shipping|Coastal Shipping|Indian Ports|Infected Zone|National Shipping Board)"
                   r".{0,180}?Rules,?\s+2026)\b", re.I)
MADE = re.compile(r"\bhereby makes? the following (?:rules|regulations)\b", re.I)
DRAFT = re.compile(r"\b(?:which the Central Government proposes to make|notice is hereby given that the said draft)\b",
                   re.I)
PREAMBLE_ACT = re.compile(r"\b(" + "|".join(re.escape(row[2]) for row in ACTS.values())
                          + r")\s*,?\s+2025\b", re.I)
SUB_BEFORE = re.compile(r"\bsub[- ]section\s*\(\s*([0-9]+)\s*\)\s+of\s*$", re.I)
RULE_PARENT = re.compile(r"(?<![\w-])sections?\s+([1-9]\d{0,2}[a-z]?)\b"
                         r"(?:\s*\(\s*(\d+)\s*\))?\s*(?:,\s*)?of\s+"
                         r"(?:(?:(?:the\s+said|the|this|said)\s+)?Act\b|(?:the\s+)?"
                         + PREAMBLE_ACT.pattern + r")", re.I)
SUBUNIT = re.compile(r"\(\s*([1-9]\d?)\s*\)")
DATE = re.compile(r"(?m)^published:\s*[\"']?(\d{4}-\d{2}-\d{2})\b")


def records(csv_path):
    with csv_path.open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))


def pages_and_text(path):
    pages = read_pages(path.read_text(encoding="utf-8"))
    return {page: re.sub(r"[\x00-\x08\x0b\x0c\x0e-\x1f]", " ", text)
            for page, text in pages.items()}


def section_index(pages, first_page, image_first, last_section):
    headings = [(1, first_page, 0, "first-page image")] if image_first else []
    offset = 0
    fragments = []
    for page, body in pages.items():
        if page < first_page:
            continue
        fragments.append(body)
        if not (image_first and page == first_page):
            for match in SECTION_START.finditer(body):
                number = int(match[1])
                if number == len(headings) + 1 and number <= last_section:
                    headings.append((number, page, offset + match.start(), "layout text"))
        offset += len(body) + 1
    if len(headings) != last_section:
        raise ValueError(f"Indexed {len(headings)} of {last_section} base sections")
    text = "\n".join(fragments)
    ends = [start for _, _, start, _ in headings[1:]] + [len(text)]
    units = {str(number): set(SUBUNIT.findall(text[start:end]))
             for (number, _, start, _), end in zip(headings, ends, strict=True)}
    return headings, units, text


def excerpt(text, start, end):
    return " ".join(text[max(0, start - 80):end + 85].split())


def inventory(corpus, scopes=CORPUS):
    for category, pattern in scopes:
        for path in sorted(corpus.glob(pattern)):
            raw = path.read_text(encoding="utf-8")
            body = raw.partition("\nNotes in the official text:")[0]
            yield category, path.relative_to(corpus).as_posix(), body


def classify_rules(source, raw, date):
    body = raw.partition("\n---\n")[2] if raw.startswith("---\n") else raw
    prefix = " ".join(body[:12500].split())
    if not (title := TITLE.search(prefix)):
        return None
    authority = prefix[:title.start()]
    ids = {name for name, (_, _, act_title) in ACTS.items()
           if any(match[1].casefold() == act_title.casefold() for match in PREAMBLE_ACT.finditer(authority))}
    if not ids:
        return None
    status = "made" if MADE.search(authority) and not DRAFT.search(authority) else "check recital"
    parent = next(iter(ids)) if len(ids) == 1 else ""
    return (source, date, title[1], parent, status), body


def check_parent(row, body, units):
    if row[4] != "made":
        return 0, []
    mentions = {title.casefold(): key for key, (_, _, title) in ACTS.items()}
    newlines = [match.start() for match in re.finditer("\n", body)]
    checked = 0
    flags = []
    for match in RULE_PARENT.finditer(body):
        token, unit, title = match.groups()
        parent = mentions.get(title.casefold()) if title else row[3]
        if not parent:
            continue
        checked += 1
        token = token.lower()
        reverse = SUB_BEFORE.search(body[max(0, match.start() - 55):match.start()])
        unit = unit or (reverse[1] if reverse else "")
        if token in INSERTED.get(parent, ()) and row[1] >= "2026-07-01":
            continue
        if token not in units[parent] or unit and unit not in units[parent][token]:
            reason = "section not indexed" if token not in units[parent] else "subsection marker not found"
            flags.append((row[0], row[1], row[2], parent, token, unit, reason,
                          bisect_right(newlines, match.start()) + 1, excerpt(body, match.start(), match.end())))
    return checked, flags


def legacy_references(category, source, body, date=""):
    years = tuple(LEGACY)
    for match in OLD_TITLE.finditer(body):
        year = years[match.lastindex - 1]
        nearby = excerpt(body, match.start(), match.end())
        state = ("on or after repeal" if date >= LEGACY[year][1] else "before repeal") if date else "undated"
        yield (category, source, date, state, year, " ".join(match[match.lastindex].split()),
               body.count("\n", 0, match.start()) + 1, bool(HISTORY.search(nearby)), nearby)


def scan(corpus, documents, sources, extra, output):
    index = []
    units = {}
    rules = []
    flags = []
    old_refs = []
    scopes = dict.fromkeys((category for category, _ in CORPUS), 0)
    scopes.update(official_act_pdfs=0, supplemental_rule_pdfs=0)
    for record in records(sources):
        name = record["act"]
        pdf = documents / f"{name}.pdf"
        text = pdf.with_suffix(".txt")
        if hashlib.sha256(pdf.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected PDF bytes: {pdf}")
        headings, units[name], body = section_index(pages_and_text(text), int(record["first_act_page"]),
                                                   record["image_first"] == "yes", ACTS[name][1])
        index.extend((name, ACTS[name][0], number, page, method) for number, page, _, method in headings)
        scopes["official_act_pdfs"] += 1
        old_refs.extend(legacy_references("official_act_pdfs", pdf.name, body))
    for category, source, body in inventory(corpus):
        scopes[category] += 1
        date = found[1] if (found := DATE.search(body[:1000])) else ""
        if category == "central_gazettes" and date.startswith("2026") and "SHIPPING" in body[:3300].upper():
            if classified := classify_rules(source, body, date):
                row, text = classified
                checked, found_flags = check_parent(row, text, units)
                rules.append((*row, checked))
                flags.extend(found_flags)
        old_refs.extend(legacy_references(category, source, body, date))
    for record in records(extra):
        pdf = documents / record["source"]
        if hashlib.sha256(pdf.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected PDF bytes: {pdf}")
        pages = pages_and_text(pdf.with_suffix(".txt"))
        text = "\n".join(pages[page] for page in range(int(record["first_english_page"]), len(pages) + 1))
        row = record["source"], record["published"], record["title"], record["parent"], record["status"]
        checked, found_flags = check_parent(row, text, units)
        rules.append((*row, checked))
        flags.extend(found_flags)
        scopes["supplemental_rule_pdfs"] += 1
        old_refs.extend(legacy_references("supplemental_rule_pdfs", row[0], text, row[1]))
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "section-index.csv", ("act", "act_number", "section", "pdf_page", "index_method"), index)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), scopes.items())
    write_csv(output / "legacy-citations.csv",
              ("category", "source", "date", "relation_to_repeal", "cited_year", "cited_act", "line",
               "historical_word_nearby", "context"), old_refs)
    write_csv(output / "implementing-rules.csv", ("source", "published", "title", "parent", "status", "parent_citations"),
              sorted(rules))
    write_csv(output / "parent-address-candidates.csv",
              ("source", "published", "title", "parent", "section", "subsection", "check", "line", "context"),
              sorted(set(flags)))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("corpus", "documents", "act_sources", "additional_rules", "output"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.act_sources, args.additional_rules, args.output)
