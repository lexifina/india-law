"""Locate possible Act boundaries inside single-act corpus files."""

import argparse
from collections import Counter
from pathlib import Path
import re
import sys

from scan_competition_procedure import check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_snapshot import EDITORIAL, dataset


ENACTING = re.compile(r"\b(?:be it|it is hereby)\s+enacted\b.{3,185}?\bas follows\b", re.I | re.S)
NUMBERED_ACT_TITLE = re.compile(
    r"^(?:#{1,6} +|\*\*)?THE [A-Z0-9 ,().&’'/\-—–]{7,155}?\bACT,?\s+[12TIl][09O][0-9OIlT]{2}"
    r"[ \t,.()\-–—]*(?:\n\s*)?\(?[ \t]*(?:ACT )?No\.?\s*\d+[A-Z]?\s+O[FPRKS]\s+\d{4}\b",
    re.I | re.M,
)
SHORT_TITLE = re.compile(r"\bThis Act may be called\b[ \t]+([^\n]{7,190})", re.I)


def candidates(corpus, shared):
    sys.path.insert(0, str((shared / "ingest").resolve()))
    from textscan import is_law_file

    coverage = Counter()
    matches = []
    for group in ("acts", "amending-acts"):
        files = sorted((corpus / "central" / group).rglob("*.md"))
        files.extend(sorted((corpus / "states").glob(f"*/{group}/**/*.md")))
        for path in files:
            relative = path.relative_to(corpus)
            source = relative.as_posix()
            if not is_law_file(source):
                continue
            coverage[dataset(relative)] += 1
            body = path.read_text(encoding="utf-8").partition(EDITORIAL)[0]
            for match in list(ENACTING.finditer(body))[1:]:
                matches.append((source, "repeated enacting formula", body.count("\n", 0, match.start()) + 1,
                                " ".join(body[max(0, match.start() - 390):match.end()].split())))
            for match in NUMBERED_ACT_TITLE.finditer(body, 491):
                matches.append((source, "later numbered Act heading", body.count("\n", 0, match.start()) + 1,
                                " ".join(match[0].split())))
            for match in list(SHORT_TITLE.finditer(body))[1:]:
                matches.append((source, "additional short title", body.count("\n", 0, match.start()) + 1,
                                " ".join(match[1].split())))
    return sorted(coverage.items()), matches


def scan(corpus, shared, documents, data, output):
    coverage, signals = candidates(corpus, shared)
    selected, pdf_coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), coverage)
    write_csv(output / "corpus-candidates.csv", ("source", "signal", "line", "excerpt"), signals)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), pdf_coverage)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "shared", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    scan(**vars(parser.parse_args()))
