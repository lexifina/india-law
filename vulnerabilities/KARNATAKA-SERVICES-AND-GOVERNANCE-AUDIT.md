# Karnataka services and Bengaluru governance audit

Review cutoff 10 December 2026. This pass adds 45 source-verified findings and checks on Karnataka's revised Sakala service guarantees and Bengaluru municipal governance. It compares the original laws, signed amendments, final rules, notifications, and the December 2026 Bengaluru Bill. [Lean proofs](lean/IndiaKarnatakaServicesAndGovernance.lean) · [Focused source manifest](data/karnataka-services-and-governance/sources.csv)

## Expanded catalogue

Eight PRS Karnataka catalogue pages supplied 366 distinct PDF links. The English text screen found 9,731 searchable pages in 362 documents. Compared by normalized titles, 285 links match a title in the earlier 353-entry Karnataka India Code catalogue and 81 have no exact normalized title match. A catalogue match measures titling and coverage, and different files can include versions of the same Act. [PDF coverage](data/karnataka-services-and-governance/catalogue-pdf-coverage.csv) · [Overlap by title](data/karnataka-services-and-governance/catalogue-title-overlap.csv)

The independent document-level Global Law text replay flagged 43 passages. The review records source scope and context, including historical transitions, drafting-label matches and the property-tax worked example. The focused checks use the printed provisions and dated Gazettes. They document the introduced Bengaluru Bill as a proposal. Later enactment, individual liability and live grievance handling each require their own evidence. [Catalogue flag review](data/karnataka-services-and-governance/catalogue-candidate-review.csv) · [Earlier state Act audit](STATE-TEXT-AUDIT.md)

## Sakala services and grievance redressal

### 1. The grievance-schedule notification gives the Sakala amendment another Act's number

The English 20 November notification printed on 3 December calls the 2026 Sakala amendment Karnataka Act 28 of 2026. The enacted Sakala Gazette identifies Act 39 of 2026. Act 28 of 2026 is the Karnataka Municipalities and Certain Other Law (Amendment) Act. [Number in the service notification](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-12-03.13123/pdf/#page=17) · [Karnataka Act 39](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11225/pdf/#page=6) · [Act 28 short title](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-04-10.10162/pdf/#page=1)

**Lean** `the_grievance_schedule_cites_the_municipalities_act_number_for_sakala` assumes the printed identifier in each Gazette. It checks which Act the number identifies and the difference from the intended Sakala amendment. The parent provision for the notification is separately named.

### 2. The 2026 amendment restarts the initial schedule period and changes its verb

The former Sakala section 4 said the Government shall act within three months after commencement of the principal Act. The replacement says it may act within three months after commencement of the 2026 amendment and adds both cost schedules. The printed rate page appeared on 28 October. [Former mandatory wording](https://indiacode.gov.in/server/api/core/bitstreams/3690e13c-f96f-4958-a5dc-7bf760d6ee8b/content#page=4) · [Replacement schedule language](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11225/pdf/#page=6) · [Rate issue date](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-10-28.12795/pdf/#page=1)

**Lean** `the_schedule_power_uses_new_language_and_a_restart_of_the_three_month_clock` assumes commencement on 4 September and uses 4 December as the illustrative three-calendar-month comparison point. It checks the timing of the Gazette issue and the change in wording, with the continuing variation power read separately.

### 3. The rate notice names section 4 as an amending instruction instead of its destination

The rate notice attributes the schedule-setting power to section 4 of the 2026 amendment. Instruction 2 of that Act substituted principal section 4. Instruction 4 inserted principal sections 13-A and 13-B. [Rate notice's cited amendment address](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-10-28.12795/pdf/#page=31) · [Instruction 2 and section 4](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11225/pdf/#page=6) · [Instruction 4 inserting revision and complaint sections](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11225/pdf/#page=7)

**Lean** `the_rate_notice_uses_the_principal_section_number_as_the_amending_instruction` assumes the printed amendment instructions and the destination in the principal Act. It checks the distinction between the amending instruction and the resulting section address.

### 4. The English rate page leaves the day blank while the later order gives a full date

The English rate notice in the 28 October Gazette leaves the day in its October date line blank and states an immediate commencement. The later grievance notification refers to the same departmental number with the date 17 October 2026. [Unfilled English date line](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-10-28.12795/pdf/#page=31) · [Immediate-effect wording](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-10-28.12795/pdf/#page=32) · [Date given by later order](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-12-03.13123/pdf/#page=14)

**Lean** `the_rate_notice_omits_the_day_given_by_the_subsequent_grievance_order` assumes the missing date component, the Gazette issue date and the date recited in the later instrument. It checks the order of those dates. Actual operation for a particular claim requires the applicable notice and its publication history.

### 5. Delay compensation accumulates through five bands and then stops at the cap

The rate table gives five successive five-day bands at ₹20, ₹40, ₹60, ₹80 and ₹100 per day, with published cumulative figures and an overall maximum of ₹1,500 for an application or appeal. [First four delay bands](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-10-28.12795/pdf/#page=31) · [Fifth band and overall cap](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-10-28.12795/pdf/#page=32)

**Lean** `the_notice_sets_cumulative_delay_bands_and_a_total_cap` assumes compensable delay days. It checks the five cumulative amounts and the operation of the cap beyond day 25.

### 6. The statutory fallback and the revised rate table differ for the same delay

Replaced section 9 retains ₹20 per day and a ₹500 aggregate fallback, or the rate and maximum specified in the Schedule. The notice sets the tiered amounts. Both source provisions refer to the existence of the respective rate route. [Retained fallback and Schedule alternative](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11225/pdf/#page=7) · [Published cumulative amount at ten days](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-10-28.12795/pdf/#page=31)

**Lean** `the_default_act_rate_and_notified_tiers_yield_different_amounts` assumes that the fallback or the ordinary notified delay table governs and models compensable delays of ten and 25 days. It checks ₹200 versus ₹300, and ₹500 versus ₹1,500.

### 7. The Act uses a ceiling and the notice states a fixed first complaint amount

Section 13-B(1) uses a discretionary written order and a cost capped by the amount in the Schedule. Paragraph (iv) of the rate notice says the first punitive cost is fixed at ₹1,500 per application. [Statutory ceiling and written order](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11225/pdf/#page=8) · [Notified first amount](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-10-28.12795/pdf/#page=32)

**Lean** `the_first_grievance_cost_has_a_statutory_ceiling_and_a_notified_fixed_figure` assumes the quoted type of statutory limit and the figure in the notice. It checks what each instrument says. Any order requires the separate finding, reasons and hearing.

### 8. The notified repeat complaint amount equals the first complaint amount

Section 13-B(2) permits a higher specified amount on a later finding after an earlier cost was imposed. The rate notice gives ₹1,500 for the first and repeat proceedings. [Statutory repeat conditions](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11225/pdf/#page=8) · [First and repeat amounts](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-10-28.12795/pdf/#page=32)

**Lean** `the_notified_repeat_amount_equals_the_first_grievance_amount` assumes a qualifying repeat finding and the two published figures. It checks that the notice adds no monetary increment.

### 9. The deficiency figure and revision remedy have separate conditions

The rate notice fixes ₹1,500 for deficient services, including wrongful rejections. Section 13-A(2) provides for compensation on revision where delayed or deficient service is established and the citizen was wrongly denied compensation. [Deficiency paragraph](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-10-28.12795/pdf/#page=32) · [Revision compensation condition](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11225/pdf/#page=7)

**Lean** `the_deficiency_rate_and_revision_compensation_have_separate_conditions` assumes the notified deficiency figure and the two facts relevant to the revision example. It checks the separate wrongful-denial condition in section 13-A(2).

### 10. The general revision wording is qualified by a three-month proviso

New section 13-A(1) gives Government an own-motion power expressed to be exercisable at any time, subject to the provision's gross-injustice condition. The second proviso bars initiation after three months from the order sought to be revised. [Government revision and time limit](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11225/pdf/#page=7)

**Lean** `the_suo_motu_revision_text_has_a_three_month_outer_limit` assumes the order is otherwise within Government's revision power. It checks an illustrative case at three months and another after four months under the express proviso.

### 11. The Government revision power has a hearing safeguard and sits within the new civil court wording

Section 13-A requires a reasonable opportunity of hearing before a prejudicial Government revision order. Revised section 18 expressly adds the Government to the civil court jurisdiction bar. [Hearing on Government revision](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11225/pdf/#page=7) · [Addition to the jurisdiction bar](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11225/pdf/#page=9)

**Lean** `the_revision_hearing_condition_sits_alongside_the_government_jurisdiction_bar` assumes whether the proposed order is prejudicial and whether the hearing occurred. It checks the stated hearing condition and the presence of Government in section 18. Constitutional remedies require separate authority.

### 12. The punitive cost clause adopts appeal provisions drafted for different parties

Section 13-B(4) allows punitive costs at competent-officer, appellate-authority or Government level and applies the same appeal and revision provisions as for compensation orders. Principal section 12 names a public servant appealing liability. Section 13 names an aggrieved service applicant. [Punitive orders and borrowed remedies](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11225/pdf/#page=9) · [Existing two appeal populations](https://indiacode.gov.in/server/api/core/bitstreams/3690e13c-f96f-4958-a5dc-7bf760d6ee8b/content#page=6)

**Lean** `the_punitive_cost_remedies_refer_back_to_procedures_with_different_parties` assumes the printed actors and the reference to existing remedies. It checks the difference in named parties and that Government can itself make an order under section 13-B. The route available from a concrete punitive order requires interpretation.

### 13. The officer and citizen appeal periods share 30 days but have different triggers

Under section 12 the public servant's appeal period begins on receipt of the impugned order. Section 13(1) gives a service applicant 30 days from rejection or expiry of the allotted service time and expressly allows sufficient-cause admission after expiry. [Officer's trigger](https://indiacode.gov.in/server/api/core/bitstreams/3690e13c-f96f-4958-a5dc-7bf760d6ee8b/content#page=6) · [Citizen trigger and admission proviso](https://indiacode.gov.in/server/api/core/bitstreams/3690e13c-f96f-4958-a5dc-7bf760d6ee8b/content#page=6)

**Lean** `the_two_sakala_appeal_clauses_share_a_duration_and_use_distinct_conditions` assumes the source provisions govern the two appeals. It checks their same nominal duration and the distinct express condonation language.

### 14. Rule 15 separates recovery authority by the defaulting officer

The final rule directs the competent officer to recover designated-officer compensation and the appellate authority to recover from a defaulting competent officer. Recovery from the appellate authority goes to the departmental head, or to the administrative Secretary if that head is the appellate authority. [First two recovery assignments](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-11-16.12893/pdf/#page=3) · [Departmental fallback](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-11-16.12893/pdf/#page=4)

**Lean** `revised_rule_fifteen_separates_recovery_by_the_officer_in_default` assumes the identified defaulting officer and the departmental head's role. It checks all four recovery-authority outcomes.

### 15. The liability notice and the officer's response use distinct clocks

Section 11 sets an issue period of 15 days from payment of compensation for the preliminary liability notice. The officer's seven-day representation period begins on receipt of that notice. These are different events from the eventual recovery order under rule 15. [Notice after payment](https://indiacode.gov.in/server/api/core/bitstreams/3690e13c-f96f-4958-a5dc-7bf760d6ee8b/content#page=5) · [Representation after receipt](https://indiacode.gov.in/server/api/core/bitstreams/3690e13c-f96f-4958-a5dc-7bf760d6ee8b/content#page=6)

**Lean** `the_sakala_liability_procedure_sets_separate_notice_and_representation_periods` assumes the payment and notice prerequisites under section 11. It checks the two stated intervals with their separately identified trigger events.

### 16. The amended recovery rule requires a hearing and an attribution finding

Rule 15(4) requires the authority to give the officer a reasonable opportunity of being heard and record that delay was attributable to that officer. It applies to the designated, competent and appellate recovery routes. [Final rule 15(4)](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-11-16.12893/pdf/#page=4)

**Lean** `recovery_under_revised_rule_fifteen_requires_a_hearing_and_a_finding_of_default` assumes the hearing and attribution facts separately. It checks the satisfied case and the two cases where one requirement is missing.

### 17. The pinned Sakala draft's in-force date precedes the operative publication

The draft appeared on 9 October and stated that the rules would start on final publication. The pinned Gazette record assigns the draft's publication date as its in-force date. The final notification was dated 4 November and appeared on 16 November. [October draft and final-publication condition](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-09.12593/pdf/#page=1) · [Date on the final notification](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-11-16.12893/pdf/#page=3) · [Pinned Gazette record](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/states/karnataka/gazette/2026/10/09/karnataka-eo-12593.md)

**Lean** `the_sakala_rule_draft_order_and_final_publication_are_distinct_events` assumes the three dates and the distinction between draft and final rule. It verifies their order. The paired metadata check separately checks the pinned classification.

### 18. The grievance schedule uses both registration and a Praja Seva identifier

The new entry covers a public grievance registered on iPGRS and allocated a Praja Seva Sankhye. Notes include grievances arriving from several named channels after that registration and allocation. [Coverage wording and channel examples](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-12-03.13123/pdf/#page=17)

**Lean** `the_grievance_service_uses_registration_and_a_praja_seva_number` assumes registration and allocation as separate facts. It checks both and the cases where only one has occurred.

### 19. The wrong-category allowance gives a 28-day maximum from registration

The schedule gives the designated officer 21 days and allows up to seven more for the specified wrong-category reassignment. Note 3 caps the total in those cases at 28 days from registration. [Ordinary and reassignment periods](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-12-03.13123/pdf/#page=17) · [Overall period from registration](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-12-03.13123/pdf/#page=17)

**Lean** `the_grievance_reassignment_period_matches_the_notified_overall_cap` assumes the particular category reassignment described in Note 3. It checks that the two printed periods sum to the stated cap.

### 20. Ordinary grievance time refers to both registration and assignment

Note 2 runs the normal L1 period from when a grievance is registered and assigned. The explicit 28-day outer limit in Note 3 instead runs from registration in the stated wrong-category situation. The two clauses matter when assignment happens later than registration. [Regular start and reassignment outer cap](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-12-03.13123/pdf/#page=17)

**Lean** `the_regular_grievance_clock_and_the_wrong_category_cap_use_different_events` assumes the ordinary clock begins once both events have occurred and models assignment on day three after registration on day zero. It compares the event sources without predicting portal behavior.

### 21. The grievance schedule recognizes negative feedback and late disposal as escalation cases

Note 5 identifies an L2 escalation as a first appeal when the grievance is late or when the citizen submits negative feedback. Note 6 applies the same circumstances to L3 escalation. The service table supplies 21 days each for deciding those two appeals. [L2 and L3 durations](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-12-03.13123/pdf/#page=17) · [Late case and negative feedback](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-12-03.13123/pdf/#page=18)

**Lean** `the_portal_counts_both_late_disposal_and_negative_feedback_as_escalation_cases` assumes the portal escalation at the relevant level and tests both stated triggers and the absence of both. It verifies the two disposal durations in the transcribed schedule.

### 22. The grievance closure wording requires merits and a portal report

Under Note 7, a grievance is treated as redressed when it has been disposed of on the merits after due enquiry and an Action Taken Report is uploaded to the portal. [Closure criteria](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-12-03.13123/pdf/#page=18)

**Lean** `the_grievance_schedule_requires_both_merits_disposal_and_the_online_report` assumes the two recorded events independently. It checks that neither single event satisfies the transcribed closure conditions.

## Greater Bengaluru governance

### 23. Bengaluru's commencement and temporary continuation notices operate at different steps

The notice dated 14 May 2025 appoints 15 May for all provisions of the Greater Bengaluru Governance Act. A separate 15 May notice under section 360 provides for the old BBMP functionaries to continue exercising their duties until reconstitution. [Both transition notices](https://www.lawstoreindia.in/_files/ugd/ddc1c8_da4157f207fe4202b069962f9d25cf6d.pdf#page=1)

**Lean** `the_bengaluru_commencement_and_bounded_functionary_continuation_have_separate_triggers` assumes the printed dates and whether reconstitution has occurred. It checks the date order and the event limiting the transitional continuation in that notice.

### 24. Bengaluru's repeal preserves saved instruments until supersession

Section 361 repeals the BBMP Act, 2020 and rules made under it. The same section preserves prior matters and carries applicable appointments, notifications, forms, bye-laws and related instruments into corresponding provisions until superseded. [Repealed Act and rules](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=132) · [Continuity until superseded](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=133)

**Lean** `the_bengaluru_repeal_retains_saved_instruments_subject_to_supersession` assumes the two Act identifiers and whether a particular instrument is saved and later superseded. It checks the limited continuation rule against those inputs.

### 25. Act 60 rewrites the two Bengaluru authority-function provisions

The original section 8(2) expressly included authority with respect to the City Corporations. The September 2025 amendment replaces that subsection with a general reference to functions under the Act and changes the introductory wording in section 14(1). [Earlier corporation wording](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=9) · [September substitutions](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2025-09-12.9140/pdf/#page=3)

**Lean** `act_sixty_rewrites_both_bengaluru_function_provisions` assumes the two amending addresses and the clause as printed before and after substitution. It verifies the addresses and the removal of that express corporation relationship from that sentence. Other functions require their own provisions.

### 26. The second Bengaluru amendment adds three ex-officio members

Act 01 of 2026 inserts three clauses after section 9(3)(d) for the Chief Secretary, Urban Development Additional Chief Secretary, and the designated Finance Secretary. The Act has 2025 in its short title and appeared in January 2026. [Act identifier and added slots](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-01-07.9686/pdf/#page=4)

**Lean** `the_second_bengaluru_amendment_adds_three_named_ex_officio_seats` assumes the printed year-number pair and the three new slots. It verifies the Act identifier and the number of added ex-officio positions.

### 27. The new-area delimitation and election clauses use different periods

The January amendment gives newly included local areas three months for delimitation and six months from inclusion for an election after delimitation. Its election proviso excepts a corporation whose remaining councillor term expires within six months. [Three-month delimitation period](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-01-07.9686/pdf/#page=5) · [Election period and term proviso](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-01-07.9686/pdf/#page=5)

**Lean** `the_new_area_election_clock_is_distinct_from_delimitation_and_the_remaining_term_rule` assumes an area included under the specified provision. It compares the two printed periods and models remaining councillor terms of five and seven months. It avoids deciding the exact expiry instant.

### 28. The January occupancy amendment adds Government approval and omits the earlier numerical proviso

The former section 241(4) proviso printed a ten-percent ceiling and a compounding-fee direction. The January amendment introduces the limits and fee specified in bye-laws with Government approval and expressly omits that proviso. [Former occupancy proviso](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=94) · [January substituted terms and omission](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-01-07.9686/pdf/#page=6)

**Lean** `the_january_occupancy_amendment_adds_government_approval_and_omits_the_proviso` assumes the replacement instruction and deletion as printed. It checks the added approval and the former proviso's removal from this subsection. The applicable limits require the governing bye-laws.

### 29. The street-corner benefit points to exemptions and the Bill proposes the relinquishment section

Principal section 227(2) refers to section 234 for the benefit of floor area on land relinquished at a street corner. Section 234 concerns exemptions from licensing or permissions. Section 226 governs road relinquishment and the corresponding benefit. December Bill 20 would substitute section 226. [Original floor-area reference](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=88) · [Relevant relinquishment section](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=87) · [Printed target's scope](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=91) · [Proposed address](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-07.13145/pdf/#page=8)

**Lean** `the_bill_redirects_the_street_corner_benefit_to_the_relinquishment_section` assumes the printed address and the indexed target provisions. It checks the present mismatch and the proposed corrected address.

### 30. The plinth provision points to revocation and the Bill proposes the modified licence section

Section 239(1)(d) sends a modified plan to section 245. Section 245 concerns suspension or revocation of permission. Section 237 governs modified licences. December Bill 20 would replace 245 with 237. [Plinth plan reference](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=93) · [Modified licence heading](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=92) · [Revocation heading at the printed target](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=97) · [Proposed corrected reference](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-07.13145/pdf/#page=8)

**Lean** `the_bill_redirects_the_plinth_reference_to_the_modified_licence_section` assumes the three cited headings and amendment text. It checks the different address in the enacted source and the matching proposed substitution.

### 31. The planning rank substitution quotes a different joining word

The introduced Bill quotes the existing section 107(2) title with “Additional Director or Town and Country Planning”. The printed principal Act and the Bill's annex use “Additional Director of Town and Country Planning”. [Principal Act rank](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=45) · [Quoted replacement target](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-07.13145/pdf/#page=7)

**Lean** `the_bill_quotes_a_different_joining_word_in_the_existing_planner_rank_title` assumes the two transcribed joining words. It checks that the Bill's replacement instruction does not quote the same words as the current text. The legal construction of the clause is separate.

### 32. The planning sanction insertion quotes ‘advise’ where the Act prints ‘advice’

Bill 20 tells the reader to insert an additional planner after “verification and advise of”. Both the published principal section 230(2) and the Bill's annex use “verification and advice of”. [Principal section 230(2)](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=88) · [Bill insertion wording](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-07.13145/pdf/#page=8)

**Lean** `the_planning_insertion_uses_a_different_spelling_from_the_printed_trigger` assumes the two printed phrases. It checks the spelling difference at the insertion point.

### 33. The fee notification proposal names a city Commissioner and leaves a Chief Commissioner duty in subsection (2)

Bill 20 would amend section 232(1) so the Commissioner of the City Corporation notifies fee rates. The Bill provides no corresponding amendment to section 232(2), which expressly directs the Chief Commissioner to notify the enumerated fees. [Proposed officer in subsection (1)](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-07.13145/pdf/#page=8) · [Chief Commissioner in subsection (2)](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=90)

**Lean** `the_proposed_fee_publication_amendment_leaves_a_different_officer_in_subsection_two` assumes the two offices and the Bill's limited amendment address. It checks the office difference between the proposed subsection (1) and preserved subsection (2).

### 34. The proposed city building bye-law route changes the approving body

Section 224(1) now names the Greater Bengaluru Authority for approval. Bill 20 proposes Government approval and a new power to amend building bye-laws with a GBA recommendation and prior publication of at least one month. [Existing approval](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=86) · [Proposed approval](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-07.13145/pdf/#page=7) · [Proposed local amendment process](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-07.13145/pdf/#page=8)

**Lean** `the_proposed_city_building_byelaw_route_changes_approval_and_adds_a_draft_period` assumes the approval authorities and the stated prior publication period. It verifies the change and the proposed draft interval.

### 35. Model bye-laws would acquire a separate Government preapproval condition

Section 316(1) gives the Greater Bengaluru Authority a one-month prior-publication condition for common model bye-laws. The replacement proposed in Bill 20 adds prior State Government approval, and the Bill gives a similar two-part rule for amendments to model bye-laws. [Current common model process](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=120) · [Proposed common model approval](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-07.13145/pdf/#page=9)

**Lean** `the_proposed_model_byelaw_route_adds_government_approval_to_a_month_of_prepublication` assumes the respective approval conditions and a one-month drafting interval. It checks the change in express approval requirements.

### 36. The model bye-law override would change its expressly named object

Enacted section 316(5) specifies priority over section 318. Bill 20 would replace subsection (5) with a model-amendment procedure and add subsection (6) with priority over inconsistent existing bye-laws. [Existing specific override](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=120) · [Proposed existing-bye-laws override](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-07.13145/pdf/#page=9)

**Lean** `the_bill_changes_the_object_of_the_model_byelaw_override` assumes the two override phrases. It checks that the section address and the new instrument category are different. It leaves the hierarchy between any particular valid instruments to interpretation.

### 37. The Bill would require complete payment before building permission

Proposed section 233(3) conditions building permissions under the chapter on complete payment of the applicable listed fees, levies and deposits to the City Corporation before issue. [Payment condition before issue](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-07.13145/pdf/#page=8)

**Lean** `the_bill_places_complete_payment_before_the_building_permission` assumes a permission within the proposal and models whether all applicable amounts have been paid. It checks the proposed prerequisite.

### 38. The Bill adds a planner alternative and names an empanelled architect

Existing section 241(3) names the Additional Chief Town Planner. Bill 20 proposes adding the Chief Town Planner as an alternative at that location. The Bill also replaces the architect reference in subsection (4) with an empanelled architect. [Existing planner in the occupancy process](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=94) · [Proposed planner and architect descriptions](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-07.13145/pdf/#page=8)

**Lean** `the_bill_adds_a_planner_alternative_and_names_an_empanelled_architect` assumes the original and proposed titles and the architect description. It checks the separate role changes.

### 39. The proposed new demolition permission clause starts with an owner's request

Proposed section 244-A begins with an owner's request. It conditions the Commissioner's permission on the stated grounds and leaves the assessment and technical requirements to applicable instruments. The principal Act separately has an enforcement provision in section 244. [Owner-request permission clause](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-07.13145/pdf/#page=9) · [Separate principal enforcement provision](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=96)

**Lean** `the_new_demolition_permission_clause_is_conditioned_on_an_owner_request` assumes the owner request and a qualifying ground as separate facts. It checks the condition on the proposed permission route, without modeling any demolition method.

### 40. The principal plinth and occupancy provisions use different time periods

Section 239 gives a 15-day window for issuing a plinth certificate under its stated conditions. Section 241(1) places a separate 30-day period from completion on the application for an occupancy certificate. [Plinth certificate period](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=93) · [Occupancy application period](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=94)

**Lean** `the_plinth_and_occupancy_provisions_use_separate_durations` assumes each cited procedural route applies. It checks the two different printed durations.

## Advertisement rules and property-tax example

### 41. The advertisement draft's in-force field precedes the final Gazette

The pinned Gazette file gives 13 November 2025 as the in-force date of the draft. Its commencement clause conditions operation on final publication. The final rules appeared on 13 January 2026 with the same short-title year of 2025. [Draft commencement condition](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2025-11-13.9383/pdf/#page=1) · [Final publication condition](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-01-13.9747/pdf/#page=1) · [Pinned Gazette record](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/states/karnataka/gazette/2025/11/13/karnataka-eo-9383.md)

**Lean** `the_advertisement_draft_metadata_date_precedes_final_publication` assumes the pinned metadata date and the final Gazette date. It checks their chronology and the different stage represented by the draft.

### 42. The advertisement savings clause changes instrument terminology and points to an unprinted label

Rule 28 expressly repeals the 2024 advertisement bye-laws. Its clause (iii) then refers to proceedings under repealed Rules. Clause (ii) points to the instrument repealed by sub-clause (1), while the printed provisions start with an unnumbered repeal sentence and then use Roman clause numbers. [Repeal, sub-clause address and pending-proceedings wording](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-01-13.9747/pdf/#page=34)

**Lean** `the_advertisement_saving_clause_uses_a_different_type_and_an_unprinted_subdivision` assumes the instrument types and the printed subdivision styles. It checks the two textual mismatches. Which legacy proceeding is saved requires its governing instrument.

### 43. Advertisement demand appeals have a predeposit and a separate condonation limit

Rule 10 specifies an ordinary 30-day appeal period and an additional condonation power of up to 30 days for sufficient cause. Its demand-notice proviso requires a deposit of at least 50% for the specified advertisement fee, interest or penalty. [Appeal period, predeposit and condonation](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-01-13.9747/pdf/#page=21)

**Lean** `the_advertisement_rules_use_a_demand_appeal_deposit_and_separate_time_limits` assumes an in-scope demand of ₹12,000 and the two printed durations. It checks the minimum deposit of ₹6,000 and the separate appeal and condonation numbers.

### 44. Saved public advertising rights and legacy applications follow distinct rules

The final advertisement rules save subsisting rights on public spaces or infrastructure approved before promulgation. They provide a separate three-month one-time application window for the defined legacy advertisements, with an express arrears condition. [Subsisting public or infrastructure rights saved](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-01-13.9747/pdf/#page=15) · [Legacy window and arrears](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-01-13.9747/pdf/#page=16)

**Lean** `the_advertisement_rules_distinguish_saved_public_rights_from_the_legacy_application_window` assumes the prior approval for the first case and eligible legacy status for the second. It checks the existence of the saved-right wording, the separate three-month window and the stated no-arrears condition.

### 45. The property-tax interest illustration uses historical dates

The catalogue detector flags dates in the illustration under section 150(3)(b). The enacted example supposes payment on 23 December 2023 and ends the last interest period on 22 December 2023. The Bengaluru Governance Act commenced in May 2025. The flagged dates are part of the worked example. [Payment date in the worked example](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=61) · [Interest date in the example](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=62) · [Later commencement date](https://www.lawstoreindia.in/_files/ugd/ddc1c8_da4157f207fe4202b069962f9d25cf6d.pdf#page=1)

**Lean** `the_tax_illustration_dates_precede_the_governance_acts_appointed_day` assumes the two example dates, their placement in the illustration and the appointed commencement date. It checks the sequence without treating the illustration as a general tax deadline.

## Reproduce

Save the manifest files with the listed names. For the focused sources, prepare text sidecars with `--- PDF N ---` markers for physical pages. The replay records source anchors, dates from pinned Gazettes, the five compensation bands and the title comparison. [Page-image observations](data/karnataka-services-and-governance/manual-evidence.csv) · [National replay directions](EXPANDED-AUDIT.md)

```sh
python vulnerabilities/tools/scan_karnataka_services_and_governance.py /path/to/india-law /path/to/source-pdfs vulnerabilities/data/karnataka-services-and-governance /tmp/karnataka-source-replay
python vulnerabilities/tools/scan_kerala_catalogue.py --state karnataka /path/to/catalogue-pdfs vulnerabilities/data/karnataka-services-and-governance /path/to/global-law/vulnerabilities/scripts /tmp/karnataka-catalogue-replay
```
