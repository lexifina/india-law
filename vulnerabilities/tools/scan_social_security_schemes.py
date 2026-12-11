"""Replay selected PDF checks and index each English EPFO correction locator."""

import argparse
from bisect import bisect_right
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources
from scan_cross_act import write_csv


CORRECTIONS = (
    ("epf-august-corrigenda.pdf", "epf-scheme-2026.pdf", 25),
    ("eps-august-corrigenda.pdf", "eps-scheme-2026.pdf", 10),
    ("edli-august-corrigenda.pdf", "edli-scheme-2026.pdf", 9),
)
GROUP = re.compile(r"(?<![\w.])\(?([0-9]{1,2})[.)]\s*in\s+page\.?\s+([0-9]+)\b", re.I)
LOCATOR = re.compile(r"\b(lines?\s+\d+(?:\s+and\s+\d+)?|at\s+serial\s+no\.?\s*\d+)\b", re.I)
OPERATION = re.compile(r"\b(for|omit)\s+[\"“‘']", re.I)
READ = re.compile(r"\bread\b", re.I)
QUOTE = " \"“”‘’',;."


def correction_rows(selected):
    for notice, scheme, expected in CORRECTIONS:
        pages, starts, text = [], [], ""
        for page, body in selected[notice].items():
            pages.append(page)
            starts.append(len(text))
            text += body + " "
        groups = list(GROUP.finditer(text))
        if [int(group[1]) for group in groups] != list(range(1, expected + 1)):
            raise ValueError(f"Missing or out-of-order correction item in {notice}")
        for group, ending in zip(groups, [g.start() for g in groups[1:]] + [len(text)]):
            source_page = int(group[2])
            original = selected[scheme][source_page]
            text_after_group = text[group.end():ending]
            locators = list(LOCATOR.finditer(text_after_group))
            if not locators:
                raise ValueError(f"Missing correction locator in {notice}, item {group[1]}")
            for locator, end in zip(locators, [m.start() for m in locators[1:]] + [ending - group.end()]):
                body = text_after_group[locator.end():end]
                operation = OPERATION.search(body)
                if not operation:
                    raise ValueError(f"Missing correction operation in {notice}, item {group[1]}")
                verb = operation[1].lower()
                after = body[operation.end():]
                before = READ.split(after, maxsplit=1)[0] if verb == "for" else after
                # An omitted phrase has no subsequent "read" marker.
                if verb == "omit":
                    before = re.split(r"[\"”]", before, maxsplit=1)[0]
                phrase = before.strip(QUOTE)
                status = "found_in_text_layer" if phrase.casefold() in original.casefold() else "requires_page_review"
                position = group.end() + locator.start()
                notice_page = pages[bisect_right(starts, position) - 1]
                yield notice, notice_page, int(group[1]), scheme, source_page, locator[1], verb, status


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    corrections = list(correction_rows(selected))
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)
    write_csv(output / "correction-locators.csv", ("notice", "notice_pdf_page", "item", "scheme", "target_pdf_page",
              "locator", "printed_operation", "literal_match_in_original"), corrections)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
