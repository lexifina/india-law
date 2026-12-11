"""Run the pinned Global Law history checks on India's archived enactments.

Arguments: GLOBAL_LAW_CHECKOUT WORK. WORK contains central.git (full central
archive), archives.git (metadata windows), corrections.git (original messages),
and date-corrections.json from pinned India main.
Requires git, duckdb and pyarrow. Outputs stay under WORK.
"""
import collections
import csv
import json
import subprocess
import sys
from pathlib import Path

import duckdb
import pyarrow as pa
import pyarrow.parquet as pq

GLOBAL = Path(sys.argv[1]).resolve()
WORK = Path(sys.argv[2]).resolve()
BASE = '0e58c76895bbc7044e5e0e957ff0032a38327c6e'
ARCHIVES = {
    'central-ocr': 'f183586809b91005401094143bdbb53d8e955f3f',
    'goa': '656e507a9d9e9a7abab11d75a7551572250cbf0a',
    'maharashtra': '9ab432dfba9987a2322705c40e79b24e51599ad4',
}

def git(repo, *args):
    return subprocess.check_output(['git', '--no-lazy-fetch', '-C', str(repo), *args], text=True).rstrip("\n")

assert git(GLOBAL, 'rev-parse', 'HEAD') == 'f2c98dd20ed447881b3e22f94c51c840faf89025'
assert git(WORK/'central.git', 'rev-list', '--count', BASE) == '414'
assert git(WORK, 'hash-object', 'date-corrections.json') == '17336c669338e5f1e8c5ef13b19ffe53505cc450'
scripts = GLOBAL/'vulnerabilities/scripts'
sys.path[:0] = [str(scripts/'ingest'), str(scripts/'detectors')]
import common
common.CORPUS = WORK
common.INDEX = WORK/'index'
common.FINDINGS = WORK/'findings'
import extract, trailers, textscan, refscan, trailer_only, text_detectors, late_extension, ref_detectors

idx = common.INDEX
out = common.FINDINGS/'india'
out.mkdir(exist_ok=True, parents=True)
c = {'repo': 'central', 'sha': BASE, 'path': 'india/national/acts'}
print('central diffs:', extract.corpus_changes(c), flush=True)
print('central commits:', trailers.one(c), flush=True)
central = pq.read_table(idx/'commits/central.parquet').to_pylist()
corrections = {}
for entry in json.loads((WORK/'date-corrections.json').read_text())['corrections']:
    args = ['log', '-1', '--no-notes', '--no-decorate', '--no-patch', '--format=%B']
    public_message = git(WORK/'corrections.git', *args, entry['misdated'])
    corrections[public_message] = entry['in_force']
correction_subjects = {msg.split('\n', 1)[0] for msg in corrections}
corrected = set()
LEGISLATIVE = {'act', 'amending act', 'ordinance', 'law', 'decree'}

def root_row(event, corpus):
    t = {k:v[0] for k,v in json.loads(event['trailers']).items()}
    kind = t.get('Kind')
    if kind not in LEGISLATIVE | {'publisher'}:
        return None
    sha = event['commit']
    effective_date = t['In-force']
    if event['subject'] in correction_subjects:
        repo = WORK/('central.git' if event.get('archive') is None else 'archives.git')
        original = git(repo, 'log', '-1', '--no-notes', '--no-decorate', '--no-patch', '--format=%B', sha)
        if original in corrections:
            effective_date = corrections[original]
            corrected.add(sha)
    return dict(root=sha, corpus=corpus, corpus_commit=sha, law=t.get('Law') or event['subject'],
                in_force=effective_date, kind='baseline' if kind=='publisher' else 'law', subject=event['subject'])

roots = [r for event in central if (r := root_row(event, c['path']))]
pq.write_table(pa.Table.from_pylist(roots), idx/'root.parquet')
text_detectors.TODAY = '2026-12-08'
print('text index:', textscan.one(c), flush=True)
print('section reference index:', refscan.one(c), flush=True)
print('single-file reference index:', refscan.one_fileact(c), flush=True)
sys.argv = ['detector', 'india']
trailer_only.main()
text_detectors.main()
ref_detectors.main()
late = late_extension.one(c)
(out/'late_extension.jsonl').write_text(''.join(json.dumps(r)+'\n' for r in late))
print('late_extension', len(late), flush=True)

# Each other archive contains a contiguous batch of legislative records followed
# by unrelated material. Read its immutable commit metadata up to that boundary.
events = list(central)
for name, tip in ARCHIVES.items():
    log = git(WORK/'archives.git', 'log', '--first-parent', '--no-notes','--no-decorate','--no-patch','-1100','--format=%x1e%H%x1f%B',tip)
    examined = 0
    for rec in log.split('\x1e')[1:]:
        sha, body = rec.split('\x1f',1)
        multi = collections.defaultdict(list)
        for line in body.splitlines():
            if match := trailers.TR.match(line.strip()):
                multi[match[1]].append(match[2].strip()[:2000])
        kind = multi.get('Kind', [None])[0]
        if kind not in LEGISLATIVE | {'consolidated snapshot'}:
            break
        examined += 1
        event = dict(commit=sha, subject=body.splitlines()[0], trailers=json.dumps(multi), archive=name)
        corpus = 'india/national/acts' if name == 'central-ocr' else 'india/states/'+name
        event['corpus'] = corpus
        if r := root_row(event, corpus):
            roots.append(r)
            events.append(event)
    else:
        raise RuntimeError(f'{name}: release boundary not encountered')
    print('release window:', name, examined, 'next excluded:', sha, flush=True)

assert len({r['corpus_commit'] for r in roots}) == len(roots)
assert len(corrected) == len(corrections) == 11
root = pa.Table.from_pylist(roots)
commits = pa.Table.from_pylist([{k:r[k] for k in ('commit','subject','trailers','corpus')} for r in events])
con = duckdb.connect()
con.register('root', root)
con.register('commits', commits)
q = trailer_only.SQL['retroactive_date']
flags = con.sql(q).to_arrow_table()
pq.write_table(flags, out/'all_retroactive_date.parquet')
by_subject = {(r['corpus'],r['subject']):r['corpus_commit'] for r in roots}
with (out/'date_candidates.csv').open('w',newline='') as fh:
    writer = csv.writer(fh, lineterminator='\n')
    writer.writerow(['corpus','commit','title','in_force','made','made_field','days','source','in_force_evidence'])
    for r in sorted(flags.to_pylist(), key=lambda r:(r['corpus'],-r['back_days'],r['law'])):
        assert r['commits'] == 1
        t = json.loads(r['trailers'])
        writer.writerow([
            r['corpus'], by_subject[(r['corpus'], r['subject'])], r['subject'], r['in_force'],
            r['made'], r['made_field'], r['back_days'], t.get('Official-Text', t.get('Source', ['']))[0],
            t.get('In-force-evidence', [''])[0],
        ])
print('All date flags:', len(flags), 'metadata events:', len(roots), 'corrected events:', len(corrected))
# Eligibility uses the same date fields, precedence, and YYYY-MM-DD extraction as upstream.
made_fields = ['Published', 'Enacted', 'Adopted', 'Signed', 'Issued']
made_dates = [
    rf"try_cast(regexp_extract(json_extract_string(trailers, '$.{field}[0]'), '\d{{4}}-\d{{2}}-\d{{2}}') as date)"
    for field in made_fields
]
rows = con.sql(f"""
    with dated as (
        select r.corpus, try_cast(r.in_force as date) as effective,
               coalesce({', '.join(made_dates)}) as comparison_date
        from root r join commits c on c.commit=r.corpus_commit where kind='law'
    )
    select corpus, count(*) as recorded,
           count(*) filter (where comparison_date is not null and effective is not null) as eligible,
           min(effective) filter (where comparison_date is not null) as first_eligible,
           max(effective) filter (where comparison_date is not null) as last_eligible
    from dated group by corpus order by corpus
""").fetchall()
for row in rows:
    print('date coverage:', row)
print('flags by jurisdiction:', collections.Counter(row['corpus'] for row in flags.to_pylist()))
