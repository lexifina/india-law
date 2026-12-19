# Electricity consumer connections, billing and metering

This pass follows the Electricity Act, the 2020 Rights of Consumers Rules and their published amendments, the Central Electricity Authority's 2026 metering amendment, selected State orders and the revised November 2026 Ministry consultation. It applies Global Law's checks for inconsistent timing, obsolete references, overlapping approvals, threshold errors and incomplete remedies. The November findings describe the published proposals and test their consequences if enacted as written. [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Source manifest](data/electricity-consumer-connections-and-metering/sources.csv)

Each Lean proof checks a stated statutory, judicial or regulatory premise or a hypothetical built from the cited language. The report identifies the facts needed to apply each result. [Lean module](lean/IndiaElectricityConsumerConnectionsAndMetering.lean)

## Security, arrears and the supply relationship

### 1. The prepaid security exception applies to payments for electricity supplied

Section 47(5) disapplies section 47(1)(a) when someone seeking supply is prepared to use a pre-payment meter. Clause (a) concerns payment for electricity. Clause (b) separately addresses the provision of a line, plant or meter. A blanket security waiver flag would exceed the scope of the stated exception. [Electricity Act, section 47](https://thc.nic.in/Central%20Governmental%20Acts/Electricity%20Act%2C%202003.pdf#page=31) · [Pre-payment exception](https://thc.nic.in/Central%20Governmental%20Acts/Electricity%20Act%2C%202003.pdf#page=32)

**Lean.** `the_prepayment_security_exception_identifies_energy_charges_as_its_scope` assumes willingness to use pre-payment. It compares security for energy charges with a separately classified equipment or infrastructure item.

### 2. Written notice and at least fifteen clear days are separate conditions

Section 56(1) permits disconnection for qualifying non-payment after no fewer than fifteen clear days' written notice. A notice record requires both the written form and the prescribed clear-day interval. The count of clear days is different from the amount of time a bill has been overdue. [Electricity Act, section 56(1)](https://thc.nic.in/Central%20Governmental%20Acts/Electricity%20Act%2C%202003.pdf#page=34)

**Lean.** `the_nonpayment_notice_requires_writing_and_at_least_fifteen_clear_days` treats the clear-day count as an input and tests the boundary and the absence of written notice.

### 3. The disputed-bill deposit uses the lower of the two statutory amounts

During a dispute, the consumer may preserve supply by depositing under protest the lesser of the amount claimed and the applicable monthly amount based on the preceding six months' average. Using the disputed demand as a universal deposit or failing to record payment under protest omits part of the safeguard. [Electricity Act, proviso to section 56(1)](https://thc.nic.in/Central%20Governmental%20Acts/Electricity%20Act%2C%202003.pdf#page=34)

**Lean.** `the_pending_dispute_deposit_uses_the_lesser_amount_and_requires_protest` assumes a pending dispute and the amounts already determined under the statute. It checks both orderings of the amounts and the independent protest condition.

### 4. The first-due enquiry uses the billing event

In *Rahamatullah Khan*, the Supreme Court distinguished liability arising when electricity is consumed from charges becoming first due after the licensee issues the bill. *Prem Cottex* emphasises that a consumer cannot neglect to pay a demand that has not been raised. Using the consumption period alone as the start of the two-year enquiry can therefore change the result. [Rahamatullah Khan judgment, paragraphs 6.9–7](https://api.sci.gov.in/supremecourt/2018/33890/33890_2018_6_1501_20720_Judgement_18-Feb-2020.pdf#page=14) · [Prem Cottex judgment, paragraph 26](https://api.sci.gov.in/supremecourt/2009/31962/31962_2009_11_1503_30613_Judgement_05-Oct-2021.pdf#page=15)

**Lean.** `measuring_from_consumption_can_put_an_amount_on_the_wrong_side_of_two_years` assumes consumption at month zero, an applicable first demand at month 20 and a review at month 30. It compares elapsed months under the two possible inputs.

### 5. The section 56 age enquiry includes continuous arrears treatment

Section 56(2) uses two years from the date the sum became first due and provides an exception where the sum has been shown continuously as recoverable arrears. *Rahamatullah Khan* also distinguished the ability to raise a supplementary demand from disconnection for stale amounts on its facts. An age flag alone does not capture the statutory treatment of continuously recorded arrears. [Electricity Act, section 56(2)](https://thc.nic.in/Central%20Governmental%20Acts/Electricity%20Act%2C%202003.pdf#page=34) · [Rahamatullah Khan judgment, paragraphs 8–10](https://api.sci.gov.in/supremecourt/2018/33890/33890_2018_6_1501_20720_Judgement_18-Feb-2020.pdf#page=17)

**Lean.** `the_section56_age_bar_has_a_separate_continuous_arrears_condition` tests the modeled age bar under stipulated first-due and continuous-record facts. It does not establish whether a particular late bill satisfies the statute.

### 6. Ninan treats civil recovery as a separate remedy

The Supreme Court in *K.C. Ninan* distinguished civil recovery against the defaulting consumer from disconnection under section 56. It held that section 56(2) restricts the disconnection remedy and does not by itself bar a civil action or a statutory supply-code condition considered in that judgment. Other limitation rules and the governing supply code still need to be applied. [K.C. Ninan judgment, paragraphs 129–131](https://api.sci.gov.in/supremecourt/2003/21940/21940_2003_1_1502_44629_Judgement_19-May-2023.pdf#page=79)

**Lean.** `the_section56_disconnection_bar_does_not_decide_the_civil_recovery_route` stipulates the two types of action and checks which route the modeled section 56 bar addresses.

### 7. Reconnection depends on the premises as well as the consumer record

The conclusions in *K.C. Ninan* identify supply under section 43 with the consumer at the particular premises. The same consumer seeking supply at a different premises is making a fresh application for this purpose. A system that classifies an application by customer identity alone can route it through the wrong procedure. [K.C. Ninan judgment, paragraph 328(b)–(c)](https://api.sci.gov.in/supremecourt/2003/21940/21940_2003_1_1502_44629_Judgement_19-May-2023.pdf#page=177)

**Lean.** `the_same_consumer_at_a_different_premises_does_not_satisfy_the_reconnection_condition` holds identity fixed and checks the same-premises requirement. It models one necessary condition of reconnection.

### 8. A later supply-code condition did not govern the 2006 Gujarat application

In one of the *K.C. Ninan* appeals the Court applied the Gujarat Supply Code in force when the auction purchaser filed in December 2006. The earlier clause did not require that fresh applicant to pay the previous owner's arrears. The clause adding that condition was amended in 2010. The legal question depended on the application and the code version. [K.C. Ninan judgment, paragraphs 301–306](https://api.sci.gov.in/supremecourt/2003/21940/21940_2003_1_1502_44629_Judgement_19-May-2023.pdf#page=166)

**Lean.** `the_later_gujarat_condition_does_not_supply_the_rule_for_the_2006_fresh_application` compares the clearly earlier 2006 filing with an assumed 2011 filing after the identified amendment. It does not infer an exact commencement day within 2010.

## Consumer connection, metering and billing rules

### 9. The 2024 amendment reduced the three ordinary connection ceilings

Original Rule 4(11) used seven days for metro cities, fifteen for other municipal areas and thirty for rural areas. The 2024 amendment changed the ordinary periods to three, seven and fifteen from a complete application, with separate provisos. Relying on the original table today can more than double the assumed service period in some categories. [2020 Rules, Rule 4(11)](https://www.goaelectricity.gov.in/Regulations/Gazette-Electricity-Rights-of-Consumers-Rules-2020.pdf#page=15) · [2024 amendment, clause 3(i)](https://egazette.gov.in/WriteReadData/2024/252303.pdf#page=4)

**Lean.** `the_2024_amendment_reduces_the_three_ordinary_connection_ceilings` compares the numerical maxima by area, assuming the complete-application and ordinary-route premises.

### 10. The 30-day hilly-terrain proviso is for rural areas in the listed jurisdictions

The 2024 amendment gives a distinct 30-day maximum for rural areas of the listed States and Union Territories with hilly terrain. The Explanation identifies those jurisdictions. Residence anywhere in a listed State or Union Territory is insufficient to select the rural maximum. [2024 amendment, Rule 4(11) proviso and Explanation](https://egazette.gov.in/WriteReadData/2024/252303.pdf#page=4) · [Explanation and list](https://egazette.gov.in/WriteReadData/2024/252303.pdf#page=5)

**Lean.** `the_thirty_day_hilly_proviso_is_distinct_from_the_ordinary_rural_limit` assumes a rural connection and compares a listed hilly jurisdiction with the ordinary rural case.

### 11. Extension of mains or commissioning a substation triggers its own route

The second proviso to amended Rule 4(11) applies where supply requires extension of distribution mains or commissioning of new substations. It requires immediate supply after the work, with a maximum period of 90 days. An application queued internally as a works case still needs the qualifying infrastructure condition. [2024 amendment, second proviso to Rule 4(11)](https://egazette.gov.in/WriteReadData/2024/252303.pdf#page=4)

**Lean.** `the_ninety_day_works_route_depends_on_the_need_for_extension_or_a_substation` checks the 90-day boundary and whether the condition for using this route is present.

### 12. Individual connections under the association proviso require more than half

Rule 4(14)(a) assigns the distribution licensee a transparent ballot to ascertain owners' choice. The proviso expressly requires individual connections when more than 50 percent prefer them. A tie does not meet that proviso's numerical condition. [2024 amendment, Rule 4(14)(a)](https://egazette.gov.in/WriteReadData/2024/252303.pdf#page=5)

**Lean.** `an_evenly_divided_ballot_does_not_trigger_the_individual_connection_proviso` compares 50 and 51 votes out of 100 owners. The theorem concerns the stated individual-connection trigger and does not resolve a tied ballot's other consequences.

### 13. Association electricity accounts must distinguish three supply streams

Rule 4(14)(b)–(d) distinguishes individual distributor electricity, individual backup, and common-area distributor electricity. A single-point connection places metering, billing and collection with the association and adds tariff and accounting safeguards. Individual connections place those functions with the licensee. A single combined line item can mask which stream and tariff basis applies. [2024 amendment, Rule 4(14)(b)–(d)](https://egazette.gov.in/WriteReadData/2024/252303.pdf#page=5)

**Lean.** `separate_association_billing_uses_three_streams_and_responsibility_follows_connection_type` checks the number of named streams and the change in responsibility when connection type changes.

### 14. An EV charging connection follows the ordinary Rule 4 timeline

Rule 4(15) directs a separate supply connection on request by an association, an owner in an association, or another consumer. Its Explanation expressly applies Rule 4(11)'s timeline. Assigning the request to a workflow without a connection deadline leaves the referenced duty unaccounted for. [2024 amendment, Rule 4(15)](https://egazette.gov.in/WriteReadData/2024/252303.pdf#page=5)

**Lean.** `the_ev_connection_rule_reuses_the_rule_four_connection_timeline` assumes a qualifying request in an ordinary area and verifies that the two example deadlines agree with Rule 4(11).

### 15. A reading mismatch has an earlier comparison-meter obligation

Amended Rule 5(7) requires testing within 30 days of the covered complaint. For a complaint that the reading is inconsistent with consumption, it also requires an additional meter within five days and a comparison period of at least three months. A completed meter test does not by itself show that the comparison process was offered. [2024 amendment, Rule 5(7)](https://egazette.gov.in/WriteReadData/2024/252303.pdf#page=5)

**Lean.** `the_reading_mismatch_complaint_has_the_earlier_additional_meter_deadline` checks the mismatch trigger, the two deadlines and the minimum observation period. The evidence needed to decide an individual complaint comes from its own record.

### 16. The solar feasibility threshold and the default infrastructure-cost threshold differ

A complete rooftop application up to 10 kW is deemed accepted without a technical feasibility study. Rule 11(8) puts strengthening costs for installations up to 5 kW, or a higher State-prescribed capacity, in the licensee's revenue requirement. The 10 kW application threshold does not also establish who bears those costs. [2024 amendment, Rules 11(7A)–(8)](https://egazette.gov.in/WriteReadData/2024/252303.pdf#page=5) · [Cost proviso](https://egazette.gov.in/WriteReadData/2024/252303.pdf#page=6)

**Lean.** `a_solar_project_can_be_deemed_accepted_without_falling_in_the_default_strengthening_band` assumes a complete 8 kW application and no State increase in the 5 kW threshold. It verifies that the two branches produce different results.

### 17. Feasibility and commissioning each have a separate 15-day clock

Rule 11(7) requires a feasibility study and communication of its outcome within fifteen days, failing which feasibility is presumed. Rule 11(9) starts the separate fifteen-day period for signing, metering and commissioning from submission of the installation certificate. Measuring commissioning from receipt of the original feasibility application can report the wrong due date. [2024 amendment, Rule 11(7)](https://egazette.gov.in/WriteReadData/2024/252303.pdf#page=5) · [Commissioning, Rule 11(9)](https://egazette.gov.in/WriteReadData/2024/252303.pdf#page=6)

**Lean.** `the_two_solar_fifteen_day_periods_start_at_different_steps` uses assumed trigger days for the study and certificate. It compares the resulting due days under those inputs.

### 18. The national net-metering fallback uses the lower limit

The 2021 replacement of Rule 11(4) gives priority to State Commission arrangements. Where the regulations lack the specified arrangements, the Commission may allow net metering up to 500 kW or the sanctioned load, whichever is lower. Treating 500 kW as a universal entitlement would omit both the lower sanctioned load and the fallback condition. [2021 amendment, clause 3(a)](https://www.goaelectricity.gov.in/Regulations/Rights%20of%20Consumers%20%28Amendment%201%29%202021.pdf#page=3)

**Lean.** `the_2021_net_metering_fallback_uses_the_lower_limit_and_depends_on_state_regulations` compares two sanctioned loads and checks whether the assumed State regulations already provide an arrangement.

### 19. The temporary-connection rule has shorter service periods

The 2022 amendment inserted Rule 10(7) for construction and other temporary supply. It specifies 48 hours in the ordinary case and seven days where augmentation is required. Applying a permanent-connection queue to a qualifying temporary request can use the wrong period. [2022 amendment, Rule 10(7)](https://goaelectricity.gov.in/Regulations/Rights%20of%20Consumers%20%28Amendment%202%29%202022.pdf#page=4)

**Lean.** `the_2022_temporary_connection_rule_distinguishes_whether_augmentation_is_needed` assumes a temporary request within Rule 10(7) and compares the two periods in hours.

### 20. The enacted Time of Day schedule has sector, demand and installation triggers

The 2023 amendment to Rule 8A requires the Time of Day tariff by 1 April 2024 for commercial or industrial consumers above 10 kW, and by 1 April 2025 for other consumers apart from agriculture. It also provides for immediate effectiveness upon smart-meter installation for consumers with smart meters. A tariff implementation that uses only a load threshold can miss the sector and installation conditions. [2023 amendment, Rule 8A](https://www.goaelectricity.gov.in/Regulations/Rights%20of%20Consumers%20%28Amendment%203%29%202023.pdf#page=4)

**Lean.** `the_enacted_time_of_day_schedule_has_different_sector_and_demand_triggers` checks the scheduled dates for the stated examples before separately considering the smart-meter installation provision.

### 21. A higher monthly bill and an increase in sanctioned load use different triggers

Under Rule 5(5B), a monthly smart-meter maximum above sanctioned load can be used for that month's bill, with notice to the consumer. An upward sanctioned-load revision uses the lowest monthly excess maximum after at least three exceedances in a financial year, with the reset effective from the next financial year's billing cycle. A single high month does not meet the published reset criterion. [2023 amendment, Rule 5(5B)](https://www.goaelectricity.gov.in/Regulations/Rights%20of%20Consumers%20%28Amendment%203%29%202023.pdf#page=4)

**Lean.** `a_single_above_load_month_can_change_billing_without_triggering_the_annual_reset` tests the monthly input and the independent count that triggers the later reset. It does not calculate a particular tariff.

### 22. Smart-meter maximum demand cannot be used to penalise the pre-installation period

Rule 5(5A) prevents a penalty based on smart-meter maximum demand for the period before installation. Recording a peak value after installation and applying it to earlier periods exceeds the rule. [2023 amendment, Rule 5(5A)](https://www.goaelectricity.gov.in/Regulations/Rights%20of%20Consumers%20%28Amendment%203%29%202023.pdf#page=4)

**Lean.** `the_smart_meter_maximum_demand_penalty_protection_covers_the_preinstallation_period` starts with a penalty based on the smart reading and compares an assumed pre-installation period with a later one.

### 23. Provisional billing has an annual cap and a separate continued-billing condition

Rule 6(9) prohibits more than two provisional bills in one financial year. It separately gives a consumer the option to refuse dues where provisional billing continues beyond two cycles, subject to the stated force majeure exception, until an actual-read bill is raised. Two entries in a year's log and a sustained series of provisional cycles call for different checks. [2020 Rules, Rule 6(9)](https://www.goaelectricity.gov.in/Regulations/Gazette-Electricity-Rights-of-Consumers-Rules-2020.pdf#page=17)

**Lean.** `the_annual_provisional_bill_cap_and_continuing_provisional_billing_condition_are_distinct` models the annual count separately from continued billing. It tests two cycles, three cycles and the stipulated exception.

### 24. The Gazette prints two electricity reliability paragraphs as Rule 10(1)

The original English text labels the general supply obligation as Rule 10(1), then repeats `(1)` before the outage-parameter duty and uses `(2)` for outage monitoring. The 2022 amendment inserts additional sub-rules after the existing sub-rule (2). An index that assigns only one provision to the original label can drop an operative paragraph. [2020 Rules, Rule 10](https://www.goaelectricity.gov.in/Regulations/Gazette-Electricity-Rights-of-Consumers-Rules-2020.pdf#page=18) · [2022 amendment, clause 3](https://goaelectricity.gov.in/Regulations/Rights%20of%20Consumers%20%28Amendment%202%29%202022.pdf#page=3)

**Lean.** `the_two_original_rule_ten_paragraphs_share_a_label_and_2022_added_later_paragraphs` compares both visible original paragraph numbers and the start of the later insertion.

### 25. Automatic compensation depends on evidence of a remotely measurable default

Rule 13(1) provides for automatic compensation when a remotely monitorable parameter establishes a default. Rule 13(5) separately calls for an online claim facility. Forcing every evidenced remote default through the manual claim process would bypass the first requirement. [2020 Rules, Rule 13](https://www.goaelectricity.gov.in/Regulations/Gazette-Electricity-Rights-of-Consumers-Rules-2020.pdf#page=20)

**Lean.** `the_automatic_compensation_requirement_depends_on_remote_measurement_and_established_default` treats monitorability and confirmation of default as independent inputs. It tests cases where either is missing.

## Meter regulations and State decisions

### 26. The 2026 CEA meter provision distinguishes network coverage and State permission

The April 2026 amendment requires relevant smart meters for consumers in areas with a communications network within the Central Government's timelines, with a separate provision for connection ratings beyond the relevant standard. In areas without such a network, the State Commission may allow compliant prepayment meters. Network absence alone does not record that approval. [CEA Metering Amendment Regulations, regulation 2](https://egazette.gov.in/WriteReadData/2026/271483.pdf#page=3)

**Lean.** `without_a_communications_network_prepayment_depends_on_state_commission_permission` compares the ordinary network case and the availability of the prepayment route when no network is present. The special rating proviso is considered separately in the source.

### 27. The new low-voltage open-access meter category includes exactly 650 volts

The CEA amendment expressly makes the specified smart meter an interface meter for permitted open access at voltage not exceeding 650 V. Table 1 distinguishes this class from consumers above 650 V. The meter classification therefore depends on both open-access permission and the inclusive voltage limit. [CEA Metering Amendment Regulations, regulations 2–3](https://egazette.gov.in/WriteReadData/2026/271483.pdf#page=3) · [Table continuation](https://egazette.gov.in/WriteReadData/2026/271483.pdf#page=4)

**Lean.** `the_low_voltage_open_access_meter_text_includes_exactly_six_hundred_and_fifty_volts` checks 650 and 651 V and a case without open-access permission. It concerns the specific interface-meter class.

### 28. Daily consumer access and daily smart-meter reading are separate duties

The national 2023 amendment to Rule 5(5) requires remote reading of smart meters at least once a day. MERC's 2024 Regulation 15.4.4 generally describes monthly remote reading of pre-payment meters and specifically gives smart-prepayment consumers at least daily access to consumption and balance. A record showing monthly remote reading and daily consumer access still leaves the national daily smart-meter reading requirement to be verified. [2023 amendment, Rule 5(5)](https://www.goaelectricity.gov.in/Regulations/Rights%20of%20Consumers%20%28Amendment%203%29%202023.pdf#page=4) · [MERC First Supply Code Amendment, Regulation 15.4.4](https://merc.gov.in/wp-content/uploads/2024/07/SOP-1st-amendment-Regulation-2024.pdf#page=8)

**Lean.** `daily_consumer_access_does_not_supply_the_separate_daily_smart_meter_reading` assumes a smart pre-payment meter within these provisions. It checks that the daily access and daily reading fields are both needed in the model.

### 29. Maharashtra's meter-test reconciliation period uses the shorter lookback

MERC Regulation 15.6.2 uses the shorter of six months and the time since the last test for reconciliation based on meter-test results. The same regulation separately addresses contested tests and fee refunds. Applying six months to all cases can reopen a longer interval than the regulation specifies. [Maharashtra Supply Code, Regulation 15.6.2](https://merc.gov.in/wp-content/uploads/2022/07/Supply-Code-Regulations-2021-English.pdf#page=36) · [2024 supply-code amendment](https://merc.gov.in/wp-content/uploads/2024/07/SOP-1st-amendment-Regulation-2024.pdf)

**Lean.** `the_maharashtra_meter_reconciliation_uses_the_shorter_of_six_months_and_time_since_last_testing` compares a last test four months ago and one nine months ago, assuming the meter-test reconciliation procedure applies.

### 30. Maharashtra preserves pending cases in the old forum while redrawing circles

The 2024 grievance amendment requires a forum per distribution circle subject to the Greater Mumbai proviso. A former multi-circle forum ordinarily becomes the forum for the circle in which it sits. Pending grievances on the notification date stay with the existing forum to be decided there. An automated case transfer based only on the new circle boundary could move an existing dispute incorrectly. [Maharashtra CGRF First Amendment, Regulation 2.1](https://merc.gov.in/wp-content/uploads/2024/03/Gazette-First-Amendment-Regulations.pdf#page=3)

**Lean.** `the_maharashtra_circle_reorganisation_preserves_the_original_forum_for_pending_cases` assumes an old multi-circle forum and checks whether a case pending on the notification date keeps that forum under the transition provision.

### 31. Maharashtra reassigned Pune's ombudsman jurisdiction in March 2026

The March notification repeals the October 2025 notification that provided separate Pune, Mumbai and Nagpur offices. It withdraws the Pune constitution letters and lists Pune district under the Mumbai Ombudsman, with immediate effect. A directory retaining the separate Pune office would point a grievance to an institution the new notice withdrew. [Maharashtra Ombudsman jurisdiction notification, 27 March 2026](https://merc.gov.in/wp-content/uploads/2022/07/Final-Notification-Approved-27032026.pdf#page=1)

**Lean.** `the_march_2026_notification_assigns_pune_to_mumbai_and_cancels_the_separate_pune_office` checks both the transcribed district assignment and the withdrawal of the separate office.

### 32. Existing Delhi grievance orders have a separate enforcement route

Delhi's March 2026 public notice identifies the licensee's grievance forum, representation to the Ombudsman following a grievance decision, and an application to DERC under section 142 when the licensee fails to comply with the forum or Ombudsman order. Recording the case as dealt with once a decision issues can hide the separate compliance problem. [DERC public notice, parts B–D](https://www.derc.gov.in/sites/default/files/PUBLIC%20NOTICE%2030.03.2026%20%281%29.pdf#page=2)

**Lean.** `noncompliance_with_the_grievance_order_has_a_separate_delhi_enforcement_route` assumes the relevant order exists and tests the compliance condition for the separate enforcement route described in the notice.

### 33. Delhi's 2025 corrigendum changed the payment clock for notified government works and deleted two interest terms

The original Seventh Amendment included working-capital interest in the estimated cost and late interest after 45 days for specified government works. The corrigendum retains a maximum of 45 days to release the balance after the required documents, deletes both interest clauses, and changes the documentary and advance-recovery provisions. Retaining the original interest fields in a payment model would misstate the corrected text. [Seventh Amendment, Regulation 2.0](https://www.derc.gov.in/sites/default/files/Delhi%20Electricity%20Regulatory%20Commission%20%28Supply%20Code%20and%20Performance%20Standards%29%20%28Seventh%20Amendment%29%20Regulations%2C%202025.pdf#page=2) · [25 June corrigendum](https://www.derc.gov.in/sites/default/files/Corrigendum%20to%20SOP%207th%20Amendment.pdf#page=1)

**Lean.** `the_delhi_corrigendum_keeps_a_payment_deadline_and_deletes_the_two_interest_clauses` checks the corrected deadline and deletion of the two specified clauses for a covered work order.

### 34. Delhi's July 2026 EV demand-note exception is tied to scheme sites and load

The Removal of Difficulty Fourth Order applies to sites identified by the State Nodal Agency under PM E-DRIVE or a successor or amended scheme for the purpose. For low-tension connections up to 200 kW, it requires the demand note to include the listed upstream infrastructure and to identify the relevant payee. The exceptional demand-note heads depend on scheme designation as well as load. [DERC Fourth Order, clauses 1–3](https://www.derc.gov.in/sites/default/files/final%20order_1.pdf#page=3)

**Lean.** `the_delhi_upstream_cost_demand_note_depends_on_scheme_site_and_load` assumes low-tension supply and compares the exact load limit, a load above it and a site outside the specified scheme.

### 35. Delhi requires separate accounting of scheme infrastructure costs outside the ordinary revenue requirement

The July 2026 order excludes PM E-DRIVE costs, including the upstream costs claimed in demand notes, from the licensee's revenue requirement to avoid passing them to consumers. It also requires separate accounts for works and payments. Identifying the cost on a demand note leaves the accounting safeguard to be checked. [DERC Fourth Order, clause 4](https://www.derc.gov.in/sites/default/files/final%20order_1.pdf#page=3) · [Separate accounts](https://www.derc.gov.in/sites/default/files/final%20order_1.pdf#page=4)

**Lean.** `the_delhi_ev_scheme_excludes_the_cost_from_arr_and_requires_separate_accounts` checks both transcribed requirements for the specified costs.

## Revised November 2026 consultation

### 36. The proposed commencement was still under consultation on the review date

The Ministry's 23 November letter names the text as a revised draft, invites comments until 23 December 2026 and identifies 1 April 2027 as the proposed commencement. The attached draft has a placeholder Gazette number and month. A document index assigning an operative date from the attachment alone would misidentify its stage. [Ministry consultation letter and draft, pages 1–2](https://www.powermin.gov.in/static/uploads/2026/11/91cbea9d2d77a3f233f8cfce17c3329a.pdf#page=1)

**Lean.** `the_revised_draft_was_still_within_its_comment_period_on_the_review_date` checks the order of the review date, the published comment deadline and the proposed commencement. It assumes the dated letter is the current consultation record.

### 37. The draft would add non-metropolitan municipal corporations to the shortest period

The 2024 text gives three days to metropolitan areas and seven to other municipal areas. The revised draft retains the three-day value but adds municipal corporation areas to that category. This changes the modeled due date for a non-metropolitan municipal corporation if the wording is enacted. [2024 amendment, Rule 4(11)](https://egazette.gov.in/WriteReadData/2024/252303.pdf#page=4) · [November draft, clause 3](https://www.powermin.gov.in/static/uploads/2026/11/91cbea9d2d77a3f233f8cfce17c3329a.pdf#page=2)

**Lean.** `the_draft_would_change_the_limit_for_a_nonmetropolitan_municipal_corporation` assumes the corporation is outside a metropolitan area and compares the enacted and draft time limits.

### 38. The draft outlier screen uses strict default cutoffs and a separate resolution period

The proposed Rule 6(13) flags consumption exceeding five times or falling below one-fifth of the preceding six-cycle average, subject to limits set by the State Commission. It gives 30 days from bill generation to resolve the flagged case and proposes a separate implementation period. Flags treating equality as sufficient can select a different set of bills under the printed default. [November draft, clause 4](https://www.powermin.gov.in/static/uploads/2026/11/91cbea9d2d77a3f233f8cfce17c3329a.pdf#page=3)

**Lean.** `the_draft_default_billing_flags_use_strict_upper_and_lower_bounds` assumes an average of 100 and no different State limit. It compares values at and just beyond each threshold.

### 39. The draft outlier-bill disconnection protection depends on continuing average payment

The draft provides that supply shall not be disconnected for a flagged bill if the consumer continues paying charges based on the preceding six cycles' average until resolution. The proposed trigger is a covered outlier review and the protection is conditional on continued payment. The existing section 56(1) deposit rule uses its own mechanism and premises. [November draft, clause 4, proviso](https://www.powermin.gov.in/static/uploads/2026/11/91cbea9d2d77a3f233f8cfce17c3329a.pdf#page=4) · [Electricity Act, section 56(1)](https://thc.nic.in/Central%20Governmental%20Acts/Electricity%20Act%2C%202003.pdf#page=34)

**Lean.** `the_draft_no_disconnection_proviso_depends_on_average_payments_while_review_is_pending` models only the proposed conditions and checks the consequences of payment ceasing or the review being resolved.

### 40. The revised draft proposes a different Time of Day timetable

The enacted 2023 rule specified April 2024 and April 2025 dates, with an installation trigger for smart meters. The revised draft proposes April 2028 for consumers exceeding 10 kW and an April 2029 outer date for the other applicable consumers, with State Commission action. A tariff calendar built from the draft would therefore differ from the currently published 2023 rule. [2023 amendment, Rule 8A](https://www.goaelectricity.gov.in/Regulations/Rights%20of%20Consumers%20%28Amendment%203%29%202023.pdf#page=4) · [November draft, clause 5](https://www.powermin.gov.in/static/uploads/2026/11/91cbea9d2d77a3f233f8cfce17c3329a.pdf#page=4)

**Lean.** `the_draft_tod_schedule_would_change_the_enacted_deadline_for_the_compared_consumers` compares a covered commercial or industrial non-agricultural example and two volumes under the proposed non-agricultural schedule. It checks no State tariff determination.

### 41. The draft's default storage threshold has a distinct later start date

Proposed Rule 11(4A) allows the Commission to prescribe a threshold. The proviso supplies a default for capacity exceeding 10 kW where the Commission has not specified the threshold. The general draft commencement is 1 April 2027, while the proviso is proposed for 1 April 2028. Applying the 10 kW default one year early would collapse the two milestones. [November draft, clause 1](https://www.powermin.gov.in/static/uploads/2026/11/91cbea9d2d77a3f233f8cfce17c3329a.pdf#page=2) · [Proposed Rule 11(4A)](https://www.powermin.gov.in/static/uploads/2026/11/91cbea9d2d77a3f233f8cfce17c3329a.pdf#page=6)

**Lean.** `the_draft_storage_fallback_has_its_own_2028_date_and_an_exclusive_ten_kw_threshold` assumes the Commission has exercised the prescribed option in the specified-threshold example. It contrasts that with the default and tests the exact 10 kW boundary.

### 42. The draft distinguishes installed renewable capacity from permitted export

The draft allows the installed unit to exceed sanctioned load within State Commission limits. Its proviso separately requires specific licensee authorisation for export in excess of sanctioned load and addresses compensation and penalty for unauthorised excess supply. A capacity approval entry alone would leave the export condition outstanding. [November draft, clause 6(i)](https://www.powermin.gov.in/static/uploads/2026/11/91cbea9d2d77a3f233f8cfce17c3329a.pdf#page=4) · [Continuation](https://www.powermin.gov.in/static/uploads/2026/11/91cbea9d2d77a3f233f8cfce17c3329a.pdf#page=5)

**Lean.** `under_the_draft_an_installed_capacity_permission_would_not_itself_authorise_excess_injection` assumes a sanctioned load and tests export at and above that load with and without the separate authorisation.

### 43. The proposed ninety days concern the company forum stage

The revised draft provides for a company forum and a district or municipality forum. It gives the consumer 90 days from the lower forum decision to approach the company forum and separately uses a 45-day upper limit for disposal of a grievance from receipt. The company-stage approach period is not a single deadline for both disposing of the grievance and going to the Ombudsman. [November draft, clause 7(i)–(ii)](https://www.powermin.gov.in/static/uploads/2026/11/91cbea9d2d77a3f233f8cfce17c3329a.pdf#page=6) · [Proposed periods](https://www.powermin.gov.in/static/uploads/2026/11/91cbea9d2d77a3f233f8cfce17c3329a.pdf#page=7)

**Lean.** `the_draft_company_forum_approach_period_is_a_different_clock_from_initial_disposal` checks the two printed durations under their distinct modeled events. It does not determine an Ombudsman filing date.

## Reproduction and coverage

The pinned nationwide screen reads 96,813 legislative and regulatory text records. This pass uses published national instruments, judicial decisions, Maharashtra and Delhi records and the Ministry consultation to verify the resulting legal comparisons. Other State supply codes and later individual proceedings can change the facts applicable to a specific dispute.

Download the materials in [sources.csv](data/electricity-consumer-connections-and-metering/sources.csv). Extract each PDF's text beside the PDF with physical-page delimiters `--- PDF N ---` starting at one. The layout observations identify wording visible directly in the rendered pages. Run the scanner with the pinned corpus, source directory, data directory and output directory.

```sh
python vulnerabilities/tools/scan_electricity_consumer_connections_and_metering.py \
  /path/to/india-corpus /path/to/sources \
  vulnerabilities/data/electricity-consumer-connections-and-metering /path/to/results
```

[Source checks](data/electricity-consumer-connections-and-metering/checked-anchors.csv) · [Numbered provisions](data/electricity-consumer-connections-and-metering/numbered-units.csv) · [Layout evidence](data/electricity-consumer-connections-and-metering/manual-evidence.csv) · [Corpus coverage](data/electricity-consumer-connections-and-metering/corpus-coverage.csv) · [Corpus hits](data/electricity-consumer-connections-and-metering/corpus-mentions.csv)
