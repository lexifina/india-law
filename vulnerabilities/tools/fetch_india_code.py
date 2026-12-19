"""Cache public India Code catalogue pages for a legislative audit."""

import argparse
import gzip
import json
import time
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import urlencode
from urllib.request import Request, urlopen
from uuid import UUID


API = "https://indiacode.gov.in/server/api/discover/search/objects"
COLLECTIONS = {
    "acts": "69a0c1fb-7b22-4481-b16a-1dc59b5d02e6",
    "sections": "9a5b5f4a-4ccf-4cef-9820-0d33f8a6707f",
}
PAGE_SIZE = 100


def parse_page(raw):
    result = json.loads(raw)["_embedded"]["searchResult"]
    items = [entry["_embedded"]["indexableObject"] for entry in result.get("_embedded", {}).get("objects", [])]
    return result["page"], items


def request_json(url):
    request = Request(url, headers={"Accept": "application/json", "Accept-Encoding": "gzip"})
    for attempt in range(4):
        try:
            with urlopen(request, timeout=35) as response:
                raw = response.read()
                return gzip.decompress(raw) if response.headers.get("Content-Encoding") == "gzip" else raw
        except HTTPError as exc:
            if exc.code not in {429, 500, 502, 503, 504} or attempt == 3:
                raise
            retry = exc.headers.get("Retry-After", "")
            time.sleep(int(retry) if retry.isdecimal() else (2 ** (attempt + 1)))
        except (URLError, TimeoutError):
            if attempt == 3:
                raise
            time.sleep(2 ** (attempt + 1))


def request_page(scope, number, size=PAGE_SIZE):
    query = urlencode({"scope": scope, "size": size, "page": number})
    return request_json(f"{API}?{query}")


def cache_collection(output, scope, page_limit):
    output.mkdir(parents=True, exist_ok=True)
    totals = None
    seen = set()
    page = 0
    while totals is None or page < totals[0]:
        if page_limit is not None and page >= page_limit:
            break
        path = output / f"{page:05}.json.gz"
        cached = path.exists()
        raw = gzip.decompress(path.read_bytes()) if cached else request_page(scope, page)
        info, items = parse_page(raw)
        current = info["totalPages"], info["totalElements"]
        if totals is None:
            totals = current
        expected = min(PAGE_SIZE, max(0, current[1] - page * PAGE_SIZE))
        ids = {item["uuid"] for item in items}
        if (info["number"] != page or totals != current or len(items) != expected
                or len(ids) != len(items) or seen.intersection(ids)):
            raise ValueError(f"Catalogue changed or returned an incomplete page: {scope} page {page}")
        seen.update(ids)
        if not cached:
            staging = path.with_suffix(".partial")
            staging.write_bytes(gzip.compress(raw, mtime=0))
            staging.replace(path)
            time.sleep(1.25)
        page += 1
        if page % 10 == 0 or page == totals[0]:
            print(f"{scope}: {page}/{totals[0]} pages, {len(seen)} items", flush=True)
    assert totals is not None
    return {"collection": scope, "page_size": PAGE_SIZE, "pages_cached": page, "pages_reported": totals[0],
            "items_cached": len(seen), "items_reported": totals[1]}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="local cache and catalogue counts")
    parser.add_argument("--collection", action="append", help="acts, sections, or a collection UUID")
    parser.add_argument("--pages", type=int, help="maximum pages to cache per collection this run")
    args = parser.parse_args()
    if args.pages is not None and args.pages < 1:
        parser.error("--pages must be positive")
    for name in dict.fromkeys(args.collection or COLLECTIONS):
        scope = str(UUID(COLLECTIONS.get(name, name)))
        data = cache_collection(args.output / name, scope, args.pages)
        (args.output / name / "coverage.json").write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
        print(json.dumps(data), flush=True)


if __name__ == "__main__":
    main()
