"""Read the scope and date of the 2023 and 2026 Jan Vishwas commencement notices."""

import argparse
import csv
import re
from calendar import month_name
from pathlib import Path

from pypdf import PdfReader

from scan_snapshot import ENGLISH_MONTH, INDIAN_DATE, PUBLISHED, text_and_metadata, valid_date


ACT_TITLE = r"Jan\s+Vishwas\s*\(\s*Amendment\s+of\s+Provisions\s*\)\s*Act\s*,?\s*"
ITEM_COUNTS = {2023: 42, 2026: 80}
NOTICE = re.compile(r"\b(S\s*\.\s*(?:R\s*\.\s*)?O\s*\.?|G\s*\.\s*S\s*\.\s*R\s*\.)\s*(\d+)\s*\(\s*E\s*\)", re.I)
APPOINTS = re.compile(r"\bhereby\s+appoints?\b", re.I)
PUBLICATION = re.compile(r"\bdate of (?:its )?publication\b", re.I)
ISSUE = re.compile(r"\bdate of issue of this notification\b", re.I)
GAZETTE_DATE = re.compile(r"\bdate of the Gazette notification\b", re.I)
NO_YEAR = re.compile(rf"\b(\d{{1,2}})(?:st|nd|rd|th)?\s+(?:day of\s+)?({ENGLISH_MONTH})\b", re.I)
MONTH_FIRST = re.compile(rf"\b({ENGLISH_MONTH})\s+(\d{{1,2}})(?:st|nd|rd|th)?,?\s+(202\d)\b", re.I)
CLAUSE = r"\(\s*[A-Z]{1,3}\s*\)"
ITEM = rf"\d+(?:\s*{CLAUSE})?"
SCOPE = re.compile(
    rf"\bserial\s+(?:numbers?|nos?\.?)\s*({ITEM}(?:(?:\s*,\s*|\s+and\s+|\s+to\s+)(?:{ITEM}|{CLAUSE}))*)",
    re.I,
)
MONTHS = {name.lower(): number for number, name in enumerate(month_name) if name}


def appointment_date(text, published, issued):
    before = re.split(r"\bas the (?:date|day)\b", text, maxsplit=1, flags=re.I)[0]
    before = re.sub(r"(\d(?:st|nd|rd|th))day\b", r"\1 day", before, flags=re.I)
    before = re.sub(r"(\d(?:st|nd|rd|th)?) of (?=" + ENGLISH_MONTH + ")", r"\1 ", before, flags=re.I)
    if match := INDIAN_DATE.search(before):
        day, month, year = match.groups()
    elif match := MONTH_FIRST.search(before):
        month, day, year = match.groups()
    elif PUBLICATION.search(before):
        return published, "publication"
    elif ISSUE.search(before):
        return issued, "issue date"
    elif GAZETTE_DATE.search(before):
        return published, "gazette notification date"
    elif (match := NO_YEAR.search(before)) and issued:
        day, month = match.groups()
        if (int(day), MONTHS[month.lower()]) == (issued.day, issued.month):
            return issued, "year from dated notice"
        return None, ""
    else:
        return None, ""
    return valid_date(f"{year}-{MONTHS[month.lower()]:02}-{int(day):02}"), "express date"


def appointments(text, published, act_title):
    text = " ".join(text.split())
    markers = list(NOTICE.finditer(text))
    for start, end in zip(markers, [*markers[1:], None]):
        paragraph = text[start.end():end.start() if end else None]
        appoints = APPOINTS.search(paragraph)
        if not appoints or not act_title.search(paragraph[:appoints.start()]):
            continue
        if not re.search(r"\bcome into (?:force|effect)\b", paragraph, re.I):
            continue
        series = "".join(start[1].upper().split()).rstrip(".")
        notification = f"{series}. {start[2]}(E)"
        scope = SCOPE.search(paragraph[appoints.end():])
        dated = list(INDIAN_DATE.finditer(text[max(0, start.start() - 140):start.start()]))
        issued = None
        if dated:
            day, month, year = dated[-1].groups()
            issued = valid_date(f"{year}-{MONTHS[month.lower()]:02}-{int(day):02}")
        effective, basis = appointment_date(paragraph[appoints.end():], published, issued)
        if not scope or not effective:
            raise ValueError(f"Could not read appointment {notification}: {paragraph[:520]}")
        # Retain qualified clauses when a notice appoints only part of an item.
        named = re.sub(r"\(\s*([A-Za-z]+)\s*\)", r"(\1)", scope[1])
        if re.search(CLAUSE, named, re.I):
            yield int(re.match(r"\d+", named)[0]), named, notification, effective, basis
            continue
        for first, last in re.findall(r"(\d+)(?:\s+to\s+(\d+))?", named, re.I):
            for item in range(int(first), int(last or first) + 1):
                yield item, str(item), notification, effective, basis


def scan(snapshot, supplements, act_year):
    act_title = re.compile(ACT_TITLE + str(act_year), re.I)
    sources = {}
    for year in sorted((snapshot / "central/gazette").iterdir()):
        if not year.is_dir() or not year.name.isdecimal() or int(year.name) < act_year:
            continue
        for path in sorted(year.rglob("*.md")):
            body, meta = text_and_metadata(path.read_text(encoding="utf-8"))
            published = PUBLISHED.search(meta)
            if published and act_title.search(" ".join(body.split())):
                sources[path.stem] = body, valid_date(published[1]), path.relative_to(snapshot).as_posix()
    if supplements:
        for path in sorted(supplements.glob("*.pdf")):
            identifier = path.stem
            stamp = identifier.split("-")[-2]
            published = valid_date(f"{stamp[4:]}-{stamp[2:4]}-{stamp[:2]}")
            body = "\n".join(page.extract_text() or "" for page in PdfReader(path).pages)
            sources[identifier] = body, published, path.name
    for gazette, (body, published, source) in sorted(sources.items()):
        for item, scope, notification, effective, basis in appointments(body, published, act_title):
            if not 1 <= item <= ITEM_COUNTS[act_year]:
                raise ValueError(f"{gazette} has an invalid schedule item {item}")
            number = gazette.split("-")[-1]
            yield (item, scope, notification, published, effective, basis, gazette, source,
                   f"https://egazette.gov.in/WriteReadData/{published.year}/{number}.pdf")


def apply_corrigenda(rows, manifest, item_count):
    corrections = {}
    if manifest:
        with manifest.open(encoding="utf-8", newline="") as file:
            for correction in csv.DictReader(file):
                key = correction["notice"], correction["gazette"], int(correction["printed_item"])
                if key in corrections:
                    raise ValueError(f"Duplicate correction for {key}")
                corrections[key] = correction
    for old_item, scope, notice, published, effective, basis, gazette, source, pdf in rows:
        correction = corrections.pop((notice, gazette, old_item), None)
        if correction:
            if scope != str(old_item) or not 1 <= int(correction["corrected_item"]) <= item_count:
                raise ValueError(f"Unexpected scope in correction for {notice}")
            yield (int(correction["corrected_item"]), scope, notice, published, effective, basis, gazette,
                   source, pdf, correction["correction_notice"], correction["correction_pdf"])
        else:
            yield old_item, scope, notice, published, effective, basis, gazette, source, pdf, "", ""
    if corrections:
        raise ValueError(f"Corrections did not match a scanned notice: {sorted(corrections)}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("snapshot", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--act-year", type=int, choices=ITEM_COUNTS, default=2026)
    parser.add_argument("--supplement-pdfs", type=Path)
    parser.add_argument("--corrections", type=Path)
    args = parser.parse_args()
    rows = sorted(apply_corrigenda(scan(args.snapshot, args.supplement_pdfs, args.act_year),
                                   args.corrections, ITEM_COUNTS[args.act_year]))
    with args.output.open("w", encoding="utf-8", newline="") as file:
        writer = csv.writer(file, lineterminator="\n")
        writer.writerow(("item", "scope_as_printed", "notice", "gazette_record_date", "appointed_date",
                         "date_basis", "gazette", "source", "official_pdf", "correction_notice", "correction_pdf"))
        writer.writerows(rows)


if __name__ == "__main__":
    main()
