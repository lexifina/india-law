# State public-works contract arbitration audit

The audit compares statutory reference, limitation and remedy pathways in Bihar, Madhya Pradesh, Gujarat and Chhattisgarh. It checks Gazette amendments, two editions of the Gujarat Act, selected reported decisions and a Bihar tender clause. The findings cover printed defects and verified conditions affecting forum selection, filing and enforcement. The Lean models use the cited transcriptions, judicial readings and procedural facts as premises.

The statewide comparison uses dated instruments and case-specific rulings. Older consolidations, judicial reprints and enacted Gazettes identify their own source dates. The Bihar revision-delay finding records the referral request in Dayanand Sinha. The Chhattisgarh appointment order leaves the disputed works classification for the arbitrator.

## Bihar

### 1. The English amendment preamble drops the parent section from the second target

The authorized English preamble of Bihar Act 14 of 2020 gives the first target as section 4(1) and prints the second as section (3)(b). The operative clause on the next page identifies both as parts of section 4 and expressly substitutes section 4(3)(b). A lookup driven by the preamble alone loses the parent section of the removal provision. [English preamble's incomplete target](https://indiacode.gov.in/server/api/core/bitstreams/1b75e101-beef-4f01-9cab-f31a84fd3aaa/content#page=2) · [Express operative target](https://indiacode.gov.in/server/api/core/bitstreams/1b75e101-beef-4f01-9cab-f31a84fd3aaa/content#page=3)

**Lean.** `bihar_amendment_preamble_drops_the_parent_section` checks the omitted and supplied parent section while keeping the matching subsection and clause fixed.

### 2. The English short title drops Tribunal from the Gazette heading

The Gazette heading for the 2020 amendment includes Tribunal in the name. Section 1(i)'s authorized English short title omits that word. Indexing either string as the only title can prevent a match to the same Act. [Printed heading](https://indiacode.gov.in/server/api/core/bitstreams/1b75e101-beef-4f01-9cab-f31a84fd3aaa/content#page=2)

**Lean.** `the_authorized_english_heading_and_short_title_differ` compares the presence of Tribunal in the heading and section 1(i).

### 3. Bihar's 2020 amendment commences on publication

The assent recital gives 7 August 2020. The Gazette publication is dated 10 August 2020, and section 1(iii) makes publication the commencement event. The dates differ for a transition check. [Assent shown in Hindi recital](https://indiacode.gov.in/server/api/core/bitstreams/1b75e101-beef-4f01-9cab-f31a84fd3aaa/content#page=2)

**Lean.** `bihar_2020_amendment_commences_at_publication` compares the published date with the assent date using the publication-based commencement rule.

### 4. Bihar's amended tenure runs to the earlier of two limits

Substituted section 4(1) sets three years from assuming office or age seventy, whichever occurs first. Checking only years served can miss the age limit. [Years, age and earlier limit](https://indiacode.gov.in/server/api/core/bitstreams/1b75e101-beef-4f01-9cab-f31a84fd3aaa/content#page=3)

**Lean.** `bihar_member_tenure_stops_at_the_earlier_limit` checks the two limits independently, with a member still within both as a control.

### 5. Bihar's removal provision requires a listed reason and an opportunity to be heard

Substituted section 4(3)(b) describes State Government removal on stated grounds and requires an appropriate opportunity of hearing. The list includes incompetence, laxity, misconduct, an order against law, and engagement in other paid employment while holding office. [Removal authority and hearing](https://indiacode.gov.in/server/api/core/bitstreams/1b75e101-beef-4f01-9cab-f31a84fd3aaa/content#page=3)

**Lean.** `a_listed_reason_and_hearing_are_separate_bihar_removal_conditions` checks the independent ground and hearing predicates, with the State Government's discretion assumed for the model.

### 6. Bihar's Supreme Court routing decision uses the absence of an arbitration clause

The Bihar Act's section 9(1), as reproduced in Rama Kant Singh, uses a broad irrespective-of-clause formula. The Court reads section 22 as selecting the State regime in the absence of an arbitration clause and applies it on that basis in the case before it. The applicable agreement remains a distinct input. [Broad section 9 words](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=7) · [Court's section 22 reading](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=10)

**Lean.** `bihar_section_22_uses_absence_of_an_agreement_clause` checks the section 22 branch on the facts used in the judgment and leaves other clause configurations for separate analysis.

### 7. Bihar section 8 preserves the federal Act to the extent of conflict

Rama Kant Singh reads section 8 as a priority rule for an actual conflict. Because the agreement in the case had no arbitration clause, the Court applied the Bihar Act to the reference. Finding a national Act provision alone does not supply the conflict predicate. [Priority to the extent of conflict](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=10)

**Lean.** `bihar_section_8_limits_federal_priority_to_operative_conflict` models federal applicability and inconsistency as separate conditions.

### 8. Bihar's special reference period displaced the residual Limitation Act article

Section 9(1) as applied in Rama Kant Singh supplied one year from the dispute. The Supreme Court treated the termination in that case as the starting event and rejected the Tribunal's use of Article 137 for the reference. [One-year reference period](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=7) · [Different limitation article excluded](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=11)

**Lean.** `the_special_bihar_reference_period_displaces_the_residual_period_in_rama_kant` records the special source, duration and trigger as distinct from the residual article.

### 9. A late initial reference has a separate sufficient-cause route under Bihar section 18

The same judgment says the Tribunal has the power to condone delay under section 18. The High Court had accepted that the unaddressed representation explained the delay in the case. That finding differs from treating the representation as resetting the section 9 start date. [Condonation power](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=11)

**Lean.** `lateness_and_sufficient_cause_are_distinct_in_the_bihar_reference_route` checks the timely and late routes with the acceptance of sufficient cause supplied as a premise.

### 10. The Supreme Court's section 18 reproduction points to the wrong reference deadline

The section 18 passage reproduced in Rama Kant Singh says the reference period appears in section 8(1). In the same judgment, section 8 addresses a conflict between statutes, and section 9(1) supplies the reference deadline. The Court applies section 9(1) in its reasons. This finding identifies the published quotation's locator. [Extension quotation points to section 8](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=9) · [Reasons use section 9](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=10)

**Lean.** `the_supreme_court_reproduction_points_to_a_different_bihar_reference_deadline` compares the transcribed cross-reference with the deadline address the Court actually used.

### 11. The same section 18 reproduction names an adjacent section for revision

The quotation describing an application for revision in section 18 points to section 12(1). The judgment separately sets out the High Court's revision provision at section 13(1). The scope is the cross-reference in the Court's published reproduction. [Extension quote names section 12 for revision](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=9) · [Quoted section 13 heading](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=8)

**Lean.** `the_supreme_court_reproduction_names_the_adjacent_section_for_bihar_revision` compares the two section numbers and confirms that both addresses use subsection (1).

### 12. Bihar's four-month award endeavour begins at admission of the reference

Section 9(4) asks the Tribunal to use reasonable dispatch and endeavour to make an award within four months of admission. Receipt of papers and admission after inquiry are separate stages. [Admission-based award endeavour](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=8)

**Lean.** `bihar_award_endeavour_runs_from_admission_for_four_months` compares the application's receipt event with the admitted-reference start and records the four-month target.

### 13. Bihar's statutory decree route includes interim awards and reflects later orders

Section 9(6) includes interim awards and uses the award as confirmed or varied by any order under sections 12 or 13. The deemed decree is of the principal court of original jurisdiction for the place where the award was made. [Interim awards and later orders](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=8)

**Lean.** `bihar_interim_awards_use_the_decree_rule_subject_to_review_or_revision` checks the award input and the effect of an order displacing it, within the stated statutory route.

### 14. Bihar's three-month High Court revision period starts from the award event

Section 13(1) starts time for an aggrieved party's revision application when the award or interim award is made or reviewed. It also states a distinct own-motion power. The special initial-reference deadline runs from the dispute. [Own-motion and party revision branches](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=8)

**Lean.** `the_three_month_bihar_revision_period_uses_the_award_event` checks the revision event and duration against the initial-reference trigger.

### 15. The Patna High Court identified a conflict over condonation in Bihar revisions

In August 2025 the Dayanand Sinha single judge identified conflicting coordinate-bench views and sent the records to the Chief Justice to consider a larger-bench reference. One route uses Limitation Act section 5. The competing route invokes the stricter Arbitration Act period through section 8 of the Bihar Act. The cited order documents the referral request. [Conflicting views and competing provisions](https://patnahighcourt.gov.in/ILR/viewpdf.aspx?ID=MzY0NA%3D%3D-d0qCP5JuzMY%3D&T=EN#page=18)

**Lean.** `the_dayanand_order_records_a_larger_bench_referral_request` checks the procedural classification of the order given the stated conflicting views and request.

### 16. The Bihar state building corporation's tender clause expressly names the State procedure

Clause 25 in the published 2025 tender directs settlement and arbitration under the Bihar Public Works Contracts Disputes Arbitration Tribunal Act 2008. The text supports distinguishing a clause selecting the State procedure from a clause that appoints a private tribunal under the 1996 Act. The applicable forum still depends on the statute and agreement. [Clause 25 selected Act](https://bsbccl.bihar.gov.in/New_V/UploadedImage/PDF/12032025162141.pdf#page=3)

**Lean.** `the_bihar_building_corporation_clause_expressly_names_the_state_tribunal_law` compares the State enactment named in the clause with the federal title.

## Madhya Pradesh

### 17. Section 20 still names the 1940 Act after the defined term acquired the 1996 alternative

The Madhya Pradesh reprint records a 2014 substitution of the definition of Arbitration Act to include the repealed 1940 Act or the 1996 Act, whichever applies. Section 20(1)'s non-obstante clause still names the 1940 Act expressly and also mentions other law and agreements. This is a discrepancy in the express citations, with a broader clause still present. [2014 definition with both Act numbers](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=4) · [Named law in section 20](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=15) · [Central repeal identity](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=39)

**Lean.** `the_mp_definition_added_the_1996_act_while_section_20_kept_the_older_title` compares the defined alternatives and the older express title retained in section 20.

### 18. Madhya Pradesh's dispute definition uses a fifty-thousand-rupee floor and a money claim

The 2019 substitution shown under section 2(1)(d) refers to ascertained or ascertainable money of fifty thousand rupees or more. The claim must also relate to execution or non-execution of a works contract or part of it. [Dispute value and type](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=4)

**Lean.** `mp_dispute_definition_requires_ascertainable_money_and_fifty_thousand_rupees` checks the monetary threshold and ascertainability, with the works-contract connection assumed.

### 19. The published Madhya Pradesh concession wording does not depend on State support

Section 2(1)(i) in the 2017 wording includes concession agreements entered into by the named State or public bodies, whether or not State support is involved. The party and subject requirements still matter. [Covered concession agreements](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=5)

**Lean.** `mp_concession_wording_leaves_state_support_out_of_the_covered_party_gate` checks the State-support distinction, with the other requirements for coverage given as premises.

### 20. A Madhya Pradesh notification specifies three types of utility works

India Code reproduces the notified extension alongside section 2(1)(i). It covers written agreements for construction, repair or maintenance of electric lines, water supply and sewerage or drainage systems. The stated extension remains tied to the type of work. [Utility categories](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=5)

**Lean.** `the_published_mp_text_adds_three_specific_utility_categories` checks the three transcribed categories independently of an unrelated lease example.

### 21. Madhya Pradesh section 7 makes the clause immaterial for a covered reference

Either party to a qualifying works contract must refer a covered dispute in writing to the Tribunal, whether the agreement contains an arbitration clause or not. The statute also requires the prescribed form and supporting affidavit. [Reference irrespective of clause](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=7)

**Lean.** `a_private_clause_does_not_displace_the_mp_statutory_reference_gate` tests the reference rule with and without a clause under the assumed scope test.

### 22. Claims omitted at filing and disputes that arise later follow different Madhya Pradesh rules

Section 7A requires the whole claim accrued under the relevant contract and bars a later reference for an omitted or relinquished accrued part. A dispute under the same works contract that arises after filing may be entertained subject to prescribed conditions. [Complete accrued claim rule](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=8)

**Lean.** `mp_later_arising_disputes_have_a_separate_route_from_omitted_earlier_claims` tests a later-arising claim against an accrued omission and an unrelated contract.

### 23. A timely decision of the contractual final authority starts the Madhya Pradesh reference clock at communication

Section 7B(1)(a) ordinarily requires prior reference to the contractual final authority. Under the decision branch of section 7B(1)(b) the one-year period runs from communication of the decision. The date on the decision is a separate event. [Prior reference](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=8)

**Lean.** `mp_final_authority_decision_uses_communication_for_the_one_year_window` tests the one-year example and the prior-reference requirement.

### 24. Silence by the final authority uses a six-month milestone and a further year in Madhya Pradesh

The proviso to section 7B(1) addresses failure to decide within six months of reference to the final authority. In that branch the Tribunal reference must be made within one year of expiry of those six months. It is a distinct start from communication of a decision. [Six-month silence condition](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=8)

**Lean.** `mp_silence_route_uses_six_months_then_the_separate_one_year_window` checks the milestones under the silence premise using elapsed months as inputs.

### 25. Section 7B(2A) gives the State Government a distinct outer period

The general Madhya Pradesh text uses a three-year period with contract-end and pending-dispute triggers in section 7B(2A). The proviso says thirty years for a petition filed by the State Government. The identity of a statutory public undertaking and the identity of the State Government must each be checked before selecting the printed branch. [Three-year outer period](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=9)

**Lean.** `the_mp_three_year_outer_period_has_a_distinct_state_government_proviso` checks the two periods by the qualifying filer named in the proviso.

### 26. The Madhya Pradesh four-month award target starts with service on the opposite party

Section 16(2) uses four months from service of notice of reference on the opposite party, as far as possible. The Bihar target uses the same duration from admission. [Service-based award target](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=12) · [Bihar admission-based award target](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=8)

**Lean.** `mp_and_bihar_print_equal_award_targets_with_different_starts` compares the two triggers while checking the common duration.

### 27. The Madhya Pradesh reprint marks the printed reasons proviso as omitted

The India Code reprint prints a further proviso in section 16(1) that calls for brief reasons on awards and interim awards. The matching superscript 2 points to an omission note for Act 9 of 1990 on the same page. The conflicting body and editorial note are visible in the reprint. [Rendered body of the further proviso](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=12)

**Lean.** `the_mp_reprint_has_a_live_reasons_proviso_with_an_omission_note` checks that the body shows the proviso and the associated note says omitted.

### 28. Madhya Pradesh section 17A expressly bars named pre-award interim orders

The inherent-powers provision expressly bars interim injunction, stay or attachment before award by the Tribunal. The text of that exception should be checked before importing remedies from general arbitration practice. [Named pre-award orders barred](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=13)

**Lean.** `mp_inherent_powers_have_an_express_pre_award_injunction_exception` checks when the express pre-award bar applies, leaving other powers and exceptions to their own premises.

### 29. Madhya Pradesh separates permitted correction from review of an award

Section 17A denies Tribunal review of awards, including interim awards. Section 17B separately authorizes correction of clerical or arithmetical mistakes and accidental slips or omissions, on application or own motion. [Review prohibition](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=13)

**Lean.** `the_mp_correction_power_and_merits_review_have_different_gates` tests the identified correction grounds and the separate merits-review input.

### 30. Madhya Pradesh revision has separate own-motion and party clocks

Section 19(1) gives the High Court an own-motion power at any time, a three-month period for an aggrieved party from the award, and a proviso for admission on sufficient cause. The ordinary party clock is distinct from the subject-matter grounds in subsection (2). [Own motion and three-month period](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=14)

**Lean.** `mp_revision_distinguishes_own_motion_and_late_party_applications` tests own motion, ordinary party time and a late application with and without sufficient cause.

### 31. Madhya Pradesh section 20 preserves a civil court route for indigent filers

Section 20(1) generally bars civil court cognizance of a dispute the Tribunal can hear. Subsection (1A) expressly permits the civil court to entertain and decide the same type of dispute when referred by an indigent person as defined in the Civil Procedure Code. [General cognizance bar](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=15)

**Lean.** `the_mp_civil_court_bar_has_an_indigent_person_exception` checks the general bar and the identified filer exception, given an otherwise eligible dispute.

### 32. Existing arbitration proceedings have a separate Madhya Pradesh transition saving

Section 20(2) excepts proceedings already pending before an arbitrator or umpire, court or authority. It allows them to continue under the applicable agreement, usage or arbitration law as if the State Act had not come into force. This saving is distinct from the ordinary jurisdiction gate. [Proceedings pending in listed forums](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=15)

**Lean.** `the_mp_pending_arbitration_saving_depends_on_transition_status` tests pending status at the relevant transition and the nature of the proceeding.

### 33. The Madhya Pradesh document-production clauses still point to the repealed Evidence Act

Section 12(c) uses the Evidence Act, 1872 for expert opinion, and section 12(d) conditions document production on that Act's sections 123 and 124. Section 170 of the Bharatiya Sakshya Adhiniyam repeals the named Act with savings. The application of any current successor or saving is a separate legal question. [Production still uses both old numbers](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=11) · [Express repeal of the Indian Evidence Act](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=45)

**Lean.** `mp_document_production_preserves_two_old_evidence_act_locators` checks the identity of the old Act and the two document-production locators in the State text.

### 34. The Madhya Pradesh tribunal's named criminal powers still cite the 1973 Code

Section 24(2) enumerates eight powers under the Code of Criminal Procedure, 1973, enacted as Act 2 of 1974. Section 531 of the Bharatiya Nagarik Suraksha Sanhita repeals that Code and saves specified pending matters. A code lookup needs the correct regime and current provision addresses. [Eight listed powers](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=16) · [Repeal of the 1973 Code](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=156)

**Lean.** `mp_tribunal_powers_still_point_to_eight_provisions_in_the_earlier_code` checks the printed code identity and the size of the closed locator list.

### 35. Gayatri Projects distinguishes ongoing cases before and after the statement of defence

The Supreme Court describes the opportunity to raise the Madhya Pradesh statute objection in ongoing arbitration where no statement of defence has yet been filed. It also describes seeking transfer under Article 227 at that stage. It treats the position differently once the relevant stage has passed. [Ongoing and defence not filed](https://api.sci.gov.in/supremecourt/2022/11468/11468_2022_12_1503_61801_Judgement_15-May-2025.pdf#page=61)

**Lean.** `gayatri_projects_uses_the_defence_filing_stage_for_the_ongoing_route` tests the ongoing-case and defence-filing predicates for the early route.

### 36. A concluded federal award is not annulled solely on an unpreserved Madhya Pradesh objection

The Supreme Court held that, in the described category, failure to take the objection at the relevant stage prevents using this jurisdiction ground alone to annul a completed award. Other grounds and properly preserved objections raise different questions. [No timely objection and no sole-ground annulment](https://api.sci.gov.in/supremecourt/2022/11468/11468_2022_12_1503_61801_Judgement_15-May-2025.pdf#page=62)

**Lean.** `gayatri_projects_distinguishes_applicability_from_a_preserved_objection` tests the sole-ground bar given applicability of the State Act and whether the objection was preserved.

### 37. Gayatri Projects gives different statutes for challenge and execution in the identified category

Where an arbitral tribunal passed an award under the 1996 Act despite applicability of the Madhya Pradesh Act, the judgment describes challenge under sections 34 and 37 of the 1996 Act and execution under the Madhya Pradesh Act. The ruling addresses the identified class of awards. [Sections 34 and 37 for challenge](https://api.sci.gov.in/supremecourt/2022/11468/11468_2022_12_1503_61801_Judgement_15-May-2025.pdf#page=62)

**Lean.** `gayatri_projects_records_distinct_challenge_and_execution_regimes` compares the recorded challenge sections and execution regime.

### 38. Unpermitted withdrawal of a Madhya Pradesh reference can bar a fresh reference or alternative forum

In Umri, the Supreme Court applied Madhya Pradesh Regulation 53 to withdrawal without liberty. It said the bar applied to the same claims pursued in alternative fora. Withdrawal with permission and the actual application for restoration are separate procedural acts. [Rule 53 permission and its conditions](https://api.sci.gov.in/supremecourt/2024/56494/56494_2024_8_1501_62737_Judgement_30-Jul-2025.pdf#page=38) · [Bar reaches the same claims in alternative fora](https://api.sci.gov.in/supremecourt/2024/56494/56494_2024_8_1501_62737_Judgement_30-Jul-2025.pdf#page=39)

**Lean.** `umri_applies_the_fresh_reference_bar_to_the_same_claim_after_unpermitted_withdrawal` tests withdrawal, permission and identity of subject matter.

### 39. Umri sets separate two-week events for seeking and considering restoration

For the particular case the Supreme Court permitted a restoration application within two weeks from receipt of the judgment and directed Tribunal consideration within a further two weeks. It left the merits of restoration to the Tribunal. [Filing from receipt](https://api.sci.gov.in/supremecourt/2024/56494/56494_2024_8_1501_62737_Judgement_30-Jul-2025.pdf#page=39)

**Lean.** `umri_restoration_filing_and_consideration_use_distinct_two_week_starts` compares the two transcribed starting events and the equal periods.

## Gujarat

### 40. Gujarat's printed section 21 uses a defined term that still names the 1940 Act

Section 2(1)(a) in the 2007-modified reprint defines Arbitration Act by the 1940 title. Section 21 uses that term in its inconsistency and transfer rule. The 1996 Act repeals the 1940 Act with savings, and the Supreme Court has applied the interaction with the 1996 Act. A lookup by the older title alone may miss the current analysis. [Earlier Act in the definition](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=3) · [Section 21 use of the defined term](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=8) · [Central repeal provision](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=39)

**Lean.** `gujarat_section_21_cross_refers_to_a_definition_still_naming_the_old_act` compares the old defined identity with the later Act and the central repeal.

### 41. The GPC Infrastructure quotation mislabels the notified local-authority subclause

Paragraph 29 of GPC Infrastructure identifies section 2(1)(i)(iii) in its reasons. The displayed quotation labels those words (ii). The State Act uses (ii) for corporations other than a company or local authority, and (iii) for the class of local authorities notified by the State. [Narrative states subclause (iii)](https://images.assettype.com/barandbench/2025-09-26/r11uf6k6/GPC_Infrastructure_Limited_Vs_Gandhinagar_Municipal_Corporation.pdf#page=40) · [Official subclauses (ii) and (iii)](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=3)

**Lean.** `gpc_quote_assigns_the_local_authority_text_to_the_adjacent_corporation_clause` checks both printed subclause labels against the distinct statutory addresses.

### 42. The GPC Infrastructure discussion shifts the General Clauses Act section and gives the wrong year

The discussion near paragraph 30 first says section 2(26) of the Bombay General Clauses Act. It then introduces the quotation as section 3(26) and gives the year as 1894. The original Bombay Act title was the Bombay General Clauses Act, 1904. The two section labels differ within the judgment. [First locator in the reasons](https://images.assettype.com/barandbench/2025-09-26/r11uf6k6/GPC_Infrastructure_Limited_Vs_Gandhinagar_Municipal_Corporation.pdf#page=41) · [Former Bombay title and year](https://bombayhighcourt.gov.in/bhc/libweb/legislation/acts/1904.01.pdf#page=5)

**Lean.** `gpc_local_authority_citations_disagree_on_locator_and_act_year` checks the discrepancy between the judgment's two locators and the year shown for the earlier title.

### 43. The Gujarat corporation notification states an effective date earlier than its own date

GPC Infrastructure reproduces the 16 December 2024 Legal Department notification and the 14 May 2025 amending notification. The later instrument says its addition of the statutory corporation term takes effect from 16 December 2024. The issue and stated effective dates are distinct published facts. [First Legal Department notification](https://images.assettype.com/barandbench/2025-09-26/r11uf6k6/GPC_Infrastructure_Limited_Vs_Gandhinagar_Municipal_Corporation.pdf#page=9) · [Earlier stated effect](https://images.assettype.com/barandbench/2025-09-26/r11uf6k6/GPC_Infrastructure_Limited_Vs_Gandhinagar_Municipal_Corporation.pdf#page=10)

**Lean.** `the_second_gujarat_notification_names_an_earlier_stated_effective_date` checks the relative order of the dates and the earlier date named in the amending instrument.

### 44. GPC Infrastructure identifies the May notification as the corporation cutoff in its reasoning

The Court distinguished Gujarat municipalities and panchayats in the December 2024 instrument from municipal corporations added by the May 2025 instrument. It said the corporation was outside the notified class before 14 May 2025. That is the stated judicial reading, alongside the separately recorded earlier effect language in the notification. [Original notification's classes](https://images.assettype.com/barandbench/2025-09-26/r11uf6k6/GPC_Infrastructure_Limited_Vs_Gandhinagar_Municipal_Corporation.pdf#page=41) · [Separate finding for the earlier period](https://images.assettype.com/barandbench/2025-09-26/r11uf6k6/GPC_Infrastructure_Limited_Vs_Gandhinagar_Municipal_Corporation.pdf#page=42)

**Lean.** `the_gpc_court_uses_the_may_cutoff_for_a_municipal_corporation` tests the dates using the cutoff stated in the court's reasons as the premise.

### 45. The Vapi judgment opens with a notification date after the judgment

The judgment dated 4 December 2026 describes the first notification near its opening as dated 16 December 2026 and the amendment as dated 14 May 2025. The same judgment later uses 16 December 2024, consistent with the text reproduced in GPC Infrastructure. The opening date cannot fit the recorded sequence. [Judgment date](https://lawchakra.in/wp-content/uploads/2026/12/gujarat-high-court-vapi-municipal-corporation-arbitration-lake-lease-order.pdf#page=2) · [Earlier year elsewhere in the judgment](https://lawchakra.in/wp-content/uploads/2026/12/gujarat-high-court-vapi-municipal-corporation-arbitration-lake-lease-order.pdf#page=4) · [Earlier notification as reproduced independently](https://images.assettype.com/barandbench/2025-09-26/r11uf6k6/GPC_Infrastructure_Limited_Vs_Gandhinagar_Municipal_Corporation.pdf#page=9)

**Lean.** `the_opening_date_in_vapi_postdates_the_judgment_and_the_amending_notice` checks that the first date as printed at the opening comes after the judgment and differs from the corroborated date.

### 46. Vapi names opposite parties in the permission and condonation directions

Direction 24(ii) allows the respondent to approach the Gujarat statutory tribunal. Direction 24(iii) states the condition for condonation using petitioner, although the earlier analysis identifies the respondent as the party that must invoke the Tribunal. The two printed party labels differ in consecutive directions. [Respondent named in earlier analysis](https://lawchakra.in/wp-content/uploads/2026/12/gujarat-high-court-vapi-municipal-corporation-arbitration-lake-lease-order.pdf#page=48) · [Permission directed to respondent](https://lawchakra.in/wp-content/uploads/2026/12/gujarat-high-court-vapi-municipal-corporation-arbitration-lake-lease-order.pdf#page=49) · [Condonation conditioned on petitioner approaching](https://lawchakra.in/wp-content/uploads/2026/12/gujarat-high-court-vapi-municipal-corporation-arbitration-lake-lease-order.pdf#page=50)

**Lean.** `vapi_names_different_parties_in_the_reference_and_condonation_directions` compares the person named by each operative direction.

### 47. Vapi starts the six-week permission period from upload

The case-specific permission to approach the Tribunal uses six weeks from upload on the High Court portal. The next direction addresses condonation of the earlier proceedings conditional on approaching within that period. The pronouncement date alone does not establish the upload date. [Six weeks from upload](https://lawchakra.in/wp-content/uploads/2026/12/gujarat-high-court-vapi-municipal-corporation-arbitration-lake-lease-order.pdf#page=50)

**Lean.** `the_vapi_six_week_order_uses_upload_as_the_start` checks the stated trigger and six-week interval, without assuming a date of upload.

### 48. The Gujarat reference rule for qualifying contracts applies whether a private clause exists

Gujarat section 8(1) directs either party to a covered works contract to make a written reference regardless of whether the contract contains an arbitration clause. The Vapi judgment treated the specified lake maintenance contract as covered and directed the parties to the State forum. [Irrespective-of-clause rule](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=5) · [Operation, maintenance and management of the lake](https://lawchakra.in/wp-content/uploads/2026/12/gujarat-high-court-vapi-municipal-corporation-arbitration-lake-lease-order.pdf#page=47) · [Statutory forum disposition](https://lawchakra.in/wp-content/uploads/2026/12/gujarat-high-court-vapi-municipal-corporation-arbitration-lake-lease-order.pdf#page=49)

**Lean.** `the_gujarat_reference_gate_for_covered_contracts_is_independent_of_a_clause` tests the reference gate with and without an arbitration clause for contracts already classified as covered.

### 49. Gujarat's one-year reference rule runs from when the dispute arises

Section 8(1) uses one year from the date when the dispute has arisen. It requires written reference with the prescribed form, documents or evidence and fees. This is a different trigger from the Madhya Pradesh final-authority decision branch. [One year from dispute](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=5) · [Different final-authority event](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=8)

**Lean.** `the_gujarat_reference_clock_begins_at_the_dispute` checks the duration and the recorded start event against the different Madhya Pradesh trigger.

### 50. Gujarat uses the four-month admission-based award target

Gujarat section 8(4) describes reasonable dispatch and an endeavour to make an award within four months of admission. The provision is framed as an endeavour and uses the same trigger as Bihar, while Madhya Pradesh measures from service. [Admission-based award target](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=6) · [Service-based comparison](https://indiacode.gov.in/server/api/core/bitstreams/fc920951-3772-4b04-a027-b9eb3d8d5a3b/content#page=12)

**Lean.** `gujarat_shares_the_admission_target_with_bihar_and_uses_a_different_event_from_mp` compares the printed four-month target with the Bihar and Madhya Pradesh triggers.

### 51. Gujarat's Tribunal review specifies grounds and safeguards before variation

Section 11(1) contains review grounds, including subsequently discovered important material or error apparent on the face of the record. Its second proviso requires notice and a hearing opportunity before variation or revision. The review grounds and hearing requirement both matter. [Apparent error or other grounds](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=7)

**Lean.** `gujarat_review_requires_a_ground_and_procedural_protection_for_variation` checks those predicates independently for an order varying the award.

### 52. Gujarat uses ninety days for Tribunal review and three months for High Court revision

Tribunal review under section 11(2) runs ninety days from the award or interim award. A party's High Court revision under section 12(1) uses three months from when the award or interim award is made or reviewed, with an own-motion branch separately stated. Calendar months and elapsed days are distinct units. [Ninety-day Tribunal review clock](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=7)

**Lean.** `the_gujarat_ninety_day_review_and_three_month_revision_are_distinct` compares the stated units and triggering events.

### 53. The Gujarat reprint substitutes nonexistent subsection (7) in two section 16 citations

The March 1992 Gazette gives the deadlines in sections 8(1), 11(2) and 12(1) for applying sections 4 and 12 of the Limitation Act. The 2007-modified India Code reprint substitutes (7) for (1) at sections 8 and 12 and leaves section 11(2) intact. The referenced sections contain no subsection (7). [Enacted Gazette limitation cross-references](https://prsindia.org/files/bills_acts/acts_states/gujarat/1992/1992GUJARAT4.pdf#page=7) · [Reprint uses subsection (7) for both clocks](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=7) · [Operative reference limitation at section 8(1)](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=5)

**Lean.** `two_section_16_reprint_locators_differ_from_the_enacted_limitation_locators` compares the enacted and reprinted locator lists and confirms the surviving common locator.

### 54. Three more subsection numbers differ in the Gujarat reprint's extension clause

The Gazette's section 17 cites subsection (1) for the review authorization in section 11 and for the periods in sections 8 and 12. The reprint uses (7) at each of those three positions. In both editions the ninety-day review period remains separately located at section 11(2). [Original extension provision](https://prsindia.org/files/bills_acts/acts_states/gujarat/1992/1992GUJARAT4.pdf#page=7) · [Wrong review authorization locator](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=7)

**Lean.** `three_section_17_reprint_locators_substitute_nonexistent_sevenths` compares the three paired locators and checks both lists against the transcribed subsection inventory.

### 55. The enacted Gujarat extension provision names the Tribunal alongside a High Court revision route

Section 17 in the enacted Gazette describes the Tribunal entertaining a late revision under section 12 and the party satisfying the Tribunal as to cause. Section 12(1) assigns revision to the High Court. These are different forum labels in the printed provisions. The finding leaves the legal construction of their interaction open. [Enacted extension text naming the Tribunal](https://prsindia.org/files/bills_acts/acts_states/gujarat/1992/1992GUJARAT4.pdf#page=7) · [High Court revision](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=7)

**Lean.** `gujarat_section_17_names_the_tribunal_while_section_12_vests_revision_in_the_high_court` checks the identities of the two named authorities.

### 56. Gujarat's express injunction bar concerns the civil court route

Section 13 bars a civil court injunction for covered Tribunal actions. Amber Builders reads the 1996 Act's section 17 power alongside the Gujarat statute and treats the State Tribunal as the interim-relief forum in the case. The actor and statutory route both matter. [Jurisdiction and injunction bar](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=7) · [Interaction with the national Act](https://api.sci.gov.in/supremecourt/2016/38212/38212_2016_16_1502_19332_Judgement_08-Jan-2020.pdf#page=10)

**Lean.** `gujarat_section_13_expressly_bars_injunctions_by_the_civil_court` tests the application of the express civil court bar, with the case-specific Tribunal route established separately by the cited judgment.

### 57. Gujarat's transfer provision reaches pending arbitration in the covered class

Section 21 says arbitration proceedings arising from a covered works-contract dispute before an arbitrator, umpire, court or authority stand transferred to the State Tribunal. Vapi describes that operation for the dispute after the municipal-corporation notification. The proper classification of the contract determines whether the trigger is reached. [Transfer from listed forums](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=8) · [Court's application to the later municipal class](https://lawchakra.in/wp-content/uploads/2026/12/gujarat-high-court-vapi-municipal-corporation-arbitration-lake-lease-order.pdf#page=46)

**Lean.** `gujarat_section_21_transfers_pending_arbitration_in_the_covered_class` tests both coverage and proceedings pending in a listed forum.

### 58. Bhaven Construction describes a narrow constitutional intervention gate

The Supreme Court warned against using Articles 226 and 227 to disrupt arbitration while statutory remedies remain available. It identified exceptional circumstances such as a party being left remediless or clear bad faith. The inquiry is different from an ordinary jurisdiction objection to the tribunal. [Exceptional threshold](https://api.sci.gov.in/supremecourt/2012/38547/38547_2012_32_1501_25240_Judgement_06-Jan-2021.pdf#page=11)

**Lean.** `bhaven_records_an_exceptional_gate_for_interlocutory_constitutional_review` checks the two stated exceptional predicates without treating the model as a grant of relief.

### 59. The July 2024 Gujarat ordinance supplied separate successor locators for sections 14 and 15

The 2007-modified reprint describes judicial proceedings under Indian Penal Code sections 193, 219 and 228, and public servants under section 21. Entry 113 in Gujarat's July 2024 ordinance supplies Bharatiya Nyaya Sanhita sections 229, 257 and 267 for the former and section 2(28) for the latter. This comparison records the ordinance text and leaves its later legislative history open. [Old judicial proceeding locators](https://indiacode.gov.in/server/api/core/bitstreams/eb23f35c-002d-4240-9459-164978be705e/content#page=7) · [Entry 113 in the published ordinance](https://prsindia.org/files/bills_acts/bills_states/gujarat/2024/Ord1of2024Gujarat.pdf#page=38)

**Lean.** `the_july_2024_gujarat_ordinance_supplies_separate_replacements_for_both_provisions` compares the distinct before and replacement locators specified by the cited ordinance.

## Chhattisgarh

### 60. The Chhattisgarh 2019 amendment quotes different insertion words on both sides

The English Gazette directs insertion after transformers and before or such other words. The pre-amendment definition reproduced in Tata Projects uses transformer and or such other works. The recorded discrepancy concerns literal anchoring. The amendment still identifies the parent provision as section 2(1)(i). [English Gazette insertion targets](https://prsindia.org/files/bills_acts/acts_states/chhattisgarh/2019/2019CG9.pdf#page=4) · [Earlier parent wording in the case](https://highcourt.cg.gov.in/hcbspjudgement/judgements_web/ARBR28_25%2803.02.26%29_7.pdf#page=11)

**Lean.** `both_chhattisgarh_english_insertion_targets_differ_from_the_quoted_principal_text` compares the two pairs of transcribed words at the insertion boundary.

### 61. The Chhattisgarh expansion takes effect from Gazette publication

Act 9 of 2019 says it comes into force on publication in the Official Gazette dated 5 July 2019. The effective date of the amendment and whether it applies to a particular earlier agreement are separate questions. [Publication rule](https://prsindia.org/files/bills_acts/acts_states/chhattisgarh/2019/2019CG9.pdf#page=4)

**Lean.** `the_chhattisgarh_expansion_begins_on_publication_in_the_model` tests publication-based commencement one day before and on the stated Gazette date.

### 62. The Chhattisgarh addition expressly lists pipes and pipeline work

The 2019 English Gazette adds categories including pipe supply and pipeline laying. The parties later disputed whether an optical-fibre contract was within the statutory works category. The two textual descriptions are distinct, and their legal relationship depends on the facts and substantive classification. [New pipe and pipeline wording](https://prsindia.org/files/bills_acts/acts_states/chhattisgarh/2019/2019CG9.pdf#page=4) · [Optical-fibre description](https://highcourt.cg.gov.in/hcbspjudgement/judgements_web/ARBR28_25%2803.02.26%29_7.pdf#page=31)

**Lean.** `the_chhattisgarh_amendment_term_and_contested_contract_description_are_distinct` compares the listed amendment category and the described fibre-network contract without deciding coverage.

### 63. Tata Projects leaves the disputed works classification for the appointed arbitrator

At the section 11 stage the Chhattisgarh High Court limited its inquiry to prima facie existence of an arbitration agreement. It held that the appointed arbitrator could decide the contested works-contract classification. The appointment resolves the referral stage and leaves that merits issue open. [Classification left to appointed arbitrator](https://highcourt.cg.gov.in/hcbspjudgement/judgements_web/ARBR28_25%2803.02.26%29_7.pdf#page=40) · [Appointment-stage scope](https://highcourt.cg.gov.in/hcbspjudgement/judgements_web/ARBR28_25%2803.02.26%29_7.pdf#page=42)

**Lean.** `tata_projects_leaves_disputed_works_classification_to_the_appointed_arbitrator` checks the stage-specific outcome given prima facie existence and a disputed classification.

### 64. Tata Projects distinguishes the contractual panel from the actual appointment

The Court described the agreement as one party-appointed arbitrator on each side and a third appointed by consent of those two. Its order appointed a single independent arbitrator and preserved the parties' ability to raise their grounds. The judgment's actual direction differs from the described contract panel. [Contractual panel](https://highcourt.cg.gov.in/hcbspjudgement/judgements_web/ARBR28_25%2803.02.26%29_7.pdf#page=40) · [Operative appointment](https://highcourt.cg.gov.in/hcbspjudgement/judgements_web/ARBR28_25%2803.02.26%29_7.pdf#page=41)

**Lean.** `the_tata_projects_order_distinguishes_the_contract_panel_from_its_actual_appointment` compares the recorded panel composition and the actual appointment in this case.

## An additional court-publication cross-reference

### 65. The Rama Kant Singh judgment introduces its Bihar statute excerpts with a different year

The paragraph before the reproduced provisions describes sections 8, 9, 13 and 18 as being of the 2018 Act. The judgment identifies and applies the Bihar Public Works Contracts Disputes Arbitration Tribunal Act, 2008 elsewhere. The year in the lead-in differs from the law the Court applied. [Year displayed before the quotations](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=7) · [Year applied in the reasons](https://api.sci.gov.in/supremecourt/2019/41870/41870_2019_13_1502_34155_Judgement_15-Mar-2022.pdf#page=10)

**Lean.** `the_rama_kant_statutory_excerpt_is_introduced_with_a_different_year` compares the transcribed year in the introduction and the year in the Court's operative analysis.

## The Bihar Supreme Court ruling and its legislative response

### 66. Brahmaputra Infrastructure distinguishes a clause expressly selecting the Central Act

The 2018 Supreme Court decision upheld the Central Act route where the agreement expressly stipulated arbitration under it. It read the Bihar regime as applying to covered works contracts when there is no agreement stipulating the Central Act. The State building corporation clause examined above names the Bihar statute. [Clause stipulates Central Act](https://api.sci.gov.in/supremecourt/2017/18740/18740_2017____Judgement_22-Mar-2018.pdf#page=3)

**Lean.** `brahmaputra_treats_the_express_central_act_clause_as_a_distinct_route` models the two choices using the expressly stipulated regime as a premise.

### 67. The 2020 Bihar removal wording follows the invalidation of at-pleasure tenure

The Supreme Court declared the former section 4(3)(b) unconstitutional in 2018. It held that termination at the Government's pleasure conflicted with the Tribunal members' quasi-judicial independence. The 2020 Gazette substituted removal on listed grounds with an opportunity of hearing. An older printing gives a materially different tenure rule. [Former at-pleasure rule](https://api.sci.gov.in/supremecourt/2017/18740/18740_2017____Judgement_22-Mar-2018.pdf#page=4) · [Supreme Court disposition](https://api.sci.gov.in/supremecourt/2017/18740/18740_2017____Judgement_22-Mar-2018.pdf#page=5) · [Replacement with hearing and grounds](https://indiacode.gov.in/server/api/core/bitstreams/1b75e101-beef-4f01-9cab-f31a84fd3aaa/content#page=3)

**Lean.** `the_pre_amendment_at_pleasure_clause_differs_from_bihars_later_removal_conditions` compares the former at-pleasure rule with the two procedural gates in the replacement.

## Scope and reproduction

The script screens the full 102,255-record pinned India Law baseline with the upstream file inclusion predicate. It records 63 category hits across 28 documents, with one exact named-state-tribunal hit, a Chhattisgarh staffing-rules Gazette. Most verified findings came from official publications outside that snapshot. The record count describes the screened corpus.

Download the pinned PDFs in the source manifest. Extract text using physical page delimiters `--- PDF N ---` starting at one. Retain page boundaries where a source page is image-only. The layout table records comparisons of printed text, including the original Gujarat Gazette, its later India Code reprint and the English Chhattisgarh amendment.

```sh
python vulnerabilities/tools/scan_state_works_contract_arbitration.py \
  /path/to/india-corpus /path/to/global-law/vulnerabilities/scripts /path/to/sources \
  vulnerabilities/data/state-works-contract-arbitration /path/to/results
```

[Lean proofs](lean/IndiaStateWorksContractArbitration.lean) · [Source manifest](data/state-works-contract-arbitration/sources.csv) · [Text checks](data/state-works-contract-arbitration/checked-anchors.csv) · [Numbered units](data/state-works-contract-arbitration/numbered-units.csv) · [Layout observations](data/state-works-contract-arbitration/manual-evidence.csv) · [Corpus coverage](data/state-works-contract-arbitration/corpus-coverage.csv) · [Corpus hits](data/state-works-contract-arbitration/corpus-mentions.csv)
