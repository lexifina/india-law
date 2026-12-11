# End-of-life vehicle and scrapping-facility audit

Review cutoff 10 December 2026. This pass adds 51 source-verified findings and checks on India's environmental end-of-life vehicle rules, motor-vehicle scrapping-facility rules and automated-testing amendments. It compares the 2025 environmental rules, the March 2026 proposal and November 2026 Gazette, the separate 2021 operating registration regime and enacted amendments, and dated government and court records. [Lean module](lean/IndiaEndOfLifeVehicles.lean)

The audit uses Global Law's pinned-source method to check statutory addresses, schedules, timing and authority against the official Gazettes. It indexes the principal rules and forms and the selected published amendment instructions. The related CAQM directions, Court orders and Parliamentary answer have narrower regional, temporal or reporting scope, as identified in each case. [Source manifest](data/end-of-life-vehicles/sources.csv) · [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md)

Lean works from source transcriptions and explicitly stated assumptions. The review records documentary differences and examples. Filing success, certificate trading and the status of individual vehicles or registrants require factual verification. The court-order checks identify what the specified orders say on their dates.

## Principal environmental rules

### 1. Both steel-target tables print 2023–34 in the 2033–34 sequence

**Malformed schedule row.** The principal Gazette prints 2023–34 in both the transport and non-transport tables, between 2032–33 and 2034–35. Both March draft tables repeat that label. The November amendment concerns producer closure and steel scrap eligibility. The expected adjacent fiscal year is inferable from the sequence. [Enacted non-transport table](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=30) · [Enacted transport table](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=31) · [Draft non-transport table](https://moef.gov.in/storage/tender/1775019562.pdf#page=16) · [Draft transport table](https://moef.gov.in/storage/tender/1775019562.pdf#page=17) · [November Gazette](https://egazette.gov.in/WriteReadData/2026/278144.pdf#page=3)

**Lean** `both_enacted_steel_tables_misprint_the_first_year_of_the_same_row` assumes the two printed labels, transcribed as start and end years, and the fiscal year determined from the neighbouring rows. It verifies that both errors are the same and differ from the inferred label.

### 2. The 2031–32 non-transport base year loses its second half in the enacted table

**Incomplete schedule field.** The non-transport row for 2031–32 refers to steel used in vehicles in “2011-”. The March draft prints 2011–12 at that position. The final November amendment does not replace the table. [Enacted incomplete base](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=30) · [Draft base ends in 12](https://moef.gov.in/storage/tender/1775019562.pdf#page=16) · [November amendment without a schedule substitution](https://egazette.gov.in/WriteReadData/2026/278144.pdf#page=3)

**Lean** `the_draft_supplies_the_second_base_year_missing_from_the_enacted_row` assumes the printed empty end-year value and the complete draft value, read as two parts of one fiscal-year label. It verifies the missing end year and shared initial year. The draft is evidence of the proposed correction.

### 3. The first steel targets use 15- and 20-year lookbacks

**Quantitative check.** For FY 2025–26 the transport table uses 8% of steel from FY 2010–11 and the non-transport table uses 8% from FY 2005–06. The longer-run formulas continue to use different prior-year intervals. [Non-transport first row](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=30) · [Transport first row](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=31)

**Lean** `the_transport_and_non_transport_targets_start_from_different_base_years` assumes an in-scope vehicle class and 1,000 kg in the applicable historical base. It verifies the two base years and an illustrative 80 kg target. The actual weight is source data for each producer.

### 4. The tables specify a percentage and a four-year horizon for carry-forward

**Timing check.** Both table notes allow 30% of a year's EPR target to carry forward to the subsequent four financial years. The allowance concerns the target, rather than the validity period of an individual certificate. [Non-transport carry-forward note](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=30) · [Transport carry-forward note](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=31)

**Lean** `the_schedule_limits_the_share_and_horizon_of_carry_forward` assumes an original 1,000 kg target in FY 2025–26 under either table. It checks 300 kg and the fourth subsequent financial year, FY 2029–30.

### 5. The schedule adds a collection responsibility when credits are unavailable

**Compliance check.** Schedule paragraph 7 directs producers to obtain credits made available by registered facilities. If credits are unavailable with those facilities, it also assigns responsibility for collection to the producer. The provision addresses collection alongside fulfilment of the target. [Schedule paragraph 7](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=30)

**Lean** `the_collection_duty_in_the_schedule_turns_on_certificate_availability` assumes the schedule's availability condition and a producer subject to it. It checks when the extra collection responsibility is triggered.

### 6. The annual declaration and the annual return have different clocks

**Calendar check.** Rule 4(1)(viii) requires a declaration of current-year EPR obligations by 30 April. Rule 4(1)(vii) requires Form 1 by 30 June for the previous year. The November notification leaves these addresses in the principal text. [Current declaration and prior return dates](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=23) · [Final changes concern rules 4(6) and 9(2)](https://egazette.gov.in/WriteReadData/2026/278144.pdf#page=3)

**Lean** `the_producer_declaration_and_annual_return_use_distinct_periods_and_deadlines` assumes the ordinary calendar wording and the year of a return under rule 4(1)(vii). It checks the date order and the prior-year period for the annual return.

### 7. The first June online deadline falls within the portal establishment period

**Transition check.** The notices make the rules operative from 1 April 2025. Rule 16 measures the six-month portal establishment period from January publication. The producer's ordinary June return nevertheless uses that portal. The two calendar provisions can therefore overlap during the first years' transition. [2025 commencement](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=21) · [Online return by June](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=23) · [Portal window from publication](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=29)

**Lean** `the_first_june_online_return_precedes_the_outer_portal_rollout_month` assumes an ordinary June return falling due in the first year and month arithmetic counting from January publication. It verifies the order of the deadlines. Actual launch, extensions and filing success require separate evidence.

### 8. The facility quarterly clock uses the 30th, even in a 31-day next month

**Filing boundary.** Rule 8(3) says a registered facility files its quarterly return by the 30th day of the next month. July following the April–June quarter illustrates a month with another day after that date. [Rule 8(3) quarterly date](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=25)

**Lean** `the_july_facility_return_uses_day_thirty_rather_than_the_month_end` assumes that the April–June quarter is the applicable reporting quarter and the quoted deadline governs it. It checks the difference between the 30th and the end of July.

### 9. The quarterly facility form asks for vehicle counts by financial year

**Form period mismatch.** Rule 8(3) requires quarterly filing, and Form 3 is headed Quarterly Returns. Form 3 item 5 describes counts of vehicles received and scrapped during the financial year. A filing schema may have to distinguish periodic flows from any cumulative figure. [Form 3 heading and count period](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=33) · [Quarterly statutory return](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=25)

**Lean** `the_quarterly_facility_form_asks_for_vehicle_counts_by_financial_year` assumes the form heading and the period stated in item 5. It checks that the two period labels differ. Actual portal fields and whether they expect cumulative figures are outside the proof.

### 10. The State and Central annual implementation reports have consecutive August deadlines

**Reporting sequence.** Rule 14(7) sets 30 August for State Boards to submit their implementation report to the Central Board. Rule 12(13) sets 31 August for the Central Board's annual report to the Government. Rule 12(10) separately allows up to 60 days after receipt to publish State data. [State report date](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=28) · [Central report and publication clocks](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=27)

**Lean** `one_day_separates_the_august_state_and_central_report_deadlines` assumes the dates and clocks as printed. It verifies the one-day separation and the separate public-data publication period. The rules can be administered with earlier submissions or existing portal data.

### 11. Exactly 100 vehicles and State transport undertakings use different bulk-consumer branches

**Coverage check.** The bulk-consumer definition uses ownership of more than 100 vehicles and separately includes State transport undertakings. Registration and annual Form 2 filing attach to bulk-consumer status. [Count and institutional branch](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=21) · [Bulk registration and annual return](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=24)

**Lean** `the_bulk_consumer_definition_has_a_strict_count_and_an_institutional_branch` assumes actual ownership counts and whether the institution is a State transport undertaking. It checks an ordinary owner at 100 and 101 vehicles and an undertaking at 100.

### 12. The environmental application clause expressly excludes four agricultural vehicle types

**Coverage check.** The environmental definition includes electric vehicles and e-carts. Rule 2 expressly excludes agricultural tractors and trailers, combine harvesters and power tillers. The separately worded facility rules have their own application and acceptance criteria. [Included and excluded categories](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=21) · [Separate facility-rule scope](https://morth.gov.in/backend/documents/uploaded/GSR%20653%20%28E%29%20Registration%20and%20Functions%20of%20RVSF.pdf#page=21)

**Lean** `the_environmental_application_clause_separates_electric_vehicles_from_the_farm_exceptions` assumes the vehicle class as an input and the list in rule 2. It checks the express exceptions and the absence of the two example electric categories from that list.

### 13. The owner's 180-day clock starts when the vehicle acquires end-of-life status

**Timing check.** Rule 5 links the deposit obligation to the date a vehicle becomes an end-of-life vehicle under the linked rules. Deposit may be at a producer's designated outlet, designated centre or registered facility. Rule 5(3) separately bars possession beyond that interval. [Deposit and possession clauses](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=24)

**Lean** `the_deposit_window_is_measured_from_end_of_life_status` assumes that the legal classification has occurred and its date is known. It checks day 180 and day 181. Determining the status date requires the relevant registration, fitness or other applicable evidence.

### 14. The bulk-return age counts are separate from the operative deposit trigger

**Form scope check.** Form 2 separately asks for age counts at ten years for diesel and fifteen for petrol, CNG and electric vehicles and for the counts of fit and unfit or end-of-life vehicles. Rule 5(2) uses legal end-of-life status as the deposit trigger. [Form 2 age and condition fields](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=33) · [Rule 5(2) status trigger](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=24)

**Lean** `ages_in_the_bulk_return_are_not_the_operative_deposit_trigger` assumes the age buckets used in Form 2 and the status condition in rule 5. It checks their separate role. An age-only restriction would require its own legal basis.

### 15. The principal exclusions name distinct separately regulated streams

**Cross-instrument scope.** Rule 2 names waste batteries, plastic packaging, waste tyres, used oil and e-waste as streams covered by separate rules. The vehicle Schedule concerns steel and expressly points to the battery and tyre or oil regimes. The March proposal's treatment of other plastic waste did not displace the original wording in November. [Separate streams in rule 2](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=21) · [Steel, battery, tyre and oil treatment](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=29)

**Lean** `the_principal_exclusions_name_plastic_packaging_and_specific_separately_regulated_streams` assumes the stream names in rule 2, including its exact plastic-packaging scope. It checks membership of the named categories without deciding which separate regulations apply to an individual material.

### 16. The facility registration form misnames the hazardous waste instrument

**Incorrect form reference.** Form 5 item 10 calls for the validity of authorisation under rule 6 of the Hazardous Wastes (Management and Handling) Rules, 2016. The definitions name the Hazardous and Other Wastes (Management and Transboundary Movement) Rules, 2016. The form's title points away from the instrument named by the operative rules. [Form 5 item 10](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=35) · [Definitional instrument](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=22)

**Lean** `the_facility_registration_form_uses_a_different_hazardous_waste_title` assumes the two instrument titles as printed. It verifies the mismatch. The legal basis and current authorisation details must be identified from the applicable instrument.

### 17. The environmental registration rules distinguish elapsed time from an objection

**Registration check.** The Central Board registers the producer and the State Board registers the facility and bulk consumer. Each responsibility provision provides for deemed registration after 15 days if the appropriate board does not object. Rule 10 separately addresses certificates in Forms 7 and 8. [Rule 10 registration forms and 15 days](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=26) · [Producer deeming](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=27) · [State-level deeming](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=28)

**Lean** `the_environmental_registration_deeming_requires_an_application_and_no_objection` assumes a received application, elapsed calendar days and whether the responsible board objected. It verifies the 14- and 15-day cases and the effect of an objection. The existence or completeness of a particular application requires its record.

### 18. Environmental and facility appeal clocks use different periods

**Remedy check.** The environmental producer and facility or bulk-consumer suspension appeals ordinarily allow 45 days, with disposal within another stated 45-day period. The separate operating facility appeal under rule 15 uses 30 days from receipt to file and 30 working days for disposal. [Environmental appeals](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=26) · [Facility appeals](https://morth.gov.in/backend/documents/uploaded/GSR%20653%20%28E%29%20Registration%20and%20Functions%20of%20RVSF.pdf#page=28)

**Lean** `the_two_vehicle_registration_regimes_have_different_appeal_clocks` assumes an appealable order under the relevant rule and the durations as printed. It verifies the distinction between the two filing windows and the separately defined disposal clocks.

### 19. Environmental compensation has a causal condition and a hearing condition

**Enforcement check.** Rule 15(1) links compensation to non-compliant handling or scrapping that causes loss, damage or injury to the environment or public health. Rule 15(2) requires an opportunity to be heard before imposition. [Causal harm and hearing](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=28)

**Lean** `the_vehicle_compensation_rule_conditions_include_harm_and_an_opportunity_to_be_heard` assumes non-compliance, causal harm and a hearing opportunity as separate facts. It tests them as necessary conditions in the model. The regulator still has to establish the facts and apply its guidelines.

### 20. The environmental compensation rule distinguishes the imposing authority and the refund tiers

**Remedy check.** Rule 15(3) gives producer obligations to the Central Board and facility and bulk-consumer obligations to the State Board. Rule 15(4) permits partial return after subsequent compliance at 75%, 60% or 40% within one, two or three years. [Authority and refund schedule](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=28)

**Lean** `the_vehicle_compensation_rule_distinguishes_authority_and_refund_tiers` assumes the regulated role and the stated timing tiers. It checks the distinct assignments and ordered refund percentages. Whether a payment is returnable remains case-dependent.

### 21. The certificate price limits use the same compensation benchmark

**Quantitative check.** Rule 12(14) equates its highest and lowest exchange prices to 100% and 30% of the applicable environmental compensation, respectively. The premise needs an actual compensation rate to produce an administered price. [Printed floor and ceiling](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=27)

**Lean** `the_vehicle_certificate_price_band_references_the_same_compensation_amount` assumes a compensation amount of 200 in a common monetary unit. It verifies the model floor of 60 and ceiling of 200. The example supplies no market or regulator rate.

### 22. The EPR credit and the Deposit Certificate have different validity periods

**Certificate check.** Rule 9(11) gives the environmental EPR certificate five years. The transport rules originally gave a Deposit Certificate two years under the 2022 wording. The 2024 amendment changes that to three years from issuance, leaving the environmental credit term separate. [Environmental certificate term](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=26) · [Former deposit validity](https://egazette.gov.in/WriteReadData/2022/238867.pdf#page=14) · [Three-year substitution](https://egazette.gov.in/WriteReadData/2024/253120.pdf#page=3)

**Lean** `the_deposit_certificate_period_changed_without_matching_the_epr_credit_period` assumes the prescribed duration for each named certificate and the 2024 replacement wording. It checks two, three and five years as distinct periods.

### 23. An ordinary Deposit Certificate and a purchased producer credit have different transfer rules

**Certificate check.** The environmental producer cannot transfer its purchased EPR certificate to another producer. The transport rules make ordinary Deposit Certificates electronically tradeable, with defined carve-outs for government-owned and enforcement-impounded vehicles. [Producer credit transfer bar](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=26) · [Ordinary Deposit Certificate trading rule](https://egazette.gov.in/WriteReadData/2024/253120.pdf#page=4)

**Lean** `a_deposit_certificate_and_a_purchased_producer_credit_have_different_transfer_rules` assumes the certificate type, the purchaser role and an ordinary Deposit Certificate outside the later carve-outs. It checks the separate transfer rules. Platform behaviour requires separate operational evidence.

### 24. The ELV credit purchase limit uses current and prior obligations

**Quantitative check.** Rule 9(5) limits a producer purchase to its current-year obligation plus remaining earlier obligations. The text supplies no additional percentage margin. Rule 9(7) separately prioritises earlier obligations on adjustment. [Purchase ceiling and priority](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=26)

**Lean** `the_vehicle_certificate_purchase_limit_adds_current_and_old_obligations` assumes illustrative obligations of 1,000 current and 200 past units in the same weight unit. It verifies a purchase ceiling of 1,200, or 1,000 with no past balance.

## November amendment and March proposal

### 25. The steel-credit weight is separate from the other-material accounting condition

**Certificate check.** Rule 9(4) calculates the environmental certificate in kilograms from eligible steel scrap. Its proviso separately requires accounting for recycling or refurbishment of other end-of-life vehicle materials and environmentally sound disposal of non-recoverable waste. [Steel formula and accounting proviso](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=25)

**Lean** `steel_sets_the_credit_weight_and_other_materials_supply_a_separate_condition` assumes an otherwise eligible 600 kg of steel and the other-material accounting requirement as a separate fact. It checks that the weight alone does not satisfy the modeled condition.

### 26. The November eligibility deletion leaves the old wording in the producer return

**Stale form field.** The 2025 rule 9(2) covered steel recovered from end-of-life vehicles and other automobile-sector steel scrap processed at registered vehicle facilities. The November 2026 instrument omits the second limb. The printed Form 1 item 7(b) still names both sources in the annual return. After the deletion, the rule and the old return field describe different scopes. [Previously eligible wording](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=25) · [Original Form 1 item 7(b)](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=32) · [Operative omission](https://egazette.gov.in/WriteReadData/2026/278144.pdf#page=3)

**Lean** `the_november_eligibility_deletion_leaves_the_original_producer_return_field` assumes the earlier eligibility wording, the printed deletion and the surviving return field. It checks that the field still names a scrap category removed from the express certificate-generation basis. It leaves live portal behaviour and credits already issued to the applicable records and dates.

### 27. The cessation proviso now expressly limits rule 4(6) to permanent closure

**Authority scope.** The original rule 4(6) refers to a producer stopping operations. The November proviso says it comes into operation only upon permanent cessation and excludes producers that continue operating. Other reporting and EPR duties still have independent clauses. [Former cessation wording](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=24) · [Permanent cessation proviso](https://egazette.gov.in/WriteReadData/2026/278144.pdf#page=3)

**Lean** `the_november_proviso_limits_the_cessation_rule_to_permanent_closure` assumes the factual distinction between permanent cessation, a non-permanent stoppage and continuing operation. It tests the resulting coverage of rule 4(6) alone.

### 28. The closure proviso calls for two historical windows and a valuation at cessation

**Reporting check.** At permanent cessation the producer must inform the Central Board about vehicles introduced in the preceding 15 years for transport vehicles or 20 years for non-transport vehicles. The Board determines and communicates the EPR obligations as at the date of cessation. [History and determination wording](https://egazette.gov.in/WriteReadData/2026/278144.pdf#page=3)

**Lean** `the_cessation_history_uses_fifteen_or_twenty_years_and_valuation_at_closure` assumes a cessation year of 2030 and the two quoted lookbacks, using year arithmetic for illustration. It computes starting years of 2015 and 2010 and checks the date used for the Board's determination.

### 29. The March proposal’s Form 9 date precedes the November Gazette that omitted it

**Draft and final comparison.** The draft proposed a 30 June 2026 declaration for FY 2005–06 through FY 2024–25 in new Form 9. The November instrument is headed 20 November and its electronic identifier records 24 November. It amends rule 4(6) and rule 9(2), leaving the proposed Form 9 out of the enacted instrument. [March declaration proposal](https://moef.gov.in/storage/tender/1775019562.pdf#page=14) · [Proposed Form 9](https://moef.gov.in/storage/tender/1775019562.pdf#page=23) · [Electronic Gazette marker](https://egazette.gov.in/WriteReadData/2026/278144.pdf#page=1) · [Final changes](https://egazette.gov.in/WriteReadData/2026/278144.pdf#page=3)

**Lean** `the_draft_form_nine_date_precedes_the_final_gazette_and_the_form_was_not_inserted` assumes the draft's dated Form 9 proposal, the two final Gazette markers, and the final instrument's limited operative list. It verifies the ordering without treating the proposal as a missed legal deadline.

### 30. The final instrument leaves the draft recycled-steel minimum unenacted

**Draft and final comparison.** March proposed a rule 9A and a 10% recycled-steel input minimum. November changed the eligible source of EPR certificates in rule 9(2) and did not insert rule 9A. The input minimum is a separate question from a recycling target based on discarded vehicles. [Draft rule 9A and 10% table](https://moef.gov.in/storage/tender/1775019562.pdf#page=15) · [Enacted change to rule 9(2)](https://egazette.gov.in/WriteReadData/2026/278144.pdf#page=3)

**Lean** `the_final_vehicle_amendment_does_not_insert_the_draft_recycled_steel_minimum` assumes the 10% draft table and the final Gazette's operative changes. It checks the documented difference in this amendment sequence, leaving any other material standard outside the model.

### 31. The draft insurer and insurance-regulator provisions were left out

**Draft and final comparison.** The March text proposed new rules 8A and 8B for insurers' registration and deposits and for action by the insurance regulator. The final instrument inserts no such vehicle-rule provisions. Other obligations under insurance regulation remain a separate question. [Draft insurer and regulator rules](https://moef.gov.in/storage/tender/1775019562.pdf#page=15) · [Final Gazette instruction list](https://egazette.gov.in/WriteReadData/2026/278144.pdf#page=3)

**Lean** `the_insurance_company_and_regulator_rules_proposed_in_march_are_absent_from_november` assumes the two proposed addresses and the list of newly inserted rule numbers in the final Gazette. It checks their absence from this amendment.

### 32. The proposed later steel-rate increase was left outside the November notification

**Draft and final comparison.** The principal non-transport table uses 18% from 2039–40 onwards. The March draft proposes additional rows, including 50% for FY 2045–46. The November notification did not substitute the Schedule. [Principal continuing rate](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=30) · [Proposed 2045–46 rate](https://moef.gov.in/storage/tender/1775019562.pdf#page=16) · [November changes](https://egazette.gov.in/WriteReadData/2026/278144.pdf#page=3)

**Lean** `the_draft_long_term_steel_rate_increase_is_not_in_the_november_schedule` assumes the principal continued rate and illustrative proposed later rate from the non-transport table. It checks their difference and the fact that this amendment does not issue the proposed schedule.

## Transport facility and Deposit Certificate rules

### 33. Operating approval and environmental registration are separate facility procedures

**Registration check.** The 2021 transport rules use Form 1 and a 60-day State single-window procedure for operating registration. The environmental rules use Form 5 and give the State Pollution Control Board or Committee a 15-day application clock. The approvals come from distinct legal instruments. [Operating approval Form 1 and 60 days](https://morth.gov.in/backend/documents/uploaded/GSR%20653%20%28E%29%20Registration%20and%20Functions%20of%20RVSF.pdf#page=23) · [Environmental Form 5 and 15 days](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=26)

**Lean** `the_transport_facility_permission_and_environmental_registration_are_separate_procedures` assumes the two distinct application types, with the operating route and environmental route each read under its own rules. It compares the forms and printed clocks.

### 34. The operating registration has a fixed term while environmental registration has no fixed end date

**Registration check.** Transport rule 7(1) provides a ten-year operating term with the stated renewal route. Environmental rule 10(4) provides that its registration certificate is valid until suspension or cancellation under that regime. [Operating term](https://morth.gov.in/backend/documents/uploaded/GSR%20653%20%28E%29%20Registration%20and%20Functions%20of%20RVSF.pdf#page=24) · [Environmental certificate term](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=26)

**Lean** `the_facility_operating_registration_has_a_fixed_term_unlike_its_environmental_registration` assumes the two different registrations. It checks their distinct term structures. Eligibility for renewal, withdrawal or suspension depends on the relevant route.

### 35. The 2024 receipt instruction points to the preceding clause

**Incorrect amendment address.** The 2022 substitution places the duty to obtain a receipt in rule 10(1)(viii), with clause (vii) concerning verification. The January 2024 draft directs insertion at (viii). The enacted Gazette names (vii) while still targeting the words ‘obtain a receipt’. [Receipt in clause (viii)](https://egazette.gov.in/WriteReadData/2022/238867.pdf#page=13) · [Draft (viii) instruction](https://egazette.gov.in/WriteReadData/2024/251569.pdf#page=3) · [Enacted (vii) instruction](https://egazette.gov.in/WriteReadData/2024/253120.pdf#page=3)

**Lean** `the_2024_enacted_receipt_amendment_points_to_the_adjoining_clause` assumes the clause numbers of the original phrase and both amendment versions. It verifies that the draft matches the existing phrase's address and the enacted address differs. The operative effect requires construction of the amending words.

### 36. The 2024 audit amendment leaves its mass-flow form number blank

**Missing form identifier.** The enacted amendment's new rule 14(1)(b) refers to the mass-flow statement in ‘Form-’. The previous audit text and the draft both specify Form 3, which is the printed mass-flow form in the principal instrument. [Existing Form 3 reference](https://morth.gov.in/backend/documents/uploaded/GSR%20653%20%28E%29%20Registration%20and%20Functions%20of%20RVSF.pdf#page=28) · [Form 3 mass-flow heading](https://morth.gov.in/backend/documents/uploaded/GSR%20653%20%28E%29%20Registration%20and%20Functions%20of%20RVSF.pdf#page=34) · [Draft names Form 3](https://egazette.gov.in/WriteReadData/2024/251569.pdf#page=3) · [Final leaves the number blank](https://egazette.gov.in/WriteReadData/2024/253120.pdf#page=4)

**Lean** `the_2024_final_mass_flow_audit_reference_loses_its_form_number` assumes the old, proposed and final references transcribed as optional form numbers. It checks the missing final identifier and the consistent earlier number.

### 37. The 2024 amendment deletes the express restriction on transferring facility registration

**Historical omission.** Rule 7(5) of the principal transport rules barred transfer of the registration. The 2022 amendment extended its phrasing to registrations issued under rules 7 and 6. The 2024 Gazette omits rule 7(5). The deletion is a textual change and leaves any separate approval condition to its governing provision. [Original bar](https://morth.gov.in/backend/documents/uploaded/GSR%20653%20%28E%29%20Registration%20and%20Functions%20of%20RVSF.pdf#page=24) · [2022 addition to (5)](https://egazette.gov.in/WriteReadData/2022/238867.pdf#page=13) · [Omission](https://egazette.gov.in/WriteReadData/2024/253120.pdf#page=3)

**Lean** `the_2024_facility_amendment_omits_the_express_non_transferability_subrule` assumes the printed address and the 2024 omission instruction. It verifies that both address the same sub-rule. Any specific transfer remains subject to the applicable approval framework.

### 38. The new facility consent text sets a different timing condition

**Licensing transition.** The principal text allowed possession of operating consent or an undertaking to obtain it within six months after beginning operations. The 2024 text addresses obtaining operating consent or applying at least 60 days before operations. The same instrument separately requires approval to establish. [Former after-commencement undertaking](https://morth.gov.in/backend/documents/uploaded/GSR%20653%20%28E%29%20Registration%20and%20Functions%20of%20RVSF.pdf#page=23) · [Revised consent timing and establishment approval](https://egazette.gov.in/WriteReadData/2024/253120.pdf#page=3)

**Lean** `the_replacement_facility_consent_text_includes_a_pre_operation_application_clock` assumes the 60-day phrase for the application branch and otherwise applicable eligibility conditions. It checks two nearby dates and a case where operating consent is already obtained. Site approvals in a particular case remain factual.

### 39. The 2025 rule expressly includes additional recycler classes in facility eligibility

**Amendment check.** The August 2025 draft and September enacted amendment insert ship-breaking and plastic recyclers, among other recyclers, in the eligibility language of rule 5(a). Parliamentary material records that interested eligible entities still require a registration certificate from the State or Union territory Government. [Proposed recycler inclusion](https://egazette.gov.in/WriteReadData/2025/265455.pdf#page=2) · [Enacted recycler inclusion](https://egazette.gov.in/WriteReadData/2025/266284.pdf#page=2) · [Separate facility grant](https://sansad.in/getFile/lsapps/loksabhaquestions/annex/187/AU1147_sGBZy3.pdf?source=lsapps#page=4)

**Lean** `expressly_including_recyclers_in_eligibility_does_not_supply_a_facility_certificate` assumes an eligible entity and whether it has the separate registration certificate. It checks the express inclusion and that eligibility alone does not satisfy the modeled operating gate.

### 40. The 2024 Deposit Certificate rules carve out two categories from trading

**Certificate check.** The 2024 transport clause retains general electronic tradeability but excludes certificates issued for government-owned vehicles and enforcement-impounded vehicles handed over under the clause. It also excludes incentives for those specific certificates. [Government and enforcement carve-outs](https://egazette.gov.in/WriteReadData/2024/253120.pdf#page=4)

**Lean** `the_deposit_certificate_tradeability_exception_covers_both_named_vehicle_groups` assumes the government ownership and enforcement handover facts used by the proviso. It checks the ordinary and excepted classes. An EPR certificate remains governed by the separate environmental rules.

### 41. The Deposit Certificate tax framework distinguishes ordinary classes and a later special cap

**Bounded cross-instrument check.** Rule 51A originally sets ceilings of 25% for non-transport and 15% for transport vehicles, with respective durations of 15 and eight years from first registration. March 2025 adds an up-to-50% clause for its specifically described older emission classes. Actual tax relief still depends on the applicable conditions. [Ordinary cap and duration](https://egazette.gov.in/WriteReadData/2021/230189.pdf#page=3) · [Later 50% clause](https://egazette.gov.in/WriteReadData/2025/262071.pdf#page=3) · [Parliamentary description of both routes](https://sansad.in/getFile/lsapps/loksabhaquestions/annex/187/AU1147_sGBZy3.pdf?source=lsapps#page=3)

**Lean** `ordinary_deposit_tax_caps_and_durations_differ_by_vehicle_class` assumes the printed maximums and periods in the Gazettes. It compares the ordinary caps and retains the distinct special cap. Any individual entitlement depends on the applicable State provisions and facts.

## Reported implementation and court proceedings

### 42. The parliamentary operating counts have nested geographic and temporal scope

**Observed implementation check.** In a dated response the Ministry reports 129 operational facilities nationally, of which two were in Karnataka and one of those in Bengaluru, as of 2 February 2026. Those are reported operational counts at that date. [MoRTH’s reported February operating figures](https://sansad.in/getFile/lsapps/loksabhaquestions/annex/187/AU1147_sGBZy3.pdf?source=lsapps#page=2)

**Lean** `the_parliamentary_operational_counts_have_nested_geographic_scope` assumes the three counts and their nesting in the parliamentary answer. It verifies the inclusion inequalities and the date. Facility existence or approval today requires a more recent registry.

### 43. The October abeyance decision preceded the revised Delhi date in Direction 89

**Regional timing check.** The June Delhi Transport Department circular recorded an initial date of 1 July 2025. The July CAQM amendment moved Delhi to 1 November 2025 alongside the five named adjoining districts and printed 1 April 2026 for the rest of the NCR. On 17 October 2025 the Commission kept the amended direction in abeyance until further orders. [Delhi’s June circular](https://transport.delhi.gov.in/sites/default/files/Transport/circulars-orders/sop_of_eol_compressed.pdf#page=1) · [Revised July direction](https://caqm.nic.in/FileUploadDomain/WebsiteDocument/Home/News/0f7c36be-268f-4045-b29b-d9769f1ef705.pdf#page=5) · [CAQM October decision](https://caqm.nic.in/WriteReadData/LINKS/Amendment%20to%20Direction%20No-89%20dt%2017102025f2a7794d-bcfd-467e-9cba-17bb6be3f665.pdf#page=1) · [Government release recording the decision](https://www.pib.gov.in/PressReleaseIframePage.aspx?PRID=2180597&lang=2&reg=48)

**Lean** `the_july_timetable_was_followed_by_abeyance_before_its_revised_delhi_date` assumes the originally stated and amended dates and the Commission's dated abeyance decision. It checks their order. Later Delhi-NCR measures and specific vehicle status must be checked separately.

### 44. The December 2025 order limits its age-ground protection by emission stage

**Court-order scope.** The Supreme Court modified the August interim order by directing that coercive steps against owners of BS-IV and later vehicles should not be taken on the specified age ground. It refers to ten years for diesel and fifteen for petrol. Other enforcement grounds and later orders need to be assessed independently. [December order, paragraph 8](https://api.sci.gov.in/supremecourt/1985/63998/63998_1985_1_301_67080_Order_17-Dec-2025.pdf#page=21)

**Lean** `the_december_court_order_limits_the_specific_age_protection_by_emission_stage_and_ground` assumes the scope stated in paragraph 8 and a request based solely on age. It checks the BS-III and BS-IV boundary and the age-ground condition. It cannot establish an individual vehicle's eligibility to operate.

### 45. The January order separates the implementation-plan clock from a toll recommendation

**Court-record implementation check.** The January order records 15 CAQM long-term recommendations and requires the named stakeholders to submit implementation plans within four weeks. A separate passage reproduces a recommendation to install a multi-lane toll system at 126 points by October 2026. [Fifteen long-term measures](https://api.sci.gov.in/supremecourt/1985/63998/63998_1985_1_21_67685_Order_21-Jan-2026.pdf#page=16) · [Four weeks for plans](https://api.sci.gov.in/supremecourt/1985/63998/63998_1985_1_21_67685_Order_21-Jan-2026.pdf#page=18) · [October in the separate recommendation](https://api.sci.gov.in/supremecourt/1985/63998/63998_1985_1_21_67685_Order_21-Jan-2026.pdf#page=19)

**Lean** `the_january_order_sets_a_plan_clock_separate_from_the_toll_installation_horizon` assumes the count, due interval and October horizon as recorded in distinct passages. It verifies the different meanings of those dates. Completion of installation or filing of plans requires implementation records.

### 46. The November court order sought evidence on end-of-life enforcement among six topics

**Court-record implementation check.** On 6 November 2026 the Court sought detailed responses on six aspects of vehicular emissions, including over-age and end-of-life entry and operation, pollution certificates and enforcement counts. It directed listing of the particular vehicular-emissions matter on 23 November. [November order topic list](https://api.sci.gov.in/supremecourt/2026/27317/27317_2026_1_11_75612_Order_06-Nov-2026.pdf#page=4) · [Separate vehicular-emissions listing](https://api.sci.gov.in/supremecourt/2026/27317/27317_2026_1_11_75612_Order_06-Nov-2026.pdf#page=5) · [Supreme Court docket and listing source](https://api.sci.gov.in/supremecourt/2026/27317/27317_2026_1_11_75612_Order_06-Nov-2026.pdf#page=5)

**Lean** `the_november_order_requests_reporting_on_end_of_life_among_several_topics` assumes the list in paragraph 7 and the distinct listing in paragraph 8. It checks the scope of issues in that specific order. It leaves the parties' responses and any later decision to their own records.

## Form and deadline follow-through

### 47. The bulk-consumer application names foundation documents for two institutional types

**Form scope check.** Form 6 item 8 refers, as applicable, to a State transport undertaking notification or company registration. The bulk-consumer definition also reaches any qualifying owner of more than 100 vehicles. The form's examples therefore need to be read with its ‘as applicable’ qualification when the applicant has a different legal form. [Form 6 foundation documents](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=36) · [General ownership threshold](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=21)

**Lean** `the_bulk_threshold_is_broader_than_the_two_foundation_document_examples` assumes an ordinary qualifying owner with 101 vehicles and a legal form outside the two item 8 examples. It checks that the substantive definition reaches a wider class than the listed documents.

### 48. The facility audit deadline combines a following-year interval with same-year wording

**Deadline ambiguity.** The transport audit clause says to submit by 31 May within two months of financial year end, and ends with ‘of that financial year’. Under ordinary April–March accounting, May within the reported year is before year end, while May immediately after year end satisfies the two-month description. The 2024 amendment renumbers that surviving clause from 14(4) to 14(3). [Original timing wording](https://morth.gov.in/backend/documents/uploaded/GSR%20653%20%28E%29%20Registration%20and%20Functions%20of%20RVSF.pdf#page=28) · [Renumbering of the audit clause](https://egazette.gov.in/WriteReadData/2024/253120.pdf#page=4)

**Lean** `the_facility_audit_deadline_words_point_to_two_different_mays_on_a_literal_reading` assumes FY 2025–26 and the two literal candidates for 31 May. It verifies which candidate precedes or follows the end of that year and the renumbered address. A specific filing interpretation should follow the governing rule and an applicable instruction.

## Automated vehicle testing

### 49. The May 2026 testing amendment removes the old status clause from the retest rule

**Cross-reference drift.** Environmental rule 7 tells testing stations to upload details of vehicles declared unfit under Central Motor Vehicles rule 182. In 2024 the transport amendment put the 180-day classification clock in rule 182(1A) as well as in rule 189, Note (b). The May 2026 amendment omits 182(1A) and revises the parallel clock under rule 189(1), Note (b). Rule 182 still governs retesting. A reader following the environmental upload reference alone misses the surviving classification clock. [Environmental rule 7](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=24) · [2024 retest amendment](https://egazette.gov.in/WriteReadData/2024/253055.pdf#page=9) · [2024 parallel note](https://egazette.gov.in/WriteReadData/2024/253055.pdf#page=10) · [2026 omission and replacement note](https://egazette.gov.in/WriteReadData/2026/272469.pdf#page=11)

**Lean** `the_upload_reference_and_the_surviving_status_clock_have_distinct_rules` assumes the upload address, the text omitting 182(1A) and the surviving classification rule. It checks that the upload reference and the surviving clock have different addresses. The submission and status of an individual test record require the relevant factual evidence.

### 50. The first unfit date can start the clock earlier than the last test date

**Timing transition.** March 2024 Note (b) referred to the later of the last test date and expiry of the fitness certificate. May 2026 Note (b) uses the later of the first unfit date after the specified tests and that expiry. Both versions of the note allow the registering authority to extend the period in exceptional circumstances. [2024 clock](https://egazette.gov.in/WriteReadData/2024/253055.pdf#page=10) · [May 2026 clock](https://egazette.gov.in/WriteReadData/2026/272469.pdf#page=11)

**Lean** `the_first_unfit_date_can_yield_an_earlier_window_than_the_last_test_date` assumes the specified test category applies, the first unfit status is on modeled day 20, the last test on day 40 and the fitness expiry on day 30, with no exceptional extension. Adding 180 days to the later event gives day 210 under the new example and day 220 under the prior wording.

### 51. The May 2026 deemed-fitness provision distinguishes new fully built non-transport vehicles

**Coverage check.** The amendment to Central Motor Vehicles rule 62 states 15 years for initial non-transport fitness and five years for renewal. Its express deeming proviso covers a new non-transport vehicle sold as fully built, from registration. The scope of that deeming proviso differs from the ordinary renewal test and Form 38 route under amended rule 52. [Rule 52 and rule 62 terms](https://egazette.gov.in/WriteReadData/2026/272469.pdf#page=8) · [Fully built proviso](https://egazette.gov.in/WriteReadData/2026/272469.pdf#page=10)

**Lean** `the_initial_deemed_fitness_rule_has_a_fully_built_non_transport_vehicle_condition` assumes the vehicle's status as new, non-transport and fully built. It checks the conjunction for the express deeming route and the difference between the initial and renewal durations.

## Reproduce

Save the manifest sources under their listed names. For PDFs, extract same-stem text sidecars with a `--- PDF N ---` marker for each physical page. Preserve the original page positions. The scanner checks source checksums, the indexed units and the cited passages. The June Delhi circular is image-only on page 1. The dates on that circular and the July CAQM amendment were read directly from the page images. [Manual observations](data/end-of-life-vehicles/manual-evidence.csv)

```sh
python vulnerabilities/tools/scan_end_of_life_vehicles.py /path/to/documents \
  vulnerabilities/data/end-of-life-vehicles /tmp/end-of-life-vehicles-audit
```

The separately reproduced Global Law scan covers the pinned India corpus. Its flags are candidates. The cases in this report come from review of the cited Gazettes and public records. [National replay directions](EXPANDED-AUDIT.md) · [Source anchors](data/end-of-life-vehicles/checked-anchors.csv) · [PDF coverage](data/end-of-life-vehicles/pdf-coverage.csv)
