# Public service deadlines and appeals in Punjab, Haryana, and Chandigarh

This audit reads the Punjab and Haryana public-service Acts, the Haryana appeal rules and portal guide, the Chandigarh extension and its appeal rules, and selected service notifications. It follows all 22 rows in Punjab’s July 2026 planning schedule, the 2022 Haryana Urban Local Bodies schedule and the reviewed amendments to that schedule, and an adjudicated Haryana portal case. A separate index records Gazette documents that mention the two parent Acts in the pinned Punjab and Haryana corpus. Source review extends through 10 December 2026. [Punjab Act](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf) · [Haryana Act](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf) · [Chandigarh extension](https://indiacode.gov.in/server/api/core/bitstreams/53ade228-5921-43a3-8500-570618ca8ac4/content#page=11) · [Reviewed units](data/public-service-delivery/indexed-units.csv) · [Gazette mentions](data/public-service-delivery/gazette-mentions.csv)

The comparisons use Global Law’s Gazette, cross-reference, lapse and procedural checks. The report distinguishes the printed Acts, delegated instruments, notified schedules, portal instructions and an individual order when they give different rules. PDF links use physical page numbers. The Lean module checks consequences for the stated inputs. [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Lean proofs](lean/IndiaPublicServiceDelivery.lean)

## Punjab

### 1. The planning schedule can move the service clock to expiry of a notice period

Section 6(1) of the Punjab Act starts the service clock when the complete application is submitted to the designated receiving officer. The 3 July 2026 planning notification says to start at expiry of a notice period where the relevant Act or rules prescribe one. An application complete before that expiry can therefore have two candidate start dates, depending on whether the notice period is part of completing the request or a separate step. [Punjab §6](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=5) · [Planning notice, note (b)](https://archive.org/download/in.gazette.punjabdsa.2026-07-03.91771/91771.pdf#page=6)

`a_planning_notice_period_can_move_the_clock_beyond_complete_receipt` tests a complete application on day one with notice expiring on day ten. It models the schedule note as selecting the expiry date when a notice period is supplied.

### 2. Sewa Kendra filing adds time and a responsible actor

The planning notice adds two days when a service is sought through a Sewa Kendra. It also makes the Designated Officer and the in-charge of the Kendra jointly and severally responsible in that case. The nominal 21-day time in the row and the route-specific time therefore differ. [Mode and responsibility note](https://archive.org/download/in.gazette.punjabdsa.2026-07-03.91771/91771.pdf#page=6) · [Example planning rows](https://archive.org/download/in.gazette.punjabdsa.2026-07-03.91771/91771.pdf#page=3)

`punjab_sewa_channel_changes_deadline_and_named_responsibility` compares a 21-day service with and without the counter route. It assumes the notice applies to the application and measures time in the units used by its schedule.

### 3. Six planning rows give the same two-acre threshold to different officers

Rows 9 and 10 cover change of land use, 15 and 16 cover building plans, and 20 and 21 cover completion certificates. Within each pair the printed residual category excludes marriage palaces and says up to two acres. One row names the District Town Planner and the other the Senior Town Planner, Circle. Reading the tests independently creates overlap. Reading the second row’s residual words as excluding the first can instead leave the second row with no work for that same category. [Land use, rows 9–10](https://archive.org/download/in.gazette.punjabdsa.2026-07-03.91771/91771.pdf#page=3) · [Building plans, rows 15–16](https://archive.org/download/in.gazette.punjabdsa.2026-07-03.91771/91771.pdf#page=4) · [Completion, rows 20–21](https://archive.org/download/in.gazette.punjabdsa.2026-07-03.91771/91771.pdf#page=5)

`three_punjab_standalone_services_have_overlapping_two_acre_rows` identifies the two named officers for each of three qualifying 1.5-acre residual projects under independent tests. It also evaluates the first-matching-row reading and tests 2.01 acres as a control. The model assumes that each project otherwise meets the residual description.

### 4. Planning entries still cite the 2022 industrial policy after publication of the 2026 policy

The planning notice ties particular land-use, building-plan and completion entries to establishments covered by the Industrial and Business Development Policy, 2022. The Government had already published its 2026 policy on 8 March when the July schedule appeared. For a project covered solely by a newer category or by earlier-policy transition terms, the edition named in the service notice affects the classification analysis. [Planning rows 7–8](https://archive.org/download/in.gazette.punjabdsa.2026-07-03.91771/91771.pdf#page=2) · [Building-plan rows 13–14](https://archive.org/download/in.gazette.punjabdsa.2026-07-03.91771/91771.pdf#page=4) · [2026 policy](https://static.investindia.gov.in/s3fs-public/2026-03/punjab_industrial_policy_2026.pdf#page=1)

`punjab_planning_entries_continue_to_name_2022_after_the_2026_policy_publication` compares the printed policy years and publication years. The operative reach of any transition is an input to applying the category.

### 5. The replacement animal-services schedule sets separate periods for examination and reporting

The July 2026 Animal Husbandry, Fisheries and Dairy Development notification identifies the 12 March and 19 October 2020 notices it supersedes. Its first row gives 24 hours for conducting an animal post-mortem and three days for issuing the report. Those are different service events even when both are treated as part of a single request. [Replacement schedule](https://archive.org/download/in.gazette.punjabdsa.2026-07-24.91997/91997.pdf#page=1) · [March 2020 notice](https://archive.org/download/in.gazette.punjab.2020-03-17.2997835/2997835.pdf#page=1)

`the_punjab_animal_notice_replaces_two_instruments_and_separates_examination_from_report` checks the two notice identifiers and the stated numerical periods. It leaves the interpretation of an individual clock’s starting event open.

### 6. An election or calamity does not alone extend the Punjab deadline

Punjab §4 allows an extension during elections, natural calamities or other qualifying eventualities to the extent notified by Government. The event and the notification are separate premises. Where a department cites a disruption, the applicable notification and the period it covers control the express extension. [Punjab §4](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=4)

`a_punjab_emergency_period_and_a_notified_extension_are_separate_conditions` tests a qualifying event with and without an extension notification. It assumes the stated disruption falls within §4’s eventualities.

### 7. The electronic list and the electronic delivery duty run on different deadlines

Section 5(2) sets 180 days from commencement for the initial list of public services to be delivered electronically. Section 5(1) gives three years for electronic delivery, subject to feasibility, exceptions and a Government extension of up to two more years on recommendation. The 180-day obligation concerns publication, and the longer time concerns delivery. [Punjab §5](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=4) · [Extension and list duty](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=5)

`the_punjab_electronic_list_and_delivery_duties_state_different_windows` checks the stated deadlines and a fully extended five-year delivery window. It assumes the extension has been validly granted in that latter example.

### 8. Removal from Punjab’s annual electronic list requires government approval

Section 5(3) calls for an annual notification on 1 January. Section 5(4) permits addition or omission during that review by notification, with the additional approval condition expressly attached to omission. This concerns the public authority’s electronic-service list. The separate §3 notification concerns whether a public service is covered under the Act. [Punjab §§3 and 5](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=4) · [Electronic-list review](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=5)

`omission_from_the_punjab_electronic_list_has_an_additional_approval_gate` tests an addition and an omission where the review otherwise qualifies. The example supplies whether Government approval was obtained.

### 9. Punjab’s first appeal and revision have different late-filing clauses

Section 8 allows ordinary filing within 30 days of rejection or expiry of the service period. It permits an exceptional, adequately explained late appeal, subject to the printed maximum of 90 days. Section 16 has an ordinary 60-day period for revision of the first appellate order and authorizes late admission for reasonable cause without stating a further numerical cap. These are distinct filing decisions. [Appeal](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=6) · [Revision](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=11)

`the_punjab_appeal_and_revision_condonation_clauses_have_different_outer_limits` evaluates filings at days 90 and 91 with the stated reasons supplied. It assumes the 90-day appeal maximum is counted from the appeal-triggering event and does not model general procedural restrictions on a revision.

### 10. The Punjab revision applicant list is narrower than the penalty-target list

Section 16(1) expressly names the eligible person and the Designated Officer as revision applicants against an Appellate Authority order. Sections 10 and 16(3) can reach other officials involved in delivering the service. Thus an affected subordinate may be an express penalty target while falling outside the expressly named applicant categories. [Authority penalty](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=7) · [Revision and Commission penalty](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=11)

`a_punjab_penalised_service_official_need_not_be_in_the_express_revision_list` compares the named categories and assumes an involved official who is neither the eligible applicant nor the Designated Officer. Separate remedies remain open.

### 11. Punjab’s failure and delay penalties use different triggers and monetary wording

Section 10(1) directs a penalty when the Appellate Authority concludes the service failed without sufficient and reasonable cause, with a ₹500–₹5,000 range subject to revision by notification. Section 10(2) is discretionary for undue delay and uses a rate to be notified. A delivery case and an outright failure case require separate identification of the penalty provision. [Punjab §10](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=7) · [Hearing proviso](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=8)

`punjab_failure_and_delay_penalties_have_different_formulations` verifies the mandatory and discretionary labels and the unrevised range printed in the Act. The actual grounds for a penalty remain case inputs.

### 12. The Punjab and Haryana commissions state different compensation caps

Punjab §16(3) limits compensation out of the penalty to the penalty imposed. Haryana §17(1)(h) permits compensation up to ₹5,000, payable by the defaulter, alongside a separately stated ₹20,000 penalty ceiling. The Haryana subsection does not use Punjab’s same-award cap wording. [Punjab compensation proviso](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=12) · [Haryana Commission power](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=7)

`the_two_commission_compensation_provisions_state_different_caps` tests a ₹2,000 compensation request alongside a ₹1,000 penalty against the express cap wording. It assumes the statutory grounds for an award are otherwise satisfied.

### 13. Punjab’s government-response clause cites the revision section

Punjab §17 gives Government a 60-day response period, subject to a later time agreed in consultation, for recommendations under §16. Section 15(2)(c) separately lets the Commission recommend procedural changes after consulting the responsible Administrative Secretary. Haryana §18 expressly includes procedural recommendations under §17(1)(e) in its own follow-up duty. [Punjab procedure recommendations](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=10) · [Punjab follow-up](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=12) · [Haryana follow-up](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=8)

`the_punjab_recommendation_followup_citation_does_not_select_the_procedure_section` checks the addresses and the Haryana clause list. It compares the express follow-up duties in the two Acts.

### 14. The Punjab Commission’s remuneration reference survived a change to the central RTI provision

Punjab §13(3) refers to the State Chief Information Commissioner terms under RTI Act §16(5). The central 2019 amendment replaced the direct statutory pay text with centrally prescribed terms and saved pre-commencement appointees. The 2019 RTI rules prescribe a three-year office term for the State Chief Information Commissioner, while Punjab §13(1) gives its own Chief Commissioner five years or until age 65, whichever is earlier. The remuneration reference and the express Punjab tenure must be read separately. [Punjab Chief Commissioner terms](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=9) · [Central pay amendment](https://www.bhu.ac.in/Images/files/THE%20RIGHT%20TO%20INFORMATION%20%28AMENDMENT%29%20ACT%2C%202019%281%29.pdf#page=2) · [RTI Rules](https://cic.gov.in/sites/default/files/RTIRules2019_Hindi.pdf#page=6)

`punjab_chief_pay_reference_and_own_term_use_separate_provisions` checks the shared pay-reference address and the distinct express terms. It makes no assumption about incorporation of any particular future central pay rule.

### 15. Interim Punjab Commission powers require an entrustment notice

Section 12(1) allows Government to entrust the Commission’s powers to the relevant Administrative Secretary by Gazette notification until the Commission is constituted. The Act supplies both the pre-constitution condition and the notice requirement. An ordinary vacancy after constitution presents a different factual situation. [Punjab §12](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=8)

`preconstitution_punjab_commission_powers_require_notified_entrustment` tests the statutory proviso with and without the Gazette notification. It assumes the route is the specific pre-constitution provision.

### 16. The construction-waste service de-notification names a date 51 days before the Gazette issue

Punjab’s 22 May 2026 Gazette removes the Section 3 service for authorization under the Construction and Demolition Waste Management Rules, 2016 with effect from 1 April 2026. The replacement central environment rules name the same 1 April commencement for supersession of the 2016 rules, with a saving. The dates matter when reconstructing the list for applications received before or after the rule transition. The instrument removes the listed authorization service from this schedule. [Punjab removal](https://archive.org/download/in.gazette.punjabdsa.2026-05-22.91319/91319.pdf#page=1) · [Central rules and commencement](https://egazette.gov.in/WriteReadData/2025/262313.pdf#page=19)

`the_punjab_waste_service_notice_names_an_earlier_day_matching_the_central_transition` compares the dates in the 2026 calendar. It assumes the dates are read as printed and leaves the treatment of pending proceedings to the applicable savings and transition law.

## Haryana

### 17. Curing an incomplete application fixes the starting date of the Haryana clock

Section 5(4) starts the notified time upon receipt of a requisite, complete application by the designated receiving officer. The 2021 replacement of rule 3 tells the officer to identify missing documents in the acknowledgement and starts time when the applicant supplies the documents mentioned there. Initial receipt and complete receipt can occur on different days. [Haryana §5](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=2) · [Replacement rule 3](https://csharyana.gov.in/WriteReadData/Circular/Administrative%20Reforms/12242.pdf#page=3)

`curing_an_incomplete_haryana_application_starts_a_distinct_clock` uses initial receipt on day one and an otherwise complete filing on day eight. It assumes the later submission supplies all validly listed deficiencies.

### 18. The automatic Haryana filing rule combines a government portal submission with a breach

The 26 August 2021 amendment to rule 3 presumes the applicant’s consent on submission through a government portal for automatic appeals or revision when the statutory time is breached. It leaves the separately listed personal and other manual application channels in place. A timely disposal and a missed deadline are different inputs to automatic filing. [Haryana automatic-appeal rule](https://csharyana.gov.in/WriteReadData/Circular/Administrative%20Reforms/12242.pdf#page=3)

`haryana_online_filing_rule_combines_portal_submission_with_a_breach` checks the two trigger conditions. It assumes the route is the automatic filing provision for an eligible service.

### 19. The Haryana portal guide requires onboarding in addition to notification

Haryana §3 provides for Gazette notification of services. The auto-appeal guide limits filing through AAS to notified services also onboarded on Saral Tracker. A Gazette entry alone therefore does not establish that the portal supports filing for that service. The limitation described here is in the platform guide. [Haryana §3](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=2) · [AAS guide](https://haryana-rtsc.gov.in/public/storage/guidelinesnew/CGxoaDwjoKU5URubAfWdc2LXB5Eeos8S14jvAXKV.pdf#page=3)

`a_notified_service_can_fall_outside_the_haryana_portal_guides_coverage` supplies notification and onboarding separately. It checks platform coverage under the published guide.

### 20. Haryana’s first appeal can reach the Act’s time before the guide escalates

Section 6(4) gives the First Grievance Redressal Authority 30 days from receipt to dispose of the appeal. The guide states that an undecided first appeal auto-escalates after 30 working days from submission. In a period with intervening non-working days, those clocks can yield different results. [First appeal disposal](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=3) · [Guide escalation](https://haryana-rtsc.gov.in/public/storage/guidelinesnew/CGxoaDwjoKU5URubAfWdc2LXB5Eeos8S14jvAXKV.pdf#page=3)

`the_haryana_first_stage_can_reach_its_act_period_before_its_guide_period` checks 31 elapsed calendar days and 22 working days. It assumes a shared starting event for this comparison and uses ordinary elapsed days for the Act’s unqualified day count.

### 21. Haryana’s second stage can auto-escalate before the Act’s ordinary disposal period

Section 7(2) directs a second appeal to be decided within 60 days of receipt as far as possible. The guide says the Commission receives an automatic escalation when the second authority has not decided within 30 working days. The guide can move an unresolved appeal to the Commission while the Act’s qualified ordinary disposal period is still running. [Haryana §7](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=3) · [Guide escalation](https://haryana-rtsc.gov.in/public/storage/guidelinesnew/CGxoaDwjoKU5URubAfWdc2LXB5Eeos8S14jvAXKV.pdf#page=3)

`the_haryana_second_stage_can_reach_its_guide_period_before_its_act_period` uses 30 working days over 42 calendar days as a hypothetical case. The model assumes elapsed days from a shared starting event.

### 22. First-stage silence is an escalation event in the guide and absent from the two express second-appeal triggers

Section 7(1) names rejection of a first appeal and failure to deliver within the period a first-appeal order specifies. An undecided appeal provides neither express trigger. The portal guide sends that case to the second authority after its first-stage escalation clock. The 2021 rule separately recognizes automatic filing on breach. [Express second-appeal triggers](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=3) · [Automatic filing rule](https://csharyana.gov.in/WriteReadData/Circular/Administrative%20Reforms/12242.pdf#page=3) · [Portal guide](https://haryana-rtsc.gov.in/public/storage/guidelinesnew/CGxoaDwjoKU5URubAfWdc2LXB5Eeos8S14jvAXKV.pdf#page=3)

`first_stage_silence_triggers_the_haryana_guide_route_but_is_absent_from_the_express_second_appeal_list` tests an undecided first appeal after the working-day threshold. It compares the stated routes and leaves their legal interaction open.

### 23. The guide can escalate second-stage silence without the order named in §10

Section 10 permits revision by a person aggrieved by an order of the Second Grievance Redressal Authority. The guide automatically escalates an unresolved second appeal to the Commission. The Commission has separate own-motion powers under §17. The Commission may therefore need to identify the basis of its action when the portal escalates a file with no second order. [Revision](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=4) · [Own-motion power](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=7) · [Portal escalation](https://haryana-rtsc.gov.in/public/storage/guidelinesnew/CGxoaDwjoKU5URubAfWdc2LXB5Eeos8S14jvAXKV.pdf#page=3)

`second_stage_silence_triggers_the_haryana_guide_without_the_order_named_in_section_ten` checks the guide event and the presence of the ordinary revision prerequisite in an undecided case.

### 24. The Haryana Rule 9 proviso uses a pending proceeding that predates the service application

The July 2025 Rule 9 proviso addresses qualifying court litigation or a departmental revision already pending before the notified service application is submitted. It restricts specified use of the Commission’s §17 powers until the proceeding concludes. A dispute first brought after the service application has a different chronology. [Rule 9 proviso](https://haryana-rtsc.gov.in/storage/app/amendments/Amendment-08072025-Rule-9.pdf#page=2)

`the_haryana_rule_nine_proviso_uses_a_prior_pending_proceeding` tests start dates on both sides of a hypothetical application and checks a proceeding that has ended. It assumes the proceeding otherwise satisfies the proviso’s description.

### 25. Haryana’s proviso names an entire section containing different Commission powers

Rule 9 identifies the powers under §17 when it states the restriction against the named officers. Section 17 includes revision disposal, own-motion intervention, recommendations and penalties under distinct clauses. Reading the cross-reference as confined to the penalty power would require a narrower construction than simply following the section number. Its application to particular proceedings and officers remains a legal question. [Rule 9](https://haryana-rtsc.gov.in/storage/app/amendments/Amendment-08072025-Rule-9.pdf#page=2) · [Commission powers](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=7)

`the_section_named_in_the_haryana_proviso_contains_both_revision_and_penalty_powers` checks that both clauses are within the cited section and have different addresses. It establishes the textual scope of the reference.

### 26. The Haryana Rule 9 delay test contains an unreasonableness condition

The substituted Rule 9 describes an application or appeal undecided within the stipulated period and an unreasonable delay. A missed deadline triggers the published AAS workflow. The additional finding of unreasonableness matters to the text of the Commission’s Rule 9 own-motion delay clause. [Rule 9](https://haryana-rtsc.gov.in/storage/app/amendments/Amendment-08072025-Rule-9.pdf#page=2) · [AAS delay trigger](https://haryana-rtsc.gov.in/public/storage/guidelinesnew/CGxoaDwjoKU5URubAfWdc2LXB5Eeos8S14jvAXKV.pdf#page=3)

`the_haryana_rule_nine_delay_clause_states_an_unreasonableness_condition` tests delayed undecided cases with and without that predicate. It assumes the Rule 9 description is read conjunctively.

### 27. Haryana’s second authority and Commission have different penalty ceilings

Haryana §9 gives the Second Grievance Redressal Authority a ₹5,000 ceiling under the named penalty routes. Section 17(1)(h) permits a Commission penalty up to ₹20,000. A claimed fine must be checked against the power the deciding body exercised. [Second authority penalty](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=3) · [Commission penalty](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=7)

`a_haryana_commission_penalty_can_fall_outside_the_second_authoritys_range` compares an ₹8,000 example to the two caps. It assumes the relevant grounds and procedure are established separately.

### 28. Haryana’s daily penalty also stops at the case ceiling

The Second Grievance Redressal Authority’s delay provision allows up to ₹250 per day and limits the total to ₹5,000 in each case. At the maximum daily rate, the two bounds meet at 20 days. A longer qualifying delay does not raise the case maximum under that subsection. [Haryana §9(2)](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=4)

`the_haryana_second_authority_daily_penalty_also_has_a_case_cap` checks the maximum at 19, 20, and 30 chargeable days. The example uses the maximum rate across the counted delay days.

### 29. Regulation 10 notice concerns a departmental recommendation

Haryana Regulation 10 requires notice and an opportunity to explain before a recommendation for departmental action under §17(1)(d). The Gurugram Commission order identifies that procedure separately from its actual imposition of monetary penalties under §17(1)(h). The same order illustrates why the type and address of the sanction matter. [Regulation 10](https://haryana-rtsc.gov.in/storage/app/regulations/2021041980.pdf#page=6) · [Order and penalty](https://haryana-rtsc.gov.in/storage/app/notice/ZexfZc5UtMyWfLksnCA3G7pG0ujRtoUZfFX769Hm.pdf#page=6) · [Departmental recommendation discussion](https://haryana-rtsc.gov.in/storage/app/notice/ZexfZc5UtMyWfLksnCA3G7pG0ujRtoUZfFX769Hm.pdf#page=7)

`the_haryana_regulation_ten_notice_addresses_a_different_commission_power_from_a_fine` compares clause (d) with clause (h). It verifies the specific procedure cited and leaves other applicable hearing requirements intact.

### 30. Gurugram’s recorded repair and its portal closure were weeks apart

The Commission order records that a subsequent leakage was rectified on 8 December 2025 and the complaint was marked resolved on 20 January 2026. It addresses the delay in actual service, as well as the failure to update the portal after the later repair. The portal time is a separate event from physical work. [Gurugram order](https://haryana-rtsc.gov.in/storage/app/notice/ZexfZc5UtMyWfLksnCA3G7pG0ujRtoUZfFX769Hm.pdf#page=6)

`the_gurugram_order_records_repair_and_portal_closure_on_different_days` checks the 43-day interval between the dates reported in the order. It treats the recorded repair and portal mark as distinct facts of this case.

### 31. The Gurugram order identifies an appeal decided by a subordinate of the notified authority

The Commission found that the Superintendent had dismissed the first appeal while the Joint Commissioner was the First Grievance Redressal Authority identified for that proceeding. It distinguished assistance in managing a file from exercising the statutory power to decide it. A portal display bearing the authority’s name did not establish who actually decided the appeal. [Gurugram order](https://haryana-rtsc.gov.in/storage/app/notice/ZexfZc5UtMyWfLksnCA3G7pG0ujRtoUZfFX769Hm.pdf#page=6) · [Reasons and directions](https://haryana-rtsc.gov.in/storage/app/notice/ZexfZc5UtMyWfLksnCA3G7pG0ujRtoUZfFX769Hm.pdf#page=7)

`the_gurugram_order_identifies_a_different_actual_and_notified_appeal_actor` checks the two actors as found by the Commission in this proceeding. The conclusion concerns this order and its designated appeal authority.

### 32. The base ULB water row and the Gurugram interim recital identify different officers

The 2022 ULB row for water leakage or sewer blockage in the named corporations lists Assistant Engineer and Executive Engineer for the Designated Officer and first authority in the printed table. The Gurugram interim recital uses Senior Sanitary Inspector and Joint Commissioner. Its later reasons discuss the Assistant Engineer’s assignment and the handling of the appeal. The discrepancy warrants tracing the specific notice and service entry applied in the proceeding. [2022 water-service row](https://ulbharyana.gov.in/Website/DirectorateofUrbanLocalBodies/Images/00f3f37e-b71c-414a-8662-ffa0b3c8bbfa.pdf#page=8) · [Interim recital](https://haryana-rtsc.gov.in/storage/app/notice/ZexfZc5UtMyWfLksnCA3G7pG0ujRtoUZfFX769Hm.pdf#page=2) · [Later reasoning](https://haryana-rtsc.gov.in/storage/app/notice/ZexfZc5UtMyWfLksnCA3G7pG0ujRtoUZfFX769Hm.pdf#page=7)

`the_2022_water_row_and_the_gurugram_interim_order_name_different_roles` compares the two texts as published. It leaves the operative row for this proceeding open pending the complete notice and assignment history.

### 33. Haryana replaced its original RTI pay reference with express officer parity and a pension offset

The 2014 Haryana §15(4) used the State Information Commissioners’ conditions under RTI Act §16(5). Haryana Act 24 of 2019 replaced that text with the Chief Secretary and Principal Secretary pay references, a subtraction for pension already drawn, and a separate limit on additional retirement benefits for pensioners. The substitution was published in June 2019. [Original terms](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=5) · [Haryana amendment](https://archive.org/download/in.gazette.haryana.2019-06-28.Extra-Ordinary_Leg-No-25-2019/Extra-Ordinary_Leg-No-25-2019.pdf#page=2)

`haryana_2019_replaced_the_rti_pay_cross_reference_with_an_express_pension_adjustment` checks the old address and applies the amended subtraction to a hypothetical pay and pension amount. It assumes the pension is within that amendment’s terms.

### 34. Haryana’s November 2026 municipal removals are distinct from the October 2025 removals

The November 2026 notice omits rows 4, 5, 17, 18, 22, 29, 30, 33 and 34 from the 2022 ULB schedule. Those rows concern specified trade, meat, laundry and factory licences or renewals. October 2025 had separately omitted eleven different serial numbers. Removal from a right-to-service list and repeal of the underlying licence requirement are separate questions. [November notice](https://archive.org/download/in.gazette.haryana.2026-11-26.Extra-Ordinary_07-31-2014-3AR/Extra-Ordinary_07-31-2014-3AR.pdf#page=2) · [October notice](https://ulbharyana.gov.in/Website/DirectorateofUrbanLocalBodies/Images/0116b74f-2d7a-4c02-a6db-3133418ff349.pdf#page=2) · [Base service descriptions](https://ulbharyana.gov.in/Website/DirectorateofUrbanLocalBodies/Images/00f3f37e-b71c-414a-8662-ffa0c3c8bbfa.pdf#page=9)

`the_nine_haryana_november_removals_differ_from_the_eleven_earlier_ones` counts both lists and tests their intersection. It treats the cited serial numbers as stable within the reviewed 2022 schedule chain.

### 35. The reviewed Haryana municipal chain leaves 26 numbered entries

The 2022 notice gives 42 ULB entries. November 2022 added rows 43 to 46 and June 2026 added row 47. Reviewed notices in March 2025, October 2025 and November 2026 omit one, eleven and nine different entries. The July 2024 change alters row 6’s service text without removing that number. Applying those instruments to the dated schedule leaves 26 numbers in the reviewed chain. [Base schedule](https://ulbharyana.gov.in/Website/DirectorateofUrbanLocalBodies/Images/00f3f37e-b71c-414a-8662-ffa0c3c8bbfa.pdf#page=7) · [November 2022 additions](https://www.mcynr.com/sites/default/files/2025-10/Right%20To%20Service%20Notification%20Dated%2016-11-2022%20%28Amended%29.pdf#page=3) · [2026 addition](https://csharyana.gov.in/WriteReadData/Notifications-%26-Orders/Administrative-Reforms/16109.pdf) · [March 2025 removal](https://archive.org/download/in.gazette.haryana.2025-03-11.Extra-Ordinary_07-31-2014-3AR/Extra-Ordinary_07-31-2014-3AR.pdf) · [October 2025 removals](https://ulbharyana.gov.in/Website/DirectorateofUrbanLocalBodies/Images/0116b74f-2d7a-4c02-a6db-3133418ff349.pdf#page=2) · [November 2026 removals](https://archive.org/download/in.gazette.haryana.2026-11-26.Extra-Ordinary_07-31-2014-3AR/Extra-Ordinary_07-31-2014-3AR.pdf#page=2)

`the_reviewed_haryana_notification_chain_leaves_twenty_six_numbered_rows` applies the listed removals to the 47 numbered entries in the reviewed chain. It assumes the individual numbers designate the same service records throughout that chain.

### 36. Haryana’s second-appeal payment rule makes compensation depend on the penalty

Haryana §9(3) gives the second authority a ₹1,000 compensation ceiling. The 2021 replacement of Rule 6(5) directs payment from the imposed penalty of the lesser of 50 percent of that penalty or ₹1,000. A relatively small penalty can yield a payment below the Act’s stated compensation ceiling. The 2021 amendment addresses payment mechanics for the second authority and the case is distinct from the Commission’s own compensation power. [Section 9(3)](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=4) · [Replacement Rule 6(5)](https://csharyana.gov.in/WriteReadData/Circular/Administrative%20Reforms/12242.pdf#page=4)

`the_haryana_second_appeal_payment_rule_limits_compensation_to_half_the_penalty` checks the rule’s zero, ₹500 and ₹4,000 penalty examples. It models the printed payment formula and leaves the interaction with the Act’s discretionary award power open.

## Chandigarh

### 37. The Chandigarh rules still name the Act that Punjab replaced in its own state

The Central Government extended Punjab’s 2011 Act and 2014 amendment to Chandigarh in 2017 as in force on the notification date, with modifications. Punjab’s 2018 Act later repealed the 2011 Act in Punjab and supplied a savings clause. Chandigarh’s 2025 rules still use the separately extended text as their enabling law. A citation to the current Punjab state Act does not identify the Chandigarh enactment used in those rules. [2017 extension](https://indiacode.gov.in/server/api/core/bitstreams/53ade228-5921-43a3-8500-570618ca8ac4/content#page=11) · [Punjab repeal](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=13) · [Chandigarh 2025 amendment](https://rtsc.chd.gov.in/uploads/advertisement/1759725340Chandigarh_Right_To_Service_Rules_2025.pdf)

`the_chandigarh_rules_continue_to_name_the_earlier_extended_punjab_act` compares the extension and repeal dates and the Act year used in the later Chandigarh rules. It checks the authorities named in the published instruments.

### 38. Chandigarh’s automated consent and mobile number attach to the portal route

Amended Rule 5(1) lists a government portal alongside personal, email, registered-post and e-Sampark or help-desk routes. Its final proviso presumes consent to automated escalation on portal submission and requires a mobile number when submitting online. Email and counter applicants are separately listed and fall outside the express administration-portal trigger. [Chandigarh amended Rule 5](https://rtsc.chd.gov.in/uploads/advertisement/1759725340Chandigarh_Right_To_Service_Rules_2025.pdf)

`chandigarh_automatic_consent_and_mobile_condition_attach_to_the_portal_channel` compares the application channels as named. It assumes the online filing occurs on a portal developed by the Administration.

### 39. Replacing Chandigarh Rule 5 keeps the cure date and ban on piecemeal objections

The 2019 rule required identification of all missing documents and started time when they were supplied. The 2025 replacement retains both conditions and adds portal provisions. A delayed upload of the last identified document can therefore affect the automated clock as it did the service deadline under the earlier rule. [2019 rule](https://rtsc.chd.gov.in/assets/pdf/CRSC_Rules.pdf#page=3) · [2019 continuation](https://rtsc.chd.gov.in/assets/pdf/CRSC_Rules.pdf#page=4) · [2025 replacement](https://rtsc.chd.gov.in/uploads/advertisement/1759725340Chandigarh_Right_To_Service_Rules_2025.pdf)

`the_chandigarh_rule_five_replacement_keeps_the_cure_and_single_objection_conditions` uses a later document-completion day and checks the two versions’ express ban on piecemeal objections. It assumes the deficiency notice is valid and complete.

### 40. The Chandigarh 2025 rules use an appointed commencement date

Rule 1(2) of the 2025 amendment says the rules come into force on the day the Administration appoints by notification. The 2019 original set used publication itself to start its rules. The August 2025 Gazette therefore identifies the adoption and wording of the replacement and leaves its operative date to a separate instrument. [2019 commencement](https://rtsc.chd.gov.in/assets/pdf/CRSC_Rules.pdf#page=1) · [2025 commencement condition](https://rtsc.chd.gov.in/uploads/advertisement/1759725340Chandigarh_Right_To_Service_Rules_2025.pdf)

`the_chandigarh_amendment_has_a_separate_appointed_commencement_condition` evaluates an example where publication occurs before an appointed day. The appointed day in the proof is hypothetical.

### 41. Chandigarh’s ordinary second-appeal and revision filing periods are shorter than Haryana’s

Chandigarh’s extended Act gives 30 days for a second appeal and 60 days for a revision against the second authority’s order. Haryana’s Act gives 60 and 90 respectively. These are filing periods from the relevant rejection, missed fulfillment deadline, or order. The Acts separately address admission of late filings where specified. [Chandigarh second appeal](https://indiacode.gov.in/server/api/core/bitstreams/53ade228-5921-43a3-8500-570618ca8ac4/content#page=15) · [Chandigarh revision](https://indiacode.gov.in/server/api/core/bitstreams/53ade228-5921-43a3-8500-570618ca8ac4/content#page=16) · [Haryana second appeal](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=3) · [Haryana revision](https://csharyana.gov.in/WriteReadData/Act/Administrative%20Reforms/4297.pdf#page=4)

`the_chandigarh_and_haryana_second_appeal_and_revision_periods_differ` checks modeled filings at day 45 and day 75. The cases use ordinary filing periods and leave late admission aside.

### 42. Chandigarh’s service clock excludes holidays and adds a counter allowance

Chandigarh Rule 7 excludes public holidays from the stipulated service time and adds two days for an e-Sampark or help-desk request. The 2025 amendment replaces Rule 5, while the Rule 7 channel allowance concerns delivery time. The allowance and automatic consent serve different functions. [Chandigarh Rule 7](https://rtsc.chd.gov.in/assets/pdf/CRSC_Rules.pdf#page=4) · [2025 Rule 5 substitution](https://rtsc.chd.gov.in/uploads/advertisement/1759725340Chandigarh_Right_To_Service_Rules_2025.pdf)

`chandigarh_service_clock_adds_holidays_and_the_counter_allowance` uses an example with ten stipulated working days and two holidays in the relevant period. It assumes those are the applicable holidays after counting the stated service window.

### 43. The Chandigarh extension localizes the two laying duties to Parliament

The extension changes the laying body for Commission reports under §18(2) to Parliament and the laying body for rules under §21(3) to each House of Parliament. Punjab’s 2018 Act puts rules before the Punjab legislature. The receiving legislature follows the operative jurisdiction-specific instrument. [Chandigarh modifications 7–8](https://indiacode.gov.in/server/api/core/bitstreams/53ade228-5921-43a3-8500-570618ca8ac4/content#page=12) · [Punjab §20](https://connect.punjab.gov.in/assets/documents/actAndRulesPDfForPbTrac/newAct.pdf#page=12)

`the_chandigarh_extension_localises_both_laying_duties_to_parliament` checks both adapted institutions and the separate Punjab rules destination.

### 44. The Chandigarh extension changes the recommending committee’s membership

Modification 5(a) replaces the reference to the Leader of the Opposition in the Punjab Vidhan Sabha with the Central Government in §13(1). Reading the old Punjab text without applying the amendment would give the wrong list of listed participants in the recommendation. [Chandigarh modification 5](https://indiacode.gov.in/server/api/core/bitstreams/53ade228-5921-43a3-8500-570618ca8ac4/content#page=11)

`the_chandigarh_extension_replaces_a_punjab_nomination_committee_member` compares the named positions on the two formulations. It tests the substitution’s wording.

## Reproduction

Use the pinned PDFs with UTF-8 text sidecars marked `--- PDF N ---`. Scanned Haryana and Punjab pages use English OCR, with direct checks of the printed tables and rules. `gazette-mentions.csv` lists matching records in the pinned corpus and includes mentions as well as substantive notifications. The data files distinguish reviewed sections and schedule rows from that broader index. [Pinned sources](data/public-service-delivery/sources.csv) · [Checked anchors](data/public-service-delivery/checked-anchors.csv) · [Visual checks](data/public-service-delivery/manual-evidence.csv) · [Gazette mentions](data/public-service-delivery/gazette-mentions.csv) · [Lean module](lean/IndiaPublicServiceDelivery.lean)

```sh
python vulnerabilities/tools/scan_public_service_delivery.py \
  /path/to/pinned-documents /path/to/india-law-corpus \
  vulnerabilities/data/public-service-delivery /path/to/results
lean -DwarningAsError=true vulnerabilities/lean/IndiaPublicServiceDelivery.lean
```
