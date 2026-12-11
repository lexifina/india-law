"""Screen references to units expressly omitted by the 2023 Union Jan Vishwas Act."""

import argparse
import csv
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

from compare_jan_vishwas_schedules import earlier_entries
from scan_cross_act import DIRECT as EXTERNAL_SECTION, HISTORY, normalized, stripped, write_csv
from scan_india_code import inventory, value
from scan_jan_vishwas_omissions import DIRECT, catalogue_by_act, compact, listed_sections, slug


LEGACY_TITLES = {
    ("1867", "25"): "The Press and Registration of Books Act, 1867",
    ("1898", "6"): "The Indian Post Office Act, 1898",
    ("1923", "5"): "The Boilers Act, 1923",
    ("1958", "44"): "The Merchant Shipping Act, 1958",
    ("1978", "11"): "The High Denomination Bank Notes (Demonetisation) Act, 1978",
}

# India Post's chapter index and the Joint Committee's account exclude
# section 57, which was already omitted before the 2023 Act.
# The remaining entries transcribe the nested omissions.
REVIEWED_OMISSIONS = {
    2: [(r"Chapter X shall be omitted", "Chapter X", tuple(str(n) for n in range(49, 73) if n != 57))],
    3: [(r"In section 24, clauses \(a\), \(b\) and \(d\) shall be omitted", "", ("24(a)", "24(b)", "24(d)"))],
    4: [
        (r"In section 26,.{0,120}in sub-section \(1\), clauses \(d\) and \(e\) shall be omitted", "",
         ("26(1)(d)", "26(1)(e)")),
        (r"In section 33,.{0,100}in sub-section \(1\), clauses \(e\), \(f\) and \(g\) shall be omitted", "",
         ("33(1)(e)", "33(1)(f)", "33(1)(g)")),
    ],
    8: [(r"In section 13, sub-section \(3\) shall be omitted", "", ("13(3)",))],
    25: [
        (r"In section 49,.{0,120}sub-sections \(2\) and \(2B\) shall be omitted", "", ("49(2)", "49(2b)")),
        (r"in sub-section \(3\), clause \(aa\) shall be omitted", "", ("49(3)(aa)",)),
        (r"sub-section \(4\) shall be omitted", "", ("49(4)",)),
    ],
    26: [(r"In section 192A,.{0,450}the proviso shall be omitted", "", ("192a(1) proviso",))],
    28: [(r"The Schedule shall be omitted", "Schedule", ("Schedule",))],
    34: [
        (r"PARAGRAPH 25 shall be omitted", "Schedule Part A", ("25",)),
        (r"PARAGRAPH 27 shall be omitted", "Schedule Part A", ("27",)),
    ],
    36: [(r"In section 30,.{0,700}sub-section \(2\) shall be omitted", "", ("30(2)",))],
    37: [(r"In section 289, sub-section \(5\) shall be omitted", "", ("289(5)",))],
}

QUALIFIER = r"(?:\(\s*[0-9a-z]+\s*\)\s*)*"
TITLE_YEAR = re.compile(r"(.+?),?\s+((?:18|19|20)\d{2})\s*$")
SCHEDULE = re.compile(r"\bthe Schedule\b(?!\s+(?:[IVX]+\b|Part\b|\d))", re.I)
SCHEDULE_PARAGRAPH = re.compile(
    r"\bparagraph\s+(25|27)\s+(?:of|in)\s+Part\s+A\s+of\s+(?:the\s+)?Schedule\b", re.I
)
SOURCES = (
    ("central_acts", "central/acts/*/*.md"),
    ("state_acts", "states/*/acts/*/*.md"),
    ("territory_acts", "union-territories/*/acts/*/*.md"),
    ("regulators", "regulators/**/*.md"),
    ("union_gazettes_2023_onward", "central/gazette/202[3-9]/**/*.md"),
    ("state_gazettes_2023_onward", "states/*/gazette/202[3-9]/**/*.md"),
    ("territory_gazettes_2023_onward", "union-territories/*/gazette/202[3-9]/**/*.md"),
)


def omissions(item, amendments):
    text = compact(amendments)
    for match in DIRECT.finditer(text):
        if item == 1 and match[1].upper() == "15A TO 17":
            yield from (("", label, match[0]) for label in ("15a", "16", "16a", "16b", "17"))
        else:
            yield from (("", label, match[0]) for label in listed_sections(match[1]))
    for pattern, container, labels in REVIEWED_OMISSIONS.get(item, ()):
        match = re.search(pattern, text, re.I)
        if match is None:
            raise ValueError(f"Expected omission in schedule item {item}: {pattern}")
        evidence = re.search(r"[^.;]{0,120}shall be omitted", match[0], re.I)[0].strip()
        yield from ((container, label, evidence) for label in labels)


def subsection_patterns(section, label):
    units = re.findall(r"\(([a-z0-9]+)\)", label)
    suffix = "".join(rf"\s*\(\s*{unit}\s*\)" for unit in units)
    if units[0].isdigit() or units[0][0].isdigit():
        before = rf"sub[- ]?section\s*\(\s*{units[0]}\s*\)\s+of\s+"
    else:
        before = rf"clause\s*\(\s*{units[0]}\s*\)\s+of\s+"
    if len(units) == 2:
        before = rf"clause\s*\(\s*{units[1]}\s*\)\s+of\s+" + before
    if label.endswith(" proviso"):
        suffix += r"\s+(?:the\s+)?proviso\b"
        before = r"proviso\s+to\s+" + before
    reverse = re.compile(r"\b" + before + rf"section\s+{section}\b", re.I)
    return re.compile(suffix, re.I), reverse


def context_at(body, match):
    return compact(body[max(0, match.start() - 105):match.end() + 105])


def internal_matches(raw, targets, refs):
    body = stripped(raw)
    for section, excerpt, tail in refs(raw):
        if re.match(rf"^{QUALIFIER},?\s*of\s+the\s+(?!Act\b|same\s+Act\b)[^.]*?\bAct,?\s+\d{{4}}", tail, re.I):
            continue
        for container, label in targets.get(section, ()):
            if label == section:
                yield container, label, compact(excerpt)
                continue
            suffix, reverse = subsection_patterns(section, label)
            if suffix.match(tail) or reverse.search(excerpt):
                yield container, label, compact(excerpt)
    if targets.get("Schedule"):
        for match in SCHEDULE.finditer(body):
            yield "Schedule", "Schedule", context_at(body, match)
    if targets.get("Schedule Part A"):
        for match in SCHEDULE_PARAGRAPH.finditer(body):
            yield "Schedule Part A", match[1], context_at(body, match)


def scan(gazette, corpus, scripts, cache, dates, output):
    sys.path.insert(0, str(scripts.resolve() / "ingest"))
    from refscan import path_key, refs

    with dates.open(encoding="utf-8") as stream:
        appointments = {int(row["item"]): row["appointed_date"] for row in csv.DictReader(stream)}
    entries = list(earlier_entries(gazette))
    identities = {(year, number) for _, year, number, *_ in entries}
    catalogue_ids, catalogue_text = catalogue_by_act(cache, identities)
    records, _ = inventory(cache / "acts", None)
    known_ids = set(catalogue_ids.values())
    titles = dict(LEGACY_TITLES)
    titles.update({
        (value(record, "dc.date.act_year"), value(record, "dc.identifier.act_number")): value(record, "dc.title")
        for record in records if record["uuid"] in known_ids
    })
    folders = {slug(path.name).replace("-", ""): path for path in (corpus / "central/acts").iterdir() if path.is_dir()}
    titles_by_reference = {}
    same_act = {}
    target_index = {}
    register = []
    coverage = []
    flags = set()
    counts = Counter()

    def flag(item, source_type, source, own, container, target, excerpt):
        flags.add((item, source_type, source, own, container, target, bool(HISTORY.search(excerpt)), excerpt))

    for item, year, number, page, text in entries:
        key = year, number
        title = titles[key]
        targets = defaultdict(list)
        for container, label, evidence in dict.fromkeys(omissions(item, text)):
            register.append((item, year, number, title, page, appointments[item], container, label, evidence))
            section = container if container.startswith("Schedule") else label.split("(", 1)[0]
            targets[section].append((container, label))
        target_index[item] = targets
        if targets:
            short_title, title_year = TITLE_YEAR.fullmatch(title.strip()).groups()
            titles_by_reference[normalized(short_title), title_year] = item
        folder = folders.get(slug(title).replace("-", ""))
        if folder is not None:
            same_act[folder] = item
        sources = []
        if targets:
            files = sorted(folder.glob("*.md")) if folder else []
            for file in files:
                own = path_key(file.name) or ""
                if own or file.name.startswith(("schedule-", "chapter-")):
                    if not (targets.get("Schedule") and file.name.startswith("schedule-")):
                        sources.append(("same_act_snapshot", file.relative_to(corpus).as_posix(), own,
                                        file.read_text(encoding="utf-8")))
            sources.extend(("same_act_india_code", url, own, f"# Section {own}\n{body}")
                           for url, own, body in catalogue_text[key])
        reviewed_sources = Counter()
        for source_type, source, own, body in sources:
            if any(label == own for _, label in targets.get(own, ())):
                continue
            body = body.split("\nNotes in the official text:", 1)[0]
            reviewed_sources[source_type] += 1
            for container, target, excerpt in internal_matches(body, targets, refs):
                flag(item, source_type, source, own, container, target, excerpt)
        coverage.append((item, year, number, title, page, appointments[item], sum(map(len, targets.values())),
                         folder.name if folder else "", catalogue_ids.get(key, ""),
                         reviewed_sources["same_act_snapshot"], reviewed_sources["same_act_india_code"]))

    trigger = re.compile(r"\bsection\s+\d{1,4}[a-z]{0,4}\b" + QUALIFIER + r",?\s*of\s+", re.I)
    for source_type, pattern in SOURCES:
        counts[source_type] = 0
        for file in sorted(corpus.glob(pattern)):
            if file.name == "README.md":
                continue
            counts[source_type] += 1
            raw = file.read_text(encoding="utf-8")
            if not trigger.search(compact(raw)):
                continue
            body = stripped(raw)
            for match in EXTERNAL_SECTION.finditer(body):
                section, qualifiers, title, title_year = match.groups()
                item = titles_by_reference.get((normalized(title), title_year))
                if not item or same_act.get(file.parent) == item:
                    continue
                section = section.lower()
                for container, label in target_index[item].get(section, ()):
                    if label != section:
                        suffix, reverse = subsection_patterns(section, label)
                        if not suffix.match(qualifiers) and not reverse.search(body[max(0, match.start() - 100):match.end()]):
                            continue
                    flag(item, source_type, file.relative_to(corpus).as_posix(), path_key(file.name) or "",
                         container, label, context_at(body, match))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "omission-targets.csv",
              ("item", "act_year", "act_number", "title", "gazette_entry_page", "appointed_date",
               "omitted_container", "target", "gazette_excerpt"), register)
    write_csv(output / "coverage.csv",
              ("item", "act_year", "act_number", "title", "gazette_entry_page", "appointed_date",
               "targets", "snapshot_folder", "india_code_item", "snapshot_texts", "india_code_texts"), coverage)
    write_csv(output / "reference-candidates.csv",
              ("item", "source_type", "source", "source_section", "omitted_container", "target",
               "historical_word_nearby", "context"), sorted(flags))
    write_csv(output / "external-scope.csv", ("source_type", "documents_screened"), counts.items())


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("gazette", "corpus", "global_law_scripts", "india_code_cache", "commencements", "output"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    scan(args.gazette, args.corpus, args.global_law_scripts, args.india_code_cache, args.commencements, args.output)
