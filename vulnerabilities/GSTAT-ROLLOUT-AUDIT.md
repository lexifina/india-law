# GST Appellate Tribunal rollout and appeal procedure

This pass records fourteen findings as of 9 December 2026. It compares the Central Goods and Services Tax Act, the Central Goods and Services Tax Rules, the tribunal’s separate procedure rules and corrigendum, Gazette notifications, portal instructions, and a published tribunal order. The [Lean module](lean/IndiaGstatRollout.lean) checks the textual comparisons and worked examples described below. [Procedure rules](https://egazette.gov.in/WriteReadData/2025/262654.pdf#page=32) · [Procedure corrigendum](https://egazette.gov.in/WriteReadData/2025/263949.pdf#page=2) · [CGST rules amendment and forms](https://egazette.gov.in/WriteReadData/2025/266218.pdf#page=49)

## Authority, filing windows, and bench jurisdiction

### 1. The recruitment amendment cites an article omitted in 1956

The 2024 Group C recruitment rules cite the proviso to Article 309. The December 2025 amendment changes the Stenographer Grade II qualification and an Upper Division Clerk deputation criterion and cites the proviso to Article 390. The Constitution records that Article 390 was omitted on 1 November 1956. The Rajya Sabha’s February 2026 record of laying the amendment repeats Article 390. The cited number therefore appears in both the Gazette and the parliamentary record. [2024 rules](https://egazette.gov.in/WriteReadData/2024/254866.pdf#page=12) · [2025 amendment](https://egazette.gov.in/WriteReadData/2025/268786.pdf#page=2) · [Constitution, Article 390 entry](https://www.legislative.gov.in/static/uploads/2025/07/359f70a69695affb9d72f8393102bd2e.pdf#page=557) · [Rajya Sabha record](https://cms.rajyasabha.nic.in/UploadedFiles/Debates/OfficialDebatesDatewise/Floor/270/1022026/10022026.pdf#page=16)

**Lean.** `the_staff_amendment_and_laying_record_name_an_omitted_article` compares the three article numbers and checks the amendment’s citation against the omitted article in the model. It assumes the published citations and leaves the legal effect of the amendment open.

### 2. The portal still displays a filing phase that the tribunal revoked

The public filing page says only documents within a range ending 31 January 2022 can be filed under a presidential order. The spaces for its number and date are blank. The accompanying eligibility message also uses blanks. The official order of 16 December 2025 revoked staggered filing from 18 December and preserved earlier filings. The public instructions therefore still describe a restrictive filing phase after its revocation. The comparison concerns the displayed text and leaves actual eligibility decisions on the portal open. [Filing portal](https://efiling.gstat.gov.in/mainPage.drt) · [Revocation order](https://efiling.gstat.gov.in/downloads/manual/presidentialorder.pdf#page=1)

**Lean.** `the_portal_names_a_blank_order_and_retains_the_earlier_filing_range` checks that the order number was blank and that a 2026 document falls after the displayed range, with the revocation predating the observation. It assumes the public page text and the date shown in the revocation order.

### 3. The July banner omits the limits of the extension

The filing portal presents 31 July 2026 as the last date under section 112. S.O. 3502(E) sets that date for taxpayer appeals where the order was communicated before 1 May and departmental applications where the order was passed before 1 February. It retains the ordinary three-month or six-month period for the respective later cohorts. In the ordinary taxpayer route, an order communicated on 5 July can therefore have an October calculation. The portal also retains the July notice for recording an intent to file. These displays give the transitional date without explaining the separate ordinary periods. [Portal notice](https://efiling.gstat.gov.in/mainPage.drt) · [S.O. 3502(E)](https://egazette.gov.in/WriteReadData/2026/273941.pdf#page=2)

**Lean.** `an_ordinary_taxpayer_window_can_extend_past_the_portal_banner` places a hypothetical 5 July communication after the taxpayer cutoff and checks the October result against 31 July. It assumes a three-calendar-month calculation for that example and leaves service, holidays, and any other filing conditions open.

### 4. The scrutiny instruction has different years in its header and signature

The scrutiny instructions linked as 10 March 2026 have 10 March 2025 in their typed date. A handwritten date appears alongside the signature and at the file reference as 10 March 2026. The President’s 14 May 2026 extension refers to 10 March 2026 and continues the instructions through 31 December 2026. The typed date places the document before the April 2025 procedure rules, while the signed and incorporated date places it afterwards. [Scrutiny instructions](https://efiling.gstat.gov.in/downloads/manual/presidentialorder_10-03-26.pdf#page=1) · [May extension](https://efiling.gstat.gov.in/downloads/manual/instructionsextended.pdf#page=1) · [Procedure rules](https://egazette.gov.in/WriteReadData/2025/262654.pdf#page=32)

**Lean.** `the_extended_scrutiny_memo_has_two_different_printed_dates` compares the header date with the handwritten and incorporated dates. It assumes the dates visible on the documents and checks their order against the date of the procedure rules.

### 5. The bench order omits the exact ₹50 lakh boundary

Section 109(8) allows a single Member to hear qualifying appeals involving at most ₹50 lakh, subject to the absence of a question of law, approval, and prescribed conditions. The 14 May bench order describes that eligibility as less than ₹50 lakh. An appeal at exactly ₹50 lakh meets the statutory monetary condition and falls outside the wording of the order. The order also puts matters before a Division Bench first. The statute gives a discretion to use a single Member. [Section 109(8)](https://taxinformation.cbic.gov.in/content-page/explore-act/1000386/1000001) · [May bench order](https://efiling.gstat.gov.in/downloads/manual/creation-of-Benches-to-the-members.pdf#page=1)

**Lean.** `fifty_lakh_meets_the_statute_but_misses_the_may_order_description` checks the two monetary comparisons at ₹50 lakh. It assumes the other eligibility conditions for the example and leaves assignment of a particular appeal open.

### 6. The Principal Bench notification joins distinct case classes with “and”

S.O. 4219(E) describes three classes for exclusive Principal Bench jurisdiction. They concern identical legal issues before multiple State Benches, cases involving specified Integrated GST Act provisions, and cases involving section 20 of the Central GST Act. The last two entries are joined with “and.” A case raising a specified Integrated GST issue can fit that class without raising a section 20 issue or already being before two State Benches. Reading the list as three independent classes fits its description of classes. A cumulative reading gives a different result for the same case. [Section 109(5)](https://taxinformation.cbic.gov.in/content-page/explore-act/1000386/1000001) · [S.O. 4219(E)](https://egazette.gov.in/WriteReadData/2025/266215.pdf#page=2)

**Lean.** `the_principal_bench_list_changes_scope_when_read_conjunctively` checks the two readings for a case that fits only the Integrated GST class. It uses the stated case facts as assumptions and leaves the legal construction of the notification open.

## Filing requirements and forms

### 7. The copies instruction points to a sub-rule that does not exist

Rule 18(2) refers to the number of copies in sub-rule 21. Rule 18 has three sub-rules. Rule 21 separately lists supporting documents and allows the Tribunal to require copies at its discretion. Rule 32 correctly cites Rule 21 for documents. The sub-rule reference in Rule 18(2) gives neither a valid local address nor a fixed copy count. [Rules 18 and 21](https://egazette.gov.in/WriteReadData/2025/262654.pdf#page=37) · [Rule 21 continuation](https://egazette.gov.in/WriteReadData/2025/262654.pdf#page=38) · [Rule 32](https://egazette.gov.in/WriteReadData/2025/262654.pdf#page=40)

**Lean.** `the_copies_instruction_points_to_an_absent_subrule` checks the cited number against Rule 18’s numbered sub-rules and the separate Rule 21 address. It assumes the published numbering and leaves any case-specific direction on copies open.

### 8. The documents rule alternates between attestation and certification

The proviso to Rule 21(1) calls for an attested copy instead of a certified copy for a Commissioner-directed application. Rule 21(2) calls for a certified copy when describing final acknowledgement and supplies no express exception for those applications. Rule 2(f) gives certification several routes, including authentication by an authorised representative. The special proviso can qualify the general language, or an attestation can meet an authentication route in a particular case. The wording leaves ambiguity about an attested copy that falls outside the separate definition. [Certification definition](https://egazette.gov.in/WriteReadData/2025/262654.pdf#page=33) · [Rule 21](https://egazette.gov.in/WriteReadData/2025/262654.pdf#page=38)

**Lean.** `an_attested_only_copy_meets_one_limb_of_the_documents_rule` checks a copy classified as attested only against the two express labels. It assumes the copy does not also qualify as certified.

### 9. The procedure rules give different signing instructions for a represented party

Rule 20(3) permits the appellant, applicant, respondent or authorised representative to sign and verify an appeal or application. Rule 22 calls for the representative’s endorsement and party signature and verification. The 14 May scrutiny instructions ask for one verification and digital signature of the appellant. These provisions describe different combinations for a represented appeal. [Rule 20(3)](https://egazette.gov.in/WriteReadData/2025/262654.pdf#page=37) · [Rule 22](https://egazette.gov.in/WriteReadData/2025/262654.pdf#page=38) · [May scrutiny instructions](https://efiling.gstat.gov.in/downloads/manual/instructionsextended.pdf#page=2)

**Lean.** `a_representative_signature_satisfies_rule20_without_satisfying_rule22` applies the printed signature alternatives to a represented appellant whose representative alone signs and verifies. It leaves any separate electronic signature requirements and reconciliation of the two rules open.

### 10. The authority field in APL-05 points to a date

Item 11 of GST APL-05 asks for details of the authority that passed the order identified at item 9. Item 9 records the date of communication. Item 10 identifies the earlier order challenged before the Appellate or Revisional Authority. Item 8 already asks separately for the authority that passed the order under appeal. The literal reference in item 11 therefore fails to identify an order. [Items 8–10](https://egazette.gov.in/WriteReadData/2025/266218.pdf#page=63) · [Item 11](https://egazette.gov.in/WriteReadData/2025/266218.pdf#page=64)

**Lean.** `the_authority_field_cites_the_date_instead_of_the_earlier_order` checks the printed field number against the field for the communication date and the earlier-order field. It assumes the Gazette layout and leaves the implementation of the online form open.

### 11. One APL-05 caption mixes admitted and disputed tax

Section 112(8) distinguishes the admitted amount payable in full from the percentage calculated on the remaining tax in dispute. Item 21(a) of APL-05 uses disputed tax for the percentage. Item 21(b) describes the base as disputed admitted tax and cess. Treating both labels as conditions would exclude amounts classified in only one of the two categories. This is a discrepancy within the form as well as with the statutory calculation. [Section 112 amendment](https://egazette.gov.in/WriteReadData/2024/256436.pdf#page=64) · [APL-05 item 21(a)](https://egazette.gov.in/WriteReadData/2025/266218.pdf#page=65) · [Item 21(b)](https://egazette.gov.in/WriteReadData/2025/266218.pdf#page=66)

**Lean.** `requiring_the_deposit_base_to_be_disputed_and_admitted_changes_it` uses ₹10,000 admitted and ₹90,000 disputed as distinct portions. It compares the two bases for the ten per cent calculation. It assumes the example amounts and tests that percentage component only.

### 12. The rectification application rule gives a shorter period

Section 113(3) refers to an apparent error brought to the Tribunal’s notice within three months of the order. Rule 108(2) requires an online application for rectification within one month of the final order. Rule 108(1) describes clerical mistakes and accidental slips, which can be read as a narrower class than the statutory provision. Where a clerical error also qualifies as an apparent error, it can be raised within the statutory period after the ordinary online application period has elapsed. [Section 113(3)](https://www.indiacode.nic.in/bitstream/123456789/15689/5/A2017-12.pdf#page=87) · [Rule 108](https://egazette.gov.in/WriteReadData/2025/262654.pdf#page=55)

**Lean.** `a_rectification_request_can_be_after_the_rule_window_but_within_the_act` compares a two-month example with the two stated periods. It assumes the error falls within both descriptions and leaves extensions and the form of notice open.

### 13. The nonparty copy fee gives a price with an unfinished reference

Item 5 of the GSTAT fee schedule states ₹5 per page for a certified copy of a final order to someone other than a party. Its description ends with a reference to a rule and gives no number. Rule 103(3) expressly addresses copies to the parties. The June corrigendum corrects a different fee row, covering interlocutory applications. The route for a nonparty copy therefore still has an unfinished cross-reference in the schedule. [Fee schedule](https://egazette.gov.in/WriteReadData/2025/262654.pdf#page=63) · [Rule 103(3)](https://egazette.gov.in/WriteReadData/2025/262654.pdf#page=53) · [Corrigendum](https://egazette.gov.in/WriteReadData/2025/263949.pdf#page=2)

**Lean.** `the_nonparty_copy_fee_lists_an_amount_without_a_rule_number` checks the published price and the missing rule identifier. It assumes the wording of the fee row and leaves the authority for granting a particular copy open.

### 14. An issued tribunal summary cites the first-appeal rule

The September 2025 notification places GSTAT’s APL-04A summary under CGST Rule 113(2). Rule 113(1) is the first Appellate Authority’s summary provision for APL-04. The published Surat Bench summary in APL/59/SRT/2026 bears the APL-04A label but references rules 113(1) and 115. The tribunal’s Rule 115(6) separately concerns uploading the summary. The issued header points to the wrong sub-rule for the form itself. [Prescribed APL-04A](https://egazette.gov.in/WriteReadData/2025/266218.pdf#page=61) · [First-appeal Rule 113(1)](https://cbic-gst.gov.in/pdf/05052020-CGST-Rules-2017-Part-A-Rules.pdf#page=120) · [Surat Bench summary](https://cis.gstat.gov.in/gstat/scrutiny/readpdf.php?path=Efile_Document%2FGSTAT_Documents%2FCIS_Documents%2Fcasedoc%2Forders%2F2026124201000052%2F37945859+order.pdf#page=1)

**Lean.** `an_issued_tribunal_summary_cites_the_first_appeal_rule` compares the first citation in the published header with the two CGST sub-rule addresses. It assumes the published heading and leaves the order’s legal effect open.

## Coverage and replication

The [source manifest](data/gstat-rollout/sources.csv) records the PDFs and public filing page used for the replay. The [page inventory](data/gstat-rollout/pdf-coverage.csv) records the selected pages and text coverage, and the [numbered index](data/gstat-rollout/numbered-index.csv) locates all 124 procedure rules, the 16 tribunal forms and registers, and five CGST forms. The [rule references](data/gstat-rollout/rule-references.csv) screen explicit addresses. The [public portal excerpts](data/gstat-rollout/portal-statements.csv) record the four filing statements checked against the official orders.

The [corpus screen](data/gstat-rollout/corpus-coverage.csv) searched 69,900 pinned legislative and regulator texts for GSTAT references and recorded [57 matching documents](data/gstat-rollout/corpus-mentions.csv). The July reconstitution order reproduced on the tribunal’s site is dated 29 July and states that its classifications apply from 1 August. The December date on the notice page is the website listing date. The June 2025 corrigendum also resolves several apparent errors in the original procedure text, including a different fee row and an earlier form reference. [Tribunal notice page](https://gstat.gov.in/whats-new/35) · [Procedure corrigendum](https://egazette.gov.in/WriteReadData/2025/263949.pdf#page=2)

Save the source files under the names in the manifest and use [extract_paginated_pdf_text.swift](tools/extract_paginated_pdf_text.swift) to produce page-marked companions for the PDFs. Run the scanner from the repository root with the pinned corpus, source directory, manifest and output directory.

```sh
python3 vulnerabilities/tools/scan_gstat_rollout.py \
  /path/to/india-corpus /path/to/gstat-sources \
  vulnerabilities/data/gstat-rollout/sources.csv /path/to/results
```
