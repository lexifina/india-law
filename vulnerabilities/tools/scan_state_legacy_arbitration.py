"""Replay the Uttar Pradesh and Rajasthan arbitration and successor-law screens."""

import argparse
from collections import Counter
from pathlib import Path
import re
import sys

from scan_arbitration_legacy_references import LEGACY_TITLE, excerpt
from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_food_safety_licensing import labelled_units
from scan_snapshot import EDITORIAL, TREES, dataset, text_and_metadata


INSTRUMENT_NAMES = {
    "UP municipal corporations": r"Uttar\s+Pradesh\s+\[?Municipal\s+Corporations?\]?\s+(?:Adhiniyam|Act)\s*,?\s*1959",
    "UP agricultural credit": r"(?:Uttar\s+Pradesh|U\s*\.\s*P\s*\.)\s+Agricultural\s+Credit\s+Act\s*,?\s*1973",
    "UP public moneys recovery": r"(?:Uttar\s+Pradesh|U\s*\.\s*P\s*\.)\s+Public\s+Moneys?\s*\(Recovery\s+of\s+Dues\)\s+Act\s*,?\s*1972",
    "UP motor vehicle requisition": r"(?:United\s+Provinces|Uttar\s+Pradesh)\s+Requisition\s+of\s+Motor\s+Vehicles\s*\(Emergency\s+Powers\)\s+Act\s*,?\s*1947",
    "UP industrial disputes": r"(?:United\s+Provinces|Uttar\s+Pradesh|U\s*\.\s*P\s*\.)\s+Industrial\s+Disputes?\s+Act\s*,?\s*1947",
    "Rajasthan urban improvement": r"Rajasthan\s+Urban\s+Improvement\s+Act\s*,?\s*1959",
}
CORPUS_PATTERNS = {name: re.compile(pattern, re.I) for name, pattern in INSTRUMENT_NAMES.items()}
PRINCIPAL_PATTERNS = {
    "Arbitration Act 1940": LEGACY_TITLE,
    "Criminal procedure 1898": re.compile(r"\bCode\s+of\s+Criminal\s+Procedure\s*,?\s*1898\b", re.I),
    "Indian Penal Code": re.compile(r"\bIndian\s+Penal\s+Code\b", re.I),
    "Indian Evidence Act 1872": re.compile(r"\bIndian\s+Evidence\s+Act\s*,?\s*1872\b", re.I),
    "Industrial Disputes Appellate Tribunal 1950": re.compile(
        r"\bIndustrial\s+Disputes?\s*\(\s*Appellate\s*\)?\s+Tribunal\s*\)?\s+Act\s*,?\s*1950\b", re.I
    ),
    "Industrial Employment Standing Orders 1946": re.compile(
        r"\bIndustrial\s+Employment\s*\(\s*Standing\s+Orders\s*\)\s+Act\s*,?\s*1946\b", re.I
    ),
    "UP Land Revenue 1901": re.compile(r"\bLand\s+Revenue\s+Act\s*,?\s*1901\b", re.I),
    "UP Zamindari Abolition 1950": re.compile(r"\bZamindari\s+Abolition\s+and\s+Land\s+Reforms\s+Act\s*,?\s*1950\b", re.I),
    "Land Acquisition Act 1894": re.compile(r"\bLand\s+Acquisition\s+Act\s*,?\s*1894\b", re.I),
}


def screen_corpus(corpus, shared):
    sys.path.insert(0, str((shared / "ingest").resolve()))
    from textscan import is_law_file

    counts = Counter()
    references = []
    for tree in TREES:
        for path in sorted((corpus / tree).rglob("*.md")):
            relative = path.relative_to(corpus)
            source = relative.as_posix()
            if not is_law_file(source):
                continue
            category = dataset(relative)
            counts[category] += 1
            body, _ = text_and_metadata(path.read_text(encoding="utf-8"))
            body = body.partition(EDITORIAL)[0]
            for name, pattern in CORPUS_PATTERNS.items():
                matches = list(pattern.finditer(body))
                if matches:
                    references.append((category, source, name, len(matches), excerpt(body, matches[0])))
    return counts, references


def screen_principals(documents, principal_sources):
    coverage = []
    references = []
    for row in csv_records(principal_sources):
        filename = row["document"]
        pages = read_pages((documents / filename).with_suffix(".txt").read_text(encoding="utf-8"))
        if len(pages) != int(row["pages"]):
            raise ValueError(f"Unexpected number of pages in {filename}")
        searchable = 0
        for number, raw in sorted(pages.items()):
            body = " ".join(raw.split())
            if re.search(r"[a-zA-Z]{4,}", re.sub(r"\bIndiaCode\b", "", body, flags=re.I)):
                searchable += 1
            for name, pattern in PRINCIPAL_PATTERNS.items():
                matches = list(pattern.finditer(body))
                if matches:
                    references.append((filename, number, name, len(matches), excerpt(body, matches[0])))
        coverage.append((filename, row["text_method"], len(pages), searchable))
    return coverage, references


def scan(corpus, shared, documents, data, output):
    sources, pdf_coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(sources, data / "source-checklist.csv"))
    numbers = list(labelled_units(sources, data / "labelled-units.csv"))
    principal_coverage, principal_hits = screen_principals(documents, data / "principal-sources.csv")
    counts, hits = screen_corpus(corpus, shared)

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv",
              ("document", "total_pages", "selected_pages", "selected_page_count", "pages_with_searchable_english"),
              pdf_coverage)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "numbered-units.csv", ("document", "kind", "label", "pdf_page"), numbers)
    write_csv(output / "principal-coverage.csv",
              ("document", "text_method", "pages_screened", "pages_with_searchable_english"), principal_coverage)
    write_csv(output / "principal-candidates.csv",
              ("document", "pdf_page", "citation_family", "mentions", "excerpt"), principal_hits)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), sorted(counts.items()))
    write_csv(output / "corpus-candidates.csv",
              ("category", "source", "instrument", "mentions", "excerpt"), hits)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "shared", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    scan(**vars(parser.parse_args()))
