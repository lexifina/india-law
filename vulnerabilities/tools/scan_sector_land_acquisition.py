"""Replay the sector statute audit and screen both linked legacy titles."""

import argparse
from pathlib import Path
import re

from scan_arbitration_legacy_references import screen_catalogue, screen_corpus
from scan_competition_procedure import check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units


SECTOR_LEGACY_TITLES = re.compile(
    r"\b(?:Land\s+Acquisition\s+Act(?:\s*[,.-])?\s*(?:of\s+)?1894|"
    r"(?:Indian\s+)?Companies\s+Act(?:\s*[,.-])?\s*(?:of\s+)?1913)\b",
    re.I,
)


def scan(corpus, shared, catalogue, documents, data, output, pattern=SECTOR_LEGACY_TITLES):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    units = list(labelled_units(selected, data / "labelled-units.csv"))
    counts, corpus_hits = screen_corpus(corpus, shared, set(), pattern)
    collections, catalogue_hits = screen_catalogue(catalogue, pattern)

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv",
              ("document", "total_pages", "selected_pages", "selected_page_count", "pages_with_searchable_english"),
              coverage)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "numbered-units.csv", ("document", "kind", "label", "pdf_page"), units)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), sorted(counts.items()))
    write_csv(output / "corpus-references.csv", ("category", "source", "mentions", "excerpt"),
              [(category, source, mentions, excerpt) for category, source, _, mentions, excerpt in corpus_hits])
    write_csv(output / "catalogue-coverage.csv",
              ("collection", "cache_pages", "distinct_raw_sections", "searchable_sections", "raw_page_stream_sha256"),
              collections)
    write_csv(output / "catalogue-references.csv", ("act_id", "act_title", "section", "item_uuid", "mentions", "excerpt"),
              catalogue_hits)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("corpus", "shared", "catalogue", "documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
