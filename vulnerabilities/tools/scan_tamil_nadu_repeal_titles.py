"""Transcribe the 2026 repeal schedules and screen Tamil Nadu Gazette text for their titles."""

import argparse
import csv
import re
from collections import Counter, defaultdict
from pathlib import Path

from scan_publisher_pdfs import signature


PUBLISHED = re.compile(r'^published:\s*["\']?(\d{4}-\d{2}-\d{2})', re.M)
PAGE = re.compile(r"^--- PDF (\d+) ---\n", re.M)
ROW = re.compile(r"^(\d{1,3})\s*\.\s*((?:18|19|20)\d{2})\s+([0-9]+|[IVXLCDM]+)\s+(.+)")
PAGE_HEADER = re.compile(
    r"TAMIL NADU GOVERNMENT GAZETTE|^S\.?\s*No\.?\s+Year|^\(1\)(?:\s*\([2-5]\))+\s*$"
    r"|^Short Title[.]?$|^\d+$", re.I
)
SERIES = {
    "Tamil Nadu Regulations.": "Tamil Nadu Regulations",
    "President’s Act.": "President's Acts",
    "Tamil Nadu Acts.": "Tamil Nadu Acts",
}


def extract_schedule(pages, page_range, num_entries):
    rows = []
    series = ""
    for page in page_range:
        for line in pages[page].splitlines():
            line = " ".join(line.split())
            if line.startswith("(By Order of the Governor)"):
                break
            if line in SERIES:
                series = SERIES[line]
            elif match := ROW.match(line):
                if not series:
                    raise ValueError(f"No enacting series for item {match[1]} on page {page}")
                rows.append([int(match[1]), series, match[2], match[3], page, match[4]])
            elif rows and line and not PAGE_HEADER.search(line):
                rows[-1][-1] += " " + line
    if [row[0] for row in rows] != list(range(1, num_entries + 1)):
        raise ValueError(f"Unexpected item sequence on pages {page_range}")
    return rows


def write_ledger(text_path, output):
    parts = PAGE.split(text_path.read_text(encoding="utf-8"))
    pages = {int(page): body for page, body in zip(parts[1::2], parts[2::2])}
    with output.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(("repealing_act_2026", "item", "enacting_series", "act_year", "act_number",
                         "pdf_page", "printed_short_title"))
        for act, page_range, num_entries in ((3, range(3, 4), 13), (4, range(6, 27), 415)):
            writer.writerows((act, *row) for row in extract_schedule(pages, page_range, num_entries))


def title_variants(title):
    name = re.sub(r"^the ", "", signature(title), count=1)
    names = {name, name.replace("tamil nadu ", "madras ", 1)}
    for variant in tuple(names):
        if "livestock" in variant:
            names.add(variant.replace("livestock", "live stock"))
        if "co operative" in variant:
            names.add(variant.replace("co operative", "cooperative"))
    return names


def scan(ledger, gazette_tree, output, effective_date):
    titles = defaultdict(list)
    with ledger.open(encoding="utf-8", newline="") as stream:
        for row in csv.DictReader(stream):
            for name in title_variants(row["printed_short_title"]):
                titles[name].append((row["repealing_act_2026"], row["item"]))
    names = sorted(titles, key=lambda name: (-len(name), name))
    pattern = re.compile(r"\b(?:" + "|".join(map(re.escape, names)) + r")\b")

    coverage = Counter()
    with (output / "repeal-candidates.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(("gazette_path", "publication_date", "date_band", "repealing_act_2026",
                         "item", "matched_title"))
        for path in sorted(gazette_tree.rglob("*.md")):
            raw = path.read_text(encoding="utf-8")
            body = raw
            metadata = ""
            if raw.startswith("---\n"):
                metadata, _, body = raw[4:].partition("\n---\n")
            date = PUBLISHED.search(metadata)
            published = date[1] if date else ""
            band = "undated" if not published else "on_or_after" if published >= effective_date else "earlier"
            coverage[band, "files"] += 1
            for name in sorted({match[0] for match in pattern.finditer(signature(body))}):
                for repeal, item in titles[name]:
                    writer.writerow((path.relative_to(gazette_tree).as_posix(), published, band, repeal, item, name))
                    coverage[band, "candidates"] += 1
    with (output / "repeal-coverage.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(("date_band", "gazette_files", "candidate_references"))
        for band in ("earlier", "on_or_after", "undated"):
            writer.writerow((band, coverage[band, "files"], coverage[band, "candidates"]))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("repeal_pdf_text", type=Path, help="Gazette PDF text from extract_paginated_pdf_text.swift")
    parser.add_argument("gazette_tree", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--effective-date", required=True)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    ledger = args.output / "tamil-nadu-repeal-schedule.csv"
    write_ledger(args.repeal_pdf_text, ledger)
    scan(ledger, args.gazette_tree, args.output, args.effective_date)
