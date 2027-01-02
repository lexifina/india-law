# Tamil Nadu planning and Panchayat authorities

This pass checks planning, land conversion and building legislation through 10 December 2026, and traces 494 Gazette citations from 477 records in the pinned India Law corpus. The strongest drafting issue is a missing row for channels exactly one metre wide in the December building rules. Three Gazette notices use the wrong year in the principal Act number. A government compilation also changes the statutory reference for public notice.

## Method and coverage

The [enabling-authority scan](tools/scan_cross_act.py) screened 65,332 Gazette and regulator records at India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. This pass takes the rows originally outside the parent Act index whose titles match the planning Act, two planning amendments or the Panchayats Act. It checks 34 printed section and subsection locators, including abbreviated planning titles and one joined Panchayats title. Each matching row has a page-level source. Identifying the provision leaves delegated authority, compliance with publication duties and the validity of individual instruments to the separate legal review.

The source check uses 50 selected pages from 22 checksummed PDFs and verifies 47 wording anchors. The substantive review compares enactments, commencement notices, the text of amendments and a High Court order. It checks savings, statutory substitution and provisions that supply a rule omitted from an annex or summary. The report records readings from the page images where a printed digit or inequality matters. [Citation ledger](data/tamil-nadu-planning-authority/authority-resolutions.csv) · [Sources and fingerprints](data/tamil-nadu-planning-authority/sources.csv) · [Wording anchors](data/tamil-nadu-planning-authority/checked-anchors.csv)

| Act | Gazette citation rows |
| --- | ---: |
| Tamil Nadu Town and Country Planning Act, 1971 (Act 35 of 1972) | 344 |
| Tamil Nadu Town and Country Planning (Second Amendment) Act, 2018 (Act 30 of 2018) | 1 |
| Tamil Nadu Town and Country Planning (Amendment) Act, 2025 (Act 38 of 2025) | 1 |
| Tamil Nadu Panchayats Act, 1994 (Act 21 of 1994) | 148 |

## Findings and checks

### TP01. The planning Act compilation points to section 36 in place of the public notice provision

The government print reproduced by PRS gives sections 26, 28 and 30 in section 32(3) for periodic modifications of regional or master plans. The CAG-hosted compilation prints 36, 28 and 30. Section 26 concerns notice of a draft plan. Section 36 concerns land needed for a development plan. The page images differ, so the discrepancy is in the compilation. The independent variation power in section 32(4) and the detailed-plan procedure in section 33 use separate language. [Government print, section 32](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1972/1972Tamil%20Nadu35.pdf#page=48) · [CAG compilation, section 32](https://cag.gov.in/uploads/media/tntcp-act-20200726071405.pdf#page=35) · [CAG compilation, sections 26–27](https://cag.gov.in/uploads/media/tntcp-act-20200726071405.pdf#page=33) · [CAG compilation, section 36](https://cag.gov.in/uploads/media/tntcp-act-20200726071405.pdf#page=37)

**Lean** · `cag_changes_the_first_reference_for_plan_modifications` checks both three-item reference lists and their inequality. It assumes the image transcriptions and the identification of section 32(3) in each source.

### TP02. Section 35(i) still names the former Panchayats Act

Section 35(i) of the planning Act names the Tamil Nadu Panchayats Act, 1958 among the laws whose provisions a development plan may propose to suspend, restrict or modify. Section 255(1) of the 1994 Act repeals the 1958 Act. Section 254(iv) supplies the successor reference when applying the listed instruments to a constituted Panchayat, subject to the introductory conditions in section 254. The planning provision also refers generally to current local-authority law. The named reference is stale and the statutory reading can reach the successor Act. [Government print, section 35(i)](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1972/1972Tamil%20Nadu35.pdf#page=49) · [CAG compilation, section 35(i)](https://cag.gov.in/uploads/media/tntcp-act-20200726071405.pdf#page=36) · [1994 Act, sections 254–255](https://indiacode.gov.in/server/api/core/bitstreams/a1da7428-e925-4354-864a-6289f813f85e/content#page=149)

**Lean** · `section_35_names_the_repealed_panchayats_act` matches the named year to the repealed Act and distinguishes it from the successor year. It assumes the printed Act identities and the repeal read from section 255. The conditions on statutory substitution remain a legal question.

### TP03. The October 2025 Gazette appoints the preceding day for commencement

Act 38 of 2025 provides for appointed commencement. Extraordinary Gazette 667 of 29 October prints 28 October 2025 as the appointed day. The next notification on the same page designates the Single Window Portal under section 47-A(1). The difference is a day between the appointed date and the masthead and raises a publication question for actions on the earlier day. The 2018 second amendment has its own appointed date of 24 December 2019. [Act 38, section 1(2)](https://www.stationeryprinting.tn.gov.in/extraordinary/2025/263_Ex_IV_2_2025.pdf#page=31) · [Both October 2025 notices](https://www.stationeryprinting.tn.gov.in/extraordinary/2025/667_Ex_II_2_2025.pdf#page=1) · [December 2019 commencement Gazette](https://archive.org/download/in.gazette.tamilnadu.2019-12-24.Extraordinary_473_Part-II_Section-2/Extraordinary_473_Part-II_Section-2.pdf#page=1)

**Lean** · `october_gazette_names_an_earlier_start_and_a_separate_portal_power` compares the appointed and publication dates and distinguishes the two notification locators. It assumes the Gazette dates and the printed locators. The legal effect of earlier commencement is separate.

### TP04. The bill describes two full-time posts and the amendment specifies appointment and rank

The 2026 bill describes a full-time chair and member-secretary. Section 2 of Act 14 of 2026 makes the chair a Government appointee, retains the Additional Collector rank threshold for the member-secretary while removing the district qualifier, and gives the majority-district Collector a separate seat. The amending text specifies no full-time condition for either post. Separate appointment terms may address working time. [Statement of Objects and Reasons](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/366_Ex_IV_1_2026.pdf#page=3) · [Former section 9-F roles](https://www.stationeryprinting.tn.gov.in/extraordinary/2025/263_Ex_IV_2_2025.pdf#page=31) · [Amended section 9-F roles](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/397_Ex_IV_2_2026.pdf#page=2)

**Lean** · `bill_describes_two_full_time_posts_where_amending_text_requires_none` compares the express full-time conditions in the two specified passages. It assumes the wording comparison and the reading that appointment and rank alone impose no express full-time term.

### TP05. Existing permissions are saved on establishment of the new authority

Section 112-A ties dissolution of the former local planning authority and transfer of its functions to establishment of an Urban Development Authority for that area. A permission granted by the former authority is deemed granted by the new authority and continues until superseded. Commencement of the amending Act and establishment of a particular authority have separate triggers. [Section 112-A, including clause (iii)(a)](https://www.stationeryprinting.tn.gov.in/extraordinary/2025/263_Ex_IV_2_2025.pdf#page=34) · [Act commencement](https://www.stationeryprinting.tn.gov.in/extraordinary/2025/667_Ex_II_2_2025.pdf#page=1)

**Lean** · `section_112a_saves_an_existing_permission_until_supersession` checks the stated savings rule for a prior permission before establishment, on establishment and after supersession. It assumes the statutory conditions are represented by those three inputs and the old authority actually granted the permission. The model concerns continuity by this clause.

### TP06. The wet-land concurrence procedure changes on 5 November 2026

Act 38 retained the District Collector's additional prior concurrence for wet land in section 47-A(2). Act 14 removes that proviso and substitutes the Director in the wet-land provision in subsection (3). On 5 November the amended rule 4(a) requires the Director to obtain no-objection certificates from the Revenue Divisional Officer, Joint Director of Agriculture and Water Resources Executive Engineer. The same rules add the wet-land filing documents and omit rule 6. The local authority still grants permission under section 47-A(2). [Section 47-A(1) and (2)](https://www.stationeryprinting.tn.gov.in/extraordinary/2025/263_Ex_IV_2_2025.pdf#page=33) · [Act 14, section 3](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/397_Ex_IV_2_2026.pdf#page=2) · [5 November commencement](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/476_Ex_II_2_2026.pdf#page=1) · [Amended rule 4(a) and omitted rule 6](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/477_Ex_III_1a_2026.pdf#page=2)

**Lean** · `wet_land_concurrence_changes_on_the_appointed_day` checks which wet-land procedure the model assigns on 4 and 5 November. It assumes the two readings and uses the appointed date as the switch. The three no-objection certificates are prerequisites in the post-change procedure.

### TP07. The dry-land automatic no-objection clock ended before the wet-land amendment

The March 2025 rule provided for online issuance of the dry-land no-objection certificate if the Joint Director of Agriculture failed to issue it within 30 days. The November 2025 publication reduced this to 21 days. On 3 August 2026 the Gazette published a replacement for the whole clause. The Director decides on prior concurrence after reviewing the documents submitted under rule 3(2). The prior automatic clock is absent from the substitute clause. [30-day version of rule 4(b)](https://www.stationeryprinting.tn.gov.in/extraordinary/2025/143_Ex_III_1a_2025.pdf#page=2) · [21-day amendment](https://www.stationeryprinting.tn.gov.in/gazette/2025/44_III_1a_2025.pdf#page=2) · [August 2026 substitute clause](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/338_Ex_III_1a_2026.pdf#page=1)

**Lean** · `dry_land_rule_shortens_then_removes_the_automatic_clock` checks the deadline at the three publication dates. It assumes those readings and uses publication as the switch for this model of rule 4(b). Pending files and any independent timing rule fall outside its scope.

### TP08. The final building rules distinguish three transition cases

Rule 73 uses the existing rules for an application with a demand letter sent before notification. A pending application under scrutiny without a demand letter gives the applicant the choice of old or new rules. Applications received from notification use the new rules. Rule 74(4) separately protects construction under valid approved plans and addresses completed buildings awaiting a completion certificate. [Published rules 73 and 74](https://www.stationeryprinting.tn.gov.in/extraordinary/2019/43_Ex_III_1a.pdf#page=75)

**Lean** · `final_building_transition_gives_pending_applicants_different_options` classifies the three situations using receipt and demand-letter timing. It assumes that the modeled application without a demand letter is under scrutiny. It checks the choice in rule 73 and leaves the separate facts for rule 74 to source review.

### TP09. Third-party industrial eligibility repeats the floor-area limit and omits the height limit

The October 2026 amendment places the White or Green category industrial height cap of 18.30 m in rule 2(105-E)(c). Annexure XXVIII(I)(1)(c) repeats the category, layout and 2,500 m² floor space index limit. Its eligibility paragraph omits the height cap. The definition supplies the cap when the scheme is read as a whole. The October third-party route uses rule 6(1-B). The December self-certification amendment changes rule 6(1-A). [Rule 2 definition](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/441_Ex_III_1a_2026.pdf#page=1) · [Annexure XXVIII eligibility](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/441_Ex_III_1a_2026.pdf#page=2) · [December route](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/513_Ex_III_1a_2026.pdf#page=1)

**Lean** · `industrial_height_appears_in_the_definition_and_is_absent_from_annex_eligibility` checks that the rule's modeled height limit is 1,830 cm and that the named eligibility clause supplies none. It assumes the comparison is limited to those paragraphs.

### TP10. The channel buffer table omits an exact one-metre width

Annexure XXVI heading IV, item (1)D(iv), specifies a one-metre buffer for a channel narrower than one metre and a three-metre buffer for a channel wider than one metre. Both inequalities are strict in the Gazette image. Neither row supplies a buffer at exactly one metre. An applicable general rule or official interpretation could still resolve the buffer for a specific project. [Gazette 513, channel buffer table](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/513_Ex_III_1a_2026.pdf#page=3)

**Lean** · `one_metre_is_missing_from_the_channel_buffer_table` applies the two literal comparisons at 99, 100 and 101 cm and checks that the middle case returns no value. It assumes the table's printed bounds and treats the measurement as exact. It certifies the table's boundary gap.

### TP11. The CAG compilation carries the extended section 113-A date

The CAG-hosted text prints 31 March 2002 in section 113-A(1). In its judgment of 23 August 2006 in *Consumer Action Group v. State of Tamil Nadu*, the Madras High Court held the later extensions unconstitutional as applied to post-28 February 1999 construction and directed review of pending original-scheme applications against the February 1999 boundary. The report records that judgment's direction and the contrary date in the compilation. The outcome of a current application depends on the applicable orders and its facts. [CAG compilation, section 113-A](https://cag.gov.in/uploads/media/tntcp-act-20200726071405.pdf#page=73) · [Madras High Court, paragraph 32](https://ecourtsindia.com/cnr/HCMA010687542000/truecopy/order-1.pdf#page=23) · [Judgment transcription](https://www.casemine.com/judgement/in/560901d4e4b0149711157964)

**Lean** · `printed_113a_date_differs_from_the_courts_original_scheme_date` orders the two dates and checks agreement between the original-scheme date and the date used in the direction. It assumes the compilation and judgment readings and models the historical date difference.

### TP12. Section 113-C includes the separate 1 July 2007 construction cutoff

Act 36 of 2012 inserts section 113-C. It allows the Government to grant exemptions for buildings developed on or before 1 July 2007, subject to statutory factors, guidelines and payment. The final 2017 Guidelines repeat the inclusive construction cutoff. The cutoff concerns the date of development. Issuing a final order depends on the rest of the scheme and applicable court orders. [Section 113-C](https://www.stationeryprinting.tn.gov.in/extraordinary/2012/322-Ex-IV-2.pdf#page=16) · [Final Guidelines, definition of buildings](https://www.stationeryprinting.tn.gov.in/extraordinary/2017/186_Ex_III_1a.pdf#page=1)

**Lean** · `section_113c_includes_its_own_construction_cutoff` checks the day before, the cutoff day and the day after, and distinguishes that cutoff from the earlier section 113-A date. It assumes the inclusive wording and compares calendar labels.

### TP13. Three Gazette recitals print Act 35 of 1971

The 2018 amendment to the unapproved layout and plot regularisation rules and two later Hosur plan variation notices cite sections of the Town and Country Planning Act, 1971. All three images print the principal identifier as Act 35 of 1971. The 1971 short-title year and the 1972 Act number year are distinct. Another notice in the 2020 issue uses the correct year. Sections 113 and 122 for the 2018 rules and section 32(4) for the Hosur notices provide matching locators in the correctly identified Act. [SRO A-24(a)/2018](https://www.stationeryprinting.tn.gov.in/extraordinary/2018/158_Ex_III_1a.pdf#page=1) · [VI(1)/429/2019](https://www.stationeryprinting.tn.gov.in/gazette/2019/36_VI_1.pdf#page=2) · [VI(1)/97/2020](https://www.stationeryprinting.tn.gov.in/gazette/2020/9_VI_1.pdf#page=4) · [Correct identifier in the same Gazette](https://www.stationeryprinting.tn.gov.in/gazette/2020/9_VI_1.pdf#page=5) · [Act 35 of 1972 in the amending Act](https://www.stationeryprinting.tn.gov.in/extraordinary/2025/263_Ex_IV_2_2025.pdf#page=31)

**Lean** · `three_gazette_recitals_put_the_short_title_year_in_the_act_number` checks that the three printed identifiers agree with the principal Act on the Act number and differ on its year. It assumes the printed values and the identity of the cited Act. The match on sections comes from the separate source check.

## Reproduce and interpret the results

Download the PDFs listed in `sources.csv` under their manifest names and extract UTF-8 text to adjacent `.txt` files with a `--- PDF N ---` marker before each one-based page. The extractor and pinned Git commands are described in the [expanded audit](EXPANDED-AUDIT.md) and the [securities authority audit](SECURITIES-AUTHORITY-AUDIT.md#verification-and-reproduction). Run the scanner with the two source paths followed by the checked-in manifests and an output directory.

```sh
python vulnerabilities/tools/scan_tamil_nadu_planning_authority.py \
  cross-act-repro/authority.csv documents \
  vulnerabilities/data/tamil-nadu-planning-authority tn-planning-repro

lake env lean -DwarningAsError=true /path/to/india-law/vulnerabilities/lean/IndiaTamilNaduPlanningAuthorities.lean
```

The Lean file contains one theorem per numbered entry. The page readings and court history supply the premises. The proofs certify the modeled comparison or branch and are independent of the legal validity of a particular decision. The checked nationwide totals remain 7,030 Global Law detector candidates over 102,255 pinned records, 1,162 cross-Act candidates and 202 enabling-authority locator flags. All 29 upstream detector tests passed. [Lean proofs](lean/IndiaTamilNaduPlanningAuthorities.lean) · [Detector methods and reproduction commands](EXPANDED-AUDIT.md)

The eleven Gazette authority passes have checked 7,918 of 19,334 originally unindexed citation rows. 11,416 rows are still open in this defined queue. The count measures citation review in the pinned corpus. Older municipal Acts and local Gazette notices outside this pass, other Gazette citations and unindexed Acts, rules or amendment histories can contain further defects.

AI assisted with screening, drafting and formalization.
