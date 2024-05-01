"""Rejoin words split by stray spaces, using the document's own vocabulary."""
import re, collections
D=re.compile('[\u0901-\u0963\u0966-\u097f]+')
FUNC={'पर','के','की','का','में','से','को','और','तथा','या','है','हैं','नहीं','द्वारा','लिए','यह','वह','जो','भी','तक','कि','एक','ही','ऐसे','ऐसा','ऐसी','उस','इस','सभी','कोई','बात','होगा','होगी','जाए','जाएगा'}
def build_vocab(text):
    c=collections.Counter()
    for line in text.split('\n'):
        for w in line.split(' '):
            if w and D.fullmatch(w) and len(w)>=3: c[w]+=1
    return c
def respace(text,vocab,thr=3):
    out=[]
    for line in text.split('\n'):
        toks=line.split(' ')
        res=[];i=0
        while i<len(toks):
            done=False
            if toks[i] and D.fullmatch(toks[i]):
                for k in (5,4,3,2):
                    if i+k>len(toks): continue
                    grp=toks[i:i+k]
                    if not all(g and D.fullmatch(g) for g in grp): continue
                    j=''.join(grp)
                    if vocab.get(j,0)>=thr:
                        if grp[-1] in FUNC and vocab.get(''.join(grp[:-1]),0)>=thr: continue
                        # do not merge if all parts are themselves common words
                        if all(vocab.get(g,0)>=max(thr,vocab[j]) for g in grp if len(g)>=3) and all(len(g)>=3 for g in grp): continue
                        res.append(j); i+=k; done=True; break
            if not done: res.append(toks[i]); i+=1
        out.append(' '.join(res))
    return '\n'.join(out)
