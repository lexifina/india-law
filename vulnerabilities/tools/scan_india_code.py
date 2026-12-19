"""Screen publisher-supplied India Code section records alongside India Law."""

import argparse
import csv
import gzip
import hashlib
import json
import re
from collections import Counter, defaultdict
from html.parser import HTMLParser
from pathlib import Path
from tempfile import TemporaryDirectory

from fetch_india_code import PAGE_SIZE, parse_page
from scan_references import scan


SELF_ACT = re.compile(r"\bAct\s+(?:No\.?\s*)?(\d+)\s+of\s+(\d{4})\b", re.I)
ITEM_ID = re.compile(r"indiacode\.gov\.in/items/([0-9a-f-]{36})", re.I)
IDENTIFIER = re.compile(r"[A-Za-z0-9_]{2,120}\Z")
SECTION = re.compile(r"\d{1,4}[a-z]{0,5}\Z", re.I)
EXPLICIT_INTERNAL = re.compile(r"\bsection\s+(\d{1,4}(?:[-‑]?[a-z]{1,5})?)\s+of\s+this\s+Act\b", re.I)


class SectionText(HTMLParser):
    """Preserve breaks used to print subsection labels without interpreting HTML."""

    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.parts = []
        self.skip = 0

    def handle_starttag(self, tag, attrs):
        if tag in {"style", "script", "sup"}:
            self.skip += 1
        if tag in {"p", "div", "br", "li", "tr"} and not self.skip:
            self.parts.append("\n")

    def handle_endtag(self, tag):
        if tag in {"style", "script", "sup"}:
            self.skip = max(self.skip - 1, 0)
        if tag in {"p", "div", "li", "tr"} and not self.skip:
            self.parts.append("\n")

    def handle_data(self, data):
        if not self.skip:
            self.parts.append(data)


def value(record, field):
    return next((m["value"] for m in record["metadata"].get(field, []) if m.get("value")), "")


def inventory(cache, limit):
    records = []
    totals = set()
    digest = hashlib.sha256()
    for page, path in enumerate(sorted(cache.glob("[0-9][0-9][0-9][0-9][0-9].json.gz"))):
        if limit is not None and page >= limit:
            break
        raw = gzip.decompress(path.read_bytes())
        info, items = parse_page(raw)
        if info["number"] != page or len(items) != min(PAGE_SIZE, max(0, info["totalElements"] - page * PAGE_SIZE)):
            raise ValueError(f"Incorrect pagination in {path}")
        digest.update(len(raw).to_bytes(8, "big"))
        digest.update(raw)
        totals.add(info["totalElements"])
        records.extend(items)
    if len(totals) != 1 or len({r["uuid"] for r in records}) != len(records):
        raise ValueError(f"Catalogue pages missing or inconsistent: {cache}")
    reported = totals.pop()
    expected = reported if limit is None else min(reported, limit * PAGE_SIZE)
    if len(records) != expected:
        raise ValueError(f"Catalogue cache incomplete: {cache} contains {len(records)} of {expected} expected records")
    return records, {"items_read": len(records), "items_reported": reported, "raw_page_stream_sha256": digest.hexdigest()}


def pinned_keys(reference_acts):
    ids, keys = set(), set()
    for readme in reference_acts.glob("*/README.md"):
        text = readme.read_text(encoding="utf-8")
        ids.update(ITEM_ID.findall(text))
        # The corpus puts the instrument's number in its title or introduction. Avoid numbers in later version notes.
        intro = text.split("| Version", 1)[0]
        if match := SELF_ACT.search(intro):
            keys.add((match[1], match[2]))
    return ids, keys


def in_original(record, ids, keys):
    key = value(record, "dc.identifier.act_number"), value(record, "dc.date.act_year")
    return record["uuid"] in ids or key in keys


def available_sections(records, indexed):
    fields = defaultdict(list)
    counter = Counter()
    for record in records:
        act = value(record, "dc.identifier.act_id")
        number = re.sub(r"[-‑\s]+", "", value(record, "dc.identifier.section_number")).lower()
        source = value(record, "dc.identifier.section_page_note")
        if not IDENTIFIER.fullmatch(act) or not SECTION.fullmatch(number) or not source:
            counter["missing_structured_text_or_identifier"] += 1
            continue
        category = indexed.get(act, "outside_catalogued_acts")
        text = SectionText()
        text.feed(source)
        body = re.sub(r"\n[ \t]+", "\n", "".join(text.parts)).strip()
        if not body:
            counter["missing_structured_text_or_identifier"] += 1
            continue
        fields[act, number].append((record["uuid"], body, category))
    return fields, counter


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("catalogue", type=Path)
    parser.add_argument("reference_acts", type=Path, help="pinned India Law Act folders for this jurisdiction")
    parser.add_argument("shared", type=Path, help="Global Law vulnerabilities/scripts")
    parser.add_argument("output", type=Path)
    parser.add_argument("--acts-collection", default="acts")
    parser.add_argument("--sections-collection", default="sections")
    parser.add_argument("--section-pages", type=int)
    args = parser.parse_args()
    if args.section_pages is not None and args.section_pages < 1:
        parser.error("--section-pages must be positive")
    args.output.mkdir(parents=True, exist_ok=True)
    acts, act_info = inventory(args.catalogue / args.acts_collection, None)
    sections, section_info = inventory(args.catalogue / args.sections_collection, args.section_pages)
    ids, keys = pinned_keys(args.reference_acts)
    indexed = {}
    for record in acts:
        key = value(record, "dc.identifier.act_id")
        if key:
            indexed[key] = "indexed_in_india_law" if in_original(record, ids, keys) else "additional_act_index_entry"
    fields, counts = available_sections(sections, indexed)
    evidence = {}
    buckets = Counter()
    missing = set()
    with TemporaryDirectory(prefix="india-code-audit-", dir=args.output) as folder:
        texts = Path(folder)
        for (act, number), records in sorted(fields.items()):
            if len({r[1] for r in records}) > 1:
                counts["ambiguous_section_versions"] += 1
                continue
            if len(records) > 1:
                counts["duplicate_section_records"] += len(records) - 1
            uid, body, category = records[0]
            section = f"sec-{number.zfill(3) if number.isdecimal() else number}.md"
            target = texts / act / section
            target.parent.mkdir(exist_ok=True)
            target.write_text(f"# Section {number}\n\n{body}\n", encoding="utf-8")
            evidence[act, section] = (uid, category)
            buckets[category] += 1
            for matched in EXPLICIT_INTERNAL.findall(body):
                target_number = matched.lower().replace("-", "").replace("‑", "")
                if (act, target_number) not in fields:
                    missing.add((act, section, target_number))
        raw_flags, (groups, files, placeholders) = scan(texts, args.shared.resolve())
    with (args.output / "section-flags.csv").open("w", newline="", encoding="utf-8") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(["act_id", "source_section", "detector", "reference", "target_section", "source_url", "target_url", "coverage"])
        for source, detector, reference, target in raw_flags:
            act, source_section = Path(source).parts[-2:]
            target_section = Path(target).name
            uid, category = evidence[act, source_section]
            target_uid, _ = evidence[act, target_section]
            writer.writerow([act, source_section, detector, reference, target_section,
                             f"https://indiacode.gov.in/items/{uid}", f"https://indiacode.gov.in/items/{target_uid}", category])
        for act, source_section, number in sorted(missing):
            uid, category = evidence[act, source_section]
            writer.writerow([act, source_section, "target_outside_section_index", number, "",
                             f"https://indiacode.gov.in/items/{uid}", "", category])
    counts_by_detector = Counter(r[1] for r in raw_flags)
    counts_by_detector["target_outside_section_index"] = len(missing)
    result = {"acts_collection": act_info, "sections_collection": section_info,
              "catalogue_act_ids": dict(Counter(indexed.values())), "section_groups_screened": groups,
              "section_files_screened": files, "section_coverage": dict(buckets), "possible_placeholders": placeholders,
              "excluded": dict(counts), "flags": dict(counts_by_detector)}
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
