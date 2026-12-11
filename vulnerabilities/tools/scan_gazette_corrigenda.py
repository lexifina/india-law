"""Inventory English corrigendum signals in the pinned Gazette and regulator trees."""

import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import re

from scan_cross_act import write_csv
from scan_gazette_extensions import CHANGE, NEW_QUOTE, OLD_QUOTE, TARGET_HINT, TOKENS
from scan_snapshot import PUBLISHED, text_and_metadata


TREES = ("central/gazette", "states/*/gazette", "union-territories/*/gazette", "regulators")
TITLE = re.compile(r'^title:\s*"?(.*?)"?$', re.M)
OFFICIAL = re.compile(r'^official_text:\s*"?(.*?)"?$', re.M)
CORRIGENDUM = re.compile(r"\bcorrigend(?:um|a)\b", re.I)
BODY_HEADING = re.compile(r"^[ \t]*(?:#{1,6}[ \t]+)?corrigend(?:um|a)\b", re.I | re.M)
INLINE_HEADING = re.compile(r"\bCORRIGEND(?:UM|A)[ \t]+(?:New Delhi|[A-Z][a-z]+, the)\b")
FOR_READ = re.compile(rf"\bfor\s+{TOKENS}{OLD_QUOTE}\s*[,;]?\s*read\s+{NEW_QUOTE}", re.I)


def field(pattern, header):
    match = pattern.search(header)
    return match[1].strip() if match else ""


def scan(root, output):
    coverage, results = Counter(), Counter()
    rows = []
    for pattern in TREES:
        for directory in sorted(root.glob(pattern)):
            for path in sorted(directory.rglob("*.md")):
                relative = path.relative_to(root)
                collection = "/".join(relative.parts[:2])
                coverage[collection] += 1
                raw = path.read_bytes()
                body, header = text_and_metadata(raw.decode("utf-8"))
                title = field(TITLE, header)
                in_title = bool(CORRIGENDUM.search(title))
                heading = BODY_HEADING.search(body) or INLINE_HEADING.search(body)
                if not in_title and not heading:
                    continue
                results[collection] += 1
                start = heading.start() if heading else 0
                excerpt = " ".join(body[start:start + 1000].split())
                target_hints = dict.fromkeys(match[0] for match in TARGET_HINT.finditer(excerpt))
                flat = " ".join(body.split())
                rows.append((
                    relative.as_posix(), title, field(PUBLISHED, header), field(OFFICIAL, header),
                    "title_and_heading" if in_title and heading else "title" if in_title else "heading",
                    len(FOR_READ.findall(flat)), len(CHANGE.findall(flat)), " | ".join(target_hints),
                    hashlib.sha256(raw).hexdigest(),
                ))
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "corrigendum-candidates.csv", ("source", "title", "published", "official_text",
              "signal", "quoted_for_read_pairs", "quoted_substitution_pairs", "near_heading_references",
              "markdown_sha256"), rows)
    write_csv(output / "corrigendum-corpus-coverage.csv", ("collection", "records_screened", "candidate_records"),
              ((name, total, results[name]) for name, total in sorted(coverage.items())))
    print(json.dumps({"records_screened": coverage.total(), "candidate_records": len(rows),
                      "collections_with_candidates": len(results)}, sort_keys=True))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("root", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
