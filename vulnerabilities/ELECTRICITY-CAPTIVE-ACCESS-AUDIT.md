# Captive electricity generation, open access and banking

This audit follows the 2026 captive-generation amendment into verification, surcharge treatment and selected State and territory open-access rules. It records twenty findings as of 9 December 2026. The checks cover national law and implementation and published instruments for Madhya Pradesh, Gujarat, Delhi, and Jammu and Kashmir and Ladakh. The [Lean module](lean/IndiaElectricityCaptiveAccess.lean) models the dates, quantities, addresses and filing cases described below. [2026 amendment](https://egazette.gov.in/WriteReadData/2026/270954.pdf) · [Electricity Act](https://cercind.gov.in/Act-with-amendment.pdf)

The 2022 Central Green Energy Open Access Rules and the related Karnataka regulations were set aside in the December 2024 single-judge decision in *Brindavan Hydropower*. The Gujarat Commission’s 7 December 2026 order records submissions that Writ Appeal No. 515 of 2025 and connected appeals were pending. The Commission construed its own regulations independently. The comparison of Central and Delhi load thresholds below concerns the published wording and leaves the effect of that litigation open. [Karnataka High Court judgment](https://images.assettype.com/barandbench/2025-01-08/epuxw3b2/Brindavan_Hydropower_vs_UoI.pdf#page=152) · [Gujarat order](https://www.gercin.org/viewdocument/T3JkZXJzX2ZpbGVzXzU5NTBfMDctMTItMjAyNl82MDQwOTk2#page=53)

## Central captive-generation rules

### 1. The excess-surcharge proviso starts before the proportional cap

The 2026 Gazette makes the general substitution effective on publication. It expressly postpones Rule 3(2)(d)(ii) and (iii), which set the proportional consumption cap and its exception, to 1 April. The Rule 3(3) proviso imposing surcharges on excess consumption is outside that postponement. A reading that uses the new cap for the proviso before April needs to explain the different start dates. [Gazette identifier](https://egazette.gov.in/WriteReadData/2026/270954.pdf#page=1) · [Commencement rule](https://egazette.gov.in/WriteReadData/2026/270954.pdf#page=6) · [Excess-surcharge proviso](https://egazette.gov.in/WriteReadData/2026/270954.pdf#page=7)

**Lean.** `the_excess_surcharge_proviso_precedes_the_new_cap` compares 25 March with the publication date and the postponed start. It assumes the dates stated in the Gazette and leaves how a financial-year assessment treats the intervening days open.

### 2. The excess-surcharge proviso omits the 26 per cent exception

Rule 3(2)(d)(iii) exempts a captive user whose share of the plant is at least 26 per cent from the proportional cap. The Rule 3(3) proviso broadly describes surcharges on any individual user’s consumption above its proportionate amount. Schedule III Example 3 gives the 30 per cent owner full captive treatment for its 80 per cent consumption, above the calculated 58.2 per cent cap. Reading the proviso with the exception and example keeps those provisions aligned. [Rule 3(2) and (3)](https://egazette.gov.in/WriteReadData/2026/270954.pdf#page=7) · [Schedule III Example 3](https://egazette.gov.in/WriteReadData/2026/270954.pdf#page=9)

**Lean.** `the_large_owner_example_passes_the_exception_and_exceeds_the_raw_cap` checks Example 3 against the exception and the raw numerical condition in the surcharge proviso. It leaves the harmonious construction and a particular surcharge assessment open.

### 3. The whole-plant surcharge trigger names a consumption shortfall alone

Rule 3(2)(a) requires both 26 per cent ownership and 51 per cent annual captive consumption. Rule 3(3) tells users to comply with subrule (2), then expressly triggers whole-plant treatment when minimum captive consumption is missed. A plant can miss the ownership test while meeting the consumption threshold. The general charges framework and the failed-verification proviso in Rule 3(4)(c) may still apply in such a case. [Ownership and consumption requirements](https://egazette.gov.in/WriteReadData/2026/270954.pdf#page=6) · [Surcharge and verification clauses](https://egazette.gov.in/WriteReadData/2026/270954.pdf#page=7)

**Lean.** `ownership_failure_can_fall_outside_the_express_consumption_trigger` models 25 per cent captive ownership and 60 per cent consumption. It proves the two predicates have different scopes and leaves liability under other provisions open.

### 4. Schedule III Example 1’s heading conflicts with its own row

The heading of Example 1 describes proportionate consumption within the limit, but user B takes 28 per cent of generation. B owns ten out of thirty captive ownership points and collective consumption is 70 per cent, making B’s calculated limit one third of 70 per cent. The table and its footnote correctly record the excess. [Schedule III Example 1](https://egazette.gov.in/WriteReadData/2026/270954.pdf#page=8)

**Lean.** `example_one_user_b_exceeds_the_stated_proportionate_limit` checks the exact inequality by cross-multiplying the table values. It assumes the printed example and leaves the headline description as a publication issue.

### 5. The declaration-based protection started before the documented draft procedure

Rule 3(4) starts on 1 April 2026. Its protection from interim surcharges depends on a declaration under the relevant nodal procedure, and the inter-State procedure requires Central Government approval. Grid-India dates the first public draft to 1 June and calls its October revision a pre-publication consultation. This shows an implementation lag in the published route for the declaration. [Commencement and Rule 3(4)](https://egazette.gov.in/WriteReadData/2026/270954.pdf#page=6) · [NLDC consultation record](https://drancillary.grid-india.in/assets/files/tgna/marquees/Stakeholder%20consultation%20on%20pre-publication%20procedure%20for%20verification%20of%20captive%20status%20for%20interstate%20transactions.pdf#page=1)

**Lean.** `interstate_declaration_protection_predates_the_public_draft` orders the effective date, first published draft and October consultation. It verifies the documented timeline and leaves any interim arrangement or later approval open.

## State and territory implementation

### 6. Gujarat’s published verification text still names the old inter-State verifier

Gujarat Regulation 8(VI) and Schedule I refer inter-State verification to the Central Electricity Authority. The national amendment assigns it to the National Load Despatch Centre from the new verification regime’s start. The published explanatory note keeps the Authority for electricity consumed through FY 2025–26 and assigns FY 2026–27 onward to the new body. A reader applying the printed Gujarat provision to the later year still encounters the older instruction. [Gujarat Regulation 8(VI)](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc2Nzc2NTc1OV84NzM2#page=6) · [Rule 3(4)(a)](https://egazette.gov.in/WriteReadData/2026/270954.pdf#page=7) · [CEA compendium and explanatory note](https://cea.nic.in/whats-new/file?mode=download&path=%2Fhome%2Fcea_website%2Freports%2Fgeneral%2Fen%2FCompendium+of+Central+Rules+framed+under+Electricity+Act+2003+.pdf#page=61)

**Lean.** `the_gujarat_text_names_the_old_interstate_verifier_for_the_new_year` compares the agencies and preserves the pre-2026–27 assignment. It leaves any State implementation directions and the verification of actual transactions open.

### 7. The printed Gujarat consumption schedule keeps the earlier proportional band

Schedule I of the Gujarat rules prints a proportional band with a ten per cent variation for associations of persons and special purpose vehicles. The April 2026 national rule counts aggregate consumption toward plant qualification and applies a separate one-sided cap to individual consumption unless an exception applies. In Gazette Example 2, a 51 per cent aggregate qualifies the plant. User A’s actual 20 per cent is below 90 per cent of its calculated 25.5 per cent share. A verifier using the published older band would treat that example differently. [Gujarat Schedule I](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc2Nzc2NTc1OV84NzM2#page=25) · [New Rule 3(2)(d)](https://egazette.gov.in/WriteReadData/2026/270954.pdf#page=7) · [Gazette Example 2](https://egazette.gov.in/WriteReadData/2026/270954.pdf#page=8)

**Lean.** `example_two_passes_the_collective_test_and_misses_the_old_individual_floor` checks the aggregate and User A’s old minimum on the printed figures. It models the ten per cent variation relative to the user’s calculated share and leaves how a verifier would reconcile Gujarat’s schedule with the amended rule open.

### 8. Madhya Pradesh published an expiry date that had already passed

The second verification amendment says it starts on Gazette publication, which occurred on 29 May 2026. It inserts Regulation 10 giving the old regulations and verification procedure an end date of 12 March, and separately retains the old authority and committee through 31 March. The amendment saves pending cases. On the face of the dates an application made on 25 March falls between those two cutoffs, which the Commission published in May. The June corrigendum changes the instrument identifier and leaves the dates in place. [May Gazette](https://mperc.in/uploads/regulation_document/G-45-ii-2026-Eng.pdf#page=1) · [June corrigendum](https://mperc.in/uploads/regulation_document/mperc_ag_45_ii_shuddhi_patra_19_06_2026.pdf#page=1)

**Lean.** `the_madhya_pradesh_expiry_was_published_after_both_cutoffs` compares the two printed dates, the March example and publication. It leaves the definition of a pending case and the application of any successor procedure open.

### 9. A historical meter-data requirement reached a period before installation

In Petition No. 43 of 2026, the Madhya Pradesh Commission records a rejected Form V for FY 2023–24 and 2024–25 because historical automatic meter-reading data was unavailable. The gross-generation meters were installed in May 2025. The Commission held that the proviso to Clause 4.3 could not require data that could not have existed and directed the licensee to use the earlier Form G evidence for that petitioner. The decision documents how a literal data requirement affected the earlier years. [MPERC factual record](https://mperc.in/uploads/petition_order_document/MPERC_PNo_43_2026_Final_Order_29_10_2026.pdf#page=37) · [Directions](https://mperc.in/uploads/petition_order_document/MPERC_PNo_43_2026_Final_Order_29_10_2026.pdf#page=39)

**Lean.** `the_historical_meter_data_period_ends_before_installation` checks that the last day of FY 2024–25 precedes the recorded installation date. It assumes those case facts and leaves evidentiary sufficiency for other plants open.

### 10. Delhi’s aggregation area can span multiple electricity divisions

Delhi’s August 2026 amendment applies the 100 kW threshold to multiple connections in one distribution licensee’s area. The June 2023 Central amendment specifies multiple connections in the same electricity division of a licensee. A single Delhi licensee can have several divisions. Two non-captive connections of 60 kW and 50 kW in different divisions of one licensee therefore pass the Delhi wording and fall outside the Central aggregation clause. [Delhi Regulation 8(a)](https://egazette.gov.in/WriteReadData/2026/275855.pdf#page=4) · [Central amendment](https://egazette.gov.in/WriteReadData/2023/246016.pdf#page=2) · [Delhi licensee divisions](https://www.bsesdelhi.com/web/brpl/divisional-offices)

**Lean.** `delhi_and_central_aggregation_differ_across_divisions` checks that two loads meet the combined threshold and that only the Delhi geographic condition is satisfied. It assumes one licensee with two electricity divisions, a non-captive applicant and no single qualifying connection. It leaves the legal effect of the Central rules litigation open.

### 11. The Jammu and Kashmir and Ladakh additional-surcharge rule opens with the cross-subsidy charge

Regulation 19 is headed Additional Surcharge and invokes section 42(4). Its first sentence says the cross-subsidy surcharge shall be levied. The same provision then sets the treatment of additional surcharge and its exemptions, while Regulation 18 separately deals with cross-subsidy surcharge. The charge in the opening sentence differs from the one in the statutory reference and the rest of the provision. [Regulations 18 and 19](https://egazette.gov.in/WriteReadData/2024/252523.pdf#page=22) · [Section 42](https://cercind.gov.in/Act-with-amendment.pdf#page=39) · [Supreme Court interpretation of section 42(4)](https://api.sci.gov.in/supremecourt/2019/19753/19753_2019_43_1503_32012_Judgement_10-Dec-2021.pdf#page=11)

**Lean.** `the_territory_additional_surcharge_rule_opens_with_the_other_charge` compares the labels. It assumes the text of the Gazette and leaves the treatment of an actual bill and the captive exemption open.

## Gujarat banking charges and data submissions

### 12. The August replacement leaves two readings of the old rate’s last day

The fifth amendment set ₹1.50 per unit through 31 August or the earlier date on which the Commission notified new charges. The sixth amendment starts on publication and sets ₹1.00 from 1 September. The Gazette masthead and December order use 19 August for the sixth amendment, while the PDF signature is dated 21 August. A literal reading of the earlier-notification cutoff ends the old rate before the new rate starts on either of those dates. Reading the earlier cutoff as the effective date of the replacement rate keeps coverage through August. [Fifth Amendment](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc4NzAzNzk3MV81OTQw#page=2) · [New rate](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc4NzMwMzE0NV83MjA5#page=2) · [Gazette signature](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc4NzMwMzE0NV83MjA5#page=10) · [December order](https://www.gercin.org/viewdocument/T3JkZXJzX2ZpbGVzXzU5NTBfMDctMTItMjAyNl82MDQwOTk2#page=96)

**Lean.** `the_banking_rate_publication_cutoff_can_precede_the_new_rate` places 25 August after the masthead and signature dates and before the new rate. It assumes the literal publication reading of the fifth amendment and leaves the controlling publication date and actual billing open.

### 13. The banking formula and the stated treatment of positive cost have opposite signs

Annexure I defines the slot’s Net Banking Cost as revenue minus cost. The September errata retains that formula and carries it into the charge numerator. The Commission’s reasons describe the result as equivalent to cost minus revenue and say the convention yields a charge payable when net cost to the licensee is positive. For an illustrative ₹50 cost and ₹20 revenue, the two expressions give −₹30 and +₹30 respectively. A floor, ceiling or subsequent tariff order can affect the amount actually charged. [Annexure I slot formula](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc4NzMwMzE0NV83MjA5#page=8) · [Errata](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc5MDMzODMwN184Mjkx#page=2) · [Statement of reasons](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc4NzMwMzE4OF8xMjU1#page=62)

**Lean.** `the_banking_cost_and_revenue_differences_have_opposite_signs` evaluates both signed amounts for the same data. It checks the raw numerator and leaves the actual tariff determination open.

### 14. The banking ratio has no case for a month with only lapsed credits

Step 4 of Annexure I divides aggregate net banking cost by total banked energy after removing lapsed energy. It gives no computation when all credits lapse. A licensee can have banking customers with recorded credits in a month and still have a zero denominator after lapse. The separate nil-filing instruction is written for a quarter with no customers availing banking. [Annexure I, Step 4](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc4NzMwMzE0NV83MjA5#page=10) · [Quarterly nil filing](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc5NTQxNDE1NV8zMTI5#page=3)

**Lean.** `a_banking_month_with_all_credits_lapsed_has_zero_denominator` checks the denominator for 12 units banked and 12 units lapsed. It assumes those quantities and leaves any Commission choice to omit zero-volume periods or pool data open.

### 15. The affidavit rule uses the licensee’s signer for a separate despatch-centre filing

Paragraph 6 assigns quarterly F-4 Parts B and C to the State Load Despatch Centre. The table assigns Form F-8 to the distribution licensee, but paragraph 9 extends a licensee officer’s affidavit to every submission. Form F-8 identifies the deponent as an officer of the licensee and asks about its consumer bills. The wording leaves the affidavit requirement for the centre’s independent filing unclear. [Filing table](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc5NTQxNDE1NV8zMTI5#page=2) · [Paragraphs 6 and 9](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc5NTQxNDE1NV8zMTI5#page=3) · [Form F-8](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc5NTQxNDE1NV8zMTI5#page=14)

**Lean.** `the_despatch_centre_filing_has_no_matching_signer_in_form_f8` compares the institution responsible for the filing with the institution specified for the affidavit. It assumes the centre files its own parts and leaves the Commission’s handling of that filing open.

### 16. Form F-2 points to the wrong consumer-code paragraph

Form F-2 sends the reader to paragraph 5(g) for the consumer’s pseudonymous code. The instruction appears in paragraph 4(g). Paragraph 5 governs quarterly nil returns and has no paragraph (g). [Paragraph 4(g)](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc5NTQxNDE1NV8zMTI5#page=2) · [Paragraph 5](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc5NTQxNDE1NV8zMTI5#page=3) · [Form F-2](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc5NTQxNDE1NV8zMTI5#page=4)

**Lean.** `the_consumer_code_form_points_to_the_nil_return_paragraph` compares the instruction and the cited paragraph numbers. It leaves the operation of the electronic template open.

### 17. The missing-meter instruction requires a filled numeric cell without a recorded value

Paragraph 4(c) requires recorded energy data and excludes estimates and assumptions. Paragraph 4(e) tells the licensee to fill the corresponding cell even when meter data is missing or faulty, and to add the quality flag and reason in separate fields. Form F-3 makes the actual injection field numeric and describes no missing-value placeholder there. For an applicable source with no recorded injection, the two instructions leave the numeric entry unspecified. [Paragraph 4](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc5NTQxNDE1NV8zMTI5#page=2) · [Form F-3](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc5NTQxNDE1NV8zMTI5#page=8)

**Lean.** `no_recorded_meter_value_can_fill_a_required_numeric_cell` checks that neither a blank nor a purported recorded number meets both instructions when no value was recorded. It leaves the Commission’s ability to accept a placeholder or clarification open.

### 18. The first calendar-year filing has no express due date for quarters already elapsed

The November 2026 data guidelines prescribe submission within 30 days of quarter-end and use calendar-year data to compute the next financial year’s charge. The sixth amendment applies that annual method from April 2027, with the immediately preceding calendar year as the default. For 2026 data the September quarter’s ordinary due date had already passed on 30 October when the instructions were gazetted on 17 November. The guidelines provide a relaxation route but print no first-filing date for the elapsed quarters. [Quarterly timetable](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc5NTQxNDE1NV8zMTI5#page=2) · [Calendar-year basis](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc5NTQxNDE1NV8zMTI5#page=3) · [Annual charge framework](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc4NzMwMzE0NV83MjA5#page=2)

**Lean.** `the_third_quarter_due_date_precedes_the_first_guidelines` orders the September-quarter due date and publication date. It assumes 2026 is the first data year under the default and leaves any special initial timetable or extension open.

### 19. Gujarat’s register gives the fifth amendment the wrong notification year

The Commission’s renewables register dates the fifth Green Energy Open Access amendment to 30 June 2026 but labels its notification as 05 of 2016. The linked Gazette calls it Notification No. 05 of 2026. The error is in the register’s label. [GERC register](https://www.gercin.org/regulations/re_regulations) · [Fifth Amendment Gazette](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc4NzAzNzk3MV81OTQw#page=1)

**Lean.** `the_gujarat_registry_and_gazette_give_different_notification_years` compares the registry label with the Gazette year. It models a retrieval defect and leaves the amended regulation’s operation open.

### 20. The banking denominator is printed with both a single sum and nested sums

The Step 4 table gives total banked energy as the sum of the surplus values minus the sum of the lapsed values. In the same row it also puts that monthly difference inside a second sum over all slots. On a literal reading, the second expression counts the monthly difference once for each slot. Item 7 of the September errata removes a similar nested expression in the numerator and leaves the denominator row as published. [Annexure I, Step 4](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc4NzMwMzE0NV83MjA5#page=10) · [Errata item 7](https://www.gercin.org/viewdocument/cmVndWxhdGlvbl9lbmdfMTc5MDMzODMwN184Mjkx#page=2)

**Lean.** `the_nested_banking_denominator_can_double_count_the_monthly_sum` checks a two-slot example with 10 units of surplus and two lapsed. It assumes the inner sums already cover the whole period and leaves implementation of the published formula open.

## Coverage and replay

The [manifest](data/electricity-captive-access/sources.csv) records 24 PDFs and three HTML sources. The [PDF inventory](data/electricity-captive-access/pdf-coverage.csv) covers 166 selected pages. The [numbered index](data/electricity-captive-access/numbered-index.csv) contains 92 clauses or regulations, four Schedule III examples and 12 Gujarat data forms or form parts. The audit checked all six published Gujarat amendments against the principal regulations and visually checked the scanned Madhya Pradesh amendment and corrigendum. The [source matches](data/electricity-captive-access/text-checks.csv) and [example totals](data/electricity-captive-access/example-thresholds.csv) record reproducible comparisons.

The [corpus screen](data/electricity-captive-access/corpus-coverage.csv) checked 69,900 documents at India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506` and found [73 files with explicit subject references](data/electricity-captive-access/corpus-mentions.csv). The [earlier Rajasthan audit](RAJASTHAN-JAN-VISHWAS-2026-AUDIT.md) covers the separate electricity-duty disconnection reference.

Save the files under the manifest names and use [extract_paginated_pdf_text.swift](tools/extract_paginated_pdf_text.swift) to create the paginated text companions. Run the scanner from the repository root.

```sh
python3 vulnerabilities/tools/scan_electricity_captive_access.py \
  /path/to/india-corpus /path/to/electricity-sources \
  vulnerabilities/data/electricity-captive-access/sources.csv /path/to/results
```
