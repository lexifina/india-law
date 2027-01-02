"""Resolve the selected state authority families and verify the Punjab notice batch."""

import argparse
from collections import Counter
from datetime import date, timedelta
import json
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import normalized, write_csv
from scan_gazette_extensions import MONTHS


FAMILIES = {
    "haryana": re.compile(r"(?:punjab|haryana) shops? and commercial establishments act 1958"),
    "tamil-nadu": re.compile(r"tamil nadu urban local bodies act 1998"),
    "punjab": re.compile(r"punjab electricity duty act 2005"),
}
CITATION = re.compile(r"section\s+([0-9]+[a-z]*)\s*(?:\([^)]*\))?\s+of\s+(?:the\s+)?(.+)", re.I)
NOTICE = re.compile(r"No\.\s*((?:ENRG|10/)[\w/-]+)\.?\s*[-–—]?\s*In exercise", re.I)
AUTHORITY = re.compile(r"powers conferred by section\s+(\d+(?:rd)?)\s+of the Punjab Electricity", re.I)
DAY = r"\d{1,2}(?:st|nd|rd|th),?\s+[A-Za-z]+,?\s+20\d{2}"
NOTICE_DATE = re.compile(rf"\bThe\s+({DAY})", re.I)
DATES = re.compile(rf"\bfrom\s+(?:the\s+)?({DAY})\s+to\s+({DAY})", re.I)
DURATION = re.compile(r"period of\s+(seven|ten)\s+years", re.I)
YEARS = {"seven": 7, "ten": 10}


def dated(text):
    day, month, year = text.replace(",", "").split()
    return date(int(year), MONTHS[month.lower()], int(day[:-2]))


def resolve_authorities(prior, registry):
    addresses = {(r["family"], r["section"]): r for r in csv_records(registry)}
    for row in csv_records(prior):
        pieces = row["source"].split("/")
        if pieces[0] != "states" or pieces[1] not in FAMILIES:
            continue
        family = pieces[1]
        cited = CITATION.fullmatch(row["citation"].strip())
        if not cited or not FAMILIES[family].fullmatch(normalized(cited[2].replace("&", " and "))):
            continue
        section = cited[1].lower()
        recorded = addresses.get((family, section))
        if recorded is None:
            raise ValueError(f"Unreviewed locator {family} {section} in {row['source']}")
        if row["cited_subsection"] and row["cited_subsection"] not in recorded["reviewed_subsections"].split():
            raise ValueError(f"Unreviewed subsection in {row['source']}: {row['citation']}")
        yield (family, row["source"], row["citation"], section, row["cited_subsection"], row["snapshot_result"],
               recorded["address_result"], recorded["printed_subject"], recorded["source_locator"])


def verify_punjab_notices(selected, notices):
    for row in csv_records(notices):
        body = selected[row["document"]][int(row["pdf_page"])]
        number = NOTICE.search(body)
        if number is None:
            raise ValueError(f"Missing notice number in {row['document']}")
        signoff = re.split(r"\bSd\.?\s*/\s*-", selected[row["document"]][2], flags=re.I)
        locator, heading, endorsement, dates, duration = (
            AUTHORITY.search(body), NOTICE_DATE.search(body, 0, number.start()),
            NOTICE_DATE.search(signoff[-1]) if len(signoff) == 2 else None,
            DATES.search(body), DURATION.search(body),
        )
        if any(match is None for match in (locator, heading, endorsement, dates, duration)):
            raise ValueError(f"Missing printed notice data in {row['document']}")
        if locator[1].lower() != row["expected_locator"]:
            raise ValueError(f"Unexpected printed locator in {row['document']}")
        published = date.fromisoformat(row["published"])
        notice_date = dated(heading[1])
        signoff_date = dated(endorsement[1])
        start, end = map(dated, dates.groups())
        years = YEARS[duration[1].lower()]
        day_after_end = end + timedelta(days=1)
        cycle = (day_after_end.month, day_after_end.day) == (start.month, start.day)
        cycle = cycle and day_after_end.year - start.year == years
        yield (row["document"], row["pdf_page"], number[1], locator[1].lower(), published, notice_date, signoff_date,
               start, end, years, cycle, start < signoff_date < notice_date < published,
               "whichever is earlier" in body.casefold())


def scan(authorities, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    resolutions = list(resolve_authorities(authorities, data / "parent-address-checklist.csv"))
    notices = list(verify_punjab_notices(selected, data / "punjab-notice-sources.csv"))
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "authority-resolutions.csv", ("family", "source", "citation", "section", "subsection",
              "original_index_status", "address_result", "printed_subject", "source_locator"), resolutions)
    write_csv(output / "punjab-exemption-periods.csv", ("document", "pdf_page", "notice_number", "printed_locator",
              "published", "notice_dated", "signoff_dated", "period_start", "period_end", "declared_years",
              "anniversary_matches", "start_precedes_both_dates_and_publication", "earlier_exhaustion_condition"), notices)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)
    print(json.dumps({"state_citations": dict(Counter(row[0] for row in resolutions)),
                      "address_results": dict(Counter(row[6] for row in resolutions)),
                      "punjab_notices": len(notices)}, sort_keys=True))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("authorities", "documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
