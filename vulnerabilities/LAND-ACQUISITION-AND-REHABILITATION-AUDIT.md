# Land acquisition, compensation and rehabilitation

Reviewed on 9 December 2026. This pass records 22 findings across the central 2013 land acquisition Act, the central consent and compensation rules, and enacted amendments in Assam, Haryana and Maharashtra. The [Lean module](lean/IndiaLandAcquisitionAndRehabilitation.lean) checks one stated consequence or example per finding. The source review supplies the legal and factual premises.

The India Code consolidation used here is dated 1 July 2026. A revised section 10 appeared in the March 2026 Gazette as an introduced Bill. It is excluded from the operative text used in this pass. The 2015 Removal of Difficulties Order extended compensation, rehabilitation and infrastructure schedules to Fourth Schedule enactments and is relevant to the scope of those separate acquisition regimes. The earlier audit covers the *Tarsem Singh* ruling on highway awards. This pass examines different provisions. [Central consolidation](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content) · [March 2026 Bill](https://egazette.gov.in/WriteReadData/2026/270936.pdf#page=10) · [Supreme Court quoting the 2015 Order](https://api.sci.gov.in/supremecourt/2021/26866/26866_2021_4_1502_36260_Judgement_11-Jul-2022.pdf#page=20) · [Earlier national findings](CONTINUING-AUDIT.md)

## Awards, compensation and assessment

### 1. An award-reference clock points to a notice served before the award

Section 64(2)(b) starts one six-week period for an interested person who was absent from the award proceedings on receipt of a section 21 notice. Section 21 invites initial compensation claims. Section 37(2) provides for the later award notice to a person who was absent and unrepresented. On 5 October 2026, the Madhya Pradesh High Court read section 64(2)(b) as referring to section 37(2). It also addressed the position when no award notice was served by using knowledge of the award in the cases before it. The current consolidation still prints section 21. [Section 21](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=22) · [Section 37](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=29) · [Printed section 64(2)(b)](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=37) · [Signed High Court order, paragraphs 36 and 54](https://www.legalrepublic.in/high-courts/madhya-pradesh-hc/madhya-pradesh-high-court-section-64-land-acquisition-limitation-runs-from-knowledge-of-award/judgment.pdf#page=15)

**Lean.** `claims_notice_clock_can_expire_before_an_award_exists` assumes the pre-award notice arrives on day 0, the award is made on day 100, and the award notice arrives on day 110. It checks that the first six-week clock ends before the award and the second ends after it. The distinct six-month alternative and condonation questions remain outside the example.

### 2. The Collector and the reviewing Authority start the same percentage addition on different dates

Section 30(3) starts the Collector's 12% annual addition on the date of publication of the Social Impact Assessment notification. Section 69(2) starts the Authority's 12% addition at publication of the section 11 preliminary acquisition notification. Both use the earlier of the Collector's award or possession as the endpoint. Section 69(2) expressly excludes time covered by specified court orders, providing a further difference in the stated calculation. The example holds that feature constant and isolates the starting dates. [Section 30](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=27) · [Section 69](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=37)

**Lean.** `collector_and_authority_additional_amounts_can_use_different_periods` checks a timeline with assessment notice at month 0, preliminary notice at month 3 and award at month 12. The two durations are twelve and nine months. It assumes the award precedes possession and no time is excluded by a court order.

### 3. A lawful assessment exemption leaves the Collector's addition without its stated starting event

Section 9 allows a Social Impact Assessment exemption for an urgent acquisition under section 40. Section 30(3) still specifies an addition in every case beginning with publication of the assessment notification. A particular urgency order may disapply specified provisions under section 40(4). Where the acquisition dispenses with the assessment and retains the compensation provision, the text supplies no substitute start in section 30(3). The preliminary acquisition notice can still exist. [Section 9](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=16) · [Section 30(3)](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=27) · [Section 40](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=30)

**Lean.** `lawful_assessment_exemption_can_leave_the_collector_clock_without_its_trigger` checks that the example has no published assessment notification and does have a preliminary notification. The proof leaves the legal selection of an alternative date open.

### 4. The central private-purchase definition cuts across its own trigger

Section 46(1) applies the rehabilitation procedure to a person other than a specified person who makes an above-threshold private purchase for the stated purpose. The central explanation includes in specified persons persons other than the Government, government companies and certain government-aided or controlled entities. An ordinary private purchaser thus appears on the excluded side of the trigger. Haryana and Assam remove the words that produce that reading. Whether a particular acquisition triggers section 46 also depends on the state instrument, applicable land threshold and operative dates. [Central section 46](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=33) · [Haryana Gazette, amendment section 3](https://indiacode.gov.in/server/api/core/bitstreams/a52566dc-ba5b-44d4-83b0-8ef420d929ae/content#page=3) · [Assam Gazette, amendment section 10](https://legislative.assam.gov.in/sites/default/files/swf_utility_folder/departments/legislative_medhassu_in_oid_3/menu/document/act_no.vii_of_2025_the_right_to_fair_compensation_and_transparency_in_land_acquisition_rehabilitation_and_resettlement_assam_amendment_act_2024.pdf#page=5)

**Lean.** `central_private_purchase_trigger_excludes_an_expressly_specified_private_company` tests express membership for a private company outside the listed public categories. It checks the central wording and the class named after the two states' deletion, rather than treating an inclusive definition as an exhaustive classification.

### 5. Both timed Expert Group branches omit an exact tie

Section 7(4) provides a two-month recommendation route when the project serves no public purpose or social costs and adverse impacts outweigh the benefits. Section 7(5) also prescribes a two-month route for a public-purpose project whose benefits outweigh those costs and impacts. A public-purpose project with equal assessed costs and benefits satisfies neither strict comparison. The Act still requires independent appraisal and gives the Government its own assessment obligations. The specific timed recommendation clauses leave the tie case unassigned. [Section 7 and the adjoining Government assessment](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=15)

**Lean.** `equal_costs_and_benefits_satisfy_neither_strict_expert_group_comparison` takes equal model values of 100 and verifies both strict comparisons fail. It assumes a public purpose and treats the two values as a controlled example of the stated comparison.

## Consent procedure and development plans

### 6. The Gram Sabha validity clause can be read to reject a resolution withholding consent

Central rule 17(6) expressly allows a Gram Sabha resolution giving or withholding consent. Form IV Part B prints both options. Rule 17(7) invalidates a resolution that lacks an express statement of consent to the project and negotiated terms. An affirmative-only reading of that wording invalidates a refusal even where the resolution is otherwise properly recorded. Reading it as requiring an express decision on consent would give effect to both provided options. [Rule 17](https://cdnbbsr.s3waas.gov.in/s3d69116f8b0140cdeb1f99a4d5096ffe4/uploads/2024/02/202402211539240696.pdf#page=27) · [Form IV Part B](https://cdnbbsr.s3waas.gov.in/s3d69116f8b0140cdeb1f99a4d5096ffe4/uploads/2024/02/202402211539240696.pdf#page=35)

**Lean.** `gram_sabha_refusal_fits_the_form_but_lacks_affirmative_consent` checks the opposition between the form permitting refusal and the absence of affirmative consent in that example. It assumes consent is withheld explicitly and the other form conditions are satisfied.

### 7. The individual consent form can record two incompatible answers

Rule 18(6) calls for a written declaration that gives or withholds consent. Form IV Part A has separate yes-or-no rows for agreeing and disagreeing. It gives no instruction that the responses must be complementary or for how to record an erroneous pair. A form with Yes on both rows does not give an unambiguous declaration for the consent count. [Rule 18(6)](https://cdnbbsr.s3waas.gov.in/s3d69116f8b0140cdeb1f99a4d5096ffe4/uploads/2024/02/202402211539240696.pdf#page=28) · [Form IV Part A](https://cdnbbsr.s3waas.gov.in/s3d69116f8b0140cdeb1f99a4d5096ffe4/uploads/2024/02/202402211539240696.pdf#page=34)

**Lean.** `two_yes_answers_on_the_consent_form_do_not_express_an_exclusive_choice` checks the contradictory pair against an exclusive choice model. It makes no assumption that an officer would count the form.

### 8. The consent meeting can precede disclosure of the draft assessment

Rule 19(2) gives three weeks' advance disclosure for consent. Its draft-assessment requirement is conditional on ready availability. Rule 8(4) requires publication of the draft before the assessment public hearing. Those are separate meetings. The consent procedure can therefore collect declarations before the draft is available, even though the draft will be published before the later public hearing. The proposed compensation and rehabilitation package and other mandatory consent disclosures still apply. [Rule 8](https://cdnbbsr.s3waas.gov.in/s3d69116f8b0140cdeb1f99a4d5096ffe4/uploads/2024/02/202402211539240696.pdf#page=25) · [Rule 19](https://cdnbbsr.s3waas.gov.in/s3d69116f8b0140cdeb1f99a4d5096ffe4/uploads/2024/02/202402211539240696.pdf#page=28)

**Lean.** `consent_meeting_can_meet_the_conditional_rule_without_receiving_a_draft` evaluates the draft-specific condition for a draft that is unavailable at the relevant time. It assumes the other disclosures were made and makes no determination about the validity of a particular consent.

### 9. Collector reports require a no-unused-land statement alongside a reuse finding

Compensation Rules 4(1)(b)(iv)–(v) and 6(2)(d)–(e) list both a finding that no formerly acquired unused land exists and a finding about reusing formerly acquired unused land. Section 8(1)(d)–(e) uses the same structure. A single report can identify a suitable unused parcel and propose its reuse. The literal no-unused-land requirement is incompatible with that inventory at the time of the report. The conditions can be reconciled if the negative finding is applied only where reuse is unavailable or has already been accounted for. [Section 8](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=16) · [Compensation rules 4 and 6](https://cdnbbsr.s3waas.gov.in/s3d69116f8b0140cdeb1f99a4d5096ffe4/uploads/2024/02/20240222957659580.pdf#page=17)

**Lean.** `reusing_an_identified_unused_site_cannot_be_reported_as_zero_unused_sites` tests both inventory descriptions for one identified unused site. It assumes both findings refer to the same factual snapshot.

### 10. The development-plan form prints a lower land ceiling for Scheduled Caste and Scheduled Tribe families

Central Compensation Form IV provides for land up to 0.4 hectares for a displaced Scheduled Caste or Scheduled Tribe family. The Second Schedule's land-for-land provision describes an entitlement for eligible persons in those communities based on the equivalent land acquired or 2.5 acres, whichever is lower. For an eligible family losing 0.8 hectares, the schedule points to an area greater than the form's stated ceiling. The Act and schedule determine the entitlement. [Central Compensation Form IV](https://cdnbbsr.s3waas.gov.in/s3d69116f8b0140cdeb1f99a4d5096ffe4/uploads/2024/02/20240222957659580.pdf#page=29) · [Second Schedule](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=49)

**Lean.** `development_plan_form_cap_is_below_the_example_statutory_land_entitlement` compares 4,000 square metres in the form with the assumed schedule entitlement of 8,000 square metres. The example area is below 2.5 acres and assumes a family covered by the schedule.

### 11. The return rule names the requiring body as the party entitled to the express hearing

Section 101 directs unused land to the former owners or their heirs, or to the Government's Land Bank, after the statutory period. Central rule 20(1) specifies notice and a hearing for the requiring body before the Collector orders return. It does not expressly name the former owners as notice recipients before choosing between those outcomes. Other procedural rights can affect an actual decision. The central rule's express hearing safeguard concerns the requiring body. [Section 101](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=44) · [Central rule 20](https://cdnbbsr.s3waas.gov.in/s3d69116f8b0140cdeb1f99a4d5096ffe4/uploads/2024/02/20240222957659580.pdf#page=21)

**Lean.** `return_rule_names_the_requiring_body_but_not_the_owner_for_notice` checks the parties expressly named for notice in that rule. It assumes the Central Government is the appropriate Government.

### 12. Urgent possession can precede the date claimants were given to appear

Section 21 allows the public notice to fix the date for stating compensation, rehabilitation and measurement claims between 30 days and six months after publication. If the urgency power applies, section 40(1) allows possession once 30 days after the section 21 notice have expired, even before the final award. Section 40(3) requires tender of 80% of estimated compensation before possession. Where the notice gives a longer appearance period and both provisions apply, the Collector can take possession before the date interested people were given to state their claims. [Section 21](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=22) · [Section 40](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=30)

**Lean.** `urgent_possession_can_precede_the_appearance_date_in_the_claims_notice` checks day 31 possession against a day-90 claims appointment. It assumes the urgency grounds are met, the specified advance tender occurred, and the Government has retained the relevant notice procedure.

## Legacy acquisition and state modifications

### 13. The printed lapse test differs from the Supreme Court's conjunctive reading

Section 24(2) prints an older award condition followed by missing physical possession or missing compensation payment. In *Indore Development Authority*, the Constitution Bench held that the two missing conditions must coexist for the subsection to cause lapse. Where compensation was paid and possession was never taken, the printed disjunctive test and the controlling interpretation give different outcomes. Other consequences of the acquisition, including any entitlement to unpaid compensation in a different fact pattern, depend on separate provisions. [Printed section 24(2)](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=23) · [*Indore Development Authority*, paragraph 363(3)](https://api.sci.gov.in/supremecourt/2016/8700/8700_2016_3_1501_21394_Judgement_06-Mar-2020.pdf#page=316)

**Lean.** `one_missing_legacy_condition_separates_printed_or_from_indore_and` assumes an otherwise qualifying old award and supplies compensation paid with possession missing. It evaluates the two connectives on that same evidence.

### 14. Maharashtra's legacy rule treats timely mutation as possession

Maharashtra's 2018 amendment provides that mutation in the acquiring body's name within three years of the award is deemed possession for the legacy analysis. A revenue entry and an independent act or record of taking possession can differ. The national *Indore Development Authority* judgment describes a possession memorandum as the ordinary way to evidence taking possession under the earlier Act. The Maharashtra clause gives a separate result on its stated record condition. [Maharashtra 2018 amendment, section 5](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/02/20250210965182897.pdf#page=3) · [*Indore Development Authority*, paragraph 363](https://api.sci.gov.in/supremecourt/2016/8700/8700_2016_3_1501_21394_Judgement_06-Mar-2020.pdf#page=317)

**Lean.** `timely_maharashtra_mutation_can_trigger_deemed_possession_without_separate_event` checks the condition for a mutation two years after the award while the assumed record contains no separate possession event. Other lapse conditions depend on separate facts about the award and tender of compensation.

### 15. Maharashtra's lump-sum formula can fall below three nominal rehabilitation items

Maharashtra section 31A permits a lump sum of 50% of section 27 compensation for specified state-use acquisitions under 100 acres or qualifying linear projects. The Second Schedule separately specifies subsistence for a year, a transportation grant and resettlement allowance. For one otherwise eligible displaced family, the three nominal amounts sum to ₹1.36 lakh. A ₹2 lakh section 27 amount in an eligible single-family example produces a ₹1 lakh lump sum. The comparison uses only these three central items. [Maharashtra section 31A](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/02/20250210965182897.pdf#page=3) · [Second Schedule cash items](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=50)

**Lean.** `maharashtra_half_compensation_formula_can_be_below_three_nominal_items` compares ₹1 lakh with twelve months at ₹3,000 plus two grants of ₹50,000. It assumes the family qualifies for all three items and compares the printed nominal amounts. Indexation and any top-ups remain separate inputs to a decided award.

### 16. Maharashtra restarted a Fifth Schedule notification window after the original anniversary

The 2018 amendment gave the Government one year from its commencement to notify application of the beneficial compensation and rehabilitation schedules to the Fifth Schedule enactments. Use of the notification power also requires a resolution of both State Houses. Act III of 2022 substituted a reference to commencement of the 2020-titled amendment, which was published on 20 January 2022. This supplies a later one-year window while the original April 2019 anniversary had already passed. The text gives no express retrospective direction for the intervening period. The date calculation does not establish whether an actual notification was issued or how it applies to a particular award. [Original publication and section 105A](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/02/20250210965182897.pdf#page=4) · [Act III of 2022](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/02/202502101884377810.pdf#page=2)

**Lean.** `maharashtra_fifth_schedule_notice_window_was_reset_after_original_anniversary` compares the original and later anniversary dates and tests a date between the two instruments. A finding about actual notifications requires the corresponding Gazette records.

### 17. Agreed awards in Assam and Maharashtra require sign-off only from those who appeared

Both state versions of section 23A let the Collector make an agreed award without further enquiry when all interested persons who appeared agreed in writing. The condition is based on people who appeared. A known interested person who remains absent can be outside the agreement while the appearance-based test is satisfied. This concerns the authority to use the shortened inquiry. Notice obligations and the absent person's ability to seek a reference require separate assessment. [Assam section 23A](https://legislative.assam.gov.in/sites/default/files/swf_utility_folder/departments/legislative_medhassu_in_oid_3/menu/document/act_no.vii_of_2025_the_right_to_fair_compensation_and_transparency_in_land_acquisition_rehabilitation_and_resettlement_assam_amendment_act_2024.pdf#page=3) · [Maharashtra section 23A](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/02/20250210965182897.pdf#page=2)

**Lean.** `agreement_of_all_appearers_can_leave_one_interested_person_outside_it` checks the appearance and signature counts for two interested people, one of whom appeared and signed. It assumes the written agreement is otherwise in the prescribed form.

### 18. Assam names different groups for a voluntary acquisition payment and its safeguard

Assam section 30A(4) addresses a lump-sum rehabilitation payment to a family other than that of the landowner who agreed to sell. Its proviso limits abnormal disadvantage in terms of landowners. For a non-owner affected family the payment provision names the family, while the safeguard is expressed through the position of a different group. The wording leaves the direct standard for that family's lump sum unclear. [Assam section 30A(4)](https://legislative.assam.gov.in/sites/default/files/swf_utility_folder/departments/legislative_medhassu_in_oid_3/menu/document/act_no.vii_of_2025_the_right_to_fair_compensation_and_transparency_in_land_acquisition_rehabilitation_and_resettlement_assam_amendment_act_2024.pdf#page=4)

**Lean.** `assam_voluntary_route_names_different_groups_for_payment_and_safeguard` compares the classes expressly named by the payment provision and proviso. It leaves the scope of any regulations prescribing the amount open.

### 19. Assam's post-replacement sanction clause points to the former criminal-procedure section

Assam Act VII of 2025 substitutes section 87 and directs a court to follow section 197 of the Code of Criminal Procedure, 1973 before taking cognizance in the specified official-offence cases. The replacement procedure code had commenced on 1 July 2024. Its section 218 includes a 120-day deemed-sanction provision for the cases covered by its text. The Assam legislation was published on 17 May 2025 and prints the older address. Repeal savings and the treatment of references to re-enacted provisions matter when applying it. [Assam amendment, section 11](https://legislative.assam.gov.in/sites/default/files/swf_utility_folder/departments/legislative_medhassu_in_oid_3/menu/document/act_no.vii_of_2025_the_right_to_fair_compensation_and_transparency_in_land_acquisition_rehabilitation_and_resettlement_assam_amendment_act_2024.pdf#page=5) · [BNSS commencement](https://egazette.gov.in/WriteReadData/2024/252354.pdf#page=2) · [BNSS section 218](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=70)

**Lean.** `assam_post_replacement_act_uses_earlier_sanction_section` compares the publication and commencement dates, the two printed addresses, and the stated period in section 218. An individual sanction inquiry depends on the conduct, office and applicable savings.

### 20. The India Code annotations give Haryana's assent date for two retrospective provisions

Haryana Act 21 of 2018 received assent on 9 May 2018. Section 1(3) deems its sections 2 and 5 in force from 1 January 2014. Those sections amend the legacy lapse rule and insert the legacy denotification power. The India Code notes at sections 24 and 101A label the changes with 9 May 2018. Following those dates alone places the two changes over four years later than the express deeming provision. Other sections of the Haryana Act are outside this discrepancy. [Haryana Gazette, section 1](https://indiacode.gov.in/server/api/core/bitstreams/a52566dc-ba5b-44d4-83b0-8ef420d929ae/content#page=2) · [India Code note at section 24](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=25) · [India Code note at section 101A](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=44)

**Lean.** `haryana_retroactive_commencement_differs_from_india_code_annotation` compares the two dates for the specified provisions. The procedural history of a concluded case can affect application of the amendment.

## Appeals and publication

### 21. The Supreme Court recognised a condonation route beyond section 74’s printed periods

Section 74 gives 60 days to appeal to the High Court and a further period of up to 60 days under its proviso. A reading confined to that text may imply an outer 120-day limit. In *S.V. Global Mill*, the Supreme Court held that section 74 does not bar section 5 of the Limitation Act. It set aside the contrary rulings in the appeals before it. The judicial route can allow an appeal to be considered beyond the two printed periods if the applicable conditions are met. [Section 74 and its proviso](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=38) · [*S.V. Global Mill*, paragraph 97](https://api.sci.gov.in/supremecourt/2022/36664/36664_2022_3_1501_68148_Judgement_09-Feb-2026.pdf#page=135)

**Lean.** `the_two_printed_appeal_periods_do_not_exhaust_condonation_after_global_mill` checks that day 130 is beyond the two printed periods and uses the decision's availability of section 5 as a premise. The example leaves sufficient cause for the High Court to assess.

### 22. The objection form identifies a Gazette date in a multi-channel publication procedure

Section 11 requires publication of the preliminary notification through several channels, including the Gazette, newspapers and local offices. Section 15 gives 60 days from publication. Central Form III identifies the preliminary notice by its Gazette date and advises filing within 60 days of its publication. It gives no field to record the other publication dates or to reconcile them with the date it prints. When the channels diverge, the form's clock can give a different answer from a clock using the later local publication. [Sections 11 and 15](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=18) · [Central Form III](https://cdnbbsr.s3waas.gov.in/s3d69116f8b0140cdeb1f99a4d5096ffe4/uploads/2024/02/20240222957659580.pdf#page=28)

**Lean.** `form_gazette_date_and_later_local_notice_can_give_different_objection_results` checks a day-65 objection against Gazette publication on day 0 and local publication on day 14. The two dates fall on opposite sides of timeliness under those proposed clocks. The theorem leaves the controlling publication date to the applicable law and facts.

## Coverage and replay

The [manifest](data/land-acquisition-and-rehabilitation/sources.csv) pins 14 public sources and 80 selected PDF pages. The [source checklist](data/land-acquisition-and-rehabilitation/source-checklist.csv) tests 67 textual anchors. The [numbered inventory](data/land-acquisition-and-rehabilitation/numbered-units.csv) indexes 36 Act sections, rules, forms and court paragraphs. The [layout observations](data/land-acquisition-and-rehabilitation/manual-evidence.csv) record nine checks on the official forms and Gazette scans. The Assam amendment's relevant text was checked visually because the OCR layer did not reliably recover the operative body. The signed Madhya Pradesh High Court order was checked through a published reproduction.

The corpus screen reviewed 96,813 pinned records. It logged 523 term-and-check matches across 229 documents. These are leads and the findings use the exact sources described above. The procedure comparison covers the central instruments and identified modifications in three states. The state-specific results have jurisdictional limits. [Corpus coverage](data/land-acquisition-and-rehabilitation/corpus-coverage.csv) · [Corpus mentions](data/land-acquisition-and-rehabilitation/corpus-mentions.csv) · [Nationwide audit coverage](EXPANDED-AUDIT.md)

Use the raw sources and pages in the manifest. Save the extracted text alongside the PDFs with the [paginated extractor](tools/extract_paginated_pdf_text.swift). The [audit index](README.md) records the pinned corpus revisions.

```sh
# From India Law
python3 vulnerabilities/tools/scan_land_acquisition_and_rehabilitation.py \
  /path/to/pinned-india-law /path/to/land-acquisition-sources \
  vulnerabilities/data/land-acquisition-and-rehabilitation /tmp/land-acquisition-audit-replay

# From global-law/lean-proofs, with Lean 4.35.0
lake env lean -DwarningAsError=true \
  /path/to/india-law/vulnerabilities/lean/IndiaLandAcquisitionAndRehabilitation.lean
```
