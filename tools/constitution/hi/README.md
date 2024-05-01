Rebuilds constitution/hi/ from the Hindi PDF named in constitution/hi/README.md (needs pypdf and fontTools):

    python pua.py COI_Hindi.pdf extract.json          # text with each unmapped glyph marked by its outline hash
    python conv.py extract.json hi_full.txt           # glyph labels -> Unicode, visual order -> logical order
    (seg.clean_page on pages 32 onward, respace.respace with the text's own vocabulary -> body_clean.txt;
     assemble.py body_clean.txt ENGLISH_DIR units.json segments it into articles and Schedules)
    python build_files.py units.json body_clean.txt hi_full.txt OUTDIR
    python verify2.py units.json ENGLISH_CONSTITUTION_DIR   # clause numbering against the English folder
