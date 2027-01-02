"""Locate omission instructions, appeal deadlines and old code names in state Gazettes."""

import argparse
import csv
import hashlib
import re
from pathlib import Path

from scan_publisher_pdfs import page_text, recover_pages


SECTION = r"(?:sub[- ]?sections?\s+\([\da-z-]+\)|sections?\s+\d+[a-z]?)"
FURTHER_LABEL = r"(?:\s*(?:,|and|to)\s*(?:\d+[a-z]?|\([\da-z-]+\)))*"
CHECKS = {
    "omission": re.compile(
        rf"\b{SECTION}{FURTHER_LABEL}[”\"]?\s*[–—-]?\s*(?:entire section\s+)?"
        r"(?:shall be|to be)\s+(?:omitted|deleted)",
        re.I,
    ),
    "appeal_disposal": re.compile(
        r"\bdispose(?:d)?\s+of\s+(?:the\s+appeal\s+)?within\s+(?:a\s+period\s+of\s+)?"
        r"(?:[A-Za-z]+(?:-five)?\s*)?(?:\(?\d+\)?\s*)?days"
        r"(?:\s+from\s+(?:the\s+)?date\s+of\s+(?:filing|receipt)(?:\s+of\s+such\s+(?:order|appeal))?)?",
        re.I,
    ),
    "earlier_code": re.compile(
        r"\b(?:Code of Criminal Procedure|Criminal Procedure Code|Indian Penal Code|Indian Evidence Act)"
        r"\s*,?\s*(?:1898|1973|1860|1872)\b",
        re.I,
    ),
}


def page_range(value, count):
    if not value:
        return []
    lower, upper = map(int, value.split("-"))
    if not 1 <= lower <= upper <= count:
        raise ValueError(f"Page range {value} falls outside a PDF with {count} pages")
    return list(range(lower - 1, upper))


def scan(args):
    args.output.mkdir(parents=True, exist_ok=True)
    args.ocr_cache.mkdir(parents=True, exist_ok=True)
    with args.manifest.open(encoding="utf-8", newline="") as source:
        documents = list(csv.DictReader(source))
    with (args.output / "analysis.csv").open("w", encoding="utf-8", newline="") as analysis, (
        args.output / "candidates.csv"
    ).open("w", encoding="utf-8", newline="") as candidates:
        coverage = csv.writer(analysis, lineterminator="\n")
        flagged = csv.writer(candidates, lineterminator="\n")
        coverage.writerow(("document", "pdf_pages", "pages_screened", "pages_using_ocr", "candidate_count"))
        flagged.writerow(("document", "pdf_page", "check", "match"))
        for entry in sorted(documents, key=lambda row: row["document"]):
            name = entry["document"]
            pdf = args.pdfs / f"{name}.pdf"
            if hashlib.sha256(pdf.read_bytes()).hexdigest() != entry["sha256"]:
                raise ValueError(f"Unexpected PDF hash for {name}")
            pages = page_text(pdf)
            selected = page_range(entry["pages"], len(pages))
            ocr = page_range(entry["ocr_pages"], len(pages))
            if any(index not in selected for index in ocr):
                raise ValueError(f"{name} lists OCR pages outside its scan range")
            replacements = 0
            if ocr:
                pages, replacements = recover_pages(
                    pdf, pages, ocr, args.ocr_tool, args.ocr_cache / f"{name}.ocr.jsonl"
                )
                if replacements != len(ocr):
                    raise ValueError(f"Incomplete OCR for {name}")
            count = 0
            for index in selected:
                body = " ".join(pages[index].split())
                for check, detector in CHECKS.items():
                    matches = sorted({found[0] for found in detector.finditer(body)})
                    for match in matches:
                        flagged.writerow((name, index + 1, check, match))
                    count += len(matches)
            coverage.writerow((name, len(pages), len(selected), replacements, count))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("manifest", type=Path)
    parser.add_argument("pdfs", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--ocr-tool", type=Path, required=True)
    parser.add_argument("--ocr-cache", type=Path, required=True)
    scan(parser.parse_args())
