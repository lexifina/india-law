"""Write constitution/hi/ files from hi_units.json. usage: build_files.py units.json body_clean.txt hi_full.txt outdir"""
import json,re,sys,os,hashlib
sys.path.insert(0,os.path.dirname(__file__))
import seg,respace,assemble
units=json.load(open(sys.argv[1],encoding='utf8')); out=sys.argv[4]
os.makedirs(out,exist_ok=True)
START=re.compile(r'^(?:\([^)\s]{1,6}\)|\d+[क-ह]{0,3}\.\s|(?:परंतु|परन्तु|स्पष्टीकरण|दृष्टांत|अपवाद|टिप्पणी)(?![\u0900-\u097f])|[\*∗]+)')
REF=re.compile(r'(?<![\u0900-\u097f])(?:खंड|उपखंड|खंडों|उपखंडों|पैरा|उप-पैरा|पैराओं)\s*$')
def para(text):
    lines=[re.sub(r'[ \t]+',' ',l).strip() for l in text.split('\n')]
    out=[]
    for l in lines:
        if not l: continue
        if out and (not START.match(l) or (l.startswith('(') and REF.search(out[-1]))): out[-1]+=('' if out[-1].endswith('-') else ' ')+l
        else: out.append(l)
    s='\n'.join(out)
    return s
def clean(t):
    t=assemble.fix(t)
    t=re.sub(r'\s+([।;,])',r' \1',t) if False else t
    return t
def trim(body):
    # drop part/chapter/section headings of the next division that trail the last article of a division
    m=re.search(r'।(\]?)\s+(?:∗\s*)?(?:भाग|अध्याय)\s+\d[\s\S]{0,400}$',body)
    if m: return body[:m.start()+1]+m.group(1)
    m=re.search(r'(\*\s*)+\s(?:भाग|अध्याय)\s+\d[\s\S]{0,400}$',body)
    if m: return body[:m.start()+len(m.group(0).split(' भाग')[0].split(' अध्याय')[0])]
    lines=body.split('\n'); L=lines[-1]
    k=L.rfind('।')
    if k>20:
        tail=L[k+1:].strip().lstrip(']').strip()
        if tail and '।' not in tail and not re.match(r'[\(\[\d\*∗—–]',tail) and len(tail)<=90 and not re.search(r'[;:,]\s*$',tail):
            lines[-1]=L[:k+1]+(']' if L[k+1:k+2]==']' else '')
    return '\n'.join(lines)
n=0
for f,(h,t) in units['arts'].items():
    body=trim(para(clean(t)))
    open(os.path.join(out,f),'w',encoding='utf8',newline='\n').write('# अनुच्छेद %s\n%s\n'%(h,body)); n+=1
for f,t in units['sch'].items():
    num=int(f[4:6]); t=clean(t)
    if f=='sch-04.md':
        # the table also carries the superseded seat number on the name line; the print shows only the bracketed current number on the next line
        t=re.sub(r'(\.{5,}[ \t]*)\d+[ \t]*\n(\d+[ \t]*\n)',r'\1\n\2',t)
    lines=[re.sub(r'[ \t]+',' ',l).strip() for l in t.split('\n')]
    lines=[l for l in lines if l]
    name=lines[0]
    open(os.path.join(out,f),'w',encoding='utf8',newline='\n').write('# %s\n%s\n'%(name,'\n'.join(lines))); n+=1
# preamble
t=open(sys.argv[3],encoding='utf8').read().split('\n\f')[31]
b,_=seg.clean_page(t)
v=respace.build_vocab(open(sys.argv[2],encoding='utf8').read())
b=respace.respace(b,v); b=re.sub(r'अंगीकृ\s*त','अंगीकृत',b); b=assemble.fix(b)
b=seg.strip_markers(b)
lines=[re.sub(r'[ \t]+',' ',l).strip() for l in b.split('\n')]
lines=[l for l in lines if l and l!='उद्देशिका']
open(os.path.join(out,'preamble.md'),'w',encoding='utf8',newline='\n').write('# उद्देशिका\n'+' '.join(lines)+'\n'); n+=1
print(n)
