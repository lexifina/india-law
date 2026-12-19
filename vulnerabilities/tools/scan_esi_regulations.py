"""Compare the two 2026 ESI General Regulations and replay selected source checks."""

import argparse
from bisect import bisect_right
import hashlib
import json
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_delegated_rules import join_pages, read_pages


EDITIONS = (
    ("draft", "esi-general-2026-draft.pdf", 77, 112, 149, ()),
    ("final", "esi-general-2026-final.pdf", 117, 175, 231, ("29A", "29B", "29C", "29D")),
)
NUMBERED = re.compile(r"(?m)^[ \t]*(\d{1,3}[A-D]?)\.[ \t]*(?=[A-Z])")
FIRST = re.compile(r"(?m)^[ \t]*1\.[ \t]*Short title")
FORM = re.compile(r"(?im)^[ \t]*Form[ \t]*[-–—]?[ \t]*(\d{1,2}[A-C]?)[ \t]*$")
SCHEDULE = re.compile(r"(?im)^[ \t]*Schedule[ \t]+([IVX]+)[ \t]*$")
MASTHEAD = re.compile(r"(?m)^[ \t]*(?:\d+[ \t]+THE GAZETTE OF INDIA[^\n]*|\[भाग III[^\n]*)$")
TARGET = r"\d{1,3}(?:(?:[ \t]*[-–][ \t]*)?[A-D])?(?![A-Za-z0-9])"
REFERENCE = re.compile(
    rf"(?i)(?<![\w-])(?P<kind>regulations?|forms?)\s*[-–—]?\s*"
    rf"(?P<targets>{TARGET}(?:(?:\s*,\s*|\s+or\s+|\s+and\s+|\s+to\s+){TARGET})*)"
)
TOKEN = re.compile(r"\w+|[₹£$%/]", re.UNICODE)


def tokens(body):
    return " ".join(TOKEN.findall(MASTHEAD.sub("", body).casefold()))


def index_edition(documents, document, first, form_page, last, inserts):
    pages = read_pages((documents / document).with_suffix(".txt").read_text(encoding="utf-8"))
    content, offsets = join_pages(pages, first, last)
    begin = FIRST.search(content)
    forms = list(FORM.finditer(content, offsets[form_page - first]))
    schedules = list(SCHEDULE.finditer(content, forms[-1].end()))
    sequence = [str(number) for number in range(1, 30)] + list(inserts)
    sequence.extend(str(number) for number in range(30, 123))
    found = []
    for match in NUMBERED.finditer(content, begin.start(), forms[0].start()):
        if len(found) < len(sequence) and match[1] == sequence[len(found)]:
            found.append(match)
    if [match[1] for match in found] != sequence:
        raise ValueError(f"{document}: missing printed regulation heading")
    expected_forms = {str(number) for number in range(1, 25)} | {"1A", "1B", "8A"}
    if inserts:
        expected_forms |= {"1C", "8B"}
    if {match[1] for match in forms} != expected_forms or len(forms) != len(expected_forms):
        raise ValueError(f"{document}: unexpected form index")
    markers = [(kind, match) for kind, matches in (
        ("regulation", found), ("form", forms), ("schedule", schedules)
    ) for match in matches]
    bodies = {}
    for (kind, match), end in zip(markers, [next_match.start() for _, next_match in markers[1:]] + [len(content)]):
        body = content[match.start():end]
        start_page = first + bisect_right(offsets, match.start()) - 1
        label = (kind, match[1])
        if label in bodies:
            raise ValueError(f"{document}: repeated {label}")
        bodies[label] = (start_page, body, match.start())
    return bodies, first, offsets


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    by_edition, index_rows, references = {}, [], []
    for edition, doc, first, form_page, last, inserts in EDITIONS:
        bodies, first_page, offsets = index_edition(documents, doc, first, form_page, last, inserts)
        by_edition[edition] = bodies
        for (kind, label), (page, body, start) in bodies.items():
            # Certificates sometimes have a blank line between the number and title.
            heading = " ".join(MASTHEAD.sub("", body).split())[:145]
            digest = hashlib.sha256(tokens(body).encode()).hexdigest()
            index_rows.append((edition, kind, label, page, heading, digest))
            # Preserve offsets while removing page headers that can interrupt a reference.
            reference_body = MASTHEAD.sub(lambda match: " " * len(match[0]), body)
            start_after_heading = body.find("\n") + 1 if kind == "form" else 0
            for occurrence in REFERENCE.finditer(reference_body, start_after_heading):
                target_kind = "form" if occurrence["kind"].lower().startswith("form") else "regulation"
                reference_page = first_page + bisect_right(offsets, start + occurrence.start()) - 1
                for address in re.findall(TARGET, occurrence["targets"], flags=re.I):
                    target = re.sub(r"[\s\-–]+", "", address.upper())
                    references.append((edition, kind, label, reference_page, target_kind, target,
                                       (target_kind, target) in bodies))
    draft, final = by_edition["draft"], by_edition["final"]
    comparison = []
    labels = [*final, *(key for key in draft if key not in final)]
    for key in labels:
        prior = draft.get(key)
        published = final.get(key)
        if prior is None:
            result = "added_label"
        elif published is None:
            result = "removed_label"
        elif tokens(prior[1]) == tokens(published[1]):
            result = "matching_tokens"
        else:
            result = "token_difference"
        comparison.append((*key, prior[0] if prior else "", published[0] if published else "", result))
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "publication-index.csv", ("edition", "kind", "label", "pdf_page", "heading_excerpt",
              "normalized_token_sha256"), index_rows)
    write_csv(output / "draft-final-comparison.csv", ("kind", "label", "draft_pdf_page", "final_pdf_page", "status"),
              comparison)
    write_csv(output / "same-publication-references.csv", ("edition", "source_kind", "source_label", "pdf_page",
              "referenced_kind", "reference", "label_in_edition"), references)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)
    print(json.dumps({"indexed_units": len(index_rows), "reference_mentions": len(references),
                      "absent_reference_mentions": sum(not row[-1] for row in references)}, sort_keys=True))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
