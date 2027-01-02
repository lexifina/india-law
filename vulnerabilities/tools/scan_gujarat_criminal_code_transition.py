"""Replay Gujarat court-manual source checks and compare detected code citation pairs."""

import argparse
from collections import Counter, defaultdict
from html.parser import HTMLParser
from pathlib import Path
import re
import sys

from scan_competition_procedure import check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_food_safety_licensing import labelled_units
from scan_snapshot import EDITORIAL, PUBLISHED, TREES, dataset, text_and_metadata


NOTICES = (
    ("criminal", "gujarat-criminal-manual-notification-2026.txt"),
    ("civil", "gujarat-civil-manual-notification-2026.txt"),
    ("rules", "gujarat-high-court-rules-notification-2026.txt"),
)
FAMILIES = ("bnss", "bns", "bsa")
MAIN_SECTION = re.compile(r"^(?:\[\s*)?(\d{1,3}[A-Z]?)(?=\.|\s|\(|$)")
DIRECTION = re.compile(
    r"\b(?:Insert|Substitute|Delete|Renumber)\s+the\s+(?:following|existing|[sn]ub.para|word|words|para|figure)",
    re.I,
)
TABLE_HEADER = re.compile(
    r"^\s*Sr\..{0,110}\n[^\n]*(?:No\.|rule)[^\n]*\n[^\n]*(?:Form|Para)[^\n]*\n", re.I,
)
CITATION = re.compile(
    r"\b(?:sections?|sec\.?)\s*\.?\s*([1-9]\d{0,2}[A-Za-z]?)(?:\s*\(([0-9A-Za-z]+)\))?", re.I,
)
ACT_NAME = re.compile(
    r"Code\s+of\s+Criminal\s+Procedure|Criminal\s+Procedure\s+Code|Indian\s+Penal\s+Code|"
    r"(?:Indian\s+)?Evidence\s+Act|Bharatiya\s+Nagarik|Bharatiya\s+Nyaya|Bharatiya\s+S[ah]+kshya|of\s+the\s+Sanhita",
    re.I,
)
PAIR_NAMES = {
    "bnss": (r"criminal\s+procedure|code\s+of\s+criminal", "sanhita|nagarik"),
    "bsa": (r"evidence\s+act", "bharatiya|adhiniyam"),
    "bns": (r"penal\s+code", "bharatiya|sanhita"),
}
SUBJECT = re.compile(
    r"\b(?:criminal\s+manual|civil\s+manual|gujarat\s+high\s+court\s+rules|"
    r"bharatiya\s+nagarik\s+surak[sc]ha\s+sanhita|bharatiya\s+nyaya\s+sanhita|"
    r"bharatiya\s+sa[kh]+shya\s+adhiniyam|code\s+of\s+criminal\s+procedure)\b",
    re.I,
)
CHECKS = {
    "court manuals and rules": re.compile(r"\b(?:criminal\s+manual|civil\s+manual|high\s+court\s+rules)\b", re.I),
    "code naming and transition": re.compile(
        r"\b(?:b\.?n\.?s\.?s\.?|bharatiya\s+nagarik\s+suraksha|bharatiya\s+sakshya|"
        r"bharatiya\s+nyaya|1st\s+july\s*,?\s+2024|section\s+531|repeal(?:ed)?|savings)\b", re.I,
    ),
    "criminal procedure and evidence references": re.compile(
        r"\b(?:code\s+of\s+criminal\s+procedure|criminal\s+procedure\s+code|"
        r"indian\s+penal\s+code|indian\s+evidence\s+act|criminal\s+jurisdiction)\b", re.I,
    ),
    "filing and reporting directions": re.compile(
        r"\b(?:annual\s+statement|reporting\s+form|committ?al|cognizance|"
        r"magistrate|adjournment|hearing|electronic\s+means)\b", re.I,
    ),
}


class CrosswalkTable(HTMLParser):
    """Collect the text cells of the NCRB's two-column comparisons."""

    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.rows = []
        self.row = None
        self.cell = None

    def handle_starttag(self, tag, attrs):
        if tag == "tr":
            self.row = []
        elif tag in {"th", "td"} and self.row is not None:
            self.cell = []
        elif tag in {"br", "p", "div", "li"} and self.cell is not None:
            self.cell.append(" ")

    def handle_data(self, data):
        if self.cell is not None:
            self.cell.append(data)

    def handle_endtag(self, tag):
        if tag in {"th", "td"} and self.cell is not None:
            self.row.append(" ".join("".join(self.cell).split()))
            self.cell = None
        elif tag == "tr" and self.row is not None:
            self.rows.append(self.row)
            self.row = None


def crosswalks(documents):
    result = {}
    for family in FAMILIES:
        table = CrosswalkTable()
        table.feed((documents / f"ncrb-{family}-crosswalk.html").read_text(encoding="utf-8-sig"))
        index = defaultdict(set)
        for row in table.rows:
            if len(row) == 2:
                new, old = row
                if (new_section := MAIN_SECTION.match(new)) and (old_section := MAIN_SECTION.match(old)):
                    index[old_section[1]].add(new_section[1])
        result[family] = index
    return result


def directions(path):
    pages = read_pages(path.read_text(encoding="utf-8"))
    text = ""
    starts = []
    for page, body in pages.items():
        starts.append((len(text), page))
        text += " " + " ".join(TABLE_HEADER.sub("", body).split())
    positions = [match.start() for match in DIRECTION.finditer(text)] + [len(text)]
    for first, stop in zip(positions, positions[1:]):
        yield max(page for offset, page in starts if offset <= first), text[first:stop].strip()


def notification_checks(documents):
    walk = crosswalks(documents)
    actions = []
    pairs = []
    for source, filename in NOTICES:
        for page, body in directions(documents / filename):
            actions.append((source, page, body[:450]))
            possible = [hit for hit in CITATION.finditer(body) if ACT_NAME.search(body[hit.end():hit.end()+60])]
            if len(possible) != 2:
                continue
            old, new = possible
            old_context = body[old.end():old.end()+75].casefold()
            new_context = body[new.end():new.end()+75].casefold()
            for family, (old_name, new_name) in PAIR_NAMES.items():
                if re.search(old_name, old_context) and re.search(new_name, new_context):
                    break
            else:
                continue
            old_number, new_number = old[1].upper(), new[1].upper()
            expected = sorted(walk[family][old_number])
            status = "agrees" if new_number in expected else "check" if expected else "source unmatched"
            pairs.append((source, page, family, old_number, old[2] or "", new_number, new[2] or "",
                          "|".join(expected), status, body[:650]))
    return actions, pairs


def screen(corpus, shared):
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
            if not SUBJECT.search(body):
                continue
            published = PUBLISHED.search(metadata)
            for label, pattern in CHECKS.items():
                matches = list(pattern.finditer(body))
                if matches:
                    start, end = matches[0].span()
                    excerpt = " ".join(body[max(start - 70, 0):end + 95].split())
                    mentions.append((category, source, published[1] if published else "",
                                     label, len(matches), excerpt))
    return counts, mentions


def scan(corpus, shared, documents, data, output):
    sources, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(sources, data / "source-checklist.csv"))
    units = list(labelled_units(sources, data / "labelled-units.csv"))
    actions, pairs = notification_checks(documents)
    counts, mentions = screen(corpus, shared)
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "numbered-units.csv", ("document", "kind", "label", "pdf_page"), units)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), sorted(counts.items()))
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "check", "mentions", "excerpt"),
              mentions)
    write_csv(output / "notification-directions.csv", ("notice", "pdf_page", "detected_instruction"), actions)
    write_csv(output / "notification-citation-pairs.csv",
              ("notice", "pdf_page", "family", "old_section", "old_subsection", "new_section",
               "new_subsection", "ncrb_counterparts", "main_section_status", "context"), pairs)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "shared", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    arguments = parser.parse_args()
    scan(arguments.corpus, arguments.shared, arguments.documents, arguments.data, arguments.output)
