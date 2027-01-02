"""Compare each raw publication flag to literal dates in its pinned commencement clause."""
import csv, re, sys, hashlib, calendar, subprocess
import pyarrow.parquet as pq
from collections import Counter, defaultdict
from datetime import date
from pathlib import Path

texts, candidates, directory, hist, india = map(Path,sys.argv[1:])
docs = {r['source_commit']:r for r in csv.DictReader((directory/'dated-instruments.csv').open())}
# For a split Act, match its original section-1 blob against the pinned main
# tree before using the text. A title alone cannot establish version identity.
pin='758a0a03fcbecc8579e061fd4681f2662a2c9506'
flag_ids = {r['commit'] for r in csv.DictReader(candidates.open())}
for scope, parquet in [('central/acts','index/changes/central.parquet'), ('states/maharashtra/acts','state_index/changes/archives.parquet')]:
    by_hash = defaultdict(list)
    entries = subprocess.check_output(['git','--no-lazy-fetch','-C',str(india),'ls-tree','-r',f'{pin}:{scope}'],text=True)
    for entry in entries.splitlines():
        meta, path = entry.split('\t',1)
        if path.endswith('/sec-001.md'): by_hash[meta.split()[-1]].append(scope+'/'+path)
    seen = defaultdict(list)
    for row in pq.read_table(hist/parquet,columns=['commit','path','new_blob']).to_pylist():
        sha, blob = row['commit'], row['new_blob']
        if sha in flag_ids and sha not in docs and row['path'].endswith('/sec-001.md') and len(by_hash[blob]) == 1:
            seen[sha].append(dict(path=by_hash[blob][0],text_blob=blob))
    docs.update({k:v[0] for k,v in seen.items() if len(v)==1})
results=[]
for r in csv.DictReader(candidates.open()):
    doc=docs.get(r['commit']); decision='original enactment clause unavailable or unverified'; snippet=''; path=''
    if doc:
        path=doc['path']; raw=(texts/path).read_bytes()
        assert hashlib.sha1(f'blob {len(raw)}\0'.encode()+raw).hexdigest()==doc['text_blob']
        text=raw.decode()
        m=re.search(r'^# Section\s+1\b[^\n]*\n(.*?)(?:^# |\Z)',text,re.M|re.S)
        if not m: decision='section 1 not isolated'
        else:
            body=' '.join(m[1].split()); day=date.fromisoformat(r['in_force'])
            ordinal = rf'\b0?{day.day}(?:st|nd|rd|th)?(?:\s+day\s+of)?\s+{calendar.month_name[day.month]}[,\s]+{day.year}\b'
            explicit = re.compile(r'(?:deemed to have (?:come|been brought) into (?:force|operation)|deemed to (?:come into force|have effect))[^.;]{0,90}?'+ordinal,re.I).search(body)
            if explicit:
                decision='express deemed date matches'; snippet=body[max(0,explicit.start()-65):explicit.end()+70]
            elif re.search(r'\b(?:come into force|take effect) at once\b',body,re.I):
                decision='at-once clause; check assent and publication';snip=re.search(r'\b(?:come into force|take effect) at once\b',body,re.I);snippet=body[max(0,snip.start()-45):snip.end()+50]
            else: decision='clause needs review'
    results.append([r['corpus'],r['commit'],r['in_force'],r['made'],r['days'],decision,path,snippet])
with (directory/'date-clause-triage.csv').open('w',newline='') as f:
    w=csv.writer(f,lineterminator='\n');w.writerow(['corpus','commit','recorded_effective_day','publication','days','text_check','path','clause_context']);w.writerows(results)
print(Counter(r[5] for r in results))
