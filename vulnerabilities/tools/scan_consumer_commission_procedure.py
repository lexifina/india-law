"""Replay consumer commission source checks and screen references in India Law."""

import argparse
from collections import Counter
import hashlib
import html
from pathlib import Path
import re
from urllib.parse import urljoin

from scan_competition_procedure import SCOPES, check_anchors, collect_sources, csv_records, index_units
from scan_cross_act import write_csv
from scan_maritime_recodification import DATE, inventory
from scan_telecom_authorisation import flattened


SUBJECT = re.compile(
    r"\bConsumer\s+Protection\s+Act\s*,?\s*(?:1986|2019)\b"
    r"|\bConsumer\s+Disputes\s+Redressal\s+Commission\b"
    r"|\bCentral\s+Consumer\s+Protection\s+Authority\b|\be[- ]Jagriti\b",
    re.I,
)


def portal_assets(documents, manifest):
    for record in csv_records(manifest):
        name = record["document"]
        raw = (documents / name).read_bytes()
        if hashlib.sha256(raw).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected public portal asset: {name}")
        yield name, {None: raw.decode("utf-8")}


def check_catalogue(documents, data):
    catalogue = "dca-act-index.html"
    sources = {row["document"]: row["url"] for row in csv_records(data / "sources.csv")}
    markup = (documents / catalogue).read_text(encoding="utf-8")
    rows = re.findall(r"<tr\b[^>]*>(.*?)</tr>", markup, flags=re.I | re.S)
    for entry in csv_records(data / "catalogue-checklist.csv"):
        label = entry["label"]
        targets = set()
        for row in rows:
            description = flattened(html.unescape(re.sub(r"<[^>]*>", " ", row)))
            if label.casefold() not in description.casefold():
                continue
            for link in re.findall(r'href="([^"]+\.pdf)"', row, flags=re.I):
                target = urljoin(sources[catalogue], html.unescape(link))
                targets.add(target.replace("http://", "https://", 1))
        expected = sources[entry["target"]]
        if targets != {expected}:
            raise ValueError(f"Changed catalogue target for {label}: {targets}")
        yield label, expected, sources[entry["intended"]]


def scan(corpus, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    selected.update(portal_assets(documents, data / "portal-assets.csv"))
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    numbered = list(index_units(selected, data / "numbered-pages.csv"))
    catalogue = list(check_catalogue(documents, data))
    counts = Counter()
    mentions = []
    for category, path, body in inventory(corpus, SCOPES):
        counts[category] += 1
        frequency = sum(1 for _ in SUBJECT.finditer(body))
        if frequency:
            published = DATE.search(body.split("\n---\n", 1)[0])
            mentions.append((category, path, published[1] if published else "", frequency))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "numbered-units.csv", ("document", "kind", "label", "pdf_page"), numbered)
    write_csv(output / "catalogue-links.csv", ("label", "observed_destination", "intended_destination"), catalogue)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(category, counts[category]) for category, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    arguments = parser.parse_args()
    scan(arguments.corpus, arguments.documents, arguments.data, arguments.output)
