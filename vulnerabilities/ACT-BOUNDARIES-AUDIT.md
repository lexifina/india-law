# Act boundaries in Gazette extracts

This audit checks where a corpus file continues into another Act printed in the same Gazette issue. A reference checker that treats the file as one Act can assign an amendment, commencement date or repeal to the wrong statute. The case that prompted the scan was the Public Wakfs (Extension of Limitation) Act, which appears at the end of a file named for a Road Transport Corporations amendment. [Earlier Gazette audit](GAZETTE-EVIDENCE-LIMITATION-AUDIT.md#36-the-1959-gazette-contains-the-wakf-clause-in-act-29-after-road-transport-act-28)

The scan covered all **36,236 Act records** in the pinned central and state `acts` and `amending-acts` trees. That includes all 658 amendment files and 35,578 other Act records. The state Act trees cover Goa and Maharashtra. The screen looks for a repeated enacting formula or short title, or a numbered Act heading after the first 490 characters. It yielded 21 signals in seven files. The source review verified six additional Act boundaries in four files, an incomplete transcription and a date discrepancy. Two other files contain deliberate short-title substitutions. The seventh file is the transport and wakf example already documented. [Coverage](data/act-boundaries/corpus-coverage.csv) · [Candidate signals](data/act-boundaries/corpus-candidates.csv) · [Source review](data/act-boundaries/reviewed-boundaries.csv)

## Findings and controls

### 1. The Railways amendment file continues into the Reserve Bank amendment

The 2 May 1959 Gazette opens with Indian Railways (Amendment) Act 13 of 1959. A new heading on PDF page 4 introduces Reserve Bank of India (Amendment) Act 14 of 1959. The corpus file keeps the second Act under its Railways filename. The provision inserting section 28A on special bank notes belongs to Act 14. `reserve_bank_act_begins_inside_the_railway_amendment_file` checks ownership on each side of the transcribed heading at line 83. [Corpus file](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/amending-acts/1959/13-indian-railways-amendment-act-1959.md#L83) · [Act 13](https://archive.org/download/in.gazette.e.1959.626/E-2042-1959-0011-91713.pdf#page=1) · [Act 14](https://archive.org/download/in.gazette.e.1959.626/E-2042-1959-0011-91713.pdf#page=4)

### 2. The Displaced Persons amendment file continues into the Census amendment

The 20 May 1959 Gazette puts Census (Amendment) Act 22 of 1959 below the end of Displaced Persons (Compensation and Rehabilitation) Amendment Act 21 of 1959 on the same printed page. The later Act contains the historical extension of the Census Act to Jammu and Kashmir and an associated rule of construction. `census_act_begins_inside_the_displaced_persons_amendment_file` checks which of the two Acts owns the text before and after the heading at line 23. [Corpus file](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/amending-acts/1959/21-displaced-persons-compensation-and-rehabilitation-amendment-act-1959.md#L23) · [Act 21](https://archive.org/download/in.gazette.e.1959.628/E-2042-1959-0017-91719.pdf#page=1) · [Act 22](https://archive.org/download/in.gazette.e.1959.628/E-2042-1959-0017-91719.pdf#page=2)

### 3. The Haj Committee file continues into a separate Penal Code amendment

Section 19 ends Haj Committee Act 51 of 1959 with repeal and savings. A separate heading lower on the page starts the Indian Penal Code (Amendment) Act, numbered 52 of 1959. Both appear in the corpus file labelled section 6 of the Haj Committee Act. `penal_code_amendment_follows_the_haj_committee_repeal_and_savings` checks that the portion before line 151 belongs to Act 51 and the material following the new heading belongs to Act 52. [Corpus file](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/acts/haj-committee-act-1959/sec-006.md#L147) · [Act 51](https://archive.org/download/in.gazette.e.1959.641/E-2039-1959-0043-91639.pdf#page=1) · [Printed boundary between Acts 51 and 52](https://archive.org/download/in.gazette.e.1959.641/E-2039-1959-0043-91639.pdf#page=8)

### 4. The Haj Committee transcription drops two provisions and mislabels a third

The original Act has section 7 on the members’ term of office and section 8 on forming a new committee. Both provisions are absent from the corpus section text. The duties provision is section 9 in the Gazette. The corpus prints that wording under `8.` inside its section 6 file and then carries sections 10 through 19 in the same file. `the_haj_transcription_loses_sections_seven_and_eight_and_mislabels_section_nine` checks the missing provisions from the source-number inventory and compares the duties labels. [Corpus file](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/acts/haj-committee-act-1959/sec-006.md#L13) · [Gazette sections 7 and 8](https://archive.org/download/in.gazette.e.1959.641/E-2039-1959-0043-91639.pdf#page=3) · [Gazette section 9](https://archive.org/download/in.gazette.e.1959.641/E-2039-1959-0043-91639.pdf#page=4)

### 5. The date copied above Act 52 differs from the published assent date

The text following the Act 52 heading in the Haj Committee file gives 11 December 1959. The Gazette cover records assent on 17 December 1959 and the Act 52 heading gives the same date. Act 52 section 1(3) separately provides for commencement by notification. `the_penal_code_amendment_date_in_the_haj_file_precedes_the_printed_assent_date` checks the two date values and their order. [Corpus date](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/acts/haj-committee-act-1959/sec-006.md#L153) · [Assent statement](https://archive.org/download/in.gazette.e.1959.641/E-2039-1959-0043-91639.pdf#page=1) · [Act 52 heading and section 1](https://archive.org/download/in.gazette.e.1959.641/E-2039-1959-0043-91639.pdf#page=8)

### 6. The Sugar Act file continues into the Mineral Oils amendment

Act 58 of 1959 ends by repealing the Sugar (Special Excise Duty) Ordinance. The following printed page opens Mineral Oils (Additional Duties of Excise and Customs) Amendment Act 59 of 1959. Its duty schedule and time-period amendments appear under the Sugar Act’s section 5 filename. `mineral_oils_act_begins_after_the_sugar_ordinance_repeal` checks ownership across the heading at line 5. [Corpus file](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/acts/sugar-special-excise-duty-act-1959/sec-005.md#L5) · [Sugar Act section 5](https://archive.org/download/in.gazette.e.1959.645/E-2039-1959-0047-91643.pdf#page=2) · [Act 59](https://archive.org/download/in.gazette.e.1959.645/E-2039-1959-0047-91643.pdf#page=3)

### 7. The same Sugar Act file includes the Indian Tariff amendment

The Gazette finishes Act 59 and introduces Indian Tariff (Amendment) Act 60 of 1959 on the same page. Act 60 supplies the First Schedule amendments to the 1934 tariff statute and the separate dates for the specified changes. `indian_tariff_act_has_its_own_boundary_inside_the_sugar_file` verifies the transition to Act 60 at line 47 of the corpus file. [Corpus file](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/acts/sugar-special-excise-duty-act-1959/sec-005.md#L47) · [Printed boundary between Acts 59 and 60](https://archive.org/download/in.gazette.e.1959.645/E-2039-1959-0047-91643.pdf#page=4)

### 8. The same Sugar Act file includes the Married Women’s Property extension

The Gazette then begins Married Women’s Property (Extension) Act 61 of 1959 on printed page 497. The archive OCR puts a dot inside the year in the numbered heading. The original page gives Act 61 of 1959. `the_married_womens_property_extension_has_its_own_boundary_inside_the_sugar_file` checks that the extension begins at line 131 and the preceding material belongs to Act 60. [Corpus file](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/acts/sugar-special-excise-duty-act-1959/sec-005.md#L131) · [Act 61](https://archive.org/download/in.gazette.e.1959.645/E-2039-1959-0047-91643.pdf#page=7)

### 9. The Commercial Courts amendment quotes a new short title

Act 28 of 2018 section 3 quotes the short title to insert into section 1(1) of the principal Act. It remains within the amendment signed and published in August 2018. `the_commercial_courts_quoted_substitution_stays_in_the_amending_act` checks that the quoted heading leaves the owning Act unchanged in the attribution model. [Amending Act heading](https://judicialacademy.nic.in/sites/default/files/THE%20COMMERCIAL%20COURTS%2C%20COMMERCIAL%20DIVISION%20AND%20COMMERCIAL%20APPELLATE%20DIVISION%20OF%20HIGH%20COURTS%20%28AMENDMENT%29%20ACT%2C%202018.pdf#page=1) · [Section 3](https://judicialacademy.nic.in/sites/default/files/THE%20COMMERCIAL%20COURTS%2C%20COMMERCIAL%20DIVISION%20AND%20COMMERCIAL%20APPELLATE%20DIVISION%20OF%20HIGH%20COURTS%20%28AMENDMENT%29%20ACT%2C%202018.pdf#page=2)

### 10. The Maharashtra schedule quotes three title substitutions on the same page

Maharashtra Act 15 of 1980 section 2 amends the enactments listed in its schedule. The three short titles flagged in the corpus are quoted replacement wording in its amendments column. `the_three_maharashtra_schedule_quotes_stay_in_the_same_amending_act` evaluates the resulting ownership at all three quoted lines. [Section 2](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/02/20250206829977210.pdf#page=3) · [Schedule](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/02/20250206829977210.pdf#page=5)

## Reproduction

The source review supplies the Gazette heading kinds, numbers, dates and corpus positions used by Lean. The proofs check the resulting assignments and comparisons. The screen runs against the pinned India Law and Global Law inputs in the [expanded audit](EXPANDED-AUDIT.md#reproduce). For each source PDF, supply a UTF-8 text sidecar with `--- PDF N ---` physical page separators. For the archived OCR layers, each `OBJECT` gives one page and the ordered `LINE` and then `WORD` nodes give its text.

```sh
python vulnerabilities/tools/scan_act_boundaries.py \
  /path/to/india-corpus /path/to/global-law/vulnerabilities/scripts \
  /path/to/pinned-documents vulnerabilities/data/act-boundaries /path/to/results
lean -DwarningAsError=true vulnerabilities/lean/IndiaActBoundaries.lean
```

[Lean proofs](lean/IndiaActBoundaries.lean) · [Pinned source PDFs](data/act-boundaries/sources.csv) · [Archived OCR layers](data/act-boundaries/archive-ocr-sources.csv) · [Checked text anchors](data/act-boundaries/checked-anchors.csv) · [Visual observations](data/act-boundaries/manual-evidence.csv)
