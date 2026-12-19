"""Run Global Law's current-text checks on the legislative trees of India Law."""

import argparse
import csv
import datetime as dt
import json
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

from scan_references import LABEL, LABEL_VALUE, OMISSION, scan as scan_section_references, subunits


TREES = ("central", "constitution", "regulators", "states", "union-territories")
ENGLISH_MONTH = r"January|February|March|April|May|June|July|August|September|October|November|December"
INDIAN_DATE = re.compile(rf"\b(\d{{1,2}})(?:st|nd|rd|th)?\s+(?:day of\s+)?({ENGLISH_MONTH}),?\s+(\d{{4}})\b", re.I)
COMMENCEMENT = re.compile(
    r"\bshall\s+(?:be deemed to have (?:come into force|taken effect)|come into force|take effect)"
    r"\s+(?:on and from|with effect from|from|on)\s+(?:the\s+)?", re.I,
)
PUBLISHED = re.compile(r'^published:\s*[\'"]?(\d{4}-\d\d-\d\d)', re.M)
OLD_INDIAN_COINAGE = r"(?<!\w)\d[\d,.]*\s+(?:annas?|pice|pies|naye\s+paise)\b"
ARTICLE = re.compile(r"\bclause\s+\((\d+[a-z]?)\)\s+of\s+article\s+(\d+[a-z]?)\b", re.I)
FORM_TITLE = re.compile(r"(?im)^[ \t]*(?:#+[ \t]*)?Form[ \t]+([IVXLCDM]+(?:[-‑][A-Z])?)[ \t]*$")
FORM_CODE = re.compile(r'''\bCATEGORY[ .…_:]{1,100}[ \t]*["“”―]([A-Z]{1,5}(?:/[A-Z]{1,5})?)["“”‖]''', re.I)
EDITORIAL = "\nNotes in the official text:"


def dataset(path):
    parts = path.parts
    if parts[0] in {"states", "union-territories"}:
        return f"{parts[0]}/{parts[2]}"
    if parts[0] in {"central", "regulators"}:
        return "/".join(parts[:2])
    return parts[0]


def text_and_metadata(raw):
    if raw.startswith("---\n"):
        meta, delimiter, text = raw[4:].partition("\n---\n")
        if delimiter:
            return text, meta
    return raw, ""


def valid_date(value):
    try:
        return dt.date.fromisoformat(value)
    except ValueError:
        return None


def duplicate_numbers(text, explicit_label, revoked, structured):
    labels = Counter()
    for line in text.splitlines():
        match = explicit_label.match(line)
        if match and len(line.strip()) > len(match.group(0)) + 15 and not revoked.search(line[:160]):
            label = re.sub(r"[\s‑-]+", " ", match.group(1).lower()).replace("°", "º").replace("art.", "art")
            labels[label.strip()] += 1
    if structured:
        for prefix in LABEL.findall(text.partition("\n")[2]):
            first = LABEL_VALUE.findall(prefix)[0]
            if first[0].isdigit():
                labels[f"({first.lower()})"] += 1
    return ((label, count) for label, count in sorted(labels.items()) if count > 1)


def duplicate_form_codes(text):
    """Find category fields that print the same code on different named forms."""
    sections = FORM_TITLE.split(text)
    codes = defaultdict(set)
    for title, body in zip(sections[1::2], sections[2::2]):
        if code := FORM_CODE.search(body[:1000]):
            codes[code[1].upper()].add(title.upper().replace("‑", "-"))
    return ((code, sorted(titles)) for code, titles in sorted(codes.items()) if len(titles) > 1)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("snapshot", type=Path, help="extracted India Law legislative trees")
    parser.add_argument("shared", type=Path, help="path to global-law/vulnerabilities/scripts")
    parser.add_argument("--as-of", type=dt.date.fromisoformat, required=True)
    args = parser.parse_args()
    if not all((args.snapshot / tree).is_dir() for tree in TREES):
        parser.error("the snapshot must contain all five legislative trees")

    sys.path[:0] = [str(args.shared.resolve() / folder) for folder in ("detectors", "ingest")]
    from currency_scan import CUR as currency_units, PAT as currency_pattern
    from dead_fine import scan_act
    from dup_labels import LAB, REVOKED
    from notes_scan import PAT as note_pattern
    from placeholder_ref import EXTERNAL, is_placeholder
    from refscan import before_ref, is_external, path_key, refs
    from textscan import is_law_file, limits

    currencies = re.compile(rf"\b(?:{currency_pattern})\b|{OLD_INDIAN_COINAGE}", re.I)
    currency_word = re.compile(rf"(?<![^\W\d])(?:{currency_units}|annas?|pice|pies|naye\s+paise)(?![^\W\d])", re.I)
    notes = re.compile(note_pattern, re.I)
    groups = defaultdict(dict)
    coverage = Counter()
    counts = Counter()
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(("dataset", "detector", "path", "reference", "evidence"))

    def flag(detector, path, reference, evidence=""):
        origin = dataset(Path(path))
        counts[detector] += 1
        writer.writerow((origin, detector, path, reference, " ".join(evidence.split())[:400]))

    for origin in TREES:
        for file in sorted((args.snapshot / origin).rglob("*.md")):
            rel = file.relative_to(args.snapshot)
            path = rel.as_posix()
            if not is_law_file(path):
                continue
            coverage[dataset(rel)] += 1
            text, meta = text_and_metadata(file.read_text(encoding="utf-8"))
            operative = text.split(EDITORIAL, 1)[0]
            structured = bool(re.match(r"(?:art|sec)-", file.name) and path_key(path))
            if structured:
                groups[rel.parent][path] = operative

            normalized = INDIAN_DATE.sub(r"\1 \2 \3", operative)
            seen_dates = set()
            for end, excerpt in limits(normalized, deadlines=False):
                date = valid_date(end)
                if date and dt.date(1950, 1, 1) <= date < args.as_of and end not in seen_dates:
                    flag("lapsed_limit", path, end, excerpt)
                    seen_dates.add(end)

            published = PUBLISHED.search(meta)
            if published and (publication := valid_date(published[1])):
                for cue in COMMENCEMENT.finditer(normalized):
                    first = next(limits("until " + normalized[cue.end():cue.end() + 70]), None)
                    if first and (effective := valid_date(first[0])) and effective < publication:
                        flag("stated_prepublication", path, first[0],
                             f"published {publication}: {normalized[cue.start():cue.end()+80]}")

            for label, count in duplicate_numbers(operative, LAB, REVOKED, structured):
                flag("dup_label", path, label, f"{count} occurrences")
            for code, forms in duplicate_form_codes(operative):
                flag("dup_form_code", path, code, ", ".join(forms))
            for number, line in enumerate(operative.splitlines(), 1):
                if currency_word.search(line) and currencies.search(line):
                    flag("dead_currency", path, str(number), line)
            for number, line in enumerate(text.splitlines(), 1):
                if notes.search(line):
                    flag("publisher_flag", path, str(number), line)

    # Reuse the published same-Act scanner for the central and state Acts with section files.
    for parent in sorted({group.parent for group in groups if group != Path("constitution")}):
        hits, _ = scan_section_references(args.snapshot / parent, args.shared.resolve())
        for source, detector, ref, target in hits:
            source = (parent / Path(source).relative_to("central/acts")).as_posix()
            target = (parent / Path(target).relative_to("central/acts")).as_posix()
            flag(detector, source, ref, target)

    articles = groups.get(Path("constitution"), {})
    article_paths = {path_key(path): path for path in articles}
    omitted = {path for path, text in articles.items()
               if OMISSION.match(text.partition("\n")[2].lstrip()) and is_placeholder(text)}
    numbered = {path: subunits(text.partition("\n")[2]) for path, text in articles.items()}
    for path, text in articles.items():
        if path in omitted:
            continue
        for key, context, tail in refs(text):
            target = article_paths.get(key)
            if target in omitted and not EXTERNAL.match(tail) and not is_external(before_ref(context, tail), tail):
                flag("placeholder_ref", path, key, target)
        for clause, key in ARTICLE.findall(text):
            target = article_paths.get(key.lower())
            if target in numbered and numbered[target] and clause.lower() not in numbered[target]:
                flag("missing_subunit", path, f"{key}({clause})", target)

    for sections in groups.values():
        for hit in scan_act(sections):
            flag("dead_fine", hit["path"], hit["ref"], hit["target"] or "")

    numbered_files = Counter(dataset(Path(path)) for group in groups.values() for path in group)
    print(json.dumps({"as_of": str(args.as_of), "files": coverage, "flags": counts,
                      "numbered_files": numbered_files}, sort_keys=True), file=sys.stderr)


if __name__ == "__main__":
    main()
