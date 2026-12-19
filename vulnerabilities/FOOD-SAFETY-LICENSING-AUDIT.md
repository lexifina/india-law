# Food-safety licensing, registration and enforcement

This audit records twenty-seven findings as of 9 December 2026. It follows the March and June 2026 licensing amendments through the Food Safety and Standards Act, the December consolidation, the FoSCoS eligibility and filing materials, and Chhattisgarh's trade-licence rules. It also checks the October commencement of the Jan Vishwas changes to the Act. [March Gazette](https://egazette.gov.in/WriteReadData/2026/270872.pdf) · [June Gazette](https://egazette.gov.in/WriteReadData/2026/273797.pdf) · [Lean proofs](lean/IndiaFoodSafetyLicensing.lean)

## Suspension and appeals

### 1. The English and Hindi texts revoke different things after late compliance

The English regulation 2.1.7(2) says the suspended licence is revoked after payment of the annual fee or filing of the overdue return with the penalty. The Hindi text says the suspension is lifted on that event. Lifting a suspension can restore an existing permission. Revoking the licence itself removes the permission. The 4 December compendium repeats the English wording. The June amendment leaves this provision alone. [Hindi Gazette](https://egazette.gov.in/WriteReadData/2026/270872.pdf#page=2) · [English Gazette](https://egazette.gov.in/WriteReadData/2026/270872.pdf#page=4) · [December compendium](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=7)

**Lean.** `the_two_gazette_languages_revoke_different_things_after_cure` checks the two objects of revocation. It assumes late compliance in the case described by the rule and leaves the authority's resolution of the bilingual text open.

### 2. The Hindi return-default clause leaves the filing deadline implicit

The English version expressly ties default to the failure to file the return by its due date. The Hindi version names failure to submit the food-safety compliance return, where applicable, without that express time qualifier. Regulation 2.1.13 separately supplies filing dates for covered businesses. The regulated operator has to read that provision and the applicable filing orders together with the Hindi suspension trigger. [Hindi Gazette](https://egazette.gov.in/WriteReadData/2026/270872.pdf#page=2) · [English Gazette](https://egazette.gov.in/WriteReadData/2026/270872.pdf#page=4) · [Return provision](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=9)

**Lean.** `the_hindi_return_default_has_no_express_due_date_qualifier` checks the presence of the timing qualifier in the two clauses. It assumes the Gazette's printed versions and leaves when failure legally occurs to the applicable filing requirement.

### 3. The cure clause leaves the case of two simultaneous defaults unresolved

Either nonpayment or an overdue applicable return triggers suspension. The cure sentence also joins payment and filing of a return with penalty using an alternative. If both obligations are outstanding, paying the fee satisfies one stated cure while leaving the other suspension trigger present. The provision supplies no express rule for revoking a suspension with both grounds outstanding. [Regulation 2.1.7(2)](https://egazette.gov.in/WriteReadData/2026/270872.pdf#page=4)

**Lean.** `settling_one_default_can_fit_the_cure_words_while_the_other_still_triggers_suspension` checks a case where both defaults first exist and subsequent fee payment leaves the return overdue. It assumes the literal alternative wording. A reading that requires each outstanding default to be cured would resolve the example.

### 4. Deemed suspension supplies no notice to start the statutory appeal clock

Section 32(4) allows an appeal against licence suspension. Section 32(5)(a) measures its ordinary fifteen-day period from service of notice. Regulation 2.1.8(1) requires a copy of the reasons for a suspension decided after an improvement notice. Regulation 2.1.7(2) deems a licence or registration suspended on default without specifying how to serve a decision. Regulation 2.1.12 describes an appeal against an authority's order. A default reflected only in a portal status raises a question about the appeal event and date. [Act, sections 32(4)–(5)](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=32) · [Ordinary and automatic suspension](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=7) · [Appeal provision](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=9)

**Lean.** `the_service_based_appeal_clock_has_no_date_without_service` compares a served notice with an example where no notice was served. It assumes the service-based clock in section 32(5)(a) and leaves the treatment of electronic notice and review of an automatic entry open.

### 5. The shorter improvement-notice appeal period cites the notice-making subsection

Section 32(5)(b) applies a shorter clock to an appeal it describes as being under subsection (1). Subsection (1) authorizes the improvement notice, while subsection (4)(a) gives the right to appeal that notice. FSSAI's licensing FAQ applies the shorter period to an appeal against the notice. The printed cross-reference still points to the notice-making power. [Act, section 32](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=31) · [Appeal clock](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=32) · [FSSAI licensing FAQ Q21](https://fssai.gov.in/upload/uploadfiles/files/FAQs_Licensing_Registration_26_07_2022.pdf#page=3)

**Lean.** `the_shorter_improvement_notice_appeal_period_cites_the_notice_power` compares the two subsection numbers. It leaves open the natural reading that the text means an appeal against a notice issued under subsection (1).

### 6. The regulation lists immediate cancellation where the Act's public-health proviso lists suspension

Section 32(3) provides for cancellation after an opportunity to show cause and continued noncompliance with an improvement notice. Its proviso permits immediate suspension for public health, with written reasons. Regulation 2.1.8(4) authorizes both immediate suspension and immediate cancellation of a licence or registration. The Bombay High Court's September decision in *Hotel Alankar* considered the statutory power to suspend in an emergency and its continuation. [Act, section 32(3)](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=32) · [Regulation 2.1.8(4)](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=7) · [Hotel Alankar, judgment text](https://cdjlawjournal.com/view_judgment1.php?id=1027315)

**Lean.** `the_public_health_regulation_names_an_urgent_action_the_statute_does_not` compares the actions stated in those two passages. It assumes the immediate route is invoked and leaves other statutory enforcement powers and the validity of the regulation open.

## Transition and statutory timing

### 7. The FAQ uses the April threshold date for grants covered by the March text

The March notification commenced on publication. Its issue cover is dated 11 March and its electronic Gazette identifier is dated 12 March. The replacement validity rule has no delayed start in the amendment. The 13 March order gives 1 April as the start of the revised turnover bands. FAQ Q12 describes perpetual validity for instruments issued on or after 1 April. That date leaves a grant made after publication in March unaddressed in Q12. [Gazette cover](https://egazette.gov.in/WriteReadData/2026/270872.pdf#page=1) · [Commencement](https://egazette.gov.in/WriteReadData/2026/270872.pdf#page=3) · [Turnover order](https://www.fssai.gov.in/docs/food-law/advisory/69b4054bb6cd6Order%20dated%2013thMarch2026_Revised%20Turnover%20threshold.pdf#page=1) · [FAQ Q12](https://fssai.gov.in/docs/whatsnew/advisories-orders/69c6a23234827order_27032026.pdf#page=3)

**Lean.** `a_march_grant_can_postdate_the_gazette_and_predate_the_faq_cutoff` uses 20 March, after either printed publication date and before 1 April. It proves the date ordering and leaves any migration or reissuance procedure open.

### 8. The pending-application answer covers validity and leaves category routing open

The FAQ applies the revised turnover bands to new applications made on or after 1 April and discusses migration for existing businesses. Asked explicitly what happens to applications already under scrutiny or inspection, Q12 answers that instruments issued from 1 April have perpetual validity. A filing on 30 March granted on 4 April falls on opposite sides of those application and issuance tests. The answer supplies an issuance rule and leaves the pending file's turnover treatment unstated. [FAQ Q2](https://fssai.gov.in/docs/whatsnew/advisories-orders/69c6a23234827order_27032026.pdf#page=2) · [FAQ Q12](https://fssai.gov.in/docs/whatsnew/advisories-orders/69c6a23234827order_27032026.pdf#page=3)

**Lean.** `the_faqs_application_and_grant_triggers_can_fall_on_opposite_sides_of_april_first` checks those filing and grant dates. It leaves the portal's treatment of a specific pending file open.

### 9. The sixty-day commencement period can end before the statutory two months

The proviso to Act section 31(4) gives two months for the stated no-decision route to commencement. Regulation 2.1.6 uses sixty days from the completed application. Starting in July, two calendar months span 62 days. Where a completed application is made on 1 July and the applicant receives no decision or deficiency notice, the two measures give different intervals. FoSCoS's separate automatic certificate policy distinguishes filing, scrutiny and inspection stages. [Act, section 31(4)](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=30) · [Regulation 2.1.6](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=6) · [General Clauses Act, section 3(35)](https://www.indiacode.nic.in/bitstream/123456789/2328/1/189710.pdf#page=6) · [FoSCoS automatic generation policy](https://www.fssai.gov.in/upload/advisories/2021/05/60b0ac41946c9Letter_Implementation_Licenses_Autogeneration_28_05_2021.pdf#page=4)

**Lean.** `the_sixty_day_commencement_rule_can_arrive_before_two_calendar_months` counts July and August and compares the result with sixty days. It assumes a complete application and the calendar-month reading, and leaves the exact service and issuance dates of an individual case open.

### 10. The ninety-day successor period can end before the statutory three months

Section 31(10) gives a personal representative or family member three months beginning with the licensee's death, subject to extension. Regulation 2.1.11(1) uses ninety days, and subsection (4) separately provides continuity while a transfer application is pending. If the licensee dies at the start of June and no transfer application or extension is in place, the June-through-August period is 92 days. [Act, section 31(10)](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=31) · [Regulation 2.1.11](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=8) · [Pending transfer](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=9)

**Lean.** `the_ninety_day_successor_period_can_be_shorter_than_three_calendar_months` checks the two intervals for that case. It assumes no pending transfer and no longer period allowed by the Designated Officer.

### 11. The prescribed forms retain a renewal period for perpetual grants

Regulation 2.1.4(6) directs the authority to issue the prescribed Form C. The December compendium's form retains a validation and renewal table with a period-of-validity field. Forms A and B also retain renewal wording. Regulation 2.1.7 now provides continued validity for covered grants and Q4 says they need no renewal. The forms do not distinguish the new grant from a legacy renewal. [Issuance rule](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=6) · [Form C](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=22) · [FAQ Q4](https://fssai.gov.in/docs/whatsnew/advisories-orders/69c6a23234827order_27032026.pdf#page=2)

**Lean.** `the_prescribed_licence_form_retains_a_renewal_period_for_a_perpetual_grant` compares the printed Form C field with the absence of a renewal event for a new perpetual grant. It assumes that grant is within the amended rule and leaves how FoSCoS produces its current certificate open.

## Eligibility and fees

### 12. The Hindi definition expressly includes cottage businesses and the English exception can reach them

The amended Hindi definition closes the caterer exception and then separately includes small-scale, cottage and similar industries. The corresponding English words put the reference to other food businesses, including cottage industries, after the caterer exception without the same separation. Section 31(2) names small-scale and cottage food industries in the class that can register. The placement in English creates a possible broader exclusion. [Hindi definition](https://egazette.gov.in/WriteReadData/2026/270872.pdf#page=2) · [English definition](https://egazette.gov.in/WriteReadData/2026/270872.pdf#page=4) · [Act, section 31(2)](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=30)

**Lean.** `a_broad_reading_of_the_english_exception_reverses_the_hindi_cottage_industry_classification` compares the two classifications under that broad reading. It assumes an otherwise qualifying cottage business and leaves the controlling construction open.

### 13. The retained dairy capacity test and the published turnover table can assign different authorities

Regulation 2.1.2(3) directs businesses listed in Schedule 1 to the Central Licensing Authority. The December compendium retains a dairy entry for plants equipped for more than 50,000 litres per day. The March order broadly supersedes earlier classification criteria and the published FoSCoS table assigns ordinary dairy plants by turnover. A plant equipped for 60,000 litres per day with ₹10 crore annual turnover fits the printed capacity test and the State licence turnover band. [Schedule 1](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=11) · [Supersession in the March order](https://www.fssai.gov.in/docs/food-law/advisory/69b4054bb6cd6Order%20dated%2013thMarch2026_Revised%20Turnover%20threshold.pdf#page=1) · [FoSCoS dairy table](https://foscos.fssai.gov.in/assets/docs/Revised_2ndApril2026KindofBusinessEligibility.pdf#page=1)

**Lean.** `a_dairy_can_meet_the_printed_central_capacity_test_and_the_portals_state_turnover_band` checks the simultaneous thresholds for that example. It assumes an ordinary dairy plant and leaves the legal effect of the March order on the retained schedule open.

### 14. The FoSCoS table can assign a small mill to two different rows

The General Manufacturing table assigns grain, cereal and pulse mills to State licensing without a turnover limit. Under the same heading the registration row uses a ceiling of ₹1.5 crore and gives no express mill exception. For a mill with ₹75 lakh turnover, the unrestricted mill row and the general registration row point to different credentials. [FoSCoS eligibility table](https://foscos.fssai.gov.in/assets/docs/Revised_2ndApril2026KindofBusinessEligibility.pdf#page=2)

**Lean.** `a_small_mill_can_fit_both_rows_of_the_printed_eligibility_table` checks the sample turnover and the unrestricted scope of the mill row. It assumes a mill within that heading and leaves priority for the specific mill row open.

### 15. FoSCoS and the consolidated fee schedule publish different State restaurant fees

Schedule 3 in the December compendium lists ₹2,000 annually for State-licensed food-service providers, expressly including restaurants. The FoSCoS table lists ₹5,000 for a restaurant in the State licence band and the Authority's April update reports the revised State rate. The compendium still presents the older amount beside the revised licensing provisions. [Schedule 3](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=31) · [FoSCoS restaurant row](https://foscos.fssai.gov.in/assets/docs/Revised_2ndApril2026KindofBusinessEligibility.pdf#page=7) · [April implementation update](https://fssai.gov.in/upload/monthly_update/2026/05/6a0c0e713ca53MA_April_2026.pdf#page=1)

**Lean.** `the_published_state_restaurant_fee_differs_from_schedule_three` compares the printed rates. It assumes a restaurant in the State tier and leaves the effect of any applicable fee instrument open.

### 16. The printed State manufacturing fee bands omit exactly one tonne per day

For a non-dairy manufacturer or miller in the State tier, the December Schedule 3 uses production above one tonne per day for ₹5,000 and below one tonne for ₹3,000. Exactly one tonne satisfies neither printed comparator. The April FoSCoS table gives a uniform State manufacturing rate and uses turnover. [Schedule 3](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=31) · [FoSCoS manufacturing table](https://foscos.fssai.gov.in/assets/docs/Revised_2ndApril2026KindofBusinessEligibility.pdf#page=2)

**Lean.** `a_factory_at_exactly_one_tonne_fits_neither_printed_capacity_fee_band` tests exactly 1,000 kg per day against both strict comparators. It assumes the non-dairy capacity rows apply and leaves any default fee or newer rate open.

## Street vendors and inspection

### 17. Deemed registration gives no express substitute for the two food display documents

Regulation 2.1.1(5) calls for a food registration certificate and photo identity card to be issued for prominent display. New regulation 2.1.1(7) deems eligible vendors registered on the strength of their Street Vendors Act registration. It permits the Authority to specify procedures but does not itself identify the vending certificate or local identity card as a substitute for the display documents. [Display rule](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=3) · [Deeming clause](https://egazette.gov.in/WriteReadData/2026/270872.pdf#page=4) · [Street Vendors Act, section 6](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/2014.07.pdf#page=5)

**Lean.** `a_vendor_can_have_the_deeming_document_without_the_two_ordinary_display_documents` checks an example with a vending certificate and neither separate food document. It assumes the vendor otherwise qualifies and leaves acceptance of the local documents under any implementing procedure open.

### 18. The rules leave the link between vending-certificate expiry and food registration unstated

Section 9 of the Street Vendors Act gives a vending certificate the validity and renewal period set by the scheme. Regulation 2.1.1(7) deems registered vendors also food-registered. Regulation 2.1.7(1) lists suspension, cancellation and surrender as events ending continued validity for certificates granted under the food rules. The deeming provision supplies no procedure for updating food registration on expiry or renewal of the local certificate. [Street Vendors Act, section 9](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/2014.07.pdf#page=5) · [Food deeming and validity provisions](https://egazette.gov.in/WriteReadData/2026/270872.pdf#page=4)

**Lean.** `expiry_of_the_vending_certificate_is_absent_from_the_food_certificate_events` checks the express list. It assumes a vendor relies on the local credential and leaves whether continued municipal registration is an implicit condition open.

### 19. The new risk-based inspection scheme sits alongside the annual registration inspection floor

Regulation 2.1.1(6) still directs inspection of registered establishments at least annually. New regulation 2.1.17 lets the risk-based scheme and Commissioner determine frequency using the named risk factors. It gives no express exception to the annual floor for registered establishments. An eighteen-month plan for a low-risk registered establishment would still miss that floor. [Retained annual rule](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=3) · [New inspection rule](https://egazette.gov.in/WriteReadData/2026/270872.pdf#page=4) · [FAQ Q14](https://fssai.gov.in/docs/whatsnew/advisories-orders/69c6a23234827order_27032026.pdf#page=4)

**Lean.** `an_eighteen_month_inspection_plan_would_miss_the_retained_annual_floor` compares that interval with twelve months. It assumes a registered establishment subject to the retained rule. The plan is a hypothetical example.

## Returns and operating conditions

### 20. The compendium retains a dairy return that FSSAI discontinued

The December compendium retains regulation 2.1.13(1)'s half-yearly D-2 for milk manufacturers and reproduces the form. The signed December 2020 filing order discontinued D-2 and directed those businesses to file annual returns online from FY 2020–21. The difference now matters to the March 2026 deemed-suspension provision, which uses default on an applicable return. [Regulation 2.1.13(1)](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=9) · [Signed filing order](https://fssai.gov.in/upload/advisories/2020/12/5fe1c2422c4beOrder_Mandatory_Annual_Return_FBO_21_12_2020.pdf#page=1) · [2026 suspension rule](https://egazette.gov.in/WriteReadData/2026/270872.pdf#page=4)

**Lean.** `the_compendium_and_signed_order_specify_different_dairy_returns` compares the form and frequency named by each source. It assumes a licensed milk manufacturer and leaves the enforceability of the printed legacy proviso open.

### 21. The consolidated rule still describes a physical filing mode that the national order closed

Regulation 2.1.13(1) leaves electronic or physical filing to the concerned Commissioner. The 2020 order requires manufacturers and importers to file online through FoSCoS and directs authorities to stop insisting on physical returns. The December compendium reproduces the original choice without a note identifying the national filing order. A return sent only on paper can therefore appear to fit the printed channel while missing the operational requirement. [Regulation 2.1.13(1)](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=9) · [Signed order, paragraph 4](https://fssai.gov.in/upload/advisories/2020/12/5fe1c2422c4beOrder_Mandatory_Annual_Return_FBO_21_12_2020.pdf#page=2)

**Lean.** `the_national_order_uses_a_narrower_set_of_return_filing_channels` compares the stated channels. It assumes a current return covered by the order and leaves any exceptional filing arrangements open.

### 22. The warranty clause refers to Form E and Form A for the same guarantee

Regulation 2.1.14(2) requires a manufacturer, distributor or dealer to give the vendor a warranty in Form E. The same paragraph then directs the reader to Form A for the guarantee. Schedule 2 labels Form A as the registration application and gives the guarantee as Form E. [Warranty clause](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=9) · [Form A](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=12) · [Form E](https://fssai.gov.in/docs/food-law/regulations/Comp_Licensing_Registration_Version_III_04_12_2026.pdf#page=30)

**Lean.** `the_warranty_requirement_refers_to_two_different_forms` checks the two form labels. It assumes the warranty provision applies to the transaction and leaves enforcement of the conflicting parenthetical open.

### 23. The Ministry's June stock-rotation summary extends the retail exemption to other businesses

The second amendment exempts non-manufacturers from the daily production-record condition. Its separate stock-rotation amendment expressly exempts retailers. The Ministry release describes both requirements as applying only to manufacturers. A licensed wholesaler that neither manufactures nor sells by retail falls within the Ministry's described exemption. The Gazette's express stock-rotation exception names retailers. [June gazetted clauses](https://egazette.gov.in/WriteReadData/2026/273797.pdf#page=3) · [Ministry release](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2278119&lang=1&reg=3)

**Lean.** `the_ministry_summary_implies_a_broader_stock_rotation_exemption_for_wholesalers` checks the example class against the stated scopes. It assumes the business falls within the relevant licensed premises and has no retail role.

### 24. The stock-rotation provision leaves priority open when arrival and expiry order differ

The same paragraph lists first-in-first-out and first-expiry-first-out without a priority rule. The two checks can select different batches. An earlier delivery with a later expiry comes first by arrival. A later delivery with an earlier expiry comes first by expiry. The text leaves the choice between those orders open where they disagree. [Schedule 4, paragraph 5.2.5](https://egazette.gov.in/WriteReadData/2026/273797.pdf#page=3)

**Lean.** `the_first_delivered_batch_can_expire_after_the_second_batch` verifies the opposite arrival and expiry rankings for two batches. It assumes both batches are in the same stock-rotation decision and leaves standard industry practice and other conditions open.

## Later statutory and municipal changes

### 25. Section 62's heading still mentions obstruction after the operative list changed

The Jan Vishwas amendment replaced the conduct in Food Safety and Standards Act section 62 with impersonation, threats, intimidation and assault. The Union commenced the change on 1 October 2026. The original heading still refers to obstructing or impersonating a Food Safety Officer because the change replaced the words in the body. [Original section 62](https://stg-old.fssai.gov.in/upload/uploadfiles/files/FOOD-ACT.pdf#page=47) · [Jan Vishwas schedule, entry 62(E)](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=126) · [Commencement notification](https://egazette.gov.in/WriteReadData/2026/273709.pdf#page=2)

**Lean.** `the_section_sixty_two_heading_retains_conduct_removed_from_its_body` checks that obstruction is named in the unchanged heading and is absent from the substituted conduct list. It leaves liability under separate provisions open.

### 26. Chhattisgarh's trade-licence rule cites the FAQ date as the threshold notification

New rule 18(5) in the Chhattisgarh municipal trade-licence rules points to the FSSAI instrument dated 27 March 2026 for turnover limits. That instrument forwards the FAQ and identifies the separate 13 March order as the source of the thresholds. The municipal citation points the reader to the explanation, where the pending-application and migration qualifications also appear. [Chhattisgarh Gazette, rule 18](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2026-06-25.346/pdf/#page=4) · [FAQ cover](https://fssai.gov.in/docs/whatsnew/advisories-orders/69c6a23234827order_27032026.pdf#page=1) · [Threshold order](https://www.fssai.gov.in/docs/food-law/advisory/69b4054bb6cd6Order%20dated%2013thMarch2026_Revised%20Turnover%20threshold.pdf#page=1)

**Lean.** `the_municipal_cross_reference_has_the_faq_date_instead_of_the_turnover_order_date` checks the printed dates. It assumes the reference is intended to lead to the operative threshold instrument and leaves incorporation of the FAQ's substance open.

### 27. The Chhattisgarh bakery waiver names a licence where FSSAI allows registration

Rule 18 lists a valid FSSAI licence or registration under the applicable classifications. The schedule then gives the bakery row an FSSAI licence only, while the packaged-food shop row expressly allows either credential. FoSCoS lists bakery wares within general manufacturing and makes registration available at or below ₹1.5 crore. For an otherwise qualifying bakery at ₹75 lakh turnover with only registration, the general food credential test and the printed bakery row point in different directions for the municipal waiver. [Chhattisgarh Gazette, schedule rows 5 and 14](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2026-06-25.346/pdf/#page=4) · [FoSCoS manufacturing bands](https://foscos.fssai.gov.in/assets/docs/Revised_2ndApril2026KindofBusinessEligibility.pdf#page=2) · [Bakery category](https://foscos.fssai.gov.in/assets/docs/Revised_2ndApril2026KindofBusinessEligibility.pdf#page=3)

**Lean.** `a_bakery_can_fit_fssai_registration_while_the_municipal_bakery_row_names_a_licence` checks the example against the FSSAI turnover ceiling and the state schedule's credential list. It assumes the bakery is in general manufacturing and leaves the municipality's construction of rule 18 open.

## Coverage and replay

The [source manifest](data/food-safety-licensing/sources.csv) gives 112 selected pages across 17 PDFs and three public web pages. The [numbered inventory](data/food-safety-licensing/numbered-units.csv) locates 108 entries, including all 17 licensing subregulations, ten Schedule 1 entries, Forms A through E including both D forms, and all 43 entries in the Chhattisgarh schedule. The [wording checks](data/food-safety-licensing/checked-anchors.csv) anchor the findings to 69 searchable source passages. The [manual evidence](data/food-safety-licensing/manual-evidence.csv) records 16 checks from rendered pages and public sources read online.

The [pinned corpus screen](data/food-safety-licensing/corpus-coverage.csv) checked 96,813 Act sections, regulator records and Gazette texts and identified [457 documents with related references](data/food-safety-licensing/corpus-mentions.csv). The screen supplements the [nationwide detector run](EXPANDED-AUDIT.md#coverage-and-detector-results). The earlier e-commerce audit addresses the [December food-label compendium and the online sale exceptions](ECOMMERCE-RULES-ROLLOUT-AUDIT.md#online-food-labelling).

Use the [expanded audit instructions](EXPANDED-AUDIT.md#reproduce) to extract the pinned corpus. Save each public source under its manifest filename. Digests identify the versions used. Read the pages listed in `manual-evidence.csv` for the visual and online checks. On macOS, extract selectable text and replay the five generated CSVs as follows.

```sh
swiftc vulnerabilities/tools/extract_paginated_pdf_text.swift -o extract-food-safety-pdfs
./extract-food-safety-pdfs food-safety-sources/*.pdf
python3 vulnerabilities/tools/scan_food_safety_licensing.py \
  india-legislation food-safety-sources vulnerabilities/data/food-safety-licensing food-safety-results
```

Build `IndiaFoodSafetyLicensing.lean` using the [first audit's Global Law setup](README.md#reproduce-the-flags). Each finding identifies its proof's premises and limits.
