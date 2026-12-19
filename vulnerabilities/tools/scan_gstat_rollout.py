"""Index GSTAT procedure rules and screen public filing references."""

import argparse
from collections import Counter
import csv
import hashlib
import html
from pathlib import Path
import re

from scan_civil_aviation_transition import index_units
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, inventory
from scan_telecom_authorisation import SCOPES, flattened


RULES = "procedure-rules-2025.pdf"
PORTAL = "filing-portal.html"
FORMS = "cgst-third-amendment-rules-2025.pdf"
FORM_LABEL = re.compile(
    r"\bGSTAT[ \t–—-]+(FORM|CDR)[ \t–—-]*(0[1-8])\b"
    r"|^[ \t]*[“\"]?FORM[ \t]+GST[ \t]+APL-[ \t]*(02[ \t]*A|04[ \t]*A|05|06|07)\b",
    re.I,
)
LOCAL_REFERENCE = re.compile(r"(?<![-\w])rule\s+(?P<number>\d+)\b", re.I)
SELF_SUBRULE = re.compile(r"\bsub-rule\s+(?P<number>\d+)(?=\s*[.,;])", re.I)
OTHER_RULES = re.compile(r"^ of (?:the )?(?:CGST|SGST|UTGST|(?:the )?Rules\b|Civil Procedure Code|Code of Civil Procedure)", re.I)
SUBJECT = re.compile(
    r"\bGoods\s+and\s+Services\s+Tax\s+Appellate\s+Tribunal\b|\bGSTAT\b|\bGST\s+APL-(?:02A|04A|05|06|07|08A)\b",
    re.I,
)


def form_index(pages, document, first, last, kind):
    for page in range(first, last + 1):
        for number, line in enumerate(pages[page].splitlines(), 1):
            label = FORM_LABEL.search(line)
            if not label:
                continue
            if document == FORMS and label[3]:
                yield document, kind, "FORM GST APL-" + "".join(label[3].upper().split()), page, number
            if document == RULES and label[1]:
                yield document, kind, f"GSTAT {label[1].upper()}-{label[2]}", page, number


def portal_statements(body):
    body = re.sub(r"<!--.*?-->", "", body, flags=re.S)
    patterns = {
        "disclaimer": r'<label for="basic1">([^<]+)</label>',
        "eligibility message": r'<h3>(Hello user, the ARN/CRN[^<]+)</h3>',
        "deadline banner": r"(The last date for filing appeals u/s 112 CGST act[^<]+)",
        "intent banner": r"(If you are facing any problem in registration/efiling of case[^<]+)",
    }
    for name, pattern in patterns.items():
        match = re.search(pattern, body, re.I)
        if not match:
            raise ValueError(f"Missing portal text: {name}")
        yield name, " ".join(html.unescape(match[1]).split())


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        sources = list(csv.DictReader(stream))
    coverage = []
    headings = []
    references = []
    portal = []
    for record in sources:
        name = record["document"]
        path = documents / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected source bytes: {name}")
        if name == PORTAL:
            portal = list(portal_statements(path.read_text(encoding="utf-8")))
            continue
        pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
        first, last = int(record["first_page"]), int(record["last_page"])
        selection = {page: pages[page] for page in range(first, last + 1)}
        live = sum(bool(text.strip()) for text in selection.values())
        coverage.append((name, len(pages), first, last, live))
        if name == RULES:
            indexed, children = index_units(name, selection, "procedure rule", 32, 58, 124)
            headings.extend(indexed)
            headings.extend(form_index(selection, name, 59, 73, "tribunal form"))
            locations = {(row[3], row[4]): int(row[2]) for row in indexed}
            current = 0
            fragments = {}
            for page in range(32, 59):
                for line_number, line in enumerate(selection[page].splitlines(), 1):
                    current = locations.get((page, line_number), current)
                    fragments.setdefault((page, current), []).append(line)
            for (page, current), lines in fragments.items():
                text = flattened("\n".join(lines))
                for match in LOCAL_REFERENCE.finditer(text):
                    if OTHER_RULES.match(text[match.end():]):
                        continue
                    number = match["number"]
                    references.append((page, current, "rule", number, int(number) in children,
                                       text[max(0, match.start() - 45):match.end() + 55]))
                for match in SELF_SUBRULE.finditer(text):
                    number = match["number"]
                    references.append((page, current, "unparenthesised sub-rule", number,
                                       number in children.get(current, ()),
                                       text[max(0, match.start() - 45):match.end() + 55]))
        if name == FORMS:
            headings.extend(form_index(selection, name, 58, 82, "CGST form"))

    scopes = Counter()
    mentions = []
    for category, name, body in inventory(corpus, SCOPES):
        scopes[category] += 1
        if count := len(SUBJECT.findall(body)):
            published = DATE.search(body.split("\n---\n", 1)[0])
            mentions.append((category, name, published[1] if published else "", count))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv",
              ("document", "pdf_pages", "first_page", "last_page", "pages_with_extracted_text"), coverage)
    write_csv(output / "numbered-index.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "rule-references.csv", ("pdf_page", "source_rule", "kind", "target", "target_indexed", "context"),
              references)
    write_csv(output / "portal-statements.csv", ("location", "text"), portal)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(group, scopes[group]) for group, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(argument, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
