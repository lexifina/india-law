# 2026 state metrology and Tamil Nadu repeal audit

This pass records ten findings in the published legal metrology amendments of Bihar, Tamil Nadu and Rajasthan, including a Tamil Nadu fee schedule corrected by an erratum. It also screens the 428 entries in two Tamil Nadu repeal schedules against 5,006 Gazette texts. Each finding has a Lean theorem with its source facts and interpretation stated below. [Lean proofs](lean/IndiaMetrologyRepeal2026Audit.lean) · [PDF source manifest](data/metrology-repeal-2026-review/pdf-sources.csv)

The Union's Jan Vishwas Act changes to the Legal Metrology Act, 2009 took effect on 1 May 2026. The State rules deal with the move from licences to registration certificates and with changes to verification or enforcement. The Department of Consumer Affairs circulated implementation guidance to the States in April. The comparisons below use the enacted parent Act and the published State instruments. [Union amendment, Schedule item 66](https://consumeraffairs.gov.in/public/upload/files/2026.4.8%20Jan%20Vishwas%20Act%202026_1777014709.pdf#page=147) · [Commencement, S.O. 2103(E)](https://consumeraffairs.gov.in/public/upload/files/2026.4.27%20JV%20Act%202026%20for%20LM%20Act_1777348587.pdf#page=2) · [Union circular, 24 April 2026](https://consumeraffairs.gov.in/public/upload/admin/cmsfiles/whatsnews/Amendment_for_providing_for_registration_for_manufacturersrepairersdealers_of_weights_and_measures_and_compounding_sum_to_be_prescribed_whatsnews.pdf)

## Bihar

The final State amendment was signed on 6 October and published on 7 October 2026, the date it specifies for commencement. [Gazette, commencement](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1263_2_2026.pdf#page=15)

### 1. The rule's appeal ladder differs from the Act's route

Rule 12A directs appeals from an Inspector to an Assistant Controller and from an Assistant Controller to a Deputy Controller. Section 50(1)(d) routes an appeal from a State officer appointed under section 14 to the Controller for decisions within its listed provisions, including a section 23 order. Rule 12A also names a State-level authority after a Controller's order without stating the exception in section 50(1)(e) for a Controller's decision on an appeal under clause (d). The rule refers back to the Act for appellate authority and to rule 26(2) for fees. Schedule IV itself recites fees of ₹200 for the Controller and ₹500 for the State Government. It supplies no fees for the two intermediate destinations. The Act's separate revision power in section 50(5) remains available within its terms. [Gazette, rule 12A](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1263_2_2026.pdf#page=21) · [Gazette, Schedule IV](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1263_2_2026.pdf#page=26) · [Parent Act, section 50](https://upload.indiacode.nic.in/view-casepdf?id=AC_CEN_21_44_00007_201001_1517807327712&type=act#page=17)

**Lean** checks that the Inspector and Assistant Controller routes differ for covered original orders, that the printed rule gives a State-level route where section 50 excludes a further appeal, and that the two intermediate destinations have no entries in the cited fee table. The model assumes a section 14 officer acting under a provision listed in section 50(1)(d) and reads the explanation literally.

### 2. A repairer certificate describes a wider territory than the rule

Rule 11(4) gives a repairer the areas specified in the certificate. Paragraph 2 of the shared Schedule III certificate states that it is valid throughout Bihar, while paragraph 6 asks for the repairer's specified areas. Reading the rule with paragraph 6 supplies the narrower scope. The printed certificate gives two different answers if paragraph 2 is read on its own. [Gazette, rule 11(4)](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1263_2_2026.pdf#page=17) · [Gazette, Schedule III](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1263_2_2026.pdf#page=24)

**Lean** takes a district inside Bihar that is absent from the listed area and checks that the statewide clause covers it while the area restriction excludes it. The result depends on such a district existing for the particular certificate.

### 3. The security deposit rule and schedule use different payment language

Rule 11(10) makes online payment mandatory for the repairer's deposit. Schedule VI sets the amount at ₹1,000 and uses permissive wording for online payment. Reading the schedule as stating that online payment is allowed leaves a difference between the two instructions. [Gazette, rule 11(10)](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1263_2_2026.pdf#page=17) · [Gazette, Schedule VI](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1263_2_2026.pdf#page=27)

**Lean** checks that mandatory online payment excludes a hypothetical offline payment, while permissive wording alone leaves that mode unrestricted. The theorem assumes those ordinary readings of the two clauses. Availability or acceptance of a particular payment method is outside the model.

### 4. The net quantity row cites an advertising provision

Schedule XI item 13 describes an excessive net quantity error in a pre-packaged commodity and gives section 18(2) as its substantive citation. Section 18(2) requires a net quantity or number declaration in an advertisement that mentions the retail sale price. The row's penal citation, section 36(2), correctly addresses errors in the net quantity of the package. [Gazette, Schedule XI item 13](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1263_2_2026.pdf#page=31) · [Parent Act, section 18(2)](https://upload.indiacode.nic.in/view-casepdf?id=AC_CEN_21_44_00007_201001_1517807327712&type=act#page=10) · [Parent Act, section 36(2)](https://upload.indiacode.nic.in/view-casepdf?id=AC_CEN_21_44_00007_201001_1517807327712&type=act#page=13)

**Lean** looks up the two printed citations in a map of transcribed statutory subjects. It verifies that the former leads to advertising disclosures while the latter leads to net quantity errors.

### 5. The schedule supplies two compounding amounts for a three-tier provision

Rule 27 refers to Schedule XI for the sums payable to compound an offence. Note 1 of the schedule treats those amounts as fixed, and note 4 identifies how to count a third contravention. For section 36(2), item 13 gives ₹15,000 for the first offence and ₹25,000 for the second. It supplies no sum for the third. Section 36(2) specifies a separate third-or-subsequent tier, and section 48(1) conditions compounding on payment of a prescribed sum. The omission concerns this route to compounding under the printed State schedule. The Act supplies the offence and its penalties. [Gazette, rule 27](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1263_2_2026.pdf#page=21) · [Gazette, Schedule XI table and notes](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1263_2_2026.pdf#page=31) · [Gazette, Schedule XI notes](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1263_2_2026.pdf#page=32) · [Parent Act, section 36(2)](https://upload.indiacode.nic.in/view-casepdf?id=AC_CEN_21_44_00007_201001_1517807327712&type=act#page=13) · [Parent Act, section 48](https://upload.indiacode.nic.in/view-casepdf?id=AC_CEN_21_44_00007_201001_1517807327712&type=act#page=16)

**Lean** checks that the transcribed row has a second-offence amount and no third-offence amount, despite the third-offence fine tier in the Act. The comparison is confined to the printed row and the statutory ceiling.

## Tamil Nadu

### 6. The erratum removed annual language from all three issue fees

The 10 September replacement of Schedule IV described three issue fees as annual, at ₹40,000 for manufacturers, ₹15,000 for repairers and ₹5,000 for dealers. The 24 September erratum removes the annual wording for all three and keeps their amounts. This finding records the corrected publication history. The effect of the erratum on any individual payment depends on the applicable law and facts. [Gazette, Schedule IV](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/394_Ex_III_1a_2026.pdf#page=12) · [Erratum, former wording](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/411_Ex_III_1a_2026.pdf#page=1) · [Erratum, corrected wording](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/411_Ex_III_1a_2026.pdf#page=2)

**Lean** verifies the date order, compares the two lists of amounts, and checks that the three annual labels become fees with no stated period. It takes both published versions as transcribed inputs.

### 7. The rule for suspension and cancellation retains licence language in its body

Replacement rule 11 uses registration certificates. Amendment item (2) limits its terminology substitution to the wording “in marginal heading including its provisos”. Rule 12(2) and (3) give cancellation and suspension consequences in their main text using the old licence language. On a reading that applies the substitution only to the heading and provisos, those operative paragraphs retain their original terms. A purposive reading could instead apply them to the new certificates. [Gazette, replacement rule 11](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/394_Ex_III_1a_2026.pdf#page=1) · [Gazette, amendment item (2)](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/394_Ex_III_1a_2026.pdf#page=2) · [Principal rules, rule 12](https://www.stationeryprinting.tn.gov.in/extraordinary/2011/117-Ex-III-1a.pdf#page=3)

**Lean** assumes the heading-and-provisos scope and checks that the heading changes to registration terminology while the two operative paragraphs keep the licence term. The proposition concerns the literal substitution, leaving the disciplinary power's construction to legal interpretation.

## Rajasthan

The following findings concern G.S.R. 30 published on 30 July 2026. G.S.R. 77 of 29 October concerns a rule 9(3A) verification requirement. The 27 October self-certification text was a draft. A final Third Amendment is reported as G.S.R. 78 of 4 November. This pass used the primary July text for the findings and had only a secondary source for the November final instrument. [July Gazette, G.S.R. 30](https://www.simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL05vdGlmaWNhdGlvbiBvZiB0aGUgUmFqYXN0aGFuIExlZ2FsIE1ldHJvbG9neSAoRW5mb3JjZW1lbnQpIChBbWVuZG1lbnQpIFJ1bGVzLCAyMDI2LnBkZg%3D%3D#page=1) · [Gazette, G.S.R. 77](https://www.legalitysimplified.com/wp-content/uploads/2026/10/1oqlakzm2938.pdf#page=1) · [Gazette, October draft](https://egazette.servantsofknowledge.in/details/in.gazette.rajasthan_extraordinary.2026-10-27.5120429/pdf/#page=1) · [November final instrument notice](https://www.manupatrafast.com/weekly-legal-updates/pdf/weekly-wrap-02-nov-06-nov-2026.pdf#page=11)

### 8. Verification is linked both to release and to a window that starts at release

Rule 18(1) links return of a seized unverified weight or measure to getting it verified and stamped within ten days, or an extended period, from the date of return. A strictly pre-return reading of the verification condition leaves no time at which both terms can be satisfied. Reading it as a condition to be fulfilled after return makes the time window usable. [Gazette, rule 18(1)](https://www.simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL05vdGlmaWNhdGlvbiBvZiB0aGUgUmFqYXN0aGFuIExlZ2FsIE1ldHJvbG9neSAoRW5mb3JjZW1lbnQpIChBbWVuZG1lbnQpIFJ1bGVzLCAyMDI2LnBkZg%3D%3D#page=6)

**Lean** models dates as days and assumes strictly prior verification for the first reading. It proves that a day cannot precede return and also fall in a period beginning at return. It checks that day ten satisfies the ordinary inclusive window under the second reading.

### 9. The replacement compounding schedule drops section 36

The 2011 Schedule XI included rows for sections 36(1) and 36(2). The July 2026 replacement moves directly from section 35 to section 37 and supplies no section 36 row anywhere. Its residual entry is limited to contraventions of the State rules. Section 48(3) of the Act still includes sections 33 through 37 in the State Controller's compounding power and section 48(1) requires a prescribed amount. This concerns what the July State schedule specifies. [Principal rules, rule 25](https://legalmetrology.rajasthan.gov.in/Upload/LegalScheduleFile/Rajasthan%20Legal%20Metrology%20%28Enforcement%29%20Rule%2C%202011.pdf#page=72) · [Original Schedule XI](https://legalmetrology.rajasthan.gov.in/Upload/LegalScheduleFile/Rajasthan%20Legal%20Metrology%20%28Enforcement%29%20Rule%2C%202011.pdf#page=105) · [Replacement Schedule XI, items 10 and 11](https://www.simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL05vdGlmaWNhdGlvbiBvZiB0aGUgUmFqYXN0aGFuIExlZ2FsIE1ldHJvbG9neSAoRW5mb3JjZW1lbnQpIChBbWVuZG1lbnQpIFJ1bGVzLCAyMDI2LnBkZg%3D%3D#page=31) · [Replacement Schedule XI, residual entry](https://www.simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL05vdGlmaWNhdGlvbiBvZiB0aGUgUmFqYXN0aGFuIExlZ2FsIE1ldHJvbG9neSAoRW5mb3JjZW1lbnQpIChBbWVuZG1lbnQpIFJ1bGVzLCAyMDI2LnBkZg%3D%3D#page=33) · [Parent Act, section 48](https://upload.indiacode.nic.in/view-casepdf?id=AC_CEN_21_44_00007_201001_1517807327712&type=act#page=16)

**Lean** uses the original section 36 entries, the transcribed list of Act sections in the replacement schedule, and the ranges in section 48(3). It verifies that both subsections had entries in 2011 and that section 36 falls within State power but is missing from the replacement while sections 35 and 37 are present.

### 10. One pump-measure row dates the enforcement rules to 2001

Schedule XI item 17 describes the rule 21(5) requirement to keep a verified capacity measure at a pump. The description cites the Enforcement Rules, 2011. The penal column runs across the page break and ends by dating the same rulebook to 2001 after invoking rule 23. The Gazette substitutes wording in rule 23 of the 2011 rules earlier in the same instrument. The row still cites section 53(3) of the Act. [Gazette, rule 23 amendment](https://www.simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL05vdGlmaWNhdGlvbiBvZiB0aGUgUmFqYXN0aGFuIExlZ2FsIE1ldHJvbG9neSAoRW5mb3JjZW1lbnQpIChBbWVuZG1lbnQpIFJ1bGVzLCAyMDI2LnBkZg%3D%3D#page=7) · [Schedule XI, start of item 17](https://www.simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL05vdGlmaWNhdGlvbiBvZiB0aGUgUmFqYXN0aGFuIExlZ2FsIE1ldHJvbG9neSAoRW5mb3JjZW1lbnQpIChBbWVuZG1lbnQpIFJ1bGVzLCAyMDI2LnBkZg%3D%3D#page=32) · [Schedule XI, end of item 17](https://www.simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL05vdGlmaWNhdGlvbiBvZiB0aGUgUmFqYXN0aGFuIExlZ2FsIE1ldHJvbG9neSAoRW5mb3JjZW1lbnQpIChBbWVuZG1lbnQpIFJ1bGVzLCAyMDI2LnBkZg%3D%3D#page=33)

**Lean** checks that the number of the cited rule is 23 and that the cited year differs from 2011. The model uses the year and rule number visible in the two columns.

## Tamil Nadu repeal screen

Acts 3 and 4 of 2026 both received assent on 21 February and were published on 23 February. The screen uses the publication date under section 5(1) of the Tamil Nadu General Clauses Act, 1891. Act 3 lists 13 enactments and Act 4 lists 415. All 415 short titles in Act 4 contain “Amendment” or “Amending”. Section 3 of each Act preserves other enactments in which a repealed enactment has been applied, incorporated or referred to, and protects accrued matters and proceedings within its terms. A citation or a still-visible amendment in a consolidation can therefore survive the repeal. [Act 3, savings and schedule](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/116_Ex_IV_2_2026.pdf#page=2) · [Act 4, savings and schedule](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/116_Ex_IV_2_2026.pdf#page=5) · [Tamil Nadu General Clauses Act, commencement](https://www.indiacode.nic.in/bitstream/123456789/20437/1/1891tn1.pdf#page=8) · [Transcribed schedule](data/metrology-repeal-2026-review/tamil-nadu-repeal-schedule.csv)

| Gazette publication band | Files | Title matches by file and schedule item |
| --- | ---: | ---: |
| Before 23 February 2026 | 4,700 | 40 |
| On or after 23 February 2026 | 306 | 0 |
| Undated | 0 | 0 |

The 40 earlier references occurred in 33 Gazette files and matched 19 Act 4 entries. The scan used the English title tokens in file bodies with known Tamil Nadu and Madras aliases and spacing variants for “co-operative” and “livestock”. The match counts apply to the Tamil Nadu Gazette subtree at commit `2191306522f909fd6dd3b0077ce3345fef0c7aab`. Number-only references, different title abbreviations, other languages, unpublished material and unindexed filings can escape this screen. [Pinned Gazette corpus](https://github.com/lexifina/india-law/tree/2191306522f909fd6dd3b0077ce3345fef0c7aab/states/tamil-nadu/gazette) · [Match data](data/metrology-repeal-2026-review/repeal-candidates.csv) · [Coverage data](data/metrology-repeal-2026-review/repeal-coverage.csv)

Two pairs show why the schedule ledger retains the enacting series along with the printed identifier. Act 4 items 8 and 168 both have number 4 of 1977, one in the President's Acts series and the other in the Tamil Nadu Acts series. Items 339 and 342 have the same short title in the Tamil Nadu Acts series and refer to distinct enactments, Acts 1 and 15 of 2006. The Department's older District Office Manual reference to the Madras Village Courts Act, 1888 concerns records and is consistent with the repeal savings. The reviewed sources gave no evidence of a fresh proceeding dependent on that repealed Act. [Act 4, item 8](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/116_Ex_IV_2_2026.pdf#page=6) · [Act 4, item 168](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/116_Ex_IV_2_2026.pdf#page=14) · [Act 4, items 339 and 342](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/116_Ex_IV_2_2026.pdf#page=22) · [District Office Manual](https://www.tnurbantree.tn.gov.in/wp-content/uploads/2021/03/DISTRICT-OFFICE-MANUAL-Part-I-and-II.pdf#page=285)

## Checks and scope

The amendment scan ran the omission, appeal disposal and former criminal code name checks over 137 pages of six PDFs, including the Tamil Nadu principal rules and the erratum. These three patterns flagged zero matches. The findings above came from reviewing the forms, comparing successive versions, looking up cross-references in the parent Act and checking whether the printed actions and time limits can coexist. The repeal screen extends Global Law's title-reference method with the dates and enacting series from the State schedule. The Karnataka Gazette of 8 December was still a draft and serves as a publication-status check. [PDF scan results](data/metrology-repeal-2026-review/pdf-scan/analysis.csv) · [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Karnataka draft](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-08.13147/pdf/#page=1)

Lean checks referenced subjects, finite tables, date order and consequences of stated readings. The Gazette review supplies those facts and checks the source history. The national audit remains open across instruments, dates, and jurisdictions beyond the sources recorded in this pass.

## Reproduce this pass

Download and name the six PDFs in the [source manifest](data/metrology-repeal-2026-review/pdf-sources.csv). Put them in `pdfs/`, and make the Tamil Nadu Gazette subtree from the pinned commit available at `gazette/`. From the repository root, use Python with `pypdf` and the PDFKit extractor on macOS.

```sh
audit_data=vulnerabilities/data/metrology-repeal-2026-review
swift vulnerabilities/tools/extract_paginated_pdf_text.swift \
  pdfs/tamil-nadu-repealing-acts-3-and-4-of-2026.pdf
python3 vulnerabilities/tools/scan_tamil_nadu_repeal_titles.py \
  pdfs/tamil-nadu-repealing-acts-3-and-4-of-2026.txt gazette/ replay/ \
  --effective-date 2026-02-23
python3 vulnerabilities/tools/scan_state_amendment_schedules.py \
  "$audit_data/pdf-sources.csv" pdfs/ replay/pdf-scan/ \
  --ocr-tool vulnerabilities/tools/ocr_pages.swift --ocr-cache replay/ocr/
```

Use Lean 4.35.0 and Global Law's `LegalProofs.History` from the revision in the [README](README.md#reproduce-the-flags). Build that module and run `lake env lean -DwarningAsError=true` on [IndiaMetrologyRepeal2026Audit.lean](lean/IndiaMetrologyRepeal2026Audit.lean).
