"""Index the tribunal reform instruments and screen their explicit references."""

import argparse
from collections import Counter
import csv
import hashlib
from pathlib import Path
import re

from scan_civil_aviation_transition import index_units
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, excerpt, inventory
from scan_telecom_authorisation import SCOPES, flattened


ACT = "enacted-2026.pdf"
RULES = "service-rules-2026.pdf"
INDEX = {
    ACT: (
        ("section", 1, 10, 24),
        ("First Schedule entry", 11, 11, 16),
        ("Second Schedule entry", 12, 15, 14),
    ),
    RULES: (("rule", 22, 42, 39),),
}
QUALIFICATIONS = re.compile(r"^\s*\(([IVX]+)\)[ \t]+([A-Z].*)$")
FORM = re.compile(r"^\s*FORM ([IVX]+)\s*$")
RULE_REFERENCE = re.compile(r"\b(?<!sub-)rules?\s+(\d+)\b", re.I)
ACT_REFERENCE = re.compile(r"\b(?<!sub-)sections?\s+(\d+)\s+of the Act\b", re.I)
SUBJECT = re.compile(
    r"\bTribunals?\s+Reforms\s+Act\s*,?\s*20(?:21|26)\b"
    r"|\bNational\s+Tribunals?\s+Commission\b"
    r"|\bTribunal\s*\(\s*Conditions?\s+of\s+Service\s*\)\s+Rules\b",
    re.I,
)
LEGACY = re.compile(r"\bTribunals?\s+Reforms\s+Act\s*,?\s*2021\b", re.I)


def service_rule_index(pages):
    rows = []
    for page in range(31, 47):
        for line_number, line in enumerate(pages[page].splitlines(), 1):
            match = QUALIFICATIONS.match(line) if page <= 38 else FORM.match(line)
            if match:
                kind = "qualification entry" if page <= 38 else "form"
                rows.append((RULES, kind, match[1], page, line_number))
    if Counter(row[1] for row in rows) != {"qualification entry": 15, "form": 4}:
        raise ValueError(f"Unexpected qualification or form index: {rows}")
    return rows


def explicit_rule_references(pages, sections, rules):
    for page in range(22, 43):
        body = flattened(pages[page])
        for kind, pattern, targets in (
            ("parent Act section", ACT_REFERENCE, sections),
            ("rule", RULE_REFERENCE, rules),
        ):
            for match in pattern.finditer(body):
                # A reference to a rule in a separately named instrument has a different target.
                suffix = body[match.end():match.end() + 105]
                if kind == "rule" and re.match(r" of the (?!Act\b|Tribunal\b|Commission\b|said rules\b).+? Rules\b", suffix):
                    continue
                yield page, kind, match[1], match[1] in targets, excerpt(body, *match.span())


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        sources = list(csv.DictReader(stream))
    coverage = []
    headings = []
    papers = {}
    for record in sources:
        name = record["document"]
        path = documents / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected PDF bytes: {name}")
        pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
        first, last = int(record["first_page"]), int(record["last_page"])
        selected = {page: pages[page] for page in range(first, last + 1)}
        papers[name] = selected
        live = sum(bool(body.strip()) for body in selected.values())
        coverage.append((name, len(pages), first, last, live))
        for kind, begin, end, count in INDEX.get(name, ()):
            rows, _ = index_units(name, selected, kind, begin, end, count)
            headings.extend(rows)

    headings.extend(service_rule_index(papers[RULES]))
    sections = {row[2] for row in headings if row[1] == "section"}
    rules = {row[2] for row in headings if row[1] == "rule"}
    references = list(explicit_rule_references(papers[RULES], sections, rules))

    scopes = Counter()
    mentions = []
    for category, path, body in inventory(corpus, SCOPES):
        scopes[category] += 1
        if matches := SUBJECT.findall(body):
            published = DATE.search(body.split("\n---\n", 1)[0])
            mentions.append((category, path, published[1] if published else "", len(matches), len(LEGACY.findall(body))))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "numbered-index.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "pdf-coverage.csv",
              ("document", "pdf_pages", "first_page", "last_page", "pages_with_extracted_text"), coverage)
    write_csv(output / "rule-references.csv", ("pdf_page", "kind", "target", "heading_indexed", "context"), references)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(group, scopes[group]) for group, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions", "old_act_mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
