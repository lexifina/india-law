"""Record the counts of direct Act and Section collections on India Code."""

import argparse
import csv
import gzip
import json
import time
from pathlib import Path

from fetch_india_code import parse_page, request_json, request_page


COMMUNITIES = "https://indiacode.gov.in/server/api/core/communities?size=50"


def cached(path, download):
    if path.exists():
        return gzip.decompress(path.read_bytes())
    raw = download()
    staging = path.with_suffix(".partial")
    staging.write_bytes(gzip.compress(raw, mtime=0))
    staging.replace(path)
    time.sleep(1.25)
    return raw


def listing(raw, field):
    data = json.loads(raw)
    items = data.get("_embedded", {}).get(field, [])
    if data["page"]["totalElements"] != len(items):
        raise ValueError(f"Expected the full {field} listing")
    return items


def inventory(cache):
    raw = cached(cache / "communities.json.gz", lambda: request_json(COMMUNITIES))
    for community in listing(raw, "communities"):
        name = community["name"]
        uuid = community["uuid"]
        url = community["_links"]["collections"]["href"] + "?size=100"
        collections_raw = cached(cache / f"{uuid}.json.gz", lambda: request_json(url))
        collections = {entry["name"].strip().lower(): entry["uuid"] for entry in listing(collections_raw, "collections")}
        for label in ("acts", "section"):
            scope = collections.get(label)
            if scope is None:
                yield name, label, "", "", "no direct collection"
                continue
            raw = cached(cache / f"{scope}.json.gz", lambda: request_page(scope, 0, size=1))
            page, _ = parse_page(raw)
            yield name, label, scope, page["totalElements"], "reported"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    cache = args.output / "cache"
    cache.mkdir(parents=True, exist_ok=True)
    with (args.output / "inventory.csv").open("w", newline="", encoding="utf-8") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(["jurisdiction", "collection", "collection_uuid", "records_reported", "status"])
        writer.writerows(inventory(cache))


if __name__ == "__main__":
    main()
