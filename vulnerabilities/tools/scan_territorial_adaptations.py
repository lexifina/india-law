"""Replay Gazette adaptation checks against pinned PDF text and Act section files."""

import argparse
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import write_csv


YEAR_PAIR = re.compile(
    r"\b(?:ACT|CODE|REGULATION),?\s+(\d{4})\s*\(\s*\d+\s+of\s+(\d{4})\s*\)", re.I
)
PERSECUTION = re.compile(r"\binstitution of the persecution\b", re.I)
TERRITORIAL_REFERENCE = re.compile(
    r"in force in (?:the State of Jammu and Kashmir|that State)"
    r"|enactments not extending to (?:the State of )?Jammu and Kashmir", re.I
)


def order_checks(selected, checklist):
    orders, signals = [], []
    for row in csv_records(checklist):
        number, document = row["notification"], row["document"]
        first, last = int(row["first_pdf_page"]), int(row["last_pdf_page"])
        if first > last:
            raise ValueError(f"Inverted page range for S.O. {number}")
        marker = rf"\bS\s*\.\s*O\s*\.\s*{number}\s*\(E\)\s*\.\s*[—–-]"
        if not re.search(marker, selected[document][first], re.I):
            raise ValueError(f"Missing S.O. {number} on {document} page {first}")
        if not re.search(r"AJAY KUMAR BHALLA,? Home Secy", selected[document][last], re.I):
            raise ValueError(f"Missing signature on {document} page {last} for S.O. {number}")
        orders.append((number, row["published"], row["territory"], row["kind"], document, first, last))
        for page in range(first, last + 1):
            text = selected[document][page]
            for match in YEAR_PAIR.finditer(text):
                if match[1] != match[2]:
                    excerpt = text[max(0, match.start() - 72):match.end()]
                    signals.append((number, page, "different title and identifier years", excerpt))
            for match in PERSECUTION.finditer(text):
                excerpt = text[max(0, match.start() - 50):match.end() + 64]
                signals.append((number, page, "persecution as proceeding trigger", excerpt))
    return orders, signals


def territorial_references(corpus):
    files = sorted((corpus / "central" / "acts").rglob("sec-*.md"))
    records = []
    for source in files:
        for number, line in enumerate(source.read_text(encoding="utf-8").splitlines(), 1):
            if "kashmir" in line.lower() and (match := TERRITORIAL_REFERENCE.search(line)):
                excerpt = " ".join(line[max(0, match.start() - 75):match.end() + 80].split())
                records.append((source.parent.name, source.name, number, excerpt))
    return len(files), records


def scan(corpus, documents, data, output):
    selected, pdf_coverage = collect_sources(documents, data / "sources.csv")
    orders, signals = order_checks(selected, data / "order-checklist.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    file_count, references = territorial_references(corpus)
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "checked-orders.csv", ("notification", "published", "territory", "kind", "document",
              "first_pdf_page", "last_pdf_page"), orders)
    write_csv(output / "order-signals.csv", ("notification", "pdf_page", "signal", "excerpt"), signals)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), pdf_coverage)
    write_csv(output / "territorial-reference-candidates.csv", ("act_folder", "section_file", "line", "excerpt"), references)
    write_csv(output / "corpus-coverage.csv", ("central_section_files", "matching_lines", "matching_act_folders"),
              [(file_count, len(references), len({row[0] for row in references}))])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    scan(**vars(parser.parse_args()))
