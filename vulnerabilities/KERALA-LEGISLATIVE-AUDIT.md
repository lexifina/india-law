# Kerala legislative coverage, building tax and repeal audit

Review cutoff 10 December 2026. This pass adds 39 findings and checks with Lean proofs. It traces Kerala's building-tax amendment and commencement notice, revenue authority succession, three repeal schedules, an electricity-duty substitution and the published fiscal responsibility proposal. [Lean proofs](lean/IndiaKeralaLegislativeAudit.lean) · [Source manifest](data/kerala-legislative-audit/sources.csv)

## Expanded source coverage

Eight public PRS Kerala catalogue pages supplied 354 distinct PDF links, all retrieved and pinned by checksum. Of their 7,423 pages, 4,981 met the English text screen across 332 documents. Twenty-two documents supplied no pages meeting that screen. This is document-level detection. The source pack includes historical versions, compiled Acts, amendments and bilingual Gazettes. Section-level cross-reference checks require individually indexed and dated provisions. [Catalogue pages](data/kerala-legislative-audit/catalogue-pages.csv) · [PDF coverage](data/kerala-legislative-audit/catalogue-pdf-coverage.csv)

The Global Law scan of the extracted Kerala catalogue produced 17 leads. The review checked each one, including the obsolete electricity-duty wording and the fiscal timetable. In the parallel review of 5,432 pinned Kerala Gazette records, the commencement screen caught a building-tax notice whose body appoints a day different from the catalogue date. [Candidate dispositions](data/kerala-legislative-audit/catalogue-candidate-review.csv) · [Gazette metadata checks](data/kerala-legislative-audit/gazette-metadata.csv) · [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md)

Lean models transcribed source facts and the stated examples. Legal construction, assessment evidence and the effect of an operative order on an individual case require their own records.

## Building-tax commencement and scope

### 1. The building-tax notice appoints a day before its order and publication

S.R.O. 941/2026 is dated 7 November 2026 and was published in Gazette 3057 on 17 November 2026. Its operative sentence appoints 7 June 2024 for Act 11 of 2024. [Order date](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-11-17.extraordinary-52437/pdf/#page=1) · [Appointed day and Gazette date](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-11-17.extraordinary-52437/pdf/#page=1)

**Lean** `the_published_building_tax_notice_appoints_a_date_before_both_notice_dates` assumes the three dates as printed and checks the chronological order. The validity and effect of a retrospective appointment require the empowering law and applicable decisions.

### 2. The pinned Gazette metadata records publication as the building-tax effective date

The pinned catalogue gives 17 November 2026 as the effective date and reports that it found no other commencement day. The signed notice names 7 June 2024. The date and its source should both be preserved when downstream tools reconstruct versions of the Act. [Date printed in the notice](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-11-17.extraordinary-52437/pdf/#page=1) · [Pinned Gazette record](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/states/kerala/gazette/2026/11/17/keralacompose-extraordinary-52437.md)

**Lean** `the_pinned_building_tax_metadata_uses_a_different_date_from_the_notice` assumes the catalogue field and the date transcribed from the operative sentence. It checks equality with publication and the mismatch with the appointed day.

### 3. The date appointed years later matches the earlier Act's day of publication

Gazette 1828 states that the amendment received assent on 2 April 2024 and was published on 7 June 2024. The November 2026 notice appoints the same June day. [Assent and parent Gazette date](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=20) · [Date appointed in 2026](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-11-17.extraordinary-52437/pdf/#page=1)

**Lean** `the_appointed_day_matches_the_parent_amendments_publication_day` assumes the two dates on the parent Gazette cover and the appointed day. It verifies that assent preceded publication and that the appointed day equals publication of the parent amendment.

### 4. The explanatory note gives the short title the Act number's year

The enacted short title and the operative sentence of the notice use Building Tax (Amendment) Act, 2023, for Act 11 of 2024. The notice's explanatory note calls it the Building Tax (Amendment) Act, 2024. [Enacted short title and number](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=21) · [Notice's explanatory note](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-11-17.extraordinary-52437/pdf/#page=2)

**Lean** `the_building_tax_explanatory_note_uses_the_act_number_year_as_the_title_year` assumes the year in each title and the enactment identifier. It verifies that the explanatory-note year matches the enactment year and differs from the short-title year.

### 5. The principal Act fixes a deemed date while its amendment delegates the appointment

Section 1(3) of the principal Act prints a deemed start of 1 April 1973. Section 1(2) of Act 11 of 2024 instead appoints the Government to specify a date by Gazette notification, with no calendar date in that clause. [Principal deemed start](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=2) · [Amendment's appointment wording](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=21)

**Lean** `the_principal_act_deeming_text_and_the_amendment_appointment_clause_are_distinct` assumes the original deemed date and the amendment's Gazette-appointment condition. It distinguishes the sources for the two commencement dates.

### 6. The English and Malayalam retained-flat clauses point to different area calculations

Explanation 2(ii) in the English Gazette uses aggregate plinth area for flats a builder retains. The corresponding Malayalam clause uses the phrase for the largest or greatest floor area. The next Malayalam clause uses the distinct word for total area in its interconnected-purchase example. [English aggregate-area wording](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=21) · [Malayalam retained-area clause](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=26)

**Lean** `the_retained_flat_aggregation_and_largest_area_readings_can_differ` assumes those readings of the two printed versions and illustrative retained flats of 100 m² and 160 m². It computes 260 m² and 160 m² under the two readings. The controlling interpretation is a separate legal question.

### 7. The English annual-tax clause adds a word absent from the parallel Malayalam clause

The English substitution for section 5A(1) expressly says the additional tax is annual. The Malayalam substitution at the corresponding location states the charge and rate without that express annual word. The separate principal section 5A(2) supplies the recurring advance-payment date. [English annual wording](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=22) · [Malayalam charge and threshold](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=26) · [Separate advance-payment date](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=6)

**Lean** `the_building_tax_language_versions_differ_on_express_annual_wording` assumes the two transcriptions and the existing section 5A(2) date. It checks the wording difference and the presence of the separate 31 March clock.

### 8. The new separate-flat wording drops the jointly funded construction requirement

The older Explanation 2 required both different owners and jointly met construction costs for its separate-building treatment. The replacement Explanation 2(i) keeps the different-owner condition and refers instead to approved ownership and area records. [Older joint-construction condition](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=3) · [Replacement ownership condition](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=21)

**Lean** `the_amended_separate_flat_clause_drops_the_joint_cost_condition` assumes the printed conditions and models flats owned by different persons with and without jointly met construction costs. It checks the change to this specific definition.

### 9. The final additional-tax threshold includes exactly 278.7 square metres

Bill 168 used an area above 278.7 m². The enacted section 5A(1) uses the wording of and above 278.7 m². The distinction matters at the boundary. [Draft threshold](https://prsindia.org/files/bills_acts/bills_states/kerala/2023/Bill-168of2023-Kerala.pdf#page=3) · [Enacted threshold wording](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=22)

**Lean** `the_final_additional_tax_threshold_includes_the_exact_area_where_the_bill_did_not` assumes areas in tenths of a square metre and all other statutory conditions. It checks exclusion under the bill at 278.7 m², inclusion under the final wording there, and exclusion at 278.6 m².

### 10. The residential completion boundary is distinct from the amendment's commencement

The replaced section 5A(1) uses 1 April 1999 as its qualifying completion threshold. The notice published in 2026 appoints 7 June 2024 for commencement of Act 11 of 2024. They describe different events. [Completion boundary](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=22)

**Lean** `the_residential_completion_threshold_and_amendment_appointment_use_different_dates` assumes the stated dates and evaluates completion on 31 March and 1 April 1999. It also checks the date order relative to the date appointed for the amendment.

### 11. The amended annual charge directs the reader to Schedule II

The older text reproduced in the principal Act compilation prints a flat amount of ₹2,000 in section 5A(1). The 2024 Gazette amendment replaces that subsection with a reference to the rate in Schedule II. Determining an actual amount requires the applicable edition of that schedule and intervening changes. [Rate in the older text reproduced by PRS](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=6) · [Rate reference in Act 11 of 2024](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=22)

**Lean** `the_updated_additional_tax_subsection_uses_a_schedule_rate_reference` assumes the literal amount in the older copy and the replacement schedule reference. It checks their distinct forms without adopting the older amount as an immediately preceding or current rate.

### 12. The new plinth-area provision names three approved record types

The older section 6 starts from a plan approved by a local or other specified authority and verification by the assessing authority. The 2024 substitution identifies approved software, occupancy certificates and tax assessment details. The new clause leaves priority unstated for an example with conflicting approved records. [Earlier plan and verification](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=6) · [Replacement record types](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=22)

**Lean** `the_new_plinth_area_clause_names_three_record_types_and_differs_from_the_plan_rule` assumes the named record types in the two texts. It verifies the three replacement categories and the difference from the old plan reference.

### 13. The section 6 substitution omits its garage proviso while section 5 has a separate charge proviso

The older section 6 text carries an area exclusion for specified garages or appurtenances. Act 11 substitutes section 6 without repeating that proviso. Section 5(5) separately has an appurtenance exclusion in the charge provision. [Older determination proviso](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=6) · [Complete section 6 substitution](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=22) · [Section 5 separate exclusion](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=5)

**Lean** `the_full_section_six_substitution_differs_from_the_separate_garage_charge_clause` assumes the older proviso, the complete substitution and the independent section 5 proviso. It checks the difference in source locations. A particular structure requires the applicable charge and area provisions.

### 14. The retained-flat and later-sale clauses identify different taxes

In the English text the retained-flat rule refers to both building tax and additional tax. The same clause says subsequent sales after assessment lead to separate ownership assessment for additional tax only. [Retained flat charge and later-sale reassessment](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=21)

**Lean** `the_post_assessment_sale_clause_names_one_of_the_two_retained_flat_taxes` assumes flats retained by the original builder at assessment and a later sale within the stated clause. It checks the two listed taxes and the narrower post-assessment reassessment wording.

### 15. The new rule distinguishes connected and separate flat purchases

New Explanation 2(iii) treats multiple interconnected flats bought by one person as one unit assessed on their aggregate plinth area. The same clause gives separate assessment for flats that are not interconnected. [Connected and separate cases](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=22)

**Lean** `the_amendment_distinguishes_interconnected_and_separate_purchases` assumes one buyer and two flats of 140 and 160 m². It verifies the unit areas with the connection condition true and false.

## Building-tax review, enforcement and agency succession

### 16. The District Collector's own-motion window changes from three months to one year

Act 11 of 2024 substitutes section 13(2), replacing the printed three-month own-motion revision window with a one-year window. The separate section 13(3) gives an aggrieved party 30 days from communication of the order to apply. [Earlier own-motion and party clocks](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=9) · [Substituted own-motion window](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=22)

**Lean** `the_collector_initiated_revision_window_expands_while_the_party_clock_is_separate` assumes the principal and replacement clocks and that the described own-motion or party procedure applies. It checks three months, one year and the separate 30-day period.

### 17. The printed appeal and party revision provisions have different prepayment requirements

The proviso to section 11(1) conditions appeals on payment of the building tax. Section 13(4) gives a 50% prepayment condition for a party's revision application. [Appeal prepayment language](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=7) · [Party revision prepayment](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=10)

**Lean** `the_building_tax_appeal_and_party_revision_provisions_use_different_prepayments` assumes a demand of ₹12,000 and a matter governed by each respective printed provision. It checks prepayments of ₹12,000 and ₹6,000. Other proceedings require their own authority.

### 18. Government revision under section 14 keys off the Collector's own-motion order

Section 14 allows an aggrieved party to apply to Government against a District Collector order made on the Collector's own motion under section 13. The proviso measures a 60-day limit from communication of that order. [Government revision source and deadline](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=10)

**Lean** `the_government_revision_clause_keys_off_a_collector_initiated_order` assumes the type of Collector order and the stated communication clock. It checks the own-motion condition for this statutory route.

### 19. Rectification retains its separate three-year and hearing conditions

Section 15 gives the assessing, appellate or revisional authority a distinct route to rectify an apparent mistake within three years. An enhanced assessment or reduced refund requires a reasonable opportunity of hearing. Act 11's change to the Collector's revision clock concerns section 13(2). [Rectification period and hearing](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=10) · [Revision amendment](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=22)

**Lean** `rectification_has_a_longer_clock_and_its_own_enhancement_hearing_condition` assumes an apparent mistake, the respective printed three-year and one-year periods, and the enhanced-assessment condition. It compares the periods and checks the separate hearing requirement.

### 20. The false-statement replacement changes both the listed documents and the sanction

The older section 21 used the verification in section 7 or section 11(2) and invoked the IPC false-information offence. The replacement applies to false information found on further verification in a section 7 return or section 8 amended return and gives a 50% building-tax fine. [Old declarations and IPC reference](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=12) · [New returned-info condition and fine](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=23)

**Lean** `the_false_statement_substitution_changes_the_listed_documents_and_the_sanction_formula` assumes a false return within the amended clause and an example building tax of ₹12,000. It checks the change in addresses and a computed fine of ₹6,000.

### 21. The prosecution gate still names the replaced section 21

Section 24(1) refers to offences under sections 21 and 23. Act 11 gives section 21 a percentage fine and drops the express IPC offence referral. Section 23 retains its own offence for obstruction. [Prosecution clause addresses](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=12) · [Replacement section 21](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=23)

**Lean** `the_prosecution_reference_remains_after_section_twenty_one_loses_the_ipc_route` assumes the two printed prosecution references and the replacement language. It checks the surviving cross-reference and the removal of the express IPC referral. Applying section 24 to a particular proceeding requires a legal interpretation.

### 22. The compounding clause still singles out the inspection offence

Section 24(3) allows an authorised officer to compound offences within the prosecution clause and excepts section 23. Act 11 substituted section 21 without rewriting this exception. The relationship between the percentage fine and older compounding text consequently requires interpretation. [Two referenced provisions](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=12) · [Exception to compounding](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=13)

**Lean** `the_compounding_text_has_a_separate_exception_for_the_inspection_offence` assumes the two printed section 24(1) entries and the section 23 exception. It checks the resulting printed route at each address.

### 23. The late-return provision and the false-return fine use different bases

The printed section 22(1) uses a daily cap of five rupees for a return default without reasonable cause or excuse. New section 21 uses half the building tax on the separate false-return condition. [Late return and daily cap](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=12) · [False-return amount](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=23)

**Lean** `late_filing_and_false_return_provisions_use_different_calculation_bases` assumes ten days of default and an illustrative building tax of ₹10,000 for the separate false-return example. It checks the stated daily maximum and percentage calculations.

### 24. The instalment route and the local certificate clause use separate conditions

Section 18(1) lets the prescribed payment rules govern instalments. Section 18(2) links ordinary issue of a completion certificate or building number to proof of the entire building tax or additional tax due. The same subsection includes a tourism-specific power to allow additional instalments. [Instalment payment](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=11) · [Certificate or number and entire payment](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=11)

**Lean** `the_building_tax_payment_schedule_and_certificate_remittance_requirement_are_distinct` assumes that the ordinary remittance condition applies and sets the two printed payment concepts side by side. Any tourism notification requires its own applicability check.

### 25. Building-tax direction powers still use the name of the abolished Board of Revenue

Section 4(3) of the principal Building Tax Act names the Board of Revenue. Sections 3, 4 and 7 of the later abolition Act provide for abolition, transfer of authority and construction of Board references as the Government or a notified appropriate authority. [Retained Board of Revenue wording](https://prsindia.org/files/bills_acts/acts_states/kerala/1975/1975KERALA7.pdf#page=5) · [Abolition and transfer provision](https://prsindia.org/files/bills_acts/acts_states/kerala/1997/1997KERALA14.pdf#page=3) · [Reading the old Board references](https://prsindia.org/files/bills_acts/acts_states/kerala/1997/1997KERALA14.pdf#page=4)

**Lean** `the_abolition_act_replaces_a_named_board_reference_with_a_notified_assignment` assumes the retained wording and the successor framework. It verifies that the Board's named office is outside the list of possible successor actors. The particular authority requires the relevant transfer notification.

### 26. The Board abolition Act preserves standing orders and routes pending proceedings

The abolition Act renames existing Board orders as Revenue Standing Orders until altered, amended or rescinded. Section 10(2) separately transfers pending matters and protects prior actions. [Continuing order name](https://prsindia.org/files/bills_acts/acts_states/kerala/1997/1997KERALA14.pdf#page=4) · [Duration of the continuing orders](https://prsindia.org/files/bills_acts/acts_states/kerala/1997/1997KERALA14.pdf#page=5) · [Pending proceedings transferred](https://prsindia.org/files/bills_acts/acts_states/kerala/1997/1997KERALA14.pdf#page=6)

**Lean** `the_abolition_savings_distinguish_standing_orders_and_pending_proceedings` assumes the prescribed name and the printed transfer rule. It checks both forms of continuity in the model.

## Kerala repeal and saving schedules

### 27. The 2022 Kerala repeal schedule has 105 entries and includes principal enactments

Act 12 of 2022 uses the broad label enactments. Its schedule starts with historical Travancore Acts and ends at entry 105. It includes principal instruments as well as amendment Acts. [Repeal of certain enactments](https://prsindia.org/files/bills_acts/acts_states/kerala/2022/Act12of2022Kerala.pdf#page=3) · [Early schedule and instrument class](https://prsindia.org/files/bills_acts/acts_states/kerala/2022/Act12of2022Kerala.pdf#page=4) · [Last printed ordinal](https://prsindia.org/files/bills_acts/acts_states/kerala/2022/Act12of2022Kerala.pdf#page=9)

**Lean** `the_2022_schedule_counts_its_rows_and_includes_former_principal_instruments` assumes the printed schedule extent and the presence of principal enactments. It checks the last printed ordinal and the breadth of the schedule.

### 28. The 2024 repeal schedule prints a new list of 110 amendment Acts

Act 27 of 2024 limits its operative repeal to the Amendment Acts in its own schedule. Its schedule begins at entry 1 in 2008 and ends at entry 110 in 2020. [Separate heading and first row](https://prsindia.org/files/bills_acts/acts_states/karnataka/2024/Act27of2024KL.pdf#page=4) · [Last row](https://prsindia.org/files/bills_acts/acts_states/karnataka/2024/Act27of2024KL.pdf#page=8)

**Lean** `the_2024_repeal_schedule_has_its_own_amendment_act_list` assumes the printed group name and last ordinal. It checks the scheduled class and the numerical difference from the 2022 schedule.

### 29. The 2026 repeal schedule identifies five separate amendment Acts

Act 13 of 2026 names the 2009 land-conservancy amendment, the 2014 taxation-laws amendment, the 2016 land-tax amendment, the 2017 motor-vehicle-taxation amendment and the 2018 paddy-land amendment. Act 11 of 2024 on building tax has a different identifier. [Five enacted repeal rows](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-10-31.extraordinary-52046/pdf/#page=6)

**Lean** `the_2026_repeal_schedule_lists_five_distinct_amending_acts` assumes the five Act year and number pairs. It verifies their uniqueness and the absence of Act 11 of 2024 from this defined schedule.

### 30. The printed repeal schedule totals differ from the Bill's stated recommendation count

The 2026 Bill's reasons describe a 2021 recommendation concerning 218 Acts and refer to the 2022 and 2024 Acts. The three enacted schedules contain 105, 110 and five printed rows. Matching each row back to the recommendation is needed to reconcile the figures. [Objects and reasons on 218 and five](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-10-12.extraordinary-51576/pdf/#page=4) · [2022 last entry](https://prsindia.org/files/bills_acts/acts_states/kerala/2022/Act12of2022Kerala.pdf#page=9) · [2024 last entry](https://prsindia.org/files/bills_acts/acts_states/karnataka/2024/Act27of2024KL.pdf#page=8) · [2026 last entry](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-10-31.extraordinary-52046/pdf/#page=6)

**Lean** `the_three_enacted_printed_schedule_counts_do_not_equal_the_stated_recommendation_count` assumes the three printed schedule counts and the Bill's recommendation count. It verifies 215 rows across 2022 and 2024, and 220 across all three. A row total measures the enacted listings.

### 31. The five 2026 repeal identities match the published Bill's schedule

The Bill issued in Gazette 2716 on 12 October 2026 gives five Act number and year pairs. The Act published on 31 October gives the same five pairs. [Proposed schedule](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-10-12.extraordinary-51576/pdf/#page=3) · [Enacted schedule](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-10-31.extraordinary-52046/pdf/#page=6)

**Lean** `the_final_repeal_schedule_matches_the_earlier_bill_roster` assumes the two transcribed ordered lists and Gazette dates. It verifies list equality and their publication order.

### 32. The 2026 saving clause preserves incorporated changes and forbids revival by the repeal

Act 13's saving clause protects other enactments that applied, incorporated or referred to a listed amendment. It also preserves past matters within the terms of the clause, expressly bars revival by the repeal, and applies section 4 of Kerala's Interpretation and General Clauses Act. [Incorporation and non-revival wording](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-10-31.extraordinary-52046/pdf/#page=5) · [General Clauses Act cross-reference](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-10-31.extraordinary-52046/pdf/#page=6)

**Lean** `the_2026_saving_clause_preserves_incorporations_and_rules_out_revival_by_repeal` assumes the three printed parts of the savings framework. It checks the section number and the distinction between protecting an existing effect and reviving an earlier one.

### 33. The 2009 land-conservancy amendment replaces its ordinance and is separately listed in 2026

Act 29 of 2009 deems commencement on 8 November 2008, with later publication on 7 October 2009. Its final clause repealed Ordinance 18 of 2009 with savings. The 2026 schedule lists the amending Act itself. [2009 Gazette date](https://faolex.fao.org/docs/pdf/ind119364.pdf#page=1) · [Stated prior commencement](https://faolex.fao.org/docs/pdf/ind119364.pdf#page=2) · [Ordinance addressed by the 2009 Act](https://faolex.fao.org/docs/pdf/ind119364.pdf#page=4) · [2009 Act listed in 2026](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-10-31.extraordinary-52046/pdf/#page=6)

**Lean** `the_land_conservancy_amendment_distinguishes_its_earlier_ordinance_from_the_later_repeal` assumes the printed dates and two legislative identifiers. It verifies the date order and the distinct 2009 ordinance replacement and 2026 amending-Act repeal.

### 34. The land-conservancy principal title year differs from its Act number year

The 2009 amending Act identifies its parent as the Kerala Land Conservancy Act, 1957, numbered 8 of 1958. Matching only the year in the title can lose the parent reference. The 2026 schedule identifies Act 29 of 2009. [Printed principal title and number](https://faolex.fao.org/docs/pdf/ind119364.pdf#page=2) · [Printed schedule entry](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-10-31.extraordinary-52046/pdf/#page=6)

**Lean** `the_land_conservancy_principal_act_has_distinct_title_and_act_number_years` assumes the parent and amendment identifiers and verifies both the parent year distinction and that the parent is outside the 2026 schedule.

### 35. The paddy-land repeal identifies the 2018 amendment and leaves its parent outside the schedule

The principal Paddy Land and Wetland Act is 28 of 2008. The October 2026 schedule specifies the 2018 Amendment Act, 29 of 2018. Act 13's savings matter when reading the inserted provisions of the parent after repeal. [Principal Act identifier](https://prsindia.org/files/bills_acts/acts_states/kerala/2008/2008KERALA28.pdf#page=2) · [Amendment identifier on the schedule](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-10-31.extraordinary-52046/pdf/#page=6)

**Lean** `the_2026_paddy_land_repeal_names_the_2018_amendment_and_identifies_its_distinct_parent` assumes those two identifiers and the scheduled list. It checks the amendment's membership and the distinct parent number.

### 36. The pinned Gazette catalogue labels the repeal Bill as in force before the Act

The pinned record for Gazette 2716 marks the repeal Bill as in force on 12 October. The Secretariat describes that instrument as a Bill published under its rules of procedure. The later Gazette publishes the Act with commencement at once. [Secretariat's Bill publication and date](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-10-12.extraordinary-51576/pdf/#page=1) · [Enacted at-once provision](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-10-31.extraordinary-52046/pdf/#page=5) · [Pinned Gazette record](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/states/kerala/gazette/2026/10/12/keralacompose-extraordinary-51576.md)

**Lean** `the_gazette_bill_metadata_date_precedes_the_published_act_that_enacts_the_repeals` assumes the catalogue date, the printed instrument type and the respective Gazette dates. It checks that the draft date predates the Act containing the operative repeal.

## Follow-up on the expanded catalogue flags

### 37. The electricity duty amendment changes one currency expression and leaves the other

Section 3(1) of the Kerala Electricity Duty Act prints a duty of six naye paise on specified sales above 12 naye paise per unit. Section 4(i) of the Kerala Finance Act, 2024 substitutes ten paise for the first amount. The neighbouring threshold retains the old currency wording under that instruction. [Earlier duty amount and threshold](https://prsindia.org/files/bills_acts/acts_states/kerala/1963/1963KERALA23.pdf#page=3) · [Express substitution to ten paise](https://prsindia.org/files/bills_acts/acts_states/kerala/2024/Act18of2024KL.pdf#page=9)

**Lean** `the_2024_electricity_duty_substitution_leaves_a_differently_named_currency_in_the_threshold` assumes the two references in the earlier clause and applies the express substitution. It checks the larger duty rate, the threshold figure of 12 and the distinct printed units.

### 38. The November fiscal Bill proposes changing the ceiling for a period that had ended

The earlier fiscal framework set a 3% target in FY 2025–26 and the five-year period ending 31 March 2026. Bill 35, published on 29 November 2026, proposes a 3.5% limit for that final year and a deemed start of 1 April 2021. This is a check of the published proposal. [Earlier final-year target](https://prsindia.org/files/bills_acts/acts_states/kerala/2003/2003KERALA29.pdf#page=19) · [Date of Bill publication](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-11-29.extraordinary-52653/pdf/#page=1) · [Deeming date and revised year bounds](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-11-29.extraordinary-52653/pdf/#page=2)

**Lean** `the_fiscal_bill_proposes_a_higher_ceiling_for_a_period_already_ended_on_publication` assumes the two printed rates and the three dates. It verifies that the Bill was published after the period ended and that it proposes an increase of half a percentage point for the final year.

### 39. The fiscal proposal uses separate intervals for power-sector and capital-linked borrowing

The earlier fiscal note included a power-sector performance component through FY 2024–25. The November 2026 Bill proposes extending that component to FY 2025–26 and describes the capital-expenditure-linked component for FY 2021–22 alone. [Earlier power-sector interval](https://prsindia.org/files/bills_acts/acts_states/kerala/2003/2003KERALA29.pdf#page=20) · [Separate proposed borrowing components](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-11-29.extraordinary-52653/pdf/#page=2)

**Lean** `the_fiscal_bill_uses_distinct_financial_year_scopes_for_two_borrowing_components` assumes the printed scope and uses the opening year of each financial year. It checks a one-year change for the power-sector component and the distinct capital-linked year.

## Reproduce

Save the manifest files using the listed names and extract same-stem text sidecars with `--- PDF N ---` markers for every physical page. The signed 2022 repeal schedule uses Vision OCR on its eight selected pages. The audit data records page-image observations separately. [Visual observations](data/kerala-legislative-audit/manual-evidence.csv) · [National replay directions](EXPANDED-AUDIT.md)

```sh
python vulnerabilities/tools/scan_kerala_legislative_audit.py /path/to/india-law /path/to/source-pdfs vulnerabilities/data/kerala-legislative-audit /tmp/kerala-source-replay
python vulnerabilities/tools/scan_kerala_catalogue.py /path/to/catalogue-pdfs vulnerabilities/data/kerala-legislative-audit /path/to/global-law/vulnerabilities/scripts /tmp/kerala-catalogue-replay
```
