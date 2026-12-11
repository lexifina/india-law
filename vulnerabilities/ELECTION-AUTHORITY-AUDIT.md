# Election-law authority audit

This audit through 10 December 2026 documents 20 findings and checks. It resolves 403 previously unindexed citation rows from 400 Gazette records across eight Acts. The ledger records 351 ordinary section-address matches, 24 historical locators, 15 suffix restorations, four year readings corrected from images, six citations to a missing subsection, two printed Act-number discrepancies and one issue-date mismatch that also required restoring a suffix. The address review and the individual findings have different evidence requirements. [Citation ledger](data/election-authority/authority-resolutions.csv) · [Act totals](data/election-authority/authority-totals.csv) · [Parent addresses](data/election-authority/parent-addresses.csv) · [Lean proofs](lean/IndiaElectionAuthorities.lean)

## Gazette and historical references

### EL01. Four apparent year discrepancies come from the text layer

The 1957 rules notice, the 1959 returning-officer notice and the January 1971 notice all visibly print the 1951 Act. Their text layers use 1961. The February 1956 Manipur notice visibly prints XLIII of 1950 where its text layer reads XLIII of 1960. [1957 image](https://archive.org/download/in.gazette.e.1957.1013/E-2155-1957-328-A-98252.pdf#page=1) · [1959 image](https://archive.org/download/in.gazette.e.1959.233/E-2000-1959-0028-90144.pdf#page=2) · [1971 image](https://archive.org/download/in.gazette.e.1971.498/E-1385-1971-0034-61844.pdf#page=1) · [1956 image](https://archive.org/download/in.gazette.e.1956.220/E-2180-1956-0025-99436.pdf#page=1)

**Lean** · `four_gazette_images_correct_the_extracted_years` compares the four transcribed image and text-layer readings.

### EL02. Two historical notices give incorrect Act identifiers

The November 1956 Assam notice S.R.O. 2720 prints XLII of 1951. The companion notices on the same page use XLIII of 1951. S.O. 926 in February 1971 prints 43 of 1051. Act 43 of 1951 is the Act identified by the full short title in both recitals. [Assam Gazette](https://archive.org/download/in.gazette.e.1956.208/E-2191-1956-0350-100394.pdf#page=1) · [February 1971 Gazette](https://archive.org/download/in.gazette.e.1971.617/E-1385-1971-0153-61963.pdf#page=1) · [Principal Act](https://www.legislative.gov.in/static/uploads/2025/07/bc1af8cb87510787b60a5801af2c36a8.pdf#page=8)

**Lean** · `two_historical_recitals_give_wrong_act_identifiers` compares the two printed number-and-year pairs with the principal Act identifier. It leaves the effect of the discrepancies open.

### EL03. Sixteen apparent section 13 citations include a bracketed suffix

The notices identify section 13(B) for electoral registration officers or section 13(C) for assistant electoral registration officers. The initial scan stopped at the number 13. The review recovered three B suffixes and thirteen C suffixes in the 16 citation rows. This includes the Goa row with the issue-date mismatch described below. [Section 13B](https://www.legislative.gov.in/static/uploads/2025/07/ac33f0f2d5331c5a00d5c944e8bfe29c.pdf#page=10) · [Section 13C](https://www.legislative.gov.in/static/uploads/2025/07/ac33f0f2d5331c5a00d5c944e8bfe29c.pdf#page=11) · [Example with B](https://www.stationeryprinting.tn.gov.in/extraordinary/2023/237_Ex_V_4_2023.pdf#page=1) · [Example with C](https://goaprintingpress.gov.in/downloads/2324/2324-12-SII-EOG-1.pdf#page=1)

**Lean** · `the_spaced_labels_resolve_to_sections_13b_and_13c` checks the size and allowed suffixes of the transcribed list.

### EL04. The Goa September link and archive copy carry the October issue

The pinned record labels the issue 26 September 2023. Its publisher URL and its archive PDF return the same bytes as the PDF at the 26 October issue URL. All three copies identify Series II No. 30 dated 26 October. The ledger therefore records the section 13C address in the recovered copy and the mismatch in issue identity. [September URL](https://goaprintingpress.gov.in/downloads/2324/2324-26-SII-EOG-1.pdf#page=1) · [Archive copy](https://archive.org/download/in.goa.egaz.2324-26.SII/2324-26-SII-EOG-1.pdf#page=1) · [October URL](https://goaprintingpress.gov.in/downloads/2324/2324-30-SII-EOG-1.pdf#page=1)

**Lean** · `the_september_goa_record_and_the_two_october_copies_differ` compares the dates transcribed from the record and copies. File equality was checked independently.

### EL05. The old roll-appointment references predate the current section 22

The 1950 Gazette uses section 22A(1) for the first electoral rolls. Notices from 1952 through early 1956 use section 22(1) to designate registration officers under the earlier structure. The current designation is in section 13B(1). The consolidation records the 1956 substitution of the relevant block and the further 1958 substitution that gives section 22 its current correction-of-entries text. [First-roll notice](https://archive.org/download/in.gazette.e.1950.67/E-2349-1950-0000-108978.pdf#page=1) · [Officer designation](https://archive.org/download/in.gazette.e.1956.220/E-2180-1956-0025-99436.pdf#page=1) · [Section 13B](https://www.legislative.gov.in/static/uploads/2025/07/ac33f0f2d5331c5a00d5c944e8bfe29c.pdf#page=10) · [Substitution notes](https://www.legislative.gov.in/static/uploads/2025/07/ac33f0f2d5331c5a00d5c944e8bfe29c.pdf#page=14)

**Lean** · `current_roll_correction_does_not_supply_the_early_appointment_addresses` checks the historical and current locators used in the source reading.

### EL06. A 1952 tribunal decision quotes the former section 18(1)(b)

The December 1952 Gazette reproduces a tribunal decision concerning a Governor’s notice under section 18(1)(b) of the 1951 Act. The notice called on elected Assembly members to elect Legislative Council members. The 1956 amendment replaced Part III, including its former section 18. The citation belongs to the historical notice quoted in the decision. [Tribunal decision and quoted notice](https://archive.org/download/in.gazette.e.1952.269/E-2295-1952-0480-106928.pdf#page=2) · [Part III substitution note](https://www.legislative.gov.in/static/uploads/2025/07/bc1af8cb87510787b60a5801af2c36a8.pdf#page=15)

**Lean** · `the_tribunals_quoted_council_notice_uses_a_historic_address` compares the recorded historical address with the listed current council-election provisions.

### EL07. Returning-officer designation moved from section 20 to section 21

The 1952–1955 notices in the cohort designate returning officers under former section 20. The 1956 amendment replaced sections 20 and 21, placing designation in section 21. Current section 22 makes a separate provision for assistants. Its subsection (2) restricts scrutiny of nominations by an assistant to cases where the returning officer is unavoidably prevented from doing it. [Historical designation](https://archive.org/download/in.gazette.e.1952.423/E-2286-1952-0025-106022.pdf#page=1) · [Substitution](https://archive.org/download/in.gazette.e.1956.637/E-2173-1956-0036-99148.pdf#page=5) · [Sections 21–22](https://www.legislative.gov.in/static/uploads/2025/07/bc1af8cb87510787b60a5801af2c36a8.pdf#page=18)

**Lean** · `designation_moved_and_assistant_scrutiny_has_a_separate_condition` checks the distinct designation numbers and the modeled scrutiny condition in cases with and without the specified impediment. It assumes the assistant has been duly appointed.

### EL08. The earlier extension notice used two subsections of section 153

The December 1951 Gazette records an Election Commission extension under section 153(1) and a Presidential amendment under section 153(2). Section 78 of the 1956 Second Amendment Act replaced that structure with a single, unnumbered section 153 giving extension power to the Commission. The commencement Gazette appoints 28 August 1956. [Two-step extension](https://archive.org/download/in.gazette.e.1951.205/E-2436-1951-0217-112468.pdf#page=1) · [Replacement text](https://archive.org/download/in.gazette.e.1956.637/E-2173-1956-0036-99148.pdf#page=30) · [Commencement](https://archive.org/download/in.gazette.e.1956.621/E-2187-1956-0000-99985.pdf#page=1)

**Lean** · `the_earlier_two_step_extension_uses_addresses_absent_from_the_replacement` compares the subsection labels in the earlier notice with the structure of the later provision.

### EL09. The delimitation cutoff concerns the correction of census figures

Act 55 of 1954 introduced section 9A into the 1952 Act alongside the existing section 10 amendment power. Section 9A(1) attaches the 1 January 1956 cutoff to the correction of census figures. The April 1956 Gazette cites section 9A(1)(d). The notice date alone leaves the actual correction date open. [Original section 10](https://www.eci.gov.in/eci-backend/public/api/download?url=LMAhAK6sOPBp%2FNFF0iRfXbEB1EVSLT41NNLRjYNJJP1KivrUxbfqkDatmHy12e%2FzVx8fLfn2ReU7TfrqYobgIpjNrzuDSzcp4HiCoO%2BNnSD2GS%2BwLLnewxiRdYVW7GJqT0KRx0opqmzFdH6S8mOqqQhrmYSeHdZY8FemG4z1p8oYiwDCicahiwtO6baGuLS%2BPz422Id%2FsyNwRRu56ib0SA%3D%3D#page=7) · [Section 9A insertion](https://www.eci.gov.in/eci-backend/public/api/download?url=LMAhAK6sOPBp%2FNFF0iRfXbEB1EVSLT41NNLRjYNJJP1KivrUxbfqkDatmHy12e%2FzVx8fLfn2ReU7TfrqYobgItpbiP83qq4Yepn1q1O%2Fkz981Npg4qjRBd96bfFV82CbmbnDKCWGedpZGsbBbb%2B3SNVQbPmwSINPhuA4AlCEclUiM5mgM3f03Syt4RqcvuHkord9ObrwVaRVEB7RVFvI9TOPnSMksHIbf80%2BBtRehDo%3D#page=1) · [April notice](https://archive.org/download/in.gazette.e.1956.244/E-2185-1956-0113-99779.pdf#page=1)

**Lean** · `the_delimitation_order_date_can_follow_the_census_correction_cutoff` uses a hypothetical December 1955 correction and the published April 1956 order date to check how the two dates can fall on opposite sides of the cutoff.

## Roll administration, forms and remedies

### EL10. The Gazette’s Form 6B points to rule 26A

The form in S.O. 2802(E) says to see rule 26A. Rule 26A concerns roll integration. Rule 26B specifically prescribes Form 6B for existing electors, and the independently downloadable Election Commission form points to rule 26B. [Gazetted form](https://voters.eci.gov.in/guidelines/Form-6B_en.pdf#page=1) · [Prescribing rule](https://www.ceo.kerala.gov.in/pdf/govt_orders/Amendment_rules2022.pdf#page=29) · [ECI form](https://voters.eci.gov.in/formspdf/Form_6B_English.pdf#page=1)

**Lean** · `the_gazetted_form6b_reference_differs_from_its_prescribing_rule` compares the two headings and the rule that prescribes the form.

### EL11. Rule 26A gives an unqualified reference to sub-rule (1A)

Amendment rule 7 places the qualifying dates in rule 26(1A). Amendment rule 8 introduces rule 26A, which refers to the dates in sub-rule (1A) without naming rule 26. Rule 26A has no numbered sub-rule (1A) of its own. The adjacent provisions supply the intended referent. [Adjacent amendments](https://www.ceo.kerala.gov.in/pdf/govt_orders/Amendment_rules2022.pdf#page=29)

**Lean** · `the_unqualified_subrule_in_26a_resolves_under_rule26` checks the transcribed subsection inventory of each rule.

### EL12. A qualifying date can fall inside the statutory roll freeze

The 2021 amendment supplies four qualifying dates for electoral registration. Section 23(3) bars the specified changes to the roll and directions for inclusion after the last day for nominations and before election completion. The new age-eligibility dates and that restriction operate on different conditions. [Four qualifying dates](https://egazette.gov.in/WriteReadData/2021/232263.pdf#page=2) · [Roll freeze](https://www.legislative.gov.in/static/uploads/2025/07/ac33f0f2d5331c5a00d5c944e8bfe29c.pdf#page=15)

**Lean** · `a_quarterly_qualifying_date_can_fall_inside_a_roll_freeze` checks a hypothetical election whose nomination period ends in late March and whose completion falls after 1 April.

### EL13. The Aadhaar form gives a narrower option than the sufficient-cause wording

Section 23(6) protects a person who cannot furnish Aadhaar for a prescribed sufficient cause. The Election Commission’s English Form 6B frames its alternative as a person having no Aadhaar number. The Supreme Court recorded the Commission’s statement in 2023 that submission under rule 26B is voluntary and that it was considering clarification of the forms. A March 2023 notice extended the optional intimation date under section 23(5) from 1 April 2023 to 31 March 2024. [Statutory language](https://egazette.gov.in/WriteReadData/2021/232263.pdf#page=2) · [Form wording](https://voters.eci.gov.in/formspdf/Form_6B_English.pdf#page=1) · [Court order](https://api.sci.gov.in/supremecourt/2023/5785/5785_2023_1_17_46998_Order_18-Sep-2023.pdf#page=2) · [First date](https://www.ceo.kerala.gov.in/pdf/govt_orders/Amendment_rules2022.pdf#page=49) · [Extended date](https://egazette.gov.in/WriteReadData/2023/244533.pdf#page=2)

**Lean** · `the_form_alternative_can_be_narrower_than_sufficient_cause` contrasts the predicates for a person who has Aadhaar and is assumed to have a prescribed sufficient cause. It also compares the two stated deadlines.

### EL14. Draft roll omission and final deletion have different legal effects

Under section 21(3), the earlier roll continues until the special revision is complete, subject to the Act. Rule 21A provides safeguards for deletion before final publication. In its 2026 decision on Bihar’s revision the Supreme Court treated the draft as provisional and considered the process for claims, notices, enquiry and appeals when resolving the challenge. [Continuing roll](https://www.legislative.gov.in/static/uploads/2025/07/ac33f0f2d5331c5a00d5c944e8bfe29c.pdf#page=14) · [Deletion safeguards](https://www.legislative.gov.in/static/uploads/2025/07/f7dc5e0686b1be5b478fdef741981e60.pdf#page=16) · [Supreme Court reasoning](https://api.sci.gov.in/supremecourt/2025/35785/35785_2025_1_1501_71617_Judgement_27-May-2026.pdf#page=102)

**Lean** · `draft_omission_alone_does_not_end_the_prior_roll_in_the_model` checks the two effects on the assumption that the revision remains incomplete and the entry has only been omitted from the draft.

### EL15. Rule 93 now qualifies which other election papers may be inspected

The pre-amendment rule 93(2)(a) made other election papers open to public inspection. The December 2024 Gazette adds “as specified in these rules” after “papers.” Rule 93(1) separately applies a court-order requirement to listed sealed materials. The comparison concerns the two published versions and their literal coverage. [Prior rule](https://www.legislative.gov.in/static/uploads/2025/07/f7dc5e0686b1be5b478fdef741981e60.pdf#page=220) · [Amending Gazette](https://egazette.gov.in/WriteReadData/2024/259568.pdf#page=2)

**Lean** · `the_amended_inspection_clause_adds_a_specification_condition` checks an example involving an otherwise covered paper that the rules do not specify. This textual model leaves the availability of a particular record open.

### EL16. The repeal of the 2021 amending Act has savings for incorporated changes

The 2025 repealing Act lists the Election Laws (Amendment) Act, 2021 in its First Schedule. Its savings preserve other enactments into which a repealed enactment was incorporated. The first qualifying-date amendment supplies the text now incorporated in the 1950 Act. [Amending text](https://egazette.gov.in/WriteReadData/2021/232263.pdf#page=2) · [Savings](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=2) · [Repeal schedule](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=4)

**Lean** · `the_spent_amending_act_can_be_repealed_while_its_change_continues` checks the case where the amendment had already been incorporated and the savings apply.

### EL17. Two disqualification provisions retain former IPC offence numbers

Sections 8(1)(a) and 11A(1) of the 1951 Act still give IPC sections 171E and 171F for bribery and undue influence or personation. The corresponding BNS sections are 173 and 174. S.O. 2790(E) directs readers to corresponding provisions when earlier criminal statutes are cited in enactments or rules. [Membership disqualification](https://indiacode.gov.in/server/api/core/bitstreams/00e2aca5-8a4f-49c4-9f9e-5f2ca4c2ce4c/content#page=15) · [Voting disqualification](https://indiacode.gov.in/server/api/core/bitstreams/00e2aca5-8a4f-49c4-9f9e-5f2ca4c2ce4c/content#page=18) · [Successor offences](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=51) · [Reading order](https://egazette.gov.in/WriteReadData/2024/255467.pdf#page=2)

**Lean** · `the_two_offence_numbers_change_when_using_the_successor_code` compares the two old and new address lists. It assumes the substantive correspondence and leaves the effect of an individual conviction open.

### EL18. Election petition evidence depends on the pending-case saving

Section 87(2) of the 1951 Act still names the Indian Evidence Act, 1872. Section 170(2) of the Bharatiya Sakshya Adhiniyam saves the prior evidence regime for proceedings pending immediately before commencement on 1 July 2024. S.O. 2790(E) directs the corresponding successor reading subject to applicable savings. [Election petition procedure](https://indiacode.gov.in/server/api/core/bitstreams/00e2aca5-8a4f-49c4-9f9e-5f2ca4c2ce4c/content#page=45) · [Pending-case saving](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=45) · [Commencement](https://egazette.gov.in/WriteReadData/2024/252352.pdf#page=2) · [Reading order](https://egazette.gov.in/WriteReadData/2024/255467.pdf#page=2)

**Lean** · `the_evidence_saving_distinguishes_pending_and_new_election_petitions` checks how the modeled evidence regime depends on whether the petition was pending at commencement.

### EL19. The Election Commissioners Act’s commencement follows its assent

The President assented to Act 49 of 2023 on 28 December 2023. Section 1(2) requires an appointed date. The commencement notification appoints 2 January 2024. These dates define the interval between enactment and the Act’s commencement. [Assent](https://egazette.gov.in/WriteReadData/2023/250952.pdf#page=1) · [Section 1(2)](https://egazette.gov.in/WriteReadData/2023/250952.pdf#page=2) · [Commencement](https://egazette.gov.in/WriteReadData/2024/251063.pdf#page=1)

**Lean** · `the_election_commissioners_act_appointment_follows_assent` checks the order of the two transcribed dates.

### EL20. Six Tamil Nadu notices cite an absent subsection of section 21

Six notices designating returning officers cite subsection (1) of section 21 of the 1951 Act. Section 21 is printed as an unnumbered provision. Three of the six notices also give the Act number and year in reverse order, as “1951 of 43.” The provision can be traced to the section with the matching returning-officer power. [Section 21](https://indiacode.gov.in/server/api/core/bitstreams/00e2aca5-8a4f-49c4-9f9e-5f2ca4c2ce4c/content#page=21) · [2014 notice](http://www.stationeryprinting.tn.gov.in/extraordinary/2014/7-Ex-V-4.pdf#page=1) · [January 2015 notice](http://www.stationeryprinting.tn.gov.in/extraordinary/2015/1-Ex-V-4.pdf#page=1) · [June 2015 notice](http://www.stationeryprinting.tn.gov.in/extraordinary/2015/116-Ex-V-4.pdf#page=1) · [March 2024 notice](https://www.stationeryprinting.tn.gov.in/extraordinary/2024/114_Ex_V_4_2024.pdf#page=1) · [December 2025 notice](https://www.stationeryprinting.tn.gov.in/extraordinary/2025/868_Ex_V_4_2025.pdf#page=1) · [February 2026 notice](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/62_Ex_V_4_2026.pdf#page=1)

**Lean** · `six_returning_officer_notices_cite_a_subsection_missing_from_section21` checks the six reported subsection labels and the three inverted pairs against the recorded Act text.

## Verification and reproduction

The review checked 92 pages of 61 checksummed PDFs, with 83 source wording checks and 49 dated section or subsection entries. It directly compared the images for the historical year and Act-number flags and the Gazette form. The cross-Act and national replays reproduced 7,030 candidate flags across 102,255 pinned records, 1,162 cross-Act candidates and 202 enabling-authority flags. All 29 Global Law detector tests passed. All 20 new Lean theorems have no axiom dependencies. Each rejected one tested change to its input or condition. [Source register](data/election-authority/sources.csv) · [Text checks](data/election-authority/checked-anchors.csv)

Eight authority passes have checked 6,666 of the 19,334 original unindexed citations. The queue retains 12,668. These counts measure address coverage in the pinned material. Publications outside the corpora and unreviewed amendments remain beyond that scope. [Expanded audit scope](EXPANDED-AUDIT.md)

Use the cross-Act output for India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. Save the manifest PDFs and their UTF-8 page text with `--- PDF N ---` markers. Use OCR for the image-only Gazette form.

```sh
python3 vulnerabilities/tools/scan_election_authority.py \
  /path/to/cross-act-output/authority.csv /path/to/documents \
  vulnerabilities/data/election-authority /path/to/results

lean -DwarningAsError=true vulnerabilities/lean/IndiaElectionAuthorities.lean
```
