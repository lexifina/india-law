"""Replay state works-contract tribunal checks across the full pinned snapshot."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_snapshot import EDITORIAL, PUBLISHED, TREES, dataset, text_and_metadata


STATE_TRIBUNAL = re.compile(
    r"\b(?:madhyastham\s+adhikaran|(?:bihar|gujarat)\s+public\s+works?\s+contracts?\s+"
    r"disputes?\s+arbitration\s+tribunal|(?:chhattisgarh|madhya\s+pradesh)\s+(?:state\s+)?"
    r"arbitration\s+tribunal|public\s+works?\s+contracts?\s+disputes?\s+arbitration\s+tribunal)"
    r"\b|माध्यस्थम्?\s+(?:अधि|न्याया)करण|लोक\s+कार्य\s+संविदा\s+विवाद",
    re.I,
)
WORKS = re.compile(r"\b(?:works?\s+contracts?|public\s+undertakings?|final\s+authority)\b", re.I)
ARBITRATION = re.compile(
    r"\b(?:arbitral\s+tribunal|arbitration\s+(?:tribunal|clause|act)|arbitrator)\b", re.I,
)
CHECKS = {
    "named state tribunal": STATE_TRIBUNAL,
    "covered contracts and parties": re.compile(
        r"\b(?:works?\s+contracts?|public\s+undertakings?|municipal\s+corporation|"
        r"concession\s+agreements?|parties\s+to\s+the\s+contract)\b", re.I,
    ),
    "reference and limitation": re.compile(
        r"\b(?:reference\s+petition|final\s+authority|limitation|condon\w+|"
        r"one\s+year\s+from|section\s+7[-\s]*B)\b", re.I,
    ),
    "transfer, award and revision": re.compile(
        r"\b(?:stand\s+transferred|interim\s+award|power\s+of\s+revision|"
        r"revision\s+application|set\s+aside|deemed\s+to\s+be\s+a?\s*decree)\b", re.I,
    ),
    "commencement and legacy references": re.compile(
        r"\b(?:Arbitration\s+Act\s*,?\s+1940|Code\s+of\s+Criminal\s+Procedure|"
        r"Indian\s+Penal\s+Code|retrospectiv\w+|with\s+effect\s+from|provisions?\s+of\s+section\s+21)\b",
        re.I,
    ),
}


def screen(corpus, shared):
    # Share the file inclusion predicate with the upstream current-text screen.
    import sys
    sys.path.insert(0, str((shared / "ingest").resolve()))
    from textscan import is_law_file

    counts = Counter()
    mentions = []
    for tree in TREES:
        for path in sorted((corpus / tree).rglob("*.md")):
            relative = path.relative_to(corpus)
            source = relative.as_posix()
            if not is_law_file(source):
                continue
            category = dataset(relative)
            counts[category] += 1
            body, metadata = text_and_metadata(path.read_text(encoding="utf-8"))
            body = body.partition(EDITORIAL)[0]
            if not (STATE_TRIBUNAL.search(body) or (WORKS.search(body) and ARBITRATION.search(body))):
                continue
            published = PUBLISHED.search(metadata)
            for label, pattern in CHECKS.items():
                matches = list(pattern.finditer(body))
                if matches:
                    start, end = matches[0].span()
                    excerpt = " ".join(body[max(0, start - 75):end + 100].split())
                    mentions.append((category, source, published[1] if published else "",
                                     label, len(matches), excerpt))
    return counts, mentions


def scan(corpus, shared, documents, data, output):
    sources, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(sources, data / "source-checklist.csv"))
    units = list(labelled_units(sources, data / "labelled-units.csv"))
    counts, mentions = screen(corpus, shared)

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "numbered-units.csv", ("document", "kind", "label", "pdf_page"), units)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), sorted(counts.items()))
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "check", "mentions", "excerpt"),
              mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "shared", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    arguments = parser.parse_args()
    scan(arguments.corpus, arguments.shared, arguments.documents, arguments.data, arguments.output)
