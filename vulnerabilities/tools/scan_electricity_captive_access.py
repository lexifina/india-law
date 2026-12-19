"""Index captive and green open-access instruments and compare selected source text."""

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


CAPTIVE = "captive-amendment-2026.pdf"
GUJARAT_BASE = "gerc-open-access-2024.pdf"
GUJARAT_SIXTH = "gerc-open-access-sixth-2026.pdf"
BANKING_GUIDELINES = "gerc-banking-guidelines-2026.pdf"
NUMBERED = {
    CAPTIVE: ("captive amending clause", 6, 6, 2),
    "green-open-access-2022.pdf": ("Central green access rule", 6, 9, 12),
    "green-open-access-2023.pdf": ("Central green access amending clause", 2, 3, 4),
    GUJARAT_BASE: ("Gujarat green access regulation", 1, 22, 32),
    "gerc-open-access-fifth-2026.pdf": ("Gujarat fifth amending clause", 1, 2, 3),
    GUJARAT_SIXTH: ("Gujarat sixth amending clause", 1, 2, 3),
    "jk-ladakh-open-access-2024.pdf": ("Jammu and Kashmir and Ladakh regulation", 14, 26, 36),
}
SUBJECT = re.compile(
    r"\bgreen\s+energy\s+open\s+access\b|\bcaptive\s+generating\s+plants?\b"
    r"|\bverification\s+of\s+captive\s+status\b|\bElectricity\s+\(\s*Amendment\s*\)\s+Rules\s*,?\s*2026\b",
    re.I,
)
EXAMPLE_HEADER = re.compile(r"^Example (\d+):\s*(.*)$")
FORM_HEADER = re.compile(r"^(?:ANNEXURE-B:\s*)?FORMAT\s+(F-[1-8])(?:\s+Part\s+([A-C]))?\s*(?=[:–])", re.I)
ANCHORS = {
    CAPTIVE: (
        (1, "electronic Gazette identifier", r"CG-DL-E-14032026-270954"),
        (6, "deferred proportional and verification provisions", r"sub-rule \(4\) of Rule 3 shall come into force on the 1st April, 2026"),
        (6, "plant ownership requirement", r"not less than twenty-six per cent of the ownership"),
        (6, "plant consumption requirement", r"not less than fifty-one per cent of the aggregate electricity"),
        (7, "proportional exception", r"where any captive user holds not less than twenty-six per cent ownership in the power plant"),
        (7, "whole-plant treatment trigger", r"where the minimum captive consumption requirement is not met"),
        (7, "excess individual consumption proviso", r"consumption by an individual captive user in excess of one hundred per cent"),
        (7, "inter-State verifying agency", r"verification shall be carried out by the National Load Despatch Centre"),
        (8, "Schedule III example 1 B", r"only consumption up to 23\.33% qualifies"),
        (8, "Schedule III example 2 collective test", r"entire consumption \(28%\) counts for plant verification"),
        (9, "Schedule III example 3", r"actual consumption \(80%\) qualifies because ownership is ≥26%"),
    ),
    "cea-compendium-2026.pdf": (
        (61, "old-year verification retained", r"up to FY 2025-26 shall be undertaken by the Central Electricity Authority"),
    ),
    "nldc-consultation-2026.pdf": (
        (1, "first public inter-State draft", r"stakeholder consultation on [1i]st June 2026"),
        (1, "October consultation status", r"pre-publication procedure is available"),
    ),
    GUJARAT_BASE: (
        (6, "Gujarat inter-State agency", r"captive status shall be determined by Central Electricity Authority"),
        (25, "Schedule I older individual band", r"shares in ownership in the power plant within a variation not exceeding 10%"),
    ),
    "mperc-later-order-2026.pdf": (
        (37, "generation-meter installation", r"gross generation meters on 10\.05\.2025"),
        (39, "impossible historical reading", r"cannot be read as requiring metering data for a period for which it was impossible"),
    ),
    "green-open-access-2023.pdf": (
        (2, "Central aggregation geography", r"located in same electricity division of a distribution licensee"),
    ),
    "delhi-open-access-2026.pdf": (
        (4, "Delhi aggregation geography", r"located in area of a same distribution licensee"),
    ),
    "jk-ladakh-open-access-2024.pdf": (
        (22, "Additional Surcharge opening label", r"19\. Additional Surcharge Cross Subsidy Surcharge shall be levied"),
    ),
    "gerc-open-access-first-2024.pdf": (
        (2, "First Amendment banking provisions", r"Regulation 17\.6 \(viii\) shall be substituted"),
    ),
    "gerc-open-access-second-2025.pdf": (
        (1, "Second Amendment banking provisions", r"Regulation 17\.6 \(viii\) shall be substituted"),
    ),
    "gerc-open-access-third-2025.pdf": (
        (2, "Third Amendment banking provisions", r"Regulation 17\.6 \(viii\) of the Principal Regulations shall be substituted"),
    ),
    "gerc-open-access-fourth-2026.pdf": (
        (2, "Fourth Amendment banking provisions", r"Regulation 17\.6 \(viii\) of the Principal Regulations shall be substituted"),
    ),
    "gerc-open-access-fifth-2026.pdf": (
        (1, "Fifth Amendment Gazette year", r"Notification No\. 05 of 2026"),
        (2, "earlier publication cutoff", r"31st August 2026 or earlier date on which the Commission notifies such charges"),
    ),
    GUJARAT_SIXTH: (
        (2, "new banking rate starts", r"Rs\. 1\.00 per unit shall be effective from 1st September 2026"),
        (8, "cost expression in annexure", r"Revenue to Discom minus Cost to Discom"),
        (10, "single-sum banking denominator", r"TBE = \{Sum\(D_s\) - Sum\(H_s\)\}"),
        (10, "nested banking denominator", r"TBE = Sum\(s=1 to S\) \{Sum\(D_s\) – Sum\(H_s\)\}"),
    ),
    "gerc-banking-errata-2026.pdf": (
        (2, "errata keeps revenue less cost", r"Net Banking Cost \(S_s\) is calculated as Revenue \(R_s\) minus Cost \(Q_s\)"),
        (2, "corrected numerator sum", r"ANB = Sum\(s=1 to S\) \{Net Banking Cost \(S_s\)\}"),
    ),
    "gerc-banking-reasons-2026.pdf": (
        (62, "statement of arithmetic equivalence", r"the two formulations are arithmetically equivalent"),
    ),
    BANKING_GUIDELINES: (
        (2, "ordinary quarterly deadline", r"Within 30 days of the Quarter end"),
        (2, "missing meter-data instruction", r"where meter data is missing or faulty for any Time Block, the corresponding cell shall not be left blank"),
        (3, "independent SLDC filing", r"SLDC\), Gujarat, shall submit to the Commission every quarter"),
        (3, "affidavit for every filing", r"Every submission shall be supported by an affidavit in Format F-8"),
        (4, "consumer code cross-reference", r"under para 5\(g\)"),
        (8, "recorded injection numeric field", r"Actual injection recorded at the generation-end meter of the RE source\. kWh Number"),
        (14, "affidavit identifies licensee", r"designation\) of ____________________ \(name of Distribution Licensee\)"),
    ),
    "gerc-regulations.html": (
        (None, "Fifth Amendment registry year", r"Fifth Amendment 30-06-2026 05 of 2016"),
    ),
}


def requested_pages(specification):
    for window in specification.split(","):
        start, _, end = window.partition("-")
        yield from range(int(start), int(end or start) + 1)


def indexed_supplements(name, pages):
    for number, page in pages.items():
        for line, body in enumerate(page.splitlines(), 1):
            if name == CAPTIVE and (match := EXAMPLE_HEADER.match(body.strip())):
                yield name, "captive example", match[1], number, line
            if name == BANKING_GUIDELINES and (match := FORM_HEADER.match(body.strip())):
                label = match[1].upper()
                if match[2]:
                    label += f" Part {match[2].upper()}"
                yield name, "Gujarat data format", label, number, line


def example_totals(pages):
    raw = "\n".join(pages[page] for page in (8, 9))
    cases = re.split(r"(?m)^Example (\d+):", raw)[1:]
    for number, body in zip(cases[::2], cases[1::2], strict=True):
        ownership = re.search(r"X\s*=\s*(\d+)", body)
        consumption = re.search(r"Y\s*=\s*(\d+)", body)
        if not ownership or not consumption:
            raise ValueError(f"Missing aggregate for captive Example {number}")
        owned, used = int(ownership[1]), int(consumption[1])
        yield number, owned, used, owned >= 26 and used >= 51


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        sources = list(csv.DictReader(stream))
    coverage, headings, anchors, examples = [], [], [], []
    for record in sources:
        name = record["document"]
        path = documents / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected source bytes: {name}")
        if path.suffix == ".pdf":
            pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
            selection = {number: pages[number] for number in requested_pages(record["pdf_pages"])}
            if name in NUMBERED:
                kind, start, end, count = NUMBERED[name]
                items, _ = index_units(name, selection, kind, start, end, count)
                headings.extend(items)
            headings.extend(indexed_supplements(name, selection))
            searchable = sum(bool(re.search(r"\b[A-Za-z]{3,}\b", page)) for page in selection.values())
            coverage.append((name, len(pages), record["pdf_pages"], len(selection), searchable))
            source_text = {number: flattened(content) for number, content in selection.items()}
            if name == CAPTIVE:
                examples.extend(example_totals(selection))
        else:
            raw = path.read_text(encoding="utf-8", errors="replace")
            source_text = {None: flattened(html.unescape(re.sub(r"<[^>]+>", " ", raw)))}
        for page, label, pattern in ANCHORS.get(name, ()):
            match = re.search(pattern, source_text[page], re.I)
            if not match:
                raise ValueError(f"Missing source wording in {name}, page {page}: {label}")
            anchors.append((name, page, label, match[0]))

    scopes = Counter()
    mentions = []
    for group, path, body in inventory(corpus, SCOPES):
        scopes[group] += 1
        if matches := SUBJECT.findall(body):
            date = DATE.search(body.split("\n---\n", 1)[0])
            mentions.append((group, path, date[1] if date else "", len(matches)))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "numbered-index.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "text-checks.csv", ("document", "pdf_page", "subject", "matched_text"), anchors)
    write_csv(output / "example-thresholds.csv", ("example", "ownership_percent", "consumption_percent",
              "meets_collective_thresholds"), examples)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(group, scopes[group]) for group, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
