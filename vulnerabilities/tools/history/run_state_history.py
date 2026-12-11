"""Run Global Law on original Maharashtra Act diffs, using reprint dates only as baselines."""
import collections
import csv
import json
import subprocess
import sys
from pathlib import Path

import duckdb
import pyarrow as pa
import pyarrow.parquet as pq

source = Path(sys.argv[1]).resolve()
work = Path(sys.argv[2]).resolve()
repo = work/'archives.git'
expected_tools = 'f2c98dd20ed447881b3e22f94c51c840faf89025'
assert subprocess.check_output(['git', '-C', str(source), 'rev-parse', 'HEAD'], text=True).strip() == expected_tools
sys.path[:0] = [str(source/'vulnerabilities/scripts'/d) for d in ['ingest','detectors']]
import common
common.CORPUS = work
common.INDEX = work/'state_index'
common.FINDINGS = work/'state_findings'
import extract, trailers, textscan, refscan, trailer_only, text_detectors, late_extension, ref_detectors


def git(*args):
    return subprocess.check_output(['git','--no-lazy-fetch','-C',str(repo),*args])

tip = '9ab432dfba9987a2322705c40e79b24e51599ad4'
url = 'https://github.com/lexifina/india-law.git'
fetching = '--fetch' in sys.argv[3:]

def fetch(oids, with_blobs=False):
    if not fetching:
        return
    oids = sorted(set(oids) - {''})
    if not with_blobs:
        known = subprocess.check_output(
            ['git', '--no-lazy-fetch', '-C', str(repo), 'cat-file', '--batch-check=%(objectname) %(objecttype)'],
            input='\n'.join(oids) + '\n', text=True,
        )
        oids = [row.split()[0] for row in known.splitlines() if row.endswith(' missing')]
    for i in range(0, len(oids), 150):
        git('fetch', '--quiet', '--refetch', '--no-tags', '--no-write-fetch-head',
            '--no-filter' if with_blobs else '--filter=tree:0', url, *oids[i:i + 150])

records = git('log', '--no-patch', '--no-notes', '--no-decorate', '--first-parent', '-918',
              '--format=%H%x09%T', tip).decode().splitlines()
ids, trees = zip(*(record.split('\t') for record in records))
assert ids[-1] == '7e5de42aeb2c6297140b590ba9a73de69815b365'
# Read the original parent/child subtree IDs without downloading unrelated courts.
for component in ['states', 'maharashtra', 'acts']:
    fetch(trees)
    children = {}
    for oid in set(trees) - {''}:
        entry = git('ls-tree', oid, '--', component).decode().split()
        children[oid] = entry[2] if entry else ''
    trees = [children.get(oid, '') for oid in trees]
fetch(trees, with_blobs=True)
rows = list(zip(ids, trees))
assert git('rev-parse',tip+':states/maharashtra/acts').decode().strip() == '7291f12e004c21611411a4ec6c4009b622cd7aea'
assert rows[0][0] == tip and len(rows) == 918 and rows[-1][1] == ''
assert git('rev-parse',tip+':states/maharashtra/acts').decode().strip() == rows[0][1]
empty = git('hash-object','-w','-t','tree','/dev/null').decode().strip()
c = dict(path='india/states/maharashtra/acts', repo='archives', sha=rows[0][1])
log = git('log','--no-notes','--no-decorate','--no-patch','--first-parent','-917','--format=%x1e%H%x1f%P%x1f%aI%x1f%cI%x1f%B',tip).decode()
index = common.INDEX
out = common.FINDINGS/'state'
out.mkdir(exist_ok=True, parents=True)
roots, commits, raw = [], [], []
for i, record in enumerate(log.split('\x1e')[1:]):
    sha, parent, author, committer, body = record.split('\x1f', 4)
    assert sha == rows[i][0] and parent == rows[i+1][0]
    after, before = rows[i][1], rows[i+1][1]
    if after == before:
        continue
    assert after
    changes = git('diff-tree','-r','-M','--raw','--no-abbrev','-z',before or empty,after)
    subject = body.splitlines()[0]
    raw.append(f'\x1e{sha}\x1f{parent}\x1f{author}\x1f{subject}\n'.encode() + changes)
    fields = collections.defaultdict(list)
    for line in body.splitlines():
        if m := trailers.TR.match(line.strip()): fields[m.group(1)].append(m.group(2).strip())
    kind = fields['Kind'][0]
    assert kind in {'act','consolidated snapshot'}, kind
    # The specific amending day is unknown for as-on reprints, including the
    # corpus's as-enacted entries which themselves say "last amended by".
    baseline = kind == 'consolidated snapshot' or bool(fields.get('Amended-By'))
    roots.append(dict(root=sha, corpus=c['path'], corpus_commit=sha, law=subject,
                      in_force=fields['In-force'][0], kind='baseline' if baseline else 'law', subject=subject))
    commits.append(dict(commit=sha, author_date=author, commit_date=committer, subject=subject,
                        corpus=c['path'], trailers=json.dumps(fields)))

# Feed the original commit IDs and real, path-limited git --raw diffs to the
# upstream parser. It normally requests an unrestricted log over every path.
extract.git = lambda *args, **kwargs: b''.join(raw)
print('state changes:', extract.corpus_changes(c), flush=True)
(index/'commits').mkdir(exist_ok=True)
pq.write_table(pa.Table.from_pylist(commits),index/'commits/archives.parquet')
pq.write_table(pa.Table.from_pylist(roots),index/'root.parquet')
print('state events:', collections.Counter(r['kind'] for r in roots), flush=True)
print('current-text date cutoff: 2026-12-08; final subtree:', c['sha'], flush=True)
print('state text:', textscan.one(c),flush=True)
print('state refs:', refscan.one(c),flush=True)
print('state file-refs:', refscan.one_fileact(c),flush=True)
sys.argv = ['detector','state']
trailer_only.main()
text_detectors.TODAY = '2026-12-08'
text_detectors.main()
ref_detectors.main()
late = late_extension.one(c)
(out/'late_extension.jsonl').write_text(''.join(json.dumps(r)+'\n' for r in late))
print('state late extensions:',len(late))
query = f"""select r.kind,left(ch.status,1),count(*),count(distinct path) from '{index}/changes/archives.parquet' ch
join '{index}/root.parquet' r on ch.commit = r.corpus_commit where {trailer_only.LAWFILE} group by all order by all"""
print('state file deltas:',duckdb.sql(query).fetchall())
ranked = pq.read_table(out/'ranked_dangling_ref.parquet').to_pylist()
with (out/'state_deleted_reference_candidates.csv').open('w', newline='') as fh:
    writer = csv.writer(fh, lineterminator='\n')
    writer.writerow(['citing_file', 'cited_section', 'former_target_file', 'last_recorded_date', 'removal_date', 'context'])
    for row in sorted(ranked, key=lambda r:(r['path'], r['ref'], r['target_path'])):
        writer.writerow([row['path'], row['ref'], row['target_path'], row['target_last_seen'], row['removed_on'], row['context']])
