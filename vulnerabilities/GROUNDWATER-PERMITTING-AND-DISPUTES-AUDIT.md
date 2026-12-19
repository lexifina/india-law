# Groundwater permitting and charge disputes

This pass traces the central 2020 groundwater guidelines and their 2023 amendments, the November 2026 Ground Water Charges (Dispute Resolution) Scheme, and selected State instruments. It applies Global Law's tests for stale cross-references, commencement and scope, competing deadlines, threshold values, and split permissions or remedies. The nationwide text screen points to records for review. The findings below use enacted Gazettes and other identified public records. [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Source manifest](data/groundwater-permitting-and-disputes/sources.csv)

Each Lean entry states the source premises and any assumed dates, amounts or conditions. The module checks their consequences. [Lean proofs](lean/IndiaGroundwaterPermittingAndDisputes.lean)

## Ground Water Charges (Dispute Resolution) Scheme, 2026

### 1. The printed issue date and electronic publication date differ

S.O. 6179(E) bears 12 November 2026 in the masthead and notification. The electronic Gazette identifier carries 17 November 2026, which the indexed record displays as the publication date. The commencement clause measures one year from publication in the Official Gazette. Using the printed issue date automatically as the filing-window anchor can move the deadline by five days. [Gazette, masthead and commencement](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=1) · [Commencement clause](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=11) · [Indexed issue and publication dates](https://www.gazettetracker.com/g/CG-DL-E-17112026-277990)

**Lean.** `the_two_gazette_date_stamps_can_put_a_filing_on_different_sides_of_one_year` takes the two source dates and compares their ordinary anniversaries with an assumed filing on 15 November 2027. It does not choose the controlling publication date or determine treatment of the anniversary day.

### 2. The last date for intake and disposition of a timely application are distinct

Paragraph 3.2 closes the scheme after one year but expressly preserves conditional eligibility for applications received up to the last date. Elapsed time spent processing a timely application is a different fact from when it was received. The application still has to meet the scheme conditions. [2026 Scheme, paragraph 3.2](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=13)

**Lean.** `receipt_by_the_last_day_can_preserve_conditional_eligibility_after_intake_closes` uses a model intake end at day 365. It compares timely and later receipts, and checks the separate fulfillment condition.

### 3. The one-time scheme covers the listed central jurisdictions

The November annex lists 19 States and Union Territories where the Central Ground Water Authority (CGWA) administers the scheme. The March 2026 parliamentary answer separately records that authorities of other States and territories regulate withdrawal in their own jurisdictions. Using the broad coverage of the groundwater guidelines to infer scheme coverage in Haryana or Uttar Pradesh would put those projects in the wrong process. [2026 Scheme, paragraphs 1.8 and 3.1 and annexure](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=12) · [Territorial list](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=17) · [Rajya Sabha answer, 9 March 2026, part (b)](https://sansad.in/getFile/annex/270/AS176_qWekw4.pdf?source=pqars#page=2)

**Lean.** `the_territorial_annex_has_nineteen_entries_and_does_not_include_haryana_or_uttar_pradesh` checks the transcribed list, its cardinality and selected membership cases. The result is about the November annex.

### 4. A pending Supreme Court challenge does not erase the specified adjudication exclusion

Paragraph 4 excludes Environmental Compensation cases already finally adjudicated and expressly includes compensation imposed by the National Green Tribunal in matters presently challenged in the Supreme Court. A record that checks only whether an appeal is pending can miss the specific exclusion. [2026 Scheme, paragraph 4](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=13)

**Lean.** `the_exclusion_includes_the_specified_tribunal_compensation_under_supreme_court_challenge` assumes the case falls within one of the stated categories and checks each category separately. It makes no finding about a named appeal.

### 5. The pending-litigation route requires an undertaking at application

Paragraph 5.1 addresses pending proceedings concerning the amount of Environmental Compensation for the period to be settled. It requires the undertaking with the application. Withdrawal or disposal comes after acceptance and fulfillment of the conditions. An undertaking to withdraw later is a document the committee considers at intake, distinct from the court record the applicant submits later. [2026 Scheme, paragraphs 5.1–5.2](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=13)

**Lean.** `the_pending_quantum_dispute_route_requires_the_undertaking_with_the_application` tests whether the filing is ready for this route when the underlying dispute qualifies. It stipulates the required undertaking as a separate input.

### 6. Payment produces a provisional order for a contested case

Under paragraphs 5.4–5.5, receipt of payment is followed by a provisional order when the pending-litigation process applies. Final discharge for the covered period and category follows satisfactory documentary proof of withdrawal or disposal within the stipulated period. A paid receipt and provisional order are incomplete evidence of final discharge. [2026 Scheme, paragraphs 5.3–5.5](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=13)

**Lean.** `payment_and_a_provisional_order_leave_the_litigation_proof_outstanding` takes payment, a provisional order and satisfactory proof as independent inputs. It checks the missing-proof case against the complete one.

### 7. Revival of the original liability carries a credit for earlier payments

Paragraph 5.6 provides automatic rescission of provisional settlement in the specified failure or re-agitation cases. The original liability revives, and amounts already paid under the scheme are applied to that liability. Recording the full amount as owing without the payment credit would overstate the balance. [2026 Scheme, paragraph 5.6](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=13)

**Lean.** `payments_are_credited_against_the_revived_original_liability` stipulates that rescission has already occurred. It compares the remaining balance with and without a prior payment against the same original amount.

### 8. The withdrawal undertaking has a defined period and category

Paragraph 6 confines the undertaking and withdrawal to the particular period and category of liability settled. It preserves remedies for unrelated or future grievances. A record that marks the applicant as barred from bringing any further claim applies the undertaking beyond its stated scope. [2026 Scheme, paragraph 6](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=13)

**Lean.** `the_scheme_withdrawal_is_limited_to_the_settled_period_and_category` compares matters where both identifiers match with matters where either one differs.

### 9. An earlier rejection does not settle eligibility under the new process

Paragraph 7 expressly covers certain projects whose applications were previously rejected, together with certain applications already pending. The scheme still requires fulfillment of the basic eligibility criteria under the groundwater guidelines. An earlier refusal can neither decide an application under the scheme on its own nor establish entitlement to a groundwater permit. [2026 Scheme, paragraph 7(i), (iii)–(vi)](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=14)

**Lean.** `an_earlier_rejection_can_be_reconsidered_but_the_substantive_conditions_still_apply` stipulates an earlier rejection and compares cases where the substantive conditions are met or unmet.

### 10. A pending CGWA representation moves into the scheme disposition process

Paragraph 8.4 asks the Scheme Implementation Committee (SIC) to consider and dispose of a covered pending revision claim under the scheme. Paragraph 9(iii)–(iv) provides for deemed withdrawal or supersession of the earlier representation as a separate request. The committee's disposition record and the status of the original representation therefore answer different questions. [2026 Scheme, paragraphs 8.4 and 9(iii)–(iv)](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=16) · [Supersession of an earlier representation](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=17)

**Lean.** `the_scheme_disposes_a_covered_representation_through_its_own_process` assumes a scheme application and an existing agency representation. It checks supersession as a separate request and inclusion in the same-project scheme process.

### 11. The scheme uses two separate minimum amounts

The scheme uses the higher of calculated Environmental Compensation and the applicable guideline minimum as the base for relief. After applying relief, it compares that amount with actual groundwater charges and requires the higher amount. A calculation that applies one floor at the end can produce a different payable result. [2026 Scheme, paragraph 7(viii)–(x)](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=14) · [Payment floor](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=16)

**Lean.** `the_scheme_applies_separate_floors_before_and_after_calculating_relief` uses assumed amounts of 80 assessed, 100 minimum and 50 percent relief. It compares groundwater charges of 60 and 45 against the discounted amount.

### 12. Violation type independently determines the rebate matrix

The published matrices distinguish operation without a permit, late renewal and excess extraction. At 500 units per day in the over-exploited row, the corresponding relief entries are 50, 60 and 65 percent. A record keyed only to consumption and assessment category can use the wrong matrix. [2026 Scheme, matrices 1–3](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=14) · [Group 2 and Group 3 tables](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=15) · [Remaining Group 3 rows](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=16)

**Lean.** `identical_consumption_and_category_can_give_three_different_relief_rates` fixes the consumed amount and assessment category. It verifies the three entries for a hypothetical comparison of different violations.

### 13. The exact consumption breakpoints enter the higher bands

The matrices place exact daily volumes of 200, 1,000 and 5,000 in the bands beginning at those numbers. Misreading the upper limits as inclusive can apply the wrong cell. [2026 Scheme, matrix headings](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=14)

**Lean.** `the_exact_consumption_breakpoints_enter_the_higher_columns` checks the three thresholds and their immediate lower integer neighbours. It assumes the correct daily consumption input has already been established.

### 14. Group 3's violation quantity and the table's consumption input need care

The Group 3 title concerns excess extraction beyond the permit, but the column heading is water consumption. The example gives a project's withdrawal and its Environmental Compensation without stating a separate permitted quantity. An implementation that uses only excess as the column input can select a different rate from one that uses aggregate consumption. The text reviewed here supplies the heading and example and leaves any further administrative specification to its own source. [2026 Scheme, Group 3 heading and example](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=15) · [Group 3 example](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=16)

**Lean.** `using_excess_alone_can_select_a_different_group_three_column_from_total_consumption` assumes consumption of 1,100 and an excess component of 100 in an over-exploited unit. It checks the stated rates under both readings without deciding the legally applicable input.

### 15. The deficiency and payment periods start on different events

The deficiency period starts on issuance of the memo under paragraph 9(ii). The payment period starts on communication of the charges under paragraph 7(xi). Both periods are 60 days. A workflow that uses the same notice date for both can misstate eligibility or reject a timely action. [2026 Scheme, paragraphs 7(xi) and 9(ii)](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=16) · [Deficiency rule](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=17)

**Lean.** `the_memo_issue_date_and_the_communication_date_produce_separate_sixty_day_clocks` compares day 62 against hypothetical start days zero and five. It proves the dates produce different timeliness results.

### 16. The missed-payment bar and portal grievance process have distinct scope

Paragraph 7(xi) bars a representation about failure to pay within the 60-day period. Paragraphs 8.2–8.3 describe the SIC's grievance role and require reasoned orders. Paragraph 9(vi) expressly contemplates portal issues and other scheme grievances, with an opportunity to be heard. A system that applies the late-payment bar to all grievances would erase a separate procedure. [2026 Scheme, paragraphs 7(xi) and 8.2–8.3](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=16) · [Paragraph 9(vi)](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=17)

**Lean.** `the_late_payment_representation_bar_does_not_erase_the_portal_grievance_route` stipulates a portal grievance and checks the ordinary route for the covered and uncovered late-payment case. It models the internal procedure and leaves other statutory remedies to their own sources.

### 17. After closure the stated starting date depends on the project

Paragraph 7(ii) says that after closure Environmental Compensation under the extant guidelines applies from 24 September 2020 or the date the project commenced, whichever is later. A single nationwide date would pull later projects into an earlier period. This clause describes the start-date rule, subject to the applicable liability prerequisites. [2026 Scheme, paragraph 7(ii)](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=14)

**Lean.** `the_scheme_uses_the_later_of_the_2020_guidelines_date_and_project_commencement` tests an assumed project commencement before the guidelines and another after them. It calculates no assessment for either project.

## Central extraction and permit guidelines

### 18. State administration and the national guidelines are separate questions

The 2020 notification assigns direct regulation to CGWA where a State or territory is not regulating extraction. It also states that the national guidelines prevail over inconsistent State guidelines and allows more stringent State provisions to operate in addition, subject to the stated review arrangement for suggested conditions. Choosing the issuer does not alone answer which provisions apply. [2020 Guidelines, introduction](https://goawrd.gov.in/sites/default/files/CGWA%20GW%20Extraction%20Notification%2024-09-2020.pdf#page=34) · [Rajya Sabha answer, part (b)](https://sansad.in/getFile/annex/270/AS176_qWekw4.pdf?source=pqars#page=2)

**Lean.** `the_guidelines_distinguish_inconsistent_state_rules_from_more_stringent_state_conditions` checks the stated treatment of a more stringent State provision and a different inconsistent provision. It concerns the wording of the notification and assumes the other legal requirements for the applicable State condition are satisfied.

### 19. The 2023 domestic-use exemptions use different thresholds and conditions

The amendment adds an exemption for industrial, mining and infrastructure projects drawing water solely for drinking or domestic purposes up to five cubic metres per day. The separate apartment and group housing exemption for drinking or domestic use goes up to 20 cubic metres per day and is subject to paragraph 2.0. An apartment or group housing society drawing groundwater for a swimming pool must seek a permit, and digital metering applies to the class described in that paragraph. [2023 Amendment, clauses 2–3](https://egazette.gov.in/WriteReadData/2023/244758.pdf#page=9)

**Lean.** `the_two_domestic_exemptions_retain_their_distinct_purpose_and_pool_conditions` tests the exact stated volumes and changes the use or pool condition. Other housing conditions, where relevant, are held satisfied.

### 20. The zero-charge band can still require a permit

The substituted Table 5.1 gives an ordinary zero-charge band through 25 cubic metres per day for drinking and domestic use. This exceeds the 20-cubic-metre housing exemption threshold. Government and authorised suppliers and Government infrastructure have a separate flat charge provision in the same table. A zero amount from the ordinary tariff schedule does not determine the permit requirement. [2023 Amendment, clause 2 and Table 5.1](https://egazette.gov.in/WriteReadData/2023/244758.pdf#page=9) · [Substituted tariff table](https://egazette.gov.in/WriteReadData/2023/244758.pdf#page=12)

**Lean.** `the_table_five_one_no_charge_band_can_include_a_project_that_still_requires_a_permit` assumes an ordinary residential project at 25 cubic metres per day with no other exemption. It checks the tariff band and the volume-based exemption separately.

### 21. The audit frequency changed while a separate submission deadline applies

The original industrial provision required an annual water audit for abstraction above 100 cubic metres per day. The 2023 amendment changes that to biennial and keeps the submission deadline at three months from completion. It also provides for possible follow-up at one year and a separate reduction obligation. A schedule keyed only to the audit frequency can miss the reporting deadline. [2020 Guidelines, paragraph 4.1(iii)](https://goawrd.gov.in/sites/default/files/CGWA%20GW%20Extraction%20Notification%2024-09-2020.pdf#page=36) · [2023 Amendment, clause 5(i)](https://egazette.gov.in/WriteReadData/2023/244758.pdf#page=10)

**Lean.** `the_2023_amendment_separates_the_biennial_audit_from_the_three_month_submission_deadline` checks the change in the audit interval and that both versions use the same three-month submission period. It assumes the abstraction exceeds the specified threshold.

### 22. The 2023 groundwater-level monitoring trigger depends on aquifer type and area

For ordinary industrial and infrastructure projects outside designated industrial areas, the amended provisions use thresholds above 100 cubic metres per day in hard rock and above 500 in alluvium. The Central Ground Water Board has the need-based monitoring role within designated industrial areas. The amended Table 14.1 should be read with that text and the separate mining rule. [2023 Amendment, clause 5(ii)](https://egazette.gov.in/WriteReadData/2023/244758.pdf#page=10) · [Amended paragraph 14 and Table 14.1](https://egazette.gov.in/WriteReadData/2023/244758.pdf#page=13)

**Lean.** `the_project_monitoring_trigger_depends_on_area_status_and_aquifer_type` compares two assumed aquifers and inside or outside status for the designated industrial area. It checks the applicant-side trigger in this part of the text.

### 23. The industrial impact study has a distinct set of volume thresholds

The amended paragraph 4.1(f) uses above 100 cubic metres per day in over-exploited, critical and semi-critical assessment units. In safe units it uses above 500 for non-alluvium and above 2,000 for alluvium, with a specified modelling area. Applying the observation-well threshold to an impact-study review can select a different set of projects. [2023 Amendment, clause 5(vi)](https://egazette.gov.in/WriteReadData/2023/244758.pdf#page=11)

**Lean.** `the_impact_study_threshold_changes_with_assessment_status_and_alluvium` compares those listed contexts and checks the exact alluvium limit for a safe unit. It assumes paragraph 4.1(f) is the applicable requirement.

### 24. The wetland proximity rule requires both a proposal and prior local consent

The 2023 substitution preserves the 500-metre screen from the periphery of demarcated wetland areas. It calls for a detailed proposal about effects on the wetland and prior consent or approval from the appropriate wetland, State or local authority before applying to CGWA. The proximity measure is a separate groundwater procedure alongside the wetland notification framework. [2023 Amendment, clause 11](https://egazette.gov.in/WriteReadData/2023/244758.pdf#page=12)

**Lean.** `the_wetland_proximity_proposal_does_not_supply_the_prior_local_consent` assumes the project triggers the proximity screen. It checks whether submitting the detailed proposal satisfies the modeled review when prior consent is absent.

### 25. The ownership-change filing runs from possession and the amendment refers to the premises

The original paragraph 9(ix) referred to the new owner of the industry. The 2023 substitution refers to the new owner of the premises and retains the requirement to apply with documentary proof within 60 days of taking possession. Entering the sale agreement date or limiting the workflow to an entity labelled industry can misstate the amended condition. [2020 Guidelines, paragraph 9(ix)](https://goawrd.gov.in/sites/default/files/CGWA%20GW%20Extraction%20Notification%2024-09-2020.pdf#page=43) · [2023 Amendment, clause 12(iv)](https://egazette.gov.in/WriteReadData/2023/244758.pdf#page=13)

**Lean.** `the_noc_ownership_change_clock_uses_possession_and_a_sixty_day_period` assumes a transfer within this clause. It checks the exact elapsed-day boundary and a case without transfer of possession.

### 26. The 2023 substitutions repair two printed cross-references in the permit conditions

Original paragraph 9(iv) pointed to section 6 for abstraction and restoration charges, while the rates are in section 5. Original paragraph 9(v) pointed to section 15 for observation wells, while the monitoring provision is section 14. The 2023 amendment prints the correct targets. Reading the old permit conditions literally can lead to the tanker or compensation provisions. [2020 Guidelines, sections 5, 6 and 9](https://goawrd.gov.in/sites/default/files/CGWA%20GW%20Extraction%20Notification%2024-09-2020.pdf#page=39) · [Original general conditions](https://goawrd.gov.in/sites/default/files/CGWA%20GW%20Extraction%20Notification%2024-09-2020.pdf#page=43) · [2023 Amendment, clauses 12(ii)–(iii)](https://egazette.gov.in/WriteReadData/2023/244758.pdf#page=12)

**Lean.** `the_2023_substitutions_correct_the_two_original_noc_cross_references` compares the original printed numbers with the amended targets and checks both target numbers.

### 27. Deemed extension during processing depends on timely renewal filing

Paragraph 11 calls for renewal at least 90 days before expiry. It deems extension where the application was submitted in time and the authority could not process it in time. The same paragraph separately addresses Environmental Compensation where an applicant fails to apply within three months after expiry. That latter clause does not provide the missing conditions for a deemed extension. [2020 Guidelines, paragraph 11(i), (vi)–(vii)](https://goawrd.gov.in/sites/default/files/CGWA%20GW%20Extraction%20Notification%2024-09-2020.pdf#page=44)

**Lean.** `a_short_notice_renewal_filing_does_not_supply_the_timely_extension_condition` tests applications at 90 and 89 days before expiry while the authority is unable to process on time. It also checks the independent authority-delay condition.

### 28. Reclassification can change the terms at renewal

Paragraph 11(iv) provides for renewal on conditions applicable to the new assessment category. The renewal table gives industries in the safe, semi-critical and critical categories three years and gives users in over-exploited areas two years. Reusing the duration from an earlier industry permit can carry a stale classification into renewal. [2020 Guidelines, paragraph 11(iv)–(v)](https://goawrd.gov.in/sites/default/files/CGWA%20GW%20Extraction%20Notification%2024-09-2020.pdf#page=44)

**Lean.** `an_industrial_renewal_uses_the_new_assessment_category` assumes a covered industrial renewal and compares the two listed durations under the two assumed categories. It does not determine an area's classification.

### 29. A construction extension is different from periodic renewal

Paragraph 12 deals with a holder that could not construct a well within permit validity for genuine reasons. It calls for supporting documents, applies fresh-grant conditions and caps the extension at two years with no further extension. Using the periodic renewal schedule for this case bypasses the separate extension conditions. [2020 Guidelines, paragraphs 11–12](https://goawrd.gov.in/sites/default/files/CGWA%20GW%20Extraction%20Notification%2024-09-2020.pdf#page=44)

**Lean.** `the_unbuilt_well_extension_is_limited_to_two_years_and_one_grant` assumes the validity-extension procedure applies and the required justification is present. It tests the two-year cap and the prohibition on another extension.

### 30. The over-exploited-unit MSME exception excludes new packaged-water industries

The general industrial rule in paragraph 4.1 allows consideration of new micro, small and medium enterprises in over-exploited units, then expressly excludes new packaged-water industries even when they fall within those enterprise classes. The summary of the MSME exception in the March 2026 parliamentary answer does not reproduce that qualification. Reading the category from the summary alone can miss the specific prohibition. [2020 Guidelines, paragraph 4.1](https://goawrd.gov.in/sites/default/files/CGWA%20GW%20Extraction%20Notification%2024-09-2020.pdf#page=36) · [Rajya Sabha answer, part (d)](https://sansad.in/getFile/annex/270/AS176_qWekw4.pdf?source=pqars#page=3)

**Lean.** `a_new_packaged_water_industry_remains_outside_the_over_exploited_msme_exception` assumes a new industry drawing for industrial use in an over-exploited unit. It checks the effect of the packaged-water exclusion within the MSME category.

## State laws, permits and legislative status

### 31. Uttar Pradesh changed both the period and anchor for legacy registration

The October 2020 First Amendment substituted Rule 6(2) for existing commercial, industrial, infrastructure or bulk users holding a valid earlier CGWA or State permit. The printed original column used ninety days from commencement of the Act. The replacement uses one year from commencement of the Rules. A timetable built from the earlier column reaches a different result. [Uttar Pradesh First Amendment Rules, Rule 3](https://upgwdonline.in/images/FirstAmendmentRules06Oct2020_En.pdf#page=4)

**Lean.** `the_up_legacy_registration_amendment_changes_both_the_period_and_the_anchor` checks the two stated durations and the changed anchor. It applies to the specified legacy filing category and establishes no individual's current status.

### 32. Uttar Pradesh's 30-day deeming text follows the fresh application route

Rule 15(1) concerns a fresh Rule 13 filing and identifies its grant and refusal forms. Rule 15(2) attaches deeming to the application received above. Rule 15(4) separately sends a Rule 14 renewal application for technical comments and uses a different form. A portal record identifying only an undecided application and its age omits the procedure type. [Uttar Pradesh Rules, Rules 13–15](https://faolex.fao.org/docs/pdf/IND216203.pdf#page=8) · [Renewal route, Rule 15(4)](https://faolex.fao.org/docs/pdf/IND216203.pdf#page=9)

**Lean.** `the_up_fresh_application_deeming_clause_does_not_describe_the_renewal_review` compares hypothetical fresh and renewal filings left undecided for 31 days. It concerns the scope of the printed deeming provision and leaves eligibility conditions in place.

### 33. Uttar Pradesh lengthened two different pollution-control deadlines

The First Amendment's Rule 24 substitution changes the period for covered polluting users to install treatment plants from one year to two years. It separately changes the time for district physical verification of industries from two months to a year. Completion of district verification is independent of the operator's installation obligation. [Uttar Pradesh First Amendment Rules, amendment to Rule 24](https://upgwdonline.in/images/FirstAmendmentRules06Oct2020_En.pdf#page=5)

**Lean.** `the_up_first_amendment_lengthens_treatment_and_inspection_on_different_clocks` compares both original and replaced periods. It tests their ordering from the common commencement event named in the rule.

### 34. Haryana's late-fee relief preserves groundwater permit requirements

Haryana's public notice grants relaxation in late fees until 30 November 2026 and states that late fees apply from 1 December in accordance with prevailing directions. It separately directs users outside exempt categories to obtain permission. Recording the fee relief as authorisation would omit the applicable State requirement. [Haryana Water Resources Authority public notice](https://hwra.org.in/Content/Images/Public%20Notice%20Extension%20Relaxation%20in%20late%20fee%20till%2030.11.2026.pdf)

**Lean.** `the_haryana_late_fee_window_does_not_remove_the_groundwater_permission_requirement` checks the printed transition between 30 November and 1 December and the separate condition for a non-exempt user. Any later extension would require its own notice.

### 35. Haryana's tariff appeal still cites a subsection removed by a later amendment

The April 2022 amendment inserted section 18B(1), providing an appeal from a tariff decided under section 18(1). The August 2022 Second Amendment substituted an unnumbered section 18 without amending section 18B. The Authority's consolidated web copy displays the earlier numbered section 18. The underlying appeal wording and current tariff provision should be read from the successive Gazettes. [April 2022 Amendment, sections 3–4](https://hwra.org.in/Content/Images/The%20Haryana%20Water%20Resources%20%28Conservation%2C%20Regulation%20and%20Management%29%20Authority%20%28Amendment%29%2C%20Act%202022.pdf#page=1) · [August 2022 Second Amendment, section 2](https://avantiscdnprodstorage.blob.core.windows.net/legalupdatedocs/23053/Haryana_Water_Resources_Conservation_Regulation_and_Management_Authority_Second_Amendment_Act_2022_AUG262022.pdf#page=2) · [Authority's consolidated copy](https://hwra.org.in/Content/Images/The%20Haryana%20Water%20Resources%20%28Conservation%2C%20Regulation%20and%20Management%29%20Authority%2C%20Act%202020%20as%20Amendment%20Uptodate.pdf#page=8)

**Lean.** `the_haryana_tariff_appeal_still_points_to_the_subsection_removed_in_august_2022` compares the literal appeal reference with the April and August forms of section 18. It verifies the reference mismatch and leaves interpretation of the surviving appeal to the applicable legal authority.

### 36. Rajasthan's Act calls for commencement and establishment notices

The Rajasthan Act bears 2024 in its title and was published as Act 20 of 2025. Section 1(3) calls for an appointed commencement date. Section 3(1) separately calls for establishment of the Authority from a date specified by Gazette notification. The November 2026 central scheme still lists Rajasthan. The published Act alone cannot establish the transition of the permitting function. [Rajasthan Act, sections 1 and 3](https://prsindia.org/files/bills_acts/acts_states/rajasthan/2025/Act20of2025RJ.pdf#page=15) · [Authority establishment](https://prsindia.org/files/bills_acts/acts_states/rajasthan/2025/Act20of2025RJ.pdf#page=16) · [2026 Scheme annex](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=17)

**Lean.** `the_rajasthan_act_requires_distinct_commencement_and_authority_establishment_evidence` checks both legal inputs and the result when either is missing. Separate requirements may be evidenced by the same Gazette if it validly addresses both.

### 37. Rajasthan's override clause names inconsistent State law

Section 32(1) addresses inconsistency with another State law. Section 32(2) provides that the Act operates in addition to other law. Any claimed displacement of the central groundwater regime therefore needs its own basis. Reading the first clause as applying to all laws would exceed its wording. [Rajasthan Act, section 32](https://prsindia.org/files/bills_acts/acts_states/rajasthan/2025/Act20of2025RJ.pdf#page=26)

**Lean.** `the_rajasthan_override_clause_is_addressed_to_inconsistent_state_law` holds inconsistency fixed and compares State and other law under the literal override clause. It determines no constitutional priority question.

### 38. Bihar's December Gazette publishes a bill, while the November scheme annex names Bihar

The 2 December Bihar Extraordinary Gazette prints the Groundwater (Management and Regulation) Bill and identifies its introduction on 1 December. The Assembly proceedings record passage in that House on 2 December. The earlier central scheme names Bihar in its list of covered jurisdictions. The Gazette publication of the bill does not by itself supply evidence of assent, operative commencement or transfer of the regulatory function. [Bihar Extraordinary Gazette, 2 December 2026](https://egazette.servantsofknowledge.in/details/in.gov.bih.gazette.2026-12-02.1492/pdf/) · [Assembly proceedings](https://vidhansabha.bihar.gov.in/pdf/proceeding/18th%20Assembly/18th_4th/02.12.2026.pdf#page=74) · [2026 Scheme annex](https://egazette.gov.in/WriteReadData/2026/277990.pdf#page=17)

**Lean.** `publication_of_the_bihar_bill_does_not_itself_displace_the_scheme_annex` records the two publication facts and checks the case with no operative State Act or regulatory transfer shown. It does not decide the status of any later instrument.

### 39. Haryana's ordinary permission route has a canal exception and an interim issuer

Section 16 assigns ordinary water-use permissions to the Authority and excludes permissions granted under the Haryana Canal and Drainage Act. The proviso assigns an interim role to the Administrative Secretary after the section 3 notification and until constitution of the Authority. A record of the application category and legal phase matters to which issuer is competent. [Haryana Act, section 16](https://hwra.org.in/Content/Images/The%20Haryana%20Water%20Resources%20%28Conservation%2C%20Regulation%20and%20Management%29%20Authority%2C%20Act%202020%20as%20Amendment%20Uptodate.pdf#page=8)

**Lean.** `the_haryana_permission_clause_distinguishes_canal_permissions_and_the_interim_issuer` checks when the ordinary Authority-grant predicate applies. The separate interim route assumes the section 3 publication has already occurred.

## Reproduction and coverage

The initial nationwide screen uses the pinned 96,813-text inventory. The focused pass follows the notified national guidelines, selected State procedures and the November 2026 scheme. An individual case can require the applicable assessment-unit report, permit terms, publication or communication record, and subsequent State or court directions.

Download the materials in [sources.csv](data/groundwater-permitting-and-disputes/sources.csv). Extract each PDF's text beside the PDF using physical-page markers `--- PDF N ---` starting at one. The layout checks record wording and dates visible on scanned pages. Run the scanner with the pinned corpus, source directory, data directory and output directory.

```sh
python vulnerabilities/tools/scan_groundwater_permitting_and_disputes.py \
  /path/to/india-corpus /path/to/sources \
  vulnerabilities/data/groundwater-permitting-and-disputes /path/to/results
```

[Source checks](data/groundwater-permitting-and-disputes/checked-anchors.csv) · [Numbered provisions](data/groundwater-permitting-and-disputes/numbered-units.csv) · [Layout evidence](data/groundwater-permitting-and-disputes/manual-evidence.csv) · [Corpus coverage](data/groundwater-permitting-and-disputes/corpus-coverage.csv) · [Corpus hits](data/groundwater-permitting-and-disputes/corpus-mentions.csv)
