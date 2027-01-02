# Gazette authority audit across central and state Acts

This pass traces 1,899 previously unindexed Gazette citations across 13 Acts. It documents drafting defects in mining penalty procedure, nursing governance, port and excise recitals, and municipal service rules. It also tests apparent defects against the original Gazette images, the enabling Act at the relevant time, and express savings or alternative powers.

## Scope

The [enabling-authority scanner](tools/scan_cross_act.py) screened 65,332 Gazette and regulator records at India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. Its opening-recital parser left 19,334 citation rows outside the parent Act index. For this pass we matched frequent titles from the remaining queue, including recorded historical title variants. A reference printed as section 203 (B) can be matched to the Act’s section 203B when there is no exact address for the spaced form. Each completed address has a printed provision and PDF page. Exact case reviews preserve separate readings of the Gazette, extracted text and governing provision. An address match establishes where the provision appears. The authority of an individual officer or instrument can also depend on delegation, commencement, State adaptation, savings and conditions outside the matched locator.

The checked cohort spans ports, pensions, excise, tariffs, stamp duties, nursing, civil services, minerals, forests, and municipal and metropolitan planning. Source review ran through 10 December 2026. The evidence register records 212 statutory addresses and 71 wording checks on 165 selected pages of 56 checksummed PDFs. The older Karnataka and All-India Services compilations provide section addresses. Later amendments, adaptation orders and the current India Code text supply the date-sensitive comparisons. The report labels PDF image readings when the hidden text differs. [Citation ledger](data/expanded-gazette-authority/authority-resolutions.csv) · [Counts by Act](data/expanded-gazette-authority/authority-totals.csv) · [Source fingerprints](data/expanded-gazette-authority/sources.csv) · [Open rows in these families](data/expanded-gazette-authority/open-cohort-citations.csv)

## Ports, pensions and revenue

### GA01. A Goa berth notice prints the wrong Act year and a nonexistent subsection

The Mormugao Port Trust notice dated 13 November 2009 and published on 28 January 2010 changes berth names from 5A and 6A to 5 and 6. Both language columns print the year 1964 and a letter J in the section 132 locator. The principal statute is Act 38 of 1963. Section 132 contains numbered subsections (1) and (2) on Gazette publication. The printed citation obscures the basis for the operative berth designation. Identifying any distinct approval power would require the applicable port and customs instruments. [Goa Gazette, printed p. 597](https://archive.org/download/in.goa.egaz.0910-44.SIII/0910-44-SIII-OG.pdf#page=1) · [Principal Act title and number](https://mumbaiport.gov.in/WriteReadData/RTF1984/1693457004.pdf#page=1) · [Section 132](https://mumbaiport.gov.in/WriteReadData/RTF1984/1693457004.pdf#page=55)

**Lean** · `goa_berth_notice_uses_the_wrong_year_and_subsection` checks the distinct years and the absence of J from the section's two subsections. The Gazette image and the parent Act supply those constants.

### GA02. The tariff authority handover occurred after repeal of its parent Act

S.O. 4504(E) appointed 3 November 2021 for commencement of the Major Port Authorities Act, 2021. Section 75 repealed the 1963 Act. Section 54(1) preserved the Tariff Authority for Major Ports as the interim adjudicator until constitution of the new Adjudicatory Board. S.O. 3740(E) constituted that Board on publication on 13 August 2025 and expressly ended the interim body's existence then. [Commencement notification](https://egazette.gov.in/WriteReadData/2021/230842.pdf#page=1) · [Repeal](https://egazette.gov.in/WriteReadData/2021/225265.pdf#page=25) · [Interim authority](https://egazette.gov.in/WriteReadData/2021/225265.pdf#page=18) · [Board constitution](https://newmangaloreport.gov.in/sites/default/files/2025-08/Adjudicatory%20Board%20Notification%20Dated%2013.08.2025.pdf#page=2)

**Lean** · `tariff_authority_handover_is_later_than_repeal` checks the order of the two dates and the adjudicator at each. It assumes the interim proviso and the constitution notice apply to that transition.

### GA03. The 2024 port order refers to earlier guidelines through the savings framework

The April 2024 Jawaharlal Nehru Port Authority order discusses the Ministry's 2019 tariff guidelines, issued under section 111 of the 1963 Act. The quoted authority belongs to the earlier instrument. Section 75(2)(b) continues covered instruments that were in force at commencement and consistent with the 2021 Act. Section 58(1)(a) expressly includes functions under the 2019 guidelines among the successor Board's functions, while the introductory words exclude tariff setting. These provisions explain why the older source can appear in a later order. [JNPA order](https://archive.org/download/in.gazette.maharashtra.2024-04-19.Extra-Ordinary_CENTRAL-SECTION_Maharashtra-Shasan-Rajpatra-Part-II/Extra-Ordinary_CENTRAL-SECTION_Maharashtra-Shasan-Rajpatra-Part-II.pdf#page=1) · [Savings conditions](https://egazette.gov.in/WriteReadData/2021/225265.pdf#page=26) · [Adjudicatory Board functions](https://egazette.gov.in/WriteReadData/2021/225265.pdf#page=20)

**Lean** · `historical_port_guidelines_need_both_savings_conditions` tests the two conditions and the modeled boundary on tariff setting. It assumes the wording of sections 75 and 58. The facts needed to apply those conditions to any particular tariff remain separate.

### GA04. The English drawback amendment prints Act 11 of 1944

The English recital of G.S.R. 32(E), published 15 January 2026, calls the Central Excise Act, 1944 “11 of 1944.” India Code identifies it as Act 1 of 1944. The English text names the correct Act title and section 37, and also invokes section 75 of the Customs Act, 1962. The error is visible in the Gazette image. [English amendment](https://egazette.gov.in/WriteReadData/2026/269366.pdf#page=2) · [Central Excise Act identifier](https://indiacode.gov.in/server/api/core/bitstreams/ec305f13-0597-4ec8-b033-f8ca878b79cc/content#page=6) · [Section 37](https://indiacode.gov.in/server/api/core/bitstreams/ec305f13-0597-4ec8-b033-f8ca878b79cc/content#page=84)

**Lean** · `drawback_gazette_prints_a_different_excise_act_number` compares the two Act numbers. The printed recital and principal Act supply both.

### GA05. The new excise settlement boards are for qualifying pending applications

The Finance Act, 2025 amended the definitions in section 31 and inserted section 31A. The definition of a pending application combines filing before 1 April 2025 with admission and the absence of a specified disposing order by the statutory cutoff. The 8 April notification under section 31A(1) names four interim boards. The filing cutoff comes from section 31. [Finance Act, sections 104–107](https://egazette.gov.in/WriteReadData/2025/262125.pdf#page=42) · [S.O. 1656(E) constituting the four boards](https://egazette.gov.in/WriteReadData/2025/262348.pdf#page=2)

**Lean** · `interim_excise_board_route_requires_a_pre_cutoff_pending_application` checks the cutoff and the separate pending-status condition. It assumes that the input for admission and disposition captures the remaining statutory definition.

### GA06. The regulator's standalone PDF retains the old pension adjudication wording

The standalone PFRDA Act PDF still reads section 28 alone in section 30(1). The regulator's 2026 compendium incorporates the Jan Vishwas amendment and includes section 16(7) or section 28. The September 2026 adjudication amendment likewise adds section 16(7) to regulation 3 and related procedural references. The stale PDF can make the expanded procedure appear to lack an express parent. [Standalone Act PDF](https://www.pfrda.org.in/documents/33652/103065/PFRDA%2BAct%2B-%2B2013.pdf/905a0214-c97e-1c31-d1e8-75591d3a5b5c?download=true&t=1755846940776&version=1.0#page=17) · [2026 compendium and amendment footnotes](https://pfrda.org.in/documents/33652/0/COMPENDIUM%2B2026.pdf#page=26) · [September adjudication amendment](https://www.pfrda.org.in/documents/33652/184762/Pension+Fund+Regulatory+and+Development+Authority+%28Procedure+for+Inquiry+by+Adjudicating+Officer%29+Amendment+Regulations%2C+2026.pdf#page=3)

**Lean** · `pension_later_act_text_and_regulations_both_add_section_16_7` checks which addresses appear in the older and newer passages. It assumes the compendium correctly incorporates the amendment and the procedural text uses the cited addresses.

### GA07. The stamp remission power identifies different governments for different instruments

Section 9(1) of the Indian Stamp Act permits specified reductions, remissions and compositions. Section 9(2) identifies the Central Government for its enumerated cases, such as specified negotiable instruments, and the State Government for other cases. A Gazette citation to section 9(1) establishes the locator. The instrument class and any relevant State amendment determine which government can use it. [Section 9(1) and (2)](https://indiacode.gov.in/server/api/core/bitstreams/dc504bf4-89fc-4298-8ce6-edc6da5731d0/content#page=20)

**Lean** · `stamp_remission_depends_on_the_statutory_allocation` checks both branches. It assumes the statutory characterization of the instrument is supplied as input.

## Nursing and civil services

### GA08. The nursing employee transition clock runs independently of dissolution

Section 56(1) of the National Nursing and Midwifery Commission Act, 2023 provides for an appointed repeal and dissolution date. Section 56(5) instead limits interim employee continuity to one year after enactment. S.O. 991(E) appointed 29 February 2024 for specified provisions, including section 56(5). Its list omits section 56(1). Rule 22(1) directs the new Commission to decide termination and compensation within the period in section 56(5). That August 2024 anniversary had elapsed before the Indian Nursing Council was still issuing orders under the 1947 Act in July 2026. The ministry's 2026 FAQ described constitution as in progress. The source search through the cutoff located no later appointment under section 56(1). [Act, section 56(1)](https://egazette.gov.in/WriteReadData/2023/248092.pdf#page=28) · [Section 56(5)](https://egazette.gov.in/WriteReadData/2023/248092.pdf#page=29) · [Enumerated commencement notice](https://egazette.gov.in/WriteReadData/2024/252564.pdf#page=2) · [Rule 22](https://egazette.gov.in/WriteReadData/2024/252966.pdf#page=13) · [July 2026 Council order](https://egazette.gov.in/WriteReadData/2026/274719.pdf#page=2) · [Ministry FAQ](https://www.mohfw-dohfw.gov.in/static/uploads/2026/10/0b47cf3dd18acd535fde4f45325f7401.pdf)

**Lean** · `nursing_compensation_clock_and_repeal_have_separate_triggers` checks which section 56 subsections the notice names and orders the modeled anniversary before the later Council notice. It uses the assent anniversary. The publication anniversary also precedes the 2026 notice. Individual employment and compensation decisions require separate facts.

### GA09. The nursing consultation rule names dental professional groups

Rule 21(d) of the 2024 nursing Commission rules names associations of dental professionals and resident dentists as examples of consultees for drafting regulations. The companion dental Commission rules use those same examples in their dental context. The mismatch is in the examples. The rule's illustrative wording leaves consultation open to other relevant stakeholders. [Nursing rule 21(d)](https://egazette.gov.in/WriteReadData/2024/252966.pdf#page=13) · [Dental rule 19(d)(i)](https://egazette.gov.in/WriteReadData/2024/252968.pdf#page=12)

**Lean** · `nursing_rule_explicitly_names_dental_consultation_groups` checks the two named examples represented in the model. It assumes the exact source transcription.

### GA10. Rule 16 repeats sub-rule (1) for two leave authorities

The English nursing Commission rules label the Central Government's leave power for the chairperson as (1). They also label the chairperson's leave power for full-time members as (1), followed by the President's authority in (2). The text gives different decision-makers under the repeated number. [Rule 16](https://egazette.gov.in/WriteReadData/2024/252966.pdf#page=12)

**Lean** · `nursing_leave_rule_repeats_subrule_one` checks the printed label sequence and its difference from consecutive numbering. The two distinct provisions are established in the Gazette.

### GA11. A nursing withdrawal order uses a broader remedy than the State-registration limb

The Punjab Satguru Institute order, signed 17 July 2026, recites State and State Council recognition and an Executive Committee recommendation dated 11 September 2025. It withdraws GNM-course recognition from that date. Section 14(3)(b) supplies a State-only registration remedy for holders trained at the specified State-recognized institution. Section 14(3)(a) separately addresses qualifications granted by an authority. A later Jharkhand order expressly limits registration to Jharkhand. Section 15(1) requires a Council resolution and publication. The Punjab recital supplies the committee recommendation date. Establishing the separate Council resolution date requires further evidence. [Sections 14 and 15](https://qps.nhsrcindia.org/sites/default/files/2022-01/The%20Indian%20Nursing%20Council%20Act%2C%201947.pdf#page=8) · [Punjab order](https://egazette.gov.in/WriteReadData/2026/274719.pdf#page=2) · [Jharkhand comparator](https://egazette.gov.in/WriteReadData/2026/275685.pdf#page=3)

**Lean** · `nursing_state_recognition_limitation_differs_from_printed_withdrawal` compares the printed remedies with the State-institution limb. It assumes the institutions fit section 14(3)(b) as described in the recitals. It verifies the textual difference.

### GA12. A correction fixes two nursing references and introduces a third mismatch

The 2015 Conduct of Business Regulations use 1945 in the Act title and cite section 13(1) for election of the Vice-President. The principal Act is from 1947, and section 8(2)(a) concerns that election. Section 13(1) addresses inspectors. The January 2018 Gazette correction changes the year to 1947 and the election locator to section 8(2)(a). Its replacement recital prints XLVII instead of the principal Act's XLVIII. [2015 text](https://indiannursingcouncil.org/uploads/pdf/164553504718369446696214df470f5a5.pdf#page=12) · [Election provision](https://qps.nhsrcindia.org/sites/default/files/2022-01/The%20Indian%20Nursing%20Council%20Act%2C%201947.pdf#page=5) · [2018 correction](https://egazette.gov.in/WriteReadData/2018/182309.pdf#page=3)

**Lean** · `nursing_business_regulations_use_the_wrong_act_year_and_election_locator` checks the original year and election address against the statute and compares the correction's Act number with 48. It assumes the two Gazette images and the statutory reading.

### GA13. Karnataka service notices print Act 14 of 1980

The Karnataka State Civil Services Act carries 1978 in the short title and Act 14 of 1990 as its enactment identifier. The Co-operative Service recruitment draft and the May 2023 final Gazette both print 14 of 1980. The Employment Services rules in the August 2023 issue do likewise and shorten the Act title in their recital. The section references let a reader identify the intended source. [Principal Act](https://prsindia.org/files/bills_acts/acts_states/karnataka/1990/1990KR14.pdf#page=4) · [March draft](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2023-03-21.5455/pdf/#page=6) · [May final rules](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2023-05-12.5594/pdf/#page=2) · [Employment Services rules](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2023-08-14.6068/pdf/#page=6)

**Lean** · `karnataka_recitals_mismatch_the_enactment_year` checks the short-title year separately from the Act identifier. It compares the common serial number and distinct years.

### GA14. Karnataka amendments shortened and qualified the default publication window

The older principal text shows thirty days for objections and suggestions under section 3(2)(a). Act 17 of 2003 replaces that period with fifteen days. Act 20 of 2010 adds an exception to that clause for rules specifying the number and nature of posts. Other exceptions and the distinct Public Service Commission requirement are addressed by the rest of section 3(2). [Earlier text](https://prsindia.org/files/bills_acts/acts_states/karnataka/1990/1990KR14.pdf#page=5) · [2003 amendment](https://prsindia.org/files/bills_acts/acts_states/karnataka/1990/1990KR14.pdf#page=12) · [2010 amendment](https://prsindia.org/files/bills_acts/acts_states/karnataka/1990/1990KR14.pdf#page=14)

**Lean** · `karnataka_rulemaking_reduces_the_default_period_and_has_a_narrow_exception` compares the two default windows and tests the post-number-and-nature branch. It assumes the provisions apply to the modeled category of rules.

### GA15. Two All-India Services scans distinguish OCR from a printed locator mismatch

The 1971 Gazette image prints Act 61 of 1951 and section 3(1). The searchable extraction instead shows Act 81 and drops the subsection number. The 1995 English image prints Act 61 and a lowercase (i) before section 3. The Hindi image supplies (1). The two English text anomalies therefore have different causes. [1971 Gazette image](https://archive.org/download/in.gazette.e.1971.1071/E-1388-1971-0000-62419.pdf#page=1) · [1995 English image](https://archive.org/download/in.gazette.e.1995.869/E-0349-1995-0494-13376.pdf#page=2) · [1995 Hindi image](https://egazette.gov.in/WriteReadData/1995/E-0349-1995-0494-13376.pdf#page=1) · [Section 3(1)](https://www.mha.gov.in/files/acts_rules_documets/Revised_AIS_Rule_Vol_I_Rule_02.pdf#page=1)

**Lean** · `all_india_services_notice_errors_differ_between_ocr_and_bilingual_print` distinguishes the 1971 extraction and printed number and compares the two 1995 subsection readings. The photographs and OCR supply the inputs.

## Mining and forests

### GA16. The mining penalty rule points to summary disposal for penalty factors

Rule 4(7) of the Mines and Minerals Adjudication of Penalties Rules, 2026 directs the officer to the factors in rule 6. Rule 5 actually contains the penalty factors. Rule 6 governs summary disposal. Rule 5 itself directs the officer to consider its factors when deciding the amount. This gives a correct source for the factors alongside the defective reference. [Rule 4(7)](https://egazette.gov.in/WriteReadData/2026/275003.pdf#page=9) · [Rules 5 and 6](https://egazette.gov.in/WriteReadData/2026/275003.pdf#page=10)

**Lean** · `mining_penalty_rule_points_at_summary_disposal_for_the_factors` matches the printed destination to the summary-disposal provision and distinguishes it from the factors rule. It assumes the rule numbering and subject readings.

### GA17. Exploration trust accounting names the amending Act as the parent provision

The National Mineral Exploration and Development Trust accounting procedure in S.O. 6149(E), paragraph I.A.3, attributes section 9C(4) to the 2025 amending Act. Section 5(iv) of that Act changes section 9C(4) of the principal 1957 Act from two percent to three percent. The accounting notice gives the updated rate while placing the section in the wrong Act. [Accounting procedure](https://egazette.gov.in/WriteReadData/2026/278022.pdf#page=9) · [Section 5(iv)](https://egazette.gov.in/WriteReadData/2025/265617.pdf#page=2) · [Principal Act, section 9C(4)](https://indiacode.gov.in/server/api/core/bitstreams/1ae09a59-de04-4e6a-8959-a8181fc31905/content#page=15)

**Lean** · `mineral_trust_accounting_text_uses_the_new_rate_and_the_wrong_parent` checks the encoded rate and distinguishes the cited amending Act from the principal Act. The Gazette and amendment establish both premises.

### GA18. A steel-industry reservation adds a clause absent from section 17A(1A)

The Ministry's July 2021 S.O. 3026(E) opens with “clause (a) of sub-section (1A)” of section 17A. Subsection (1A) is an unlettered provision for reservation after consultation with the State Government. The same Gazette paragraph also gives the correct subsection in its operative wording. The stray clause is a drafting defect. The recital wording alone leaves the facts of consultation and other statutory conditions open. [Reservation Gazette](https://egazette.gov.in/WriteReadData/2021/228570.pdf#page=4) · [Principal section 17A](https://indiacode.gov.in/server/api/core/bitstreams/1ae09a59-de04-4e6a-8959-a8181fc31905/content#page=31) · [2021 amendment, section 19](https://coalcontroller.gov.in/files/guidelines-acts-documents/mines_and_minerals_2021.pdf#page=8)

**Lean** · `steel_reservation_opening_adds_a_clause_absent_from_the_subsection` checks the presence of the letter in the opening, its absence from the parent subsection and the separate operative address. It assumes the comparison of the printed paragraph and the historical amendment.

### GA19. An Odisha forest boundary notice repeats a broken historical locator

The September 2024 Jamunalia Reserve Forest supplement prints section 20, subsection (f), clause (c) of the Indian Forest Act, 1927. The annexed revenue notice of 4 January 1972 prints the same parent locator in the image. Section 20 has numbered subsections (1) and (2). Clause (1)(c) addresses vesting of land selected for acquisition and is one of the conditions for the final notification. Section 91 of the Odisha Forest Act provides savings for earlier reserves and instruments. A neighboring 2024 supplement uses the existing (1)(c) address. [Jamunalia supplement](https://egazette.servantsofknowledge.in/details/in.gazette.odisha_govpress.2024-09-20.Extraordinary_1731/pdf/#page=1) · [1972 annex image](https://egazette.servantsofknowledge.in/details/in.gazette.odisha_govpress.2024-09-20.Extraordinary_1731/pdf/#page=3) · [Section 20](https://indiacode.gov.in/server/api/core/bitstreams/e96393ba-fda7-44c8-acd0-1eaa89bb92a4/content#page=9) · [Section 91 savings](https://prsindia.org/files/bills_acts/acts_states/odisha/1972/Odisha%20Act%20No.%2014%20of%201972.pdf#page=45)

**Lean** · `odisha_forest_recital_carries_forward_an_unknown_subsection` matches the two image readings and checks that f is absent from the parent's subsection list. The separate savings rule is established in the source text.

## Municipal and metropolitan authorities

### GA20. The Manikonda confirmation describes a final variation despite the draft wording in its heading

The 28 July 2017 HMDA issue uses “Draft Variation” and “Confirmation” in one heading. Its operative text makes the variation and deletes the specified road designation in the Cyberabad master plan. The snapshot subject is about Minor Mineral Concession Rules. Section 15 separately calls for objections before modification and for publication of the final modification. In the 159 reviewed HMDA rows we distinguish 84 draft recitals from 75 operative variation recitals using their operative language. The sample's dates of legal operation require the publication evidence specified in section 15(4). [Manikonda Gazette](https://archive.org/download/in.gazette.telangana.2017-07-28.1503481334031/1503481334031.pdf#page=1) · [HMDA Act, section 15](https://indiacode.gov.in/server/api/core/bitstreams/5e4e3758-d6e5-45ea-86d8-a78688763245/content#page=25)

**Lean** · `manikonda_confirmation_makes_the_variation_despite_the_draft_label` checks that the heading mentions a draft and the operative wording has been classified as a final variation. The statute and notice supply the classification.

### GA21. Punjab's 2026 recruitment amendment cites the wrong subsection of section 38

The 11 September 2026 final rule amendment cites section 38(1) and changes promotion requirements for Superintendent (Sanitation) in an existing municipal service. Subsection (1) covers constitution of municipal services by notification. Subsection (2) expressly allows rules on recruitment and service conditions. The October 2025 comparator cites the latter subsection and section 240. The 2026 recital's general enabling language remains part of the instrument. [September Gazette](https://archive.org/download/in.gazette.punjabdsa.2026-09-11.92438/92438.pdf#page=1) · [Section 38](https://e-nigam.punjab.gov.in/SecureFileStructure/Mohali/Punjab-Municipal-Act-1911.pdf#page=32) · [October comparator](https://archive.org/download/in.gazette.punjabdsa.2025-10-18.88461/88461.pdf#page=1)

**Lean** · `punjab_recruitment_gazette_cites_the_constitution_of_services_limb` compares the printed locator with the express recruitment power. It assumes the Gazette table modifies the conditions of a constituted service.

### GA22. The Punjab building bye-law record gives a commencement date to a draft

The 21 August 2026 Gazette publication explicitly calls the proposed 2018 building bye-law changes a draft and gives thirty days for comments. The snapshot records 21 August 2026 as the date in force. Section 201(1) concerns confirmation and publication of bye-laws. The source examined here establishes the consultation stage. [Draft in the Gazette](https://archive.org/download/in.gazette.punjabdsa.2026-08-21.92317/92317.pdf#page=2) · [Pinned snapshot record](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/states/punjab/gazette/2026/08/21/punjabdsa-92317.md)

**Lean** · `punjab_consultation_draft_differs_from_its_snapshot_commencement_label` checks the assigned draft stage and the presence of the operative-from-publication flag. The actual stage and the metadata field are independently read inputs.

### GA23. The English Haryana draft disjoins a clause and its sub-clause

The December 2023 English draft prints “Sub-clause (viii) or Clause (e) of Section 200.” The Hindi page nests sub-clause (viii) within clause (e). The authorized English translation of the 2010 bye-laws also gives the nested address while reading it with section 214. The 2023 notice opens a thirty-day consultation under section 216. [English draft](https://archive.org/download/in.gazette.haryana.2023-12-22.Ordinary_No-09-123-2023-4C-II/Ordinary_No-09-123-2023-4C-II.pdf#page=2) · [Hindi draft page](https://archive.org/download/in.gazette.haryana.2023-12-22.Ordinary_No-09-123-2023-4C-II/Ordinary_No-09-123-2023-4C-II.pdf#page=1) · [Authorized English translation of the 2010 bye-laws](https://ulbharyana.gov.in/Website/DirectorateofUrbanLocalBodies/Images/144d1a14-af92-47d7-bc70-9284fefb247c.pdf#page=6)

**Lean** · `haryana_english_recital_prints_a_disjunction_for_a_nested_locator` compares the two apparent alternatives in English with the nested locator. The bilingual print and earlier translation supply the readings.

## Historical extraction checks

### GA24. Mining commencement images resolve two apparent title errors

The 1958 G.S.R. 432 image prints 1957 and names 1 June 1958 as the appointed day. Its text layer has 1937 in the short title. G.S.R. 436 visibly prints “Mines and Minerals,” where the extraction says “Mines find Minerals.” Both are extraction errors. The readable images also explain why an exact-title matcher placed these citations outside the parent index. [Commencement Gazette image](https://archive.org/download/in.gazette.e.1958.886/E-2069-1958-0076-93701.pdf#page=1) · [Companion Gazette image](https://archive.org/download/in.gazette.e.1958.884/E-2069-1958-0079-93704.pdf#page=1)

**Lean** · `mining_commencement_images_correct_the_extracted_title_and_year` checks the differing transcriptions and the 1957 image year. The original page images supply the corrected values.

### GA25. A 2008 excise committee notice prints subsection 35B(1B)

The searchable layer of G.S.R. 403(E) reports subsection (113). The 27 May 2008 Gazette image prints (1B). Section 35B(1B) authorizes the Board to constitute committees, which matches the notice's subject. [2008 Gazette image](https://archive.org/download/in.gazette.e.2008.448/E_291_2008_001.pdf#page=2) · [Section 35B(1B)](https://indiacode.gov.in/server/api/core/bitstreams/ec305f13-0597-4ec8-b033-f8ca878b79cc/content#page=67)

**Lean** · `excise_committee_notice_image_matches_the_act_and_differs_from_ocr` compares the image, the OCR and the provision. It assumes the visual reading of the printed letter.

## Reproduce and interpret the results

Generate `authority.csv` from the pinned corpus as in the [expanded audit](EXPANDED-AUDIT.md#reproduce). Save the manifest PDFs under their recorded names and their UTF-8 texts beside them, with `--- PDF N ---` markers for one-based page numbers. Use text extraction for wording checks and inspect the linked page images for case readings where the text layer is wrong or empty. The manual-review table is keyed to the original source, citation and extracted subsection. Open rows retain the reason they were held back.

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  cross-act-repro/authority.csv documents \
  vulnerabilities/data/expanded-gazette-authority authority-repro

lean -DwarningAsError=true vulnerabilities/lean/IndiaGazetteAuthorityCohorts.lean
```

The national detector replay reproduced 7,030 candidate flags across 102,255 records, 1,162 cross-Act candidates and 202 enabling-authority flags. All 29 upstream unit tests passed. The 25 theorems check the encoded source readings and modeled legal branches. The audit photographs, effective-date sources and stated assumptions support those models. [Lean proofs](lean/IndiaGazetteAuthorityCohorts.lean) · [Global Law methods](EXPANDED-AUDIT.md)

The twelve Gazette authority passes have checked 9,817 of 19,334 original unindexed rows. 9,517 remain in that queue. The queue covers citations the first-recital parser recognized in the pinned corpus. Additional citations, other texts and later legal changes can contain further defects.

AI assisted with screening, source review, drafting and formalization.
