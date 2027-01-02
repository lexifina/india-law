# Plastic waste and packaging producer responsibility audit

Review cutoff 10 December 2026. This pass adds 51 source-verified findings and checks on the Union's Plastic Waste Management Rules, Schedule II and later amendments. It compares the official amendment sequence with the 2025 draft, related food-packaging regulations, regulator guidance and two 2026 filing and registration instruments. [Lean module](lean/IndiaPlasticPackaging.lean)

The audit uses Global Law's pinned-source workflow for rule addresses, temporal changes, numerical boundaries, and authority and reporting differences. The principal rules and amendment instruments were checked in date order, including the July 2022 insertion of Rule 18. The evidence replays the printed text and counts separately from the nationally pinned coverage. [Source manifest](data/plastic-packaging/sources.csv) · [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md)

Lean uses stated transcriptions and example quantities. The case descriptions give the inputs and relevant scope. The findings concern the named texts and public records. Settlement of credits, submission of particular returns, and the actual handling of individual exemptions require additional operational evidence. [CPCB national reporting portal](https://pwm.cpcb.gov.in/annual_reports)

## Principal rules and amendment history

### 1. The principal commencement paragraph repeats its sub-rule label

**Historical numbering defect.** Both the short-title sentence and the commencement sentence in the original English Gazette are numbered (1). The CPCB’s later consolidation numbers the commencement sentence (2). Both print a commencement clause tied to Gazette publication. [2016 Gazette](https://moef.gov.in/uploads/2017/08/PWM-Rules-2016-English.pdf#page=1) · [CPCB consolidated text](https://pwm.cpcb.gov.in/uploads/content_manager/PWM_Gazette.pdf#page=1)

**Lean** `the_original_commencement_paragraph_repeats_its_subrule_label` assumes the printed labels from the Gazette and the CPCB compilation. It checks duplication and the two addresses.

### 2. The original carry-bag pricing rule was expressly deleted

**Historical omission.** Rule 15 of the principal rules required local notification of a minimum charge for vendors offering carry bags and referred to a minimum plastic-waste-management fee. The March 2018 Gazette expressly omits rule 15. The later certificate-pricing provision sits in Schedule II. [Original Rule 15](https://moef.gov.in/uploads/2017/08/PWM-Rules-2016-English.pdf#page=7) · [Omission direction](https://moef.gov.in/uploads/pdf-uploads/pdf_684016f8ddbaf5.95730798.pdf#page=3) · [Schedule II certificate pricing](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=31)

**Lean** `the_carry_bag_pricing_rule_was_omitted_and_the_certificate_price_has_another_address` assumes the deleted rule number and the address of the later certificate provision. It verifies the distinction between the two legal instruments’ pricing subjects.

### 3. The multilayered phase-out phrase lists three alternative conditions

**Textual scope check.** The 2018 Gazette replaces the reference to non-recyclable multilayered plastic with a disjunctive list covering material that is non-recyclable, non-energy recoverable or has no alternate use. This is the wording of the phase-out provision and should be read with the product classification and other current rules. [Principal phase-out clause](https://moef.gov.in/uploads/2017/08/PWM-Rules-2016-English.pdf#page=5) · [2018 replacement phrase](https://moef.gov.in/uploads/pdf-uploads/pdf_684016f8ddbaf5.95730798.pdf#page=3)

**Lean** `the_2018_multilayered_phaseout_text_uses_disjunctive_conditions` assumes a literal disjunctive reading of the three listed properties. It verifies that failing either of two tests in the examples suffices under that reading.

### 4. The ordinary carry-bag thickness increased on two specified dates

**Boundary check.** The original rule sets 50 microns for covered carry bags. The August 2021 amendment raises the threshold to 75 microns from 30 September 2021, then to 120 microns from 31 December 2022. The thickness carve-outs for specified bags are addressed separately. [Original rule 4(1)(c)](https://moef.gov.in/uploads/2017/08/PWM-Rules-2016-English.pdf#page=3) · [Amended stepped dates](https://moef.gov.in/uploads/pdf-uploads/pdf_683fec5c40ca87.04009641.pdf#page=4)

**Lean** `the_ordinary_carry_bag_rule_raises_its_minimum_on_two_dates` assumes an ordinary covered bag and the calendar switch dates. It checks the minimum on the day before and the day of each change.

### 5. The nonwoven bag and banner tests use separate units

**Boundary check.** Rule 4(1)(j) sets a minimum areal weight of 60 grams per square metre for nonwoven plastic carry bags. Rule 4(2)(b) lists plastic or PVC banners below 100 microns. The two measurements apply to different articles. [Nonwoven bag weight and banner thickness](https://moef.gov.in/uploads/pdf-uploads/pdf_683fec5c40ca87.04009641.pdf#page=5)

**Lean** `the_nonwoven_bag_and_banner_thresholds_use_different_units_and_endpoints` assumes a nonwoven carry bag and a banner otherwise within their respective clauses. It checks the inclusive bag threshold and strict banner threshold.

### 6. The specified material exception is tied to the second single-use list

**Coverage check.** The single-use prohibition begins on 1 July 2022. Its material exception is attached to rule 4(2)(b), with biodegradable plastics subsequently added to the exception and separate certification and marking requirements enacted in 2024. The first list has a different printed scope. [Single-use lists and scope of the exception](https://moef.gov.in/uploads/pdf-uploads/pdf_683fec5c40ca87.04009641.pdf#page=5) · [Biodegradable addition](https://moef.gov.in/uploads/pdf-uploads/pdf_68402cadd321e3.72926062.pdf#page=10) · [Marketing certificate provision](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=26)

**Lean** `the_listed_single_use_ban_and_material_exception_have_different_scope` assumes a qualifying material and the rule 4(2)(a) and (b) lists read as printed. It checks the commencement date and the scope of the exception, leaving the certification facts to their records.

### 7. The ten-year wording addresses later prohibition notifications

**Temporal scope check.** Rule 4(4) provides that notifications of the described types issued after the August 2021 notification take effect after ten years from their publication. The same 2021 instrument directly dates its own single-use list to 1 July 2022. [Rule 4(2) start and rule 4(4) clock](https://moef.gov.in/uploads/pdf-uploads/pdf_683fec5c40ca87.04009641.pdf#page=5)

**Lean** `the_ten_year_lead_in_is_a_separate_rule_for_later_prohibitions` assumes a later prohibition falling within rule 4(4) and financial years used only as year labels in the illustration. It distinguishes the ten-year lead time from the earlier express start date.

### 8. Food use of recycled PET is conditional on notified food-packaging requirements

**Cross-instrument check.** The September 2021 amendment replaces a broad ready-to-eat and drink packaging prohibition with express reliance on FSSAI standards and regulation. The March 2025 food-packaging amendment permits recycled PET subject to the applicable standards and guidelines. The May 2025 guidelines limit their scope to qualifying material and approved recycling technology. [Revised food-use clause](https://moef.gov.in/uploads/pdf-uploads/pdf_684018a6736938.67655777.pdf#page=3) · [FSSAI recycled PET clause](https://egazette.gov.in/WriteReadData/2025/262130.pdf#page=2) · [Approval scope](https://egazette.gov.in/WriteReadData/2025/263372.pdf#page=8)

**Lean** `recycled_pet_food_use_is_conditional_on_the_food_packaging_standards` assumes the food authority’s applicable standards and the particular material’s conformity as separate inputs. It tests both conditions and the year of the implementing guidance.

### 9. The July 2022 amendment supplies the Rule 18 cited by later instruments

**False-positive control.** The principal 2016 text ends at rule 17. The July 2022 Gazette adds rule 18 on environmental compensation. The 2024 retesting guarantee and certificate price band expressly use that rule. January 2025 adds a separate rule 19 for section 15 penalties. [End of principal rules and schedule transition](https://moef.gov.in/uploads/2017/08/PWM-Rules-2016-English.pdf#page=8) · [Insertion of rule 18](https://moef.gov.in/uploads/pdf-uploads/pdf_68402cadd321e3.72926062.pdf#page=11) · [Guarantee uses rule 18](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=28) · [Price range uses rule 18](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=31) · [Separate rule 19](https://egazette.gov.in/WriteReadData/2025/260415.pdf#page=3)

**Lean** `the_july_2022_rule_supplies_both_compensation_references` assumes the sequential Gazette amendments and the two printed references. It checks that each points to the enacted rule 18. The amount of compensation depends on the applicable guidelines and facts.

### 10. The provisional certificate and production dates have different endpoints

**Historical transition.** July 2022 set a 30 June 2023 provisional certificate endpoint and a 31 March 2023 cessation date for production or import under that route. April 2023 changed both years to 2024. The extension preserves the interval during which a certificate may still be valid even though that production or import permission has ended. [Both original conditions](https://moef.gov.in/uploads/pdf-uploads/pdf_68402cadd321e3.72926062.pdf#page=10) · [Both year substitutions](https://moef.gov.in/uploads/pdf-uploads/pdf_68402d793b4241.04437982.pdf#page=3)

**Lean** `the_provisional_certificate_and_production_end_dates_remain_separate_after_extension` assumes the dates for that specific provisional route and the literal substitution of 2024 at both positions. It verifies that the earlier production cutoff remains distinct from the certificate endpoint.

### 11. Rule 13 explicitly counts Union territories in the registration threshold

**Wording check.** As replaced in October 2023, rule 13(2) uses one or two States or Union territories for State-level registration, and more than two for the CPCB. Schedule II paragraph 12.1 uses 'states' in describing its threshold. Using rule 13 avoids treating Union territories as invisible to the count. [Rule 13(2) territorial wording](https://moef.gov.in/uploads/pdf-uploads/pdf_68402e372d9ec1.25197473.pdf#page=7) · [Schedule II paragraph 12.1](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=30)

**Lean** `union_territories_count_in_the_rule_thirteen_registration_boundary` assumes a producer, importer or brand owner in two States and one Union territory. It compares the express combined rule with a literal count of States alone. Any broader statutory meaning of ‘state’ requires separate interpretation.

### 12. The plastic waste processor registration texts name both the State board and the CPCB

**Authority mismatch.** Rule 13(3) and Schedule II paragraphs 6.1(b) and 11.1 direct processors to the State Pollution Control Board or Pollution Control Committee through the common portal. Paragraph 12.1 also says the CPCB shall register plastic waste processors. The shared CPCB portal itself does not resolve the two actor descriptions. [Rule 13(3) actor](https://moef.gov.in/uploads/pdf-uploads/pdf_68402e372d9ec1.25197473.pdf#page=7) · [Schedule II paragraph 6.1(b)](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=23) · [Paragraphs 11.1 and 12.1](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=30)

**Lean** `the_processor_registration_clause_and_two_schedule_directions_name_different_boards` assumes the express actor assignments in the printed clauses. It checks the matching State assignments and the distinct Central assignment. Any administrative division of processing and approval depends on the governing provisions and implementation documents.

### 13. The April 2023 amendment permits, rather than requires, the Aadhaar field in Schedule II

**Registration transition.** The original Schedule II paragraph 6.6 required several identification fields including Aadhaar. The April 2023 replacement makes Aadhaar optional and continues to require the authorised person’s PAN. Public registration instructions need to be read against that distinction. [Former paragraph 6.6](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=23) · [New paragraph 6.6](https://moef.gov.in/uploads/pdf-uploads/pdf_68402d793b4241.04437982.pdf#page=3)

**Lean** `the_april_2023_rule_makes_aadhaar_optional_while_retaining_pan` assumes the old and new wording of paragraph 6.6. It checks the optionality of Aadhaar and the separately retained representative PAN. Portal requirements need separate verification.

### 14. The October 2023 amendment displaced the April registration-term structure

**Registration transition.** April 2023 still specified one year and then three years under rule 13(9). The October amendment recasts rule 13(2) as a one-time application and omits rule 13(9). Other valid grounds for refusal, suspension or cancellation remain relevant. [Old one-year and three-year terms](https://moef.gov.in/uploads/pdf-uploads/pdf_68402d793b4241.04437982.pdf#page=3) · [One-time wording and omission](https://moef.gov.in/uploads/pdf-uploads/pdf_68402e372d9ec1.25197473.pdf#page=7)

**Lean** `the_october_registration_amendment_replaces_the_april_fixed_term_structure` assumes the April term pair, the October one-time wording and the express omission. It verifies the recorded change in those provisions.

### 15. The March 2024 return permission followed both earlier FY 2022–23 filing dates

**Late extension.** The April 2023 amendment gave waste processors until 31 July 2023 and producers, importers and brand owners until 31 October 2023. The March 2024 amendment allows both FY 2022–23 returns by 31 March 2024. Earlier notices or consequences during the intervening period require their own evidence. [Two earlier dates](https://moef.gov.in/uploads/pdf-uploads/pdf_68402d793b4241.04437982.pdf#page=3) · [Later 31 March permission](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=31)

**Lean** `the_march_2024_return_permission_postdates_both_earlier_filing_dates` assumes the ordinary fiscal-year labels and the printed dates of these specific Gazette changes. It verifies that the later Gazette followed both earlier filing dates and set a new future date.

### 16. The special cross-category certificate route carries its own sunset

**Sunset check.** October 2023 paragraph 15A allows the CPCB to permit eligible cross-category purchases and prescribe a quantity, while the ordinary rule in paragraph 8.2 is same-category. Paragraph 15A expressly ceases to apply at the end of FY 2025–26. The March 2026 Gazette does not amend paragraph 15A. [Special route and sunset](https://moef.gov.in/uploads/pdf-uploads/pdf_68402e372d9ec1.25197473.pdf#page=9) · [Default same-category rule](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=28)

**Lean** `the_temporary_cross_category_certificate_permission_has_a_printed_sunset` assumes the printed sunset of that specific route and no identified later extension in the reviewed sequence. It tests FY 2025–26 and FY 2026–27 under that assumption. The facts of a transaction and saved periods require separate interpretation.

### 17. Two marking clauses cite a certificate address that points away from the certification provision

**Incorrect reference.** October 2023 rule 11(1)(c) and (d) cite clause (h) of sub-rule (4). The corresponding original material certificate was under rule 4(1)(h), and March 2024 locates current marketing certification in rule 4(1)(ha). Reading the marking clauses literally points away from the relevant certificate clause. [Both marking references](https://moef.gov.in/uploads/pdf-uploads/pdf_68402e372d9ec1.25197473.pdf#page=6) · [Current marketing certificate](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=26)

**Lean** `the_certificate_number_marking_clauses_use_the_wrong_subrule_address` assumes the rule 4 context and the three printed addresses. It checks the mismatch. The certification requirement is independently identifiable.

### 18. The January 2025 marking amendment has a July start and a limited address

**Conditional marking option.** Rule 11(1A) permits specified alternatives to printing the information required under rule 11(1) from 1 July 2025, including QR or barcode, a brochure, or an eligible unique number. The notice to the CPCB and its quarterly public list are part of the clause. March 2026 separately replaces the recycled-content marking standard under rule 11(2). [Rule 11(1A) subject and start](https://egazette.gov.in/WriteReadData/2025/260415.pdf#page=2) · [Disclosure and quarterly list](https://egazette.gov.in/WriteReadData/2025/260415.pdf#page=3) · [Separate rule 11(2) standard](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=10)

**Lean** `the_2025_marking_options_start_in_july_and_are_limited_to_subrule_one` assumes a covered actor and notification to the CPCB. It checks the date and the identified rule 11(1) information, leaving satisfaction of individual label and standard requirements to their facts.

### 19. The export carve-out retains a reference to the provision that was recast as collection

**Stale scope reference.** October 2023 rule 2(3) exempts specified export-related units from rule 9(1) but preserves coverage of their pre-consumer packaging waste. At the time rule 9(1) stated the Schedule II duty. March 2024 moves the express Schedule II duty to rule 9(2A) and recasts rule 9(1) as a collection duty. Other export deductions in Schedule II require separate reading. [Export clause and pre-consumer exception](https://moef.gov.in/uploads/pdf-uploads/pdf_68402e372d9ec1.25197473.pdf#page=6) · [Earlier Schedule II wording](https://moef.gov.in/uploads/pdf-uploads/pdf_68402cadd321e3.72926062.pdf#page=10) · [New collection and Schedule II addresses](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=27)

**Lean** `the_export_exceptions_rule_address_survives_the_reordering_of_epr_duties` assumes an otherwise eligible export and the express pre-consumer exception. It checks the surviving address against the new placement, leaving the effect of the export rules read together to legal interpretation.

### 20. The 2026 repair of the target formulas leaves the purchase-reporting references behind

**Stale cross-reference.** March 2024 renumbers the obligated brand-owner paragraph from 4(iii) to 4(c). The 2026 amendment repairs that reference in the producer and importer target formulas but leaves the printed paragraph 10.3 and 10.4 reporting references under the old numbering. [Brand owners now at paragraph 4(c)](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=29) · [Producer formula correction](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=12) · [Importer formula correction](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=13) · [Reporting clauses retain old references](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=29)

**Lean** `the_2026_formula_repair_does_not_update_the_related_purchase_reporting_reference` assumes the printed old and new paragraph numbers and scope of the 2026 amendment. It checks the different result for a reader starting in the formula or the purchase-reporting clause.

### 21. Small producers retain registration and content duties when the supplier takes other EPR

**Coverage check.** The amended Schedule II registers small and micro producers. Paragraph 7.8 generally assigns the responsibility for qualifying quantities to their raw-material manufacturer or importer and expressly keeps the recycled-content target with the small producer. [Small-producer registration and residual duty](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=30)

**Lean** `shifting_small_producer_epr_leaves_registration_and_recycled_content_with_the_producer` assumes a producer falling within the specified enterprise category and a supplier transaction within paragraph 7.8. It checks that the three duties can coexist.

### 22. The small-producer supplier quantity excludes specified downstream sales

**Quantitative check.** Schedule II paragraph 7.8(ii) starts from raw material supplied to small producers with authenticated invoices, then excludes sales by those producers to brand owners and producers outside the micro and small classes. [Invoice and resulting exclusion](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=30)

**Lean** `the_small_producer_supplier_target_excludes_specified_downstream_sales` assumes 100 units of eligible authenticated quantity and 25 units of independently verified qualifying downstream sales. It checks a resulting base of 75 units, before any other applicable category treatment.

### 23. Category V has a separate biodegradable product route

**Coverage check.** March 2024 adds Category V for specified products made from biodegradable plastics and gives local authorities a defined role generating certificates under paragraphs 15.4 and 15.5. The March 2026 recycled-content tables show categories I–III. Duties outside those tables still need the rest of Schedule II. [Category V insertion](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=29) · [Separate local certificate route](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=31) · [2026 content table](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=12)

**Lean** `category_five_has_its_own_certificate_route_outside_the_three_content_rows` assumes the printed category lists and the local certificate route for eligible Category V quantities. It checks that treatment of Category V cannot be inferred from the recycled-content rates.

### 24. Compostable and biodegradable plastics have different printed label requirements

**Marking check.** Rule 11(3) requires the industrial-composting label for compostable products. Rule 11(4) requires the specified time and recipient environment for biodegradable products. Neither label alone establishes that an individual product meets its governing standard. [Distinct marking clauses](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=28)

**Lean** `compostable_and_biodegradable_products_use_different_marking_subrules` assumes the product’s regulatory class as an input. It checks the corresponding label description in each class.

### 25. Successive notifications reused a definition label before the 2026 text assigned three distinct labels

**Numbering transition.** July 2022 inserts reuse as clause 3(ua). March 2024 also inserts seller at (ua). The March 2026 text, while referring back to (ua) in the singular, prints three distinct requested labels for the auditor, reuse and seller definitions. [First (ua) insertion](https://moef.gov.in/uploads/pdf-uploads/pdf_68402cadd321e3.72926062.pdf#page=9) · [Second (ua) insertion](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=26) · [Three labels in 2026](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=10)

**Lean** `the_2026_definition_text_assigns_distinct_labels_after_the_2024_collision` assumes the labels in the three Gazettes. It verifies the historical collision and the distinct addresses in the replacement text. Consolidation requires reading the replacement in context.

## Enforcement and the 2026 transition

### 26. Village and district panchayat enforcement can overlap

**Authority overlap.** New rule 12(3B) assigns the listed enforcement functions to the Gram Panchayat in its jurisdiction. Rule 12(3C) assigns the same functions to the district-level Panchayat. The Gazette gives a priority rule for the urban overlap but prints no parallel tie-breaker for the two rural clauses. The State rural authority also remains named. [Both local rural assignments](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=11) · [Separate State rural authority](https://moef.gov.in/uploads/pdf-uploads/pdf_68402e372d9ec1.25197473.pdf#page=7)

**Lean** `village_and_district_panchayat_enforcement_clauses_can_both_cover_a_location` assumes a place within both rural jurisdictions and the relevant waste or prohibited-item enforcement. It verifies the multiple express assignments. A particular proceeding may depend on other applicable authority rules.

### 27. The urban overlap has an express priority rule

**Authority check.** Rule 12(3A) gives the urban local body priority for the specified enforcement when it overlaps the jurisdiction of another statutory local authority. Outside the urban local body but within the other local authority, including in peri-urban areas, the other local authority has that role. [Priority and peri-urban wording](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=11)

**Lean** `the_urban_enforcement_clause_states_a_priority_for_overlap` assumes the two jurisdiction membership facts and enforcement within the subject of rule 12(3A). It tests the express priority and the result outside the urban boundary.

### 28. The assistance clause keeps the old list after the new local enforcement offices are added

**Cross-reference scope.** Rule 12(4) requires the authorities in sub-rules (1), (2) and (3) to take specified district and local assistance. The March 2026 amendment inserts sub-rules (3A), (3B) and (3C) without expanding that list. The effect is a gap in the express cross-reference, with assistance under other law still possible. [Rule 12(4) list](https://moef.gov.in/uploads/pdf-uploads/pdf_68402e372d9ec1.25197473.pdf#page=7) · [New district and village enforcement clauses](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=11)

**Lean** `the_assistance_clause_does_not_list_the_new_local_enforcement_addresses` assumes the printed list and the three new addresses. It checks that the added authorities are absent from that particular assistance list.

### 29. The monitoring committee changes its chair and makes a one-million boundary express

**Institutional change.** The October 2023 committee names the senior officer responsible for municipal administration as chair. The March 2026 table names the Chief Secretary or Union territory administration head. It separately includes the municipal commissioners of cities at or above one million and one commissioner from the other cities. [Original amended chair](https://moef.gov.in/uploads/pdf-uploads/pdf_68402e372d9ec1.25197473.pdf#page=8) · [Chief Secretary and one-million inclusion](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=11)

**Lean** `the_2026_committee_changes_the_chair_and_includes_the_million_boundary` assumes the named positions and the population categories as printed. It checks the chair change and that a city of exactly one million is inside the named class.

### 30. Registered environment auditors become an express option in three provisions

**Audit authority check.** The March 2026 text adds registered environment auditors to rule 17(5) and Schedule II paragraphs 12.4 and 13.1, alongside the existing board or designated-agency pathways. The definition refers to the Environment Audit Rules, 2025. [Annual-report audit amendment](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=12) · [Schedule audit amendments](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=16) · [Registration definition](https://egazette.gov.in/WriteReadData/2025/265833.pdf#page=10)

**Lean** `the_2026_rules_add_a_registered_auditor_as_an_optional_route` assumes the listed audit pathways and the Gazette addition. It verifies that the new role expands the existing choices. An individual firm’s registration needs separate evidence.

### 31. The August food-packaging entry expressly applies the two pan-masala plastic prohibitions

**Cross-instrument coverage.** The August 2026 FSSAI amendment inserts a pan-masala entry for specified plastic-free packaging materials and tin or glass containers. It expressly applies rule 4(1)(f) and (i) of the plastic-waste rules, which prohibit relevant plastic sachets or plastic packaging for the named products. [FSSAI pan-masala entry and cross-reference](https://egazette.gov.in/WriteReadData/2026/275349.pdf#page=3) · [Original sachet and other plastic packaging clauses](https://moef.gov.in/uploads/2017/08/PWM-Rules-2016-English.pdf#page=3)

**Lean** `the_food_packaging_entry_preserves_two_specific_plastics_prohibitions` assumes the particular commodity and packaging within the cited pan-masala clauses. It checks the two express references and the plastic-packaging prohibition for that scope.

### 32. The same rates apply against manufacturing, import and use denominators

**Quantitative check.** The 2026 Category I tables use the same percentages for producers, importers and brand owners, but name different bases. Producer rates apply to manufactured plastic packaging, importer rates to imported packaging, and brand-owner rates to packaging used during the year. [Producer manufactured basis](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=12) · [Importer imported basis](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=13) · [Brand owner used basis](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=15)

**Lean** `the_same_content_rate_yields_different_weights_on_the_three_actor_bases` assumes three otherwise comparable FY 2026–27 Category I bases of 1,000, 800 and 500 in the same weight unit. It checks the 400, 320 and 200 unit targets at 40%. The treatment of an individual transaction depends on the relevant allocation rules.

### 33. Category III content is measured on the plastic layers of multilayer packaging

**Denominator check.** The 2026 content notes limit the Category III target to the weight of its plastic layers. Schedule II describes Category III packaging as including at least one layer of another material. [Mixed-layer category definition](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=23) · [Plastic-layer-only content note](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=12)

**Lean** `category_three_recycled_content_is_measured_on_the_plastic_layers` assumes 1,000 units of Category III packaging, including 400 units of plastic layers, and the FY 2026–27 rate of 5%. It verifies a target of 20 using the specified basis versus 50 if the entire package weight were used.

### 34. The new Gazette arrived on the last day of its first target year

**Transition check.** The 2026 Gazette is headed 31 March 2026 and takes effect on Gazette publication. Its first content table row set is for FY 2025–26. The original Schedule II already supplied the same first-year rates across Categories I–III. The new notice therefore needs to be read as a change in administration and scope as well as a restatement of those rates. [Effective on Gazette publication](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=9) · [Restated first-year rates](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=12) · [Earlier first-year target table](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=25)

**Lean** `the_march_amendment_landed_on_the_last_day_of_its_first_table_year` assumes the Gazette heading date and 31 March financial year-end. It checks their coincidence and the identical opening percentages, leaving any individual adjustment to the operative clauses.

### 35. The draft’s recited availability date precedes both of its publication markers

**Date discrepancy.** The final notice says the draft was made available on 3 June 2025. The draft’s Gazette issue is headed 4 June and its electronic identifier records 5 June. The consultation clock was linked to actual availability of the Gazette copies. The conflicting dates matter when reconstructing that clock. [Availability recital](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=9) · [Printed issue and electronic record](https://egazette.gov.in/WriteReadData/2025/263615.pdf#page=1) · [Draft Gazette identifier](https://egazette.gov.in/WriteReadData/2025/263615.pdf#page=1)

**Lean** `the_draft_availability_recital_precedes_both_printed_publication_markers` assumes the three printed markers. It verifies their ordering. The actual first day the public could obtain the draft remains a source question.

### 36. The 2026 content exception turns on a legal prohibition and its documentation

**Change from draft.** The June 2025 draft proposed possible case-by-case relief for statutory or technical requirements. The enacted content clauses instead exempt cases where recycled plastic use is legally prohibited and require the applicable instrument or standard in the annual return. The final wording drops the technical ground as a standalone basis. [Proposed statutory or technical grounds](https://egazette.gov.in/WriteReadData/2025/263615.pdf#page=6) · [Enacted test and annual-return evidence](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=12)

**Lean** `a_technical_problem_alone_no_longer_matches_the_printed_content_exemption` assumes the grounds in the draft and final rule and the annual-return documentation as a separate fact. It checks that technical unsuitability alone does not satisfy the enacted test in this model.

### 37. Imported packaging’s physical recycled content does not satisfy the importer’s credit requirement

**Compliance check.** The March 2026 importer clause retains the rule that recycled content in imported materials does not count towards the obligation. It calls for purchasing an equivalent quantity of certificates from eligible parties with surplus recycled content and asks the CPCB to provide an exchange mechanism. [Net credit condition and exchange](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=13) · [Earlier same imported-content rule](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=26)

**Lean** `imported_recycled_material_does_not_count_toward_the_certificate_quantity` assumes an applicable importer target of 320 units, and certificates available in the same unit with the required provenance. It tests full and short purchase quantities. Actual operation of the exchange requires evidence.

### 38. The FY 2025–26 food-contact shortfall is additional to three later targets

**Transition check.** The 2026 content clauses allow carry-forward of the FY 2025–26 food-contact shortfall for up to three consecutive years starting in FY 2026–27. They require at least one-third of the carried-forward amount each year, over and above the normal target. [Producer food-contact carry-forward](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=12) · [Importer food-contact carry-forward](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=13) · [Brand-owner food-contact carry-forward](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=15)

**Lean** `food_contact_shortfall_adds_at_least_a_third_to_each_of_three_years` assumes a covered 90-unit shortfall, with the annual minimum computed on the original shortfall. It checks the eligibility conditions and that three equal 30-unit additions cover the example.

### 39. The Category I reuse carry-forward has a broader express product scope

**Coverage check.** The 2026 reuse table’s transition applies to a qualifying FY 2025–26 Category I rigid reuse shortfall without a food-contact limitation in that clause. The recycled-content carry-forward expressly uses food contact. [Reuse carry-forward for Category I](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=14) · [Content branch uses food-contact applications](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=15)

**Lean** `rigid_reuse_carry_forward_and_food_contact_content_carry_forward_have_distinct_scope` assumes the applicable reuse table for a Category I rigid non-food package and the original shortfall year. It checks that the express scopes of these two transition provisions differ.

### 40. At 4.9 litres or kilograms the reuse table distinguishes drinking water from other products

**Quantitative boundary.** The 2026 table applies 15% in FY 2026–27 for capacities from 0.9 to below 4.9. At 4.9 or above, the table provides 75% for drinking water and 10% for other products in that year. The earlier table gave larger packages one common higher rate. [Three reuse rates and size bands](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=14) · [Earlier large-size common rate](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=27)

**Lean** `the_rigid_reuse_table_diverges_at_four_point_nine_for_drinking_water` assumes Category I rigid packaging, a consistent capacity unit, no statutory exclusion, and FY 2026–27. It checks the rates on either side of the boundary and for both product uses at the threshold.

### 41. The 2026 reuse reporting clause replaces the old measurement formula

**Reporting change.** The 2022 sub-clause 7.4(b)(III) calculates reuse by deducting specified virgin packaging from sales. The 2026 substitution calls for reporting total sales, virgin content and recycled content instead of restating the calculation. The replacement does not name sub-clause (IV), which separately refers to deducting actual reuse from the Category I total. [Former calculation and separate deduction](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=27) · [New reporting language](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=15)

**Lean** `the_2026_reuse_reporting_substitution_does_not_restate_the_old_measurement_formula` assumes the old and new sub-clause (III) text and the separate (IV) address. It checks the shift from a calculation sentence to a reporting sentence. An approved methodology can supply further detail.

### 42. The latest brand-owner content clause is introduced under the reuse amendment’s nesting

**Drafting mismatch.** In the original Schedule II, recycled content sits at paragraph 7.4(e), a sibling of reuse at 7.4(b). The 2026 amendment introduces paragraph (c) as changes in 7.4(b), then prints item (D) there to substitute sub-clause (e). The substantive text identifies the intended brand-owner content provision, while the parent address is inconsistent. [Original sibling paragraph](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=27) · [Parent in the replacement instructions](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=14) · [Item (D) addresses (e)](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=15)

**Lean** `the_brand_owner_content_substitution_is_nested_under_the_reuse_clause` assumes the parent and paragraph numbers in the original schedule and the amending instructions. It checks their difference without deciding whether a purposive reading cures the defect.

### 43. The ordinary June filing date falls inside the six-month guidance window

**Calendar check.** The content notes require CPCB audit and verification guidelines within six months of notification. The March 2026 notification follows the usual schedule under which producer-side filing is due 30 June. On that calendar the guidance may come due after the ordinary annual return date. Actual issue dates and any filing extensions must be checked separately. [Six-month guidance mandate](https://egazette.gov.in/WriteReadData/2026/271465.pdf#page=12) · [Ordinary producer-side filing date](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=30)

**Lean** `the_ordinary_june_filing_falls_within_the_six_month_guidance_window` assumes the calendar months named by the two clauses and the nominal 30 June filing date. It establishes ordering, without assuming regulator inaction.

### 44. The November FSSAI recycling proposal is still a draft in the review window

**Status check.** The November 2026 Gazette proposes adding new food-packaging clauses for certain recycled polymers and sets a 60-day consultation tied to availability of Gazette copies. The August 2026 final food-packaging amendment concerns a different schedule entry. The November proposal by itself supplies no enacted change to the existing PET permission. [November issue date](https://egazette.gov.in/WriteReadData/2026/277629.pdf#page=1) · [Draft status and consultation](https://egazette.gov.in/WriteReadData/2026/277629.pdf#page=3) · [August final rule amends Schedule IV](https://egazette.gov.in/WriteReadData/2026/275349.pdf#page=3)

**Lean** `the_november_food_packaging_proposal_is_still_within_its_stated_notice_window` assumes 3 November as an illustrative availability date based on the Gazette heading. It checks that 10 December is within 60 days on that assumption. Proof of the actual first day of availability would fix the consultation clock.

## Filing and regulator records

### 45. The CPCB characterisation guidance misnames the Form V(B) reporting tier

**Publisher mismatch.** In summarising the forms, the CPCB characterisation SOP calls Form V(B) the village-panchayat annual report. The Gazette’s Form V(B) names the district-level Panchayat, as does the National Plastic Waste Reporting Portal. Elsewhere the SOP also correctly cites rule 7A’s district duty. [SOP’s Village Panchayat wording](https://pwm.cpcb.gov.in/uploads/content_manager/80.pdf#page=6) · [Gazette form names the district tier](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=39) · [National reporting portal](https://pwm.cpcb.gov.in/annual_reports)

**Lean** `the_characterisation_sop_names_a_different_panchayat_for_form_v_b` assumes the form titles as printed by the SOP and the Gazette. It checks that the names differ and the Gazette form names district level. Village-level collection and supporting duties remain separate.

### 46. The signed plastic return extension followed both ordinary deadlines

**Late extension.** The signed Ministry memorandum dated 28 August 2026 sets FY 2025–26 annual filing deadlines of 31 October for waste processors and 31 December for producers, importers and brand owners. Their ordinary Schedule II deadlines are 30 April and 30 June, respectively. The memorandum invokes the 2023 amendment, which permits a recorded extension of up to nine months. [Dated memorandum and distinct extensions](https://www.simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL09mZmljZSBNZW1vcmFuZHVtIHJlZ2FyZGluZyBFeHRlbnNpb24gaW4gdGltZWxpbmUgZm9yIGZpbGluZyBvZiBBbm51YWwgUmV0dXJucyBvZiBQV1BzIGFuZCBQSUJPcy5wZGY=#page=1) · [Both ordinary annual dates](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=30) · [Recorded extension power](https://moef.gov.in/uploads/pdf-uploads/pdf_68402e372d9ec1.25197473.pdf#page=9)

**Lean** `the_2026_plastic_return_order_follows_both_ordinary_deadlines_and_separates_new_dates` assumes the printed ordinary and extended dates, and arithmetic on the non-leap 2026 calendar. It verifies that the memorandum came 120 and 59 days after the ordinary deadlines, and both published extensions add 184 days from those ordinary dates. Earlier relief or liability during the intervals depends on separate instruments and facts.

### 47. The common-portal seller notice also relies on a separate registration rule

**Public implementation check.** The CPCB public notice dated 27 August 2026 includes sellers in common-portal registration and cites Schedule II paragraphs 6.1 and 6.2. The amended paragraph 6.1(a) list does not expressly name sellers, but rule 13(4B) expressly requires their registration application. The old portal reports that active operations ended on 28 June 2026. [CPCB common-portal seller instruction](https://www.ricago.com/assets/front/base/file/file_management/7180.pdf#page=1) · [Separate seller registration application](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=29) · [Schedule registration categories](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=30) · [Archive notice on the former portal](https://eprplastic.cpcb.gov.in/)

**Lean** `the_common_portal_seller_notice_has_a_separate_registration_rule_to_read_with_the_schedule` assumes the regulator’s published dates and the two statutory lists. It checks the notice after the reported portal migration and shows where the separately named seller duty comes from. Migrated account behaviour requires separate evidence.

### 48. Two raw-material quarterly reporting clauses list different recipients

**Reporting mismatch.** Rule 13(4A)(iv) directs manufacturers and importers of plastic raw material to submit a quarterly report to the central and State boards. Rule 17(2) names Form VII and the State board or committee as its recipient. An implementation limited to the recipients named in rule 17(2) would omit the central recipient in rule 13(4A)(iv). [Rule 13(4A)(iv)](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=28) · [Rule 17(2) and Form VII](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=29)

**Lean** `two_raw_material_quarterly_directions_list_different_recipients` assumes the lists printed in the two clauses. It verifies their different membership. One portal submission could satisfy both delivery requirements if configured for both.

### 49. The processing target and deemed registration rule use different clocks

**Registration check.** Schedule II paragraph 12.3 says registration of producers, importers and brand owners should be completed within two weeks from a complete electronic application. Amended rule 13(8) deems registration on expiry of 30 days if a complete application has not been granted. The processing deadline and the deeming event are separate. [Paragraph 12.3 processing deadline](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=30) · [Rule 13(8) deeming event](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=29)

**Lean** `the_plastic_registration_processing_target_and_deeming_threshold_differ` assumes a complete application that remains pending. It verifies the difference between day 14 for processing and day 30 for deeming.

### 50. The urban enforcement form skips two sub-item numbers

**Form numbering defect.** Under Form V(A), part C, item 3, the published form moves from sub-item (vii) to (ix) to (xi). Clause (vii) concerns entities producing alternatives, (ix) concerns compostable and biodegradable products, and (xi) concerns outlets for alternatives. The numbering matters if a form, guidance document or data specification uses those addresses. [2024 Gazette at Form V(A)](https://moef.gov.in/storage/tender/GSR201%28E%29-%5B14032024%5D-Plastic-Waste-Mangement-Rules-2024.pdf#page=39)

**Lean** `the_urban_enforcement_form_skips_two_subitem_numbers` assumes the labels transcribed from that item. It checks that 7, 9 and 11 are present while 8 and 10 are absent. The skipped numbers do not identify the content of any omitted field.

### 51. The common-portal notice distinguishes transaction recording from the underlying dealing rule

**Implementation scope check.** The CPCB notice says the portal will stop recording transactions with unregistered entities except for micro and small brand-owner and processor-related transactions, as applicable. Schedule II paragraph 6.3 separately states a registered-counterparty requirement for covered entities. The notice phrases its exceptions as limits on a portal recording change. [CPCB notice](https://www.ricago.com/assets/front/base/file/file_management/7180.pdf#page=1) · [Schedule II paragraph 6.3](https://moef.gov.in/uploads/pdf-uploads/pdf_68401a627be674.03844470.pdf#page=23)

**Lean** `the_plastic_portal_notice_excepted_recording_scenarios_are_distinct_from_the_dealing_rule` assumes the two described exceptions refer to recordability and the separate dealing rule is read as printed. It tests the declared recording change in three scenarios. The legality and recordability of an actual transaction require its full facts and applicable rules.

## Reproduce

Save the pinned PDFs under the names in the manifest and extract them into text sidecars marked with `--- PDF N ---` for each physical page. The manifest identifies the pages checked and the signed notices that require OCR. Run the scanner against the source directory and the committed checklist.

```sh
python vulnerabilities/tools/scan_plastic_packaging.py /path/to/documents \
  vulnerabilities/data/plastic-packaging /tmp/plastic-packaging-audit
```

The archive replay separately uses the pinned India corpus and Global Law detectors. Its flags are candidates. The cases in this report come from review of the Gazette, regulator records and the specified related instruments. [National replay directions](EXPANDED-AUDIT.md) · [Source anchors](data/plastic-packaging/checked-anchors.csv) · [PDF coverage](data/plastic-packaging/pdf-coverage.csv)
