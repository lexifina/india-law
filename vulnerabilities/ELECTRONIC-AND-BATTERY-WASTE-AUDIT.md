# E-waste and battery producer responsibility audit

Review cutoff 10 December 2026. This pass adds 45 source-verified findings and checks across the Union's e-waste and battery rules, Gazette amendments, and selected implementation records. It covers missed citations and filing conflicts as well as checks that confirm how distinct obligations fit together. [Lean module](lean/IndiaElectronicAndBatteryWaste.lean)

## Sources and method

The review compared the English Gazette rules, schedules, forms, amendment directions, signed filing memoranda, regulator guidelines and the CPCB's May 2026 National Green Tribunal filing. The evidence manifest identifies the exact files, physical pages and text extraction method. The Global Law workflow screens dates, amounts and statutory addresses, then tests apparent defects against the original and replacement text. The earlier solid-waste audit covered a separate landfill-schedule reference to the 2016 e-waste rules. This pass compares the battery recycler clause and the standalone e-waste regime. [Source manifest](data/electronic-and-battery-waste/sources.csv) · [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Prior audit](WASTE-MANAGEMENT-TRANSITION-AUDIT.md)

The proofs check explicit dates, legal addresses, conditions and calculations. Each case identifies its source premises and the question left for factual or legal determination. The calculations use explicitly stated example inputs. Filing success, certificate settlement and individual market conduct require separate operational evidence. The authority and court filings in the public record are dated evidence. [E-waste portal](https://eprewaste.cpcb.gov.in/) · [Battery portal](https://eprbattery.cpcb.gov.in/)

## Electrical and electronic waste

### 1. Schedule I points to a missing state-government sub-rule

**Incorrect reference.** The Schedule I caption cites rule 10(7). Rule 10 has two sub-rules. Rule 9(7) actually refers to Schedule I while addressing recycler handling of equipment outside the list. The forward reference identifies a plausible repair for the caption. [Schedule I caption](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=30) · [Rules 9(7) and 10](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=25)

**Lean** `the_e_waste_schedule_names_a_missing_state_government_subrule` assumes the printed caption and rule numbering. It checks that 10(7) is absent and that 9(7) is a different address.

### 2. Dismantlers have obligations outside the four portal categories

**Scope check.** Rule 4 lists four registration categories. The 2024 amendment replaces the dismantler definition, and rule 9(10) still requires dismantled material to go to a registered recycler. Rule 24 also expressly reaches dismantlers for inspection and audit. [Rule 4 categories](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=23) · [Rule 9(10) handoff](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=25) · [Dismantler definition as amended](https://moef.gov.in/storage/tender/GSR-164%28E%29-%5B08-03-2024%5D-E-Waste-%28Management%29-Amendment-Rules-2024.pdf#page=2) · [Rule 24 audit](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=29)

**Lean** `the_dismantler_role_and_its_recycler_handoff_survive_without_a_portal_category` assumes the entity operates solely in its dismantler role for the category check. It tests the enumerated categories and the registered-recycler handoff, leaving any other authorisation duties to their governing instrument.

### 3. A producer can switch target method when sales history reaches average product life

**Threshold check.** For FY 2026–27 a recent producer uses 20% of sales two years earlier. At parity with the average life of the product, the note switches it to Schedule III, which sets 70% of the applicable product-life reference year. [Schedule III and IV boundary](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=36) · [Schedule IV and switch note](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=37) · [Equality trigger](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=37)

**Lean** `reaching_the_average_life_switches_the_e_waste_target_basis` assumes a covered product with a five-year average life and hypothetical base-year weights of 1,000 and 2,000. It verifies targets of 200 and 1,400 under the two formulas. Actual weight depends on the producer’s applicable sales records.

### 4. Used equipment imports have a separate end-of-life obligation

**Coverage check.** The Schedule III note specifies a 100% obligation for imported used electrical or electronic equipment at end of life if it has not been re-exported. [Importer in producer definition](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=23) · [Schedule III used import note](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=36)

**Lean** `the_used_electronics_import_target_turns_on_end_of_life_and_reexport` assumes the equipment is covered used equipment, and the calculation is confined to the special obligation in the note. It checks the full weight and the end-of-life and re-export conditions.

### 5. Solar producers keep registration and storage duties during the target exception

**Coverage check.** Schedules III and IV exclude waste solar photovoltaic modules, panels and cells from their recycling targets. Rule 12 separately requires registration, storage of waste generated through FY 2034–35, annual returns and a distinct portal inventory. The CPCB’s solar guidelines repeat those duties. [Rule 12 solar duties](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=25) · [Schedule III solar exception](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=36) · [Schedule IV solar exception](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=37) · [CPCB implementation summary](https://eprewaste.cpcb.gov.in/assets/PDF/Guidlines%20for%20Storage%20and%20Handling%20of%20Waste%20Solar%20Photo-Voltaic%20Modules%20or%20Panels%20or%20Cell%20%28Under%20E-Waste%20%28Management%29Rules%2C%202022_0001_compressed.pdf#page=3)

**Lean** `solar_producer_registration_and_storage_survive_the_recycling_target_exception` assumes the material is within the defined solar category. It checks the coexistence of the target exception and continuing registration and storage duties.

### 6. The solar annual return uses a different filing clock

**Calendar check.** Rule 12(2)(iii) says the solar return is due by the end of the year to which it relates, through 2034–35. Ordinary manufacturer, producer, refurbisher and recycler annual returns use the end of the following month. [Ordinary return clock](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=24) · [Special solar return clock](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=25)

**Lean** `the_special_solar_annual_return_clock_ends_before_the_general_one` assumes the year in the solar clause is the financial year and no specific extension applies. It compares 31 March with 30 April.

### 7. The first disclosure amendment began on the principal rules’ start date

**Transition check.** The January 2023 amendment and the principal rules both commenced on 1 April 2023. The amendment changes the relevant hazardous-substance declaration from product user documentation to production when required by the Central Pollution Control Board (CPCB). [Principal commencement](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=21) · [Original disclosure place](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=28) · [Shared commencement and substituted disclosure](https://egazette.gov.in/WriteReadData/2023/243285.pdf#page=2)

**Lean** `the_rohs_disclosure_amendment_started_with_the_principal_rules` assumes the two printed commencement dates and the amended trigger in rule 16(5). It checks that the trigger amendment took effect on the same day as the principal rules. Other disclosure requirements remain distinct.

### 8. The July amendment replaced the general medical-device lead entry

**Amendment check.** The January amendment added Schedule II item 37 for lead in the specified medical-device category. The July amendment deletes item 37 and adds Schedule II A with 24 specified applications for medical devices and monitoring and control instruments. A reader using the January list alone would miss that deletion. [January item 37](https://egazette.gov.in/WriteReadData/2023/243285.pdf#page=2) · [Omission and insertion](https://egazette.gov.in/WriteReadData/2023/247586.pdf#page=8) · [Final Schedule II A item](https://egazette.gov.in/WriteReadData/2023/247586.pdf#page=9)

**Lean** `july_replaced_the_general_medical_device_lead_entry_with_a_specific_list` assumes the sequential Gazette amendments and the last numbered application in Schedule II A. It verifies the former item’s removal and the size of the replacement list.

### 9. The hazardous-substance exemption and express limits clauses name different schedules

**Reference mismatch.** The July instrument adds Schedule II A to rule 16(3), which sets the exemption, and to rule 16(13), which covers testing. Rule 16(4), which expressly requires compliance with limits in a named schedule, still names only Schedule II. Schedule II A includes entries with express limits of its own. [Immediate express limits clause](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=28) · [Amendment names two sub-rules](https://egazette.gov.in/WriteReadData/2023/247586.pdf#page=8) · [One express cap in Schedule II A](https://egazette.gov.in/WriteReadData/2023/247586.pdf#page=9)

**Lean** `the_exemption_and_express_limits_clauses_list_different_rohs_schedules` assumes the current schedule names in the two sub-rules. It verifies the asymmetric cross-reference. A legal interpretation can still read the conditions attached to an exemption as part of that exemption.

### 10. Special equipment and replacement parts use separate dates and conditions

**Boundary check.** Rule 16(2A) covers Schedule II C equipment placed on the market on or before 1 April 2025. Rule 16(2B) separately covers specified items required for that equipment until 1 April 2028, where compliant replacements are unavailable. [Rules 16(2A) and 16(2B)](https://egazette.gov.in/WriteReadData/2023/247586.pdf#page=8)

**Lean** `a_listed_products_spare_uses_two_rohs_dates_and_an_availability_condition` assumes listed equipment and the stated condition on replacement availability. It verifies the original equipment cutoff, a point within the spare-parts window, and a date after that window.

### 11. The two special equipment lists account for the Schedule I product inventory

**Inventory control.** The principal Schedule I prints 106 distinct product codes. The July amendment’s Schedules II B and II C list 21 and 85 codes, respectively. The source replay checks that these disjoint code sets together reproduce the principal list. Separate legal conditions attach to each list. [Beginning of Schedule I](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=30) · [End of Schedule I product codes](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=33) · [Schedule II B ends at 21](https://egazette.gov.in/WriteReadData/2023/247586.pdf#page=10) · [Schedule II C ends at 85](https://egazette.gov.in/WriteReadData/2023/247586.pdf#page=13)

**Lean** `the_two_rohs_product_lists_account_for_the_schedule_one_product_count` assumes the three inventory counts were transcribed after validation of actual code sets. It checks the count arithmetic. The scanner separately checks membership and duplicates.

### 12. The Ministry issued the FY 2025–26 e-waste extension after the ordinary deadline

**Late extension.** The ordinary due date for the FY 2025–26 annual returns was 30 April 2026. The signed Ministry memorandum dated 27 August moves the covered returns to 30 September. Rule 9A permits a government order to relax filing periods by up to nine months. [Ordinary annual deadline](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=24) · [Outer relaxation limit](https://moef.gov.in/storage/tender/GSR-164%28E%29-%5B08-03-2024%5D-E-Waste-%28Management%29-Amendment-Rules-2024.pdf#page=2) · [Dated Ministry memorandum](https://eprewaste.cpcb.gov.in/assets/Notice_regarding_the_extension_for_filing_the_annual_and_quarterly_return_in_E-Waste.pdf#page=2) · [New due date and covered returns](https://eprewaste.cpcb.gov.in/assets/Notice_regarding_the_extension_for_filing_the_annual_and_quarterly_return_in_E-Waste.pdf#page=2)

**Lean** `the_e_waste_return_extension_was_issued_after_the_ordinary_deadline` assumes the Gregorian calendar and the dates in the attached memorandum. It verifies that the memorandum came 119 days after the original deadline and the extension moved the deadline by 153 days. Liability during the intervening period requires a legal determination.

### 13. The CPCB e-waste notice says quarterly and annual, while the attached order grants annual

**Conflicting official instructions.** The CPCB cover notice addresses all registered entities and says both quarterly and annual returns can be filed by 30 September. Paragraph 2 of the attached Ministry memorandum records the broader request. Its operative paragraph 3 grants an extension only for producer and recycler annual returns. Rule 9A assigns the relaxation power to the Central Government. [CPCB cover notice](https://eprewaste.cpcb.gov.in/assets/Notice_regarding_the_extension_for_filing_the_annual_and_quarterly_return_in_E-Waste.pdf#page=1) · [Both returns in the request](https://eprewaste.cpcb.gov.in/assets/Notice_regarding_the_extension_for_filing_the_annual_and_quarterly_return_in_E-Waste.pdf#page=2) · [Annual returns in the grant](https://eprewaste.cpcb.gov.in/assets/Notice_regarding_the_extension_for_filing_the_annual_and_quarterly_return_in_E-Waste.pdf#page=2) · [Rule 9A power](https://moef.gov.in/storage/tender/GSR-164%28E%29-%5B08-03-2024%5D-E-Waste-%28Management%29-Amendment-Rules-2024.pdf#page=2)

**Lean** `the_cpcb_e_waste_notice_announces_more_coverage_than_the_attached_ministry_order` assumes the scope words in the two signed documents. It reproduces the disagreement on producer quarterly returns and manufacturer annual returns, and confirms the overlap on recycler annual returns.

### 14. The CPCB implementation report has its own deadline

**Reporting check.** Rule 18 makes the CPCB’s implementation report to the Ministry due within one month of financial year-end. The ordinary regulated annual returns have the same month-end. Rule 9A’s list and the August order concern entity filings, so the order leaves the CPCB report’s rule 18 clock as printed. [Rule 18 deadline](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=28) · [Rule 9A regulated actors](https://moef.gov.in/storage/tender/GSR-164%28E%29-%5B08-03-2024%5D-E-Waste-%28Management%29-Amendment-Rules-2024.pdf#page=2) · [Actual narrower grant](https://eprewaste.cpcb.gov.in/assets/Notice_regarding_the_extension_for_filing_the_annual_and_quarterly_return_in_E-Waste.pdf#page=2)

**Lean** `extending_regulated_returns_does_not_in_itself_change_the_boards_reporting_clock` assumes the text of the specific extension power and instrument. It compares the original filing dates and the covered actor classes. Availability of provisional or earlier data is a separate implementation question.

### 15. Published price-floor tables round the statutory 30% in opposite directions

**Quantitative mismatch.** Rule 15(9) equates the lowest exchange price to 30% of compensation. The CPCB table shows copper compensation of ₹1,875/kg and a floor of ₹562/kg. The IT and telecommunications category shows ₹112/kg and a floor of ₹34/kg. The published amounts are below ₹562.50 and above ₹33.60, respectively. [Statutory 30% floor](https://moef.gov.in/storage/tender/GSR-164%28E%29-%5B08-03-2024%5D-E-Waste-%28Management%29-Amendment-Rules-2024.pdf#page=3) · [Copper compensation and floor](https://eprewaste.cpcb.gov.in/assets/PDF/EC-Guidelines-under-E-Waste-Management-Rules-2022-25.08.25.pdf.pdf#page=12) · [Equipment category row](https://eprewaste.cpcb.gov.in/assets/PDF/EC-Guidelines-under-E-Waste-Management-Rules-2022-25.08.25.pdf.pdf#page=13)

**Lean** `two_printed_e_waste_price_floors_round_the_thirty_percent_rule_differently` assumes the two values in each table and exact arithmetic before whole-rupee rounding. It checks the direction of each difference. The tables and any later direction determine administered prices.

### 16. The gold compensation calculation combines a kilogram-based cost and a gram-based rate

**Unit mismatch.** The CPCB guidelines identify collection and transport cost per kilogram of e-waste and gold processing cost per gram of output. The example adds the full numerical collection amount to the gold processing rate and reports ₹2,575 per gram. The displayed calculation needs an input-to-output allocation for that addition to have consistent units. [Transport basis and gold compensation](https://eprewaste.cpcb.gov.in/assets/PDF/EC-Guidelines-under-E-Waste-Management-Rules-2022-25.08.25.pdf.pdf#page=12) · [Gold processing rate](https://eprewaste.cpcb.gov.in/assets/PDF/EC-Guidelines-under-E-Waste-Management-Rules-2022-25.08.25.pdf.pdf#page=12)

**Lean** `the_gold_table_adds_the_kg_based_charge_as_a_whole_rupee_amount_per_gram` assumes the printed units and charges. It verifies the literal addition and shows that simply expressing the same weight-based rate per gram gives a different number. It leaves the allocation and recovery yield as factual inputs.

### 17. The November e-waste amendment substitutes a penalty route for prosecution wording

**Enforcement transition.** The original rule 23 addressed specified conduct and referred to prosecution under section 15 of the Environment (Protection) Act. The November 2024 amendment replaces it with a penalty under section 15 for noncompliance or contravention of the rules. The compensation mechanism is in rule 22. [Original prosecution wording](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=29) · [Revised rule 23](https://egazette.gov.in/WriteReadData/2024/258591.pdf#page=2)

**Lean** `the_november_amendment_replaces_prosecution_language_with_a_penalty_reference` assumes the Gazette’s replacement of rule 23 and the separate rule 22 address. It compares the old and new routes. It leaves outcome and any temporal savings to the law governing the facts.

### 18. The Ministry index’s Third Amendment link opens the Gazette’s Second Amendment

**Publisher mismatch.** The Ministry web index labels its linked November file Third Amendment Rules, 2024. That file’s G.S.R. 699(E) and the official Gazette title both identify it as the Second Amendment Rules, 2024. The index’s separately linked March instrument is G.S.R. 164(E). [Ministry-linked copy and Gazette title](https://moef.gov.in/uploads/pdf-uploads/pdf_69eefba5146e73.24540849.pdf#page=2) · [Same title in Gazette](https://egazette.gov.in/WriteReadData/2024/258591.pdf#page=2) · [Other March instrument](https://moef.gov.in/storage/tender/GSR-164%28E%29-%5B08-03-2024%5D-E-Waste-%28Management%29-Amendment-Rules-2024.pdf#page=2) · [MoEF&CC rules index](https://moef.gov.in/index.php/rules-regulations-3)

**Lean** `the_ministry_index_ordinal_differs_from_the_linked_gazette_title` assumes the observed Ministry link label and the notification number and title printed in the linked file. It checks the ordinal difference. The published Gazette title supplies the instrument’s name.

### 19. Refurbishment defers a share and returns 75% of that share to future recycling

**Compliance check.** Rule 14(2) distinguishes recycling credits from refurbishment deferral. In the Gazette example, 60 tonnes count towards the current year. Forty are deferred for five years and 30 return as a later recycling obligation. [Rule 14(2) Gazette example](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=27) · [Future target year](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=27)

**Lean** `the_refurbishment_example_defers_forty_but_returns_thirty_to_recycling` assumes the example’s amounts and five-year extended life. It verifies the 30 tonnes and the movement from FY 2023–24 to FY 2028–29.

### 20. The two regimes specify different certificate validity periods

**Certificate check.** E-waste recycler certificates are valid for two years from the end of their generation financial year unless extinguished earlier. The battery rules give recycler and refurbisher certificates a seven-year validity period. The battery clause does not repeat the e-waste end-of-financial-year wording. [E-waste certificate validity](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=26) · [Battery certificate validity](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=33)

**Lean** `the_two_waste_regimes_state_different_certificate_validity_periods` assumes the printed periods and certificate types. It compares their lengths and leaves the status of an individual serial number to the relevant records.

### 21. The CPCB’s tribunal filing gives conflicting accounts of Jammu and Kashmir

**Implementation evidence mismatch.** In its May 2026 action-taken report, the CPCB lists Jammu and Kashmir among 17 jurisdictions without e-waste recycling facilities. In the same section it describes Jammu and Kashmir as the only Union territory with a registered recycler. The report attributes its summary to submissions from 36 boards and committees. [List of 17 without facilities](https://www.greentribunal.gov.in/sites/default/files/news_updates/Action%20Taken%20Report%20by%20CPCB%20in%20EA%20No%2004%20of%202024%20IN%20OA%20No%20512%20of%202018%20Shailesh%20Singh%20Vs%20State%20of%20UP%20and%20Ors.pdf#page=11) · [Only Union territory exception](https://www.greentribunal.gov.in/sites/default/files/news_updates/Action%20Taken%20Report%20by%20CPCB%20in%20EA%20No%2004%20of%202024%20IN%20OA%20No%20512%20of%202018%20Shailesh%20Singh%20Vs%20State%20of%20UP%20and%20Ors.pdf#page=11) · [Facilities and full response count](https://www.greentribunal.gov.in/sites/default/files/news_updates/Action%20Taken%20Report%20by%20CPCB%20in%20EA%20No%2004%20of%202024%20IN%20OA%20No%20512%20of%202018%20Shailesh%20Singh%20Vs%20State%20of%20UP%20and%20Ors.pdf#page=11)

**Lean** `the_cpcb_tribunal_report_describes_jammu_and_kashmir_in_both_ways` assumes the counts and both descriptions recorded in the filing. It checks both textual observations and the sum of the two reported groups. A dated register or later corrected report would be needed to resolve the actual facility status.

## Battery waste

### 22. The battery amendment brings self-use and pre-consumer waste into express producer duties

**Coverage change.** The 2022 producer duty was framed around batteries introduced into the market. The 2023 amendment expressly includes batteries put to self-use and requires producers to manage and report pre-consumer waste batteries from manufacturing, assembly or import. [Original marketed battery duty](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=29) · [Self-use and pre-consumer reporting](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=8)

**Lean** `the_amended_battery_rule_reaches_self_use_and_names_a_preconsumer_return` assumes the older and amended express scope and a producer that puts a covered battery to self-use. It verifies the added self-use limb and the separate return duty.

### 23. Stopping operations leaves duties for batteries already marketed

**Cessation check.** The 2023 amendment inserts rule 4(6A), which requires a producer stopping operations to discharge its responsibility for batteries already made available in the market up to closure. [Rule 4(6A)](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=8)

**Lean** `producer_closure_leaves_duties_on_batteries_already_marketed` assumes the producer has stopped and the tested batteries were marketed before cessation. It checks those conditions for the specific post-cessation duty.

### 24. Battery producer registration becomes indefinite and can arise by lapse of the processing period

**Registration check.** The 2023 amendment changes the five-year validity term to validity until cancellation or withdrawal and replaces the renewal mechanism. It also deems registration done on expiry of two weeks after a completed application if the CPCB has not refused it. [Former duration and completed application clock](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=33) · [Deeming and new validity](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=9) · [Renewal clause omitted](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=10)

**Lean** `completed_battery_registration_can_be_deemed_and_no_longer_has_a_fixed_term` assumes a complete application and no refusal during the two-week period. It tests the 13-day and 14-day cases and the change from a fixed term. The processing facts still require proof in any actual application.

### 25. Form 1(C) changed from a plan to a market return alongside Form 3

**Reporting transition.** The 2023 amendment replaces the Form 1(C) plan with a Form 1(C) market return for batteries manufactured, assembled or imported in the prior financial year. Its new heading confirms the change. Form 3 remains the separate producer annual compliance return. [Former Form 1(C) plan](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=29) · [Current Form 1(C) and clock](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=8) · [Replacement Form 1(C) heading and separate Form 3](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=12)

**Lean** `the_amendment_converts_form_one_c_and_preserves_a_separate_form_three` assumes the amended form headings and rule descriptions. It compares the type of information each form calls for and the replacement of the former plan.

### 26. Imported waste batteries lost the prior fractional certificate route

**Coverage change.** The original formula discounted certificates for qualifying imported waste batteries using the factor A = 0.2. The 2023 substitution expressly bars certificates for recycling or refurbishment of waste batteries imported under the named rules and requires separate accounting. [Original imported battery factor](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=32) · [Current no-credit and separate accounting clauses](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=9)

**Lean** `imported_waste_batteries_lost_the_explicit_fractional_certificate_route` assumes a qualifying waste-battery import and otherwise equal recovery factors. It verifies the original 80% multiplier and the current bar. Permission to import or process the material has its own legal basis.

### 27. The recycler return and the CPCB guidance still cite an omitted recovery-target rule

**Dead reference.** Rule 9(3) points its material-recovery field to the table in rule 10(4). The October 2023 amendment expressly omits rule 10(4) and (5). The September 2024 approved compensation guidelines still reproduce the reference under their entry for the quarterly return. The field has a stale statutory address even though the amended rules give the CPCB a separate role in prescribing certificate parameters. [Quarterly return reference](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=31) · [Former recovery table](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=32) · [Omission and replacement basis](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=9) · [The later guideline repeats the link](https://eprbattery.cpcb.gov.in/upload/adminDoc/Notice_EC%20Guidelines.pdf#page=7)

**Lean** `the_battery_recycler_return_still_points_to_an_omitted_recovery_target` assumes the continuing rule 9(3) address and the explicit omissions. It checks that the cited provision is among the deleted sub-rules. The proof leaves later valid benchmarks and their applicability open.

### 28. The battery recycler rule still names two superseded waste instruments

**Stale references.** Rule 9(2)(iv) names the 2016 solid-waste and 2016 e-waste rules as examples while directing recyclers to follow extant regulations. The 2026 solid-waste rules and 2022 e-waste rules replaced those instruments subject to savings. The reference to extant regulations supports following the applicable successor. [The extant-regulation examples](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=31) · [E-waste replacement and savings](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=21) · [Solid-waste 2026 replacement](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=79)

**Lean** `the_battery_recycler_rule_keeps_two_older_waste_rule_names` assumes the names in the battery rule and the years of the identified successors. It verifies the stale titles. Saved acts or omissions and separately applicable waste streams require the relevant legal facts.

### 29. Two battery forms accept refurbishers but call the name field recycler

**Form wording mismatch.** Forms 2(A) and 4 each say they are for recyclers or refurbishers. Each labels its first field as the recycler’s name. Rules 8 and 9 independently identify the people who use the forms. [Form 2(A) users and field](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=48) · [Form 4 users and field](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=50)

**Lean** `two_battery_forms_accept_refurbishers_but_label_the_name_field_recycler` assumes the two user classes and the identical field labels in the printed forms. It verifies the drafting mismatch. The public portal’s live label and whether a user can file successfully are separate questions.

### 30. The October 2023 amendment repaired the wrong role in rule 9(5)

**Historical correction.** The original clause sits under the recycler’s functions but names a refurbisher as its subject. The 2023 Gazette substitutes a clause expressly addressed to the recycler. [Original rule 9(5)](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=31) · [Replacement names recycler](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=9)

**Lean** `the_battery_recycler_rule_corrected_the_refurbisher_label_in_2023` assumes the actor as printed in the original and replacement clauses. It compares the two textual assignments.

### 31. Domestic recycled-content targets for automotive and industrial batteries moved three years

**Temporal change.** The original rule 4(14) table starts the automotive and industrial targets at 35% in FY 2024–25. The June 2024 replacement starts them at 35% in FY 2027–28, on the same timetable as portable and electric-vehicle batteries. The table concerns the use of recycled material by dry weight. [Former table years and rows](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=30) · [Replacement header and automotive row](https://moef.gov.in/uploads/pdf-uploads/pdf_67656bdbc41dc6.21368137.pdf#page=2)

**Lean** `the_first_automotive_and_industrial_content_target_moved_three_years` assumes the first printed fiscal year and rate for the two affected categories. It verifies the three-year change and the retained 35% starting rate.

### 32. The three-wheeler battery collection target uses a five-year lookback

**Schedule check.** The replacement Schedule II(x) table sets a first 70% collection target in FY 2026–27 for its three-wheeler battery classes, using batteries marketed in FY 2021–22. This collection measure has a different start and base from the rule 4(14) material-content table. [Covered three-wheeler classes](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=10) · [First collection row](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=11) · [Later content table](https://moef.gov.in/uploads/pdf-uploads/pdf_67656bdbc41dc6.21368137.pdf#page=2)

**Lean** `the_first_three_wheeler_collection_target_uses_a_five_year_lookback` assumes the covered battery class and initial row in the replacement schedule. It verifies the five-year difference and comparison with the revised content start year.

### 33. Cycle carry-forward moved from average marketed weight to remaining weight

**Quantitative transition.** For the corresponding Schedule II tables, the March 2024 changes replace provisions based on a percentage of average annual marketed weight with up to 60% of the remaining weight from the relevant compliance cycle. The earlier fractions vary by covered table. [Different former and current bases](https://moef.gov.in/uploads/pdf-uploads/pdf_67656abd8b77a7.43753969.pdf#page=3) · [Seven-year substitution](https://moef.gov.in/uploads/pdf-uploads/pdf_67656abd8b77a7.43753969.pdf#page=3)

**Lean** `the_battery_cycle_carry_forward_now_uses_remaining_weight_in_covered_tables` assumes the earlier 60% branch, an example seven-year average of 100 weight units, and 30 remaining units in the revised scenario. It checks limits of 60 and 18 units.

### 34. An out-of-sequence battery schedule row was expressly corrected

**Historical duplicate label.** The principal fourteen-year Schedule II(xii) table repeats the label (viii) in the first subsequent-cycle row after (xiv). The March 2024 Gazette changes that later label to (xv). [Original last-cycle row label](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=46) · [Gazette correction](https://moef.gov.in/uploads/pdf-uploads/pdf_67656abd8b77a7.43753969.pdf#page=3)

**Lean** `the_fourteen_year_battery_table_relabels_the_row_after_fourteen` assumes the two Roman numerals transcribed as 8 and 15 and the prior row numbered 14. It verifies that the replacement restores the sequence.

### 35. The current surplus-certificate clause retains category matching but drops an express process sentence

**Scope change.** The old rule 10(9) and its sub-clause expressly separated refurbishment surplus from recycling, in addition to a same-category condition. The substituted rule 10(9) contains the same-category restriction and no parallel process sentence. Whether a particular certificate can discharge a particular obligation depends on the rest of the regime and applicable guidelines. [Original category and process rules](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=32) · [Replacement same-category clause](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=9)

**Lean** `battery_surplus_retains_the_category_rule_after_deleting_the_express_process_bar` assumes the literal contents of the old and new sub-rule. It checks the textual deletion while retaining the explicit category condition.

### 36. Battery and e-waste certificate purchases use different current-year margins

**Quantitative check.** The battery cap adds 10% of current-year liability to current and past liability. The e-waste cap similarly adds 5%. Both texts separately give priority to earlier liability on adjustment. [Battery purchase cap](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=32) · [E-waste purchase cap](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=27)

**Lean** `the_battery_purchase_margin_is_larger_than_the_e_waste_margin` assumes illustrative liabilities of 1,000 current units and 200 past units with a common unit convention. It verifies the two resulting caps of 1,300 and 1,250.

### 37. Battery compensation guideline authorship moved to the CPCB

**Authority change.** The original rule 13(3) makes the Implementation Committee prepare and recommend guidance. The March 2024 replacement gives that task to the CPCB, with optional committee consultation and a Ministry concurrence step. The Ministry letter dated 9 September 2024 records concurrence for the published guidelines. [Original guideline actor](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=35) · [Replacement author and concurrence](https://moef.gov.in/uploads/pdf-uploads/pdf_67656abd8b77a7.43753969.pdf#page=3) · [Ministry concurrence](https://eprbattery.cpcb.gov.in/upload/adminDoc/Notice_EC%20Guidelines.pdf#page=2)

**Lean** `the_battery_compensation_guideline_amendment_changes_the_drafting_actor` assumes the original and replacement authors and the date of the concurrence letter. It checks the named drafting authority and the concurrence record.

### 38. The December battery penalty amendment leaves the state compensation route separately addressed

**Enforcement transition.** The December 2024 notification omits rule 13(2) and replaces rule 13(9) with an express section 15 penalty for contravention. Rule 13(5) separately assigns compensation for specified non-producer activities to State Boards and requires the CPCB to issue directions if a State Board takes no action in 60 days. [Amendment to rule 13(2) and (9)](https://moef.gov.in/uploads/pdf-uploads/pdf_67656d622651d5.67021993.pdf#page=3) · [Surviving state route and 60 days](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=35)

**Lean** `the_battery_penalty_amendment_leaves_the_state_compensation_route_distinct` assumes the Gazette’s two edits and the existing state-board clause. It verifies the distinct locations and the state intervention period. Attribution of individual enforcement actions requires the relevant case record.

### 39. E-waste and battery compensation use different first and third refund tiers

**Remedy check.** Rule 22(4) of the e-waste rules prints 85%, 60% and 30%. Battery rule 13(6) prints 75%, 60% and 40% for its corresponding tier positions. Each rule keeps the underlying responsibility outstanding after a payment. The temporal wording also differs, so a tier comparison is more precise than assuming dates coincide. [E-waste refund percentages](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=29) · [Battery refund percentages](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=35)

**Lean** `the_battery_and_e_waste_refund_tiers_only_match_in_the_middle` assumes the three printed rates ordered by their tier. It verifies equality only at the middle position. An exact entitlement date requires the applicable timing language and case facts.

### 40. The Ministry extended the battery producer annual return after its ordinary deadline

**Late extension.** The signed 27 August 2026 memorandum extends the FY 2025–26 producer annual return from the ordinary 30 June deadline to 30 November under rule 14(6). Rule 4(7) sets a separate 30 June date for the Form 1(C) market return. The memorandum describes the producer annual return, rather than naming Form 1(C) or approving general relief for recycler filings. [Rule 4(11) ordinary date](https://moef.gov.in/uploads/pdf-uploads/pdf_676567459cdfe9.16099796.pdf#page=30) · [Separate Form 1(C) date](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=8) · [Rule 14(6) extension power](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=10) · [Ministry battery extension](https://eprbattery.cpcb.gov.in/upload/adminDoc/BATTERY%20WASTE-08272026172005.pdf#page=1)

**Lean** `the_august_battery_extension_is_late_and_names_the_producers_annual_return` assumes the published dates and the Form 3 reading of the memorandum in context of the producer’s separately named filings. It verifies the 58-day interval before issue and the 153-day calendar extension. Any intervening legal effect depends on the instrument and facts.

### 41. The registration-number exception attaches to packaging covered by Legal Metrology rule 26

**Cross-instrument scope.** The February 2025 proviso applies to paragraph 2(ia) of Battery Schedule I and refers specifically to packaging covered by rule 26 of the Legal Metrology (Packaged Commodities) Rules, 2011. The text does not make the carve-out a general exemption from battery registration, recycling or other labels. [Original registration-number marking clause](https://moef.gov.in/uploads/pdf-uploads/pdf_6765683bdda891.04112319.pdf#page=10) · [Scoped Rule 26 proviso](https://moef.gov.in/storage/tender/1740466758.pdf#page=2) · [Rule 26 in State compilation](https://aplm.gov.in/open_go.php?ID=1#page=27)

**Lean** `the_battery_registration_number_carve_out_is_tied_to_covered_packaging` assumes the packaging classification under the other instrument as an input. It tests whether that classification switches off the clause’s marking requirement. The underlying package classification needs its own evidence.

### 42. The alternative battery marking language makes written information a common condition

**Compliance check.** Paragraph 2(ib) conditions the listed marking methods on informing the CPCB in writing. It lists a barcode or QR code on specified locations and a product information brochure. The CPCB must publish a consolidated list and update it every quarter. [Written information and code option](https://moef.gov.in/storage/tender/1740466758.pdf#page=2) · [Brochure and quarterly list](https://moef.gov.in/storage/tender/1740466758.pdf#page=3)

**Lean** `both_alternate_battery_marking_routes_require_written_information` assumes the written-information condition applies to both entries. The model treats either listed method as satisfying the method part of its example. Portal availability and whether a particular layout meets all marking conditions remain factual issues.

### 43. Chemical symbol marking exceptions include 20 ppm for cadmium and 40 ppm for lead

**Boundary check.** The February 2025 proviso excludes the respective symbol from marking when concentration is at or below 20 ppm cadmium or 40 ppm lead by weight. The exception concerns the symbol and leaves separate composition rules to their own provisions. [Cadmium and lead marking thresholds](https://moef.gov.in/storage/tender/1740466758.pdf#page=3)

**Lean** `the_battery_metal_symbol_exceptions_include_the_printed_ppm_boundaries` assumes each concentration is tested against the value for its respective metal. It verifies both inclusive endpoints and the first higher integer on each scale.

### 44. The December battery amendment starts at rule 2 in both languages

**Missing numbered provision.** The published Hindi and English texts of S.O. 5210(E) go straight from the enacting language to numbered rule 2, which amends penalties. The copies contain no numbered rule 1 setting a short title or commencement. The Ministry’s rules index supplies the title in its listing. [Hindi text](https://egazette.gov.in/WriteReadData/2024/259140.pdf#page=2) · [English text](https://egazette.gov.in/WriteReadData/2024/259140.pdf#page=3) · [Ministry index](https://moef.gov.in/rules-regulations-3)

**Lean** `the_december_battery_notification_starts_at_rule_two_in_both_languages` assumes the numbered provisions have been transcribed from both complete language versions. It checks the initial number and absence of 1 in each. The legal commencement date requires the applicable publication and interpretation rules.

## State implementation follow-through

### 45. The CPCB reported gaps in interstate movement records or reporting for 24 boards

**Implementation evidence.** In its May 2026 filing, the CPCB reports 12 boards or committees with documented compliance for interstate transport and 24 for which records were not maintained or reported. Rule 19 of the e-waste rules refers to the hazardous-waste transport rules for manufacturing or recycling waste destined for final disposal. The filing's combined category leaves open whether an individual board failed to record movements, failed to report records to the CPCB, or had other relevant circumstances. [CPCB filing, action point 3](https://www.greentribunal.gov.in/sites/default/files/news_updates/Action%20Taken%20Report%20by%20CPCB%20in%20EA%20No%2004%20of%202024%20IN%20OA%20No%20512%20of%202018%20Shailesh%20Singh%20Vs%20State%20of%20UP%20and%20Ors.pdf#page=11) · [E-waste rule 19](https://moef.gov.in/uploads/2022/11/E-Waste-Management-Rules-2022.pdf#page=28)

**Lean** `the_tribunal_filing_records_an_interstate_record_gap_for_two_thirds_of_boards` assumes the counts in the CPCB's report. It verifies that the groups sum to 36 and 24 is two-thirds of that total. The calculation does not resolve whether any particular transport breached a rule.

## Reproduce

Save the manifest PDFs under their printed filenames, with one text sidecar for each PDF. Prefix every physical page with `--- PDF N ---`. The manifest distinguishes native extraction from OCR on the signed scans. Run the verification scanner with the document directory, the published evidence directory and an output directory.

```sh
python vulnerabilities/tools/scan_electronic_and_battery_waste.py /path/to/documents \
  vulnerabilities/data/electronic-and-battery-waste /tmp/electronic-and-battery-waste
```

The full nationally pinned Global Law screen was replayed separately. Its flags are raw candidates. This pass's 45 cases come from the instrument and official-record checks above. [National replay directions](EXPANDED-AUDIT.md) · [Checked anchors](data/electronic-and-battery-waste/checked-anchors.csv) · [PDF coverage](data/electronic-and-battery-waste/pdf-coverage.csv)
