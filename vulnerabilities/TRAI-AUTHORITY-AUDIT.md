# TRAI and telecommunications authority audit

This review through 10 December 2026 documents 19 findings and checks. It resolves 417 previously unindexed citation rows from 411 records across the TRAI Act, its 2000 amendment, the Telecommunications Act and the two Telegraph Acts. The ledger locates 410 section addresses, records five citations to absent subsections of the amending Act and identifies two recital mismatches in an Act number or year. It uses the original wording for the 1999 interconnection citations and the amended wording for later citations. [Citation ledger](data/trai-authority/authority-resolutions.csv) · [Statute totals](data/trai-authority/authority-totals.csv) · [Act title register](data/trai-authority/families.csv) · [Lean proofs](lean/IndiaTraiAuthorities.lean)

## Citation wording and legal authority

### TR01. The 2000 amendment moved the interconnection and revenue-sharing clauses

The 1999 interconnection regulation cites clauses (c) and (d) of section 11(1). Those clauses covered technical compatibility and effective interconnection, and revenue-sharing arrangements respectively. Section 9 of the 2000 Amendment Act moved those two functions to section 11(1)(b)(iii) and (iv), effective 24 January 2000. Both pairs resolve in their respective versions. [1999 regulation](https://www.trai.gov.in/sites/default/files/2024-09/201112090202172671250interregu.pdf#page=1) · [Original wording](https://api.sci.gov.in/jonew/bosir/orderpdfold/1866117.pdf#page=12) · [Amended wording](https://api.sci.gov.in/jonew/bosir/orderpdfold/1866117.pdf#page=18) · [Amending section 9](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_%28Amendment%29_Act_2000.pdf#page=3)

**Lean** · `the_interconnection_clauses_have_different_addresses_after_2000` compares the two pairs of transcribed section paths. It assumes the reading that the named functions correspond across the versions.

### TR02. Five instruments give the principal Act's subsections to the 2000 amending Act

Two quality-of-service regulations, the fifteenth tariff amendment and two migration-fee directives expressly refer to section 11 of the amending Act. Four cite subsection (1) and one cites subsection (2). Section 11 of Act 2 of 2000 replaces Chapter IV and has no numbered subsections of its own. Section 9 of that Act amends the principal Act's section 11, where the two cited subsections exist. The 2005 directive repeats the wording in its own operative paragraph. [Amending Act, section 11](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_%28Amendment%29_Act_2000.pdf#page=5) · [2000 quality regulation](https://www.trai.gov.in/sites/default/files/2024-09/201112090215151577500QOSREGLN_0.pdf#page=1) · [2001 quality regulation](https://www.trai.gov.in/sites/default/files/2024-10/201112090226515327500nreg.pdf#page=1) · [Tariff order](https://www.trai.gov.in/sites/default/files/2024-09/Fifteenth_Amendment_20_Jul_2001.pdf#page=1) · [2004 directive](https://www.trai.gov.in/sites/default/files/2024-11/Directions-26-10-2004-Airtel.pdf#page=5) · [2005 directive](https://www.trai.gov.in/sites/default/files/2024-11/Directions-18-01-2005.pdf#page=2)

**Lean** · `five_instruments_name_subsections_absent_from_amending_section11` tests the transcribed list of five subsection numbers against both statutory addresses. It leaves the effect of the miscitation in each instrument open.

### TR03. The Quadrant direction gives two different Act years

The opening recital of TRAI's 14 February 2017 Quadrant direction prints Act 24 of 1997. The operative recital in paragraph 11 prints Act 24 of 1994 while retaining the 1997 Act title. The second year is visible on the signed page. [Opening recital](https://www.trai.gov.in/sites/default/files/2024-09/Direction_QTL_14_02_2017.pdf#page=1) · [Operative recital](https://www.trai.gov.in/sites/default/files/2024-09/Direction_QTL_14_02_2017.pdf#page=4)

**Lean** · `the_quadrant_direction_gives_two_different_act_years` compares the transcribed Act-number-and-year pairs. It verifies the inconsistent year in the two recitals.

### TR04. Two interconnection regulations vary the parent Act title

The December 2004 regulation uses “Telecommunication Authority of India Act, 1997” in its enabling recital. The March 2005 amendment uses “Telecommunication Regulatory Authority of India Act, 1997.” Each recital invokes section 36 with section 11(1)(b) subclauses. The enacted short title begins “Telecom Regulatory Authority.” [2004 regulation](https://www.trai.gov.in/sites/default/files/2024-10/201111210518163750000regu10dec.pdf#page=1) · [2005 amendment](https://www.trai.gov.in/sites/default/files/2024-10/Tele_BnCS_Interconnection_Regulation_1stAmend_03mar05.pdf#page=1) · [TRAI Act](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=3)

**Lean** · `the_broadcast_interconnection_recitals_use_two_variant_titles` compares both transcribed title variants with each other and with the enacted name.

### TR05. Two tariff PDFs crop the right edge of the recital

The TRAI-hosted thirteenth and fourteenth tariff amendment copies cut off multiple lines at the same right margin. The first line of each recital ends with “Telecom Regu” and the next begins “India Act, 1997.” Both copies preserve section 11(2) and the tariff-order wording. The images establish the source of this extracted title variant. [May 1 copy](https://www.trai.gov.in/sites/default/files/2024-09/Thirteenth_Amendment_01_May_2001.pdf#page=1) · [May 24 copy](https://www.trai.gov.in/sites/default/files/2024-09/Fourteenth_Amendment_24_May_2001.pdf#page=1)

**Lean** · `both_tariff_copies_have_the_same_shortened_title_text` checks that the two transcribed fragments match and differ from the complete Act title. The page images provide the evidence for clipping.

### TR06. Section 2 and section 37 references occur in background recitals

The 2019 Den Networks direction refers to the broadcasting notification in its section 2 discussion and relies on section 13 with section 11(1)(b) for the direction itself. The June 2008 Intelligent Network direction mentions section 37 to describe laying earlier regulations before Parliament and uses section 13 in the operative direction. The locator screen records both background references. [Broadcasting reference](https://www.trai.gov.in/sites/default/files/2024-09/Direction_DNL_16042019.pdf#page=1) · [Den operative text](https://www.trai.gov.in/sites/default/files/2024-09/Direction_DNL_16042019.pdf#page=4) · [Network direction](https://www.trai.gov.in/sites/default/files/2024-09/direction12june08.pdf#page=1)

**Lean** · `the_background_citations_differ_from_the_operative_directions` compares the section numbers assigned to the background and operative roles in those two records. It assumes the recital readings.

### TR07. Direct directions, information orders and tariff orders have separate grants

The proviso to section 13 confines directions under sections 12(4) and 13 to the matters in section 11(1)(b). Section 12(1) supplies a separate written-order power for information and investigations. Section 11(2) addresses Gazette tariff orders. The Supreme Court explained in *BSNL v TRAI* that the illustrative list in section 36(2) leaves the general regulation-making grant in section 36(1) subject to its own statutory limits. [Tariff power](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=7) · [Information and direction powers](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=8) · [Supreme Court reasoning](https://api.sci.gov.in/jonew/bosir/orderpdfold/1866117.pdf#page=40)

**Lean** · `the_direct_direction_and_tariff_order_are_distinct_grants` checks the assignment of the modeled recommendation, provider-duty and tariff subjects. Application to a given instrument requires the operative text and relevant law.

### TR08. Regulation validity and appeals from directions follow different routes

Section 14(b) gives TDSAT appeals from a TRAI direction, decision or order. In *BSNL v TRAI*, the Supreme Court held that this grant does not give TDSAT jurisdiction to determine the validity of a section 36 regulation. The judgment identifies a petition in the High Court as the route for that challenge. A separate implementing direction may have its own statutory appeal. [Statutory appeal](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=9) · [Supreme Court holding](https://api.sci.gov.in/jonew/bosir/orderpdfold/1866117.pdf#page=50)

**Lean** · `regulation_validity_and_direction_appeal_use_different_forums` formalizes the two forum assignments from the statutory text and judgment. It leaves standing, timeliness and the merits of any challenge open.

## Retained references and staged changes

### TR09. The filing rulemaking clause still points to former section 15(1)

Section 35(2)(e) refers to the period for applications under section 15(1). The 1999 filing rules use that former section and prescribe six months, with a sufficient-cause extension. The 2000 replacement section 15 is an unnumbered civil-court bar. Section 14A(1) covers original applications to TDSAT, while the text of section 14A(3) supplies the 30-day period and sufficient-cause extension for the appeals under section 14A(2). [Rulemaking clause](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=16) · [1999 filing rule](https://www.trai.gov.in/sites/default/files/2024-10/period%20for%20filing%20of%20application%20to%20authority.pdf#page=1) · [Replacement section 15](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=12) · [Current application and appeal provisions](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=9)

**Lean** · `the_old_filing_address_is_missing_and_the_new_appeal_has_its_own_period` checks that the current section lacks subsection (1) and records the two transcribed periods. Its appeal period applies to the modeled statutory appeal.

### TR10. The member-removal rule still cites the former inquiry wording

Section 35(2)(c) and the 1999 inquiry rules point to an inquiry under section 7(2). The 2000 amendment replaced former subsections (2) and (3) with a reasonable opportunity of hearing for removal on the two specified grounds. The current subsection has no express requirement for the former judicial inquiry. The finding concerns the written procedure and leaves the effect of the general rulemaking grant and transitional savings open. [Rulemaking clause](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=15) · [Legacy inquiry rule](https://www.trai.gov.in/sites/default/files/2024-10/Procedure%20for%20conducting%20inquiry%20against%20member%20Rules%2C%201999.pdf#page=1) · [Current hearing clause](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=5)

**Lean** · `the_retained_inquiry_reference_and_current_hearing_text_differ` checks the modeled express inquiry and hearing requirements before and after substitution.

### TR11. The delegation exception retains TRAI's former dispute-settlement function

Section 33 still reserves dispute settlement under Chapter IV from TRAI's power to delegate. The 2000 amendment transferred the Chapter IV adjudicatory function to TDSAT. Section 33 also retains its separate exception for regulation-making. The 2016 repeal of the spent amending Act preserves amendments incorporated into the principal Act under its savings clause. [Delegation clause](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=15) · [Tribunal establishment](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=8) · [Repeal savings](https://egazette.gov.in/WriteReadData/2016/169511.pdf#page=1) · [Spent amendment in the schedule](https://egazette.gov.in/WriteReadData/2016/169511.pdf#page=9)

**Lean** · `the_delegation_exception_retains_the_old_dispute_function` compares the old and current holders of the specified Chapter IV function and checks the modeled bar on delegation of regulation-making.

### TR12. Two TDSAT exceptions still name repealed statutes

The proviso to section 14(a) names the MRTP Commission and the 1969 Act in paragraph (A), and the 1986 consumer statute in paragraph (B). The Competition Act repealed the MRTP Act in 2009, and the Consumer Protection Act, 2019 repealed its predecessor in 2020. Section 66 of the Competition Act and section 107 of the consumer Act provide transitional treatment. The Supreme Court's *Vodafone Idea* decision concerning the 1986 Act held that the Telegraph Act arbitration route could coexist with consumer-forum jurisdiction. [Tribunal proviso](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=9) · [Competition repeal](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-act-20021652103427.pdf#page=60) · [Consumer repeal](https://consumeraffairs.gov.in/public/upload/files/CP%20Act%202019_1732700731.pdf#page=39) · [2020 appointment](https://consumeraffairs.gov.in/public/upload/files/Act%20into%20force_1732702865.pdf#page=2) · [Supreme Court judgment](https://api.sci.gov.in/supremecourt/2014/22439/22439_2014_4_4_33472_Judgement_16-Feb-2022.pdf#page=11)

**Lean** · `the_tribunal_exceptions_keep_two_repealed_act_addresses` compares the old and successor Act identifiers and checks the repeal dates against the review date. The comparison leaves the legal construction of each exception open.

### TR13. The enacted 30-day reconsideration change is outside the appointment register

The fifth proviso to TRAI Act section 11(1) lets the Authority respond within 15 days when the Government refers back a recommendation it proposes to reject or modify. Telecommunications Act section 59(c)(i)(B) would require it to communicate any further recommendations within 30 days. The 5 July 2024 appointment concerns section 59(b), which changes appointment qualifications under section 4. The four reviewed notices contain no appointment for section 59(c). [Existing proviso](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=7) · [Enacted amendments](https://egazette.gov.in/WriteReadData/2023/250880.pdf#page=21) · [July appointment](https://egazette.gov.in/WriteReadData/2024/255172.pdf#page=1) · [Full appointment register](data/telecom-authorisation/commencement.csv)

**Lean** · `the_enacted_reconsideration_change_has_no_appointment_in_the_register` checks the direction of the change in period and obligation and the presence of (b) and absence of (c) in the reviewed entries.

### TR14. The tribunal insertion instruction points to the wrong level

Section 59(d) opens by naming TRAI Act section 14(a). Its item (iii) then places a new clause (d) after clause (c). The existing clause (c), also amended by the 2023 data protection Act, is a top-level provision of section 14. The subclauses and proviso within section 14(a) use different labels. The enacted placement problem is distinct from the fact that section 59(d) has no appointment in the reviewed notices. [Insertion instruction](https://egazette.gov.in/WriteReadData/2023/250880.pdf#page=22) · [Section 14(a) structure](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=8) · [Amendment of section 14(c)](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=19)

**Lean** · `the_insertion_anchor_exists_at_section14_level_but_not_within_14a` checks membership in the two transcribed label lists. It leaves correction by construction or a later amendment open.

### TR15. Tribunal procedure still cites three predecessor codes

Section 16(3) gives Indian Penal Code sections 193, 228 and 196, and Criminal Procedure Code section 195 and Chapter XXVI. The corresponding successor provisions are Bharatiya Nyaya Sanhita sections 229, 267 and 233, and Bharatiya Nagarik Suraksha Sanhita section 215 and Chapter XXVIII. Section 16(2)(d) also refers to Evidence Act sections 123 and 124 for requisitioning public records, whose successor addresses are Bharatiya Sakshya Adhiniyam sections 129 and 130. The General Clauses Act and savings in the successor laws inform how proceedings use these references. [Tribunal procedure](https://www.trai.gov.in/sites/default/files/2024-10/The_TRAI_Act_1997.pdf#page=12) · [False evidence](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=64) · [Use of false evidence](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=66) · [Interruption and insult](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=73) · [Cognizance](https://egazette.gov.in/WriteReadData/2023/250883.pdf#page=68) · [Procedure chapter](https://egazette.gov.in/WriteReadData/2023/250883.pdf#page=118) · [Public records](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=37)

**Lean** · `tribunal_procedure_retains_addresses_from_three_predecessor_codes` compares the three sets of recorded addresses. It assumes the correspondence from the source review and leaves the operation of savings open.

## Related telecommunications Gazettes

### TR16. Both Digital Bharat Nidhi recitals give the wrong Act year

G.S.R. 530(E) calls its parent the Telecommunications Act, 2024 in both the draft-publication and operative recitals. Both retain the Act number 44 of 2023. Rule 2(1)(a) gives the title as the Telecommunications Act, 2023. Section 56(2)(x) of that Act lists the administration of the Nidhi under section 26. [Rules and definition](https://egazette.gov.in/WriteReadData/2024/256808.pdf#page=5) · [Rulemaking topic](https://egazette.gov.in/WriteReadData/2023/250880.pdf#page=19)

**Lean** · `both_nidhi_recitals_differ_from_the_definition_year` checks both transcribed recital years against the definition. It leaves the effect of the discrepancy open.

### TR17. The Digital Bharat Nidhi orders show a crediting gap and an intervening period

Section 24(2) addresses payments under section 3 authorisations and section 24(4) addresses licences granted before the appointed day. The September 2024 order supplied a temporary crediting route for legacy licences granted from 26 June 2024. The July 2025 order records that the first order expired on 25 April 2025. It replaces the commencement paragraph, starts at publication and saves things done or omitted from 26 April up to publication. The original statutory distinction and the interval between the two orders have separate effects. [Statutory crediting categories](https://egazette.gov.in/WriteReadData/2023/250880.pdf#page=11) · [Temporary route](https://egazette.gov.in/WriteReadData/2024/257187.pdf#page=3) · [Amending order](https://egazette.gov.in/WriteReadData/2025/264326.pdf#page=3) · [Electronic publication date](https://egazette.gov.in/WriteReadData/2025/264326.pdf#page=1)

**Lean** · `the_nidhi_statutory_gap_and_the_intervening_period_are_distinct` checks that a legacy licence issued after the appointed day and without a section 3 authorisation fits neither modeled statutory category. It also places 1 May 2025 between the printed expiry and electronic publication dates. The actual treatment of a payment depends on the orders and the savings wording.

### TR18. Seven standards notices use the singular form of the Act title

Seven 2026 Gazettes use “Telecommunication Act, 2023” in the English recital for section 19 while giving Act 44 of 2023. Section 19 of the enacted Telecommunications Act covers standards and conformity assessment. The Act number and the subject identify the statutory provision. [Section 19](https://egazette.gov.in/WriteReadData/2023/250880.pdf#page=9) · [269577](https://egazette.gov.in/WriteReadData/2026/269577.pdf#page=2) · [269578](https://egazette.gov.in/WriteReadData/2026/269578.pdf#page=2) · [271859](https://egazette.gov.in/WriteReadData/2026/271859.pdf#page=2) · [272167](https://egazette.gov.in/WriteReadData/2026/272167.pdf#page=2) · [272324](https://egazette.gov.in/WriteReadData/2026/272324.pdf#page=2) · [272738](https://egazette.gov.in/WriteReadData/2026/272738.pdf#page=2) · [272739](https://egazette.gov.in/WriteReadData/2026/272739.pdf#page=2)

**Lean** · `seven_standards_recitals_use_the_singular_title` checks the length of the verified notice list and the difference between the two title readings.

### TR19. Two later Gazettes continue to use the Telegraph Acts during phased commencement

The September 2024 wireless rule amendment cites section 10(2) of the Indian Wireless Telegraphy Act and the November 2024 amendment cites section 7 of the Indian Telegraph Act. Both follow the first commencement tranche of the Telecommunications Act. That tranche excludes section 60, and no section 60 appointment appears in the four-notice register. TRAI's February 2025 letter also treats repeal as dependent on a section 60 appointment. [Wireless rule](https://egazette.gov.in/WriteReadData/2024/257198.pdf#page=3) · [Telegraph rule](https://egazette.gov.in/WriteReadData/2024/258427.pdf#page=2) · [First tranche](https://egazette.gov.in/WriteReadData/2024/254854.pdf#page=1) · [Repeal clause](https://egazette.gov.in/WriteReadData/2023/250880.pdf#page=22) · [TRAI letter](https://trai.gov.in/sites/default/files/2025-02/Letter_to_Secy_MIB_21022025.pdf#page=1) · [Appointment register](data/telecom-authorisation/commencement.csv)

**Lean** · `both_legacy_notices_follow_the_first_appointment_without_a_repeal_appointment` checks the notice dates and the absence of a section 60 date in the modeled register.

## Verification and reproduction

The evidence register uses 75 pages of 47 checksummed PDFs, with 82 source wording checks and 30 verified section or subsection entries. The two tariff pages and the Quadrant recital were checked against the PDF images. The cross-Act and Global Law replays reproduce 7,030 candidate flags across 102,255 records, 1,162 cross-Act candidates and 202 enabling-authority flags. All 29 Global Law detector tests passed. All 19 new Lean theorems have no axiom dependencies and each rejected a tested change to its inputs or conditions. [Source register](data/trai-authority/sources.csv) · [Text checks](data/trai-authority/checked-anchors.csv) · [Section locators](data/trai-authority/parent-addresses.csv)

The seven authority passes have checked 6,263 of the 19,334 citations originally outside the parent Act index. The audit queue retains 13,071 rows. These totals measure address coverage in the pinned corpus. Additional legal text outside the corpora and unreviewed amendments remain outside that coverage. [Expanded scope](EXPANDED-AUDIT.md)

Use the cross-Act output for India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. Save the manifest's PDFs under their listed names and create UTF-8 text files with `--- PDF N ---` markers. Use OCR for image-only Act pages.

```sh
python3 vulnerabilities/tools/scan_trai_authority.py \
  /path/to/cross-act-output/authority.csv /path/to/documents \
  vulnerabilities/data/trai-authority /path/to/results

lean -DwarningAsError=true vulnerabilities/lean/IndiaTraiAuthorities.lean
```
