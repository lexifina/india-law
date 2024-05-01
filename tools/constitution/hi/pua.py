"""Extract Hindi text from the PDF with pypdf, marking each glyph the font leaves unmapped
(U+FFFD in ToUnicode) with a private-use char tied to its outline hash. usage: pua.py pdf out.json [maxpages]"""
import sys, json, io, hashlib, struct
import pypdf, pypdf._cmap as C
from fontTools.ttLib import TTFont
PUA={}   # char -> (hash)
HASHPUA={}
orig=C._parse_to_unicode
def outline_hash(tt,gid):
    rd=tt.reader
    if not hasattr(tt,'_raw'):
        fmt=struct.unpack('>h',rd['head'][50:52])[0]; loca=rd['loca']
        offs=[2*x for x in struct.unpack('>%dH'%(len(loca)//2),loca)] if fmt==0 else list(struct.unpack('>%dI'%(len(loca)//4),loca))
        tt._raw=(offs,rd['glyf'])
    offs,glyf=tt._raw
    if gid+1>=len(offs): return 'oob%d'%gid
    b=glyf[offs[gid]:offs[gid+1]]
    return hashlib.md5(b).hexdigest()[:10] if b else 'empty'
def patched(ft):
    md,ie=orig(ft)
    bad=[k for k,v in md.items() if k!=-1 and isinstance(v,str) and '�' in v]
    if not bad: return md,ie
    two=ft.get('/Subtype')=='/Type0'
    d=ft['/DescendantFonts'][0].get_object() if two else ft
    desc=d['/FontDescriptor'].get_object()
    tt=TTFont(io.BytesIO(desc['/FontFile2'].get_object().get_data())) if '/FontFile2' in desc else None
    for k in bad:
        code=k if isinstance(k,int) else ord(k)
        h=None
        if tt is not None:
            gid=code
            if not two:
                gid=None
                for t in tt['cmap'].tables:
                    if (t.platformID,t.platEncID)==(3,0):
                        n=t.cmap.get(code) or t.cmap.get(0xF000+code)
                        if n: gid=tt.getGlyphOrder().index(n)
                if gid is None:
                    n=tt.getBestCmap().get(code); gid=tt.getGlyphOrder().index(n) if n else None
            if gid is not None: h=outline_hash(tt,gid)
        h=h or 'nogid%s-%s'%(code,str(ft.get('/BaseFont')))
        if h not in HASHPUA: HASHPUA[h]=chr(0xE000+len(HASHPUA))
        md[k]=md[k].replace('�',HASHPUA[h])
    return md,ie
C._parse_to_unicode=patched
if __name__=='__main__':
    r=pypdf.PdfReader(sys.argv[1]); lim=int(sys.argv[3]) if len(sys.argv)>3 else len(r.pages)
    pages=[p.extract_text() for p in r.pages[:lim]]
    json.dump({'pages':pages,'hash':{v:k for k,v in HASHPUA.items()}},open(sys.argv[2],'w',encoding='utf8'),ensure_ascii=False)
    print(len(pages),len(HASHPUA))
