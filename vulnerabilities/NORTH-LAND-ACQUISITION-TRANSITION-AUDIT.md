# Uttar Pradesh and Rajasthan land-acquisition transitions

This audit checks the Uttar Pradesh municipal and housing acquisition laws, the Rajasthan Urban Improvement Act and its validation legislation, and decisions applying both legacy and current acquisition law. The source ledger distinguishes the live text, historic clauses, publisher differences and facts supplied by judicial records.

The 62 checks include 5 drafting defects or locator conflicts, 4 printed discrepancies, 4 legacy citations, 3 commencement checks, 32 procedural checks, 10 case-specific checks and 4 controls. Each Lean theorem states the result within its model and takes the cited transcriptions and case facts as premises.

## Uttar Pradesh municipal acquisition

### 1. The general municipal route still cites the 1894 Act after attempts at agreement

**Legacy citation.** Section 130 provides for State Government action when agreement cannot meet the stated immovable property or easement need. It names the Land Acquisition Act, 1894 and recognizes other applicable law. The 2013 Act separately repeals the 1894 Act subject to statutory savings. [Agreement and general compulsory route](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=90) · [Repeal and saving](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=47)

**Lean.** `general_municipal_compulsory_route_after_failed_agreement_names_old_act_or_other_law` checks the authority and the identity of the retained citation, with the legal applicability of either route left to the facts and savings.

### 2. A sanctioned improvement scheme has agreement and statutory acquisition routes

**Procedural check.** Section 365(1) authorizes purchase, leasing or exchange by agreement. Section 365(2) separately names acquisition under the 1894 Act as modified by the municipal chapter. [Section 365 routes](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=202)

**Lean.** `the_improvement_scheme_has_two_distinct_acquisition_routes` checks the two routes and the Act named for the statutory one. It assumes a sanctioned scheme.

### 3. Boundary changes and new land trigger republication on reconsideration

**Procedural check.** Section 361(2) requires republication when modifications to a returned scheme affect its boundaries or involve acquiring additional land. For other changes, it provides an exception where the State Government considers the modification insufficiently important. [Mandatory modifications and residual exception](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=201)

**Lean.** `changing_boundaries_or_adding_land_independently_requires_republication` checks each mandatory trigger and the materiality condition for the residual case. It assumes a returned and modified scheme.

### 4. An alteration that adds unsanctioned acquisition uses the separate-scheme procedure

**Procedural check.** Section 364(c) applies the earlier scheme procedure where an alteration involves land acquisition other than by agreement and the State Government has yet to sanction that acquisition. [Separate-scheme condition](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=202)

**Lean.** `adding_unsanctioned_land_without_agreement_uses_the_separate_scheme_procedure` checks the land addition, agreement and prior-sanction predicates.

### 5. The five-year municipal award clock has two scheme exceptions

**Procedural check.** Section 365(4) runs the ordinary five-year period from the section 363 notification to the making of awards and provides for cessation of the stated liabilities for incompletely acquired land. It excludes deferred street schemes and city expansion schemes from that clock. [Five-year rule and two exclusions](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=202)

**Lean.** `the_ordinary_municipal_award_clock_excludes_two_named_scheme_types` checks the named start locator, length and both express exclusions.

### 6. The two special municipal scheme types have an overall twenty-year limit

**Procedural check.** Sections 348(1)(aa) and 350(1-a) prescribe time limits, including extensions, capped at twenty years from the section 363 notification. [Deferred street cap](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=195) · [City expansion cap](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=196)

**Lean.** `the_deferred_street_and_city_expansion_scheme_caps_are_twenty_years` checks the caps for deferred street and city expansion schemes against the ordinary award-clock length.

### 7. A deferred-street owner can give notice after the execution window

**Procedural check.** Section 348(3) allows owner notice after publication of the scheme during the execution limit or within three years thereafter. [Owner’s notice timing](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=195)

**Lean.** `an_owner_notice_can_follow_the_deferred_street_execution_window` checks the three-year extension in a twenty-year example, with post-notification timing and ownership assumed.

### 8. The deferred-street owner’s notice triggers a separate acquisition or compensation process

**Procedural check.** Section 348(3) calls for acquisition before six months expire after the owner’s notice. On failure, compensation is determined by the tribunal identified in section 372. [Six-month acquisition step](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=195)

**Lean.** `a_deferred_street_owner_notice_starts_a_separate_six_month_acquisition_period` checks the six-month limit and the tribunal locator.

### 9. Two municipal savings branches identify different historical endpoints

**Control.** Section 365(4)’s first proviso uses 31 December 1973 for specified schemes continued from older Acts. The second branch substitutes ten years for five on covered section 363 notifications before the 1972 amendment. [Continued older schemes and 1973 date](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=202) · [Pre-amendment section 363 schemes and ten years](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=203)

**Lean.** `the_two_municipal_grandfathering_branches_use_different_clocks` checks the specified prior Act locators and the 1973 and ten-year alternatives, with applicability to the relevant legacy cohort supplied.

### 10. Two municipal editions give different extension duration wording

**Printed discrepancy.** The India Code section 365(4) proviso prints “by the year” for an extension ordered in advance for recorded reasons. The Gorakhpur publication prints “by one year”. The comparison identifies the different printed duration words. [India Code extension words](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=203) · [Gorakhpur extension words](https://www.gorakhpurnagarnigam.up.gov.in/Uttar-Pradesh-Uttarakhand-Municipal-Corporation-Act-1959.pdf#page=227)

**Lean.** `municipal_copies_differ_on_the_extension_duration_words` checks the two transcriptions.

### 11. Approved abandonment releases the stated liabilities where acquisition has yet to reach the award

**Procedural check.** Section 367-A allows abandonment with prior State Government approval and conditions. It releases the land and its owners and occupiers from the chapter’s liabilities where acquisition has yet to reach the award stage. [Abandonment condition](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=203)

**Lean.** `abandonment_removes_the_stated_liabilities_where_the_award_stage_was_unreached` checks approval and award timing as distinct conditions.

### 12. The single-member municipal tribunal provision retains an assessor-appointment proviso

**Drafting defect or locator conflict.** Section 373(1) provides a single Presiding Officer. The proviso to section 373(2) still specifies disqualifications for appointment as an assessor. The amendment’s transitional subsection separately explains why older panels appear in the record. [Single Presiding Officer](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=205)

**Lean.** `the_municipal_single_member_section_retains_an_assessor_qualification_proviso` checks the current member count and the continuing presence of the assessor language.

### 13. The historic municipal panel transition preserves the stage of a pending case

**Procedural check.** Section 373(5) permits a proceeding pending before a Chairman and two assessors immediately before the 1972 amendment to continue with the former Chairman as Presiding Officer, from the stage at which the constitution changes. [Pending-panel transition](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=205)

**Lean.** `the_municipal_transition_keeps_the_pending_case_with_the_new_single_member` checks the older panel size, new composition and successor role.

### 14. The High Court special-leave proviso still names the Chairman

**Drafting defect or locator conflict.** Section 381(1)(b) refers to refusal by the Chairman of the Tribunal. In the single-member scheme in section 373 as amended, the named office is Presiding Officer. [Special-leave refusal](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=207) · [Single member title](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=205)

**Lean.** `the_high_court_special_leave_proviso_uses_the_older_role_name` compares the role names in the two provisions. The legal treatment of a refusal by the serving officeholder requires construction.

### 15. The initial tribunal security and appellate deposit serve different steps

**Procedural check.** Section 372(1) conditions the acquisition claim on security fixed by the Tribunal, capped at ₹7,000. Section 381(3) separately conditions appeal on deposit of the money payable under the order appealed. [Initial costs security](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=205) · [Deposited money under the appealed order](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=207)

**Lean.** `the_initial_security_cap_and_appeal_deposit_use_different_rules` checks the initial cap and the separate fact of appellate payment.

### 16. A certificate and special leave are separate High Court routes

**Procedural check.** Section 381(1) provides for a tribunal certificate or High Court special leave. The special-leave proviso requires refusal of a certificate. Subsection (2) specifies legal, usage and substantial-error grounds. [Certificate branch](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=206) · [Leave branch and refusal](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=207)

**Lean.** `municipal_special_leave_has_a_refusal_prerequisite` checks certificate or leave conditioned on refusal, assuming an available statutory ground and the applicable deposit.

### 17. The municipal certificate and appeal clocks start at three distinct events

**Procedural check.** Section 381(5) gives thirty days from the tribunal decision to request a certificate, sixty days from certificate grant to appeal and sixty days from refusal to apply for special leave. [The three time provisions](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=207)

**Lean.** `the_municipal_appeal_clocks_do_not_share_one_start_event` checks the durations and starting events for the three applications.

### 18. The municipal appeal expressly imports two Limitation Act provisions

**Procedural check.** Section 381(5-A) expressly applies Limitation Act sections 5 and 12, with necessary adaptations, to an appeal or application under subsection (5). [Limitation Act provisions](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=207)

**Lean.** `the_municipal_appeal_clause_expressly_adopts_two_limitation_sections` checks the two numbered provisions.

### 19. The municipal award is treated as a court award under the 1894 Act

**Legacy citation.** Section 376 both imports the Second Schedule’s modifications and deems the Tribunal’s award a court award under the 1894 Act. The schedule prints the parent provision in its heading. [Tribunal award deeming clause](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=206) · [Second Schedule heading](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=300)

**Lean.** `the_municipal_tribunal_award_and_second_schedule_refer_to_the_1894_act` checks the schedule number and the identity of the named Act.

### 20. The schedule preserves existing acquisition instruments when replacing preliminary notice

**Procedural check.** Second Schedule paragraph 2(1) uses the first publication of municipal section 357 notice in place of publication under 1894 Act section 4(1), subject to an existing section 4 or section 6 instrument still being in force. [First publication of municipal notice](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=300) · [Prior instrument exception](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=301)

**Lean.** `substitution_of_the_municipal_preliminary_notice_preserves_existing_in_force_instruments` checks the initial municipal locator and the express exception.

### 21. Deferred street valuation and declaration use notices by different parties

**Procedural check.** Second Schedule paragraph 10(1)(a) refers to the owner’s section 348(3) notice for the stated valuation substitution. Paragraph 2(2) names the Corporation’s section 348(4) notice for a declaration substitute on the route under that subsection and section 363 notification for other improvement schemes. [Valuation owner-notice locator](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=302) · [Declaration substitute](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=301) · [Own-property owner request and notice of intention](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=195)

**Lean.** `the_deferred_street_valuation_notice_and_declaration_notice_have_distinct_locators` checks the two different deferred-street locators and the separate ordinary declaration locator.

### 22. A municipal valuation provision misdates the Act at two building-permission locators

**Drafting defect or locator conflict.** Second Schedule paragraph 10(3)(c) names the Nagar Mahapalika Adhiniyam, 1958 while using permissions from sections 348(1)(b) and 350(4). The Act bearing those sections is the 1959 Act. [Schedule II paragraph 10(3)(c) prints 1958](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=303) · [Principal Act heading](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=195)

**Lean.** `a_municipal_valuation_clause_misdates_its_own_act` checks the printed title year against the principal Act year and preserves the two section addresses in the transcription.

### 23. The schedule’s valuation insertion repeats the solatium subsection label

**Drafting defect or locator conflict.** Paragraph 3 of the Second Schedule identifies 1894 Act section 23(2) as the provision for fifteen per cent solatium in the legacy text. Paragraph 10(3) directs addition at the end of section 23 of a valuation provision itself labeled (2). The printed instructions therefore assign the same address to two different subjects if applied literally. [Existing section 23(2) solatium locator](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=301) · [Paragraph 10(3) labels its new valuation provision (2)](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=302)

**Lean.** `verbatim_insertion_of_the_municipal_valuation_subsection_reuses_the_solatium_label` compares the two printed labels. The treatment of either subsection in a specific award depends on legal construction and the applicable version.

### 24. The schedule adds an urgency subsection numbered (4), a label used in the external Act

**Drafting defect or locator conflict.** Second Schedule paragraph 5(2) says to add subsections (4), (5) and (6) to section 17. Its subsection (4) extends powers to land certified unhealthy. The 1991 Uttar Pradesh validation enactment separately addresses an existing section 17(4) about dispensing with the section 5-A hearing. [Added subsection (4) with unhealthy certificate](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=301) · [Existing section 17(4) and hearing dispensation](https://prsindia.org/files/bills_acts/acts_states/uttar-pradesh/1991/1991UP5.pdf#page=3)

**Lean.** `the_added_municipal_urgency_labels_include_the_existing_subsection_4_number` checks the overlapping label. The result is a literal drafting comparison and assumes neither provision displaces the other by construction.

### 25. The local claimant-cost provision uses a solatium exclusion

**Procedural check.** Second Schedule paragraph 3 adds an award item for reasonable expenses of a person entitled to compensation who is outside the stated solatium entitlement. It also permits the Collector to disallow extravagant claims in whole or in part. [Claimant expense wording and separate disallowance](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=301)

**Lean.** `the_municipal_costs_addition_has_a_separate_solatium_condition` checks the entitlement conditions while taking Collector assessment of allowable costs as a separate step.

### 26. Recent improvements enter valuation only under the stated good-faith exception

**Procedural check.** Second Schedule paragraph 10(3)(d) disregards a value increase from an owner’s or predecessor’s improvement within two years of the valuation date unless the improvement was made in good faith and without contemplating acquisition. [Recent improvements exception](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=303)

**Lean.** `recent_owner_improvements_need_good_faith_and_no_acquisition_contemplation` checks the two-year branch with independent good-faith and contemplation inputs.

### 27. Schedule paragraph 6 uses payment and delivery for municipal vesting

**Procedural check.** The clause numbered 17-A directs the Collector to make over charge of the land after acquisition costs are paid. The land thereupon vests in the Corporation, which remains liable for further acquisition costs. [Payment, delivery and vesting](https://indiacode.gov.in/server/api/core/bitstreams/5a8b9c5d-83fe-450f-ae4c-9e7894ace49c/content#page=302)

**Lean.** `the_corporation_vesting_route_turns_on_cost_payment_and_delivery` checks payment and delivery as separate steps in the stated vesting rule.

### 28. The Uttar Pradesh validation window includes its first date and excludes the last

**Commencement check.** Act 5 of 1991 adds to section 17(4) a proviso for a section 4(1) Gazette notification on or after 24 September 1984 and before 11 January 1989. [Exact statutory date window](https://prsindia.org/files/bills_acts/acts_states/uttar-pradesh/1991/1991UP5.pdf#page=3)

**Lean.** `the_up_validation_amendment_has_an_inclusive_start_and_exclusive_end` checks one date immediately before, at and immediately after each boundary.

### 29. The same-day declaration proviso was inserted with a deemed 1984 date

**Commencement check.** The February 1991 enactment deems the proviso inserted on 24 September 1984. Within its stated window it permits a same-day declaration where the appropriate Government has directed under that subsection that section 5-A does not apply. [Deemed insertion](https://prsindia.org/files/bills_acts/acts_states/uttar-pradesh/1991/1991UP5.pdf#page=3)

**Lean.** `the_up_same_day_declaration_clause_uses_a_deemed_date_and_an_urgency_direction` checks retrospective date ordering and the separate hearing-dispensation predicate.

## Uttar Pradesh Housing Board acquisitions

### 30. Housing scheme publication requires repeated notice and a Hindi newspaper

**Procedural check.** Section 28 requires weekly publication for three consecutive weeks in the Gazette and two daily newspapers circulated in the scheme area, including at least one Hindi newspaper. [Section 28 publication requirements](https://indiacode.gov.in/server/api/core/bitstreams/b38ec28c-d6b6-4b82-8c14-0e2fab2f5771/content#page=15)

**Lean.** `the_housing_scheme_public_notice_uses_multiple_publications_and_a_hindi_newspaper` checks the stated week and newspaper counts and the language condition with Gazette publication assumed.

### 31. Individual housing notice and objections have separate service clocks

**Procedural check.** Section 29 measures six weeks from first publication for service of the individual notice. Section 30 gives local authorities sixty days from receipt of the published notice copy and individual recipients thirty days from service. [Individual service clock](https://indiacode.gov.in/server/api/core/bitstreams/b38ec28c-d6b6-4b82-8c14-0e2fab2f5771/content#page=16)

**Lean.** `the_housing_individual_notice_and_objection_periods_start_at_different_events` checks the separate periods and the event that starts the section 29 clock.

### 32. A housing scheme’s start depends on sanction and appeal

**Procedural check.** Section 32(5) uses the Gazette notification date for State Government sanction. A Board-sanctioned scheme without an appeal starts after the thirty-day expiry. An appealed scheme maintained with or without alteration follows the appellate notification rule. [Scheme effective dates](https://indiacode.gov.in/server/api/core/bitstreams/b38ec28c-d6b6-4b82-8c14-0e2fab2f5771/content#page=17)

**Lean.** `housing_scheme_effective_date_depends_on_sanction_and_appeal` checks the three effective-date routes, limited to a sanctioned scheme and a successful continuation on appeal.

### 33. A Housing Board owner notice can be met by instituting proceedings

**Procedural check.** Section 23(3)(b) directs acquisition by agreement or institution of proceedings within six months of a qualifying owner notice. It provides for compensation on failure. [Six months and either route](https://indiacode.gov.in/server/api/core/bitstreams/b38ec28c-d6b6-4b82-8c14-0e2fab2f5771/content#page=13)

**Lean.** `a_housing_deferred_street_owner_demand_can_be_met_by_instituting_proceedings` checks that institution of proceedings can satisfy the modeled step even without acquisition by agreement. It assumes further acquisition proceeds as required.

### 34. The Housing Board has two advance notices for deferred street acquisition

**Procedural check.** Section 23(3)(c) prescribes fifteen days for a property where the Board received an owner demand, and six months for other property. [Fifteen days or six months](https://indiacode.gov.in/server/api/core/bitstreams/b38ec28c-d6b6-4b82-8c14-0e2fab2f5771/content#page=13)

**Lean.** `the_housing_board_uses_different_advance_notices_depending_on_owner_demand` checks the period selected for each owner-demand input.

### 35. The Housing Act incorporates the old acquisition provisions despite a prior betterment levy

**Legacy citation.** Section 55 uses the 1894 Act as amended for Uttar Pradesh, subject to the schedule’s modifications. Subsection (2) expressly allows a later acquisition despite a prior betterment levy. [Housing acquisition authority and betterment levy](https://indiacode.gov.in/server/api/core/bitstreams/b38ec28c-d6b6-4b82-8c14-0e2fab2f5771/content#page=28)

**Lean.** `the_housing_legacy_acquisition_clause_does_not_treat_betterment_levy_as_a_bar` checks the old Act identity and the treatment of the levy under the printed clause.

### 36. The housing schedule uses different initial and declaration substitutes

**Procedural check.** Schedule paragraph 2 uses sections 28 and 31(3)(a) for the preliminary step and section 23(3)(c) or the specified section 32 notifications for the declaration. It also separately deals with instruments already in force. [Preliminary substitution addresses](https://indiacode.gov.in/server/api/core/bitstreams/b38ec28c-d6b6-4b82-8c14-0e2fab2f5771/content#page=44)

**Lean.** `housing_schedule_notice_substitution_uses_different_local_addresses` checks the local locator sets for the two stages.

### 37. The Housing schedule’s urgency changes include a fifteen-day route

**Procedural check.** Paragraph 3 lets the Collector take possession before an award after the stated fifteen days when the State Government directs expedition. It expressly omits the parent Act’s section 17(4). [Expedited possession](https://indiacode.gov.in/server/api/core/bitstreams/b38ec28c-d6b6-4b82-8c14-0e2fab2f5771/content#page=44)

**Lean.** `the_housing_urgency_schedule_has_a_fifteen_day_route_and_an_express_omission` checks the duration and omitted subsection, assuming the State direction and other required facts.

### 38. Chandra Shekhar found that the affected parcel lacked effective notice

**Case-specific check.** The Supreme Court found both parcel numbers missing from the scheme’s public notice and no individual notices served on the respondents. It upheld the finding of vitiated procedure for khasra 673. An entry in favour of another person in the revenue record did not answer the absence of notice on that case record. [Missing plots and individual notices](https://api.sci.gov.in/supremecourt/2015/42968/42968_2015_4_12_51148_Judgement_05-Mar-2024.pdf#page=6) · [Holding on khasra 673](https://api.sci.gov.in/supremecourt/2015/42968/42968_2015_4_12_51148_Judgement_05-Mar-2024.pdf#page=7)

**Lean.** `the_chandra_shekhar_record_had_neither_public_parcel_notice_nor_individual_notice` checks the two notice facts used in the decision and an illustrative public-notice control.

### 39. The Court used the 2013 compensation route and dispensed with assessment in the particular case

**Case-specific check.** In Chandra Shekhar the Court directed compensation under section 24(1) of the 2013 Act for the parcel with an unfinished acquisition. It dispensed with the Chapter II study procedure because the land had already been used for the notified purpose and the study would delay compensation. The Court separately directed an opportunity for objections. [Section 24(1) compensation and assessment direction](https://api.sci.gov.in/supremecourt/2015/42968/42968_2015_4_12_51148_Judgement_05-Mar-2024.pdf#page=8)

**Lean.** `the_chandra_shekhar_directions_use_section_24_while_dispensing_with_the_assessment` checks the two directions, with the case’s pending-acquisition record and public use as premises.

### 40. The Court’s housing directions run separate notice, objection and payment clocks

**Case-specific check.** The Court directed notice for both listed parcels within six weeks, allowed four weeks to object, and required the award to be held in a nationalized bank fixed deposit pending the title dispute. It required release within four weeks of final adjudication to whoever is found entitled. [Notice and objections](https://api.sci.gov.in/supremecourt/2015/42968/42968_2015_4_12_51148_Judgement_05-Mar-2024.pdf#page=8) · [Fixed deposit and release after title](https://api.sci.gov.in/supremecourt/2015/42968/42968_2015_4_12_51148_Judgement_05-Mar-2024.pdf#page=9)

**Lean.** `the_chandra_shekhar_directions_separate_notice_objections_and_title_release` checks the three periods and the separately stated deposit condition.

### 41. Tejumal applied the amended compensation regime and made a parcel-specific deduction

**Case-specific check.** The Supreme Court used compensation-law benefits under the 1984 amendment for the board acquisition in Tejumal, following Savitri Cairae and awarding thirty per cent solatium, interest and additional compensation. It selected a twenty-five per cent development deduction on that record and explained that development deductions vary by the property and work needed. [1984 benefits granted following Savitri Cairae](https://api.sci.gov.in/jonew/judis/19295.pdf#page=2) · [Case-specific twenty-five per cent](https://api.sci.gov.in/jonew/judis/19295.pdf#page=3)

**Lean.** `the_tejumal_case_uses_the_amended_compensation_regime_and_a_case_specific_deduction` checks the amendment year, solatium percentage and deduction selected in the case. The modeled figure depends on that case record.

## Rajasthan acquisition and its substituted transition

### 42. Rajasthan’s 1990-titled validation Act is numbered in 1995 and substitutes text from 1987

**Commencement check.** The Gazette published Act 5 of 1995 on 6 April 1995 under the short title Rajasthan Urban Improvement (Amendment and Validation) Act, 1990. Section 2 deems the substitution of section 60-A effective on 1 August 1987. [Short title and Gazette publication](https://indiacode.gov.in/server/api/core/bitstreams/f9f57195-6a7f-4f4b-a5ac-62ff9bdd9df4/content#page=1) · [Deemed substitution date](https://indiacode.gov.in/server/api/core/bitstreams/f9f57195-6a7f-4f4b-a5ac-62ff9bdd9df4/content#page=2)

**Lean.** `the_rajasthan_amendments_short_title_year_numbering_year_and_deemed_date_differ` checks the title year, enactment numbering and deemed substitution ordering from the Gazette scan.

### 43. The Rajasthan compilation carries an older scope formula for section 60-A(1)

**Printed discrepancy.** Both India Code principal publications show the 1987 formula based on pendency at commencement. Act 5 of 1995 substituted a formula naming matters pending between 24 September 1984 and 31 July 1987. The 2024 Supreme Court reproduction follows the dated formula for this part. [Earlier commencement-based formulation](https://indiacode.gov.in/server/api/core/bitstreams/bf29df55-f41d-454c-95da-f3c815b888dd/content#page=87) · [The alternate publication also uses commencement](https://indiacode.gov.in/server/api/core/bitstreams/a6a6228f-ddbd-4ad9-979a-c9ba2f286659/content#page=86) · [Substituted interval](https://indiacode.gov.in/server/api/core/bitstreams/f9f57195-6a7f-4f4b-a5ac-62ff9bdd9df4/content#page=2) · [Court’s dated version](https://api.sci.gov.in/supremecourt/2010/3369/3369_2010_15_1502_58012_Judgement_13-Dec-2024.pdf#page=52)

**Lean.** `the_compilation_uses_a_different_pending_matters_formula_from_the_substitution` compares the two textual conditions and checks the interval stated in the substituting Act.

### 44. The substituted transition changes the historic valuation notice locator

**Printed discrepancy.** The principal compilation’s section 60-A(5) uses an earlier section 53(6)(b) Gazette notice. The substituting Act uses the former notice under section 52(2), and the 2024 Supreme Court reproduction uses that locator. [Older valuation locator](https://indiacode.gov.in/server/api/core/bitstreams/bf29df55-f41d-454c-95da-f3c815b888dd/content#page=88) · [Replacement valuation locator](https://indiacode.gov.in/server/api/core/bitstreams/f9f57195-6a7f-4f4b-a5ac-62ff9bdd9df4/content#page=3) · [Court quotation of replacement locator](https://api.sci.gov.in/supremecourt/2010/3369/3369_2010_15_1502_58012_Judgement_13-Dec-2024.pdf#page=54)

**Lean.** `the_replacement_changes_the_notice_used_for_historic_market_value` checks the two distinct section and subsection numbers with pendency of a qualifying matter assumed.

### 45. Section 60-A saves prior steps against a specific inconsistency challenge

**Procedural check.** The substituted subsection (1) protects prior actions done under and in accordance with the old State Act from reopening on the stated variance ground alone. It directs subsequent steps under the 1894 Act subject to the rest of section 60-A. [Protection against a stated variance ground](https://indiacode.gov.in/server/api/core/bitstreams/f9f57195-6a7f-4f4b-a5ac-62ff9bdd9df4/content#page=2) · [Later step clause](https://api.sci.gov.in/supremecourt/2010/3369/3369_2010_15_1502_58012_Judgement_13-Dec-2024.pdf#page=53)

**Lean.** `the_rajasthan_transition_protects_prior_steps_on_a_specified_ground` checks the prior-text, date and specified-ground predicates. Pendency in the relevant interval is assumed.

### 46. Earlier payments are credited against the later amount

**Procedural check.** The substituted subsection (2) provides for the amount of compensation or interest under the specified legacy Act for a pending matter and directs deduction or adjustment of money paid before 1 August 1987. [Credit against the amount](https://indiacode.gov.in/server/api/core/bitstreams/f9f57195-6a7f-4f4b-a5ac-62ff9bdd9df4/content#page=2)

**Lean.** `the_rajasthan_transition_adjusts_prior_money_against_the_later_amount` checks the arithmetic with an example award and credited prior payment.

### 47. The transition maps two Rajasthan notices into different Central Act instruments

**Procedural check.** The substituted subsection (3) deems old Rajasthan section 52(2) or (1) notices to be the notification under 1894 Act section 4(1) or the declaration under section 6(1), respectively. It gives one or two years from 1 August 1987 for the declaration or award respectively. [Conversion and different clocks](https://indiacode.gov.in/server/api/core/bitstreams/f9f57195-6a7f-4f4b-a5ac-62ff9bdd9df4/content#page=2) · [Section 4 or section 6 conversion](https://api.sci.gov.in/supremecourt/2010/3369/3369_2010_15_1502_58012_Judgement_13-Dec-2024.pdf#page=53)

**Lean.** `the_rajasthan_transition_assigns_two_successor_instruments_and_two_deadlines` checks the old and successor instrument addresses and their separate period lengths.

### 48. The Rajasthan protection from a nonpayment challenge requires timely tender and payment

**Procedural check.** Under substituted section 60-A(4), earlier vesting or possession is protected against the specified nonpayment challenge subject to tender and payment within six months of 1 August 1987. [Six-month condition](https://indiacode.gov.in/server/api/core/bitstreams/f9f57195-6a7f-4f4b-a5ac-62ff9bdd9df4/content#page=3)

**Lean.** `the_rajasthan_nonpayment_shield_is_conditional_on_six_month_tender_and_payment` checks the conditional nonpayment protection with earlier vesting or possession held as a separate premise.

### 49. Section 60-A(6) identifies different subjects in the 1995 Gazette and the Court’s quotation

**Printed discrepancy.** The 1995 substitution labels the pending appeals and disputes provision subsection (6). The published text of Rajasthan Finance Act 4 of 2007 section 25 directs insertion after (5), using (6) for freehold and leasehold transfer and (7) for conversion. The 2024 judgment quotes the transfer text under (6). A literal insertion without a separate deletion or reconciliation repeats (6). The judgment’s payment reasoning applies subsection (4). [Pending appeal and dispute rule at (6)](https://indiacode.gov.in/server/api/core/bitstreams/f9f57195-6a7f-4f4b-a5ac-62ff9bdd9df4/content#page=3) · [Published section 25 insertion](https://www.legitquest.com/act/rajasthan-finance-act-2007/3A7E) · [Freehold and leasehold rule at (6) in the reproduction](https://api.sci.gov.in/supremecourt/2010/3369/3369_2010_15_1502_58012_Judgement_13-Dec-2024.pdf#page=54)

**Lean.** `the_pending_appeal_and_freehold_passages_use_the_same_subsection_number_in_two_sources` checks the overlapping number while keeping the two subjects and the provisions used in the decision distinct.

### 50. The validation clause is a separate section of the amending Act

**Control.** Act 5 of 1995 section 2 substitutes section 60-A. Section 3 separately validates actions taken under and in accordance with the old Act’s acquisition provisions. That condition appears in the Gazette even though the Court quotes the validation language alongside section 60-A. [Section 2 substitution](https://indiacode.gov.in/server/api/core/bitstreams/f9f57195-6a7f-4f4b-a5ac-62ff9bdd9df4/content#page=1) · [Separate validation clause](https://indiacode.gov.in/server/api/core/bitstreams/f9f57195-6a7f-4f4b-a5ac-62ff9bdd9df4/content#page=3)

**Lean.** `validation_is_a_separate_enacting_clause_after_the_substitution` checks the distinct enacting addresses. It assumes the prior action meets the condition stated in section 3.

### 51. The ordinary Trust transfer follows acquisition, possession and payment

**Procedural check.** The Rajasthan section 52 transfer clause uses acquisition, taking possession and payment of the compensation amount, interest and other charges. The proviso provides separately for specified no-recovery transfers. [Transfer after possession and payment](https://indiacode.gov.in/server/api/core/bitstreams/bf29df55-f41d-454c-95da-f3c815b888dd/content#page=72)

**Lean.** `ordinary_rajasthan_trust_transfer_requires_possession_and_the_stated_sums` checks the ordinary route’s possession and payment gates separately.

### 52. The Rajasthan transfer proviso gives two no-recovery routes

**Procedural check.** The proviso covers urgent improvement when the State Government is satisfied that immediate need exists. It separately covers qualifying free allotment, including the listed communities and tenancies. [Urgent improvement or qualifying free allotment](https://indiacode.gov.in/server/api/core/bitstreams/bf29df55-f41d-454c-95da-f3c815b888dd/content#page=72)

**Lean.** `the_rajasthan_trust_transfer_has_two_independent_no_recovery_routes` checks that either stated ground can independently meet the modeled exception.

### 53. The Rajasthan 1987 amendment renumbered the transfer provision

**Control.** The principal publication records that the former section 52(7) became subsection (2) in 1987. The 2024 Nangli Kota decision discusses historic transfer under the old subsection (7). [Former subsection renumbered as (2)](https://indiacode.gov.in/server/api/core/bitstreams/bf29df55-f41d-454c-95da-f3c815b888dd/content#page=72) · [Former transfer address as applied](https://api.sci.gov.in/supremecourt/2010/3369/3369_2010_15_1502_58012_Judgement_13-Dec-2024.pdf#page=57)

**Lean.** `the_rajasthan_1987_amendment_renumbered_the_land_transfer_subsection` matches the two versioned addresses.

### 54. The Rajasthan edition prints former compensation section 53 as omitted material

**Control.** The old compensation section appears under the heading section 53, with an editorial note that Rajasthan Act 29 of 1987 omitted it. The placement is relevant to citation extraction and to distinguishing the prior compensation route from current sections. [Former section 53 marked omitted](https://indiacode.gov.in/server/api/core/bitstreams/bf29df55-f41d-454c-95da-f3c815b888dd/content#page=81)

**Lean.** `the_rajasthan_compilation_prints_the_earlier_compensation_section_as_omitted_text` checks the printed section number and the omission marker.

### 55. The Rajasthan decision records missing personal service and locality posting

**Case-specific check.** The Supreme Court found that the State’s notice under former section 52(2) was neither individually served on the affected owners nor posted in a conspicuous place in the locality. [Individual service and posting findings](https://api.sci.gov.in/supremecourt/2010/3369/3369_2010_15_1502_58012_Judgement_13-Dec-2024.pdf#page=40)

**Lean.** `the_nangli_kota_decision_records_two_missing_notice_steps` checks the two procedural facts supplied by the case record.

### 56. The Nangli Kota compensation deposit fell long after the transition period

**Case-specific check.** The Court recorded a compensation deposit on 31 December 1997 and treated the six-month period under section 60-A(4) as running from 1 August 1987. It rejected the explanation that parallel proceedings justified the delay. [Actual deposit date](https://api.sci.gov.in/supremecourt/2010/3369/3369_2010_15_1502_58012_Judgement_13-Dec-2024.pdf#page=52) · [Six months from 1 August 1987](https://api.sci.gov.in/supremecourt/2010/3369/3369_2010_15_1502_58012_Judgement_13-Dec-2024.pdf#page=55)

**Lean.** `the_nangli_kota_deposit_was_later_than_the_six_month_point` checks the ordering of the deposit and the six-month point using those transcribed dates.

### 57. The Rajasthan Court disposition relied on late payment and unfair procedure

**Case-specific check.** The Court found the section 52(1) notification invalid for missed payment under section 60-A(4) and an unfair acquisition process, including transfer before deposit under the historic section 52(7). It dismissed the appeals. [Payment and procedural grounds](https://api.sci.gov.in/supremecourt/2010/3369/3369_2010_15_1502_58012_Judgement_13-Dec-2024.pdf#page=57) · [Disposition](https://api.sci.gov.in/supremecourt/2010/3369/3369_2010_15_1502_58012_Judgement_13-Dec-2024.pdf#page=58)

**Lean.** `the_nangli_kota_outcome_combines_the_payment_and_procedure_findings` checks that the modeled case includes the late-payment and procedural findings and the reported disposition.

## Central transition and case-specific compensation

### 58. Court-stay periods can change the effective age of a legacy award

**Procedural check.** The Constitution Bench in Indore excludes periods covered by court interim orders when computing the relevant five-year period under section 24(2). A six-year elapsed period with eighteen months excluded yields an effective period shorter than five years. [Exclusion of interim-order periods](https://api.sci.gov.in/supremecourt/2016/8700/8700_2016_3_1501_21394_Judgement_06-Mar-2020.pdf#page=318)

**Lean.** `exclusion_of_an_interim_order_can_change_the_effective_award_age` checks that controlled example in months. It assumes the stated interval qualifies for exclusion and holds the other lapse predicates fixed.

### 59. Tender and refusal matter to the Indore nonpayment analysis

**Case-specific check.** Indore treats a valid tender under section 31(1) of the 1894 Act as discharging the stated payment obligation in the lapse inquiry. An owner who refused that tender cannot obtain lapse on the nonpayment ground merely because money remains undisbursed. [Tender rule](https://api.sci.gov.in/supremecourt/2016/8700/8700_2016_3_1501_21394_Judgement_06-Mar-2020.pdf#page=317) · [Refusal rule](https://api.sci.gov.in/supremecourt/2016/8700/8700_2016_3_1501_21394_Judgement_06-Mar-2020.pdf#page=318)

**Lean.** `indore_uses_tender_and_refusal_in_the_nonpayment_analysis` checks the tender-and-refusal case with an otherwise valid tender supplied as a premise.

### 60. The Delhi metro case kept the acquisition because possession had already been taken

**Case-specific check.** The Supreme Court’s July 2023 application of Indore recorded that possession had been taken on 19 January 2006. It therefore held that section 24(2) did not apply in that case despite nonpayment. [Possession and nonpayment finding](https://api.sci.gov.in/supremecourt/2022/7569/7569_2022_11_1501_44952_Judgement_13-Jul-2023.pdf#page=5)

**Lean.** `the_2023_delhi_metro_application_keeps_the_acquisition_with_prior_possession` checks the exact possession and payment fact pattern under the controlling conjunctive test.

### 61. The Delhi metro and Uttar Pradesh housing cases direct compensation under different regimes

**Case-specific check.** The Delhi metro Court preserved the old acquisition and directed payment of the unpaid award under the 1894 Act. Chandra Shekhar, on a parcel still under acquisition when the new law began, directed assessment under section 24(1) of the 2013 Act. [Payment of the 1894 Act award](https://api.sci.gov.in/supremecourt/2022/7569/7569_2022_11_1501_44952_Judgement_13-Jul-2023.pdf#page=12) · [2013 Act compensation direction](https://api.sci.gov.in/supremecourt/2015/42968/42968_2015_4_12_51148_Judgement_05-Mar-2024.pdf#page=8)

**Lean.** `the_delhi_metro_and_up_housing_decisions_use_different_compensation_regimes` compares the two case-specific choices of compensation regime given their different records.

## The reference in Rajasthan’s ordinary compulsory acquisition route

### 62. Rajasthan’s principal acquisition clause still names Central Act 1 of 1894

**Legacy citation.** Section 52(1) as printed in both repositories’ editions sends State acquisition for improvement and other statutory purposes to Central Act 1 of 1894. The 2013 Act’s repeal and savings apply on their own terms, and historic sections 52 and 60-A have separate transition conditions. [Principal compulsory-acquisition authority](https://indiacode.gov.in/server/api/core/bitstreams/bf29df55-f41d-454c-95da-f3c815b888dd/content#page=71) · [Alternate compulsory-acquisition wording](https://indiacode.gov.in/server/api/core/bitstreams/a6a6228f-ddbd-4ad9-979a-c9ba2f286659/content#page=70) · [Central repeal and savings](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=47)

**Lean.** `rajasthans_ordinary_trust_acquisition_power_still_prints_the_old_central_act` checks the named Act number and year against the later Act, leaving the interaction with savings and construction to the applicable facts and law.

## Coverage and reproduction

The [sector-specific follow-up](SECTOR-LAND-ACQUISITION-AUDIT.md) verifies twenty additional rows from the catalogue for six acts in Maharashtra and Uttar Pradesh.

The nationwide replay screened 102,255 pinned Git records with the Global Law inclusion predicate. The exact title screen flagged 363 mentions in 209 Git documents. The official India Code cache supplied 70,908 searchable section records and 214 mentions in 180 records. The hit ledgers include historical, transitional and operative references as candidates. This pass verified the nine PDF pages and ten title mentions carried forward from the Uttar Pradesh and Rajasthan arbitration audit.

The principal-source part of the audit covers the identified Uttar Pradesh and Rajasthan schemes and the cited judicial and statutory comparisons. The authoritative 1995 Gazette establishes the historic substitution. The Finance Act comparison uses a reported copy of section 25, alongside the separate judicial quotation. Legal effects of the competing clause labels and other Gazette amendments may require further source or case-specific review.

Download the exact files listed in the manifest and extract layout text with physical page delimiters `--- PDF N ---`. Use plain text extraction for the 1991 Uttar Pradesh amendment, whose layout extraction interleaves the margin. The layout observations record visually confirmed words where the PDF text layer drops them. The exact-title screen retains its per-collection stream hashes.

```sh
python vulnerabilities/tools/scan_north_land_acquisition.py \
  /path/to/india-corpus /path/to/global-law/vulnerabilities/scripts \
  /path/to/india-code-catalogue /path/to/sources \
  vulnerabilities/data/north-land-acquisition /path/to/results
```

[Lean proofs](lean/IndiaNorthLandAcquisition.lean) · [Pinned sources](data/north-land-acquisition/sources.csv) · [PDF coverage](data/north-land-acquisition/pdf-coverage.csv) · [Checked text anchors](data/north-land-acquisition/checked-anchors.csv) · [Numbered units](data/north-land-acquisition/numbered-units.csv) · [Visual observations](data/north-land-acquisition/manual-evidence.csv) · [Prior PDF queue](data/north-land-acquisition/prior-pdf-references.csv) · [Pinned corpus hits](data/north-land-acquisition/corpus-references.csv) · [Catalogue hits](data/north-land-acquisition/catalogue-references.csv)
