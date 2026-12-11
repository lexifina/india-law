# Motor-accident compensation and cashless treatment

This pass checks motor-accident claims, police reports, hit-and-run compensation, the Motor Vehicle Accident Fund, PM-RAHAT and the circulated interim-relief scheme. It compares the 2019 amendment and the August 2026 commencement with the statute, Gazette forms and court records. It uses the Global Law checks for dated substitutions, cross-references, conflicting clocks, forms and competing remedies. [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Source manifest](data/motor-accident-compensation/sources.csv)

Each Lean theorem takes the cited text or described procedural facts as premises and checks a consequence. The dated examples use illustrative facts unless the entry identifies a court record. [Lean module](lean/IndiaMotorAccidentCompensation.lean)

## Commencement, repeals and insurance

### 1. The principal claims changes took effect in April 2022

Sections 50 to 57 of the 2019 amendment omit old Chapter X, substitute Chapter XI and change the claims procedure. Section 93 omits the Second Schedule. S.O. 859(E) appointed 1 April 2022 for these provisions. Applying the replacement rules from the August 2019 publication date moves the commencement across more than two years of accidents. [2019 Act, sections 50 and 51](https://egazette.gov.in/WriteReadData/2019/210413.pdf#page=18) · [India Code commencement notes](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=97)

**Lean.** `the_claims_substitution_begins_at_the_notified_2022_date` compares dates on either side of the notified commencement.

### 2. Repeal of the amending Act preserved changes already made to the principal Act

The Repealing and Amending Act, 2025 lists Act 32 of 2019 in its First Schedule. Section 4 preserves the effect of enactments in which a repealed enactment has been applied, incorporated or referred to. Reading the 2025 entry as a repeal of the amended Motor Vehicles Act would restore an earlier version without a textual basis. [2025 repeal Act, section 4](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=2) · [First Schedule](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=3)

**Lean.** `repeal_of_the_spent_amending_act_preserves_the_incorporated_change` assumes the 2019 Act had already amended the principal Act and checks the result of applying the saving.

### 3. Section 167 kept a reference to omitted Chapter X until August 2026

Chapter X was omitted on 1 April 2022. Section 167's election between statutory compensation routes still contained a reservation for that Chapter. The 2026 Jan Vishwas schedule expressly removes the reservation from 15 August 2026. The defect belongs to the interval between the two changes. [2019 Act, section 50](https://egazette.gov.in/WriteReadData/2019/210413.pdf#page=18) · [2026 Act, item 51(R)](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=73) · [S.O. 4100(E)](https://egazette.gov.in/WriteReadData/2026/274798.pdf#page=2)

**Lean.** `the_chapter_x_reservation_survives_only_between_omission_and_repair` assumes the parent chapter and the reference have separate effective dates and locates the period when only the reference remains.

### 4. The election provision still names the 1923 compensation Act

The August 2026 text of section 167 retains the Workmen's Compensation Act title and Act 8 of 1923. The Code on Social Security lists that enactment under its employee-compensation title and repeals it. S.O. 5319(E) commenced that repeal on 21 November 2025. The reference requires tracing repeal, re-enactment and savings before assigning the employment-compensation route for a particular claim. [Motor Vehicles Act, section 167](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=97) · [Social Security Code, section 164](https://egazette.gov.in/WriteReadData/2020/222111.pdf#page=98) · [S.O. 5319(E)](https://egazette.gov.in/WriteReadData/2025/267882.pdf#page=2)

**Lean.** `the_election_text_names_the_repealed_1923_enactment` compares the printed Act identity with the repeal and dates. It leaves the applicable successor or saving for any particular claim to the legal facts.

### 5. The parliamentary laying clause still names old section 163A(4)

Section 215(4) continues to list section 163A(4) among the provisions under which instruments are to be laid. The substituted Chapter XI has no section 163A. The 2019 Act repaired the adjacent reference from section 163 to section 161(3), and the August 2026 consolidation still prints the older 163A target. [2019 substitution](https://egazette.gov.in/WriteReadData/2019/210413.pdf#page=18) · [Motor Vehicles Act, section 215(4)](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=116)

**Lean.** `the_laying_list_still_contains_the_removed_163a_target` checks membership in the printed list and absence from the successor set of sections.

### 6. The Fund's transition clause names the wrong former subsection for the Solatium Scheme

Section 164B(1)(c) identifies the old scheme by section 163. Section 164B(11) describes the scheme to be discontinued by referencing the former section 161(3). In the January 2024 order, the Supreme Court identifies the 1989 Solatium Scheme as made under former section 163(1) and the 2022 scheme under new section 161(3). Treating those subsection numbers as interchangeable loses the temporal distinction. [Section 164B(1)(c)](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=93) · [Section 164B(11)](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=94) · [Supreme Court, 12 January 2024](https://api.sci.gov.in/supremecourt/2012/20376/20376_2012_7_1501_49426_Judgement_12-Jan-2024.pdf#page=3)

**Lean.** `the_old_solatium_locator_differs_from_the_fund_transition_reference` compares exact old and new provision identities and the reference printed in subsection (11).

### 7. The insurance transition protects qualifying existing policies

Section 147(4) preserves the terms of qualifying earlier policies and applies the earlier Act to them. Loading the current third-party insurance chapter for every policy based solely on a later claim date can drop this saving. [Motor Vehicles Act, section 147(4)](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=87)

**Lean.** `a_policy_covered_by_section147_uses_its_saved_terms` assumes that the policy meets the printed earlier-policy condition and checks which version applies under that assumption.

### 8. The insurance-certificate transfer deadline changed without moving deemed transfer

Section 157(1) deems the applicable certificate and policy transferred from the vehicle transfer date. The August 2026 amendment changes the transferee's application period in subsection (2) from fourteen to thirty days. An application clock and a deemed-transfer event serve different functions. [Motor Vehicles Act, section 157](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=91) · [2026 Act, item 51(M)](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=72)

**Lean.** `the_application_window_changed_while_deemed_transfer_starts_at_the_vehicle_transfer` compares a day-20 application under the two periods and fixes the transfer event independently.

### 9. Settlement and satisfaction of awards have separate statutory routes

Under the substituted chapter, section 149 governs insurer settlement procedure. Section 150 governs satisfaction of third-party judgments and awards and the insurer's limited grounds for defending. The 2019 amendment also changed the section 170 cross-reference from 149 to 150. A legacy section-number lookup can attach the award defenses to a settlement step. [Motor Vehicles Act, sections 149 and 150](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=87) · [2019 Act, section 56](https://egazette.gov.in/WriteReadData/2019/210413.pdf#page=32)

**Lean.** `the_award_defence_reference_tracks_section150_after_renumbering` checks the changed reference against the two assigned statutory roles.

### 10. The section 166 petition lapses on qualifying acceptance of no-fault compensation

Section 164 sets fixed compensation of five lakh rupees for death and two and a half lakh rupees for grievous hurt, without requiring proof of fault. Section 166(1)'s further proviso makes the claims petition lapse when the claimant accepts section 164 compensation through the section 149 procedure. The existence of an offer supplies only one part of that sequence. [Motor Vehicles Act, section 164](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=93) · [Section 166 proviso](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=97)

**Lean.** `a_qualifying_no_fault_acceptance_lapses_the_claim_petition` assumes the payment is within section 164 and compares an offer alone with acceptance through the specified procedure.

### 11. August 2026 creates two express ex gratia exceptions

Section 163(3) exempts qualifying ex gratia awards or receipts from repayment to the Fund. Section 164(4) excludes qualifying ex gratia receipts from the reduction of no-fault compensation. The same accounting label can therefore affect two different statutory calculations. [2026 Act, item 51(O) and (P)](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=72) · [Section 164 exception](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=73)

**Lean.** `qualifying_ex_gratia_amounts_are_excluded_from_both_specified_transactions` assumes the two described statutory predicates and compares formulas for an ordinary overlapping payment and a qualifying ex gratia amount.

### 12. The hit-and-run scheme contravention clause changed remedy and floor

In August 2026, section 161(4)(b) moved from a provision for imprisonment, fine or both to a penalty from one lakh to five lakh rupees. The final March 2026 scheme's paragraph 5(e) refers to that clause for recommendations. A scheme enforcement record needs the version in force for the relevant event. [2026 Act, item 51(N)](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=72) · [March amendment, paragraph 5(e)](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=9)

**Lean.** `the_scheme_contravention_remedy_changes_at_the_august_commencement` checks the old and new sanction categories and minimum monetary amounts across the notified boundary.

## Tribunal timing, forms and venue

### 13. The November 2025 order constrained a dismissal ground while the petitions were pending

The revised *Ayiti Navaneetha* order directs Tribunals and High Courts to refrain from dismissing claims as barred under section 166(3) during the pendency of the petitions. A February 2026 office report records that the Court continued the arrangement until further orders. The operative language addresses that ground of dismissal. The next finding records the later statutory change separately. [Revised order, paragraph 5](https://api.sci.gov.in/supremecourt/2023/14620/14620_2023_15_30_65471_Order_04-Nov-2025.pdf#page=6) · [February office report](https://api.sci.gov.in/officereport/2023/14620/14620_2023_2026-02-24.pdf#page=1)

**Lean.** `the_ayiti_interim_order_blocks_the_specified_dismissal_ground_during_pendency` takes the order's applicability and forum as premises and checks the scope of the bar for the specified and an unrelated ground.

### 14. The new proviso adds up to twelve months beyond the original six

From 15 August 2026 the section 166(3) proviso lets a Tribunal entertain a delayed claim on sufficient cause within a further period of up to twelve months. The extra period follows the original six months. The statutory permission is discretionary and conditional. [2026 Act, item 51(Q)](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=73) · [S.O. 4100(E)](https://egazette.gov.in/WriteReadData/2026/274798.pdf#page=2)

**Lean.** `the_new_limitation_proviso_adds_twelve_months_if_sufficient_cause_is_found` assumes the new text applies and tests months 6, 17, 18 and 19. It treats satisfaction of the sufficient-cause condition as an input.

### 15. The twelve-month disposal target requires reasons for delay

New section 168(4) calls for expeditious handling and an endeavour to dispose of a section 166 application within twelve months of receipt. The proviso requires written reasons when the Tribunal exceeds that period. The target and the response to missing it appear in the same provision. [2026 Act, item 51(S)](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=73)

**Lean.** `missing_the_section168_disposal_target_requires_written_reasons` assumes a section 166 application and compares completion at the target with a late disposal with and without recorded reasons.

### 16. Appeal eligibility and the appellant's deposit use different amounts

The 2019 amendment changed section 173(2)'s amount-in-dispute threshold to one lakh rupees. Section 173(1) separately applies a deposit of the lesser of twenty-five thousand rupees and half the award to an appellant required to pay. Its ordinary appeal clock is ninety days, with a sufficient-cause proviso. [Motor Vehicles Act, section 173](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=99) · [2019 Act, section 57](https://egazette.gov.in/WriteReadData/2019/210413.pdf#page=32)

**Lean.** `the_appeal_floor_and_payer_deposit_use_different_amounts` checks the inclusive lower boundary for the amount in dispute and computes deposits on both sides of the deposit cap.

### 17. The first-report form and the first-report rule specify different starting events

Annexure XIII paragraph 2 starts the 48-hour period at the accident. The heading of prescribed Form I starts it when police receive intimation of the accident. The Rule's other reports have their own deadlines, including fifty days from the accident for Form V. Delayed intimation makes the Form I clock materially different. [Annexure XIII, paragraph 2](https://cdnbbsr.s3waas.gov.in/s3ec0232b3ee0272954b956a7d1f86f76a/uploads/2023/11/2023111652.pdf#page=12) · [Form I heading](https://cdnbbsr.s3waas.gov.in/s3ec0232b3ee0272954b956a7d1f86f76a/uploads/2023/11/2023111652.pdf#page=17)

**Lean.** `the_far_form_clock_can_run_later_than_the_annexure_clock` fixes the accident at hour 0 and intimation at hour 9. It checks a report at hour 50 under both printed directions.

### 18. Three months and ninety days are different deadline expressions

Section 159 says the police officer shall prepare the accident information report within three months. Annexure XIII paragraph 12 uses ninety days from the accident for the detailed report. A date engine that substitutes a constant ninety days for three calendar months can change the result. [Motor Vehicles Act, section 159](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=91) · [Annexure XIII, paragraph 12](https://cdnbbsr.s3waas.gov.in/s3ec0232b3ee0272954b956a7d1f86f76a/uploads/2023/11/2023111652.pdf#page=13)

**Lean.** `the_statutory_calendar_period_and_rule_day_period_can_diverge` models consecutive month lengths of 28, 31 and 30 days, and 31, 30 and 31 days, with a common start. It checks how the literal deadline tests differ without resolving their legal relationship.

### 19. Victim forms and the investigating officer's detailed report have different functions

Annexure XIII uses Forms VI and VI-A for victim information and Form VII for the officer's detailed report to the Tribunal. The Supreme Court in *Gohar Mohammed* describes Form VII and its accompanying records. Some machine extractions compress the Roman numerals, making the visually checked form and the judgment important to the reference check. [Annexure XIII](https://cdnbbsr.s3waas.gov.in/s3ec0232b3ee0272954b956a7d1f86f76a/uploads/2023/11/2023111652.pdf#page=13) · [*Gohar Mohammed*](https://api.sci.gov.in/supremecourt/2018/44842/44842_2018_11_1501_40623_Judgement_15-Dec-2022.pdf#page=12)

**Lean.** `form_vii_is_the_officers_detailed_report_and_form_vi_is_victim_information` checks the role attached to each sourced form and keeps the report and supporting material distinct.

### 20. The police-report route must be accounted for in registration

Section 166(4) requires the Tribunal to treat the section 159 report forwarded to it as a claim. In August 2026, in *Ramkali*, the Allahabad High Court addressed a Tribunal's refusal to register a delayed claim. It applied the Supreme Court's interim direction and ordered registration and further proceedings. [Section 166(4)](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=97) · [*Ramkali*, paragraphs 5–8](https://elegalix.allahabadhighcourt.in/elegalix/WebDownloadOriginalHCJudgmentDocument.do?translatedJudgmentID=113855#page=3)

**Lean.** `the_forwarded_report_can_supply_an_application_independently_of_a_claimant_filing` assumes the forwarded report meets section 159 and checks the effect of the statutory deeming rule.

### 21. Delhi's published tribunal rules still lead readers to the old police-report provision

The Delhi Transport Department's 2008 rulebook uses section 158(6) in rule 9 and in its reporting forms. The amended section 166(4) instead refers to section 159. The published instruments need a version-aware mapping even where a Tribunal can use the successor reporting route. [Delhi rule 9](https://transport.delhi.gov.in/sites/default/files/generic_multiple_files/mact.pdf#page=5) · [Delhi form](https://transport.delhi.gov.in/sites/default/files/generic_multiple_files/mact.pdf#page=15) · [2019 Act, section 53(iv)](https://egazette.gov.in/WriteReadData/2019/210413.pdf#page=32)

**Lean.** `the_delhi_rule_and_form_retain_the_prior_section158_locator` compares the two printed local locators with the current parent locator. It checks the version difference independently of the outcome of an individual claim.

### 22. Territorial jurisdiction depends on the statutory connections

Section 166(2) lets a claimant use the accident location, the claimant's residence or business location, or the defendant's residence. In *K Rashik*, the Supreme Court upheld the territorial objection to the Chennai Tribunal on the pleaded facts and the statutory test. The insurer's office address alone did not establish jurisdiction in that case. [*K Rashik*, paragraphs 7–13](https://www.sci.gov.in/sci-get-pdf/?diary_no=230292026&from=latest_judgements_order&order_date=2026-09-16&type=j#page=8)

**Lean.** `an_insurer_office_alone_does_not_supply_a_proven_venue_connection` gives a modeled venue one of the listed connections in one case and only an office address in the other.

## Hit-and-run scheme and forms

### 23. The hit-and-run route requires an unidentified vehicle after reasonable efforts

Section 145(d) uses inability to ascertain the vehicle's identity despite reasonable efforts. Section 161 sets two lakh rupees for death and fifty thousand for grievous hurt, subject to any prescribed higher amount. The general no-fault amounts under section 164 are different. An insurer field marked blank alone supplies neither the identification predicate nor the applicable compensation scale. [Motor Vehicles Act, sections 145 and 161](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=92) · [Supreme Court, 12 January 2024](https://api.sci.gov.in/supremecourt/2012/20376/20376_2012_7_1501_49426_Judgement_12-Jan-2024.pdf#page=3)

**Lean.** `unknown_identity_after_reasonable_efforts_is_a_separate_hit_and_run_condition` distinguishes reasonable efforts from identification and checks which published sums are associated with that route.

### 24. The old Solatium Scheme's application deadline does not carry over by name

The Supreme Court identified six months under the Solatium Scheme, extendable to twelve months, and observed that the 2022 scheme specifies no filing period. Its January 2024 order directed the Government to consider a one-time extension for the former scheme. The 2026 amendment changes application particulars and processing, with no new equivalent deadline in the amended application paragraph. [Supreme Court, paragraphs 7 and 11](https://api.sci.gov.in/supremecourt/2012/20376/20376_2012_7_1501_49426_Judgement_12-Jan-2024.pdf#page=8) · [G.S.R. 153(E), paragraph 20](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=10)

**Lean.** `the_old_solatium_time_limits_and_the_successor_scheme_have_distinct_text` compares the former specified periods, the newer absence of a specified period and the Court's direction to consider an extension.

### 25. Revised Form III omits an authority that paragraph 22 requires

The amended paragraph 22(1)(d) requires a copy of the sanction order to the concerned Transport Commissioner. The revised Form III has a four-recipient copy list and omits that office. Both Hindi and English have the same mismatch. A workflow that generates copies solely from the form can miss a recipient that the scheme itself specifies. [Hindi paragraph and Form III](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=4) · [Hindi copy list](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=8) · [English paragraph](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=10) · [English Form III](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=13)

**Lean.** `the_amended_sanction_form_omits_the_transport_commissioner_in_both_languages` assumes the manually checked lists and computes the required recipients absent from each printed form.

### 26. The eDAR victim ID appears in the enquiry report and sanction form

In both the October draft and March final Gazette, the applicant's Form I requests the FIR and other particulars. The final amendment inserts an eDAR victim ID into Form II and prints it on Form III. Applying the later forms' field list at intake would add a field to the application. The draft used item 16 twice to amend Forms I and II, which the final Gazette identifies separately as items 14 and 15. [Draft Form I](https://egazette.gov.in/WriteReadData/2025/266983.pdf#page=10) · [Draft Form II instruction](https://egazette.gov.in/WriteReadData/2025/266983.pdf#page=11) · [Final Forms I and II](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=12) · [Final Form III](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=13)

**Lean.** `the_edar_victim_identifier_is_specified_on_the_later_forms` checks the field placements and the duplicate and revised amending item numbers as transcribed from the two publications.

### 27. The amendment places a new clause after a clause marked for omission

The same amending item omits paragraph 5(d) and then places paragraph 5(e) after clause (d). A consolidation applied literally in sequence can lose the insertion point. The defect is in the amending instructions, and the intended new text is printed under the new label. [G.S.R. 153(E), item 4(c) and (d)](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=9)

**Lean.** `the_sequential_amendment_removes_its_own_insertion_anchor` models a strict editor that requires live anchors and checks that the stated anchor is present before omission and absent after it.

### 28. The unrelated death of a grievously injured victim changes the recipient

Amended paragraph 23(2) allows legal representatives to receive the grievous-hurt compensation if the injured person dies of an unrelated cause. Form I and the sanction form record this as a grievous-hurt path. Selecting the death award solely because the victim later died can select the wrong compensation event. [G.S.R. 153(E), paragraph 23(2) and revised Form I](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=10) · [Revised Form III](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=13)

**Lean.** `an_unrelated_later_death_changes_the_payee_without_changing_the_injury_category` assumes a qualifying grievous injury and checks recipient and compensation category separately.

### 29. Enquiry, sanction and payment have different start dates

The enquiry officer's one-month report period runs from the application. The sanction target is fifteen days as far as possible from receipt of that report. The GI Council pays within fifteen days from receipt of the sanction order, with up to thirty further days for written reasons. The March amendment allows obtaining missing particulars within the specified payment period. [2022 scheme, paragraphs 21–23](https://egazette.gov.in/WriteReadData/2022/233756.pdf#page=12) · [2026 amendment, paragraphs 21–23](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=10) · [Deficiency proviso](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=11)

**Lean.** `the_three_hit_and_run_clocks_use_their_own_receipt_events` gives the application, report and sanction order separate receipt dates, uses a 30-day month in the example, and checks ordinary and reasoned extended payment scenarios.

### 30. The disbursement record still points to a quarterly report in rewritten paragraph 13

Paragraph 23(5) says disbursement records populate the quarterly report under paragraph 13(b). The March 2026 substitution rewrites paragraph 13 with numbered subparagraphs and puts monthly case statistics in new paragraph 13(1)(b). The 2026 change to paragraph 23 leaves subparagraph (5) untouched. The retained reporting instruction needs a mapping to the rewritten duty. [Original paragraph 23(5)](https://egazette.gov.in/WriteReadData/2022/233756.pdf#page=13) · [New paragraph 13](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=9) · [Amendment to paragraph 23](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=10)

**Lean.** `the_disbursement_reference_and_replacement_statistics_use_different_periods` compares the quarterly target, its old locator and the monthly statistics in the renumbered replacement.

## Accident Fund and treatment accounting

### 31. The Accident Fund account name was corrected by the January final Gazette

The original rule 2(g) uses Hit and Run Compensation Account, while rule 3(c) called it an Amount. G.S.R. 351(E) from May 2025 was a draft. G.S.R. 17(E) carries a 2025 short title but was published in January 2026 and changed Amount to Account. The application of the correction turns on publication of the final rule. [2022 Rules, definitions and account list](https://egazette.gov.in/WriteReadData/2022/233755.pdf#page=9) · [May draft](https://egazette.gov.in/WriteReadData/2025/263461.pdf#page=6) · [January final, rule 3](https://egazette.gov.in/WriteReadData/2026/269253.pdf#page=5)

**Lean.** `the_account_label_is_aligned_on_final_publication_not_the_draft_date` tests the printed names before and after the final publication and checks the historical mismatch.

### 32. Fund authority for section 164A is distinct from publication of an interim-relief scheme

The January amendment adds section 164A alongside section 161 in the permitted use of the Hit and Run Compensation Account under rule 11(c). The October Supreme Court order separately directs Gazette publication of the circulated section 164A scheme and asks for a plan to make it operational. An account authorization alone cannot establish that an individual application pathway has been made operational. [G.S.R. 17(E), rule 11(c)](https://egazette.gov.in/WriteReadData/2026/269253.pdf#page=7) · [Supreme Court order of 16 October 2026](https://medicaldialogues.in/pdf_upload/2026/11/13/2026-10-16-order-rajaseekaran-v-union-of-india-interim-relief-scheme-483405.pdf#page=14)

**Lean.** `the_fund_rule_and_scheme_publication_are_independent_conditions` checks that statutory account authority and proof of scheme publication are different inputs.

### 33. Later vehicle identification can produce two different reimbursements

Under final rule 12(6), later identification of the offending vehicle makes the applicable insurer or owner liable to reimburse approved cashless-treatment costs to the uninsured or hit-and-run treatment account. The return of scheme compensation to the Hit and Run Compensation Account in clause (b) additionally depends on a Tribunal award. [G.S.R. 17(E), rule 12(6)](https://egazette.gov.in/WriteReadData/2026/269253.pdf#page=8)

**Lean.** `cashless_reimbursement_and_hit_and_run_refund_follow_different_triggers_and_accounts` assumes later identification and compares a case with an award with a case without one.

### 34. The March amendment removed the old cashless offset from hit-and-run sanctions

Original paragraph 22(2) deducted the hospital claim from fixed hit-and-run compensation and could eliminate the payment entirely. The final 2026 amendment omits that subparagraph and its provisos. Section 164B(5) still separately provides for deduction of treatment paid from the Fund once the person's insurance claim becomes payable. A single offset across the two routes would keep a deleted deduction or lose a surviving one. [Original paragraph 22(2)](https://egazette.gov.in/WriteReadData/2022/233756.pdf#page=13) · [March omission](https://egazette.gov.in/WriteReadData/2026/270658.pdf#page=10) · [Motor Vehicles Act, section 164B(5)](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=94)

**Lean.** `the_removed_hit_and_run_offset_is_distinct_from_the_remaining_insurance_deduction` uses illustrative amounts to compare the original sanction formula, its removal and the separately triggered insurance deduction.

## PM-RAHAT cashless treatment

### 35. The first-hospitalisation gate and the treatment window use different clocks

The 2025 scheme provides up to seven days of cashless treatment from the accident date. Its Guidelines exclude first hospitalisation after twenty-four hours from the accident time. Delayed admission can fail the eligibility gate even when the seven-day treatment window still has time left. [Scheme, paragraph 3](https://egazette.gov.in/WriteReadData/2025/262912.pdf#page=6) · [Guidelines, paragraph 2.4](https://egazette.gov.in/WriteReadData/2025/263647.pdf#page=32)

**Lean.** `the_twenty_four_hour_admission_gate_is_independent_of_the_seven_day_window` compares two first-admission times inside the same modeled treatment window.

### 36. PM-RAHAT's public name and the underlying scheme have different Gazette dates

The underlying scheme commenced from 5 May 2025. S.O. 952(E) changed its title in February 2026 and commenced on publication. The ministry identifies 13 February 2026 as the launch date, while the Gazette amendment was published on 23 February. Date-sensitive indexes need to preserve both the continued scheme and the new title. [Original scheme](https://egazette.gov.in/WriteReadData/2025/262912.pdf#page=5) · [Amending Gazette](https://egazette.gov.in/WriteReadData/2026/270414.pdf#page=2) · [Ministry implementation statement](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2238637)

**Lean.** `the_scheme_can_be_in_force_before_its_pm_rahat_title_takes_effect` assumes the stated dates and checks the status of the scheme and published title at each transition.

### 37. Full treatment and stabilisation-only eligibility depend on designation

Paragraph 3 grants the designated-hospital treatment route. Paragraph 3(3) limits treatment at other hospitals under the scheme to stabilisation. The Guidelines specify a registration route for non-designated hospitals to provide that stabilisation. Nationwide eligibility and hospital designation are separate conditions. [Scheme, paragraph 3](https://egazette.gov.in/WriteReadData/2025/262912.pdf#page=6) · [Guidelines, paragraph 3](https://egazette.gov.in/WriteReadData/2025/263647.pdf#page=32)

**Lean.** `a_non_designated_registered_hospital_has_the_stabilisation_route` fixes eligibility and compares claims for full treatment or for stabilisation under the two hospital statuses.

### 38. Immediate treatment and pre-authorisation proceed on separate tracks

Paragraph 7 requires designated hospitals to start treatment immediately on arrival. The Guidelines instruct hospitals to seek pre-authorisation alongside initiation and expressly require treatment to start regardless of the request. Waiting for portal authorisation before starting care imposes a gate on an independently specified duty. [Scheme, paragraph 7](https://egazette.gov.in/WriteReadData/2025/262912.pdf#page=6) · [Guidelines, paragraphs 7.2–7.3](https://egazette.gov.in/WriteReadData/2025/263647.pdf#page=36)

**Lean.** `awaiting_pre_authorisation_does_not_block_the_immediate_treatment_duty` assumes an eligible victim at a designated hospital and compares pending and granted pre-authorisation.

### 39. The interdistrict routing function has a three-hour and one-hop limit

The Guidelines allow a police district to forward a TMS request that belongs elsewhere within three hours of receipt. After that period transfer is deactivated. A further transfer to a third district is unavailable. A misrouted record can therefore require action outside the same transfer function. [Guidelines, paragraph 6.4](https://egazette.gov.in/WriteReadData/2025/263647.pdf#page=35)

**Lean.** `a_timely_first_police_transfer_does_not_allow_a_second_transfer` checks a timely first transfer, a late first transfer and a second attempted transfer.

### 40. The general twenty-four-hour discharge language omits the life-threatening extension

Paragraphs 6.7 and 6.8 allow a flagged life-threatening case to access all packages before a police response and continue the timeout for another twenty-four hours. Paragraph 7.9 states deemed discharge for lack of confirmation within twenty-four hours without repeating that qualification. Paragraph 7.7 expressly accounts for the extension. Implementing paragraph 7.9 alone can cut off a case eligible for the longer window. [Guidelines, paragraphs 6.7–6.8 and 7.7–7.9](https://egazette.gov.in/WriteReadData/2025/263647.pdf#page=36) · [Paragraph 7.9](https://egazette.gov.in/WriteReadData/2025/263647.pdf#page=37)

**Lean.** `a_flat_twenty_four_hour_timeout_excludes_a_flagged_case_too_early` assumes police silence and compares the unqualified timeout with the specific extension at hour 36.

### 41. Voluntary early discharge and police timeout allocate stabilisation costs differently

Paragraph 8.3 assigns stabilisation costs to a victim who opts to leave before a police response. Paragraph 9.5 provides for scheme payment to the hospital for stabilisation when police silence causes the portal to time out. The classification of discharge can change who bears the same type of cost. [Guidelines, paragraphs 8.3 and 9.5](https://egazette.gov.in/WriteReadData/2025/263647.pdf#page=38)

**Lean.** `voluntary_departure_and_police_timeout_charge_different_payers_for_stabilisation` holds treatment and police silence fixed and varies the departure event.

### 42. A hospital transfer carries the same remaining coverage

Guidelines paragraph 7.11 applies the ₹1.5 lakh and seven-day limits cumulatively across all treating hospitals. Paragraph 8.1 ends coverage when either limit is reached. A new treatment record at the receiving hospital does not restore the budget or restart the accident-date period. [Guidelines, paragraphs 7.11 and 8.1](https://egazette.gov.in/WriteReadData/2025/263647.pdf#page=37)

**Lean.** `a_hospital_transfer_preserves_the_remaining_amount_and_accident_date_window` assumes spending at a first hospital and checks remaining payment and expiry for treatment at a second.

### 43. The State Health Agency for an interstate hospital claim follows the hospital

Guidelines paragraph 9.2 sends the payment claim to the agency for the State or Union Territory in which the treating hospital is located. That agency can seek information from the accident district. Routing by the location of the accident would send this payment claim to a different decision maker. [Guidelines, paragraph 9.2](https://egazette.gov.in/WriteReadData/2025/263647.pdf#page=38)

**Lean.** `the_interstate_hospital_payment_claim_goes_to_the_treating_states_agency` assumes the accident and hospital are in distinct jurisdictions and checks the designated payment recipient.

## Circulated section 164A interim-relief procedure

### 44. The October order required Gazette publication and further instructions on uninsured vehicles

The Union told the Court that it had circulated an interim scheme under section 164A. The Court reproduced its insurer-based procedure, sought instructions about uninsured vehicles, and directed publicity and Gazette publication. It also asked for a plan to make the scheme operational. The cited operative record establishes those directions as of 16 October, with availability of a later operative text a separate verification question. [Delhi circulation copy](https://tiharprisons.delhi.gov.in/sites/default/files/Tiharprisons/circulars-orders/order_compensation_of_victims.pdf) · [Supreme Court order, paragraphs 5–11](https://medicaldialogues.in/pdf_upload/2026/11/13/2026-10-16-order-rajaseekaran-v-union-of-india-interim-relief-scheme-483405.pdf#page=13)

**Lean.** `the_october_interim_relief_order_requires_publication_and_leaves_uninsured_coverage_open` checks the recorded circulation and directions separately from evidence of publication and a ruling about uninsured coverage.

### 45. The reproduced interim scheme starts the insurer's response clock at DAR upload

Clause 6.4 uses ninety days from accident for the police upload. Clause 6.5 bases the insurer's thirty-day period on upload and requires a reasoned response. Interest is specified when an insurer misses that response deadline and subsequently accepts liability. Clause 6.6 gives a separate thirty days from acceptance for payment before the Tribunal. These are predicates from the version placed before the Court. [Supreme Court order, reproduced clauses 6.4–6.6](https://medicaldialogues.in/pdf_upload/2026/11/13/2026-10-16-order-rajaseekaran-v-union-of-india-interim-relief-scheme-483405.pdf#page=11)

**Lean.** `interim_response_and_payment_have_separate_starts_and_late_acceptance_can_trigger_interest` uses illustrative upload and first-response dates and checks a late first response that accepts liability and a late one that rejects it.

### 46. Interim relief has distinct lapse, deduction and recovery paths

The reproduced clause 6 states that a qualifying settlement or section 164 disbursement lapses a pending interim application. Amounts already paid are deducted when the applicable settlement or final award follows. An adverse award instead permits recovery of paid interim relief by an order in favour of the insurer. The model concerns that circulated text and its separate outcomes. [Supreme Court order, reproduced clauses 6.7–6.10](https://medicaldialogues.in/pdf_upload/2026/11/13/2026-10-16-order-rajaseekaran-v-union-of-india-interim-relief-scheme-483405.pdf#page=12)

**Lean.** `the_interim_scheme_uses_different_outcomes_for_pending_and_paid_claims` assumes the stated outcome and amount already paid and compares lapse, reduction of a later award, and the recoverable amount.

## Reproduction and coverage

The nationwide screen reads 96,813 pinned document records to locate related provisions. The focused checks use 26 sources, including the enacted changes, issued rules, selected orders, the reported judgment text and the Delhi rulebook. The litigation claims are dated to the cited orders. The later docket entries found for the interim-relief litigation were index entries and are insufficient to establish the contents of a later order or current publication.

Download the documents in [sources.csv](data/motor-accident-compensation/sources.csv). Extract each PDF beside its original with physical-page delimiters `--- PDF N ---` starting at one. Layout checks use the rendered pages, including the Hindi and English copy lists and the scanned Form I heading. The scanner checks text anchors and numbered units and inventories relevant corpus references.

```sh
python vulnerabilities/tools/scan_motor_accident_compensation.py \
  /path/to/india-corpus /path/to/sources \
  vulnerabilities/data/motor-accident-compensation /path/to/results
```

[Source checks](data/motor-accident-compensation/checked-anchors.csv) · [Numbered units](data/motor-accident-compensation/numbered-units.csv) · [Layout evidence](data/motor-accident-compensation/manual-evidence.csv) · [Corpus coverage](data/motor-accident-compensation/corpus-coverage.csv) · [Corpus hits](data/motor-accident-compensation/corpus-mentions.csv)
