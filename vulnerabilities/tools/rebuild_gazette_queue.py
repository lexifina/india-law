"""Rebuild a Gazette review queue by subtracting previously reviewed citations."""

import argparse
from collections import Counter
import csv
from pathlib import Path
from tempfile import NamedTemporaryFile


KEYS = {
    "first": ("source", "citation"),
    "later": ("source", "offset", "citation"),
}


def read(path):
    with path.open(encoding="utf-8", newline="") as stream:
        reader = csv.DictReader(stream)
        return reader.fieldnames, list(reader)


def key(row, fields):
    return tuple(row[field] for field in fields)


def rebuild(mode, authority_file, output, reviewed_files):
    if output.resolve() in {path.resolve() for path in (authority_file, *reviewed_files)}:
        raise ValueError("Use a separate output path for the remaining queue")
    fields = KEYS[mode]
    header, rows = read(authority_file)
    candidates = [row for row in rows if row["snapshot_result"] == "parent_outside_index"]
    inventory = Counter(key(row, fields) for row in candidates)

    reviewed = Counter()
    for path in reviewed_files:
        _, rows = read(path)
        reviewed.update(key(row, fields) for row in rows
                        if row.get("snapshot_result", "parent_outside_index") == "parent_outside_index")
    excess = reviewed - inventory
    if excess:
        example, count = next(iter(excess.items()))
        raise ValueError(f"Review ledger has {sum(excess.values())} unmatched citations, including {example} ({count})")

    stream = NamedTemporaryFile(mode="w", dir=output.parent, encoding="utf-8", newline="", delete=False)
    temporary = Path(stream.name)
    try:
        with stream:
            writer = csv.DictWriter(stream, fieldnames=header, lineterminator="\n")
            writer.writeheader()
            for row in candidates:
                citation = key(row, fields)
                if reviewed[citation]:
                    reviewed[citation] -= 1
                else:
                    writer.writerow(row)
        temporary.replace(output)
    finally:
        temporary.unlink(missing_ok=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=KEYS)
    parser.add_argument("authority_file", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("reviewed_files", nargs="+", type=Path)
    rebuild(**vars(parser.parse_args()))
