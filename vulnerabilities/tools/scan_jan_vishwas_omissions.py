"""Screen references to section omissions in the 2026 Union Jan Vishwas schedule."""

import argparse
import csv
import re
import sys
from collections import defaultdict
from pathlib import Path

from pypdf import PdfReader

from scan_india_code import available_sections, inventory, value

ENTRY = re.compile(r"(?m)^(\d{1,2})\.[ \t]+(\d{4})[ \t]+(\d+)[ \t]+(The\s+.{1,250}?,\s*\d{4})\b", re.S)
HEADING = re.compile(r"(?m)^.*THE GAZETTE OF INDIA EXTRAORDINARY.*\n|^\s*\(1\)\s+\(2\)\s+\(3\)\s+\(4\)\s+\(5\)\s*$")
NUMBER = r"\d{1,4}[A-Z]{0,2}"
DIRECT = re.compile(rf"\bSections?\s+({NUMBER}(?:\s*(?:,|and|to)\s*{NUMBER})*)\s+shall\s+be\s+omitted\b", re.I)
WHOLE = re.compile(rf"\b(?:Chapter\s+[IVX]+|The\s+[A-Za-z]+\s+Schedule)\s+shall\s+be\s+omitted\b", re.I)
IN_SECTION = re.compile(rf"^(?:\([A-Z]+\)\s+)?In section\s+({NUMBER})\b", re.M)
SUBUNIT = r"\(\d+[A-Z]{0,2}\)"
SUBSECTION = re.compile(
    rf"\bsub-sections?\s+({SUBUNIT}(?:\s*(?:,|and)\s*{SUBUNIT})*)\s+shall\s+be\s+omitted\b",
    re.I,
)
BLOCK = re.compile(r"(?m)^\([A-Z]{1,3}\)\s+")


def compact(text):
    return " ".join(text.split())


def slug(text):
    text = re.sub(r"\bThe\s+", "", text, count=1, flags=re.I)
    return re.sub(r"[^a-z0-9]+", "-", text.lower().replace("’", "").replace("'", "")).strip("-")


def listed_sections(raw):
    for token in re.finditer(rf"({NUMBER})\s+to\s+({NUMBER})|({NUMBER})", raw, re.I):
        if token[3] is not None:
            yield token[3].lower()
        elif token[1].isdigit() and token[2].isdigit():
            yield from (str(number) for number in range(int(token[1]), int(token[2]) + 1))
        else:
            raise ValueError(token[0])


def schedule_text(pdf):
    pages = [HEADING.sub("", p.extract_text()) for p in PdfReader(pdf).pages]
    starts = []
    offsets = []
    length = 0
    for page, body in enumerate(pages, 1):
        offsets.append((length, page))
        length += len(body) + 1
    gazette = "\n".join(pages)
    for match in ENTRY.finditer(gazette):
        starts.append(match)
    if [int(m[1]) for m in starts] != list(range(1, 81)):
        raise ValueError("The Gazette extraction did not recover all 80 schedule entries")
    for start, end in zip(starts, starts[1:] + [None]):
        start_page = max(page for offset, page in offsets if offset <= start.start())
        title = compact(start[4]).replace("- ", "-")
        text = gazette[start.end():end.start() if end else len(gazette)]
        yield int(start[1]), start[2], start[3], title, start_page, text


def schedule(pdf):
    for item, year, number, title, start_page, text in schedule_text(pdf):
        direct = {n for match in DIRECT.finditer(text) for n in listed_sections(compact(match[1]))}
        subunits = set()
        frontier = [m.start() for m in BLOCK.finditer(text)]
        for left, right in zip([0, *frontier], [*frontier, len(text)]):
            block = text[left:right].lstrip()
            if section := IN_SECTION.match(block):
                for match in SUBSECTION.finditer(compact(block)):
                    subunits.update((section[1].lower(), unit[1:-1].lower())
                                    for unit in re.findall(SUBUNIT, match[1], re.I))
        yield (item, year, number, title, start_page, direct, subunits,
               [compact(m[0]) for m in WHOLE.finditer(text)])


def catalogue_by_act(cache, enactments):
    acts, _ = inventory(cache / "acts", None)
    records, _ = inventory(cache / "sections", None)
    by_number = defaultdict(list)
    for act in acts:
        key = (value(act, "dc.date.act_year"), value(act, "dc.identifier.act_number"))
        if key in enactments:
            by_number[key].append(act)
    keys = {}
    for key, records_for_act in by_number.items():
        if len(records_for_act) == 1:
            act = records_for_act[0]
            keys[value(act, "dc.identifier.act_id")] = key, act["uuid"]
    fields, _ = available_sections(
        [record for record in records if value(record, "dc.identifier.act_id") in keys], {}
    )
    by_act = defaultdict(list)
    for (act, section), entries in sorted(fields.items()):
        if len({body for _, body, _ in entries}) == 1:
            uuid, body, _ = min(entries)
            by_act[keys[act][0]].append((f"https://indiacode.gov.in/items/{uuid}", section, body))
    return {key: uuid for key, uuid in keys.values()}, by_act


def reference_matches(text, sections, subunits, refs):
    matches = set()
    for target, context, tail in refs(text):
        if target in sections:
            matches.add((target, "", context))
        for section, sub in subunits:
            if target != section:
                continue
            if re.match(rf"\s*\({re.escape(sub)}\)", tail, re.I) or re.search(
                rf"\bsub-section\s+\({re.escape(sub)}\)\s+of\s+section\s+{re.escape(section)}\b", context, re.I
            ):
                matches.add((section, sub, context))
    return sorted(matches)


def scan(pdf, corpus, shared, output, cache):
    sys.path.insert(0, str(shared / "ingest"))
    from refscan import path_key, refs

    acts = corpus / "central/acts"
    directories = {p.name.replace("-", ""): p for p in acts.iterdir() if p.is_dir()}
    entries = list(schedule(pdf))
    catalogue_ids, catalogue_text = catalogue_by_act(cache, {(y, n) for _, y, n, *_ in entries})

    output.mkdir(parents=True, exist_ok=True)
    with (output / "schedule.csv").open("w", newline="") as index_file, (
        output / "references.csv"
    ).open("w", newline="") as refs_file:
        index = csv.writer(index_file, lineterminator="\n")
        flags = csv.writer(refs_file, lineterminator="\n")
        index.writerow(("item", "act_year", "act_number", "title", "gazette_page", "sections_omitted",
                        "subsections_omitted", "chapter_or_schedule", "act_folder", "india_code_item",
                        "repository_texts_screened", "india_code_sections_screened"))
        flags.writerow(("item", "source", "source_section", "section_omitted", "subsection_omitted", "context"))
        for item, year, number, title, page, sections, subunits, other in entries:
            folder = directories.get(slug(title).replace("-", ""))
            snapshot = []
            catalogue = []
            key = (year, number)
            if sections or subunits:
                files = sorted(folder.glob("*.md")) if folder else []
                for path in files:
                    own = path_key(path.name)
                    if own not in sections and (own or path.name.startswith(("schedule-", "chapter-"))):
                        body = path.read_text(encoding="utf-8").split("\nNotes in the official text:", 1)[0]
                        snapshot.append((path.relative_to(corpus).as_posix(), own or "", body))
                catalogue = [(url, own, f"# Section {own}\n\n{body}") for url, own, body in catalogue_text[key]
                             if own not in sections]
            index.writerow((item, year, number, title, page, " ".join(sorted(sections)),
                           " ".join(f"{s}({u})" for s, u in sorted(subunits)),
                            " | ".join(other), folder.name if folder else "", catalogue_ids.get(key, ""),
                            len(snapshot), len(catalogue)))
            for source, own, body in [*snapshot, *catalogue]:
                for target, sub, context in reference_matches(body, sections, subunits, refs):
                    flags.writerow((item, source, own, target, sub, context))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("gazette", type=Path)
    parser.add_argument("corpus", type=Path)
    parser.add_argument("global_law_scripts", type=Path)
    parser.add_argument("india_code_cache", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    scan(args.gazette, args.corpus, args.global_law_scripts.resolve(), args.output, args.india_code_cache)
