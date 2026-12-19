# Arbitration and award enforcement audit

The audit checks copied references, enactment and commencement, transitional coverage, the composition of tribunals, filing clocks and award enforcement. The findings include printed defects and verified procedural conditions that can lead to a wrong result if a deadline, route or amendment is read in isolation. The Lean models take the cited transcriptions and legal readings as premises. They verify the stated differences or consequences under those premises.

The sources include the original Gazette schedules for Jammu and Kashmir and Ladakh, the India Code consolidation and signed judgments. The 2024 amendment text is recorded as a consultation proposal. The August 2026 parliamentary answer describes the enacted amendments and institutional framework. [Consultation notice](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2066081&lang=2&reg=48) · [Parliamentary answer](https://sansad.in/getFile/lsapps/loksabhaquestions/annex/188/AU3271_T0bimr.pdf?source=lsapps#page=2)

## Territorial adaptations

### 1. Both early conciliation provisions point to the foreign-awards Part

The Jammu and Kashmir and Ladakh adaptation orders send a conciliation reference under section 8A(3) to Part II. Part II concerns enforcement of certain foreign awards. Section 8B(3) in both orders instead points to Part III, which is headed Conciliation. The printed section 8A reference can take a court or reader to the wrong procedure. [Jammu and Kashmir early conciliation](https://ibbi.gov.in/uploads/legalframwork/a6a99b56c0e71108ceabff90aef5af8e.pdf#page=36) · [Ladakh early conciliation](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=49) · [Jammu and Kashmir later conciliation](https://ibbi.gov.in/uploads/legalframwork/a6a99b56c0e71108ceabff90aef5af8e.pdf#page=37) · [Ladakh later conciliation](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=50) · [Part II heading](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=31) · [Part III heading](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=5)

**Lean.** `early_territorial_conciliation_cites_the_foreign_awards_part` compares the two adapted Part numbers with the Part heading for conciliation.

### 2. The Jammu and Kashmir early settlement clause names missing roman labels

When the main petition has already been disposed of, Jammu and Kashmir section 8A(2)(g) tells the referral court to use clauses (iii), (iv) and (v). The Gazette prints clauses (a) to (h) in that subsection. The adjoining satisfaction, statement and order steps have letter labels. [Early settlement alphabetic steps](https://ibbi.gov.in/uploads/legalframwork/a6a99b56c0e71108ceabff90aef5af8e.pdf#page=35) · [Jammu and Kashmir early settlement targets](https://ibbi.gov.in/uploads/legalframwork/a6a99b56c0e71108ceabff90aef5af8e.pdf#page=36)

**Lean.** `jk_early_settlement_locator_has_no_printed_target` checks exhaustively that the three cited labels are absent from the transcribed clause list.

### 3. The Jammu and Kashmir later settlement clause also names missing roman labels

Section 8B(2)(g) sends a disposed petition or appeal back to the referral court and repeats the same three roman labels. The Gazette again uses letters for all eight clauses. This affects the separate section 34 or 37 route. [Jammu and Kashmir later mediation subsection](https://ibbi.gov.in/uploads/legalframwork/a6a99b56c0e71108ceabff90aef5af8e.pdf#page=36)

**Lean.** `jk_late_settlement_locator_has_no_printed_target` checks the later clause locator against the later subsection's eight printed labels.

### 4. The combined consolidation gives Ladakh the Jammu and Kashmir settlement locators

The Ladakh Gazette refers to clauses (c), (d) and (e) in both section 8A(2)(g) and section 8B(2)(g). The India Code consolidation labels the passage for both territories and prints (iii), (iv) and (v) for both routes. The edition difference affects the address used for processing a settlement after disposal. [Early Ladakh letter targets](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=49) · [Later Ladakh letter targets](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=50) · [Joint territorial label](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=10) · [Consolidated roman locators](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=11)

**Lean.** `ladakh_gazette_and_combined_edition_have_different_settlement_locators` checks that all three Ladakh Gazette locators exist and that the consolidation's list differs.

### 5. Both territorial insertion instructions reuse the existing section 34(2A) label

The 2015 amendment inserted section 34(2A) for arbitrations other than international commercial arbitration. The 2020 orders each instruct the publisher to insert a subsection at the same label after subsection (2) and omit that scope phrase in their own wording. The comparison establishes a numbering collision and a difference in the printed qualifier. Application to a particular international commercial arbitration depends on the territorial and interpretive questions. [Central patent-illegality scope](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=24) · [Jammu and Kashmir insertion at subsection 2A](https://ibbi.gov.in/uploads/legalframwork/a6a99b56c0e71108ceabff90aef5af8e.pdf#page=37) · [Ladakh insertion instruction](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=50)

**Lean.** `territory_insertions_reuse_the_existing_patent_illegality_label` compares the effective years, addresses and the presence of the international-commercial qualifier.

### 6. The twelve-month award clocks start at different events

Under general section 29A(1), the domestic twelve-month clock starts on completion of the section 23(4) pleadings. The two adaptation orders start the clock upon entry on the reference, defined by receipt of written appointment notice by the arbitrator or all arbitrators. Equal nominal periods can therefore finish on different dates. [General domestic award trigger](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=19) · [Jammu and Kashmir award trigger](https://ibbi.gov.in/uploads/legalframwork/a6a99b56c0e71108ceabff90aef5af8e.pdf#page=37) · [Ladakh award trigger](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=50)

**Lean.** `twelve_month_award_clocks_can_begin_at_different_events` compares the transcribed durations and identifies the unequal triggering events.

### 7. The adaptations omit the general international award timing qualifier

General section 29A(1) expressly treats the international commercial arbitration twelve months as an endeavour. The territorial substitution uses one direction that the award shall be made within twelve months from entry on the reference. The comparison is between the printed rules and leaves the territorial reach of the substitution for individual cases open. [General international commercial arbitration endeavour](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=19) · [Substituted required twelve-month period](https://ibbi.gov.in/uploads/legalframwork/a6a99b56c0e71108ceabff90aef5af8e.pdf#page=37) · [Ladakh required twelve-month period](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=50)

**Lean.** `the_general_international_endeavour_is_absent_from_the_adapted_wording` compares how the general and substituted text treats an international case.

### 8. Both adaptations omit the central pending-application proviso

The second proviso to general section 29A(4) continues the mandate while the extension application is pending. The two adaptation orders expressly remove the second and third provisos. Carrying over the express central continuation text would erase an enacted territorial difference. [Mandate continues while application is pending](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=20) · [Jammu and Kashmir proviso omissions](https://ibbi.gov.in/uploads/legalframwork/a6a99b56c0e71108ceabff90aef5af8e.pdf#page=37) · [Ladakh proviso omissions](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=50)

**Lean.** `adapted_extension_text_omits_the_pending_application_proviso` models the omission list and checks that it removes the pending-application proviso.

### 9. The fee-hearing proviso is also omitted in both adaptations

The general third proviso requires an opportunity to be heard before an arbitrator's fee is reduced. It appears in the list of omissions, while the first proviso on fee reduction remains in the territorial text. Procedural fairness outside these printed provisos involves a separate legal inquiry. [General fee-hearing safeguard](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=20) · [Both numbered omissions](https://ibbi.gov.in/uploads/legalframwork/a6a99b56c0e71108ceabff90aef5af8e.pdf#page=37) · [Same omissions in Ladakh](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=50)

**Lean.** `adapted_extension_text_omits_the_fee_hearing_proviso` checks the omission of the third proviso and retention of the first.

### 10. The territory substitutions change both section 34 challenge periods

The general period is three months with a possible thirty further days for sufficient cause. Both adaptations substitute six months and sixty further days. They leave the triggering receipt or section 33 disposal event in the base text. The further period remains conditional. [General section 34 time limit](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=24) · [Jammu and Kashmir months and days](https://ibbi.gov.in/uploads/legalframwork/a6a99b56c0e71108ceabff90aef5af8e.pdf#page=37) · [Ladakh months and days](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=51)

**Lean.** `the_territorial_award_challenge_changes_both_time_periods` compares the transcribed month and day quantities under the general and territorial wording.

### 11. The local referrals use different originating proceedings

Section 8A applies while a petition under section 9 or 11 is pending. Section 8B addresses a section 34 petition or a section 37 appeal. Both routes require party consent and a court assessment of settlement prospects. A bare consent check cannot identify the applicable route. [Section 8A proceeding gate and consent](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=10) · [Section 8B proceeding gate and consent](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=11)

**Lean.** `local_consent_referrals_have_two_separate_petition_routes` routes the four stated proceeding numbers conditional on consent, assuming the court's settlement assessment.

### 12. The two territorial mediated-settlement routes give different award descriptions

Section 8A(2)(h) gives the mediated settlement the same status and effect as an arbitral award. Section 8B(2)(h) describes a modified arbitral award. Both direct the reader to section 36 for enforcement after the court-mediated procedure. [Early settlement status](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=11) · [Ladakh early settlement description](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=49) · [Ladakh later settlement description](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=50)

**Lean.** `local_settlement_routes_share_enforcement_without_the_same_description` compares the recorded settlement descriptions and confirms the shared enforcement locator.

### 13. Bihar's printed amendment omits the contractual hardship extension

The June 2026 consolidation attributes Bihar's omission of section 43(3) to Bihar Act 20 of 2002. The general subsection allows a court to extend a contractually fixed commencement period in the stated undue-hardship circumstances. The omission specifically names subsection (3). Its reach is distinct from the surrounding general limitation provisions and any independent source of relief. [General contractual hardship gate](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=28)

**Lean.** `bihar_text_omits_the_contractual_hardship_extension_subsection` checks the recorded subsection inventory after applying the stated omission.

## Legacy regimes and local court fees

### 14. Assam University prints the 1940 Act's year with the wrong Act number

Assam University's published section 32(4) treats an employee's qualifying request as a submission to arbitration and identifies the Arbitration Act, 1940 as Act 2 of 1940. Section 85(1) of the 1996 Act identifies the repealed Act as 10 of 1940. The shared title and year do not resolve the number discrepancy for a citation lookup. [Assam university Act number](https://www.aus.ac.in/wp-content/uploads/2017/09/Assam-University-act-statutes_pdf-Copy.pdf#page=28) · [Repealed Arbitration Act identity](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=39)

**Lean.** `assam_university_prints_the_old_acts_year_with_a_different_act_number` compares the year and number in the university publication and repeal provision.

### 15. Nagaland University's published Act gives the 1940 Act the same wrong number in the margin

Section 34(4) names the Arbitration Act, 1940 in the body of the Nagaland University publication. The margin beside the subsection prints 2 of 1940. The 1996 repeal provision identifies the named Act as 10 of 1940. A checker that discards marginal columns would miss the discrepancy. [Nagaland university marginal number](https://nagalanduniversity.ac.in/assets/documents/NU-Ordinance.pdf#page=22) · [Repealed Arbitration Act identity](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=39)

**Lean.** `nagaland_university_margin_gives_the_old_act_a_different_number` checks the year and marginal Act number against the statutory repeal identity.

### 16. A reference to the repealed Arbitration Act needs a savings analysis

Section 85 of the 1996 Act repeals the 1940 Act and ordinarily saves it for arbitral proceedings commenced before the new Act, subject to the parties agreeing otherwise. Article 119 of the Limitation Act still identifies its two old award procedures by the 1940 Act title. The general rule for references to re-enacted provisions also depends on whether a different intention appears. [Commencement savings](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=39) · [Article 119 named Act](https://indiacode.gov.in/server/api/core/bitstreams/af37573a-01d1-4093-9b71-289aa4a19a82/content#page=24) · [General construction condition](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/1897.10.pdf#page=10)

**Lean.** `the_repealed_arbitration_regime_survives_only_on_the_modelled_savings_route` checks the commencement and party-agreement branches of the express arbitration saving.

### 17. Article 119 starts its two thirty-day periods at different notices

In the saved 1940 Act setting addressed by Article 119, filing the award starts from service of notice of its making. Setting it aside or remitting it starts from service of notice of its filing. The general 1996 Act route instead uses the section 34 receipt or section 33 disposal event. [Filing starts from notice of making](https://indiacode.gov.in/server/api/core/bitstreams/af37573a-01d1-4093-9b71-289aa4a19a82/content#page=24) · [Different general 1996 Act trigger](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=24)

**Lean.** `article_119_uses_different_notices_for_equal_thirty_day_periods` compares the two transcribed notice triggers and their equal durations.

### 18. Maharashtra's declaration-fee exception still identifies the 1940 Act

Section 6(iv)(a) of the Maharashtra Court-fees Act includes an exception for an award under the Arbitration Act, 1940 when calculating fees for suits for declaration against money recovery. The wording appears in the Law and Judiciary Department's consolidation while the later specific award-challenge entry expressly names the 1996 Act. Fee classification depends on the particular proceeding and any legal construction of the surviving reference. [Declaration fee exception](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/02/202502041620321259.pdf#page=9) · [Repeal of old Act](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=39)

**Lean.** `maharashtra_declaration_fee_exception_still_names_the_1940_act` checks the printed Act identity against the repeal and current Act identities.

### 19. Maharashtra's fixed application fee retains a 1940 Act section 20 locator

Schedule II item 18(a) sets fifty rupees for an application under section 20 of the Arbitration Act, 1940. Under the 1996 Act, section 20 deals with the place of arbitration. A lookup by section number alone would select a different subject. [Fixed fee for section 20 of the named earlier Act](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/02/202502041620321259.pdf#page=41) · [Modern section 20 heading](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=17)

**Lean.** `maharashtra_schedule_two_fee_locator_targets_1940_section_20` checks the Act, section and fixed amount as distinct components of the printed fee entry.

### 20. Maharashtra has a distinct fee entry for proceedings about 1996 Act awards

Schedule I item 3 states the Article 1 scale for the general award entry. The 2010 amendment inserted item 3A, which identifies an application, petition or memorandum of appeal concerning a 1996 Act arbitral award and uses half the ad valorem fee. The general heading alone can miss the separate specific entry. [General award fee scale](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/02/202502041620321259.pdf#page=25)

**Lean.** `maharashtra_set_aside_schedule_has_a_distinct_1996_award_fee` compares the general fraction with the half-fee fraction in the stated special entry.

### 21. Maharashtra's 2026 industrial repeal saves pending proceedings and existing awards

Section 68 of the earlier Industrial Relations Act referred to the 1940 arbitration statute. Maharashtra Act XLIII of 2026 repeals that State Act and expressly continues pending proceedings and implementation of existing settlements, court orders and awards with their rights and liabilities. The repealed provision remains relevant in that saved context. [Historical industrial arbitration reference](https://old-lj.maharashtra.gov.in/Site/Upload/Acts/Act-No_11_of_1947_16-02-2026.pdf#page=39) · [Enacted repeal](https://bombayhighcourt.gov.in/bhc/libweb/legislation/acts/Stateact/2026acts/2026.43.pdf#page=1) · [Saved pending proceedings](https://bombayhighcourt.gov.in/bhc/libweb/legislation/acts/Stateact/2026acts/2026.43.pdf#page=2)

**Lean.** `the_maharashtra_industrial_repeal_saves_proceedings_and_existing_awards` checks the two express saving branches independently and leaves other savings to their own legal basis.

### 22. The securities Special Court's transfer clause is anchored to the 1994 transition

Section 9B(2) transfers a non-appeal proceeding about a section 9A(1) matter when it was pending before a court and governed by the 1940 Act immediately before commencement of the 1994 amendment. In the same publication section 9B(1) separately describes the Special Court's powers. Reading the transfer independently of its four conditions broadens the class of cases. [Exclusion of appeals](https://specialcourt-torts.gov.in/pdf/splctact.pdf#page=15)

**Lean.** `securities_special_court_transfer_requires_the_saved_case_conditions` tests the covered example and shows the effect of withholding each transfer condition.

### 23. The Special Court's ordinary appeal clock has its own condonation clause

Section 10 identifies non-interlocutory judgments, decrees, sentences and orders for appeal to the Supreme Court. Its thirty-day period and sufficient-cause proviso are separate from the general section 34 grace limit. The court-published section 10 uses Act 10 of 1940. The pinned excerpt gives 19. The follow-up located the same number in India Code’s 15 December 2025 consolidation, establishing a difference between the two official editions. [Court-published section 10](https://specialcourt-torts.gov.in/pdf/splctact.pdf#page=16) · [1940 Act reference follow-up](ARBITRATION-LEGACY-REFERENCES-AUDIT.md)

**Lean.** `securities_special_court_appeal_separates_order_type_and_condonation` models the order type and the stated sufficient-cause exception independently.

## Commencement and appointments

### 24. The Council commencement notice does not activate the enacted section 11 rewrite

Section 3 of Act 33 of 2019 amends section 11. The August 2019 commencement notice lists sections 1, 4 to 9, 11 to 13 and 15. The October 2023 notice separately commences section 10, which inserts Part IA. Section 3 is outside both lists. The June 2026 consolidation still prints the earlier judicial appointment text. [Enacted section 11 amendment](https://egazette.gov.in/WriteReadData/2019/210414.pdf#page=2) · [Section 10 adds Part IA](https://egazette.gov.in/WriteReadData/2019/210414.pdf#page=4) · [August 2019 commencement list](https://egazette.gov.in/WriteReadData/2019/211902.pdf#page=2) · [October 2023 specifically appoints section 10](https://www.legalaffairs.gov.in/static/uploads/2026/07/0dfa60281b29241dc24ced1526f11b1c.pdf#page=2) · [Consolidated appointment request to the Court](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=13)

**Lean.** `the_two_commencement_notices_do_not_appoint_the_section_11_rewrite` checks the sections in both appointed lists and distinguishes the two amendments by number.

### 25. The marked disqualification can be waived by express writing after the dispute

Section 12(5) makes a person within the Seventh Schedule ineligible despite an earlier agreement. Its proviso permits an express written waiver after the dispute arises. The CORE majority applies the principle to allegations of bias from unilateral appointment. The eligibility test requires the timing and form of waiver. [Section 12(5) waiver form and timing](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=15) · [CORE extends waiver principle](https://api.sci.gov.in/supremecourt/2019/28531/28531_2019_1_1502_57055_Judgement_08-Nov-2024.pdf#page=112)

**Lean.** `a_disqualification_waiver_requires_post_dispute_express_writing` compares three waiver combinations using the express-writing and post-dispute conditions.

### 26. CORE limits its prospectivity direction to later three-member appointments

The majority in CORE ties the prospective direction to appointments after the judgment date and to three-member tribunals. It separately discusses the earlier authorities concerning sole arbitrators. An agreement date or the mere date of commencement is a different event. [Post-judgment appointment event](https://api.sci.gov.in/supremecourt/2019/28531/28531_2019_1_1502_57055_Judgement_08-Nov-2024.pdf#page=111) · [Only three-member appointments in the direction](https://api.sci.gov.in/supremecourt/2019/28531/28531_2019_1_1502_57055_Judgement_08-Nov-2024.pdf#page=112)

**Lean.** `core_prospectivity_is_conditioned_on_appointments_to_three_member_tribunals` tests the post-judgment and three-member gates for the stated direction.

### 27. A curated panel and compulsory selection from it have different effects

The CORE majority allows a public-sector undertaking to maintain a panel of potential arbitrators. It prohibits making the other party choose its arbitrator from that panel. Equal treatment applies at appointment as well as later stages. The scoped panel test leaves actual candidate independence and the rest of the clause for separate examination. [PSU empanelling and compulsory selection](https://api.sci.gov.in/supremecourt/2019/28531/28531_2019_1_1502_57055_Judgement_08-Nov-2024.pdf#page=111)

**Lean.** `curating_a_panel_and_requiring_the_other_party_to_use_it_are_distinct` tests the distinction between a non-compulsory panel and mandatory selection from it.

### 28. The recorded appointment defect leaves a severable arbitration agreement

In its 28 November 2025 decision the Supreme Court severed both the exclusive appointment power in Clause 25 and the provision foreclosing arbitration if that appointment could not be made. The substantive agreement to arbitrate survived. The ruling distinguishes the existence of an agreement from the validity of a particular appointment mechanism. [Exclusive appointment and negative covenant](https://api.sci.gov.in/supremecourt/2025/6375/6375_2025_4_1502_66367_Judgement_28-Nov-2025.pdf#page=40)

**Lean.** `the_recorded_severance_preserves_the_agreement_with_both_restrictions_removed` models the three components of the clause and the Court's disposition as recorded.

### 29. A replacement arbitrator follows the rules applicable to the displaced appointment

When an arbitrator's mandate terminates, section 15(2) uses the rules applicable to the appointment of the arbitrator being replaced. Section 15 then has separate provisions about repeating hearings and retaining prior rulings. Replacement alone does not supply a new unrestricted selection power. [Replacement rule](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=15)

**Lean.** `replacement_refers_to_the_rule_that_governed_the_original_appointment` checks the statute's referral to the original applicable rules by comparing the replacement and original-appointment branches.

### 30. The default bias challenge period precedes a separate award challenge

Absent an agreed challenge procedure, section 13(2) gives fifteen days from awareness of the tribunal's constitution or the specified circumstances. If the challenge fails, the tribunal proceeds to an award and the challenging party may use section 34. The model focuses on the ordinary section 13 route. [Default challenge trigger](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=15)

**Lean.** `the_ordinary_challenge_clock_and_later_award_challenge_are_separate` records the default trigger and tests the availability of the later statutory route after rejection.

## Commencement, interim measures and the time to make an award

### 31. A pre-arbitration interim order starts a ninety-day clock with a court-controlled extension

Section 9(2) applies when the court grants an interim measure before commencement. It starts ninety days from the date of the order, subject to further time determined by the court. The request or filing date is a separate event. [Default interval and further time](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=12)

**Lean.** `the_pre_arbitration_clock_allows_court_determined_further_time` checks the default interval and an example of a longer interval actually set by the court.

### 32. Constituting the tribunal changes the conditions for a fresh court interim application

Under section 9(3), after constitution of the tribunal the court generally redirects an interim application to the tribunal. The court may entertain it if the section 17 remedy may be inefficacious. The model addresses that statutory gate for a fresh application. [Post-constitution efficacy qualification](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=12)

**Lean.** `constitution_of_the_tribunal_changes_the_interim_court_gate` tests pre-constitution access and the two outcomes of the post-constitution efficacy test.

### 33. Default commencement uses receipt of the arbitration request

Section 21 measures commencement from receipt by the respondent of a request to refer the particular dispute to arbitration unless the parties have agreed otherwise. Section 43(2) adopts that date for limitation. A dispatch date alone may be different. [Receipt default and alternative agreement](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=17) · [Section 43(2) incorporates section 21](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=28)

**Lean.** `statutory_commencement_uses_receipt_when_no_alternative_is_agreed` tests the statutory receipt route and an alternative trigger when agreed.

### 34. The pleadings and general domestic award clocks have different starting points

Section 23(4) measures six months for the claim and defence statements from receipt of written appointment notice by the arbitrator or all arbitrators. General section 29A(1) measures the domestic award period from completion of pleadings. Both events are needed for an accurate calendar. [Pleadings period from written appointment notice](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=18) · [General award period from pleadings](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=19)

**Lean.** `the_pleading_clock_and_general_award_clock_use_distinct_events` compares the two statutory durations and the transcribed triggering events.

### 35. Party agreement alone extends the award period by at most six months

Section 29A(3) permits the parties by consent to add up to six months. A longer extension engages the court's separate authority and sufficient-cause requirement. Consent to a seventh month does not meet the party-only rule. [Party extension cap](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=20)

**Lean.** `agreement_alone_cannot_extend_the_award_period_beyond_six_months` tests the six-month boundary and the need for consent in the party-only model.

### 36. An extension application filed after expiry still requires sufficient cause

Section 29A(4) allows the court to extend the period before or after expiry. Section 29A(5) requires a party application and sufficient cause. Rohan Builders confirms that expiry by itself does not make the application untimely. Neither the filing nor the lapse supplies sufficient cause. [Extension timing and conditions](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=20) · [Extension available when applied for after expiry](https://api.sci.gov.in/supremecourt/2023/41496/41496_2023_2_1501_55557_Judgement_12-Sep-2024.pdf#page=16)

**Lean.** `a_late_court_extension_application_still_needs_sufficient_cause` tests the application and sufficiency gates for an extension asked for after expiry.

### 37. Fee reduction depends on delay attributable to the tribunal

The first proviso to section 29A(4) permits a fee reduction of no more than five per cent per month of delay attributable to the tribunal. In the general text, the third proviso also requires an opportunity to be heard before reduction. The numerical ceiling uses attributable months. [Attribution and rate ceiling](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=20)

**Lean.** `the_arbitrator_fee_limit_depends_on_attributable_months` tests the rate for three attributable months and the absence of that reduction where attribution is missing.

### 38. The extension disposal target starts with service of notice

Section 29A(9) directs expeditious disposal and uses sixty days from service of notice on the opposite party as an endeavour. The filing timestamp does not supply that start. The direction is distinct from the statutory award period. [Disposal target and service clock](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=20)

**Lean.** `the_extension_disposal_target_is_a_service_based_sixty_day_endeavour` records the service event, sixty-day period and endeavour status.

### 39. Fast track requires a written election and uses an entry-on-reference clock

Under section 29B, the parties may agree in writing before or at appointment to use the fast-track procedure. Its six-month award period begins when the tribunal enters on the reference. Section 29B(5) makes the identified extension provisions applicable if the award misses that period. [Written agreement at or before appointment](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=20) · [Six-month clock](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=21)

**Lean.** `fast_track_has_a_written_election_and_its_own_award_clock` tests the election conditions and the fast-track duration and triggering event.

## Challenges and judicial modification

### 40. An applicable section 33 request changes the section 34 start event

Section 34(3) starts the ordinary challenge clock on receipt of the award or, where section 33 applies, disposal of the request. Section 31(5) directs delivery of a signed copy to each party. A generic award date or an unrelated request does not capture those conditions. [Signed copy served to each party](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=21) · [Ordinary receipt and request disposal](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=24)

**Lean.** `an_applicable_section_33_request_changes_the_section_34_start_event` checks which event the model selects, given that the request qualifies under section 33.

### 41. Interpretation and an additional award have separate section 33 conditions

Section 33(1) permits a thirty-day correction request unless the parties agree a different period, and requires agreement for a request to interpret a specific point. Section 33(4) gives a separate ordinary thirty days to request an additional award on an omitted claim. The tribunal has sixty days from receipt to make it if justified, subject to extension under subsection (6). [Correction, interpretation and agreement](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=23)

**Lean.** `interpretation_by_agreement_and_additional_award_clocks_are_distinct` records the two ordinary request intervals, the separate sixty days and the agreement condition for interpretation.

### 42. Sufficient cause cannot extend the general challenge grace period beyond thirty days

The ordinary section 34(3) period is three months. Sufficient cause permits a further period of up to thirty days. The statute closes that route beyond those further days, and My Preferred Transformation addresses the limit. The rule is recorded here for the general Act text. [Sufficient cause and outer cap](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=24) · [Application filed beyond the condonable period](https://www.verdictum.in/pdf_upload/my-preferred-transformation-v-faridabad-implements-pvt-ltdwatermark-1681307.pdf#page=37)

**Lean.** `sufficient_cause_does_not_displace_the_general_thirty_day_grace_limit` checks the general cap, the need for sufficient cause in the grace period and the timely application branch.

### 43. The Limitation Act's court-closure rule reaches the ordinary period

My Preferred Transformation holds that section 4 of the Limitation Act can assist when the ordinary three-month challenge period ends on a court holiday. A holiday at the end of the further thirty-day condonable period does not create another extension under section 4. [Closure rule for the prescribed period](https://www.verdictum.in/pdf_upload/my-preferred-transformation-v-faridabad-implements-pvt-ltdwatermark-1681307.pdf#page=32) · [Separate grace-period rule](https://www.verdictum.in/pdf_upload/my-preferred-transformation-v-faridabad-implements-pvt-ltdwatermark-1681307.pdf#page=6)

**Lean.** `the_limitation_act_closure_rule_reaches_the_base_period_only` checks both endpoints and includes the open-court case as a control.

### 44. The General Clauses Act supplies no second holiday route in these proceedings

The same judgment applies the proviso to section 10 of the General Clauses Act. That proviso excludes proceedings to which the Limitation Act applies. It therefore cannot extend the general section 34 deadline independently. [General Clauses Act proviso controls](https://www.verdictum.in/pdf_upload/my-preferred-transformation-v-faridabad-implements-pvt-ltdwatermark-1681307.pdf#page=33) · [General Clauses Act holiday exclusion](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/1897.10.pdf#page=11)

**Lean.** `the_general_clauses_holiday_rule_excludes_limitation_act_proceedings` checks the statutory exclusion using the applicability of the Limitation Act as the model input.

### 45. Partial setting aside requires a separable affected portion

The Gayatri Balasamy majority distinguishes severable invalid portions from intertwined findings. An established section 34 ground can lead to partial setting aside where the affected portion is practically and legally separable. The limited power follows the statutory proviso and its judicial reading. [Statutory severability proviso](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=24) · [Consequence of inseparability](https://www.scobserver.in/wp-content/uploads/2025/05/Supreme-Court-judgement-power-to-modify-arbitral-award-gayatri-balasamy-v-novasoft-technologies.pdf#page=16) · [Majority formulation](https://www.scobserver.in/wp-content/uploads/2025/05/Supreme-Court-judgement-power-to-modify-arbitral-award-gayatri-balasamy-v-novasoft-technologies.pdf#page=36)

**Lean.** `setting_aside_part_of_an_award_requires_a_separable_affected_part` tests both an established ground and the separability predicate.

### 46. The Supreme Court's public summary cites section 32 for the severability proviso

The 2025 landmark judgment summary attributes the paragraph 34 discussion in Gayatri Balasamy to section 32(2)(a)(iv). The signed majority uses section 34(2)(a)(iv) and the statutory proviso is there. Section 32(2)(a) concerns withdrawal and contains no clause (iv). The defect is in the public summary's locator. [Landmark summary's wrong locator](https://www.sci.gov.in/landmark-judgment-summaries/?judgment_year=2025) · [Majority's actual locator](https://www.scobserver.in/wp-content/uploads/2025/05/Supreme-Court-judgement-power-to-modify-arbitral-award-gayatri-balasamy-v-novasoft-technologies.pdf#page=16) · [Section 32 concerns termination](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=23) · [Actual power and proviso](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=24)

**Lean.** `the_courts_public_summary_cites_an_absent_locator_in_section_32` compares the printed addresses in the summary and judgment and tests the recorded inventory under section 32(2)(a).

### 47. Correction of a manifest error has a narrower gate than merits review

The Gayatri Balasamy majority recognizes correction of clerical, computational or typographical errors apparent on the record. The case also preserves limits on judicial interference with arbitral findings. An argument requiring review of the merits falls outside the apparent-error correction route. [Apparent error classes](https://www.scobserver.in/wp-content/uploads/2025/05/Supreme-Court-judgement-power-to-modify-arbitral-award-gayatri-balasamy-v-novasoft-technologies.pdf#page=36) · [Manifest correction excludes a merits examination](https://www.scobserver.in/wp-content/uploads/2025/05/Supreme-Court-judgement-power-to-modify-arbitral-award-gayatri-balasamy-v-novasoft-technologies.pdf#page=21)

**Lean.** `a_manifest_correction_has_a_different_gate_from_merits_review` checks the manifest-error example against the separate merits-review input.

### 48. The recorded interest modification power concerns justified post-award relief

The majority in Gayatri Balasamy allows adjustment of post-award interest in the circumstances described in the judgment. This is a narrower route than recalculating pre-award interest on the merits. The findings about the tribunal's award and the facts justifying any adjustment remain case-specific. [Post-award interest in some circumstances](https://www.scobserver.in/wp-content/uploads/2025/05/Supreme-Court-judgement-power-to-modify-arbitral-award-gayatri-balasamy-v-novasoft-technologies.pdf#page=37) · [Facts and circumstances condition](https://www.scobserver.in/wp-content/uploads/2025/05/Supreme-Court-judgement-power-to-modify-arbitral-award-gayatri-balasamy-v-novasoft-technologies.pdf#page=33)

**Lean.** `the_recorded_interest_modification_power_is_for_justified_post_award_interest` tests the post-award and justification predicates without choosing an interest rate.

### 49. Article 142 supplies a separate route for the Supreme Court

Gayatri Balasamy lists the Supreme Court's Article 142 power separately from the limited statutory powers under sections 34 and 37. The majority emphasizes care, caution and constitutional limits. An ordinary statutory appeal does not carry the Supreme Court's constitutional power. [Constitutional route and qualifications](https://www.scobserver.in/wp-content/uploads/2025/05/Supreme-Court-judgement-power-to-modify-arbitral-award-gayatri-balasamy-v-novasoft-technologies.pdf#page=37)

**Lean.** `article_142_modification_uses_a_separate_constitutional_power` checks the identity of the court and the assumed constitutional-restraint condition.

### 50. The section 34(4) adjournment depends on a party request

While the challenge is pending, section 34(4) allows an appropriate adjournment on a party's request so the tribunal can address the grounds for setting aside the award. The statutory mechanism has both a party-request gate and a court appropriateness gate. [Appropriateness and request](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=24) · [Tribunal opportunity and limited purpose](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=25)

**Lean.** `section_34_4_requires_a_pending_challenge_and_a_partys_request` checks the pendency, request and appropriateness conditions individually.

## Appeals, stays and enforcement

### 51. Filing a domestic section 34 challenge does not itself stay enforcement

Section 36 contains separate predicates for the expiry of the challenge period and issuance of a stay. A section 34 application alone does not render the award unenforceable. The party seeking a stay ordinarily needs a separate application and an order. [Period expires before enforcement](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=25)

**Lean.** `a_domestic_award_challenge_is_not_an_automatic_stay` checks expiry and stay as independent inputs while varying whether a challenge was filed.

### 52. The mandatory unconditional stay is tied to a prima facie fraud or corruption finding

The second proviso to section 36(3) requires the court to stay the award unconditionally pending the section 34 challenge if it is satisfied prima facie that the relevant arbitration agreement or underlying contract, or the making of the award, was induced or affected by fraud or corruption. [Prima facie statutory conditions](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=26)

**Lean.** `unconditional_fraud_stay_requires_a_prima_facie_finding_on_application` tests the stay-application and prima facie findings as premises and assumes the pending challenge.

### 53. The ordinary section 37 appeal route is confined to listed orders and first appeals

Section 37 lists appealable orders at court and tribunal stages and bars a second appeal under the section. It separately preserves any right to appeal to the Supreme Court. A commercial label alone supplies no appeal from an unlisted order. [Appeals confined to listed orders](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=26)

**Lean.** `an_ordinary_section_37_appeal_needs_a_listed_order_and_is_not_second` tests the listed-order and first-appeal predicates for the ordinary route.

### 54. The sixty-day commercial appeal rule is route-specific

Borse Brothers identifies the sixty days in section 13 of the Commercial Courts Act for that route, and the distinct periods under Limitation Act Articles 116 and 117 where they apply. It treats delay condonation beyond the applicable periods as exceptional. A section 37 label alone does not select a limitation period. [Commercial statutory period](https://indiacode.gov.in/server/api/core/bitstreams/163af2dc-2f66-4add-a4f0-ff04a66f9555/content#page=9) · [Noncommercial limitation provisions](https://api.sci.gov.in/supremecourt/2021/195/195_2021_33_1501_27050_Judgement_19-Mar-2021.pdf#page=34) · [Exceptional condonation](https://api.sci.gov.in/supremecourt/2021/195/195_2021_33_1501_27050_Judgement_19-Mar-2021.pdf#page=70)

**Lean.** `the_commercial_sixty_day_rule_does_not_supply_every_arbitration_appeal_deadline` selects the source of the appeal clock based on the commercial-route input.

### 55. Section 50's ordinary foreign-award appeal depends on the direction of the order

For the New York Convention route, section 50(1) names an order refusing reference under section 45 or refusing enforcement under section 48. Section 49 separately handles the consequence when enforcement is granted. Treating both outcomes as equally appealable disregards the direction expressed in section 50. [Listed refusals](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=33)

**Lean.** `a_new_york_convention_enforcement_order_has_a_directional_appeal_gate` tests refusal to refer, refusal to enforce and an order granting enforcement.

### 56. A New York Convention award becomes a deemed decree at the court's enforcement decision

Section 47 requires the specified evidence for enforcement. Section 48 gives refusal conditions. Under section 49 the award becomes a deemed decree of the court once that court is satisfied the award is enforceable under the chapter. The award's existence and the enforceability determination are distinct. [Evidence for enforcement](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=32) · [Court satisfaction and deemed decree](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=33)

**Lean.** `a_foreign_award_becomes_a_deemed_decree_after_the_enforcement_decision` checks the deemed-decree effect conditional on the court's determination.

## Recent Supreme Court decisions on procedure

### 57. A late award leaves the court's extension power open while presently unenforceable

C. Velusamy holds that rendering an award after expiry of the mandate does not deprive the court of the power to consider an extension under section 29A. The judgment also treats an award rendered without mandate as unenforceable under section 36 before any further court determination. The late award and the extension application require separate decisions. [Jurisdiction survives late award](https://api.sci.gov.in/supremecourt/2025/8522/8522_2025_6_1501_67912_Judgement_03-Feb-2026.pdf#page=2) · [Conclusion on extension](https://api.sci.gov.in/supremecourt/2025/8522/8522_2025_6_1501_67912_Judgement_03-Feb-2026.pdf#page=27)

**Lean.** `a_rendered_late_award_can_leave_an_extension_application_open_while_unenforceable` tests the modelled extension gate separately from the status of a late award under the stated assumptions.

### 58. Section 11 appointment does not select the section 29A extension forum

Jagdeep Chowgule reads Court in section 29A as the court defined by section 2(1)(e), including the High Court where that definition assigns it jurisdiction. For domestic arbitration it can be the competent principal civil court or a High Court exercising original civil jurisdiction. For international commercial arbitration the definition identifies a High Court. The earlier appointment under section 11 alone does not decide the extension forum. [Section 29A uses the definition](https://api.sci.gov.in/supremecourt/2024/55611/55611_2024_6_1501_68028_Judgement_29-Jan-2026.pdf#page=24) · [Domestic jurisdiction branch](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=8)

**Lean.** `appointment_under_section_11_does_not_select_the_section_29a_forum` tests the forum category with and without a section 11 appointment and uses the stated arbitration classification as input.

### 59. A section 11 appointment application does not create the section 42 jurisdiction anchor

Section 42 generally assigns subsequent Part I applications to the court where the qualifying first application was made. Jagdeep Chowgule distinguishes the appointment jurisdiction under section 11 from that ordinary anchor. The mere identity of the appointment court cannot be used to route every later filing. [Prior qualified Part I application](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=27) · [Section 42 excludes section 11](https://api.sci.gov.in/supremecourt/2025/8522/8522_2025_6_1501_67912_Judgement_03-Feb-2026.pdf#page=20)

**Lean.** `a_section_11_appointment_application_does_not_create_the_section_42_anchor` checks the Part I and eligible-court requirements and the separate section 11 classification.

### 60. The recorded section 34 transition turns on the challenge filing date

In Shreeram Builders, the Supreme Court held that the 2015 amendments to section 34 applied to applications filed on or after 23 October 2015 and used the earlier section for the two applications before it. The timestamp used for this provision's transition can differ from the agreement, appointment or award date. [Filing-date cutoff](https://api.sci.gov.in/supremecourt/2024/19463/19463_2024_8_1501_75659_Judgement_29-Oct-2026.pdf#page=37)

**Lean.** `the_recorded_2015_transition_turns_on_the_challenge_filing_date` tests filing one day before and on the cutoff applied by the Court.

## Prior notice and disposal of award challenges

### 61. The Supreme Court reads the section 34(5) prior-notice condition as directory

The printed subsection requires prior notice to the other party and a compliance affidavit. The Supreme Court in Bihar Rajya Bhumi Vikas Bank Samiti held the provision directory and restored the petition for decision on its merits. Failure to give the prior notice alone does not compel dismissal under that reading. [Prior notice and affidavit wording](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=25) · [Supreme Court's directory holding](https://patnahighcourt.gov.in/ILR/viewpdf.aspx?ID=NTM%3D-sH8FNcGvGvA%3D&T=EN#page=22)

**Lean.** `the_supreme_court_does_not_treat_missing_prior_notice_as_a_standalone_bar` tests the consequence of missing prior notice under the directory reading and under a hypothetical mandatory reading, with other admissibility requirements assumed.

### 62. The High Court's law report cites section 13(6) for the added disposal deadline

Paragraph 27 of the Patna High Court's eILR reproduction refers to adding section 13(6) in its discussion of the section 34 notice-and-disposal timetable. The one-year disposal provision is section 34(6). Section 13(6) concerns the arbitrator's fee after an award is set aside through the stated challenge route. The comparison concerns the published law report's locator. [Published report's locator](https://patnahighcourt.gov.in/ILR/viewpdf.aspx?ID=NTM%3D-sH8FNcGvGvA%3D&T=EN#page=22) · [Section 34(6) disposal period](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=25) · [Section 13(6) fee subject](https://indiacode.gov.in/server/api/core/bitstreams/c368a901-3738-47f6-acb8-9885147945ec/content#page=15)

**Lean.** `the_reported_disposal_locator_points_to_the_wrong_statutory_section` checks that the printed and actual locators agree on the subsection number and differ on the section number.

### 63. The Court's disposal endeavour can run from filing when the court's notice is late

The same judgment gives the one-year disposal endeavour from service on the opposite party when notice is served in the usual way. Where the court issues notice after the section 34(3) period has elapsed, the judgment asks courts to measure the endeavour from filing. Both directions concern disposal by the court, while section 34(3) governs the filing of the petition. [Service-based disposal direction](https://patnahighcourt.gov.in/ILR/viewpdf.aspx?ID=NTM%3D-sH8FNcGvGvA%3D&T=EN#page=22)

**Lean.** `the_recorded_disposal_endeavour_uses_filing_when_the_courts_notice_is_late` compares the triggering events in the two disposal directions.

## Scope and reproduction

Primary-source checks for the twelve pending entries in the original reference ledger are available in the [1940 Arbitration Act reference follow-up](ARBITRATION-LEGACY-REFERENCES-AUDIT.md).

The pinned inventory screen searches 96,813 records. It records the first excerpt and occurrence count for each matched category in a document. The review ledger accounts for every document that matched the old Act title. Acknowledged controls include the repeal source itself, old Gazette records, the 2019 republication of the Specific Relief amendment, and the separate old and new case categories in the 2025 court classification. Exact-source review remains open for several university clauses and statutory exclusions.

The outputs pin PDFs and the two HTML publications by SHA-256. Obtain the originals from the source manifest and extract the PDF text with physical page delimiters of the form `--- PDF N ---` beginning at one. The layout observations record the printed clause labels seen on rendered pages. The verifier checks the accompanying evidence and reproduces the output tables using the same India Law inventory.

```sh
python vulnerabilities/tools/scan_arbitration_and_awards.py \
  /path/to/india-corpus /path/to/sources \
  vulnerabilities/data/arbitration-and-awards /path/to/results
```

[Lean proofs](lean/IndiaArbitrationAndAwards.lean) · [Source manifest](data/arbitration-and-awards/sources.csv) · [Text checks](data/arbitration-and-awards/checked-anchors.csv) · [Numbered units](data/arbitration-and-awards/numbered-units.csv) · [Layout observations](data/arbitration-and-awards/manual-evidence.csv) · [Corpus coverage](data/arbitration-and-awards/corpus-coverage.csv) · [Corpus hits](data/arbitration-and-awards/corpus-mentions.csv) · [1940 Act reference review](data/arbitration-and-awards/legacy-reference-review.csv)
