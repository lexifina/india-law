"""Clean the converted Hindi text (pages 32 onward: running heads, page numbers and footnote blocks dropped)
and rejoin words split by stray spaces using the text's own vocabulary.
usage: body.py hi_full.txt body_clean.txt"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import seg, respace
pages = open(sys.argv[1], encoding='utf8').read().split('\n\f')
text = '\n'.join(seg.clean_page(p)[0] for p in pages[31:])
open(sys.argv[2], 'w', encoding='utf8', newline='\n').write(respace.respace(text, respace.build_vocab(text)))
