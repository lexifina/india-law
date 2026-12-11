"""Index highway fee amendments and check fee and notice references."""

import argparse
from collections import Counter
import csv
from fractions import Fraction
import hashlib
import html
from pathlib import Path
import re

from scan_civil_aviation_transition import index_units
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, inventory
from scan_telecom_authorisation import SCOPES, flattened


ANNUAL = "fee-annual-pass-amendment-2025.pdf"
LOCAL = "fee-fifth-amendment-2026.pdf"
RECOVERY = "fee-recovery-amendment-2026.pdf"
UPI = "fee-upi-amendment-2026.pdf"
OVERLOAD = "fee-exemptions-amendment-2026.pdf"
CMVR = "motor-vehicles-amendment-2026.pdf"
PORTAL = "rajmargyatra-public.js"
NUMBERED = {
    ANNUAL: ("fee-rule amending clause", 2, 2, 2),
    "fee-structure-gazette-2025.pdf": ("fee-rule amending clause", 3, 3, 2),
    "fee-payment-amendment-2025.pdf": ("fee-rule amending clause", 3, 3, 2),
    "fee-workzone-amendment-2025.pdf": ("fee-rule amending clause", 2, 2, 2),
    "fee-expressway-interim-2026.pdf": ("fee-rule amending clause", 2, 2, 2),
    RECOVERY: ("fee-rule amending clause", 3, 3, 3),
    UPI: ("fee-rule amending clause", 2, 2, 2),
    OVERLOAD: ("fee-rule amending clause", 3, 3, 2),
    LOCAL: ("fee-rule amending clause", 3, 3, 2),
    CMVR: ("motor-vehicle amending clause", 3, 4, 7),
}
SUBJECT = re.compile(
    r"\bNational\s+Highways?\s+Fee\b|\bFASTag\b|\bConcessional\s+Local\s+Pass\b"
    r"|\bunpaid\s+user\s+fee\b",
    re.I,
)
OVERLOAD_ADDRESS = re.compile(r"\bsub[- ]rule\s*\(?1\s*A\)?\s+of\s+rule\s+10\b", re.I)
DOUBLE_FEE_LANGUAGE = re.compile(
    r"\bvehicles with valid[,]? functional FASTag\b[^.]{0,200}\.\s*"
    r"A fee equal to two times of the fee payable",
    re.I,
)
FEE_NOTICE = re.compile(r"\bread\s+with\s+rule\s+3\s+of\s+the\s+National\s+Highways?\s+Fee\b", re.I)
ANCHORS = {
    ANNUAL: (
        (2, "annual vehicle and tag conditions", r"a mechanical vehicle registered for non-commercial purpose, having a valid and functional Fastag"),
        (2, "annual geographic scope", r"any fee plaza on a national highway"),
        (2, "annual price-revision cross-reference", r"The amount of fee payable under sub-rule \(3B\) may be revised annually"),
    ),
    LOCAL: (
        (3, "renumbered local, annual and revision clauses", r"existing sub-rule \(3A\), \(3B\) and \(3C\) shall be renumbered as sub-rule \(3B\), \(3C\) and \(3D\)"),
        (3, "local residence criterion", r"resides within a distance of twenty kilometres from a fee plaza"),
    ),
    PORTAL: (
        (None, "annual FAQ vehicle filter", r"only for non-commercial cars/jeeps/vans as verified by the VAHAN database"),
        (None, "annual terms operator filter", r"valid only on NHAI-operated National Highway and Expressway toll plazas"),
        (None, "annual application balance filter", r"A valid FASTag with a positive balance"),
        (None, "local FAQ vehicle filter", r"only to non-commercial vehicles \(cars, jeeps, and vans\)"),
        (None, "local address verification", r"registered Aadhaar address must fall within 20 kilometers of the selected toll plaza"),
        (None, "pass terms forum clause", r"exclusive jurisdiction of the courts of Delhi/New Delhi"),
    ),
    "fee-payment-amendment-2025.pdf": (
        (3, "digital payment provision", r"The fee under these rules shall be paid through FASTag or any other device notified"),
        (3, "November UPI rate", r"pay 1\.25 times of the user fee"),
    ),
    "fee-plaza-double-2026.pdf": (
        (6, "January toll notice", r"A fee equal to two times of the fee payable to that category will be levied"),
    ),
    UPI: (
        (2, "April UPI effective date", r"come into force on the 10th day of April, 2026"),
        (2, "April UPI multiplier", r"pay (1\.25) times of the user fee"),
        (2, "unpaid toll recovery link", r"such vehicle shall be dealt in accordance with rule 14"),
    ),
    "pib-digital-payment-2026.html": (
        (None, "initial digital rollout exception", r"not been implemented in the states of Tamil Nadu, Kerala, Assam and West Bengal"),
    ),
    RECOVERY: (
        (1, "electronic Gazette date", r"CG-DL-E-18032026-271032"),
        (3, "recovery commencement clause", r"come into force on the date of their publication in the Official Gazette"),
        (3, "ordinary notice amount", r"equal to two times the user fee"),
        (3, "reduced payment clock", r"paid within seventy-two hours from the time of issuance"),
        (3, "permitted physical service", r"may also be served in physical form"),
        (3, "representation clock", r"within seventy-two hours from the time of issuance thereof"),
        (3, "decision and communication clock", r"communicate its decision to the registered owner by electronic means within five days"),
        (3, "disposal-only expiry trigger", r"representation not disposed of on the expiry of five days"),
        (3, "registry waiting period", r"within fifteen days from the date of the issuance of the e-notice and no representation"),
        (4, "VAHAN posting consequence", r"recoverable from the vehicle owner shall be posted onto the National Vehicle Registry"),
    ),
    "pib-recovery-2026.html": (
        (None, "ministry commencement account", r"come into effect from 17th March 2026"),
    ),
    CMVR: (
        (4, "no-objection certificate payment gate", r"shall not grant the no-objection certificate until unpaid user fee is paid"),
        (4, "fitness certificate payment gate", r"certificate of fitness shall not be renewed or generated until unpaid user fee is paid"),
        (4, "national permit payment gate", r"The vehicle shall not have any unpaid user fee"),
    ),
    OVERLOAD: (
        (3, "replacement effective date", r"come into force on the 15th day of April, 2026"),
        (4, "Gazette overload digital methods", r"including FASTag or Unified Payment Interface \(UPI\)"),
        (4, "calculation cross-reference", r"provisions of sub rule \(3\) of Rule 6 shall also apply for calculation of fee rates"),
    ),
    "fee-plaza-tamsabad-2026.pdf": (
        (7, "retained overloading address", r"sub-rule 1A of rule 10 of the said rules"),
    ),
    "pib-overload-payment-2026.html": (
        (None, "ministry overload payment summary", r"Overloading fees shall be collected through FASTag only"),
    ),
    "fee-gnss-amendment-2024.pdf": (
        (2, "first GNSS locator", r"S\.\s*O\.\s*3856\(E\)"),
    ),
    "fee-gnss-gsr-2024.pdf": (
        (2, "second GNSS locator", r"G\.S\.R\. 556\(E\)"),
    ),
}


def requested_pages(specification):
    for window in specification.split(","):
        start, _, end = window.partition("-")
        yield from range(int(start), int(end or start) + 1)


def notice_references(group, path, body, published):
    if group != "central_gazettes" or not published:
        return
    text = flattened(body)
    if not FEE_NOTICE.search(text):
        return
    date = published[1]
    if date >= "2026-04-15" and (match := OVERLOAD_ADDRESS.search(text)):
        yield group, path, date, "replaced-rule10-address", match[0]
    if date >= "2025-11-15" and (match := DOUBLE_FEE_LANGUAGE.search(text)):
        yield group, path, date, "unqualified-double-fee-language", match[0]


def fee_examples(upi_source, recovery_source):
    multiplier = re.search(r"pay (1\.25) times of the user fee", upi_source, re.I)
    reduced = re.search(r"amount payable shall be limited to the user fee", recovery_source, re.I)
    double = re.search(r"equal to two times the user fee", recovery_source, re.I)
    if not (multiplier and reduced and double):
        raise ValueError("Missing a published toll calculation")
    base = 100
    return (
        ("UPI under Rule 6(3A)", base, int(Fraction(multiplier[1]) * base)),
        ("Reduced amount under Rule 14(2B)", base, base),
        ("Ordinary amount under Rule 14(2B)", base, 2 * base),
    )


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        sources = list(csv.DictReader(stream))
    coverage, headings, anchors = [], [], []
    matched_documents = {}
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
            searchable = sum(bool(re.search(r"\b[A-Za-z]{3,}\b", page)) for page in selection.values())
            coverage.append((name, len(pages), record["pdf_pages"], len(selection), searchable))
            source_text = {number: flattened(content) for number, content in selection.items()}
        else:
            raw = path.read_text(encoding="utf-8", errors="replace")
            if path.suffix == ".html":
                raw = html.unescape(re.sub(r"<[^>]+>", " ", raw))
            source_text = {None: flattened(raw)}
        if name in (UPI, RECOVERY):
            matched_documents[name] = source_text
        for page, label, pattern in ANCHORS.get(name, ()):
            match = re.search(pattern, source_text[page], re.I)
            if not match:
                raise ValueError(f"Missing source wording in {name}, page {page}: {label}")
            anchors.append((name, page, label, match[0]))

    examples = fee_examples(matched_documents[UPI][2], matched_documents[RECOVERY][3])
    scopes = Counter()
    mentions, notices = [], []
    for group, path, body in inventory(corpus, SCOPES):
        scopes[group] += 1
        if matches := SUBJECT.findall(body):
            date = DATE.search(body.split("\n---\n", 1)[0])
            mentions.append((group, path, date[1] if date else "", len(matches)))
            notices.extend(notice_references(group, path, body, date))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "numbered-index.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "text-checks.csv", ("document", "pdf_page", "subject", "matched_text"), anchors)
    write_csv(output / "fee-examples.csv", ("schedule", "base_rupees", "amount_rupees"), examples)
    write_csv(output / "notice-candidates.csv", ("category", "source", "date", "reason", "matched_text"), notices)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(group, scopes[group]) for group, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
