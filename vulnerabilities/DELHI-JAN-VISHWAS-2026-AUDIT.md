# Delhi Jan Vishwas Act 06 of 2026

This pass traces all eight entries in the Delhi Jan Vishwas (Amendment of Provisions) Act, 2026. The enacted schedule has 63 English and 64 Hindi lettered directions. The English Assembly bill has 63. The amended Water Board schedule contains 30 English and 31 Hindi subject rows. The review checks the corresponding provisions of the principal Acts, the Union electricity amendments and their commencement notice, and the later Delhi accommodation repeal. Source review ran through 10 December 2026. [Enacted Gazette](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf) · [Assembly bill](https://egazette.gov.in/WriteReadData/2026/269273.pdf#page=32) · [Presidential assent summary](https://mha.gov.in/files/achievements_documents/MMAApril_01062026.pdf) · [Schedule index](data/delhi-jan-vishwas-2026/schedule-entries.csv) · [Directions](data/delhi-jan-vishwas-2026/amendment-directions.csv) · [Water schedule addresses](data/delhi-jan-vishwas-2026/water-schedule-addresses.csv)

The numbering, cross-reference, amendment and date checks follow the Global Law method of comparing corpus flags with enacted source text. The review also reads the two Gazette languages and checks defined amounts, hearing and appeal routes, transitional provisions and table layout. The cited PDF pages are physical page numbers. Each theorem tests a concrete consequence of the transcribed wording. An enactment's legal construction and the applicability of a provision to an actual case require separate evidence. [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Lean module](lean/IndiaDelhiJanVishwas2026.lean)

## Amendment Act

### 1. The commencement clause has three printed addresses

In the enacted English text the short title is §1(2) and commencement is §1(3). The enacted Hindi text leaves the short-title sentence unnumbered and labels commencement (1). The English bill used (1) for the title and (2) for commencement. Both enacted texts tie commencement to Gazette publication. The issue is dated 16 April and its electronic identifier includes 18 April. A reader should distinguish the printed section locator, the issue date and the electronic identifier. [Hindi Act](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=2) · [English Act](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=18) · [Bill](https://egazette.gov.in/WriteReadData/2026/269273.pdf#page=32)

`the_short_title_and_commencement_have_three_printed_numberings` checks that the three pairs of printed labels differ. The inputs are labels read directly from the two enactment pages and the bill.

### 2. The English laying clause jumps from §5(1) to §5(4)

The English Gazette labels the duty to lay a difficulty-removal order before the legislature as (4). Hindi and the introduced English bill use (2). The English duty still refers to an order made under (1), and §5(1) imposes a Gazette publication requirement and a two-year limit on making such an order. [English Act](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=19) · [Hindi Act](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=2) · [Bill](https://egazette.gov.in/WriteReadData/2026/269273.pdf#page=33)

`the_laying_label_changes_but_the_order_reference_remains` compares the printed labels and checks the order reference and publication flag.

### 3. The revision formula needs a minimum the ceiling-only provisions do not state

Section 3 increases fines and civil penalties every three years by ten per cent of the prescribed minimum. The shops penalty for general contraventions states a ₹10,000 minimum. The industry construction penalty states only a ₹25,000 ceiling. Applying the formula to that ceiling-only provision needs a premise about what counts as the prescribed minimum. [Revision and industry penalty](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=19) · [Shops penalty](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=21)

`periodic_revision_can_calculate_from_a_stated_minimum_only` computes ₹1,000 on the express ₹10,000 input and leaves the increment unspecified for an absent minimum. It assumes the calculation takes its base from an express number.

## Industrial development

### 4. The first schedule entry misstates the Act number

Item 1 gives year 2010 and number 1 alongside the industrial development title. The Department of Industries copy and commencement notice identify the named Act as Delhi Act 08 of 2010. [Item 1](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=19) · [Principal Act](https://industries.delhi.gov.in/sites/default/files/generic_multiple_files/act2010.pdf#page=2) · [Commencement notice](https://industries.delhi.gov.in/sites/default/files/Industries/circulars-orders/notification1_0.pdf)

`the_industry_schedule_and_principal_act_give_different_numbers` shows agreement on year and disagreement on number. The same Act is identified by its substantive title in the two sources.

### 5. The new adjudication and appeal provisions are placed after an omitted section

Item 1(B) omits §§28–29. Item 1(E) then says to insert §§28A and 28B after existing §28. The principal Act's §28 is the former prosecution provision. A consolidation that executes the directions in order and requires the anchor to survive hits a missing target. Using the former section's position is a possible reading. [Item 1(B) and (E)](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=20) · [Principal §28](https://industries.delhi.gov.in/sites/default/files/generic_multiple_files/act2010.pdf#page=32)

`the_industry_insertion_names_an_anchor_removed_by_the_prior_direction` applies the omission to the surrounding numbers and checks the address requested by the insertion. It assumes sequential edits and compares the labels independently of the legal effectiveness of the new procedures.

### 6. The ordinary company-officer defence switches from both facts to either fact

Former §30(1) required an officer seeking the defence to show lack of knowledge and due diligence. The substituted §30(1) makes those alternatives. The separate consent, connivance and neglect branch in §30(2) remains relevant to the facts. [Former §30](https://industries.delhi.gov.in/sites/default/files/generic_multiple_files/act2010.pdf#page=33) · [Substituted §30](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=20)

`either_fact_now_satisfies_the_ordinary_company_officer_defence` applies the earlier conjunction and new disjunction to an officer who can prove only one fact. Its conditions model the proviso in §30(1).

## Shops and establishments

### 7. The false-entry civil penalty sits outside the express order-making clause

Item 2(B) gives wilfully false entries under §41 a ₹500–₹5,000 civil penalty. Section 40(1) expressly excludes §41, and new §45(1)(iii) names §40 for the adjudicating officer's order. The English appointment clause uses broader wording about penalties under the Act. Its Hindi counterpart expressly refers to §40. The gap is material if the order-making clause controls the officer's jurisdiction. [Principal §40](https://indiacode.gov.in/server/api/core/bitstreams/956ac45e-8b35-4a9e-8934-28ceb1f8ae8e/content#page=23) · [Principal §41](https://indiacode.gov.in/server/api/core/bitstreams/956ac45e-8b35-4a9e-8934-28ceb1f8ae8e/content#page=25) · [New penalty](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=21) · [English order power](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=22) · [Hindi text](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=5)

`the_shops_false_entry_penalty_is_outside_the_express_order_power` checks membership in the new civil-penalty sections, the §40 exceptions and the sections expressly named in the order clause. It assumes §41 is the only basis in the example.

### 8. The Hindi appeal text uses both thirty and sixty days

Both §45(2)(ii) texts permit filing within sixty days of receipt. English §45(2)(iii) uses sixty again for admission after the ordinary period. Hindi (iii) instead uses thirty. On the Hindi wording as printed, a day-45 appeal meets the ordinary filing period and comes after the threshold stated for late admission. [Hindi appeal](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=5) · [English appeal](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=22)

`a_forty_five_day_shops_appeal_falls_between_the_hindi_thresholds` checks the three threshold comparisons. It uses elapsed days after receipt and leaves the treatment of condonation to the applicable reading.

### 9. The recordkeeping penalty keeps its daily accrual language

Principal §40(2) attached ₹5 to each day of the §33 contravention. Item 2(A)(ii) substitutes the fine phrase with ₹250–₹500 and leaves the daily accrual words outside the substitution. [Principal §40(2)](https://indiacode.gov.in/server/api/core/bitstreams/956ac45e-8b35-4a9e-8934-28ceb1f8ae8e/content#page=23) · [Amendment](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=21)

`the_shops_recordkeeping_substitution_leaves_a_daily_unit` applies the old and amended amounts to three chargeable days. It assumes each day is covered by the retained wording.

## Electricity regulation

### 10. The electricity entry carries the short-title year

Item 3 pairs 2000 with number 2. The enacted Delhi Electricity Reform Act is Delhi Act 2 of 2001 and has 2000 in its short title. The Union Electricity Act schedule also identifies the Delhi Act as 2 of 2001. Item 5 provides a useful control because it uses number 7 and year 1999 for a principal Act with 1998 in its short title. [Electricity entry](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=23) · [Electricity principal Act](https://power.delhi.gov.in/sites/default/files/inline-files/delhi_electricity_reform_act_2000.pdf#page=1) · [Union schedule](https://power.delhi.gov.in/sites/default/files/inline-files/theelectricityact_2003.pdf#page=84) · [Markets principal Act](https://www.apmcazadpurdelhi.com/assets/uploads/acts/act_1998.pdf#page=7)

`the_electricity_year_follows_the_title_while_the_markets_year_follows_the_enactment` checks each title year and Act identifier against the printed schedule fields.

### 11. The civil-court deeming clause joins a criminal code title to the other code's Act number

The new §58 first uses the Bharatiya Nyaya Sanhita, Act 45 of 2023, for the judicial-proceedings clause. Its English civil-court limb then uses the same title for section 215 and Chapter XXVIII while giving Act 46 of 2023. Hindi names the Bharatiya Nagarik Suraksha Sanhita for the second limb, where those procedural provisions are located. [English §58](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=23) · [Hindi §58](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=6) · [Act 45](https://egazette.gov.in/WriteReadData/2023/250883.pdf) · [Act 46](https://egazette.gov.in/WriteReadData/2023/250884.pdf)

`the_electricity_civil_court_reference_crosses_criminal_code_identifiers` checks the exact title-and-number pairs against the two Gazette Acts. The Hindi pair identifies Act 46.

### 12. The English public-servant definition gives the right number under a different title

Amended §59 points to §2(28) of Act 45 of 2023, where the Bharatiya Nyaya Sanhita defines public servant. English instead names the Bharatiya Nagrik Sanhita. Hindi uses the Bharatiya Nyaya Sanhita title. The original §59 used IPC §21 for the same role. [English §59](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=23) · [Hindi §59](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=6) · [Act 45, definitions](https://egazette.gov.in/WriteReadData/2023/250883.pdf#page=4) · [Former §59](https://power.delhi.gov.in/sites/default/files/inline-files/delhi_electricity_reform_act_2000.pdf#page=37)

`the_public_servant_reference_has_the_nyaya_number_with_a_different_english_title` checks the address and official title-and-number pairs. A reader who resolves the title via Act number alone would select Act 45.

### 13. The Delhi and central electricity penalty ceilings differ

Delhi §33(2) states ceilings of ₹100,000 and ₹6,000 per day where the Delhi Act supplies no separate civil penalty. The Union Jan Vishwas amendment to Electricity Act §142 sets ₹10,000–₹500,000 and ₹1,000–₹10,000 per day. S.O. 2552(E) appoints 1 June 2026 for the Union electricity changes. Central §185(3) continues applicable scheduled State enactments to the extent consistent with the central Act. The two scopes and that consistency rule matter before selecting a penalty. [Delhi §33](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=23) · [Union §142 edits](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=124) · [Commencement](https://egazette.gov.in/WriteReadData/2026/272680.pdf#page=2) · [Central §185](https://power.delhi.gov.in/sites/default/files/inline-files/theelectricityact_2003.pdf#page=83)

`the_central_and_delhi_commission_penalties_have_different_stated_bounds` compares the ceilings, central minima and appointed date. It assumes each quoted monetary range applies in its own statutory context.

### 14. The Delhi penalty edit leaves references to two Acts in the central repeal list

The §43 amendment changes the penalty phrase. Its conduct limb still names the Indian Electricity Act, 1910 and the Electricity (Supply) Act, 1948. Delhi §48 also names those Acts. Central Electricity Act §185 repeals both subject to express savings and other provisions. Particular old rules, orders and transitional matters require a savings analysis. [Delhi §§43–48](https://power.delhi.gov.in/sites/default/files/inline-files/delhi_electricity_reform_act_2000.pdf#page=34) · [2026 changes](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=23) · [Central §185](https://power.delhi.gov.in/sites/default/files/inline-files/theelectricityact_2003.pdf#page=82)

`the_delhi_electricity_provisions_retain_two_acts_in_the_union_repeal_list` checks both retained reference lists against the central list. It models the named enactments and leaves the saving conditions open.

## Bed and breakfast establishments

### 15. The disposal period refers to the late-admission subsection

New §26(1) creates the ordinary appeal against a penalty order. Subsection (2) covers discretionary late admission. Subsection (4) applies the sixty-day disposal period to an appeal under (2). A reading that follows the express subsection address leaves ordinary appeals outside that particular clause. [English §26](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=25) · [Hindi §26](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=7)

`the_accommodation_disposal_clock_points_to_condonation` compares the disposal citation with the two procedural labels.

### 16. The later repeal has an appointed-date trigger

Delhi Act 08 of 2026 bears an August Gazette date. Its §1(2) calls for a separate government notification to appoint commencement. The pinned corpus gives the issue date as its `in_force` value and mentions the separate notification in the evidence field. The Assembly's explanatory statement envisages coordinating commencement with a new policy and describes transition measures. The audit identified the requirement for an appointed date in the Act. [Repeal Act](https://delhiassembly.delhi.gov.in/sites/default/files/dlas/govt-bills/275928.pdf#page=3) · [Repeal bill and explanatory statement](https://egazette.gov.in/WriteReadData/2026/275529.pdf#page=6)

`publication_alone_does_not_fill_the_accommodation_repeal_commencement_condition` compares example days with and without an appointed date. Its publication date and appointed-date examples are model inputs, and the theorem proves the condition evaluated for those examples.

### 17. The repeal saving refers to corresponding procedures in a two-section Act

Repeal §2(2) deems earlier actions to have occurred under corresponding provisions of the repeal Act. Its operative sections cover commencement, repeal and savings. There are no substantive counterparts for earlier registration, certification or adjudication and penalty appeals. The distinct protections in §§2(3)–(4) preserve specified accrued matters, proceedings and the effect of General Clauses Act §6. [Repeal §2](https://delhiassembly.delhi.gov.in/sites/default/files/dlas/govt-bills/275928.pdf#page=3) · [Principal registration Act](https://tourism.delhi.gov.in/sites/default/files/tourism/generic_multiple_files/bed_breakfast_act_2007.pdf#page=3) · [New adjudication](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=24) · [New appeal](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=25)

`the_repeal_act_has_no_substantive_counterparts_for_the_named_procedures` checks the section functions against the named earlier procedures. It assumes a counterpart means a substantive provision of this repeal Act and leaves the independent savings intact.

## Agricultural produce markets

### 18. The criminal-procedure substitution points to the wrong subsection

Item 5(D) targets §97(2) for the switch from CrPC §195 and Chapter XXVI to BNSS §215 and Chapter XXVIII. The cited CrPC words appear in §97(3), which deems the inspecting officer to be a civil court. Section 97(2) gives powers under the Code of Civil Procedure. The English and Hindi directions both give the (2) address. [Principal §97](https://www.apmcazadpurdelhi.com/assets/uploads/acts/act_1998.pdf#page=47) · [English direction](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=25) · [Hindi direction](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=8)

`the_markets_procedure_edit_names_the_powers_clause` checks the printed address against the locations of the two functions. A literal amendment at §97(2) looks in the wrong place for the quoted words.

### 19. The Hindi markets entry includes an extra chapter-heading instruction

Hindi item 5(E) directs a change to the marginal heading of Chapter XIV. English item 5(E) immediately turns to §103 and carries no matching chapter-heading instruction. The Hindi lettering advances by one through the end of the entry. [Hindi p. 8](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=8) · [English pp. 25–27](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=25) · [Direction index](data/delhi-jan-vishwas-2026/amendment-directions.csv)

`the_markets_hindi_schedule_adds_a_chapter_heading_direction` compares the observed counts and presence of the Chapter XIV edit. The letter count follows the top-level layout.

### 20. The two by-law penalty texts give different rupee amounts

English §118(3) supplies a ceiling of ₹5,000 and a further ceiling of ₹100 per continuing day after the first contravention. Hindi §118(3) prints ₹25,000 in the base sentence and names ₹500 per day and a ₹25,000 maximum in the continuation sentence. The exact bounds differ regardless of how the Hindi continuation phrase is applied. [English §118(3)](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=27) · [Hindi §118(3)](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=10)

`the_markets_bylaw_penalty_has_different_figures_in_the_two_texts` compares the printed base, day and stated continuation-maximum figures as separate values.

### 21. The rule-breach civil penalty sits outside the express §112A list

The substituted words in §116(4) give a power to provide by rule for a civil penalty up to ₹25,000. New §112A lists §§103, 104, 105(1), 106(a) and 108. The residual §108 is itself conditioned on the absence of another prescribed penalty. The separate §123 route concerns by-laws, identifies a committee or secretary, and has its own appeal. [Principal §§108 and 116](https://www.apmcazadpurdelhi.com/assets/uploads/acts/act_1998.pdf#page=50) · [Principal §116(4)](https://www.apmcazadpurdelhi.com/assets/uploads/acts/act_1998.pdf#page=54) · [Principal §123](https://www.apmcazadpurdelhi.com/assets/uploads/acts/act_1998.pdf#page=57) · [Adjudication list](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=26) · [Rule-penalty amendment](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=27)

`the_markets_rule_breach_penalty_is_outside_the_new_express_adjudication_list` checks the list and the stated ceiling. It assumes the case is based on §116(4) and leaves possible authority in the particular rule open.

### 22. Failure to respond and intentional false information follow different procedures

Section 106(a) requires written notice allowing at least ten days before civil liability for continued failure to supply information without reasonable cause. Section 106(b) retains imprisonment or fine for intentional misinformation. The English clause refers to false or incorrect information in material particulars. Hindi expressly uses false or materially incomplete information. Section 112A expressly names only §106(a) for civil adjudication. [English §§106 and 112A](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=26) · [Hindi §106](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=8)

`the_markets_nonresponse_branch_requires_notice_and_covers_a_different_clause_from_falsehood` checks the minimum notice interval, a missed deadline and the adjudication list. It takes the other elements of the notice route as inputs.

### 23. The new specific provision keeps failure to deliver records and drops standalone obstruction of seizure

Former §107 covered obstructing the taking of records or property under §98 as well as failure to deliver them. Item 5(I) omits it. New §105(1)(c) retains failure to deliver. The separate obstruction limb in §105(1)(a) describes inspection of accounts or an inquiry into the committee. The residual §108 is another potential route if its conditions are met. [Former §§107–108](https://www.apmcazadpurdelhi.com/assets/uploads/acts/act_1998.pdf#page=50) · [New §105](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=25) · [Omission and residual edit](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=26)

`the_markets_new_specific_penalty_keeps_refusal_and_drops_the_standalone_seizure_obstruction_branch` compares conduct named in the two specific penalty provisions. The modeled obstruction occurs during seizure, separately from audit obstruction and failure to deliver.

## Delhi Water Board

### 24. The compensation process differs between languages

English §86(1) assigns the reasonable compensation figure to the Board. Subsection (2) gives a disputed amount an appeal to an authority to be notified by Government. Hindi (1) refers to the concerned member and prior approval of the Board's Chief Executive Officer. Hindi (2) calls for determination on application by the Board. [English §§86(1)–(2)](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=27) · [English continuation](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=28) · [Hindi §86](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=10)

`the_water_compensation_texts_name_different_amount_and_dispute_steps` compares the actors and initiation paths named in each version. Compensation recovery remains a separately stated step in both.

### 25. The Water Board appointment and order provisions name three different second targets

English §91A(1) names §§91 and 107, and §91A(3) names §§91 and 10. Hindi (1) and (3) both name §§91 and 97. Principal §107 concerns obstruction of works, §97 concerns appeals of delegated decisions, and §10 appears in the Water Board schedule for domestic water used for other purposes. The mismatch is especially material for a direct §107 case. [English §91A](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=32) · [Hindi §91A](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=14) · [Principal §97](https://prsindia.org/files/bills_acts/acts_states/delhi/1998/1998Delhi4.pdf#page=18) · [Principal §107](https://prsindia.org/files/bills_acts/acts_states/delhi/1998/1998Delhi4.pdf#page=19) · [First schedule row](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=28)

`the_water_appointment_and_order_lists_name_different_sections` verifies the printed lists and tests whether each includes the works-obstruction provision. It assumes a direct §107 reference and leaves open whether a §91 route incorporating the schedule suffices.

### 26. The first two building-size tiers have overlapping upper bounds

The Fourth Schedule row for §15(5) uses up to 500 square metres and up to 1,000 square metres, followed by above 1,000, for both domestic and non-domestic cases. The first two categories specify different penalties. The Hindi equivalents also use only upper limits for the first two tiers. A sequential reading could give the second tier an implied lower bound of more than 500. [English schedule](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=29) · [Hindi schedule](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=11)

`the_water_building_notice_upper_thresholds_overlap` uses a 400-square-metre case in each use category and checks both upper bounds and distinct amounts. It assumes the tiers are read as printed inequalities.

### 27. Two different subject rows share §19(1) and ₹10,000

The amended schedule uses §19(1) for both water wastage or misuse and laying pipes where they can be damaged or polluted. Each row states a base of ₹10,000. The first-column address is dispositive under §91, and the schedule explanation treats subject labels as references. Identical addresses alone cannot determine whether to treat a single incident under one row or both. [English schedule](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=29) · [Hindi schedule](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=11) · [Section 91 and explanation](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=28)

`two_water_subject_rows_share_one_address_and_amount` checks both labels and both amounts as separate row entries.

### 28. The Hindi schedule gives two rows to §35(4)

Hindi includes a broad licensed-plumber row with §35(4) and a narrower negligent-work row also labeled §35(4), each at ₹5,000. In the latter row (4) appears at the top of the next page. English combines negligent work into a single §35(4) row. [Hindi table and continuation](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=12) · [English table](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=31)

`the_water_hindi_table_repeats_the_negligent_work_subsection` counts the §35(4) label in the two row lists. It assumes the page-top (4) completes the earlier Hindi row.

### 29. The works-obstruction row combines the base and repeated penalty in one sentence

Section 91(c) directs the reader to column 4 for an additional civil penalty. The §107 row runs its ₹25,000 base and up-to-₹50,000 repeat wording together across the amount columns. Reading ₹50,000 as a total yields a different ceiling from adding it to the base. [Section 91(c)](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=28) · [English §107 row](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=32) · [Hindi §107 row](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=13)

`the_water_works_obstruction_row_has_no_separate_add_on_amount` checks the absence of a separate amount in the transcribed repeated-penalty cell and the difference between the two calculations. It leaves the construction of the repeat sentence open.

### 30. The inquiry rule provision assigns the Board a rulemaking role

New §91A(4) lets the Board prescribe inquiry procedure by rules. Principal §108 assigns general rulemaking to the Government after consultation with the Board, and §109 separately assigns regulation-making to the Board. The new express, procedure-specific power may operate alongside the general powers. [New §91A(4)](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=33) · [Principal §§108–109](https://prsindia.org/files/bills_acts/acts_states/delhi/1998/1998Delhi4.pdf#page=19)

`the_water_adjudication_rule_power_names_the_board` compares the actors named in the three express provisions.

## Degree and diploma education

### 31. Four criminal-code substitutions misquote the old Act number

In both education entries the English directions for §§4(17)(d) and 6(16)(d) quote the IPC as Act 43 of 1860. Both principal Acts print Act 45 of 1860. The new BNS references are identifiable, but a substitution based on matching the whole quoted string would not find that string exactly. [Degree directions](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=33) · [Diploma directions](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=35) · [Degree original §4](https://delhi.gov.in/sites/default/files/centralized-cos/dpci_act_2007_compressed.pdf#page=7) · [Degree original §6](https://delhi.gov.in/sites/default/files/centralized-cos/dpci_act_2007_compressed.pdf#page=10) · [Diploma original §4](https://prsindia.org/files/bills_acts/acts_states/delhi/2007/Act%20No.%207%20of%202007%20Delhi.pdf#page=7) · [Diploma original §6](https://prsindia.org/files/bills_acts/acts_states/delhi/2007/Act%20No.%207%20of%202007%20Delhi.pdf#page=11)

`all_four_education_substitutions_quote_a_different_ipc_act_number` verifies the four printed number pairs. It leaves open the effectiveness of the amendment where the intended words and provisions can otherwise be identified.

### 32. The education inquiry and appeal clauses use different government labels

In the English schedule, both new §18A(4) clauses give the Government the inquiry-procedure power, while both §18B(2) clauses assign the appeal form and manner to the State Government. Both principal Acts define Government in relation to the Lieutenant Governor of Delhi. The inconsistent naming is relevant to identifying the rulemaking authority, even if the different terms can be construed as referring to the same authority in context. [Degree procedure](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=34) · [Diploma procedure](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=36) · [Degree definitions](https://delhi.gov.in/sites/default/files/centralized-cos/dpci_act_2007_compressed.pdf#page=2) · [Diploma definitions](https://prsindia.org/files/bills_acts/acts_states/delhi/2007/Act%20No.%207%20of%202007%20Delhi.pdf#page=3)

`the_education_inquiry_and_appeal_clauses_use_different_authority_labels` compares the two labels as printed strings. Whether they designate a single authority remains a question of construction.

### 33. The diploma adjudicator uses the degree-sector rank benchmark

The degree and diploma versions of §18A(1) both set the minimum rank by reference to the Director (Higher Education). The Directorate of Training and Technical Education circulates the diploma provision as its item. The statutory benchmark is a rank comparison and can be met by an equivalent-ranking appointee if the applicable appointment rules permit it. [Degree §18A](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=34) · [Diploma §18A](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/271875_1.pdf#page=35) · [Technical Education Directorate notice](https://tte.delhi.gov.in/tte/gazette-notification-amendments-publication-delhi-jan-vishwas-amendment-provisions-act-2026)

`the_diploma_adjudication_rank_uses_the_higher_education_benchmark` compares the two named benchmarks and the directorate title as printed.

## Reproduction

Use the pinned PDFs and UTF-8 text sidecars with `--- PDF N ---` physical page markers. The scanner indexes the schedules from the sidecars, checks the source anchors and includes continued Water Board table labels. Some earlier official scans required English OCR. The visual log records the readings checked against the rendered pages, including the Hindi wording and table continuations. [Source manifest](data/delhi-jan-vishwas-2026/sources.csv) · [Checked source anchors](data/delhi-jan-vishwas-2026/checked-anchors.csv) · [Visual checks](data/delhi-jan-vishwas-2026/manual-evidence.csv) · [Lean proofs](lean/IndiaDelhiJanVishwas2026.lean)

```sh
python vulnerabilities/tools/scan_delhi_jan_vishwas_2026.py \
  /path/to/pinned-documents vulnerabilities/data/delhi-jan-vishwas-2026 \
  /path/to/results
lean -DwarningAsError=true vulnerabilities/lean/IndiaDelhiJanVishwas2026.lean
```
