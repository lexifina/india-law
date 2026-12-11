"""Screen enacted amendment/ordinance files for shared principal Act, section and day.

Usage: python same_day_targets.py FULL_TEXT_TREE HISTORY_WORK INDIA_GIT OUTPUT_DIR
The first two arguments are the input directories used for the expanded India audit.
"""
import collections
import csv
import hashlib
import itertools
import json
import re
import subprocess
import sys
from pathlib import Path

text_tree, hist, india, out = map(Path, sys.argv[1:])
pin='758a0a03fcbecc8579e061fd4681f2662a2c9506'
archives = [
    ('central','central.git','0e58c76895bbc7044e5e0e957ff0032a38327c6e',414),
    ('central','archives.git','f183586809b91005401094143bdbb53d8e955f3f',58),
    ('states/goa','archives.git','656e507a9d9e9a7abab11d75a7551572250cbf0a',8),
    ('states/maharashtra','archives.git','9ab432dfba9987a2322705c40e79b24e51599ad4',917),
]

def git(repo,*args):
    return subprocess.check_output(['git','--no-lazy-fetch','-C',str(repo),*args],text=True)

def msg(repo,sha):
    return git(repo,'log','-1','--no-notes','--no-decorate','--no-patch','--format=%B',sha).strip()

corrections = {msg(hist/'corrections.git',r['misdated']):r['in_force'] for r in json.loads((hist/'date-corrections.json').read_text())['corrections']}
archive_index = collections.defaultdict(list)
for scope,repo,tip,n in archives:
    raw=git(hist/repo,'log','--no-notes','--no-decorate','--no-patch','--first-parent',f'-{n}','--format=%x1e%H%x1f%B',tip)
    for rec in raw.split('\x1e')[1:]:
        sha,body=rec.split('\x1f',1)
        tags=dict(re.findall(r'^([A-Za-z-]+): (.+)$',body,re.M))
        kind = tags.get('Kind','')
        if kind not in {'amending act','ordinance'}: continue
        number=tags.get('Act-No') or tags.get('Ordinance-No','')
        ident=re.fullmatch(r'(\d+) of (\d{4})',number)
        if ident:
            archive_index[scope,kind,int(ident[1]),int(ident[2])].append((sha,corrections.get(body.strip(),tags.get('In-force','')),body.splitlines()[0]))

# Restrict inference to explicit, single-principal long titles, and to numbered
# headings in the amending instrument. An independently named Act is excluded.
long_title = re.compile(r'\bAn (?:Act|Ordinance) (?:further )?to amend (?:the )?([^\n.]{4,230}? Act,?\s*\d{4})(?=[ .;,:\n])',re.I)
heading = re.compile(r'^# Section\s+([\dA-Z-]+)\.?\s+(?:Amendment|Omission|Deletion|Substitution|Repeal) of (?:the )?section\s+(\d+[A-Za-z]*(?:-[A-Za-z0-9]+)*)\b',re.I|re.M)
multi = re.compile(r'\b(?:Act,?\s+\d{4}\s*,?\s*(?:and|or)|Acts\b)',re.I)
rows=[]; instrument_paths={}; counts=collections.Counter(); covered=collections.Counter()
for scope in sorted({a[0] for a in archives}):
    for folder,kind in [('amending-acts','amending act'),('ordinances','ordinance')]:
        subtree=scope+'/'+folder
        entries=git(india,'ls-tree','-r',f'{pin}:{subtree}')
        for entry in entries.splitlines():
            header,p=entry.split('\t'); path=Path(subtree)/p
            if not re.match(r'\d{4}/\d+',p) or not p.endswith('.md'): continue
            raw=(text_tree/path).read_bytes()
            assert hashlib.sha1(f'blob {len(raw)}\0'.encode()+raw).hexdigest()==header.split()[-1],path
            counts['checked_files']+=1
            numbers=re.match(r'(\d{4})/(\d+)',p)
            candidates=archive_index.get((scope,kind,int(numbers[2]),int(numbers[1])),[])
            if len(candidates)!=1:continue
            sha,day,_=candidates[0]
            if not re.fullmatch(r'\d{4}-\d{2}-\d{2}',day):continue
            counts['uniquely_dated']+=1
            instrument_paths[sha]=(str(path),header.split()[-1])
            text=raw.decode(); preamble=text.split('# Section',1)[0]
            m=long_title.search(preamble)
            if not m:continue
            sent=preamble[m.start():].split('.',1)[0].split('\n\n',1)[0]
            if multi.search(sent):continue
            parent=' '.join(m[1].lower().replace(',','').split())
            found=set((h[1],h[2].upper()) for h in heading.finditer(text))
            if not found:continue
            covered[scope]+=1
            for provision,target in sorted(found):rows.append((scope,day,parent,target,str(path),provision,sha))

fields=['jurisdiction','recorded_effective_day','named_principal_act','target_section','instrument_path','amending_section','source_commit']
rows.sort(); out.mkdir(parents=True,exist_ok=True)
with (out/'amendment-targets.csv').open('w',newline='') as f:
    writer=csv.writer(f,lineterminator='\n');writer.writerow(fields);writer.writerows(rows)
collisions=[]
for group,rs in itertools.groupby(rows,key=lambda x:x[:4]):
    vals=list(rs)
    for a,b in itertools.combinations(vals,2):
        if a[4]!=b[4]:collisions.append((*group,*a[4:],*b[4:]))
with (out/'same-day-pairs.csv').open('w',newline='') as f:
    w=csv.writer(f,lineterminator='\n');w.writerow(fields[:4]+[k+'_a' for k in fields[4:]]+[k+'_b' for k in fields[4:]]);w.writerows(collisions)
print(dict(counts), dict(covered),'targets',len(rows),'pairs',len(collisions))

with (out/'dated-instruments.csv').open('w',newline='') as f:
    w=csv.writer(f,lineterminator='\n');w.writerow(['source_commit','path','text_blob']);w.writerows((k,*v) for k,v in sorted(instrument_paths.items()))
