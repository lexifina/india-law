"""Write constitution/hi/ files from hi_units.json. usage: build_files.py units.json body_clean.txt hi_full.txt outdir"""
import json,re,sys,os,hashlib
sys.path.insert(0,os.path.dirname(__file__))
import seg,respace,assemble
units=json.load(open(sys.argv[1],encoding='utf8')); out=sys.argv[4]
os.makedirs(out,exist_ok=True)
START=re.compile(r'^(?:\([^)\s]{1,6}\)|\d+[क-ह]{0,3}\.\s|परंतु|स्पष्टीकरण|दृष्टांत|अपवाद|टिप्पणी|\*)')
def para(text):
    lines=[re.sub(r'[ \t]+',' ',l).strip() for l in text.split('\n')]
    out=[]
    for l in lines:
        if not l: continue
        if out and not START.match(l): out[-1]+=' '+l
        else: out.append(l)
    s='\n'.join(out)
    return s
def clean(t):
    t=assemble.fix(t)
    t=re.sub(r'\s+([।;,])',r' \1',t) if False else t
    return t
n=0
for f,(h,t) in units['arts'].items():
    body=para(clean(t))
    open(os.path.join(out,f),'w',encoding='utf8',newline='\n').write('# अनुच्छेद %s\n%s\n'%(h,body)); n+=1
for f,t in units['sch'].items():
    num=int(f[4:6]); lines=[re.sub(r'[ \t]+',' ',l).strip() for l in clean(t).split('\n')]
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
