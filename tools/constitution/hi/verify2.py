import re,json,os,sys
d=json.load(open(sys.argv[1],encoding='utf8'))
EN=sys.argv[2]
HL='कखगघङचछजझञटठडढणतथदधनपफबभमय'
def cl(s):
    out=[]
    for m in re.finditer(r'\(([0-9]{1,3}|[a-zक-ह]{1,2}|[ivx]{1,4})\)',s):
        x=m.group(1)
        if re.fullmatch(r'[a-z]',x): x=HL[ord(x)-97]
        out.append(x)
    return out
bad=[]
for f,(h,t) in d['arts'].items():
    e=re.sub(r'^# .*\n','',open(os.path.join(EN,f),encoding='utf8').read())
    ce,ch=cl(e),cl(t)
    if ce!=ch: bad.append((f,len(ce),len(ch)))
print(len(bad),bad)
