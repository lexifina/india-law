"""Flag same-Act references in an India Law central-Acts snapshot."""

import argparse
import csv
import re
import sys
from collections import Counter
from pathlib import Path


SECTION = r"(?P<section>\d{1,4}(?:[-‑]?[a-z]{1,3})?)(?!\w)"
SUBSECTION = r"\((?P<subsection>\d+[a-z]?)\)"
CLAUSE = r"\((?P<clause>[a-z]{1,5})\)"
NESTED = re.compile(
    rf"\b(?:clause\s+{CLAUSE}\s+of\s+)?sub[- ]?section\s+{SUBSECTION}\s+of\s+section\s+{SECTION}",
    re.I,
)
COMPACT = re.compile(rf"\bsection\s+{SECTION}\s*{SUBSECTION}(?:\s*{CLAUSE})?", re.I)
LABEL = re.compile(
    r"^[ \t]*(?:(?:\d+\[)?\d+[A-Za-z-]*\.[ \t]*(?:[^\n]{1,150}?[—–][ \t]*)?)?"
    r"((?:\d*\[?[ \t]*\((?:\d+[A-Za-z]?|[a-z]{1,5})\)[ \t]*)+)",
    re.M,
)
LABEL_VALUE = re.compile(r"\(([^()]+)\)")
OMISSION = re.compile(
    r"(?:\d+[a-z-]*\.\s*)?(?:\[[^\]\n]+\][.\s—–-]*)?[\[(]?\s*(?:omitted|repealed|rep\.)(?:\b|(?<=\.))",
    re.I,
)


def subunits(text):
    """Index visible subsection labels and their subordinate clause labels."""
    children = {}
    parent = None
    for prefix in LABEL.findall(text):
        for label in LABEL_VALUE.findall(prefix):
            if label[0].isdigit():
                parent = label.lower()
                children.setdefault(parent, set())
            elif parent is not None:
                children[parent].add(label)
    return children


def scan(acts, shared):
    sys.path.insert(0, str(shared / "detectors"))
    from placeholder_ref import EXTERNAL, is_placeholder
    from refscan import NOTE, before_ref, is_external, path_key, refs

    flags = set()
    act_count = section_count = placeholder_count = 0
    for act in sorted(acts.iterdir()):
        texts = {
            path: path.read_text(encoding="utf-8").split("\nNotes in the official text:", 1)[0]
            for path in sorted(act.glob("sec-*.md"))
            if path_key(path.name)
        }
        if not texts:
            continue
        act_count += 1
        section_count += len(texts)
        paths = {path_key(path.name): path for path in texts}
        placeholders = {
            path for path, text in texts.items()
            if OMISSION.match(text.partition("\n")[2].lstrip()) and is_placeholder(text)
        }
        placeholder_count += len(placeholders)
        units = {path: subunits(text.partition("\n")[2]) for path, text in texts.items()}
        for path, text in texts.items():
            if path in placeholders:
                continue

            def add(detector, reference, target):
                source = f"central/acts/{act.name}/{path.name}"
                target_path = f"central/acts/{act.name}/{target.name}"
                flags.add((source, detector, reference, target_path))

            for reference, context, tail in refs(text):
                target = paths.get(reference)
                if target not in placeholders:
                    continue
                if not EXTERNAL.match(tail) and not is_external(before_ref(context, tail), tail):
                    add("placeholder_ref", reference, target)

            for line in text.splitlines()[1:]:
                if NOTE.search(line) or line.lstrip().startswith(("#", ">")):
                    continue
                for pattern in (NESTED, COMPACT):
                    for match in pattern.finditer(line):
                        tail = line[match.end():]
                        if EXTERNAL.match(tail) or is_external(line[:match.start()], tail):
                            continue
                        target_key = match["section"].lower().replace("-", "").replace("‑", "")
                        target = paths.get(target_key)
                        if target is None or target in placeholders:
                            continue
                        subsection = match["subsection"].lower()
                        clause = match["clause"]
                        children = units[target]
                        if children and (subsection not in children or (clause and clause.lower() not in children[subsection])):
                            reference = f"{target_key}({subsection})" + (f"({clause.lower()})" if clause else "")
                            add("missing_subunit", reference, target)

    return sorted(flags), (act_count, section_count, placeholder_count)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("acts", type=Path, help="directory containing the central Act folders")
    parser.add_argument("shared", type=Path, help="path to global-law/vulnerabilities/scripts")
    args = parser.parse_args()
    flags, (acts, sections, placeholders) = scan(args.acts, args.shared.resolve())
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(("path", "detector", "reference", "target"))
    writer.writerows(flags)
    print(f"{acts} Acts, {sections} section files, {placeholders} potential placeholders, "
          f"{dict(Counter(row[1] for row in flags))}", file=sys.stderr)


if __name__ == "__main__":
    main()
