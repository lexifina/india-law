"""Assemble per-article Hindi files + checks. usage: assemble.py body_clean.txt en_dir outdir"""
import re, sys, os, json, collections
sys.path.insert(0,os.path.dirname(__file__))
import seg
FIX=[(r'स्वीकर(?![ऀ-ॿ])','स्वीकार'),(r'सविधान','संविधान'),(r'उपबधों','उपबंधों'),(r'संबध(?![ऀ-ॿ])','संबंध'),(r'संबधित','संबंधित'),(r'सशोधन','संशोधन'),(r'(?<![ऀ-ॿ])हए(?![ऀ-ॿ])','हुए'),(r'अतंर्गत','अंतर्गत'),(r'उपबंधो(?![ऀ-ॿ])','उपबंधों'),('य़','य'),('ऩ','न'),(r'(किसी|ऐसे|सेवा|उद्गृहीत|संदत्त|(?<![ऀ-ॿ])पर) करके(?![ऀ-ॿ])',r'\1 कर के'),(r'के\s+वल','केवल'),(r'के\s+रल','केरल'),(r'कु\s+छ(?![ऀ-ॿ])','कुछ'),(r'कें\s+द्रीय','केंद्रीय'),(r'फे\s+डरल','फेडरल'),(r'फे\s+री(?![ऀ-ॿ])','फेरी'),(r'ऊं\s+च','ऊंच'),(r'मजदू\s+री','मजदूरी'),(r'अके\s+ले','अकेले'),(r'निदे\s+श','निदेश'),(r'अनुकू\s+लन','अनुकूलन'),(r'सृ\s+जन','सृजन'),(r'फै\s+ल','फैल'),(r'सेक्रे\s+टरी','सेक्रेटरी'),(r'पुन\s+र्गठन','पुनर्गठन'),(r'(?<=[ऀ-ॿ]) (गा|गी|गे)(?![ऀ-ॿ])',r'\1'),(r'व्यावृ\s+त्ति','व्यावृत्ति'),(r'अ\s*ल्\s*पसं\s*ख्\s*यक','अल्पसंख्यक'),(r'अध्\s+य','अध्य'),(r'राष्\s+ट्र','राष्ट्र'),(r'त\s*त्\s+समय','तत्समय'),(r'कृत्\s+य','कृत्य'),(r'के\s+व\s+ल','केवल'),(r'पुस्\s+त','पुस्त'),(r'स्\s*पष्\s*टीकरण','स्पष्टीकरण'),(r'यथास्\s+थिति','यथास्थिति'),(r'उपाध्\s+य','उपाध्य'),(r'दृ\s*षि्\s*ट','दृष्टि'),(r'ससंद्','संसद्'),(r'(?<![\u0900-\u097f])प\s*रन्तु','परन्तु'),(r'पश्चा\s*त्','पश्चात्'),(r'(?<![\u0900-\u097f])प\s*क्षकार','पक्षकार'),(r'(?<![\u0900-\u097f])अन्\s*य(?![\u0900-\u097f])','अन्य'),(r'(?<![\u0900-\u097f])त\s*त्स्थानी','तत्स्थानी'),(r'(सके|सकें)\s+(गा|गी|गे)',r'\1\2'),(r'कं\s+पनी','कंपनी'),(r'अ\s*[नऩ]ुच्\s*छे\s*द','अनुच्छेद'),(r'ीद्वारा','ी द्वारा'),(r'स्थानपर','स्थान पर')]
def fix(s):
    for a,b in FIX: s=re.sub(a,b,s)
    return s
SCH=['पहली','दूसरी','तीसरी','चौथी','पांचवीं','छठी','सातवीं','आठवीं','नवीं','दसवीं','ग्यारहवीं','बारहवीं']
def main(body,en,out):
    text=fix(open(body,encoding='utf8').read())
    order=[]
    for l in open(os.path.join(en,'README.md'),encoding='utf8'):
        m=re.search(r'\((art-[^)]+\.md)\)',l)
        if m: order.append(m.group(1))
    # schedule starts
    sch=[]
    pos=0
    for name in SCH:
        m=re.compile(r'(?m)^[ \t]*(?:\d+\[)*'+name+r'\s*अनुसूची\s*$').search(text,pos)
        sch.append(m.start()); pos=m.end()
    # appendix start = next heading after 12th schedule
    m=re.compile(r'(?m)^[ \t]*पहली\s*अनुसूची\s*$').search(text,sch[-1]+10)
    endsch=m.start()
    arts_text=text[:sch[0]]
    # articles
    pos=0; starts=[]
    for f in order:
        h=seg.hid(f)
        pat=re.compile(r'(?m)^[ \t]*[\d*∗\[“]{0,6}[ \t]*'+h+r'\.[ \t]+\S')
        mm=None
        for m in pat.finditer(arts_text,pos,pos+40000):
            s_=arts_text[m.start():m.start()+400]
            if re.search(r'[–—]',s_) or re.search(r'लोप|निरसित',s_): mm=m;break
        if not mm: raise SystemExit('missing '+f)
        starts.append((f,h,mm.start())); pos=mm.start()+1
    res={}
    for i,(f,h,p) in enumerate(starts):
        q=starts[i+1][2] if i+1<len(starts) else len(arts_text)
        tx=seg.strip_markers(seg.tidy(arts_text[p:q],h))
        while tx.count(']')>tx.count('['):
            k=tx.rfind(']'); tx=tx[:k]+tx[k+1:]
        res[f]=(h,tx.rstrip())
    scheds={}
    for i,s in enumerate(sch):
        q=sch[i+1] if i+1<len(sch) else endsch
        t=text[s:q]
        t=re.sub(r'^[ \t]*\d*\[','',t)
        scheds['sch-%02d.md'%(i+1)]=seg.strip_markers(t).strip()
    # preamble: page 32
    pre=open(body,encoding='utf8').read()
    return res,scheds,text
if __name__=='__main__':
    res,scheds,text=main(sys.argv[1],sys.argv[2],sys.argv[3])
    json.dump({'arts':res,'sch':scheds},open(sys.argv[3],'w',encoding='utf8'),ensure_ascii=False)
    print(len(res),len(scheds))
