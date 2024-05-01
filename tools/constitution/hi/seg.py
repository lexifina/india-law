"""Clean + segment the converted Hindi text into per-article units.
usage: seg.py hi_full.txt english_dir out.json"""
import re, sys, json, os, collections
HL='कखगघङचछजझञटठडढणतथदधनपफबभमय'
def hid(fname):
    m=re.match(r'art-(\d+)(?:-([a-z]+))?\.md$',fname)
    n,s=m.group(1),m.group(2) or ''
    sfx=''
    if s:
        # a..z ; za.. => letters after z : 'za' = य + क ; 'aa' = क+क
        for ch in s:
            sfx+=HL[ord(ch)-97]
    return str(int(n))+sfx
KEY=re.compile(r'द्वारा|देखिए|प्रतिस्थापित|अंतःस्थापित|लोप|निरसित|संशोधन\)|अधिनियम, ?\d{4}|पुनःसंख्यांकित|आदेश, ?\d{4}')
def clean_page(p):
    lines=p.split('\n')
    # drop header
    out=[]
    for i,l in enumerate(lines):
        s=l.strip()
        if i<7 and (s=='' or re.fullmatch(r'\d+',s) or s=='भारत का संविधान' or re.fullmatch(r'\((भाग|परिशिष्ट|[^)]*अनुसूची)[^)]*\)',s) or re.fullmatch(r'भाग \d+.*',s) and False): continue
        out.append(l)
    # footnote block: longest suffix of numbered lines ascending by 1
    idx=[(i,int(m.group(1))) for i,l in enumerate(out) for m in [re.match(r'^\s*(\d{1,3})\.\s+\S',l)] if m]
    start=None
    # try from each candidate as block start: numbers consecutive to the end
    for k in range(len(idx)):
        seq=idx[k:]
        ok=all(seq[j+1][1]==seq[j][1]+1 for j in range(len(seq)-1))
        if ok and seq[0][1]<=9:
            txt=' '.join(out[seq[0][0]:seq[0][0]+2])
            if KEY.search(txt): start=seq[0][0]; break
    # starred footnotes (e.g. not yet in force): line starts with an asterisk mark and names the amending Act
    for i,l in enumerate(out):
        if re.match(r'^\s*[∗*]+\s+(संविधान|अनुच्छेद|देखिए|इस)',l) and KEY.search(' '.join(out[i:i+2])):
            if start is None or i<start: start=i
            break
    body=out[:start] if start is not None else out
    foot=out[start:] if start is not None else []
    return '\n'.join(body),'\n'.join(foot)

def build(hi_path,en_dir):
    t=open(hi_path,encoding='utf8').read()
    pages=t.split('\n\f')
    bodies=[clean_page(p)[0] for p in pages[31:]]
    text='\n'.join(bodies)
    arts=sorted([f for f in os.listdir(en_dir) if f.startswith('art-')],key=lambda f:f)
    # numeric/suffix order as in English README order
    order=[]
    for l in open(os.path.join(en_dir,'README.md'),encoding='utf8'):
        m=re.search(r'\((art-[^)]+\.md)\)',l)
        if m: order.append(m.group(1))
    pos=0; starts=[]; missing=[]
    for f in order:
        h=hid(f)
        pat=re.compile(r'(?m)^[ \t]*[\d*∗\[“]{0,6}[ \t]*'+h+r'\.[ \t]+\S')
        m=None
        for mm in pat.finditer(text,pos,pos+40000):
            seg_=text[mm.start():mm.start()+400]
            if re.search(r'[–—]',seg_) or re.search(r'लोप|निरसित',seg_): m=mm; break
        if not m: missing.append(f); continue
        starts.append((f,h,m.start())); pos=m.start()+1
    return text,starts,missing,order

HEADLINE=re.compile(r'^\s*(भाग \d+\S*|अध्याय \d+\S*|\d*\[?भाग \d+.*|\d*\[?अध्याय \d+.*)$')
ENDCH='।;:,—–]’”.)*'
def strip_junk(s):
    s=re.sub(r'(?m)^\s*\d{1,3}\s*$\n?','',s)
    s=re.sub(r'(?<=[\u0900-\u097f])[1-9]\d{0,2}(?=[\s,;।—–])','',s)
    s=re.sub(r'(?m)^\d{1,3}  (?=\S)','',s)
    s=re.sub(r'(?m)^\d(?=\([^)]{1,3}\)\s*\*)','',s)
    s=re.sub(r'\d{1,3}(\*{3,})',r'\1',s)
    return s
def strip_markers(s):
    s=strip_junk(s)
    out=[];stack=[]
    i=0
    while i<len(s):
        m=re.match(r'(?<!\d)\d{1,2}[*∗]?\[|\d{1,2}[*∗]\[',s[i:]) if (i==0 or not s[i-1].isdigit()) else None
        if m and m.start()==0:
            stack.append('m'); i+=m.end(); continue
        c=s[i]
        if c=='[': stack.append('r'); out.append(c)
        elif c==']':
            if stack and stack[-1]=='m': stack.pop()
            else:
                if stack: stack.pop()
                out.append(c)
        else: out.append(c)
        i+=1
    return ''.join(out)
def tidy(seg_text,h):
    # drop leading junk before id
    m=re.match(r'[ \t]*[\d*∗\[“]{0,6}[ \t]*(?='+h+r'\.)',seg_text)
    if m: seg_text=seg_text[m.end():]
    lines=[l.rstrip() for l in seg_text.split('\n')]
    while lines and not lines[-1].strip(): lines.pop()
    # strip trailing heading-ish lines
    while len(lines)>1:
        l=lines[-1].strip()
        if not l: lines.pop(); continue
        if HEADLINE.match(l) or (len(l)<=70 and l[-1] not in ENDCH and not re.search(r'[।;:]',l[-8:]) and lines[-2].strip() and lines[-2].strip()[-1] in '।'):
            lines.pop(); continue
        break
    return '\n'.join(lines)
