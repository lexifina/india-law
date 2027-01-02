"""Replay the 1940 Arbitration Act reference audit on the pinned corpus and catalogue cache."""

import argparse
from collections import Counter
import gzip
import hashlib
import json
from pathlib import Path
import re
import sys

from fetch_india_code import parse_page
from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_india_code import SectionText, value
from scan_snapshot import EDITORIAL, TREES, dataset, text_and_metadata


LEGACY_TITLE = re.compile(r"\b(?:Indian\s+)?Arbitration\s+Act(?:\s*[,.-])?\s*(?:of\s+)?1940\b", re.I)


def excerpt(body, match):
    return " ".join(body[max(0, match.start() - 83):match.end() + 105].split())


def screen_corpus(corpus, shared, seen_before, pattern=LEGACY_TITLE):
    sys.path.insert(0, str((shared / "ingest").resolve()))
    from textscan import is_law_file

    counts = Counter()
    references = []
    for tree in TREES:
        for path in sorted((corpus / tree).rglob("*.md")):
            relative = path.relative_to(corpus)
            source = relative.as_posix()
            if not is_law_file(source):
                continue
            category = dataset(relative)
            counts[category] += 1
            body, _ = text_and_metadata(path.read_text(encoding="utf-8"))
            body = body.partition(EDITORIAL)[0]
            matches = list(pattern.finditer(body))
            if matches:
                references.append((category, source, "yes" if source in seen_before else "no",
                                   len(matches), excerpt(body, matches[0])))
    return counts, references


def screen_catalogue(catalogue, pattern=LEGACY_TITLE):
    seen_uuids = set()
    act_titles = {}
    references = []
    inventory = []
    for collection in sorted(catalogue.iterdir()):
        if not collection.is_dir():
            continue
        digest = hashlib.sha256()
        pages = raw_bodies = searchable = 0
        for page in sorted(collection.glob("*.json.gz")):
            raw = gzip.decompress(page.read_bytes())
            digest.update(len(raw).to_bytes(8, "big"))
            digest.update(raw)
            pages += 1
            _, records = parse_page(raw)
            for record in records:
                act_id = value(record, "dc.identifier.act_id")
                section = value(record, "dc.identifier.section_number")
                source = value(record, "dc.identifier.section_page_note")
                if act_id and not section and not source:
                    if title := value(record, "dc.title"):
                        act_titles.setdefault(act_id, title)
                uuid = record["uuid"]
                if not source or uuid in seen_uuids:
                    continue
                seen_uuids.add(uuid)
                raw_bodies += 1
                parser = SectionText()
                parser.feed(source)
                body = "".join(parser.parts).strip()
                if not body:
                    continue
                searchable += 1
                matches = list(pattern.finditer(body))
                if matches:
                    references.append((act_id, section, uuid, len(matches), excerpt(body, matches[0])))
        if pages:
            inventory.append((collection.name, pages, raw_bodies, searchable, digest.hexdigest()))
    hits = [(act, act_titles.get(act, ""), section, uuid, count, context)
            for act, section, uuid, count, context in sorted(references)]
    return inventory, hits


def verify_attachment(documents, manifest):
    bundle = next(row for row in manifest if row["document"] == "jamia-catalogue.json")
    attachment = next(row for row in manifest if row["document"] == "jamia-act-hindi.pdf")
    payload = json.loads((documents / bundle["document"]).read_bytes())
    matches = [item for item in payload["_embedded"]["bitstreams"] if item["name"] == "h198854.pdf"]
    if len(matches) != 1 or matches[0]["_links"]["content"]["href"] != attachment["url"]:
        raise ValueError("The Jamia bundle does not link the selected Hindi PDF")


def scan(corpus, shared, catalogue, documents, data, previous_ledger, output):
    source_manifest = data / "sources.csv"
    sources, coverage = collect_sources(documents, source_manifest)
    verify_attachment(documents, csv_records(source_manifest))
    anchors = list(check_anchors(sources, data / "source-checklist.csv"))
    units = list(labelled_units(sources, data / "labelled-units.csv"))
    previous = {row["source"] for row in csv_records(previous_ledger)}
    counts, references = screen_corpus(corpus, shared, previous)
    collections, catalogue_hits = screen_catalogue(catalogue)

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv",
              ("document", "total_pages", "selected_pages", "selected_page_count", "pages_with_searchable_english"),
              coverage)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "numbered-units.csv", ("document", "kind", "label", "pdf_page"), units)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), sorted(counts.items()))
    write_csv(output / "corpus-references.csv",
              ("category", "source", "recorded_in_earlier_topic_pass", "mentions", "excerpt"), references)
    write_csv(output / "catalogue-coverage.csv",
              ("collection", "cache_pages", "distinct_raw_sections", "searchable_sections", "raw_page_stream_sha256"),
              collections)
    write_csv(output / "catalogue-references.csv",
              ("act_id", "act_title", "section", "item_uuid", "mentions", "excerpt"), catalogue_hits)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    for param in ("corpus", "shared", "catalogue", "documents", "data", "previous_ledger", "output"):
        cli.add_argument(param, type=Path)
    scan(**vars(cli.parse_args()))
