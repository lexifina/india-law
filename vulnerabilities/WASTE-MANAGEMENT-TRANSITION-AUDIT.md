# Solid waste and construction waste transition audit

Review cutoff 10 December 2026. This pass checks the Union's solid-waste and construction-waste replacement instruments, their predecessors, an earlier draft, amendments, one Delhi-NCR direction and the Supreme Court's compensation and legacy-waste proceedings. It adds 36 source-verified findings and checks with 36 Lean theorems. The cases include drafting defects, demonstrable boundary cases, transition and implementation checks, and controls that narrow apparent conflicts. [Lean module](lean/IndiaWasteManagement.lean)

## Sources and method

The review indexed 163 rules, schedules and printed forms in the four principal instruments and the 2024 construction-waste draft. It checked 192 PDF pages across 12 source files. It follows Global Law's pinned-source workflow by screening addresses, dates, amounts and scope, considering the strongest contextual reading, and checking the surviving differences against the issued text and the Court record. The source manifest lists the electronic documents and selected physical PDF pages. [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Source manifest](data/waste-management/sources.csv) · [Indexed units](data/waste-management/indexed-units.csv) · [Visual evidence log](data/waste-management/manual-evidence.csv)

For the predecessor solid-waste rules the scope reading includes the 2020 addition of villages with over 3,000 residents and the compartmentalised collection requirement. The 2019 amendment changes the colour specified in one collection clause and leaves the studied application threshold and generator segregation clause intact. Routine Gazette and CPCB portal searches for related instruments were compared with the dated Court record. The two public landing pages establish publication of the portals. The public pages describe expected functionality. Registration, data submission, certificate settlement and district-level coverage require separate verification. [2019 amendment](https://moef.gov.in/uploads/pdf-uploads/pdf_684013eb1dcf87.38484860.pdf#page=2) · [2020 amendment](https://moef.gov.in/uploads/pdf-uploads/pdf_6840145474d8e5.50899132.pdf#page=2) · [Solid-waste portal](https://swm.cpcb.gov.in/) · [Construction-waste portal](https://cdwm.cpcb.gov.in/about-system)

Lean checks explicit transcriptions and counterexamples. The theorem sentences below identify the source assumptions. The proofs cannot independently establish what the text means in litigation, how a portal actually behaves, or whether the source record contains every amendment or later decision. The earlier Punjab public-service case already covers de-notification of a listed construction-waste authorisation and is outside the count here. [Punjab transition case](PUBLIC-SERVICE-DELIVERY-AUDIT.md#16-the-construction-waste-service-de-notification-names-a-date-51-days-before-the-gazette-issue)

## Construction and demolition waste

### 1. The first recycling target year precedes commencement

**Temporal mismatch.** The enacted First Schedule sets 25% recycling targets for reconstruction and demolition in 2025–26. That financial year ended on 31 March 2026, one day before the rules came into force. The draft had aligned the first row with a proposed start of 1 April 2025. The final rules changed the start date and the percentage while retaining the year label. [Final rule 1](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=19) · [Enacted First Schedule](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=33) · [Draft rule 1](https://egazette.gov.in/WriteReadData/2024/255936.pdf#page=21) · [Draft Schedule I](https://egazette.gov.in/WriteReadData/2024/255936.pdf#page=33)

**Lean** `the_first_construction_recycling_target_year_ended_before_commencement` assumes the draft proposed 1 April 2025, the financial year closes on 31 March and the enacted commencement date is 1 April 2026. It proves that the 25% row falls entirely before commencement. Any enforceability determination requires legal interpretation.

### 2. The next recycling target uses pre-commencement waste as its reference base

**Transition check.** The 2026–27 row requires 50% of recyclable waste generated in the preceding year, as assessed by the local or development authority. The base period is 2025–26, when the predecessor rules governed. A current-year obligation can use historic data. The separate question is whether records and assessment methods from that year supply the required base. [Rule 1 and savings](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=19) · [First Schedule and footnote](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=33)

**Lean** `the_first_current_year_recycling_target_uses_precommencement_waste` assumes the schedule uses April–March financial years and the assessment is on eligible recyclable waste. It computes the year and rate, leaving availability and legal sufficiency of records to factual review.

### 3. The First Schedule caption points back to registration

**Incorrect reference.** The caption cites rule 4(2), which lists entities required to register. Rule 4(1) expressly requires every producer to meet the First Schedule targets. The operative forward reference makes the duty identifiable. [Rule 4](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=21) · [First Schedule](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=33)

**Lean** `the_construction_recycling_schedule_caption_points_to_registration` assumes the caption and operative provision have been transcribed as rule and sub-rule pairs. It compares the two addresses.

### 4. The producer plan threshold switches from waste tonnage to building area

**Coverage change.** The 2016 plan and approval requirement used daily and monthly project tonnage. The 2025 rules define a producer by control of a building or building-complex project of at least 20,000 square metres of built-up area. Ordinary waste-generator duties under rule 9(1) still apply to covered smaller projects. [2016 rule 4](https://environmentclearance.nic.in/writereaddata/LegalRepository/21-445.pdf#page=17) · [2025 definition](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=20) · [Producer plan](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=22) · [General generator duties](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=25)

**Lean** `construction_producer_coverage_uses_area_where_the_old_plan_used_tonnage` assumes two building projects satisfy the relevant role definitions. It compares a 19,999 m² project producing 25 tonnes in a day with a 20,000 m² project below both old tonnage triggers. The older wording is awkward at exactly 20 tonnes, so the examples use values on either side.

### 5. The material denominator changes the calculated utilisation result

**Quantitative tension.** Rule 8(7) refers to virgin or fresh material and excludes listed materials. The Second and Third Schedule column headings use total construction or road-construction materials. A calculation that includes recycled material in the total can demand more than one based on the virgin component. [Rule 8(7)–(8)](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=25) · [Second Schedule](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=33) · [Third Schedule](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=34)

**Lean** `the_two_printed_construction_denominators_can_change_the_outcome` assumes a covered project uses 80 eligible virgin units and 20 eligible recycled units, with a 25% target and consistent units. It verifies that 20 meets 25% of 80 and falls short of 25% of 100. The model leaves reconciliation of the rule and headings to the implementing authority.

### 6. Building and road projects use different events to choose a target year

**Schedule check.** The Second Schedule selects the year in which the waste utilisation plan was approved. The Third Schedule uses commencement of road construction and provides a route to seek an exemption in special cases. [Second Schedule note 1](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=33) · [Third Schedule notes 1 and 4](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=34)

**Lean** `buildings_and_roads_select_target_years_using_different_events` assumes the relevant building-plan and road-commencement events fall in 2027–28 and 2028–29 respectively, and there is no road exemption. It checks the printed 10% building and 10% road results and the different results if the years are switched.

### 7. Neither worked recycling example fits the stated certificate denominations

**Quantitative mismatch.** The rule 6 examples yield 96 tonnes for on-site processing and 80 tonnes for off-site processing. Rule 6(4) prescribes denominations of 100, 200, 500 and 1,000 tonnes. The examples leave a question about handling a fractional balance or credit below 100 tonnes. [Rule 6 worked calculation](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=23) · [Rule 6(4)](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=24)

**Lean** `the_gazette_examples_do_not_fit_exact_whole_certificate_denominations` assumes the worked product amount is 100 tonnes, the conversion factor is 0.8 and the printed weights are 1.2 and 1.0. It verifies both results and divisibility under the listed denominations. Aggregation across batches and portal accounting are outside the model.

### 8. A producer's purchase cap can fall below the smallest certificate

**Quantitative mismatch.** Rule 7(1) allows purchases up to current liability plus past liability and 5% of current liability. With 90 tonnes current liability and zero past liability, the cap is 94.5 tonnes, below the smallest 100-tonne certificate. Rule 5(10) prescribes purchase from a registered recycler as the route to meet the target. [Rule 5(10)](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=22) · [Rules 6(4) and 7(1)](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=24)

**Lean** `a_ninety_tonne_liability_can_be_smaller_than_any_permitted_purchase` assumes certificates are traded in whole prescribed denominations and no alternative splitting, credit or rounding rule has been established for the example. It proves that the 90-tonne case cannot buy one listed certificate under the cap and that a 100-tonne liability can.

### 9. The lowest figure controls when comparable reported recycling figures disagree

**Compliance check.** Rule 5(11) takes the lowest figure in a mismatch between producers, recyclers and intermediate storage operators. A genuine zero in one of the comparable reports can therefore determine the amount credited. [Rule 5(9)–(12)](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=22)

**Lean** `the_lowest_cross_verified_recycling_amount_controls` assumes all three inputs are submitted comparable figures in the same unit. It evaluates the minimum for two examples. A missing entry has no assumed numeric value.

### 10. The two portal deadlines start from different events

**Transition check.** The construction-waste rule measures six months from the April 2025 notification, giving an October 2025 calendar milestone before general commencement. The solid-waste rule measures six months from commencement, giving an October 2026 anniversary. The two dates describe what the rules require on paper. [Construction rule 1](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=19) · [Construction rule 14(2)](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=27) · [Solid-waste rule 16(1)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=93)

**Lean** `the_two_portal_deadlines_run_from_different_starting_events` assumes month arithmetic is sufficient for the ordering. It verifies both six-month intervals, without assuming the date any portal function was first available.

### 11. Local construction-waste facility obligations have an anniversary just after commencement

**Transition check.** Rule 16 uses one year from notification for State support and for establishment of local, regional or cluster facilities. The notification is dated 2 April 2025 and the Gazette issue is dated 4 April 2025. Either printed date places the anniversary in the first week of April 2026. [Gazette issue date](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=1) · [Dated notification and rule 1](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=19) · [Rule 16(1)(b)](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=28) · [Rule 16(2)(e)](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=29)

**Lean** `both_printed_construction_publication_dates_put_the_facility_anniversary_in_april` assumes an anniversary calculation for each printed date. It proves the ordering relative to 1 April 2026 and leaves selection of the legal notification date and local performance open.

### 12. Local annual reporting comes before two entity filing dates

**Reporting sequence.** The local authority's online annual report is due on 30 April for the preceding financial year. Registered entities have until 15 May to furnish specified annual data. Storage operators and recyclers have until 30 May for their annual returns in addition to their half-yearly data filings. [Rules 11(d) and 12(f)](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=26) · [Rule 19](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=31)

**Lean** `construction_local_reports_can_fall_due_before_the_entity_data_and_return` assumes the rules are applied in one reporting cycle using the printed deadlines. It verifies their order. It leaves room for earlier inputs or existing portal information the authority could use.

### 13. The first April half-year filing refers to a period before commencement

**Transition ambiguity.** Rules 11(d) and 12(f) call for data about the preceding half year by 15 April and 15 October. Read on the ordinary half-year cycle, the 15 April 2026 filing points back to the period ending 31 March 2026. [Commencement rule](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=19) · [Half-year filing clauses](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=26)

**Lean** `the_first_april_construction_filing_refers_to_a_precommencement_half_year` assumes the form uses the preceding completed financial half year and the first April filing date is read literally. It proves the period ended before commencement and the filing date follows it. It leaves which return an existing entity actually had to file to the transition interpretation.

### 14. The interim storage time cap expressly serves the space-constraint case

**Scope check.** Rule 17(2) names two triggers for intermediate storage. The 120-day limit with prior approval for an extension up to 180 days in rule 17(3) expressly describes storage caused by space constraints at a functioning facility. Rule 5(6) separately requires provision for intermediate storage until a recycling facility starts operating. [Rule 5(6)](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=22) · [Rule 17(2)](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=29) · [Rule 17(3)–(5)](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=30)

**Lean** `the_fixed_storage_clock_is_expressly_tied_to_space_constraints` assumes the duration clause is read according to its expressly stated trigger. It computes the limits with and without approval and shows the clause supplies no number for the no-facility branch. Other duties and operating constraints continue to apply.

### 15. A compensation second appeal has a deposit gate

**Appeal check.** Rule 23 gives a first appeal to the State or territory environment secretary and a second appeal for a decision relating to environmental compensation. The second appeal goes to the Union Ministry's Additional Secretary with proof of a 20% deposit, refundable on a favourable decision. The ordinary filing windows are 30 days from communication, with sufficient-cause relief, and the disposal clock is 60 days from receipt. [Rule 23](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=32)

**Lean** `construction_compensation_has_a_distinct_second_appeal_gate` assumes the deposit comparison concerns rule 23 itself and the model starts with an appealable first decision. It checks the second-appeal condition, the deposit and the separation of filing and disposal windows.

### 16. The compensation refund decreases with delay and can be barred independently

**Remedy check.** Payment alone leaves the recycling obligation outstanding. Rule 18(4) permits return of 85%, 60% or 30% on qualifying cure within one, two or three years. Rule 18(5) bars return where false information results in excess certificate generation. [Rule 18(4)–(6)](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=30)

**Lean** `construction_compensation_refunds_decline_and_the_false_information_bar_controls` assumes a refund would otherwise be available, the cure buckets are applied in order and the false-information condition means actual excess certificate generation. It checks the rates and the independent bar. Award or repayment in a particular case depends on the statutory process.

### 17. The predecessor reporting form calls for a nonexistent Schedule IV

**Historical missing reference.** Form IV in the 2016 construction-waste rules asks for a progress summary on Schedule IV. The instrument has Schedules I–III. The form also requests a report on the real Schedule III. This finding concerns the printed predecessor, including its relevance to preserved earlier acts and omissions. [Schedules I–III](https://environmentclearance.nic.in/writereaddata/LegalRepository/21-445.pdf#page=19) · [Schedule III table](https://environmentclearance.nic.in/writereaddata/LegalRepository/21-445.pdf#page=22) · [Form IV, items 4 and 5](https://environmentclearance.nic.in/writereaddata/LegalRepository/21-445.pdf#page=27) · [Successor savings](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=19)

**Lean** `the_old_construction_annual_report_form_names_an_absent_schedule` assumes the form reference and complete schedule inventory come from the Gazette. It tests membership of both referenced schedules.

### 18. A Delhi-NCR demolition declaration can apply below the national producer threshold

**Cross-instrument check.** CAQM Direction 97 requires a demolition-waste estimate before building-plan approval in covered cities for a project on a plot of at least 200 m² where demolition precedes construction or reconstruction. It also provides for a disposal receipt and checks before completion or occupancy certification. The national producer definition instead measures at least 20,000 m² of built-up area. [CAQM Direction 97, paragraph 17](https://caqm.nic.in/WriteReadData/LINKS/1563%20DT%20Direction%20No%2097%20%2820022026%29cba20dda-1bdc-4db9-b633-2efbcc03cb25.pdf#page=7) · [Commencement and receipt checks](https://caqm.nic.in/WriteReadData/LINKS/1563%20DT%20Direction%20No%2097%20%2820022026%29cba20dda-1bdc-4db9-b633-2efbcc03cb25.pdf#page=8) · [National definition](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=20)

**Lean** `the_ncr_demolition_declaration_can_apply_below_the_national_producer_area` assumes an in-scope city and demolition before building work, with a 200 m² plot and 400 m² built-up area. It checks the two different metrics and tests the plot threshold and geographical conditions.


## Solid waste and the Supreme Court proceedings

### 19. Both replacement instruments preserve earlier acts and omissions

**Savings check.** The two successors supersede their respective 2016 rules with a clause preserving things done or omitted before supersession. Both commenced on 1 April 2026. [Solid-waste preamble and rule 1](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=79) · [Construction-waste preamble and rule 1](https://www.moef.gov.in/uploads/pdf-uploads/pdf_68400a20010e08.34881498.pdf#page=19)

**Lean** `both_successor_notifications_save_conduct_before_the_shared_start` assumes the conduct is an act or omission under the relevant predecessor and is dateable to 31 March or 1 April 2026. It checks the temporal boundary. Continuing conduct, expiring permissions and procedural savings may require a separate analysis.

### 20. The rural reach expands beyond the predecessor's amended village threshold

**Coverage check.** The 2020 amendment had already added villages with more than 3,000 residents to the older rule 2 list. The 2026 rule 2 covers every rural local body and entities in its jurisdiction. A village outside the other older categories can therefore gain coverage without crossing a population threshold. [2016 rule 2](https://legislations.in/gazette/2016/169079.pdf#page=52) · [2020 amendment](https://moef.gov.in/uploads/pdf-uploads/pdf_6840145474d8e5.50899132.pdf#page=2) · [2026 rule 2](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=79)

**Lean** `the_successor_covers_rural_areas_below_the_amended_village_threshold` assumes the example is covered by a rural local body and would depend on the village limb under the older rule. It checks the strict 3,000 threshold and the new local-body condition.

### 21. The solid-waste floor-area test can capture a lower-volume generator

**Coverage check.** The 2016 bulk-generator definition used average generation exceeding 100 kg per day for the listed entities. The 2026 rule 3(1)(i) adds alternative floor-area and water-consumption limbs to the waste-generation limb. The floor-area limb is expressly inclusive at 20,000 m². [2016 definition](https://legislations.in/gazette/2016/169079.pdf#page=52) · [2026 definition](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=79) · [Listed users](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=80)

**Lean** `the_new_solid_waste_floor_area_branch_does_not_require_high_waste_tonnage` assumes the entity is listed in both instruments and produces 70 kg a day. It checks the area limb at 20,000 m² and 19,999 m², without deciding the legal treatment of water or waste quantities at other thresholds.

### 22. The source-segregation rule moves sanitary waste to its own stream

**Transition check.** Under 2016 rule 4(1), generators used three streams and placed securely wrapped sanitary waste with dry or non-biodegradable waste. The 2026 rule 5(1) uses four streams, including a separate sanitary stream and special-care waste. [2016 rule 4(1)](https://legislations.in/gazette/2016/169079.pdf#page=55) · [2026 rule 5(1)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=84)

**Lean** `sanitary_waste_has_its_own_stream_in_the_new_source_rule` assumes the lists contain the streams named for source segregation. It checks the counts and the separately named sanitary category. Construction and horticultural waste have their own clauses.

### 23. The annual filing date can precede the portal's permitted rollout window

**Reporting sequence.** The successor specifies 30 June annual online reporting for specified entities and local bodies. Rule 16(1) gives the Central Board six months from 1 April to establish and operate the registration and returns system. On the face of the calendar, a June 2026 filing date precedes the end of that rollout window. [Rule 16(1)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=93) · [Rule 20(1)–(2)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=95)

**Lean** `the_solid_waste_annual_reporting_date_precedes_the_portal_outer_window` assumes calendar months are used and the annual language is read literally in the first year. It verifies the order of the published dates. Portal functionality, transitional directions and which return was due depend on additional evidence.

### 24. The sanitary-landfill schedule needs to be read with the processing-link proviso

**Textual tension.** Schedule II(C)(ii) directs waste to sanitary landfill while processing facilities are being set up. Rule 14(4) limits landfill disposal, provides for temporary handling with fees and onward processing, and expressly bars deposit of the specified waste when an operational landfill lacks a processing link. [Rule 14(4) and provisos](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=91) · [Schedule II(C)(ii)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=115)

**Lean** `a_landfill_without_a_processing_link_exposes_a_literal_textual_tension` assumes the waste is within the special proviso and adequate processing is not yet in place. It shows that the schedule's broad instruction and the express no-link bar can point in different directions if read literally. The control for interpretation is to read the schedule subject to rule 14(4).

### 25. Two authorisation forms point to the landfill rule

**Incorrect references.** Forms I and II give references to clauses (iii) and (v) under rule 14(1), respectively. Rule 14(1) concerns site identification and has no such clauses. Rule 41(1)(iii) and (v) expressly govern Form I applications and Form II issuance. Form I also carries other valid references. [Rule 14(1)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=91) · [Rule 41(1)(iii) and (v)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=111) · [Form I](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=123) · [Form II](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=124)

**Lean** `two_solid_waste_authorisation_forms_point_to_the_landfill_rule` assumes the printed back references and the express authorisation provisions have been transcribed. It shows neither suspect address matches the operative pair.

### 26. The rural reporting form points to the adjacent grievance clause

**Incorrect reference.** Form IV cites rule 40(2)(xv), which establishes grievance redress and separate reporting about grievances. Rule 40(2)(xiv) expressly requires Form IV for the solid-waste report. The caption also correctly cites rule 20(2). [Rule 20(2)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=95) · [Rule 40(2)(xiv) and (xv)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=110) · [Form IV](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=131)

**Lean** `the_rural_annual_report_form_points_to_the_grievance_clause` assumes the clause numbers are read as Roman numerals. It checks the caption against the operative annual-report direction.

### 27. Two rural population boundaries can select two deadlines

**Overlapping schedule rows.** Schedule I sets 18 months for 20,000 and above, 24 months for 10,000–20,000, and 36 months for up to 10,000. Reading the middle interval as inclusive, as the table is printed, gives two candidate times at each boundary. [Schedule I](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=114)

**Lean** `both_rural_population_boundaries_can_match_two_schedule_rows` assumes inclusive endpoints on the printed middle band and a duty that expressly invokes Schedule I. It computes both matches at 10,000 and 20,000 and a single match at 15,000.

### 28. The all-urban row overlaps the more specific urban rows on its face

**Overlapping schedule rows.** Schedule I prints 18 months for million-plus cities, 24 months for the 5–10 lakh band and 36 months for all urban areas. A reading that applies the specific rows first gives an administrable residual meaning to the broad row. [Schedule I](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=114)

**Lean** `the_all_urban_areas_row_also_reads_on_larger_cities` assumes the broad row is read literally and the examples lie away from the interval endpoints. It lists every matching row for cities of 1.1 million, 750,000 and 400,000 residents.

### 29. The co-processing reference points to the industrial-use table

**Cross-reference check.** Rule 13(2) points to rule 11(1), which regulates industrial use of specified fuel fractions and prints a fuel substitution table. Rule 13(1) separately sets the general landfill exclusion for non-recyclable waste at or above its calorific threshold. The court or regulator may give the reference its literal narrower effect, so the audit records both source provisions. [Rule 11(1)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=89) · [Rule 13(1)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=90) · [Rule 13(2)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=91)

**Lean** `the_coprocessing_rule_points_to_the_industrial_table` assumes the two rule addresses match the published text. It establishes that the printed target is the industrial table provision and differs from the adjacent general landfill threshold.

### 30. The two calorific cutoff tests disagree at exactly 1,500

**Boundary mismatch.** Rule 13(1) applies the landfill prohibition to qualifying non-recyclable waste at 1,500 kcal/kg or more. The definitions of combustible waste and co-processing use a value exceeding 1,500, and the relevant row of rule 11(1)'s table uses a strict greater-than threshold. [Definitions of combustible waste and co-processing](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=80) · [Rule 11(1) table](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=89) · [Rule 13(1)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=90)

**Lean** `exactly_fifteen_hundred_passes_only_the_inclusive_calorific_test` assumes the same qualifying material and reported unit for the compared tests. It evaluates the two numeric predicates at the boundary. The proof leaves other constituents, standards and legally available processing routes outside the model.

### 31. The sanitary-landfill schedule names the superseded e-waste rules

**Stale external reference.** Schedule II(A)(x) directs e-waste management under the 2016 e-waste rules as amended. The e-waste rules of 2022 superseded the 2016 instrument with savings and commenced on 1 April 2023. The newer sector-specific rules and their amendments have to be consulted for current conduct. [Solid-waste Schedule II(A)(x)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=115) · [E-waste 2022 preamble and rule 1](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=21)

**Lean** `the_solid_waste_schedule_names_the_superseded_e_waste_rules` assumes the schedule names the 2016 instrument and the 2022 Gazette effects supersession from its commencement subject to savings. It verifies that the replacement predates the new solid-waste rules. The legal effect of incorporation and saved matters requires interpretation.

### 32. The rural implementation schedule cites awareness instead of the adjacent collection clause

**Incorrect reference.** Schedule I's caption lists rule 40(2)(xix), a public-awareness duty. Rule 40(2)(xviii) expressly applies the schedule's timelines to recognising waste collectors and reflecting their participation, including door-to-door collection, on the portal. [Rule 40(2)(xviii)–(xix)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=110) · [Schedule I caption](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=114)

**Lean** `the_rural_schedule_caption_points_to_awareness_instead_of_door_collection` assumes the adjacent clause numbers and the schedule caption are fixed to the Gazette text. It verifies the mismatch without discarding the express forward reference.

### 33. Wet-waste outsourcing and certificate issuance have different conditions

**Compliance check.** New bulk generators must set up suitable wet-waste processing under rule 6(d). For existing generators unable to do so, the certificate route is tied to a local-body exemption. The local body registers for certificate issuance and can generate the wet-waste certificate only after the registered facility reports quantities received and processed on the portal. [Rule 6(d)–(f)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=85) · [Rule 10(1)–(4)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=88)

**Lean** `wet_waste_certificates_have_distinct_exemption_and_issuance_gates` assumes the applicant is covered and the comparison is confined to the rule 6(d) route and the two issuance conditions in rule 10. It verifies that an exemption and a processing report serve distinct roles.

### 34. The Supreme Court still had the compensation guidance at draft stage on 1 December

**Court-record implementation check.** On 4 August 2026 the Court directed the Ministry to use the stated principles in formulating rule 17(2) guidance. Its 29 September order required the draft on record. The 1 December order records five October drafting meetings and submission to the Committee on 26 November, with consultation and issuance still ahead at that hearing. It directs completion and filing before the matter returns in the first week of February 2027. [Rule 17(2) and (3)](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=94) · [4 August judgment, paragraphs 24–26](https://api.sci.gov.in/supremecourt/2020/27032/27032_2020_5_1501_72900_Judgement_04-Aug-2026.pdf#page=19) · [29 September directions](https://api.sci.gov.in/supremecourt/2020/27032/27032_2020_4_17_74741_Order_29-Sep-2026.pdf#page=5) · [1 December order, paragraph 2](https://api.sci.gov.in/supremecourt/2020/27032/27032_2020_5_20_76350_Order_01-Dec-2026.pdf#page=3)

**Lean** `the_december_order_records_a_consultation_stage_after_five_drafting_meetings` assumes the stage and chronology are transcribed from the Court's own record as of the hearing. It verifies the number and ordering of the listed events and the status recorded then. Later issuance would be a new source fact.

### 35. The Court recorded a late legacy-waste affidavit separately from remediation

**Court-record implementation check.** On 29 September the Court said the State Board's affidavit about legacy waste had yet to be filed pursuant to its November 2025 order. It allowed two more weeks and sought material on Ulhasnagar. On 1 December the Court recorded it was told the affidavit had been filed the previous day and sought municipal responses with timelines. The December order recalls Amravati's May 2027 remediation direction. [29 September order, paragraphs 2 and 6](https://api.sci.gov.in/supremecourt/2020/27032/27032_2020_4_17_74741_Order_29-Sep-2026.pdf#page=5) · [1 December order, paragraphs 3–6](https://api.sci.gov.in/supremecourt/2020/27032/27032_2020_5_20_76350_Order_01-Dec-2026.pdf#page=4)

**Lean** `the_court_record_distinguishes_a_late_legacy_affidavit_from_remediation` assumes the September and December orders supply the record dates, and 30 November is the date reported to the Court. It verifies the chronology. Documentary filing, physical clearance and the final Ulhasnagar timeline require distinct evidence.

### 36. Environmental compensation and statutory penalties are separate routes

**Remedy and authority check.** Rule 17(5) preserves possible action under section 15 in addition to compensation. The Court describes compensation as restitutionary and requires proportionality and a rational nexus. Rule 18's CPCB-chaired Implementation Committee and rule 22's Ministry-chaired Monitoring Committee have distinct mandates, including preparation of compensation guidance under rule 17(2) and annual review under rule 22 respectively. [Rules 17 and 18](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=94) · [Rule 22](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=95) · [Court's principles, paragraph 17](https://api.sci.gov.in/supremecourt/2020/27032/27032_2020_5_1501_72900_Judgement_04-Aug-2026.pdf#page=13)

**Lean** `compensation_is_separate_from_penalties_and_the_two_committees_have_distinct_mandates` assumes the distinct remedy labels and committee addresses are drawn from the published rule and judicial reasons. It verifies their separation in the model. A liability or award determination requires separate case facts.

## Reproduce

Save each pinned PDF as its manifest filename in a local directory. Extract the listed physical pages with pypdf and put each text in a same-stem `.txt` file with `--- PDF N ---` markers. Preserve the page numbers and include markers for unselected pages so the output records the full source length. The scanner checks checksums, rule and form inventories, and source anchors.

```sh
python vulnerabilities/tools/scan_waste_management.py /path/to/documents \
  vulnerabilities/data/waste-management /tmp/waste-management-audit
```

The nationally pinned scanner was also replayed. The raw flags are candidates for review, and the 36 cases above come from the official-source checks listed for each case. [Pinned corpus directions](EXPANDED-AUDIT.md) · [Anchor checks](data/waste-management/checked-anchors.csv) · [PDF coverage](data/waste-management/pdf-coverage.csv)
