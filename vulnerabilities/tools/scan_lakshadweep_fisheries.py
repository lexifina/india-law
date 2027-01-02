"""Replay the Lakshadweep marine fisheries Gazette and cross-reference audit."""

import argparse
from bisect import bisect_right
import hashlib
from pathlib import Path
import re
from tempfile import TemporaryDirectory

from scan_competition_procedure import check_anchors, collect_sources
from scan_delegated_rules import FORM_HEADING, join_pages, read_pages, scan as scan_rules, write_csv


PARENT = "lakshadweep-marine-fisheries-2026"
GAZETTE = "lakshadweep-gazette-53"
SECTION = re.compile(r"^(?:Definitions\. )?[ \t]*(\d{1,2})\.[ \t]*[A-Za-z(]", re.M)
NOTICE = re.compile(r"F\.\s*No\.\s*60/01/2015-Fy\s*\(Vol-1\)\s*\(([1-8])\)", re.I)


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    parent = read_pages((documents / f"{PARENT}.txt").read_text(encoding="utf-8"))
    body, offsets = join_pages(parent, 1, len(parent))
    sections = list(SECTION.finditer(body))
    if [int(section[1]) for section in sections] != list(range(1, 28)):
        raise ValueError("The original Regulation must supply all 27 section headings")
    pages = read_pages((documents / f"{GAZETTE}.txt").read_text(encoding="utf-8"))
    forms = [(match[1], page) for page in range(23, 31) for match in FORM_HEADING.finditer(pages[page])]
    notices = [(match[1], page) for page in range(31, 39) for match in NOTICE.finditer(pages[page])]
    if [form for form, _ in forms] != ["I", "II", "III", "IV", "V", "VI", "VII"]:
        raise ValueError(f"Unexpected fisheries form headings: {forms}")
    if [int(notice) for notice, _ in notices] != list(range(1, 9)):
        raise ValueError(f"Unexpected fisheries notice numbers: {notices}")

    entry = {
        "document": GAZETTE, "code": PARENT, "first_page": 17,
        "first_form_page": 23, "last_page": 30, "last_rule": 15,
        "pdf_sha256": hashlib.sha256((documents / f"{GAZETTE}.pdf").read_bytes()).hexdigest(),
        "text_sha256": hashlib.sha256((documents / f"{GAZETTE}.txt").read_bytes()).hexdigest(),
    }
    output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=output) as temp:
        index = Path(temp) / PARENT
        index.mkdir()
        ends = [section.start() for section in sections[1:]] + [len(body)]
        for section, end in zip(sections, ends, strict=True):
            path = index / f"sec-{int(section[1]):03}.md"
            path.write_text(body[section.start():end], encoding="utf-8")
        rule_coverage, candidates = scan_rules(entry, documents, Path(temp))

    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "sections.csv", ("section", "first_pdf_page"),
              [(section[1], bisect_right(offsets, section.start())) for section in sections])
    write_csv(output / "forms.csv", ("form", "pdf_page"), forms)
    write_csv(output / "notices.csv", ("notice", "pdf_page"), notices)
    write_csv(output / "rule-address-coverage.csv",
              ("document", "pdf_pages", "screened_pages", "indexed_rules", "indexed_forms", "leads"), [rule_coverage])
    write_csv(output / "rule-address-candidates.csv",
              ("document", "pdf_page", "source", "check", "target", "excerpt"), candidates)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
