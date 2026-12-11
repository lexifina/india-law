"""Replay selected fire legislation, commencement and form checks in four jurisdictions."""

import argparse
from datetime import date
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_delegated_rules import read_pages, write_csv
from scan_telecom_authorisation import flattened


HEADING = re.compile(r"^\s*(\d{1,2})\.(?!\d)", re.M)
FORM = re.compile(r"^\s*form\s*[‘’'“”]?([A-Z])(?:[’'”]|(?=\s|:|$))", re.M | re.I)
REFERENCE = re.compile(r"\b(rules?|sections?)\s+(\d{1,3})\s*([A-Z])?\b", re.I)
INTERNAL = re.compile(r"^\s*(?:(?:\([0-9ivx]+\)\s*)?of (?:these rules|the Act|this Act)\b)", re.I)


def sequence(pages, start, end, expected, supplements):
    positions = []
    for page in range(start, end + 1):
        seen = [int(h[1]) for h in HEADING.finditer(pages[page])]
        # Section numbers lost from the scan are verified against the page image.
        for insertion, labels in supplements.get(page, []):
            if any(label in seen for label in labels):
                raise ValueError(f"Partial or duplicate transcribed heading on page {page}")
            offset = seen.index(insertion)
            seen[offset:offset] = labels
        for label in seen:
            if label == len(positions) + 1 and label <= expected:
                positions.append((label, page, "visual" if any(label in labels
                                  for _, labels in supplements.get(page, [])) else "text"))
    if len(positions) != expected:
        raise ValueError(f"Recovered {len(positions)} of {expected} headings from pages {start}–{end}")
    return positions


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    pages = {name: read_pages((documents / name).with_suffix(".txt").read_text(encoding="utf-8"))
             for name in selected}
    structure, indexed, order = [], {}, {}
    for row in csv_records(data / "numbering-checklist.csv"):
        name, kind = row["document"], row["kind"]
        first, last, count = (int(row[key]) for key in ("first", "last", "count"))
        supplements = {19: [(8, [5, 6, 7])]} if row.get("visual_gap") == "mp-act-page-19" else {}
        if kind == "amendment August":
            headings = []
            for p in range(first, last + 1):
                headings.extend((int(m[1]), p, "text") for m in re.finditer(
                    r"^\s*(\d+)\.\s+(?=Short title|In the Delhi Fire Service)", pages[name][p], re.M))
            if [item[0] for item in headings] != [1, 2, 3, 4, 5, 6, 7, 6] or len(headings) != count:
                raise ValueError(f"Unexpected August amendment sequence in {name}")
        else:
            headings = sequence(pages[name], first, last, count, supplements)
        structure.extend((name, kind, label, page, source) for label, page, source in headings)
        indexed[name] = {str(label) for label, _, _ in headings}
        order[name] = range(first, last + 1)

    assam = "assam-jan-vishwas-2026.pdf"
    schedule = list(csv_records(data / "assam-schedule-checklist.csv"))
    if [int(row["item"]) for row in schedule] != list(range(1, 7)):
        raise ValueError("The Assam schedule must have six item records")
    for row in schedule:
        if not re.search(row["pattern"], selected[assam][int(row["pdf_page"])], re.I):
            raise ValueError(f"Unexpected Assam schedule wording in item {row['item']}")

    forms = []
    for row in csv_records(data / "form-checklist.csv"):
        name, group = row["document"], row["group"]
        first, last = int(row["first"]), int(row["last"])
        required = set(row["labels"])
        found = {}
        for page in range(first, last + 1):
            for heading in FORM.finditer(pages[name][page]):
                form = heading[1].upper()
                if form in required:
                    found.setdefault(form, page)
        if found.keys() != required:
            raise ValueError(f"{name} {group}: missing forms {sorted(required - found.keys())}")
        forms.extend((name, group, form, page) for form, page in sorted(found.items()))

    address_rows, totals = [], []
    for row in csv_records(data / "address-checklist.csv"):
        doc, mode = row["document"], row["mode"]
        parent = indexed[row["parent"]] if row["parent"] else set()
        if row["parent_extra"]:
            parent = parent | set(row["parent_extra"].split())
        count, flagged = 0, 0
        for page in order[doc]:
            body = flattened(pages[doc][page])
            for match in REFERENCE.finditer(body):
                kind = match[1].lower().rstrip("s")
                value = match[2] + (match[3] or "").upper()
                if kind == "section" and not (parent and INTERNAL.match(body[match.end():])):
                    continue
                if kind == "rule" and mode == "parent only":
                    continue
                count += 1
                target = parent if kind == "section" else indexed[doc]
                if value not in target:
                    flagged += 1
                    address_rows.append((doc, page, kind, value, match[0].strip()))
        totals.append((doc, count, flagged))

    dates = []
    for row in csv_records(data / "date-checklist.csv"):
        start, end = date.fromisoformat(row["start"]), date.fromisoformat(row["end"])
        dates.append((row["comparison"], start, end, (end - start).days))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "numbered-provisions.csv", ("document", "kind", "label", "pdf_page", "heading_source"), structure)
    write_csv(output / "assam-schedule.csv", ("item", "short_title", "pdf_page"),
              [(row["item"], row["short_title"], row["pdf_page"]) for row in schedule])
    write_csv(output / "forms.csv", ("document", "group", "label", "pdf_page"), forms)
    write_csv(output / "address-leads.csv", ("document", "pdf_page", "kind", "label", "text"), address_rows)
    write_csv(output / "address-coverage.csv", ("document", "references", "leads"), totals)
    write_csv(output / "date-comparisons.csv", ("comparison", "start", "end", "elapsed_days"), dates)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
