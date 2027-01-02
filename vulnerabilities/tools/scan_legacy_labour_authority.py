"""Replay legacy labour Act citation and original Gazette checks."""

import argparse
from collections import Counter
from datetime import datetime
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import DIRECT, normalized, write_csv


TRANSITION = "2025-11-21"
PATH_DATE = re.compile(r"/((?:19|20)\d\d)/(\d\d)/(\d\d)/")
RECITAL_NUMBER = re.compile(r"[\s,.]*\(\s*(?:(?:Central\s+)?Act\s*)?(?:No\.?\s*)?(\d+\s+of\s+\d{4})\b", re.I)
ORDER_DATE = re.compile(r"Notification\s+The\s+(\d{1,2})(?:st|nd|rd|th)?\s+([a-z]+),?\s+(\d{4})", re.I)
MASTHEAD_DATE = re.compile(r"CHANDIGARH,\s*[a-z]+,\s*([a-z]+)\s*(\d{1,2}),\s*(\d{4})", re.I)


def resolve(authorities, registry, originals):
    addresses = {(row["act"], row["section"]): row for row in csv_records(registry)}
    acts = {act for act, _ in addresses}
    for row in csv_records(authorities):
        if row["snapshot_result"] != "parent_outside_index":
            continue
        citation = row["citation"]
        match = DIRECT.fullmatch(citation.strip())
        if not match:
            continue
        act = normalized(f"{match[3]} {match[4]}".replace("&", " and "))
        if act not in acts:
            continue
        section, subsection = match[1].upper(), row["cited_subsection"].upper()
        source = row["source"]
        entry = addresses[(act, section)]
        if subsection and subsection not in entry["cited_subsections"].split():
            raise ValueError(f"Unreviewed subsection in {source}: {citation}")
        _, found, tail = row["recital"].partition(citation)
        if not found:
            raise ValueError(f"Missing citation in recital in {source}")
        date = "-".join(PATH_DATE.search(source).groups())
        original = originals.get(source)
        if date >= TRANSITION and not original:
            raise ValueError(f"Missing original Gazette review in {source}")
        number = RECITAL_NUMBER.match(tail)
        yield (source, date, act, citation, section, subsection, entry["subject"], entry["document"], entry["pdf_pages"],
               " ".join(number[1].split()) if number else "", original["document"] if original else "")


def night_exemptions(selected, originals):
    for source, review in originals.items():
        if review["case"] != "night exemption":
            continue
        document, page = review["document"], int(review["pdf_page"])
        body = selected[document][page]
        order = ORDER_DATE.search(body)
        publication = MASTHEAD_DATE.search(body)
        if not order or not publication:
            raise ValueError(f"Missing printed dates in {document}, page {page}")
        issued = datetime.strptime(" ".join(order.groups()), "%d %B %Y").date().isoformat()
        published = datetime.strptime(" ".join(publication.groups()), "%B %d %Y").date().isoformat()
        yield source, document, issued, published, review["catalogue_date"]


def scan(authorities, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    originals = {row["source"]: row for row in csv_records(data / "post-gazette-register.csv")}
    rows = list(resolve(authorities, data / "parent-addresses.csv", originals))
    totals = Counter((row[2], row[4], row[5]) for row in rows)
    nights = list(night_exemptions(selected, originals))
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "authority-resolutions.csv", ("source", "catalogue_date", "act", "citation", "section", "subsection",
              "subject", "parent_document", "parent_pdf_pages", "recital_act_number", "reviewed_original"), rows)
    write_csv(output / "authority-group-totals.csv", ("act", "section", "subsection", "mentions"),
              ((*key, count) for key, count in sorted(totals.items())))
    write_csv(output / "night-exemption-dates.csv", ("source", "document", "order_heading_date", "gazette_masthead_date",
              "catalogue_date"), nights)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("authorities", "documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
