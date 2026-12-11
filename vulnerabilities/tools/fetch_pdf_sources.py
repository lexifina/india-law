import argparse
import csv
import hashlib
import threading
import time
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import urlsplit
from urllib.request import Request, urlopen


pace = threading.Lock()
last_start = 0.0
MAX_BYTES = 50 * 1024 * 1024


def download(url, path):
    global last_start
    if path.is_file():
        return 'downloaded'
    for attempt in range(2):
        with pace:
            time.sleep(max(0.0, last_start + 0.65 - time.monotonic()))
            last_start = time.monotonic()
        try:
            request = Request(url, headers={'Accept': 'application/pdf,*/*;q=0.5'})
            with urlopen(request, timeout=24) as response:
                data = response.read(MAX_BYTES + 1)
            if len(data) > MAX_BYTES:
                return 'over_size_limit'
            if b'%PDF-' not in data[:1024]:
                return 'not_pdf'
            staged = path.with_suffix('.partial')
            staged.write_bytes(data)
            staged.replace(path)
            return 'downloaded'
        except HTTPError as exc:
            if attempt == 1 or (exc.code < 500 and exc.code != 429):
                return f'http_{exc.code}'
            time.sleep(8 if exc.code == 429 else 2)
        except (TimeoutError, URLError):
            if attempt == 1:
                return 'network_error'
            time.sleep(2)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('catalogue', type=Path)
    parser.add_argument('output', type=Path)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    with args.catalogue.open(newline='', encoding='utf-8') as stream:
        entries = {row['pdf_url']: row for row in csv.DictReader(stream) if row['pdf_url']}
    if any(urlsplit(url).scheme != 'https' for url in entries):
        parser.error('the PDF manifest must use HTTPS URLs')
    fields = ['source_id', 'jurisdiction', 'title', 'catalogue_kind', 'year', 'pdf_url', 'catalogue', 'download_status', 'sha256']
    rows = []
    with ThreadPoolExecutor(max_workers=3) as pool:
        jobs = {}
        for url, row in sorted(entries.items(), key=lambda item: (item[1]['year'], item[1]['title']), reverse=True):
            key = hashlib.sha256(url.encode()).hexdigest()[:16]
            path = args.output / f'{key}.pdf'
            jobs[pool.submit(download, url, path)] = (path, row)
        for job in as_completed(jobs):
            status = job.result()
            path, row = jobs[job]
            digest = hashlib.sha256(path.read_bytes()).hexdigest() if status == 'downloaded' else ''
            rows.append(dict(row, source_id=path.stem, download_status=status, sha256=digest))
            if len(rows) % 25 == 0 or len(rows) == len(jobs):
                print(f'{len(rows)}/{len(jobs)} sources checked', flush=True)
    with (args.output / 'sources.csv').open('w', newline='', encoding='utf-8') as stream:
        writer = csv.DictWriter(stream, fieldnames=fields, extrasaction='ignore', lineterminator='\n')
        writer.writeheader()
        writer.writerows(sorted(rows, key=lambda row: row['source_id']))


if __name__ == '__main__':
    main()
