# Uttar Pradesh and Rajasthan statutory arbitration audit

This follow-up resolves eight section records flagged by the 1940 Arbitration Act screen. It compares the statutory routes in six principal Acts, the successor revenue and labour provisions, related court decisions and new Gazette material. Each entry states the facts taken from the source and the part checked in Lean.

The 70 entries include 2 drafting or implementation defects, 3 printed discrepancies, 17 legacy citations, 40 procedural checks, 2 commencement checks, 1 case-specific check and 5 controls. A retained reference can raise a construction question even where a savings clause preserves the route.

## Municipal appeals and procedure in Uttar Pradesh

### 1. The municipal fund names awards under the earlier Arbitration Act

**Legacy citation.** Section 140(g)(i) still names the Arbitration Act, 1940 for one class of sums payable from the Corporation fund. The clause lists State Government orders and civil court decrees or orders separately. Section 85 of the 1996 Act supplies the repeal and savings. [Municipal fund award clause](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=100) · [Arbitration repeal](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=39)

**Lean.** `municipal_fund_award_clause_still_names_the_old_arbitration_act` checks the identity of the older Act the payment clause names. It assumes the printed award category.

### 2. The municipal appeal provisions use two names for the assessment record

**Printed discrepancy.** India Code’s English section 472(2)(d) uses assessment book. Section 213(1) authorizes alteration of the assessment list, and section 473(c) uses assessment list for the related starting event. Gorakhpur’s section 472(2)(d) also uses assessment list. The variation matters to a literal lookup of the prerequisite. [India Code appeal prerequisite](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=243) · [Section 213(1) amendment power](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=131) · [Starting event uses assessment list](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=244) · [Gorakhpur appeal prerequisite](https://www.gorakhpurnagarnigam.up.gov.in/Uttar-Pradesh-Uttarakhand-Municipal-Corporation-Act-1959.pdf#page=268)

**Lean.** `municipal_appeal_edition_uses_a_different_assessment_record_name` compares the transcribed names and identifies the wording that matches section 213(1).

### 3. The fifteen-day municipal appeal has more than one starting event

**Procedural check.** Section 472(2)(a) counts fifteen days from accrual of cause. Section 473 distinguishes disposal of the annual-value objection, tax objection or assessment alteration objection from demand or service of the bill for other taxes. [Fifteen days and first two start events](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=243) · [Alteration objection and demand or bill](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=244)

**Lean.** `municipal_appeal_clock_has_different_start_events_for_different_claims` checks which categories begin on disposal. It assumes the type of decision under appeal and the applicable starting event.

### 4. Deposit for an annual-value appeal depends on a bill being presented

**Procedural check.** Section 472(2)(e) requires deposit of the amount claimed for a tax appeal. For an annual-value appeal the clause adds presentation of a property-tax bill on that valuation. [Deposit condition](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=243)

**Lean.** `an_annual_value_appeal_has_a_separate_bill_condition_for_deposit` checks the two branches and holds the remaining appeal conditions fixed.

### 5. Municipal tax arbitration needs a joint written request during the pending appeal

**Procedural check.** Section 474 gives interested parties the option of a written application to the Judge if all agree while an annual-value or tax appeal is pending and before it is decided. [Arbitration during appeal](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=244)

**Lean.** `municipal_property_appeal_referral_needs_all_parties_writing_and_a_pending_appeal` checks the pending appeal, agreement, writing and decision-stage conditions independently.

### 6. The municipal referral clause still imports the former in-suit procedure

**Legacy citation.** Section 474 names the 1940 Act’s arbitration-in-suits procedure to the extent applicable, with the Judge treated as a court for the application. Afcons explains signed written consent and application of the 1996 Act for a civil referral under CPC section 89. That judgment addresses the CPC referral, and the municipal clause needs its own construction. [Section 474 former in-suit reference](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=244) · [CPC referral with consent and the 1996 Act](https://api.sci.gov.in/judgment/judis/36579.pdf#page=23)

**Lean.** `the_old_municipal_in_suit_reference_and_the_afcons_route_name_different_acts` checks the arbitration Acts identified in the statute and the cited judicial reasoning.

### 7. An expert valuer must be sought before valuation evidence is led

**Procedural check.** Section 475 allows a request before the hearing or during it before valuation evidence. The Judge has discretion to appoint. An applicant other than the Municipal Commissioner must give the required security. [Evidence stage and application](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=244)

**Lean.** `municipal_expert_valuation_depends_on_evidence_stage_and_security` checks the eligibility predicates and the Commissioner’s security exception. It assumes any security the Judge requires has been provided.

### 8. The further property appeal has an amount or legal-ground condition

**Procedural check.** Section 476 allows the District Judge appeal if the annual value fixed is above twelve thousand rupees or, for another section 472 decision, on a question of law, usage having the force of law, or document construction. Filing is due within one month of the Judge’s decision. [Value and alternative legal grounds](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=245)

**Lean.** `the_district_judge_route_has_a_value_or_legal_ground_and_a_time_limit` checks the strict twelve-thousand boundary, a separately available legal ground and the stated time limit.

### 9. The costs clause includes arbitration and valuation in the appeal accounting

**Procedural check.** Section 477 includes the costs of a section 474 arbitration and a section 475 valuation in a section 472 appeal. The Judge directs which parties pay and in what proportions. The recovery mechanism refers to a decree of the Court of Small Causes under the 1887 Act. [Costs and decree-like recovery](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=245)

**Lean.** `municipal_appeal_costs_include_arbitration_and_valuation_costs` checks the three provision addresses and the statute identified for decree-like recovery.

### 10. Both rendered copies retain the demolition appeal’s assessment book

**Control.** India Code’s extracted text skips the words identifying the Commissioner’s assessment book within section 480(2). The rendered India Code page and Gorakhpur’s published page both show the full phrase. This is a text-layer difference. [India Code text-layer gap](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=246) · [Gorakhpur rendered section 480(2)](https://www.gorakhpurnagarnigam.up.gov.in/Uttar-Pradesh-Uttarakhand-Municipal-Corporation-Act-1959.pdf#page=271)

**Lean.** `both_rendered_municipal_editions_show_the_register_missing_from_the_extract` checks agreement between the two visually verified locators and the shorter transcribed extraction.

### 11. The demolition second appeal has a distinct two-thousand-rupee threshold

**Procedural check.** Both publications of section 480(2) require annual value exceeding two thousand rupees and filing within one month of the Judge’s decision. The earlier appeal from the demolition order uses its own rule in section 395. [Demolition second appeal thresholds](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=246)

**Lean.** `demolition_second_appeal_has_a_distinct_strict_value_threshold` checks the strict value boundary and the month limit for the second appeal.

### 12. Restrictions on exhumation carry a citation to the 1898 procedure Code

**Legacy citation.** Section 417(1)(d) expressly names section 176 of the 1898 Code in its exhumation exception and also recognizes other law in force. BNSS section 196(6) provides for a Magistrate to cause disinterment and examination in a death inquiry. [Municipal exhumation exception](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=222) · [BNSS disinterment provision](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=65)

**Lean.** `the_municipal_exhumation_clause_points_to_the_former_procedure_code` compares the printed locator with the subject-matched current BNSS locator.

### 13. Two municipal magistrate provisions still use the 1898 Code

**Legacy citation.** The proviso to section 487(1) refers to rules under section 17 of the 1898 Code for allocation of work. Section 502 separately adopts the 1898 Code for inquiries and proceedings before the Magistrate to the applicable extent. BNSS section 531 expressly repeals the intervening 1973 Code and sets out savings. [Distribution of business under the old section 17](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=249) · [General inquiry reference](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=253) · [BNSS repeal and savings](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=156)

**Lean.** `the_municipal_magistrate_clauses_still_name_the_1898_code` checks the two old textual addresses and the edition expressly repealed under the BNSS.

### 14. The municipal acquisition tribunal still names the former Evidence Act

**Legacy citation.** Section 377 applies the CPC and Indian Evidence Act, 1872 to the Tribunal to the extent consistent with its statute. Bharatiya Sakshya Adhiniyam section 170 names the 1872 Act in its repeal and separately addresses saved proceedings. [Municipal Tribunal evidence reference](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=206) · [BSA repeal](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=45)

**Lean.** `the_municipal_tribunal_adopts_the_evidence_act_named_in_the_bsa_repeal` checks the earlier Evidence Act cited for the Tribunal against the Act named in the repeal.

## Public moneys recovery and the Revenue Code

### 15. The public-moneys certificate bar names the 1940 arbitration statute

**Legacy citation.** Section 3(5) specifically includes applications under the Arbitration Act, 1940 in the certificate-challenge bar, subject to its express exceptions. [Applications named in the bar](https://indiacode.gov.in/server/api/core/bitstreams/9c4dc18b-9eb6-4696-8a85-ae6f679780cd/content#page=4) · [Repeal and earlier Act identity](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=39)

**Lean.** `the_public_moneys_certificate_clause_retains_the_old_arbitration_act` checks the Act identity in the named example. It assumes a certificate within section 3(1).

### 16. The protest procedure still gives two pre-Code land revenue locators

**Legacy citation.** Section 3(4) and (5) name Land Revenue Act section 183 and Zamindari Abolition and Land Reforms Act section 287-A. Revenue Code section 230(1) repeals the enactments listed in the First Schedule, which includes both Acts. Its separate savings matter to the references. [Two cross-references in the protest and finality provisions](https://indiacode.gov.in/server/api/core/bitstreams/9c4dc18b-9eb6-4696-8a85-ae6f679780cd/content#page=4) · [Both predecessor Acts in the First Schedule](https://indiacode.gov.in/server/api/core/bitstreams/f50138e5-b801-4ade-b326-73043132a9e5/content#page=95)

**Lean.** `the_two_payment_protest_cross_references_point_into_the_repeal_schedule` checks the two printed address pairs against the years of the scheduled Acts.

### 17. The special arbitration bar’s creditor classes are narrower than the certificate clause

**Procedural check.** Section 3(1) provides a certificate process for several creditor types, including specified government and banking companies. Section 3(4) names agreements with the State Government or the Corporation for its express two-party arbitration bar. [Banking and government company certificate roles](https://indiacode.gov.in/server/api/core/bitstreams/9c4dc18b-9eb6-4696-8a85-ae6f679780cd/content#page=3)

**Lean.** `section_3_4_names_fewer_creditor_classes_than_the_certificate_route` checks those class labels with a qualifying agreement and default assumed. Other restrictions remain governed by their own clauses.

### 18. Protest payment stays statutory recovery and an arbitration agreement supplies a further route

**Procedural check.** The proviso to section 3(4) allows recovery to be stayed upon payment to the officer under protest. The payer can make a reference under or otherwise enforce an arbitration agreement in respect of the sum paid. [Payment under protest and agreement route](https://indiacode.gov.in/server/api/core/bitstreams/9c4dc18b-9eb6-4696-8a85-ae6f679780cd/content#page=4)

**Lean.** `payment_under_protest_and_an_arbitration_agreement_have_separate_effects` checks the stay and the agreement-dependent route as separate consequences of the supplied facts.

### 19. Finality of a public-moneys certificate has express exceptions

**Procedural check.** Section 3(5) names the preceding proviso and the two earlier land revenue provisions before imposing finality. It separately restricts injunctions for action taken or intended under the Act. [Exception and finality clause](https://indiacode.gov.in/server/api/core/bitstreams/9c4dc18b-9eb6-4696-8a85-ae6f679780cd/content#page=4)

**Lean.** `public_moneys_certificate_finality_is_subject_to_the_stated_exceptions` checks finality within the statutory clause given the presence of a certificate and a stated exception.

### 20. The recovery savings preserve remedies against persons outside section 3

**Procedural check.** Section 4(1)(b) protects a suit or other remedy against a person outside section 3 in respect of the specified indemnity, guarantee or security interest. Section 4(1)(a) also saves interests created by encumbrance. [Third-person remedies and agreements](https://indiacode.gov.in/server/api/core/bitstreams/9c4dc18b-9eb6-4696-8a85-ae6f679780cd/content#page=4)

**Lean.** `the_recovery_savings_distinguish_a_guarantor_outside_section_3` checks the stated outside-section-3 and protection predicates.

### 21. The pledged-goods sequence has a recorded-reasons exception

**Procedural check.** Section 4(2)(a) ordinarily starts with sale of the pledge and sends a shortfall to land revenue recovery. The proviso permits earlier or concurrent recovery on a State Government safeguarding decision with recorded reasons. [First sale of pledged goods](https://indiacode.gov.in/server/api/core/bitstreams/9c4dc18b-9eb6-4696-8a85-ae6f679780cd/content#page=4) · [Recorded direction and sequence](https://indiacode.gov.in/server/api/core/bitstreams/9c4dc18b-9eb6-4696-8a85-ae6f679780cd/content#page=5)

**Lean.** `early_land_revenue_recovery_of_a_pledge_has_a_reasoned_direction_exception` checks each condition of the statutory exception. It assumes a qualifying pledge.

### 22. Immovable security has a separate Collector certificate requirement

**Procedural check.** Section 4(2)(b) directs sale of the encumbered immovable property or interest by the land-revenue process first. Further proceedings require the Collector’s certificate about lack of prospect of full realization within a reasonable time. [Immovable security and further proceedings](https://indiacode.gov.in/server/api/core/bitstreams/9c4dc18b-9eb6-4696-8a85-ae6f679780cd/content#page=5)

**Lean.** `immovable_security_has_a_separate_certification_condition_for_further_process` checks the separate first-sale and certification requirements.

### 23. The Revenue Code expressly saves enactments using the repealed Acts

**Control.** Section 230(2)(c) provides that the repeal does not affect another enactment in which a repealed enactment has been applied, incorporated or referred to. The saving bears directly on construction of the printed 1972 cross-references. [Enactment reference savings](https://indiacode.gov.in/server/api/core/bitstreams/f50138e5-b801-4ade-b326-73043132a9e5/content#page=90) · [Separate pending-case provision](https://indiacode.gov.in/server/api/core/bitstreams/f50138e5-b801-4ade-b326-73043132a9e5/content#page=91)

**Lean.** `the_revenue_repeal_saves_references_in_other_enactments` checks the location and distinction from section 231’s rule for pending cases.

### 24. The new payment-before-suit clause and the special arbitration proviso differ

**Procedural check.** Revenue Code section 203 expressly offers payment of the claimed amount to the recovery officer, stay, and a civil-court claim for recovery of the sum. The 1972 provision expressly requires payment under protest for its separate stay and agreement route. Any application of the savings or construction rules depends on the proceeding. [Revenue Code payment and stay](https://indiacode.gov.in/server/api/core/bitstreams/f50138e5-b801-4ade-b326-73043132a9e5/content#page=80) · [Civil suit following payment](https://indiacode.gov.in/server/api/core/bitstreams/f50138e5-b801-4ade-b326-73043132a9e5/content#page=81) · [Public moneys protest and agreement](https://indiacode.gov.in/server/api/core/bitstreams/9c4dc18b-9eb6-4696-8a85-ae6f679780cd/content#page=4)

**Lean.** `ordinary_revenue_code_payment_and_the_special_protest_route_have_different_textual_gates` checks the distinct textual payment predicates, leaving incorporation to the applicable savings and construction rules.

### 25. The Revenue Code has separate savings for revenue and civil pending cases

**Control.** Section 231(1) generally preserves prior law for cases pending before the State Government or a revenue court. Subsection (2) keeps a civil case with its court under prior law if the Code would make it exclusively triable by a revenue court. [Both pending case savings](https://indiacode.gov.in/server/api/core/bitstreams/f50138e5-b801-4ade-b326-73043132a9e5/content#page=91)

**Lean.** `the_revenue_code_saves_two_different_categories_of_pending_cases` checks both categories using pendency at commencement and the forum facts as inputs.

### 26. Unique Butyle distinguished the preserved Financial Corporations Act from the UP Act

**Judicial construction.** The Supreme Court held the UP recovery route unavailable in the RDB-covered dispute it decided. Section 34(2) saved the State Financial Corporations Act in that setting. The judgment set aside proceedings under the 1972 UP Act and left legally available remedies under the indicated Acts. [State recovery route outside section 34(2) savings](https://api.sci.gov.in/jonew/judis/18688.pdf#page=6) · [Operative relief](https://api.sci.gov.in/jonew/judis/18688.pdf#page=8) · [Section 34(2) saved laws](https://indiacode.gov.in/server/api/core/bitstreams/fa7a05f7-acd6-444b-8356-e9103fa46b36/content#page=22)

**Lean.** `unique_butyle_distinguishes_the_saved_financial_corporations_act_from_the_up_act` checks the Act identities underlying that distinction. The court’s finding of RDB applicability is a premise.

## Agricultural credit and co-operative recovery

### 27. A financing bank’s recovery claim has an express Registrar route

**Procedural check.** Section 15 sends covered disputes between a financing bank and recipient co-operative society to the Registrar and treats recovery of dues from the financial assistance as a covered dispute. It excludes the society’s discipline of paid employees. [Parties and excluded employee discipline](https://indiacode.gov.in/server/api/core/bitstreams/9db1a7d9-8416-41f0-bc96-005f6d3ee39e/content#page=10)

**Lean.** `agricultural_credit_explicitly_routes_a_bank_recovery_claim_to_the_registrar` checks the parties, recovery category and express exclusion.

### 28. The Registrar’s stay for a regular suit has a two-month condition

**Procedural check.** Under section 16(3) the Registrar may stay action to let a party bring a regular suit over a complicated issue of law and fact. When no suit is brought within two months of the order, the statute directs the Registrar to act under subsection (1). [Timing of the civil-suit route](https://indiacode.gov.in/server/api/core/bitstreams/9db1a7d9-8416-41f0-bc96-005f6d3ee39e/content#page=10)

**Lean.** `the_agricultural_credit_stay_orders_resumption_if_a_suit_is_not_brought_in_two_months` checks the no-suit condition with a valid stay already granted.

### 29. The agricultural-credit exclusion reaches both the reference and appeal

**Legacy citation.** Section 17(2) excludes the Arbitration Act, 1940 from the section 17 reference and appeal. [State section 17(2)](https://indiacode.gov.in/server/api/core/bitstreams/9db1a7d9-8416-41f0-bc96-005f6d3ee39e/content#page=11)

**Lean.** `agricultural_credit_exclusion_covers_reference_and_appeal` checks the Act identity and the two expressly stated stages.

### 30. The agricultural-credit appeal runs from communication of the award

**Procedural check.** Section 17(3) gives an aggrieved person thirty days after the award is communicated. Section 17(1) identifies the Co-operative Tribunal constituted under section 96 of the Co-operative Societies Act. [Receipt-based appeal clock](https://indiacode.gov.in/server/api/core/bitstreams/9db1a7d9-8416-41f0-bc96-005f6d3ee39e/content#page=11) · [Constitution of Tribunal](https://indiacode.gov.in/server/api/core/bitstreams/fd5836cd-4ba2-4d9b-b463-8d3ed2fcaf5b/content#page=59)

**Lean.** `agricultural_credit_award_appeal_runs_from_communication` checks the stated period, trigger and tribunal locator.

### 31. Expiry of the Registrar’s award period alone does not invalidate the award

**Procedural check.** Section 17(1) expressly rejects lateness alone as a basis to invalidate an award, while retaining the stated appeal. [Late award proviso](https://indiacode.gov.in/server/api/core/bitstreams/9db1a7d9-8416-41f0-bc96-005f6d3ee39e/content#page=11)

**Lean.** `expiry_of_the_registrars_award_period_is_insufficient_on_its_own` checks the legal effect attributed to that fact alone. Other defects remain outside the predicate.

### 32. Agricultural credit has its own decree rule and express limitation provisions

**Procedural check.** Section 18 treats a covered award as a decree executable by the competent civil court. Section 24 applies Limitation Act sections 4, 5 and 12, with necessary adaptations, to proceedings under the State Act. [Decree and execution](https://indiacode.gov.in/server/api/core/bitstreams/9db1a7d9-8416-41f0-bc96-005f6d3ee39e/content#page=11) · [Limitation Act provisions](https://indiacode.gov.in/server/api/core/bitstreams/9db1a7d9-8416-41f0-bc96-005f6d3ee39e/content#page=12)

**Lean.** `agricultural_credit_has_its_own_execution_and_limitation_addresses` checks the separate execution and limitation locators.

### 33. The financing bank can step in after the co-operative committee fails to act

**Procedural check.** Section 19(2) starts the committee’s ninety days on receipt of the bank’s direction. If the committee fails to proceed against defaulting members during that period, the bank may use the statutory process itself. [Committee response period and fallback](https://indiacode.gov.in/server/api/core/bitstreams/9db1a7d9-8416-41f0-bc96-005f6d3ee39e/content#page=11)

**Lean.** `the_financing_bank_steps_in_after_the_committee_response_period` checks an example before and after the stated period with the receipt date fixed.

### 34. Agricultural-credit recourse begins with the society’s assets

**Procedural check.** After a decree or award, section 19(3) allows recovery first against the society’s assets, then against members to the extent that they owe the society. Its proviso identifies where an eligible member can dispute the existence or amount of the debt. [Asset order and debt cap](https://indiacode.gov.in/server/api/core/bitstreams/9db1a7d9-8416-41f0-bc96-005f6d3ee39e/content#page=11)

**Lean.** `agricultural_credit_execution_places_society_assets_first_and_caps_member_recovery` checks the order and an amount beyond the member’s modeled cap.

## Motor vehicle requisition in Uttar Pradesh

### 35. Requisition requires a statutory purpose and written service

**Procedural check.** Section 3 lists the defence, public-safety, military and essential-supply grounds for the State Government’s opinion of necessity or expediency. Subsection (2) requires a written order to an owner or person in possession or control, served as prescribed. [Statutory requisition purposes](https://indiacode.gov.in/server/api/core/bitstreams/4b8d9851-408d-4639-8357-6b19733ce144/content#page=3)

**Lean.** `motor_requisition_scope_and_written_service_are_independent_inputs` checks the independent opinion, purpose, written-order and service predicates.

### 36. An aggrieved vehicle owner requests reference through the District Magistrate

**Procedural check.** Section 4(1) starts with the District Magistrate’s valuation under the prevailing local hire rate, with the section 4-A costs taken into account. The proviso requires the owner to request referral from the District Magistrate within the prescribed period. Subsection (2) requires a person qualified for appointment as a High Court judge as arbitrator. [Initial assessment and local rate](https://indiacode.gov.in/server/api/core/bitstreams/4b8d9851-408d-4639-8357-6b19733ce144/content#page=3) · [Owner’s application and arbitrator qualification](https://indiacode.gov.in/server/api/core/bitstreams/4b8d9851-408d-4639-8357-6b19733ce144/content#page=4)

**Lean.** `motor_compensation_starts_with_the_magistrate_and_has_a_separate_reference` checks the request predicates and takes compliance with the prescribed period as a premise.

### 37. Hire-purchase apportionment has a separate agreement and fallback

**Procedural check.** Section 4(1) separately addresses hire purchase in force immediately before requisition. The hirer and financier can agree on apportionment of the total. A State-appointed arbitrator decides it if they lack agreement. [Hire-purchase timing and fallback](https://indiacode.gov.in/server/api/core/bitstreams/4b8d9851-408d-4639-8357-6b19733ce144/content#page=4)

**Lean.** `motor_hire_purchase_apportionment_refers_only_on_default_of_agreement` checks the hire-purchase timing and disagreement predicates for this separate referral.

### 38. The old Arbitration Act exclusion is qualified by rules

**Legacy citation.** Section 4(4) assigns other arbitration matters to rules and excludes the 1940 Act except as the rules provide. The existence and content of any provision under that rule-making power remain relevant to a proceeding. [Section 4(4) exception](https://indiacode.gov.in/server/api/core/bitstreams/4b8d9851-408d-4639-8357-6b19733ce144/content#page=4)

**Lean.** `motor_arbitration_retains_a_rules_exception_to_the_old_act_exclusion` checks the Act identity and the express rule exception.

### 39. The State’s accident-repair allocation depends on comprehensive cover

**Procedural check.** Section 4-A(1)(c) assigns repairs after an accident during requisition to the State in a case without comprehensive insurance. It separately assigns the listed temporary road tax, fuel and lubricant costs to the State. [State accident repair and insurance condition](https://indiacode.gov.in/server/api/core/bitstreams/4b8d9851-408d-4639-8357-6b19733ce144/content#page=4)

**Lean.** `accident_repairs_have_a_specific_comprehensive_insurance_exception` checks the accident timing and comprehensive-cover gates for repairs.

### 40. Both Uttar Pradesh prints use rules as the forum word in the challenge clause

**Printed discrepancy.** The English section 11(1) says that an order shall not be called in question in any rules. The Hindi translated copy also says नियम. This is the wording in the audited editions, and the meaning of the challenge provision requires the authoritative enacted wording and its construction. [English section 11(1)](https://indiacode.gov.in/server/api/core/bitstreams/4b8d9851-408d-4639-8357-6b19733ce144/content#page=6) · [Hindi section 11(1)](https://indiacode.gov.in/server/api/core/bitstreams/c97a431b-fa14-4196-bf88-b40828bc6809/content#page=5)

**Lean.** `both_checked_up_motor_editions_use_rule_language_in_the_challenge_clause` checks the shared printed word with the Uttar Pradesh scope transcribed from the source.

### 41. The requisition order presumption still names the 1872 Act

**Legacy citation.** Section 11(2) uses the Indian Evidence Act, 1872 when an order purports to have been made or signed by a competent authority under the requisition statute. The Bharatiya Sakshya Adhiniyam repeals the named Act subject to savings. [Order presumption](https://indiacode.gov.in/server/api/core/bitstreams/4b8d9851-408d-4639-8357-6b19733ce144/content#page=6) · [BSA repeal](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=45)

**Lean.** `the_motor_order_presumption_still_names_the_repealed_evidence_act` checks the printed identity of the evidentiary regime. It assumes the state clause’s conditions for a purported order.

### 42. The 1970 amendment substituted compensation section 4 and omitted the Schedule separately

**Control.** The original 1970 amendment scan puts substitution of the compensation section in amendment section 3 and omission of the Schedule in amendment section 4. The current India Code consolidation marks both changes. The omitted Schedule is a historical control for any lookup of lettered or numbered items. [Original amendment operations](https://lawsofindia.blinkvisa.com/pdf/uttar_pradesh/1970/1970UP26.pdf#page=3) · [Consolidated Schedule omission](https://indiacode.gov.in/server/api/core/bitstreams/4b8d9851-408d-4639-8357-6b19733ce144/content#page=6)

**Lean.** `the_motor_amendment_distinguishes_substitution_from_schedule_omission` checks the two separate amending addresses.

## Industrial arbitration and the 2025–2026 transition

### 43. The State Act’s voluntary arbitration agreement precedes the section 4-K reference

**Procedural check.** Section 5-B(1) requires a written agreement of employer and workmen for an existing or apprehended dispute before it has been referred to a Labour Court or Tribunal under section 4-K. [Section 5-B(1) conditions](https://indiacode.gov.in/server/api/core/bitstreams/d0c47407-6cf5-4d00-b1bb-913febf9fbf4/content#page=14)

**Lean.** `the_state_industrial_reference_is_written_and_precedes_a_section_4k_reference` checks the dispute scope, party agreement, writing and pre-reference timing.

### 44. The older agreement has an extra recipient and an express publication period

**Procedural check.** State section 5-B(3) names the State Government, Conciliation Officer and Labour Commissioner as recipients and gives fourteen days from receipt for Gazette publication. Industrial Relations Code section 42(4) names the appropriate Government and the conciliation officer for forwarding the copy. [State recipients and clock](https://indiacode.gov.in/server/api/core/bitstreams/d0c47407-6cf5-4d00-b1bb-913febf9fbf4/content#page=15) · [Code forwarding recipients](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=21)

**Lean.** `the_older_state_agreement_has_an_extra_recipient_and_express_gazette_clock` compares the named lists and transcribed fourteen-day period.

### 45. The State and central industrial-arbitration exclusions name different Acts

**Legacy citation.** State section 5-B(5) excludes the Arbitration Act, 1940. Section 42(8) of the Industrial Relations Code excludes the Arbitration and Conciliation Act, 1996 for arbitration under that section. Each exclusion is tied to its own statutory arbitration. [State section 5-B(5)](https://indiacode.gov.in/server/api/core/bitstreams/d0c47407-6cf5-4d00-b1bb-913febf9fbf4/content#page=15) · [Code section 42(8)](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=22)

**Lean.** `the_state_and_code_voluntary_arbitration_clauses_exclude_different_acts_by_name` checks the Act identity in both printed exclusions. Regime selection in particular disputes is a separate legal question.

### 46. State section 13 has its own order-based scope

**Legacy citation.** Section 13 also names the 1940 Act and excludes it for proceedings under orders made under the State Act. Section 5-B separately addresses voluntary arbitration. The two provisions give different descriptions of their scope. [State section 13 order-based exclusion](https://indiacode.gov.in/server/api/core/bitstreams/d0c47407-6cf5-4d00-b1bb-913febf9fbf4/content#page=31)

**Lean.** `state_section_13_uses_the_order_made_under_the_act_as_its_scope` checks the identity and the expressly stated section 13 premise.

### 47. The state-law reference power points to the repealed Central Industrial Disputes Act

**Legacy citation.** State section 12 identifies the central Industrial Disputes Act, 1947, in a clause preserving the State Government’s powers under it unless an order provides otherwise. Amended Industrial Relations Code section 104(1)(c) names central Act 14 of 1947. Uttar Pradesh’s enactment is Act XXVIII of 1947. [State section 12 and central Act XIV in the margin](https://indiacode.gov.in/server/api/core/bitstreams/d0c47407-6cf5-4d00-b1bb-913febf9fbf4/content#page=31) · [Uttar Pradesh Act XXVIII](https://indiacode.gov.in/server/api/core/bitstreams/d0c47407-6cf5-4d00-b1bb-913febf9fbf4/content#page=1) · [Central Act 14 of 1947 in repeal list](https://www.labour.gov.in/static/uploads/2026/02/91ef39e2096112f8b798e6c45c732e2f.pdf#page=2)

**Lean.** `the_state_acts_section_12_points_to_the_central_act_named_in_the_repeal` compares the two Acts with the same year and checks which Act section 12 refers to.

### 48. The two state award clocks use receipt and publication

**Procedural check.** Section 6(3) uses thirty days from receipt for the State Government to publish the award. Section 6-A(1) generally makes the award enforceable thirty days from publication under section 6, subject to its provisos. [Publication clock from receipt](https://indiacode.gov.in/server/api/core/bitstreams/d0c47407-6cf5-4d00-b1bb-913febf9fbf4/content#page=16) · [Enforcement clock from publication](https://indiacode.gov.in/server/api/core/bitstreams/d0c47407-6cf5-4d00-b1bb-913febf9fbf4/content#page=17)

**Lean.** `industrial_award_publication_and_default_enforcement_have_separate_clocks` checks the matching periods and distinct starting events.

### 49. Public grounds and a tainted arbitration award supply separate enforcement exceptions

**Procedural check.** Section 6-A(1) provides for a government declaration on specified public grounds. The further proviso addresses an arbitration award the State Government finds after inquiry was given or obtained through collusion, fraud or misrepresentation. [Public grounds and arbitration proviso](https://indiacode.gov.in/server/api/core/bitstreams/d0c47407-6cf5-4d00-b1bb-913febf9fbf4/content#page=17) · [Inquiry finding about the award](https://indiacode.gov.in/server/api/core/bitstreams/d0c47407-6cf5-4d00-b1bb-913febf9fbf4/content#page=18)

**Lean.** `the_state_award_enforcement_provisos_supply_separate_exceptions` checks the two exceptions under the modeled ordinary expiry, assuming a valid declaration or the stated post-inquiry finding.

### 50. The state standing-order interpretation clause cites a separate repealed central Act

**Legacy citation.** Section 11-C refers to orders certified under the Industrial Employment (Standing Orders) Act, 1946. Amended Code section 104(1)(b) names that Act, separately from central Industrial Disputes Act 14 of 1947. Savings and the status of a given standing order remain relevant. [Certified standing orders under the 1946 Act](https://indiacode.gov.in/server/api/core/bitstreams/d0c47407-6cf5-4d00-b1bb-913febf9fbf4/content#page=30) · [Central Act 20 of 1946 in repeal list](https://www.labour.gov.in/static/uploads/2026/02/91ef39e2096112f8b798e6c45c732e2f.pdf#page=2)

**Lean.** `the_state_standing_order_route_points_to_a_second_act_named_in_the_repeal` checks the distinction between the two repealed central Acts.

### 51. The state contempt provision retains two 1898 procedural locators

**Legacy citation.** Section 11-E deems the Labour Court or Tribunal a civil court for 1898 Code sections 480 and 482. BNSS sections 384 and 385 supply the contemporary summary procedure for specified contempt and the procedure where summary action is unsuitable. [State civil court deeming provision](https://indiacode.gov.in/server/api/core/bitstreams/d0c47407-6cf5-4d00-b1bb-913febf9fbf4/content#page=30) · [BNSS contempt procedure](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=119) · [BNSS referral procedure](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=120)

**Lean.** `the_state_labour_court_deeming_provision_keeps_1898_contempt_addresses` checks the printed locator pair and the subject-matched present pair. Construction of the state deeming clause is a distinct question.

### 52. The state arrest provision still names the Second Schedule to the 1898 Code

**Legacy citation.** Section 15 refers to the old Second Schedule in an express warrantless-arrest power for sufficiently ranked police officers on reasonable suspicion of the relevant statutory violation. The present BNSS prints its offence classification in the First Schedule. [State arrest exception locator](https://indiacode.gov.in/server/api/core/bitstreams/d0c47407-6cf5-4d00-b1bb-913febf9fbf4/content#page=32) · [First Schedule of the BNSS](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=158)

**Lean.** `the_state_arrest_clause_prints_the_earlier_second_schedule_locator` checks which schedule each source names. A particular arrest depends on its own legal and factual predicates.

### 53. The February 2026 amendment uses the Code’s November 2025 commencement

**Commencement check.** The 8 December 2025 Removal of Difficulties Order stated that the Code had commenced on 21 November without expressly repealing the earlier Acts in the commencement notice. Act 1 of 2026, published on 16 February 2026, deems its commencement to be 21 November 2025 and changes the repeal wording. [Enactment, publication and deemed commencement](https://www.labour.gov.in/static/uploads/2026/02/91ef39e2096112f8b798e6c45c732e2f.pdf#page=1) · [Earlier commencement and notice issue](https://www.labour.gov.in/static/uploads/2026/01/c9d4d63520f966dff6960613229c29e4.pdf#page=2)

**Lean.** `the_2026_labour_amendment_reaches_back_to_code_commencement` checks equality of the transcribed commencement dates and the publication ordering.

### 54. Existing labour bodies have a successor-functionality condition

**Procedural check.** Amended section 104(1A) continues tribunals and statutory authorities under the repealed central Acts until the corresponding new bodies become functional. The earlier Removal of Difficulties Order separately used constitution of the new tribunals as the endpoint for continued adjudication by the specified central Act bodies. [Functionality condition](https://www.labour.gov.in/static/uploads/2026/02/91ef39e2096112f8b798e6c45c732e2f.pdf#page=2) · [Earlier order’s adjudication condition](https://www.labour.gov.in/static/uploads/2026/01/c9d4d63520f966dff6960613229c29e4.pdf#page=3)

**Lean.** `the_labour_amendment_transitions_bodies_on_functionality` checks the amendment’s functionality condition. It assumes the body is one covered by the amendment.

### 55. The October 2026 state rule requires an agreement and the arbitrator’s consent

**Procedural check.** Rule 40 uses Form XX for the agreement. It requires party signatures and accompanying consent of the arbitrator or arbitrators in writing or electronically. The rules’ opening Gazette text also addresses supersession of earlier rules and prior acts and omissions. [Rule 40 agreement and consent](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-16.c_202611201614442242/pdf/#page=84) · [Prior acts and omissions in the supersession clause](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-16.c_202611201614442242/pdf/#page=66)

**Lean.** `state_rule_40_requires_signatures_and_accepts_either_consent_medium` checks the two consent media, the need for party signatures and the form number.

### 56. The Code’s majority notice may issue while state Rule 41 says it shall publish

**Printed discrepancy.** Section 42(5) says that the appropriate Government may issue the notice once it is satisfied the referring persons represent the majority of each party. Uttar Pradesh Rule 41 says the State Government shall publish the notice when it is so satisfied. The two formulations differ on discretion on their face. [Section 42(5) permission](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=21) · [Rule 41 direction to publish](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-16.c_202611201614442242/pdf/#page=84)

**Lean.** `the_same_majority_notification_trigger_has_different_printed_modal_verbs` compares the verbs with the majority predicate held fixed. The relationship between the Code and rule remains a question of statutory construction.

### 57. Form XXI’s heading omits the intermediate levels of the section 42 locator

**Drafting or implementation defect.** The heading prints section 42(5)(C). The form’s body directs the reader to sub-clause (c) of clause (i) of the proviso to subsection (5). The Code places the no-union procedure at that nested address. [Form XXI heading](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-16.c_202611201614442242/pdf/#page=112) · [No-union clause within the first limb of the proviso](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=21)

**Lean.** `form_21s_margin_omits_two_levels_of_the_authority_locator` checks the two omitted locator levels and the printed heading against the actual Code structure.

## Rajasthan betterment charges and development authority transitions

### 58. The Rajasthan betterment rate is one quarter and needs State sanction

**Procedural check.** Section 62(1) gives the Trust a power to levy with State Government sanction. Its Hindi print states one quarter of the positive difference between the two estimated market values, clear of buildings. The corresponding English line prints one-forth. Delhi’s inside-development-area rate uses one third. [Section 62(1) sanction](https://indiacode.gov.in/server/api/core/bitstreams/bf29df55-f41d-454c-95da-f3c815b888dd/content#page=90) · [Delhi inside-area fraction](https://indiacode.gov.in/server/api/core/bitstreams/24622c22-e771-4ec6-9999-30e61151f9a8/content#page=23)

**Lean.** `rajasthan_betterment_requires_state_sanction_and_uses_a_different_fraction_from_delhi` checks the sanction gate, the two transcribed fractions and the English spelling shown in the Rajasthan print.

### 59. The Rajasthan assessment routes dissent and unanswered notice to arbitration

**Procedural check.** Under section 63 the Trust can deem a sufficiently advanced scheme completed for assessment. After the person is heard, the period to accept or dissent runs for three months from receipt of written assessment notice. Dissent or no timely response sends the case to section 64. [Receipt clock](https://indiacode.gov.in/server/api/core/bitstreams/bf29df55-f41d-454c-95da-f3c815b888dd/content#page=90)

**Lean.** `rajasthan_betterment_uses_a_receipt_clock_and_refers_dissent_or_silence` checks the period and the referral outcomes after the applicable response deadline.

### 60. The Rajasthan State Government appoints three betterment arbitrators

**Procedural check.** Section 64(1) requires three State Government appointees, at least one with special knowledge of land valuation. The section separately sets out majority decision, replacement of members, removal and setting aside for the stated grounds. [Panel and land expertise](https://indiacode.gov.in/server/api/core/bitstreams/bf29df55-f41d-454c-95da-f3c815b888dd/content#page=91)

**Lean.** `the_rajasthan_betterment_panel_has_three_appointments_and_land_valuation_expertise` checks the panel size and minimum number with special valuation knowledge.

### 61. The Rajasthan betterment provision excludes the older Act in subsection (7)

**Legacy citation.** The printed page identifies Central Act 10 of 1940 in subsection (7). The same text layer reads the subsection marker as (T) and the adjacent word final as filial. The printed page resolves both readings. [Printed subsection (7) and finality in subsection (6)](https://indiacode.gov.in/server/api/core/bitstreams/bf29df55-f41d-454c-95da-f3c815b888dd/content#page=91) · [Matching old Act exclusion](https://indiacode.gov.in/server/api/core/bitstreams/a6a6228f-ddbd-4ad9-979a-c9ba2f286659/content#page=90)

**Lean.** `the_rajasthan_betterment_act_retains_the_old_act_exclusion_in_subsection_7` checks the visually verified subsection number and the identity of the Act it names.

### 62. Rajasthan and Delhi send betterment arrears through different mechanisms

**Procedural check.** Rajasthan section 65(2) refers to the municipal-law method for recovery of municipal claims. Delhi section 40(2) uses recovery as an arrear of land revenue. [Rajasthan arrears recovery](https://indiacode.gov.in/server/api/core/bitstreams/bf29df55-f41d-454c-95da-f3c815b888dd/content#page=92) · [Delhi arrears recovery](https://indiacode.gov.in/server/api/core/bitstreams/24622c22-e771-4ec6-9999-30e61151f9a8/content#page=24)

**Lean.** `rajasthan_and_delhi_betterment_arrears_name_different_recovery_routes` checks the two express recovery routes.

### 63. Ajmer and Jodhpur dissolve their earlier Trusts on constitution of the new Authority

**Procedural check.** Section 96 of each development authority Act addresses the former local Trust. From constitution of the successor Authority, the former Trust loses jurisdiction over the urban area and is dissolved. The Act preserves specified prior matters. Each rule is territorially limited. [Ajmer transfer of jurisdiction](https://indiacode.gov.in/server/api/core/bitstreams/daa4e3e7-b7e4-48e6-b1b4-2c1d20c096aa/content#page=73) · [Jodhpur transfer of jurisdiction](https://indiacode.gov.in/server/api/core/bitstreams/68d63da7-a76d-47cf-ab93-50e8defc11ba/content#page=79)

**Lean.** `the_two_rajasthan_dissolution_clauses_use_local_constitution_as_the_trigger` checks the effect of the specified constitution trigger with the covered urban area assumed.

### 64. Transferred Trust assessments carry consistency and supersession conditions

**Procedural check.** The two section 96 transition clauses deem qualifying prior assessments and valuations to have been made under the new Act if consistent. Their continuation is subject to supersession by the Authority. [Ajmer prior assessments](https://indiacode.gov.in/server/api/core/bitstreams/daa4e3e7-b7e4-48e6-b1b4-2c1d20c096aa/content#page=74) · [Jodhpur prior assessments](https://indiacode.gov.in/server/api/core/bitstreams/68d63da7-a76d-47cf-ab93-50e8defc11ba/content#page=79)

**Lean.** `transferred_trust_assessments_have_compatibility_and_supersession_conditions` checks the timing, compatibility and supersession predicates for prior assessments.

### 65. Development tribunal deadlines differ between orders and threatened injury

**Procedural check.** Section 77(8) of the Ajmer and Jodhpur Acts gives thirty days from communication for an order or notice. For a threatened act or injury affecting a person’s rights, it permits a reference within thirty days of communication or knowledge, subject to other express provisions. [Ajmer order deadline](https://indiacode.gov.in/server/api/core/bitstreams/daa4e3e7-b7e4-48e6-b1b4-2c1d20c096aa/content#page=62) · [Ajmer threatened-act trigger](https://indiacode.gov.in/server/api/core/bitstreams/daa4e3e7-b7e4-48e6-b1b4-2c1d20c096aa/content#page=63) · [Jodhpur order and threatened-act trigger](https://indiacode.gov.in/server/api/core/bitstreams/68d63da7-a76d-47cf-ab93-50e8defc11ba/content#page=67)

**Lean.** `the_rajasthan_development_tribunals_use_different_notice_and_threat_clock_triggers` checks the matching durations and distinct starting event lists.

## Publication and construction controls

### 66. Mathura’s 2025-titled assessment bylaws use publication in November 2026

**Commencement check.** The Mathura–Vrindavan Corporation Gazette text recites a final approval on 15 April 2026. It provides for operation from Gazette publication, and the issue is dated 7 November 2026. The subject is alteration of the assessment list under the municipal Act. [November 2026 Gazette cover](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_ordinary.2026-11-07.c_202611161216531631/pdf/#page=1) · [Approval and publication-based operation](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_ordinary.2026-11-07.c_202611161216531631/pdf/#page=17)

**Lean.** `the_mathura_assessment_bylaws_use_a_gazette_date_later_than_their_title_year_and_vote` compares the title year and the dates of final approval and the Gazette issue.

### 67. The UP General Clauses Act conditions construction of a repealed reference

**Control.** Section 8(1) of the Uttar Pradesh General Clauses Act directs references to a re-enacted provision when the former provision has been repealed and re-enacted, unless a different intention appears. Applying it to the public-moneys references calls for the comparison of the provisions and any special savings. [General Clauses Act construction rule](https://indiacode.gov.in/server/api/core/bitstreams/1e694515-f75e-48db-9873-7a79a9b37e84/content#page=9)

**Lean.** `the_up_construction_rule_has_both_reenactment_and_intention_conditions` checks the reenactment and intention predicates with facts about the former and current provisions supplied.

## Additional checks on the October 2026 arbitration forms

### 68. Form XX starts its award deadline from publication of the arbitration agreement

**Drafting or implementation defect.** The prescribed agreement counts the chosen interval from its publication in the Official Gazette and provides for cancellation if no award is made within that interval or a written extension. Code section 42(4) requires forwarding the agreement. Subsection (5) and State Rule 41 address the majority-based notice. The cited provisions supply no general deadline for publication of every agreement. In a referral with no identified agreement-publication date, the form’s clock has no stated starting day. [Form XX publication-based clock](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-16.c_202611201614442242/pdf/#page=112) · [Forwarding and majority-related notice](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=21) · [Majority-based publication](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-16.c_202611201614442242/pdf/#page=84)

**Lean.** `the_state_form_xx_award_clock_needs_the_agreement_publication_day` checks whether the initial deadline can be computed from a supplied agreement-publication day. The agreed duration and any additional legal basis for publication require separate evidence.

### 69. Form XX’s distribution list includes four offices

**Procedural check.** The form sends copies to the conciliation officer, additional or deputy Labour Commissioner, Labour Commissioner and the Government Secretary. Code section 42(4) names the appropriate Government and conciliation officer. The form’s additional local distribution details matter to a filing checklist. [Form XX local recipients](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-16.c_202611201614442242/pdf/#page=112) · [Code forwarding recipients](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=21)

**Lean.** `the_state_form_xx_copy_list_includes_two_more_offices_than_the_code` checks the printed counts with equivalent government and conciliation recipients recognized as transcribed.

### 70. The initial worker signature and later no-union representation routes use different gates

**Procedural check.** Rule 40(3)(b) provides for an authorized union officer or five duly authorized worker representatives to sign the initial arbitration agreement on behalf of workers. Rule 42 uses a majority resolution in Form XXI to choose no-union representatives to present the case. Form XXI also uses agreement-signing language. Rule 40(3)(c) separately concerns an individual worker. [Initial signature or five representatives](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-16.c_202611201614442242/pdf/#page=84) · [Form XXI authorization language](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-16.c_202611201614442242/pdf/#page=112)

**Lean.** `the_worker_signature_rule_and_no_union_representation_rule_use_different_gates` checks the respective group-signature and representation predicates. It assumes the group route and the stated authorizations.

## Coverage and reproduction

The [land-acquisition transition follow-up](NORTH-LAND-ACQUISITION-TRANSITION-AUDIT.md) reviews the ten 1894 Act mentions across nine of the principal PDF pages.

The pinned Git replay uses the Global Law inclusion predicate across 102,255 documents. The six principal publications supply 543 physical PDF pages for a separate screen of legacy arbitration, criminal, evidence, labour, revenue and land acquisition citations. There were 530 pages with searchable English after excluding watermark-only text. The principal screen recorded 50 mentions in 44 page-and-citation-family rows. The pinned title screen found 78 mentions across 41 documents. The title-search and PDF ledgers keep candidates distinct from the source-checked entries. The eight India Code catalogue items can be cross-referenced by UUID. [Earlier legacy reference audit](ARBITRATION-LEGACY-REFERENCES-AUDIT.md)

The scope is the six principal publications and the cited comparisons. The audit records the literal statutory words, express savings and the proceedings decided by the cited courts. The Uttar Pradesh vehicle requisition rules under section 4(4) and the effects of any further repeal or territorial adaptation remain open source questions. The industrial analysis distinguishes the central Act named in the repeal from the Uttar Pradesh Act and leaves questions of conflict and particular pending cases to their applicable enactments and decisions.

Download the sources and create layout companions with physical page delimiters `--- PDF N ---`. The image-only industrial Act uses English OCR for its text checks. Use the [repository OCR helper](tools/ocr_pages.swift) with page indices 0 to 36. Convert each returned JSON line to its `text` preceded by the physical page delimiter using `page + 1`. The October rules use a [PDFKit text companion](tools/extract_paginated_pdf_text.swift). The layout observations record the selected words confirmed from rendered pages, including cases where the text layer differs.

```sh
python vulnerabilities/tools/scan_state_legacy_arbitration.py \
  /path/to/india-corpus /path/to/global-law/vulnerabilities/scripts /path/to/sources \
  vulnerabilities/data/state-legacy-arbitration /path/to/results
```

[Lean proofs](lean/IndiaStateLegacyArbitration.lean) · [Source manifest](data/state-legacy-arbitration/sources.csv) · [PDF coverage](data/state-legacy-arbitration/pdf-coverage.csv) · [Principal pages](data/state-legacy-arbitration/principal-coverage.csv) · [Citation hits](data/state-legacy-arbitration/principal-candidates.csv) · [Corpus coverage](data/state-legacy-arbitration/corpus-coverage.csv) · [Corpus hits](data/state-legacy-arbitration/corpus-candidates.csv) · [Text anchors](data/state-legacy-arbitration/checked-anchors.csv) · [Numbered units](data/state-legacy-arbitration/numbered-units.csv) · [Visual observations](data/state-legacy-arbitration/manual-evidence.csv) · [Earlier queue resolutions](data/state-legacy-arbitration/closed-catalogue-items.csv)
