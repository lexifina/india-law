"""Index the Odisha Jan Vishwas schedules and compare the 2025 versions."""

import argparse
import csv
import re
import unicodedata
from difflib import SequenceMatcher
from pathlib import Path

from scan_rajasthan_jan_vishwas_schedule import PAGE


OLDER_ROW = re.compile(
    r"^(\d{1,2})\.\s+(\d{2,4})\s+(\d{1,4})\s+(?:The )?Odisha\b", re.M
)
NEWER_ROW = re.compile(r"^\((\d{1,2})\)\s+(\d{4})\s+(\d{1,3})\s+The Odisha\b", re.M)
PAGE_HEADER = re.compile(r"^--- PDF \d+ ---[ \t]*\n(?:[ \t]*\d+[ \t]*\n)?", re.M)
OLDER_TABLE_HEADER = re.compile(
    r"^Sl\.\s+No\.\s+Year Odisha\s+Short Title Amendments\s+Act\s+No\.\s+"
    r"\(1\) \(2\) \(3\) \(4\) \(5\)[ \t]*$", re.M
)


def schedule(document, label, raw, start, end, pattern, count):
    body = raw[start:end]
    items = list(pattern.finditer(body))
    if [int(item[1]) for item in items] != list(range(1, count + 1)):
        raise ValueError(f"Unexpected item sequence in {document}, schedule {label}")

    rows = []
    for offset, item in enumerate(items):
        stop = items[offset + 1].start() if offset + 1 < len(items) else len(body)
        page = list(PAGE.finditer(raw, 0, start + item.start()))[-1][1]
        ordinal, printed_year, printed_number = item.groups()
        year, number = (printed_year, printed_number) if len(printed_year) == 4 else (
            printed_number, printed_year
        )
        if len(year) != 4 or len(number) > 3:
            raise ValueError(f"Unexpected Act identifier in {document}, item {ordinal}")
        text = OLDER_TABLE_HEADER.sub("", PAGE_HEADER.sub("", body[item.start():stop]))
        text = re.sub(r"-\s*\n\s*", "-", text)
        tokens = re.findall(r"[a-z0-9]+", text.lower())
        rows.append((document, label, ordinal, printed_year, printed_number, year, number, page, tokens))
    return rows


def index(text_folder, output):
    sources = {}
    for name in ("ordinance-2025", "act-2025", "act-2026"):
        path = text_folder / f"odisha-jan-vishwas-{name}.txt"
        raw = unicodedata.normalize("NFKC", path.read_text(encoding="utf-8"))
        if name == "act-2026":
            first, second = raw.index("\nSCHEDULE I\n"), raw.index("\nSCHEDULE II\n")
            sources[name] = schedule(name, "I", raw, first, second, NEWER_ROW, 11)
            sources[name] += schedule(name, "II", raw, second, len(raw), NEWER_ROW, 5)
        else:
            start = raw.index("\nTHE SCHEDULE\n")
            sources[name] = schedule(name, "single", raw, start, len(raw), OLDER_ROW, 16)

    output.mkdir(parents=True, exist_ok=True)
    with (output / "schedule-coverage.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(("document", "schedule", "item", "printed_year", "printed_act_number",
                         "act_year", "act_number", "pdf_page"))
        for rows in sources.values():
            writer.writerows(row[:-1] for row in rows)

    with (output / "ordinance-act-token-spans.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(("item", "operation", "ordinance_token_offset", "ordinance_token_count",
                         "act_token_offset", "act_token_count"))
        for old, new in zip(sources["ordinance-2025"], sources["act-2025"], strict=True):
            if old[2:7] != new[2:7]:
                raise ValueError(f"Mismatched ordinance and Act identifiers at item {old[2]}")
            matcher = SequenceMatcher(None, old[-1], new[-1], autojunk=False)
            for operation, a, b, c, d in matcher.get_opcodes():
                if operation != "equal":
                    writer.writerow((old[2], operation, a, b - a, c, d - c))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("text_folder", type=Path, help="Paginated text of the three Gazette publications")
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    index(args.text_folder, args.output)
