"""Convert the PDF's visual-order Devanagari extraction (glyph-marked) to logical-order Unicode.
usage: conv.py extract.json out.txt"""
import json, re, sys
PRE='ि'
LABELS={ # outline hash -> text (PRE = pre-base i-matra, visual order)
 **{h:'PRE' for h in 'ac7150bf22 23fd5b27c8 825fbb2f58 771a7eaaed ff8b903435 716d1e4006 d1c493dccd 14b520c534 697a2786a6 705e6d2582 fb0d6193d7 dd1dff61c1 edbeeef971 d2146ce0a7 03a0905651 8da10c9731 182932ac26 b06effff1b 4c9a1097e7 73b641e44b e4c03d765e'.split()},
 **{h:'ों' for h in 'fe3f0ce161 fc93664ea9'.split()},
 **{h:'ी' for h in '511846be89 e2fc1e61ff ab54234dd6 4fcdddafc1 2690ec1613'.split()},
 **{h:'ें' for h in 'd647668e44 ba52020e70'.split()},
 **{h:'क्ष' for h in '9695c8f291 5dfb28d501'.split()},
 **{h:'त्त' for h in '9c468dd766 9996d6088a'.split()},
 '6835261e53':'ै','21a92a0553':'र्','223c32fc18':'र्','25a8067c42':'र्','fb80a4d032':'र्',
 'e4bef418cf':'े','6f0f64e32c':'ो','076d0c724b':'ं','d7971c0a34':'ं','6365857538':'ौं',
 'c30ed2afaa':'ज्ञ','6f75f97ad2':'ज्ञ','c43311b9f9':'त्र्','6365857538':'ौं','3eeb918a88':'ौं','38102ce280':'ईं','523554c436':'ेर्','38a47d106f':'ी','efa4e221d5':'ी','0136a32686':'त्र्','2fcf4ad863':'ल्क','ac19850909':'\ue0fe','1e583ecae0':'\ue0fe','02901008e8':'्त्','ad62657fac':'्त्',
 '775d3d31bd':'ैं','f6f48e9272':'क्ष्','6d6e87c455':'ीर्','258e70c46d':'ीर्',
}
CHARS={ # legacy-coded glyph chars (font ToUnicode) -> Devanagari; PRE = pre-base i-matra
 **{c:'PRE' for c in 'ǓͪͩͧͬͨͫǑǐǒͯ'},
 'ȣ':'ी','ȧ':'ी','Ȥ':'ी','ɉ':'ों','Ʌ':'ें','ɇ':'ैं','ȶ':'े','ɋ':'ौं','ɟ':'र्','ȸ':'ीर्','Ⱦ':'ोर्',
 'Û':'न्','è':'स्','ɮ':'द्','Ï':'ज्','×':'त्','È':'क्','Í':'च्','ç':'ष्','¢':'क्ष','ğ':'त्र','æ':'श्','å':'व्',
 'Ě':'ट्र','Ü':'प्','Ǿ':'रू','Ĥ':'प्र','Đ':'क्र','ġ':'द्र','Þ':'ब्','ã':'ल्','Ē':'ग्र','ǽ':'रु','ƫ':'द्भ','£':'ज्ञ',
 'Ģ':'ध्र','͠':'ट्ट','ƨ':'द्ध','ɍ':'ं','Ú':'ध्','É':'ख्','Ê':'ग्','à':'म्','᭞':'द','ᭅ':'र्','᳇':'द्व','Ø':'थ्','ɪ':'ट्','\uf02a':'*','ē':'घ्र','Ƨ':'द्द','Į':'श्र',
}
CONS='कखगघङचछजझञटठडढणतथदधनपफबभमयरलवशषसहळक़ख़ग़ज़ड़ढ़फ़य़'
CONSRE='[क-हळ\u0958-\u095f]'
SIGNS='ािीुूृॄेैोौंँः़ॅॉ'
def despace(t):
    tok=r'(?:[^\s]|[क-ह]्)'
    pat=re.compile(r'(?:(?<=\s)'+tok+r'[ ]{1,2}){4,}')
    def f(m):
        g=m.group(0)
        if re.search('[ािीुूेैोौं]|\ue0fe|्',g): return g.replace(' ','')+' '
        return g
    t=pat.sub(f,t)
    t=re.sub('\ue0fe\\s+(?=[क-ह])','\ue0fe',t)
    return t
def logical(t):
    t=despace(t)
    # i-matra: visual before cluster -> after cluster
    cluster='(?:%s़?्‍?[ ]?)*%s़?'%(CONSRE,CONSRE)
    t=re.sub('\ue0fe(%s)'%cluster,lambda m:m.group(1)+'ि',t)
    # repha after syllable -> before cluster
    syl='((?:%s़?्)*%s़?)([ािीुूृेैोौंँः]*)र्'%(CONSRE,CONSRE)
    def rep(m): return 'र्'+m.group(1)+m.group(2)
    t=re.sub(syl,rep,t)
    return t
def run(d):
    h=d['hash']
    out=[]
    for pg in d['pages']:
        s=pg
        for ch,hh in h.items():
            lab=LABELS.get(hh[:10]); lab='PRE' if lab=='\ue0fe' else lab
            s=s.replace(ch,('\ue0fe' if lab=='PRE' else lab) if lab else ''+ch)
        s=s.replace('ि','\ue0fe')
        for c,v in CHARS.items(): s=s.replace(c,'\ue0fe' if v=='PRE' else v)
        s=re.sub('(?<=[\u0900-\u097f])\\[','र्',s)
        out.append(s)
    return out
if __name__=='__main__':
    d=json.load(open(sys.argv[1],encoding='utf8'))
    pages=run(d)
    pages=[logical(p) for p in pages]
    pages=[re.sub('(?<=[\u0900-\u097f])[ \t\n]+(?=[ा-ौंँः़्])','',p) for p in pages]
    open(sys.argv[2],'w',encoding='utf8').write('\n\f'.join(pages))
