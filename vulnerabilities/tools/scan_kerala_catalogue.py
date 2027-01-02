"""Screen a pinned state Acts catalogue using the Global Law text detectors."""

import argparse
from concurrent.futures import ThreadPoolExecutor
import csv
from hashlib import sha256
import json
import logging
from pathlib import Path
import re
import subprocess
import sys

from pypdf import PdfReader

from scan_competition_procedure import csv_records
from scan_delegated_rules import write_csv
from scan_snapshot import TREES


LEGAL_WORD = re.compile(r"\b(?:section|subsection|clause|enact|enacted|government|schedule|shall|provided)\b", re.I)


def extract_documents(documents, manifest, statutes):
    statutes.mkdir(parents=True, exist_ok=True)
    logging.getLogger("pypdf").setLevel(logging.ERROR)

    def extract(record):
        name = record["filename"]
        if Path(name).name != name or not name.endswith(".pdf"):
            raise ValueError(f"Invalid local catalogue file name {name}")
        if not record["sha256"]:
            return name, record["title"], record["source_url"], record["status"], 0, 0
        path = documents / name
        if sha256(path.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Source changed: {name}")
        pages = [(page.extract_text() or "").strip() for page in PdfReader(path).pages]
        searchable = [
            (number, page) for number, page in enumerate(pages, 1)
            if len(LEGAL_WORD.findall(page)) >= 3
            and not (number == 1 and page.upper().startswith("DISCLAIMER"))
        ]
        if searchable:
            (statutes / path.with_suffix(".md").name).write_text(
                "\n".join(f"\n--- PDF {number} ---\n{page}\n" for number, page in searchable), encoding="utf-8"
            )
        return name, record["title"], record["source_url"], record["status"], len(pages), len(searchable)

    with ThreadPoolExecutor(max_workers=4) as pool:
        return list(pool.map(extract, manifest))


def scan(documents, data, shared, output, state="kerala"):
    if not re.fullmatch(r"[a-z]+(?:-[a-z]+)*", state):
        raise ValueError(f"Invalid state directory name {state!r}")
    output.mkdir(parents=True, exist_ok=True)
    corpus = output / "extracted-sources"
    for tree in TREES:
        (corpus / tree).mkdir(parents=True, exist_ok=True)
    statutes = corpus / "states" / state / "acts"
    if statutes.is_dir() and any(statutes.iterdir()):
        raise ValueError("Use a fresh output directory for each replay")

    catalogue = csv_records(data / "catalogue-sources.csv")
    profiles = extract_documents(documents, catalogue, statutes)
    write_csv(output / "catalogue-pdf-coverage.csv",
              ("filename", "title", "source_url", "status", "pdf_page_count", "searchable_page_count"), profiles)
    run = subprocess.run(
        [sys.executable, Path(__file__).with_name("scan_snapshot.py"), corpus, shared, "--as-of", "2026-12-10"],
        capture_output=True, text=True, check=True,
    )
    candidates = csv.DictReader(run.stdout.splitlines())
    write_csv(output / "catalogue-candidates.csv", ("source", "detector", "reference"),
              ((Path(row["path"]).stem + ".pdf", row["detector"], row["reference"]) for row in candidates))
    (output / "catalogue-detector-totals.json").write_text(run.stderr, encoding="utf-8")
    counts = json.loads(run.stderr)
    print(f"{len(catalogue)} catalogue entries and {sum(row[5] > 0 for row in profiles)} searchable documents")
    print(f"{sum(counts['flags'].values())} candidate flags")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("documents", "data", "shared", "output"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--state", default="kerala", help="state directory name (default: kerala)")
    scan(**vars(parser.parse_args()))
