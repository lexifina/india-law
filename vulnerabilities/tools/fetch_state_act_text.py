"""Mirror publisher-extracted text and record its original PDF in India Code."""

import argparse
import csv
import gzip
import hashlib
import json
import re
from concurrent.futures import ThreadPoolExecutor
from http.client import IncompleteRead
from pathlib import Path
from threading import Lock
from time import monotonic, sleep
from urllib.error import HTTPError, URLError
from urllib.parse import urlencode, urlparse
from urllib.request import Request, urlopen
from uuid import UUID

from fetch_india_code import parse_page


API = 'https://indiacode.gov.in/server/api/'
COLLECTIONS = {
    'assam': 'fd57fc24-15ff-463b-815d-42aaef0ebfbb',
    'odisha': 'e90d7d35-bc7b-4919-bcfc-a5c598e70333',
    'karnataka': '960261cd-2b69-4ed0-916f-c52423f1253d',
    'himachal-pradesh': 'f086eea6-73be-425f-a857-ee690fdd7cdb',
}
FIELDS = ('source_id', 'jurisdiction', 'title', 'year', 'act_number', 'item_uuid', 'pdf_url', 'text_url', 'download_status', 'sha256')
NETWORK_ERRORS = (URLError, TimeoutError, ConnectionError, IncompleteRead)
request_lock = Lock()
next_request = 0.0


def metadata(item, key):
    values = item.get('metadata', {}).get(key, [])
    return values[0]['value'] if values else ''


def collection_pair(value):
    state, separator, scope = value.partition('=')
    if separator and re.fullmatch(r'[a-z]+(?:-[a-z]+)*', state):
        try:
            return state, str(UUID(scope))
        except ValueError:
            pass
    raise argparse.ArgumentTypeError('expected a jurisdiction slug and collection UUID as slug=uuid')


def catalogue_entries(catalogues, collections):
    for state, scope in collections.items():
        root = catalogues / scope
        coverage = json.loads((root / 'coverage.json').read_text())
        found = set()
        for page in range(coverage['pages_reported']):
            _, items = parse_page(gzip.decompress((root / f'{page:05}.json.gz').read_bytes()))
            for item in items:
                uuid = str(UUID(item['uuid']))
                if uuid in found:
                    raise ValueError(f'Duplicate item in {state}: {uuid}')
                found.add(uuid)
                yield {
                    'source_id': hashlib.sha256(uuid.encode()).hexdigest()[:16],
                    'jurisdiction': state,
                    'title': metadata(item, 'dc.title'),
                    'year': metadata(item, 'dc.date.act_year'),
                    'act_number': metadata(item, 'dc.identifier.act_number'),
                    'item_uuid': uuid,
                }
        if len(found) != coverage['items_reported']:
            raise ValueError(f'Incomplete catalogue: {state}')


def cache_text(path, payload):
    staging = path.with_suffix('.partial')
    staging.write_bytes(payload)
    staging.replace(path)


def fetch(url):
    global next_request
    endpoint = urlparse(url)
    if endpoint.scheme != 'https' or endpoint.netloc != 'indiacode.gov.in' or not endpoint.path.startswith('/server/api/'):
        raise ValueError(f'Unexpected source URL: {url}')
    for attempt in range(3):
        with request_lock:
            sleep(max(0, next_request - monotonic()))
            next_request = monotonic() + 0.45
        try:
            request = Request(url, headers={'Accept-Encoding': 'gzip'})
            with urlopen(request, timeout=30) as response:
                body = response.read(9_000_001)
                compressed = response.headers.get('Content-Encoding') == 'gzip'
            if len(body) > 9_000_000:
                raise ValueError('Oversized metadata or text response')
            return gzip.decompress(body) if compressed else body
        except HTTPError as exc:
            if attempt == 2 or exc.code not in (429, 500, 502, 503, 504):
                raise
            sleep(12 if exc.code == 429 else 2 ** attempt)
        except NETWORK_ERRORS:
            if attempt == 2:
                raise
            sleep(2 ** attempt)


def embedded(payload, relation):
    value = payload.get('_embedded', {}).get(relation, [])
    return value.get('_embedded', {}).get(relation, []) if isinstance(value, dict) else value


def inspect(entry, output):
    work = output / 'records' / f"{entry['source_id']}.json"
    text_path = output / 'text' / f"{entry['source_id']}.txt"
    if work.is_file():
        previous = json.loads(work.read_text(encoding='utf-8'))
        status = previous['download_status']
        if status == 'downloaded':
            if text_path.is_file() and hashlib.sha256(text_path.read_bytes()).hexdigest() == previous['sha256']:
                return previous
        elif status in ('unusable_text', 'pdf_without_publisher_text', 'no_original_pdf'):
            return previous
    row = dict(entry, pdf_url='', text_url='', download_status='', sha256='')
    try:
        item_url = API + f"core/items/{entry['item_uuid']}?" + urlencode({'embed': 'bundles/bitstreams'})
        bundles = embedded(json.loads(fetch(item_url)), 'bundles')
        grouped = {b['name']: embedded(b, 'bitstreams') for b in bundles}
        originals = [b for b in grouped.get('ORIGINAL', []) if b['name'].lower().endswith('.pdf')]
        matchable = {b['name'].casefold(): b for b in grouped.get('TEXT', []) if b['name'].lower().endswith('.txt')}
        if originals:
            # Prefer a PDF accompanied by the publisher's searchable text. Keep the selected file explicit.
            pdf = next((b for b in originals if b['name'].casefold()+'.txt' in matchable), originals[0])
            row['pdf_url'] = pdf['_links']['content']['href']
            text = matchable.get(pdf['name'].casefold()+'.txt')
            if text:
                row['text_url'] = text['_links']['content']['href']
                payload = fetch(row['text_url'])
                if not payload.strip() or b'\x00' in payload[:256] or payload.lstrip().lower().startswith((b'<!doctype', b'<html')):
                    row['download_status'] = 'unusable_text'
                else:
                    cache_text(text_path, payload)
                    row.update(download_status='downloaded', sha256=hashlib.sha256(payload).hexdigest())
            else:
                row['download_status'] = 'pdf_without_publisher_text'
        else:
            row['download_status'] = 'no_original_pdf'
    except HTTPError as exc:
        row['download_status'] = f'http_{exc.code}'
    except NETWORK_ERRORS:
        row['download_status'] = 'network_error'
    except (ValueError, KeyError) as exc:
        row['download_status'] = 'invalid_response'
        print(f"{entry['item_uuid']} {exc}", flush=True)
    staging = work.with_suffix('.partial')
    staging.write_text(json.dumps(row, ensure_ascii=False) + '\n', encoding='utf-8')
    staging.replace(work)
    return row


def replay(row, output):
    if row['download_status'] != 'downloaded':
        return row
    code = hashlib.sha256(str(UUID(row['item_uuid'])).encode()).hexdigest()[:16]
    if code != row['source_id']:
        raise ValueError(f"Source ID differs from the catalogue UUID: {row['source_id']}")
    path = output / 'text' / f'{code}.txt'
    if path.is_file() and hashlib.sha256(path.read_bytes()).hexdigest() == row['sha256']:
        return row
    payload = fetch(row['text_url'])
    if hashlib.sha256(payload).hexdigest() != row['sha256']:
        raise ValueError(f'Publisher text no longer matches its archived hash: {code}')
    cache_text(path, payload)
    return row


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('output', type=Path)
    source = parser.add_mutually_exclusive_group(required=True)
    source.add_argument('--catalogues', type=Path, help='cached collections from fetch_india_code.py')
    source.add_argument('--manifest', type=Path, help='replay selected text bitstreams by hash')
    parser.add_argument('--collection', action='append', type=collection_pair, metavar='SLUG=UUID',
                        help='select a cached collection instead of the four default state collections')
    args = parser.parse_args()
    if args.collection and not args.catalogues:
        parser.error('--collection requires --catalogues')
    for name in ('text', 'records'):
        (args.output / name).mkdir(exist_ok=True, parents=True)
    if args.manifest:
        with args.manifest.open(encoding='utf-8', newline='') as stream:
            entries = list(csv.DictReader(stream))
        operation = replay
    else:
        collections = dict(args.collection) if args.collection else COLLECTIONS
        if args.collection and (len(collections) != len(args.collection) or len(set(collections.values())) != len(collections)):
            parser.error('jurisdiction slugs and collection UUIDs must be unique')
        entries = sorted(catalogue_entries(args.catalogues, collections),
                         key=lambda r: (r['year'], r['item_uuid']), reverse=True)
        operation = inspect
    if len({r['source_id'] for r in entries}) != len(entries):
        raise ValueError('Source IDs must be unique')
    manifest = args.output / 'sources.csv'
    staging = manifest.with_suffix('.partial')
    with ThreadPoolExecutor(max_workers=6) as executor:
        with staging.open('w', newline='', encoding='utf-8') as stream:
            writer = csv.DictWriter(stream, fieldnames=FIELDS, lineterminator='\n')
            writer.writeheader()
            for i, row in enumerate(executor.map(lambda e: operation(e, args.output), entries), 1):
                writer.writerow(row)
                if i % 100 == 0 or i == len(entries):
                    stream.flush()
                    print(f'{i}/{len(entries)} item records checked', flush=True)
    staging.replace(manifest)


if __name__ == '__main__':
    main()
