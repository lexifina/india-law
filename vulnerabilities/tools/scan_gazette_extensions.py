"""Find amending instruments published after the earlier date they replace."""

import argparse
import csv
import datetime as dt
import json
import re
import sys
from collections import Counter
from pathlib import Path

from scan_snapshot import INDIAN_DATE, PUBLISHED, dataset, text_and_metadata, valid_date


TOKENS = r"(?:(?:the|words?|figures?|brackets?|letters?|and|dates?)(?:\s+|,\s*)){0,12}"
OLD_QUOTE = r'''["“‘―](?P<old>[^"“”‘’―‖]{1,280})["”’‖]'''
NEW_QUOTE = r'''["“‘―](?P<new>[^"“”‘’―‖]{1,280})["”’‖]'''
CHANGE = re.compile(rf"\bfor\s+{TOKENS}{OLD_QUOTE}\s*,?\s*{TOKENS}{NEW_QUOTE}\s+shall\s+be\s+substituted\b", re.I)
ISO = re.compile(r"\b(?:19|20)\d{2}-\d\d-\d\d\b")
DMY = re.compile(r"\b(\d{1,2})[./-](\d{1,2})[./-]((?:19|20)\d{2})\b")
EXPIRY = re.compile(r"\b(?:up to|until|till|expires?|expiry|ending on|cease\w* to)\b", re.I)
RETROACTIVE = re.compile(r"\b(?:deem\w* to have|retrospectiv\w*)\b", re.I)
TARGET_HINT = re.compile(
    r"\b(?:S\.\s*O\.|G\.\s*S\.\s*R\.)\s*\d{1,5}\s*\(\s*[Ee]\s*\)"
    r"|\b\d{1,3}/\d{4}[-– ]+(?:Customs|Central Tax|Integrated Tax|Union Territory Tax)(?:\s*\(ADD\))?",
    re.I,
)
MONTHS = {month: number for number, month in enumerate(
    "january february march april may june july august september october november december".split(), 1)}


def dates(text):
    found = {valid_date(m[0]) for m in ISO.finditer(text)}
    found.update(valid_date(f"{y}-{int(m):02}-{int(d):02}") for d, m, y in DMY.findall(text))
    found.update(valid_date(f"{y}-{MONTHS[m.lower()]:02}-{int(d):02}") for d, m, y in INDIAN_DATE.findall(text))
    return found - {None}


def date_changes(text):
    body = " ".join(text.split())
    for match in CHANGE.finditer(body):
        before = dates(match["old"])
        after = dates(match["new"])
        if len(before) != 1 or len(after) != 1:
            continue
        old, new = next(iter(before)), next(iter(after))
        if old < new:
            context = body[max(match.start() - 100, 0):match.end() + 75]
            previous = body[max(match.start() - 1500, 0):match.start()]
            hints = [hint[0] for hint in TARGET_HINT.finditer(previous)]
            yield old, new, bool(EXPIRY.search(match["old"])), hints[-1] if hints else "", context


def scan(root, through, writer):
    counts = Counter()
    by_dataset = Counter()
    patterns = ("central/gazette/**/*.md", "states/*/gazette/**/*.md", "union-territories/*/gazette/**/*.md",
                "regulators/**/*.md")
    for pattern in patterns:
        for path in sorted(root.glob(pattern)):
            counts["files"] += 1
            rel = path.relative_to(root)
            by_dataset[dataset(rel)] += 1
            text, meta = text_and_metadata(path.read_text(encoding="utf-8"))
            match = PUBLISHED.search(meta)
            published = valid_date(match[1]) if match else None
            if not published or published > through:
                continue
            counts["files_with_publication_date"] += 1
            for old, new, expiry, hint, context in date_changes(text):
                counts["later_date_substitutions"] += 1
                if old >= published:
                    continue
                counts["published_after_earlier_date"] += 1
                counts["explicit_expiry_cue"] += expiry
                counts["named_instrument_hint"] += bool(hint)
                writer.writerow([rel.as_posix(), published, old, new, (published - old).days,
                                 expiry, hint, bool(RETROACTIVE.search(text)), context])
    return {"as_of": str(through), "coverage": by_dataset, "observations": counts}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("snapshot", type=Path)
    parser.add_argument("--as-of", type=dt.date.fromisoformat, required=True)
    args = parser.parse_args()
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(["path", "published", "earlier_date", "replacement_date", "days_after_earlier_date", "expiry_cue",
                     "preceding_instrument_hint", "retroactivity_word_in_text", "excerpt"])
    print(json.dumps(scan(args.snapshot, args.as_of, writer), sort_keys=True), file=sys.stderr)


if __name__ == "__main__":
    main()
