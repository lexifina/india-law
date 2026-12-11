"""Replay the territorial excise and fire commencement, address and form checks."""

import argparse
from datetime import date
from pathlib import Path
import re

from scan_civil_aviation_transition import address_screen, index_units
from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_delegated_rules import read_pages, write_csv
from scan_telecom_authorisation import flattened, numbered_units


EXCISE_FORM = r"[A-Z]{1,3}\s*[-–—]\s*\d+"
FIRE_FORM = r"[A-K]"
RULE_CAPTION = re.compile(r"\bsee\s+rules?\s*(\d+(?:\s*\(\s*\d+\s*\))?(?:\s*(?:,|&|and)\s*\d+(?:\s*\(\s*\d+\s*\))?)*)", re.I)


def forms_and_references(document, profile, pages, headings, rule_end, start, end):
    code = EXCISE_FORM if profile == "excise" else FIRE_FORM
    caption = re.compile(rf"^\s*form[ \t–—-]+({code})(?!\w)(?=\s*(?:$|[\[(]))", re.I)
    label = rf"{code}(?!\w)"
    separator = r"(?:,?\s*(?i:and|or|&)|[,/])"
    mention = re.compile(rf"(?i:\bforms?)[ \t–—-]+\(?\s*({label}(?:\s*{separator}\s*{label})*)")
    forms, captions = {}, []

    def form_id(raw):
        return re.sub(r"\s+", "", raw.upper()).replace("–", "-").replace("—", "-")

    for page in range(start, end + 1):
        lines = pages[page].splitlines()
        for offset, line in enumerate(lines):
            if match := caption.match(line):
                label = form_id(match[1])
                if label in forms:
                    raise ValueError(f"{document}: duplicate heading for Form {label}")
                forms[label] = page
                heading = flattened("\n".join(lines[offset:offset + 5]))
                if reference := RULE_CAPTION.search(heading):
                    rules = re.sub(r"\(\s*\d+\s*\)", "", reference[1])
                    captions.extend((document, label, page, int(rule)) for rule in re.findall(r"\d+", rules))

    expected = (
        {f"E-{n}" for n in range(1, 20)} | {"F-20", "CO-1", "CC-1", "APP-1", "AR-1", "SC-1", "MP-1"}
        if profile == "excise" else set("ABCDEFGHIJK")
    )
    if forms.keys() != expected:
        raise ValueError(f"{document}: expected forms {sorted(expected)}, found {sorted(forms)}")

    rule_links = []
    operative = {n: pages[n] for n in range(1, rule_end + 1)}
    for rule, page, body in numbered_units(operative, headings):
        for match in mention.finditer(flattened(body)):
            for raw_form in re.split(separator, match[1]):
                form = form_id(raw_form)
                rule_links.append((document, int(rule), page, form, "present" if form in forms else "missing"))
    return [(document, label, page) for label, page in forms.items()], captions, rule_links


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    all_headings, index, forms, backlinks, form_links, scanned, flags = [], {}, [], [], [], [], []
    for row in csv_records(data / "instrument-checklist.csv"):
        document, kind = row["document"], row["kind"]
        raw = (documents / document).with_suffix(".txt").read_text(encoding="utf-8")
        # The central Gazette places part of the margin on the section 2 baseline.
        pages = {n: re.sub(r"^Definitions\. +(?=2\.)", "", body, flags=re.M)
                 for n, body in read_pages(raw).items()}
        first, last, count = (int(row[field]) for field in ("first_pdf_page", "last_pdf_page", "count"))
        headings, units = index_units(document, pages, kind, first, last, count)
        all_headings.extend(headings)
        index[document] = units
        parent = index[row["parent_document"]] if row["parent_document"] else units
        checked, hits = address_screen(pages, first, last, units, parent, local_sections=True)
        scanned.append((document, kind, count, checked, len(hits)))
        flags.extend((document, *hit) for hit in hits)
        if kind == "rule":
            detected, captions, links = forms_and_references(
                document, row["form_profile"], pages, headings, last,
                int(row["first_form_page"]), int(row["last_form_page"]),
            )
            forms.extend(detected)
            backlinks.extend(captions)
            form_links.extend(links)

    chronology = []
    for row in csv_records(data / "date-checklist.csv"):
        first = date.fromisoformat(row["earlier"])
        second = date.fromisoformat(row["later"])
        chronology.append((row["instrument"], row["comparison"], first, second, (second - first).days))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "numbered-provisions.csv", ("document", "kind", "label", "pdf_page", "line"), all_headings)
    write_csv(output / "address-coverage.csv", ("document", "kind", "numbered_units",
              "address_mentions", "leads"), scanned)
    write_csv(output / "address-candidates.csv", ("document", "pdf_page", "kind", "label",
              "missing_subunit", "signal", "excerpt"), flags)
    write_csv(output / "forms.csv", ("document", "form", "pdf_page"), forms)
    write_csv(output / "form-backlinks.csv", ("document", "form", "pdf_page", "rule"), backlinks)
    write_csv(output / "rule-form-references.csv", ("document", "rule", "pdf_page", "form", "status"), form_links)
    write_csv(output / "date-comparisons.csv", ("instrument", "comparison", "earlier", "later", "days"), chronology)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
