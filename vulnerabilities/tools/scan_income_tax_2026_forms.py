"""Index the rules and numbered forms in the March 2026 Income-tax Gazette."""

import argparse
import re
from bisect import bisect_right
from collections import defaultdict
from pathlib import Path

from scan_cross_act import write_csv


RULE = re.compile(
    r"(?m)^([1-9]\d{0,2})\.[ \t]+([A-Za-z][^\n]{2,250}?)"
    r"(?:\s*\.[ \t]*[–—]|\s*[–—][ \t]+|\n\n(?:\[Table:|Sl\. No\.|\d{1,4}\b)[^\n]{0,100}?\.[ \t]*[–—])"
)
FORM = re.compile(
    r"(?i)\bFORM\s+NO\s*\.\s*(\d{1,3})\b[ \t]*(?:[^\[\n]{0,185}\n)?\s*\[\s*See\s+([^\]]+)\]"
)
FORM_REFERENCE = re.compile(r"(?i)\bForms?\s+(?:Nos?\s*\.\s*)?([1-9]\d{0,2})\b")
RULE_REFERENCE = re.compile(r"(?i)(?:^\s*(?:rules?\s+)?|\brules?\s+)([1-9]\d{0,2})\b")
ACT_REFERENCE = re.compile(
    r"(?i)\bsection\s+([0-9]{1,4}[a-z]{0,3})(?:\s*\([\da-z]+\))*\s+of\s+(?:the\s+)?"
    r"(Income[- ]tax Act|Information Technology Act),?\s+(1961|2000|2025)\b"
)


def ordered_headings(matches, count):
    headings = {}
    for match in matches:
        if int(match[1]) == len(headings) + 1:
            headings[int(match[1])] = match
    if len(headings) != count:
        raise ValueError(f"Recovered {len(headings)} of {count} expected headings")
    return headings


def scan(source, output):
    text = source.read_text(encoding="utf-8")
    rule_end = text.index("\nAPPENDIX I ")
    form_start = text.index("APPENDIX III", rule_end)
    rules = ordered_headings(RULE.finditer(text, 0, rule_end), 333)
    forms = ordered_headings(FORM.finditer(text, form_start), 190)
    breaks = [match.start() for match in re.finditer("\n", text)]

    def line(offset):
        return bisect_right(breaks, offset) + 1

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "rule-index.csv", ("rule", "line", "heading"),
              ((number, line(match.start()), match[2]) for number, match in rules.items()))
    write_csv(output / "form-index.csv", ("form", "line", "printed_authority"),
              ((number, line(match.start()), " ".join(match[2].split())) for number, match in forms.items()))

    citing_rules = defaultdict(set)
    for number, match in rules.items():
        end = rules[number + 1].start() if number < len(rules) else rule_end
        for reference in FORM_REFERENCE.finditer(text, match.start(), end):
            citing_rules[int(reference[1])].add(number)
    flags = []
    for number, match in forms.items():
        for literal in RULE_REFERENCE.findall(match[2]):
            rule = int(literal)
            if rule not in citing_rules[number]:
                flags.append((number, rule, rule in rules, " ".join(match[2].split()),
                              " ".join(str(key) for key in sorted(citing_rules[number]))))
    write_csv(output / "authority-candidates.csv",
              ("form", "rule_in_form", "rule_exists", "printed_authority", "literal_citing_rules"), sorted(set(flags)))

    rule_offsets = [match.start() for match in rules.values()]
    form_offsets = [match.start() for match in forms.values()]
    references = []
    for match in ACT_REFERENCE.finditer(text):
        if match.start() < rule_end:
            source_type, number = "rule", bisect_right(rule_offsets, match.start())
        elif match.start() >= form_offsets[0]:
            source_type, number = "form", bisect_right(form_offsets, match.start())
        else:
            source_type, number = "appendix", ""
        excerpt = " ".join(text[max(0, match.start() - 85):match.end() + 90].split())
        references.append((source_type, number, line(match.start()), *match.groups(), excerpt))
    write_csv(output / "act-references.csv",
              ("source_type", "number", "line", "cited_section", "cited_act", "cited_year", "context"), references)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("gazette_markdown", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    scan(args.gazette_markdown, args.output)
