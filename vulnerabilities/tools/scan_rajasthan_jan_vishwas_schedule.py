"""Compare each printed language of Rajasthan's 2025 ordinance and 2026 Act."""

import argparse
import csv
import re
import unicodedata
from difflib import SequenceMatcher
from pathlib import Path


PAGE = re.compile(r"^--- PDF (\d+) ---$", re.M)
IDENTIFIER = r"^(\d{1,2})\.\s+((?:19|20)\d{2})\s+(\d+)\s+"
ITEM = {
    "English": re.compile(IDENTIFIER + r"The (?:Rajasthan|Jaipur)\b", re.M),
    "Hindi": re.compile(IDENTIFIER + r"(?:राज\s*थान|जयपर|जयपुर)", re.M),
}
PAGE_MATERIAL = re.compile(r"^(?:--- PDF|Government Central Press)\b|राज-प|राज\s*पत्र")


def schedule(path, language):
    raw = unicodedata.normalize("NFKC", path.read_text(encoding="utf-8"))
    start, end = (raw.index("THE SCHEDULE"), len(raw)) if language == "English" else (
        0, raw.index("LAW (LEGISLATIVE DRAFTING) DEPARTMENT")
    )
    body = raw[start:end]
    items = list(ITEM[language].finditer(body))
    if [int(item[1]) for item in items] != list(range(1, 12)):
        raise ValueError(f"Expected all eleven schedule entries in {path}")
    rows = []
    for offset, item in enumerate(items):
        end = items[offset + 1].start() if offset + 1 < len(items) else len(body)
        page = list(PAGE.finditer(raw, 0, start + item.start()))[-1]
        text = body[item.start():end]
        text = "\n".join(line for line in text.splitlines() if not PAGE_MATERIAL.search(line))
        tokens = re.findall(r"[a-z0-9\u0900-\u097f]+", text.lower())
        rows.append((item.groups(), page[1], tokens))
    return rows


def compare(ordinance, act, output):
    output.mkdir(parents=True, exist_ok=True)
    with (output / "schedule-coverage.csv").open("w", encoding="utf-8", newline="") as coverage, (
        output / "schedule-token-differences.csv"
    ).open("w", encoding="utf-8", newline="") as differences:
        ledger = csv.writer(coverage, lineterminator="\n")
        changes = csv.writer(differences, lineterminator="\n")
        ledger.writerow(("language", "item", "act_year", "act_number", "ordinance_start_page", "act_start_page",
                         "ordinance_tokens", "act_tokens", "changed_spans"))
        changes.writerow(("language", "item", "operation", "ordinance_token_offset",
                          "ordinance_token_count", "act_token_offset", "act_token_count"))
        for language in ITEM:
            for old, new in zip(schedule(ordinance, language), schedule(act, language), strict=True):
                old_id, old_page, old_words = old
                new_id, new_page, new_words = new
                if old_id != new_id:
                    raise ValueError(f"Ordinance and Act identifiers differ: {old_id} and {new_id}")
                matcher = SequenceMatcher(None, old_words, new_words, autojunk=False)
                edits = [edit for edit in matcher.get_opcodes() if edit[0] != "equal"]
                ledger.writerow((language, *new_id, old_page, new_page, len(old_words), len(new_words), len(edits)))
                for operation, a, b, c, d in edits:
                    changes.writerow((language, new_id[0], operation, a, b - a, c, d - c))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("ordinance_text", type=Path, help="Paginated text of the PRS Gazette PDF")
    parser.add_argument("act_text", type=Path, help="Paginated text of the PRS Gazette PDF")
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    compare(args.ordinance_text, args.act_text, args.output)
