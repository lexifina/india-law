# Food-safety adjudication, laboratory reports and state orders

This audit records twenty-seven findings as of 9 December 2026. It checks national adjudication, analysis and import procedures against the current rules, the October lab compendium, the November and December validity registers, and enforcement orders from Ladakh, Gujarat and Haryana. The September laboratory amendment takes effect on 1 April 2027. [Laboratory Gazette](https://egazette.gov.in/WriteReadData/2026/276298.pdf#page=3) · [Earlier licensing audit](FOOD-SAFETY-LICENSING-AUDIT.md) · [Lean proofs](lean/IndiaFoodSafetyEnforcement.lean)

## Adjudication and access to appeal

### 1. The rules' inquiry list omits the new false-complaint penalty

From 1 October 2026, the proviso to section 39 makes a proven false complaint against a Food Safety Officer liable to a penalty. Rule 3.1.1(5) expressly lists the sections for which the Adjudicating Officer may hold an inquiry. The list, which was updated in 2024 for two earlier conversions to penalties, omits section 39. Ladakh's current appointment notice also describes the appointment by reference to Chapter X. Section 39 is in Chapter VII. Section 68(2)'s provision for penalties for contraventions of the Act may supply a wider basis. [Amendment, entry 62(B)](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=126) · [Commencement](https://egazette.gov.in/WriteReadData/2026/273709.pdf#page=2) · [Rule 3.1.1(5)](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=16) · [Ladakh appointment](https://egazette.ladakh.gov.in/WriteReadData/2026/1779.pdf#page=1)

**Lean.** `the_new_false_complaint_penalty_is_outside_the_express_inquiry_list` checks membership in the printed list. It assumes the current numbering after commencement and leaves the wider reading of section 68(2) open.

### 2. The routing test still speaks of a fine where Parliament converted the sanction to a penalty

The 2023 amendment replaced imprisonment and a fine under section 63 for carrying on a food business without a licence with a monetary penalty. The 2024 rules expressly added sections 61 and 63 to the inquiry list. The earlier routing language in section 42(3) and rule 3.1.1(1)–(2) still describes imprisonment or a fine only. The specific addition supplies an adjudication route, while the preceding text leaves the instructions for routing a penalty case implicit. [2023 Act, entry 35](https://www.dpiit.gov.in/static/uploads/2025/06/f3cb9d645393042b25379d8412af4878.pdf#page=64) · [2023 commencement](https://egazette.gov.in/WriteReadData/2023/249951.pdf) · [2024 rules amendment](https://egazette.gov.in/WriteReadData/2024/258398.pdf#page=2) · [Section 42(3)](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=39) · [Consolidated rule](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=16)

**Lean.** `the_fine_only_routing_words_do_not_name_the_new_licensing_penalty` checks the described sanctions and the express inclusion of section 63. It assumes the changed outcome and leaves how the earlier routing words apply to it open.

### 3. The inquiry notice requires an analyst report even for cases proved by licence records

Rule 3.1.1(7) directs the Adjudicating Officer to annex the Food Analyst's report to the inquiry notice. The amended inquiry list includes carrying on a business without the required licence. A case based on operating records and an absent licence may have no food analysis. The annexure instruction contains no qualification for a matter with no sample. [Rule 3.1.1(5)–(7)](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=16) · [2024 addition](https://egazette.gov.in/WriteReadData/2024/258398.pdf#page=2)

**Lean.** `a_licence_case_can_lack_the_analyst_report_named_in_the_notice_rule` checks the required annexure against a records-only example. It assumes there is no analyst report in that case and leaves any implied qualification open.

### 4. The local-language filing option sits alongside an English translation requirement

Rule 3.3.1(4)(i) permits an appeal, petition or application in the state's local language or English. Rule 3.3.2(2)(ii) requires a true English translation for any document filed in a language other than English. If the general document rule covers the initial appeal memorandum, a filing in the permitted local language still needs an English copy. The filing provision gives no corresponding instruction. [Presentation rule](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=21) · [Language rule](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=23)

**Lean.** `a_local_language_appeal_can_still_require_an_english_copy` checks the two requirements together. It assumes the memorandum is a document under the general language rule and leaves the Tribunal's application of that rule open.

## Sample custody, disclosure and referrals

### 5. The seal-check rule expressly introduces a second category of examiner

Section 46(1) assigns comparison of the received seal and the separately supplied impression to the Food Analyst. Rule 2.4.2(1) also permits an officer authorised by the analyst to make that comparison and record the condition. The statute's clause names the analyst. The additional role comes from the rule. [Act, section 46(1)](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=41) · [Rule 2.4.2(1)](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=12)

**Lean.** `the_seal_check_rule_names_an_examiner_absent_from_the_statutory_clause` checks the two sets of named examiners. It leaves open whether ordinary delegation or another source of authority supports the rule.

### 6. The Act requires an officer copy even for a conforming purchaser sample

Section 46(3)(ii) requires a report to the purchaser and a copy to the Designated Officer for a sample under section 40. Rule 2.4.4(5) expressly directs copies to the Designated Officer only in the conditional clause for adverse or nonconforming findings. A conforming result still falls within the unconditional statutory copy requirement. [Act, section 46(3)](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=41) · [Purchaser procedure](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=13)

**Lean.** `a_conforming_purchaser_report_still_calls_for_an_officer_copy_in_the_act` checks the two conditions on a conforming result. It assumes a qualifying purchaser sample and concerns the rule's express direction.

### 7. The purchaser report provisions leave the purchaser's appeal procedure unstated

Section 46(3) covers reports obtained by both inspectors and purchasers. Subsection (4) sets out an appeal against the Food Analyst's report without specifying a class of appellant. Rule 2.4.6(1) is written for an appeal by a food business operator. It starts the filing clock on receipt of the report from the Designated Officer. A purchaser ordinarily receives the report from the analyst. The procedure gives no express corresponding receipt event for a purchaser who disputes the result. [Act, section 46(3)–(4)](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=41) · [Purchaser report](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=13) · [Appeal rule](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=14)

**Lean.** `the_analysis_appeal_rule_names_the_operator_without_naming_the_purchaser` checks which party is expressly named in the procedure. It leaves a purchaser's standing and possible use of Form VIII open.

### 8. The broken-seal replacement rule names the inspector's reserve part

Section 46(1) provides for a replacement part from the Designated Officer if a container is broken or unfit. In the purchaser procedure, the purchaser sends one part to the analyst and one to the Designated Officer. Rule 2.4.2(4)'s next-working-day dispatch instruction names the parts sent to the officer by the Food Safety Officer. It does not expressly name the purchaser's reserve. [Act, section 46(1)](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=41) · [Replacement rule](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=12) · [Purchaser's reserve part](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=13)

**Lean.** `the_purchasers_reserve_exists_outside_the_express_replacement_dispatch_rule` checks the source of that reserve part against the dispatch wording. It assumes a valid two-part purchaser sample and leaves whether the officer must use the same next-day procedure open.

### 9. The operator's appeal depends on a copy for which the rule supplies no delivery interval

Rule 2.4.2(5) measures the analyst's report dispatch from receipt of the sample. Rule 2.4.2(6) separately requires the Designated Officer to send the operator a copy and supplies no express delivery interval. Rule 2.4.6(1) starts the operator's 30-day appeal period on receipt of that copy. The analyst can meet the first deadline while the start of the appeal period moves with the officer's forwarding date. [Report and forwarding](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=12) · [Appeal rule](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=14)

**Lean.** `different_operator_receipt_dates_can_move_the_same_reports_appeal_deadline` checks receipt on day 14 or day 28 for the same report with a 30-day appeal period. It assumes the two example delivery dates and leaves the consequences of an actual delay open.

### 10. The mandatory conflicting-report referral has no express equivalent of the appeal dispatch clock

Section 47(1)(c) requires a referral when the official and requested accredited-laboratory reports differ. Section 46(4) gives the Designated Officer a choice whether to refer a matter after an appeal. The 30-day dispatch period in rule 2.4.6(1) attaches to that appeal procedure. The statute's separate obligation on variance does not state when the reserve part must be sent. [Act, section 47(1)(c)](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=42) · [Act, section 46(4)](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=41) · [Appeal dispatch clock](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=14)

**Lean.** `the_thirty_day_referral_clock_names_the_appeal_route_only` checks the trigger named in the rule. It assumes the two statutory routes can arise separately and leaves parallel proceedings and any general duty of timely dispatch open.

### 11. The signed referral order counts working days where the rules count days

Rule 2.4.6(3) sets fourteen days from receipt of a sample for the signed referral certificate, with an explanation and estimated time if needed. The order of 18 September 2026 directs referral laboratories to report appeal samples within fourteen working days and connects timeliness to recall evaluation. The notification taking effect on 1 April 2027 again states fourteen days and preserves a delay explanation. [Current rule](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=15) · [Signed September order](https://www.fssai.gov.in/docs/food-law/advisory/Order%20dated%2018.09.2026%20to%20referral%20laboratory.pdf#page=1) · [April 2027 provision](https://egazette.gov.in/WriteReadData/2026/276298.pdf#page=4)

**Lean.** `the_working_day_order_can_allow_a_report_after_the_calendar_day_limit` compares fourteen calendar days including four nonworking days with fourteen working days. It assumes no separate notification extending the example deadline.

## Laboratory forms and accreditation

### 12. The laboratory regulations and the analysis rules name different report forms before April 2027

The outgoing regulation 2.3.1(2) refers to Forms A and B for the referral certificate and analyst report. Rules 2.4.6(3) and 2.4.2(5) specify Forms XI and VII A. The September 2026 Gazette aligns the laboratory regulation with the rules from 1 April 2027. The earlier naming continues in the laboratory text until then. [October compendium, outgoing paragraph](https://fssai.gov.in/docs/food-law/regulations/Comp_Laboratory%20and%20Sampling%20analysis%20%28IV%29.pdf#page=3) · [Replacement paragraph](https://fssai.gov.in/docs/food-law/regulations/Comp_Laboratory%20and%20Sampling%20analysis%20%28IV%29.pdf#page=4) · [Analyst's form](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=12) · [Referral form](https://fssai.gov.in/upload/uploadfiles/files/FSS_Gazete_Rules_2011%20comendium.pdf#page=15) · [Commencement](https://egazette.gov.in/WriteReadData/2026/276298.pdf#page=3)

**Lean.** `the_legacy_regulations_and_sampling_rules_name_different_report_forms` compares the two form pairs. It assumes a regulatory report during the interval and leaves any priority between the two instruments open.

### 13. The October compendium omits the legacy form pages before their removal takes effect

The October compilation prints the outgoing cross-reference to Forms A and B and dates its replacement to 1 April 2027. The compilation marks an omission of the two forms and ends without their bodies. The earlier laboratory compilation reproduces them. The Gazette puts the omission under the same April commencement as the replacement, leaving a period in which the current compilation still points to legacy forms absent from its own pages. [Outgoing paragraph](https://fssai.gov.in/docs/food-law/regulations/Comp_Laboratory%20and%20Sampling%20analysis%20%28IV%29.pdf#page=3) · [October omission line](https://fssai.gov.in/docs/food-law/regulations/Comp_Laboratory%20and%20Sampling%20analysis%20%28IV%29.pdf#page=5) · [Gazette](https://egazette.gov.in/WriteReadData/2026/276298.pdf#page=3) · [Earlier compendium](https://fssai.gov.in/upload/uploadfiles/files/Compendium_Lab_Sample_Regulations_13_08_2020.pdf)

**Lean.** `the_october_compendium_omits_form_bodies_before_the_omission_commences` checks the compendium date, the future commencement and the absence of a legacy form body. It assumes the recorded contents of these editions.

### 14. One FSSAI registration number appears with two laboratory accreditation certificates

The December register gives registration `42/S/FSSAI/2016` to Scientific Food Testing Services in the valid annex with certificate `TC-9951`. It also gives that registration number to Confederation for Ayurvedic Renaissance Keralam in the expired annex with certificate `TC-14591`. The November register already prints the two names under the same FSSAI number. A lookup restricted to that number returns incompatible identities and, in December, different validity entries. [December valid entry](https://fssai.gov.in/docs/food-law/advisory/Validity%20order%20dated%2004.12.2026%20%28with%20list%20of%20laboratories%29.pdf#page=21) · [December expired entry](https://fssai.gov.in/docs/food-law/advisory/Validity%20order%20dated%2004.12.2026%20%28with%20list%20of%20laboratories%29.pdf#page=27) · [November Chennai entry](https://www.fssai.gov.in/docs/food-law/advisory/Validity%20order%20dated%2006.11.2026%20%28with%20list%20of%20laboratories%29.pdf#page=20) · [November Kerala entry](https://www.fssai.gov.in/docs/food-law/advisory/Validity%20order%20dated%2006.11.2026%20%28with%20list%20of%20laboratories%29.pdf#page=18)

**Lean.** `one_fssai_registration_maps_to_two_accreditation_certificates` checks equality of the printed FSSAI fields and inequality of the NABL fields. It assumes the fields printed in those rows and leaves the laboratory-specific legal accreditation decisions to the underlying records.

### 15. The December laboratory cover and annexes use different validity reference dates

The signed cover describes the list as showing validity on 1 December. The annex heading uses 4 December, including the list of expired or suspended laboratories. An accreditation event on 3 December would be inside the latter snapshot and outside the former. The cover and headings supply different dates to anyone using the PDF as a dated record. [Cover](https://fssai.gov.in/docs/food-law/advisory/Validity%20order%20dated%2004.12.2026%20%28with%20list%20of%20laboratories%29.pdf#page=1) · [Validity annex](https://fssai.gov.in/docs/food-law/advisory/Validity%20order%20dated%2004.12.2026%20%28with%20list%20of%20laboratories%29.pdf#page=3) · [Expired and suspended annex](https://fssai.gov.in/docs/food-law/advisory/Validity%20order%20dated%2004.12.2026%20%28with%20list%20of%20laboratories%29.pdf#page=25)

**Lean.** `a_validity_change_can_fall_between_the_registers_two_reference_dates` checks that 3 December is between the printed dates. It uses a hypothetical change and leaves the update dates for individual entries open.

## Import testing and review

### 16. An explanation for import testing delay leaves the five-day statutory reporting period unmet

Section 47(5) gives the notified laboratory five days to send the import analysis report. The import regulations also require a five-day report and separately direct a written explanation when the laboratory cannot test in time. The April 2027 lab rule repeats the five-day period and the written explanation. Neither of those delay clauses expressly specifies a new date or says that the explanation displaces the statutory period. [Act, section 47(5)](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=43) · [Import delay language](https://fssai.gov.in/upload/uploadfiles/files/Compendium_Import_VII_06_11_2025.pdf#page=13) · [Lab amendment](https://egazette.gov.in/WriteReadData/2026/276298.pdf#page=4)

**Lean.** `reporting_import_delay_can_leave_the_statutory_report_period_unmet` checks a written explanation on day five and a report on day seven. It assumes no separate extension applies and leaves the consequences of delay open.

### 17. Use of a recognised fallback test can still raise the prior-approval question

From May 2026, import regulation 10(4)(b) permits a validated method prescribed by a recognised body where the Authority's manuals lack a method for the parameter. The next clause still requires prior permission to use a new test or method. A recognised method can be new to the laboratory or to a particular article of food. The amendment leaves the relationship between the fallback permission and the new-method permission rule unstated. [Amendment to 10(4)(b)](https://www.fssai.gov.in/upload/notifications/2025/11/690c2be295f55Gazette%20Notification%20dt%2027.10.2025.pdf#page=3) · [Retained clause 10(4)(c)](https://fssai.gov.in/upload/uploadfiles/files/Compendium_Import_VII_06_11_2025.pdf#page=14)

**Lean.** `a_recognised_fallback_can_also_fit_the_import_rules_prior_permission_language` checks simultaneous eligibility for both descriptions. It assumes the fallback is recognised and qualifies as new under the retained clause. The proof leaves that construction open.

### 18. The early import referral route and the appeal referral route cover different results

Import regulation 9(10) says a second sample may be referred on request if the first sample is found unsafe. Regulation 10(6)–(7) allows an appeal after a non-conformance report and requires forwarding the second sample on that appeal. A nonconformity can lead to rejection without a finding of unsafe food. Staff following only the earlier unsafe-sample provision would miss the mandatory forwarding route for that case. [Unsafe-sample route](https://fssai.gov.in/upload/uploadfiles/files/Compendium_Import_VII_06_11_2025.pdf#page=13) · [Appeal route](https://fssai.gov.in/upload/uploadfiles/files/Compendium_Import_VII_06_11_2025.pdf#page=15)

**Lean.** `the_import_appeal_referral_can_apply_outside_the_earlier_unsafe_route` assumes a timely appeal, a nonconformity finding and no finding of unsafe food. It checks which of the two clauses reaches that case.

### 19. Review of an import rejection may still be timely after the lab appeal deadline

Regulation 10(6) gives fifteen days from receipt of the non-conformance report to appeal the laboratory result. Regulation 15(2) gives fifteen working days from receipt of the rejection for review of the Authorised Officer's order. The same day can bring both documents. The review window can then outlast the laboratory appeal window. [Lab appeal](https://fssai.gov.in/upload/uploadfiles/files/Compendium_Import_VII_06_11_2025.pdf#page=15) · [Order review](https://fssai.gov.in/upload/uploadfiles/files/Compendium_Import_VII_06_11_2025.pdf#page=21)

**Lean.** `a_filing_can_be_late_for_lab_appeal_and_timely_for_review` assumes same-day receipt and four nonworking days within the next seventeen days. It checks the two clocks and leaves any discretionary extension open.

### 20. Import sample retention can end between the first review and a second appeal

Regulation 16(1) provides ordinary retention for thirty days and continued retention while a review or legal proceeding is pending. It also allows disposal of the remaining sample once review is disallowed. Regulation 15(3)(j) separately gives fifteen days after receipt of the review order for a second appeal. If review is disallowed after thirty days and the second appeal has yet to be filed, the retention provisions do not expressly preserve the sample through the remaining appeal window. [Second appeal](https://fssai.gov.in/upload/uploadfiles/files/Compendium_Import_VII_06_11_2025.pdf#page=22) · [Retention and disposal](https://fssai.gov.in/upload/uploadfiles/files/Compendium_Import_VII_06_11_2025.pdf#page=23)

**Lean.** `a_first_review_can_end_while_time_remains_for_a_second_import_appeal` uses a day-36 denial and checks day 39. It assumes the order is received on day 36, no proceeding is pending on day 39 and no other preservation direction applies.

### 21. The ten-day import review clock also names the officer's reply

Regulation 15(3)(e) sets ten working days after the importer's review application and the Authorised Officer's reply, without assigning a response period to that officer in regulation 15. If both events must occur before the ten-day clock starts, late receipt of the reply moves the date for disposing of the review even when the importer filed a complete application promptly. [Review procedure](https://fssai.gov.in/upload/uploadfiles/files/Compendium_Import_VII_06_11_2025.pdf#page=21) · [Disposal clock](https://fssai.gov.in/upload/uploadfiles/files/Compendium_Import_VII_06_11_2025.pdf#page=22)

**Lean.** `waiting_for_an_officer_reply_can_move_the_ten_day_review_deadline` compares starting the clock on the filing day with starting on the eighth working day, when the reply arrives. It leaves the competing readings of the starting event open.

## State orders and the national dairy proposal

### 22. Gujarat's recital cites a product clause as a general prohibition power

The Gujarat dairy analogue order describes regulation 2.1.1(10) as empowering the state to prohibit dangerous, adulterated or unsafe products. That clause restricts sale of specified milk products containing substances not found in milk and has express qualifications. Section 30(2)(a), which the order also invokes, supplies the Commissioner's public-health power for a notified prohibition. [Gujarat Gazette, page 29-2](https://egazette.gujarat.gov.in/ViewPdf2.aspx?docid=20260806104830740.pdf&cdbid=feb6038d2fd0a9a498410c82e5ead16e&contentType=application%2Fpdf#page=2) · [Sales clause](https://fssai.gov.in/upload/uploadfiles/files/Comp_Prohibition%20and%20Restrcition%20of%20sales%20XI_01042025.pdf#page=2) · [Act, section 30](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=29)

**Lean.** `the_gujarat_recital_ascribes_the_commissioners_power_to_a_product_clause` compares the subjects of the two provisions. It leaves the valid use of section 30(2)(a) in an individual case open.

### 23. Gujarat's recital locates the general receiving temperature in a different part of Schedule 4

The Gujarat order attributes the general 5°C high-risk receiving and storage requirement to Schedule 4, Part III. Part III deals with milk and milk products. The general sentence on receipt of potentially high-risk food at or below 5°C appears in Part II, paragraph 5.1.7. The recital also extends the wording from receipt to maintenance. Other temperature duties can apply under the dairy-specific and general storage provisions. [Gujarat Gazette, page 29-1](https://egazette.gujarat.gov.in/ViewPdf2.aspx?docid=20260806104830740.pdf&cdbid=feb6038d2fd0a9a498410c82e5ead16e&contentType=application%2Fpdf#page=1) · [Schedule 4, paragraph 5.1.7](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=41)

**Lean.** `the_gujarat_recital_names_a_different_schedule_part_from_the_general_receiving_rule` compares the printed parts. It assumes that the cited general temperature sentence is the intended reference and leaves separate dairy cold-storage duties open.

### 24. Gujarat's notification-based sunset can precede a national standard's commencement

The state order ends after a year, on revocation or amendment, or when FSSAI notifies final standards or regulations governing the products, whichever is earliest. A final national rule can be notified with deferred commencement. On a reading keyed to notification, that would end the state order before the incoming national duties start. The September paneer proposal reviewed here is a draft. It does not establish a current sunset date for the Gujarat order. [Gujarat sunset clause](https://egazette.gujarat.gov.in/ViewPdf2.aspx?docid=20260806104830740.pdf&cdbid=feb6038d2fd0a9a498410c82e5ead16e&contentType=application%2Fpdf#page=3) · [September draft](https://fssai.gov.in/docs/food-law/notice-comment/Notification%20dated%2023.09.2026.pdf#page=2)

**Lean.** `a_notification_triggered_state_sunset_can_precede_new_national_duties` assumes hypothetical notification in January and commencement in April, both before the ordinary August anniversary. It checks the order of those dates and leaves construction of the sunset and other existing law open.

### 25. Haryana's paneer subject line describes a narrower order than the operative prohibition

The subject of notification 6026 focuses on dairy analogues represented, offered or sold as paneer. The operative clause prohibits covered analogue or non-dairy paneer regardless of its name and separately addresses its use by food-service businesses. The difference matters to readers who rely on the heading or a summary of the order. [Gazette transcription, operative clauses 1–3](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/states/haryana/gazette/2026/08/17/haryana-ordinary-3-14-3food-ii-2026-6026.md) · [August summary](https://teamleaseregtech.com/updates/article/59047/department-of-food-and-drugs-administration-government-of-haryana-issu/) · [October summary](https://teamleaseregtech.com/updates/article/60709/haryana-govt-prohibits-manufacture-and-sale-of-analoguenon-dairy-panee/)

**Lean.** `the_haryana_operative_clause_covers_an_analogue_under_another_name` checks the difference using a product within the operative definition that is marketed under another name. It assumes the operative text recorded in the Gazette transcription and leaves all other elements and exceptions open.

### 26. The catalogue dates the Haryana orders to signature while the printed issue gives a later date

The pinned Haryana records for notifications 6026 and 6027 place publication and commencement on 17 August 2026. Their transcribed Gazette cover and page headers give 21 August. Both orders use publication to begin a one-year prohibition period. A contemporaneous account distinguishes the signature date from the issue date. A timetable built from the catalogue values alone would start and end each interval four days earlier. [Paneer Gazette transcription](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/states/haryana/gazette/2026/08/17/haryana-ordinary-3-14-3food-ii-2026-6026.md) · [Ghee and butter Gazette transcription](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/states/haryana/gazette/2026/08/17/haryana-ordinary-3-14-3food-ii-2026-6027.md) · [Publication and signature dates](https://www.legalitysimplified.com/haryana-bans-analogue-paneer-statewide-for-a-year-over-risks/)

**Lean.** `the_haryana_order_dates_can_start_different_one_year_intervals` checks that 19 August lies between the two dates. It assumes the two recorded dates and leaves any separate publication event outside the sampled sources open.

### 27. The national draft explains how existing labels should change and leaves the transition out of the proposed clause

The September draft's introductory explanation tells already licensed or registered dairy analogue products to discontinue the use of the term paneer in naming, labelling or marketing. The proposed insertion itself identifies the product category to be prohibited. It gives no timetable or operative instructions for existing licences, printed labels or stocks. This finding concerns the proposed text in the Gazette. [Explanatory wording](https://fssai.gov.in/docs/food-law/notice-comment/Notification%20dated%2023.09.2026.pdf#page=2) · [Proposed insertion](https://fssai.gov.in/docs/food-law/notice-comment/Notification%20dated%2023.09.2026.pdf#page=3)

**Lean.** `the_dairy_proposal_describes_legacy_labels_without_an_express_operative_transition` checks whether the explanation addresses existing labels and whether the insertion sets a transition. It assumes this draft version and leaves the eventual final text open.

## Coverage and replay

The [source manifest](data/food-safety-enforcement/sources.csv) identifies 169 selected pages from 24 PDFs and five text sources. The [numbered inventory](data/food-safety-enforcement/numbered-units.csv) locates 53 sections, rules, forms, amendment entries and appointment rows. The [wording checks](data/food-safety-enforcement/checked-anchors.csv) cover 82 text anchors. The [manual evidence](data/food-safety-enforcement/manual-evidence.csv) records 15 additional observations. The [registration comparison](data/food-safety-enforcement/lab-registration-collisions.csv) checks both accreditation-number formats across 257 November and 263 December registration rows.

The [pinned corpus screen](data/food-safety-enforcement/corpus-coverage.csv) checked 96,813 records. It found 151 matches in [138 documents](data/food-safety-enforcement/corpus-mentions.csv) across adjudication, laboratory analysis, officer appointments, import review and public-health prohibitions. The screen supplements the [nationwide detector run](EXPANDED-AUDIT.md#coverage-and-detector-results).

Use the [expanded audit instructions](EXPANDED-AUDIT.md#reproduce) to extract the India Law corpus. Save each source under its manifest filename. Digests identify the versions used. The Haryana findings use pinned transcriptions and separately published accounts. The signed referral order and the laboratory rows were also read in their rendered PDFs. On macOS, extract selectable text and replay the generated CSVs as follows.

```sh
swiftc vulnerabilities/tools/extract_paginated_pdf_text.swift -o extract-food-enforcement-pdfs
./extract-food-enforcement-pdfs food-enforcement-sources/*.pdf
python3 vulnerabilities/tools/scan_food_safety_enforcement.py \
  india-legislation food-enforcement-sources vulnerabilities/data/food-safety-enforcement food-enforcement-results
```

Build `IndiaFoodSafetyEnforcement.lean` using the [Global Law setup](README.md#reproduce-the-flags). Each finding gives the premises and limits of its proof.
