Rebuilds constitution/hi/ from the Hindi PDF named in constitution/hi/README.md (needs pypdf and fontTools):

    python pua.py COI_Hindi.pdf extract.json          # text with each unmapped glyph marked by its outline hash
    python conv.py extract.json hi_full.txt           # glyph labels -> Unicode, visual order -> logical order
    python body.py hi_full.txt body_clean.txt         # running heads, page numbers and footnote blocks dropped; split words rejoined
    python assemble.py body_clean.txt ENGLISH_CONSTITUTION_DIR units.json   # segments the text into articles and Schedules
    python build_files.py units.json body_clean.txt hi_full.txt OUTDIR
    python verify2.py units.json ENGLISH_CONSTITUTION_DIR   # clause numbering against the English folder

conv.py holds the glyph table: each unmapped glyph of the print fonts is identified by the hash of its outline.
Several glyphs carry a reph together with a vowel sign (for example the reph with the o-matra or the anusvara of
"vargon", "karyon", "sharten", "nirdesh", "paryant", "nirbandhan") or the e-matra with a bindu (the "hain" and
"main" forms); their labels restore both parts.
