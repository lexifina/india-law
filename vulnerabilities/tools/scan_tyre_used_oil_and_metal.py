"""Replay source, provision and target-rate checks for tyre, oil and metal rules."""

import argparse
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources
from scan_delegated_rules import write_csv
from scan_public_service_delivery import index_units


TYRE = "waste-tyre-amendment-2022.pdf"
OIL = "used-oil-amendment-2023.pdf"
METAL = "non-ferrous-scrap-amendment-2025.pdf"
YEAR = r"\d{4}\s*-\s*(?:\d{4}|20\s*\d{2})"
TYRE_ROWS = re.compile(
    rf"\((?:i|ii|iii)\) EPR obligation of the year ({YEAR}).{{0,105}}?"
    rf"(\d+)% of the quantity of new.{{0,140}}?({YEAR})",
    re.I,
)
OIL_ROWS = re.compile(
    rf"\((?:i|ii|iii|iv|v|vi|vii)\) Extended Producer Responsibility obligation "
    rf"(?:of|for) the year ({YEAR}).{{0,130}}?(\d+)% of the base oil or lubrication oil "
    rf"sold or imported in the year ({YEAR}|\(Y-2\))",
    re.I,
)
METAL_ROWS = re.compile(rf"\((?:i|ii|iii|iv|v|vi|vii)\)\s*({YEAR})( onwards)?\s+(\d+)%")
CONTENT_ROWS = re.compile(r"\((?:i|ii|iii)\)\s+(Aluminium|Copper|Zinc)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)")
CONTENT_YEARS = re.compile(r"\b(\d{4}-\d{2})\s+(\d{4}-\d{2})\s+(\d{4}-\d{2})\s+(\d{4}-\d{2})\s+\(i\) Aluminium")


def checked_rows(pattern, body, expected):
    matches = pattern.findall(body)
    if len(matches) != expected:
        raise ValueError(f"Expected {expected} rows for {pattern.pattern} but found {len(matches)}")
    return matches


def compact_year(label):
    return "".join(label.split())


def index_target_rates(selected):
    tyre_target_page = selected[TYRE][11]
    tyre_rows = checked_rows(TYRE_ROWS, tyre_target_page, 3)
    for year, rate, base in tyre_rows:
        yield "new-tyre recycling targets", "new tyres", TYRE, 11, compact_year(year), rate, compact_year(base), False

    oil_rows = checked_rows(OIL_ROWS, selected[OIL][14], 7)
    for year, rate, base in oil_rows:
        yield "base or lubrication oil recycling targets", "oil producers", OIL, 14, compact_year(year), rate, compact_year(base), base == "(Y-2)"

    metal_rows = checked_rows(METAL_ROWS, selected[METAL][22], 7)
    for year, onwards, rate in metal_rows:
        yield "metal recycling targets", "metal producers", METAL, 22, compact_year(year), rate, "Y-X", bool(onwards)

    content_page = selected[METAL][23]
    years = checked_rows(CONTENT_YEARS, content_page, 1)[0]
    for metal, *rates in checked_rows(CONTENT_ROWS, content_page, 3):
        for year, rate in zip(years, rates, strict=True):
            yield "metal recycled-content targets", metal, METAL, 23, year, rate, "denominator in Schedule XIII footnote", False


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    units = list(index_units(selected, data))
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    targets = list(index_target_rates(selected))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "indexed-units.csv", ("group", "label", "document", "pdf_page"), units)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "target-rates.csv", ("table", "category", "document", "pdf_page", "financial_year",
              "rate_percent", "base", "continues"), targets)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("documents", "data", "output"):
        parser.add_argument(name, type=Path)
    scan(**vars(parser.parse_args()))
