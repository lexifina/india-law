"""Match pending Gazette citations to publisher-structured India Code sections."""

import argparse
from collections import Counter, defaultdict
import gzip
from hashlib import sha256
import json
from pathlib import Path
import re

from fetch_india_code import COLLECTIONS, parse_page
from scan_competition_procedure import csv_records
from scan_cross_act import DIRECT, normalized, write_csv
from scan_gazette_authority_cohorts import ACT_NUMBER
from scan_india_code import SectionText, value


ROMAN_ACT = re.compile(
    r"\s*\(\s*(?:(?:central|state)\s+)?(?:act\s+)?([IVXLCDM]+)\s+of\s+(\d{4})\s*\)", re.I,
)
ROMAN_FORM = re.compile(r"M{0,3}(?:CM|CD|D?C{0,3})(?:XC|XL|L?X{0,3})(?:IX|IV|V?I{0,3})")
ROMAN_VALUES = dict(zip("IVXLCDM", (1, 5, 10, 50, 100, 500, 1000)))
REMOVED = re.compile(r"^\s*(?:\d+\s*\[)?\W*(?:omitted\b|repealed\b|rep\.)", re.I)
HEADER = (
    "source", "offset", "recital_number", "citation", "cited_subsection", "snapshot_result",
    "act_title", "act_number", "act_number_year", "publisher_jurisdiction", "act_item_url",
    "section_number", "section_item_url", "section_heading", "section_text_sha256", "result",
)


def title_key(name):
    return normalized(name.replace("&", " and "))


def publisher_place(name):
    return title_key(name).replace(" ", "-")


def cite_item(item):
    return "https://indiacode.gov.in/items/" + item["uuid"]


def roman_number(text):
    numeral = text.upper()
    if not numeral or not ROMAN_FORM.fullmatch(numeral):
        return None
    values = [ROMAN_VALUES[digit] for digit in numeral]
    return str(sum(-value if value < following else value for value, following in zip(values, values[1:] + [0])))


def identity(item):
    number = value(item, "dc.identifier.act_number").strip()
    return (value(item, "dc.identifier.act_id"), publisher_place(value(item, "dc.identifier.state_name")),
            roman_number(number) or number, value(item, "dc.date.act_year").strip())


def catalogue_index(root, wanted):
    acts, sections = defaultdict(dict), defaultdict(dict)
    inventory = []
    for folder in sorted(p for p in root.iterdir() if p.is_dir()):
        pages = sorted(folder.glob("[0-9][0-9][0-9][0-9][0-9].json.gz"))
        if not pages:
            continue
        digest = sha256()
        observed_totals, item_count = set(), 0
        for page in pages:
            raw = gzip.decompress(page.read_bytes())
            info, items = parse_page(raw)
            if int(page.name[:5]) != info["number"]:
                raise ValueError(f"Unexpected catalogue page {page}")
            digest.update(len(raw).to_bytes(8, "big"))
            digest.update(raw)
            observed_totals.add(info["totalElements"])
            item_count += len(items)
            for item in items:
                kind = value(item, "dc.identifier.collection")
                if kind == "ACT":
                    title = title_key(item.get("name") or "")
                    if title in wanted and all(identity(item)):
                        acts[title][(item["uuid"], identity(item))] = item
                elif kind == "SECTION":
                    title = title_key(value(item, "dc.identifier.act_name"))
                    if title in wanted and all(identity(item)):
                        section = re.sub(r"[-‑\s]+", "", value(item, "dc.identifier.section_number")).upper()
                        text = value(item, "dc.identifier.section_page_note")
                        key = item["uuid"], sha256(text.encode()).hexdigest()
                        sections[(title, identity(item), section)][key] = item
        if len(observed_totals) != 1:
            raise ValueError(f"Catalogue snapshots have inconsistent collection totals: {folder}")
        inventory.append((folder.name, COLLECTIONS.get(folder.name, folder.name),
                          ",".join(p.name[:5] for p in pages), len(pages), item_count,
                          observed_totals.pop(), digest.hexdigest()))
    return acts, sections, inventory


def lookup(row, match, title, acts, sections):
    path = row["source"].split("/")
    origin = path[1] if path[0] in {"states", "union-territories"} else "central"
    _, found, suffix = row["recital"].partition(row["citation"])
    if not found:
        return "citation requires recital review", None
    decimal = ACT_NUMBER.match(suffix)
    roman = ROMAN_ACT.match(suffix)
    if decimal:
        number = decimal.groups()
    elif roman:
        converted = roman_number(roman[1])
        if converted is None:
            return "Roman Act number requires review", None
        number = converted, roman[2]
    else:
        number = None
    choices = []
    for act in acts.get(title, {}).values():
        _, place, act_number, act_year = identity(act)
        if place in {origin, "central"} and (number is None or number == (act_number, act_year)):
            choices.append(act)
    if not choices:
        return "no compatible exact-title Act identity", None
    if len(choices) != 1:
        return "multiple compatible Act identities", None

    act = choices[0]
    aid = identity(act)
    raw_section = match[1].upper()
    subsection = row["cited_subsection"].upper()
    if not subsection and match[2].strip():
        return "printed section suffix requires review", None
    labelled = sections.get((title, aid, raw_section), {})
    if not labelled:
        return "no compatible publisher section record", None
    if len(labelled) != 1:
        return "multiple compatible section records", None

    section = next(iter(labelled.values()))
    raw_text = value(section, "dc.identifier.section_page_note")
    parser = SectionText()
    parser.feed(raw_text)
    body = "".join(parser.parts).strip()
    heading = section.get("name") or ""
    if not body or REMOVED.match(body) or REMOVED.match(heading) or value(section, "dc.identifier.repealed") == "true":
        return "empty or removed section text", None
    if subsection and not re.search(r"(?m)^\s*(?:\d+\s*\[\s*)?\[?\(" + re.escape(subsection)
                                    + r"\)\s+[A-Za-z]", body, re.I):
        return "subsection marker requires review", None

    _, place, act_number, act_year = aid
    evidence = (act["name"], act_number, act_year, place, cite_item(act), raw_section,
                cite_item(section), heading, sha256(raw_text.encode()).hexdigest())
    return "publisher section located", evidence


def scan(catalogue, first, later, output):
    input_sets = [("first", list(csv_records(first))), ("later", list(csv_records(later)))]
    wanted = {title_key(f"{m[3]} {m[4]}") for _, rows in input_sets for row in rows
              if (m := DIRECT.fullmatch(row["citation"].strip()))}
    acts, sections, inventory = catalogue_index(catalogue, wanted)
    stats = Counter()
    output.mkdir(parents=True, exist_ok=True)
    for mode, rows in input_sets:
        located = []
        for row in rows:
            m = DIRECT.fullmatch(row["citation"].strip())
            if row["snapshot_result"] != "parent_outside_index" or not m:
                raise ValueError(f"Expected a pending Gazette citation in {row['source']}")
            title = title_key(f"{m[3]} {m[4]}")
            result, evidence = lookup(row, m, title, acts, sections)
            stats[mode, result] += 1
            if evidence is not None:
                located.append((row["source"], row.get("offset", ""), row.get("recital_number", ""),
                                row["citation"], row["cited_subsection"], row["snapshot_result"], *evidence, result))
        write_csv(output / f"{mode}-registered-locators.csv", HEADER, located)

    write_csv(output / "catalogue-pages.csv", (
        "cache_directory", "collection_identifier", "page_indices", "pages_cached", "items_cached",
        "publisher_total_at_capture", "raw_page_stream_sha256",
    ), inventory)
    write_csv(output / "lookup-totals.csv", ("queue", "result", "citations"),
              ((*key, count) for key, count in sorted(stats.items())))
    print(json.dumps({mode: {result: count for (key_mode, result), count in stats.items() if key_mode == mode}
                      for mode, _ in input_sets}, sort_keys=True))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for field in ("catalogue", "first", "later", "output"):
        parser.add_argument(field, type=Path)
    scan(**vars(parser.parse_args()))
