# Waste-tyre, used-oil and non-ferrous scrap audit

Review cutoff 10 December 2026. This pass adds 50 source-verified findings and checks on the Hazardous and Other Wastes (Management and Transboundary Movement) Rules. It checks the principal 2016 instrument, the tyre and oil amendment chain, the 2024 draft and enacted 2025 non-ferrous chapter, related solid-waste changes, and dated public notices. [Lean module](lean/IndiaTyreUsedOilAndMetal.lean)

The review follows Global Law's pinned-source method to check amended addresses, duplicate numbering, cross-instrument references, commencement, deadlines and schedule inputs. Cases identify their source and distinguish the printed rule, draft proposal and published notice by name. Lean takes the transcribed source facts and stated examples as inputs. Individual compliance and live portal behavior require their own records. [Source manifest](data/tyre-used-oil-and-metal/sources.csv) · [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md)

## Waste-tyre Schedule IX

### 1. The tyre recycling-target definition points to certificate transactions

Schedule IX paragraph 1(h) points to paragraph 6 for the quantity of waste tyres to recycle. Paragraph 6 governs certificate transactions. Paragraph 4 contains the target tables. The intervening December 2022 and July 2023 amendments address import schedules. The March 2024 amendment adds provisions to paragraph 6 and the November amendment substitutes paragraph 11. [Definition and citation](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=10) · [Target table under paragraph 4](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=11) · [Transaction heading under paragraph 6](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=13) · [December import-schedule instruction](https://egazette.gov.in/WriteReadData/2022/241373.pdf#page=2) · [July import-schedule instruction](https://egazette.gov.in/WriteReadData/2023/247267.pdf#page=3) · [March changes to paragraph 6](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=4)

**Lean** `the_tyre_recycling_target_definition_points_to_transactions` assumes the printed citation and the two numbered headings, then verifies that the citation resolves to the transaction provision and differs from the target table address.

### 2. The tyre separate-registration instruction points back to its own paragraph

Paragraph 3(5) says to register separately when an entity falls in more than one category under paragraph 3. Paragraph 3(1) points to paragraph 2, where producers, recyclers and retreaders are listed. [Paragraphs 2 and 3](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=11) · [Separate registration wording](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=11)

**Lean** `the_tyre_separate_registration_reference_points_to_its_own_paragraph` assumes the locations of the printed self-reference and the listed categories, then checks the mismatch. It leaves an entity's actual activities to its registration record.

### 3. The tyre early-extinguishment reference leads to filing duties

Paragraph 5(3)(b) points to paragraph 7(2) for extinguishment before expiry. Paragraph 7(2) governs returns. Paragraph 6(3) expressly cancels an adjusted certificate. [Printed expiry reference](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=13) · [Cancellation upon adjustment](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=13) · [Return filing at paragraph 7(2)](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=14)

**Lean** `the_tyre_credit_expiry_reference_targets_return_filing` assumes both subsection pairs and the address of the return clause. It verifies that the printed pair points to filing and differs from the express cancellation pair.

### 4. The October CPCB notice gives an effective date earlier than the tyre Gazette

The October 2023 notice says the amended rules are effective from 1 April 2022. G.S.R. 593(E) says it commences on publication. The notification heading is 21 July and the electronic identifier records 22 July 2022. The first target still uses the financial year 2022–23. [CPCB notice date statement](https://eprtyres.cpcb.gov.in/rules/pdf/CPCBNoticetoProducersunderEPRRegimeforsubmissionofReturns.pdf#page=1) · [Electronic Gazette identifier](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=1) · [Gazette heading and commencement](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=9) · [First target year](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=11)

**Lean** `the_date_stated_in_the_cpcb_tyre_notice_precedes_both_gazette_markers` assumes the notice date statement and both Gazette date markers and checks their order. It leaves the legal treatment of events before publication and of the first financial-year target to the relevant provisions.

### 5. Adjustment can end a tyre certificate before its two-year expiry

Paragraph 5(3)(a) measures validity from the end of the financial year of generation. Paragraph 6(3) applies the purchased certificate to earlier liabilities first and extinguishes the adjusted credit. [End-of-financial-year expiry basis](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=13) · [Earlier liability and adjustment](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=13)

**Lean** `tyre_adjustment_can_end_a_certificate_before_its_financial_year_expiry` assumes a credit generated in FY 2024–25 and models normal financial-year ends. It computes 31 March 2027 as the two-year date and checks that an already adjusted credit is unavailable in the model.

### 6. The new-tyre and waste-tyre importer targets use different base years

The new-tyre table phases in 35%, 70% and 100% and uses the year two years earlier. A waste-tyre importer has the separate 100% obligation measured against the previous year. [New-tyre rates and base-year rule](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=11) · [Previous-year waste-tyre import obligation](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=12)

**Lean** `the_tyre_tables_use_different_base_years_for_new_and_waste_imports` assumes an illustrative base of 1,000 kg in each applicable year before any regulatory adjustments. It checks the three masses and the different base years for FY 2025–26.

### 7. The new-tyre provision uses a strict cut-off and a two-year delay

Schedule IX paragraph 4(1)(a)(v) gives units established after 1 April 2022 a start after two years, using the 100% target based on year Y−2. [Establishment cut-off and duration](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=11)

**Lean** `the_new_tyre_unit_clause_uses_a_strict_establishment_date_and_two_years` assumes the printed interpretation of “after” and establishment on the two dates in the model. It compares 1 and 2 April and checks the stated delay.

### 8. Retreading defers the tyre obligation and registered recycling is the clearance event

Paragraph 4(2) gives a one-year deferral on production of the retreading certificate. Its proviso gives end-of-life disposal through a registered recycler as the condition for extinguishment of the obligation. [One-year deferral](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=12) · [Registered-recycler clearance](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=12)

**Lean** `a_retreading_certificate_changes_timing_while_disposal_clears_the_liability` assumes a valid retreading certificate for the quantity and whether the specified disposal took place. It checks the year of deferral and the separate disposal condition.

### 9. The regulator's crumb-rubber example uses three conversion inputs

Paragraph 5(2) uses end-product quantity, a CPCB conversion factor and a weight. The CPCB guidance gives a worked example of ten tonnes of crumb rubber sold, a conversion factor of 1.333, and a weight of one. [Three-factor formula](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=13) · [CPCB worked example](https://eprtyres.cpcb.gov.in/assets/Guidance_Document_for_Generation_and_Transfer_of_EPR_Certificate_for_wastetyremanagement.pdf#page=10)

**Lean** `the_cpcb_crumb_rubber_example_gives_thirteen_thousand_three_hundred_thirty_kg` assumes those example inputs and uses kilograms for the arithmetic. It checks the guide's result of 13,330 kg. An actual certificate or a later change in the factor requires separate records.

### 10. The ordinary tyre return wording uses quarters while the 2026 notice supplies an April date

Paragraphs 7(2) and 8(2) refer to annual and quarterly returns using the end of the succeeding month after the referenced quarter. The 2026 CPCB notice describes 30 April as the starting date for the FY 2025–26 extension. [Producer and recycler return wording](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=14) · [Original date as stated in the 2026 notice](https://eprtyres.cpcb.gov.in/notices/Notice-Extension-of-timeline-for-filing-of-Annual-and-Quarterly-Returns-FY2025-26.pdf#page=1)

**Lean** `the_quarter_end_formula_and_the_2026_notice_use_different_calendar_inputs` assumes a quarter ending in June and the notice's April date. It verifies 31 July for the illustrative quarterly calculation and the distinct date stated in the notice. The clause alone leaves the annual period ill-specified.

### 11. Retreaders acquired a monthly information duty and separate return duties in March 2024

The insertion after paragraph 8 requires retreaders to submit information monthly and file annual and quarterly returns using the specified portal form. Earlier paragraph 4(2) already dealt with retreader registration for certificates. [Retreader registration for certificates](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=12) · [Inserted retreader duties](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=4)

**Lean** `the_inserted_retreader_paragraph_distinguishes_monthly_information_from_returns` assumes the printed insertion and the two reporting categories and checks both duties at the inserted address.

### 12. The Hindi and English tyre-return extension clauses list different roles

The English Schedule IX paragraph 9(6) names producers, recyclers and retreaders. The Hindi text at the corresponding insertion names producers, collection agents, recyclers and used-oil importers. The Hindi list matches the role wording in the earlier, separate used-oil extension provision in the same Gazette. [Hindi text for Schedule IX paragraph 9(6)](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=3) · [English text for Schedule IX paragraph 9(6)](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=5) · [Hindi text for the separate oil provision](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=2)

**Lean** `the_tyre_relaxation_clause_lists_different_roles_in_hindi_and_english` assumes a translation of the two printed role lists and compares their membership. Reliance by a specific entity depends on the controlling text and the applicable order.

### 13. The CPCB tyre notice announces broader relief than its attached Ministry order

The Ministry's 27 August 2026 order extends the FY 2025–26 annual returns of producers and recyclers to 30 September. The CPCB cover notice describes both annual and quarterly returns for all registered entities and cites paragraph 9(6). Both statements are in the same published file. [CPCB notice sent to all registrants](https://eprtyres.cpcb.gov.in/notices/Notice-Extension-of-timeline-for-filing-of-Annual-and-Quarterly-Returns-FY2025-26.pdf#page=1) · [Ministry order for annual returns and named roles](https://eprtyres.cpcb.gov.in/notices/Notice-Extension-of-timeline-for-filing-of-Annual-and-Quarterly-Returns-FY2025-26.pdf#page=2) · [Schedule IX registration includes retreaders](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=11)

**Lean** `the_board_tyre_notice_announces_a_wider_set_of_returns_than_its_ministry_attachment` assumes the two texts' express categories and checks the difference for quarterly returns and retreaders. It leaves the binding coverage of any particular filer to the operative orders and applicable records.

### 14. The tyre certificate purchase ceiling includes a margin omitted from the vehicle formula

The tyre limit adds 10% of current-year liability after allowing for current and prior liabilities. The environmental end-of-life vehicle certificate rule uses only current and remaining prior obligations. [Tyre certificate purchase ceiling](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=13) · [Vehicle certificate purchase ceiling](https://egazette.gov.in/WriteReadData/2025/259977.pdf#page=26)

**Lean** `the_tyre_and_elv_purchase_limits_use_different_margins` assumes current liability of 1,000 and outstanding earlier liability of 200 in the same mass unit. It computes ceilings of 1,300 and 1,200.

### 15. The tyre credit rules remove the ordinary product weight for waste-tyre importers

The Schedule assigns a 1.30 weight to reclaimed rubber in its ordinary table and applies one across imported waste-tyre categories. Paragraph 5(2)(iv) directs removal of the weighted uplift when the relevant credits are adjusted against importer obligations. CPCB guidance also distinguishes the stocks. [Ordinary reclaimed-rubber weight](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=12) · [Importer-adjustment rule](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=13) · [CPCB separate stock guidance](https://eprtyres.cpcb.gov.in/assets/Guidance_Document_for_Generation_and_Transfer_of_EPR_Certificate_for_wastetyremanagement.pdf#page=10)

**Lean** `the_tyre_importer_adjustment_normalizes_the_weightage` assumes 100 kg after the common conversion and the published example weight. It checks a weighted 130 kg example, a one-weight result of 100 kg, and the arithmetic of reversing the uplift.

## Used-oil Chapter VII and common provisions

### 16. The used-oil recycling definition names a rule where the target is a sub-rule

Rule 25(o) describes its target source as “rule (2) of rule 27”. Rule 27(2) is a sub-rule, as the producer duty in rule 31(b) confirms. The number identifies the intended target provision despite the wrong subdivision term. [Definition's subdivision wording](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=13) · [Producer duties identify the sub-rule](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=16)

**Lean** `the_used_oil_target_definition_misnames_the_subdivision_type` assumes the printed term and the term used in the operative cross-reference. It checks the difference in subdivision type and the common enclosing rule number.

### 17. Used-oil rule 37 repeats sub-rule (1) for two authorities

The English text uses (1) for the State or Union territory industry department and again for municipalities and local bodies. It labels the State pollution-control bodies (2). [First sub-rule (1)](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=17) · [Second (1) and subsequent (2)](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=17)

**Lean** `the_used_oil_rule_reuses_subrule_one_for_a_different_authority` assumes the three printed subsection labels and verifies the repeated label. Which duty applies can still be identified by its named actor.

### 18. The used-oil third-party proviso names only the producer

Rule 27(2) imposes its targets on producers and used-oil importers. The closing proviso retains responsibility entirely on the producer when third parties assist. Rule 32(b) independently assigns the target to importers and Part B gives their previous-year rate. [Joint base rule and narrower proviso](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=13) · [Separate importer obligation](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=16)

**Lean** `the_importer_is_in_the_oil_target_rule_but_outside_the_proviso_wording` assumes the actor lists and the separate importer duty, then verifies the narrower role named in the proviso. Rule 32 independently supplies the importer obligation.

### 19. The oil purchase ceiling names producers while quarterly purchasing also names importers

Rule 29(1) expressly states the ceiling for a producer, including a 10% margin. Rules 29(2) and 29(3) separately enumerate used-oil importers in proportional purchases and adjustments. [Producer ceiling wording](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=15) · [Quarterly purchasing roles](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=15)

**Lean** `the_oil_purchase_ceiling_and_quarterly_duty_name_different_roles` assumes the separately defined actors and illustrative current and prior liabilities of 1,000 and 200. It checks the difference in named roles and the producer ceiling of 1,300.

### 20. The used-oil registration list and bulk-generator handover provisions describe different roles

Rule 26(1) lists four registration categories and rule 26(4) uses a broad counterparty requirement. Rule 35(b) expressly requires a bulk generator to hand over used oil to specified registered recipients, while bulk generators as such are outside the rule 26(1) list. The specific handover duty is relevant when reading the general wording. [Registration roles and counterparty rule](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=13) · [General registered-counterparty wording](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=13) · [Bulk-generator handover](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=17)

**Lean** `the_used_oil_bulk_generator_handover_provision_covers_a_role_outside_the_register_list` assumes a bulk generator acting in that capacity only and the three named recipients. It checks their positions relative to the registration list. A generator may also act in a separately registrable capacity.

### 21. The used-oil bulk-generator definition uses more than 100 tonnes

The quantity threshold in rule 25(b) is more than 100 metric tonnes of used oil per annum. Rule 35 specifies collection-point and handover duties for the resulting category. [Strict quantity threshold](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=12) · [Bulk-generator duties](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=17)

**Lean** `the_oil_bulk_generator_threshold_requires_more_than_one_hundred_tonnes` assumes the ordinary quantity branch applies and compares an annual quantity of exactly 100 metric tonnes with 101.

### 22. The oil base-product rates reach 50% while the used-oil importer rate is 100%

Part A increases the rate for domestic base or lubrication oil producers from 5% to 50% of the specified earlier sales or imports. Part B gives used-oil importers a 100% obligation on imports of the previous year. [Part A ladder and Part B rate](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=14)

**Lean** `the_used_oil_domestic_target_ladder_differs_from_the_importer_rate` assumes 1,000 kg in each relevant base year with no operational-loss adjustment. It verifies the seven example targets from 50 to 500 kg and the importer's 1,000 kg example.

### 23. The late-established oil unit clock runs from the financial year end

For units established after 1 April 2024, Part A(viii) measures two years from the end of the financial year of establishment. In the tyre schedule the corresponding provision describes a two-year delay without the same express year-end language. [Oil establishment clock](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=14) · [Tyre establishment wording](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=11)

**Lean** `the_oil_new_unit_clock_uses_the_end_of_the_establishment_financial_year` assumes a unit established on 15 June 2024, a financial year ending 31 March 2025 and illustrative anniversary arithmetic. It compares 31 March 2027 with the date obtained from counting from establishment.

### 24. The oil credit table gives qualified energy recovery one quarter of the re-refining weight

Rule 28 distinguishes re-refined oil, weighted at one, and qualifying recovery for unsuitable oil, weighted at 0.25. The recovery route also depends on the CPCB maximum percentage. [Weights and regulatory cap](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=15)

**Lean** `the_used_oil_certificate_table_assigns_distinct_weights_to_the_two_outputs` assumes 150,000 kg after conversion and a qualifying operation within the separate cap. It checks the 150,000 kg and 37,500 kg weighted examples.

### 25. The used-oil role rules distinguish quarterly purchases from quarterly returns

Rules 31–34 give annual returns to producers, used-oil importers, collection agents and recyclers. The latter two rules also state quarterly returns. Rule 29(2) separately places a quarterly certificate purchase duty on producers and importers. [Quarterly purchases](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=15) · [Importer annual return](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=16) · [Collection agent and recycler quarterly returns](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=16) · [Recycler annual return](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=17)

**Lean** `the_oil_role_rules_distinguish_quarterly_purchases_from_quarterly_returns` assumes the duties as listed in those rules and verifies the role counts and the importer's placement. Other requirements and regulator forms require their own source.

### 26. The used-oil portal and BIS standards have separate commencement clocks

Rule 30(3) gives CPCB six months from commencement for its online portal. Rule 38 gives the Bureau of Indian Standards nine months from the same commencement for re-refined oil standards. [Portal clock](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=16) · [Standards clock](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=18)

**Lean** `the_used_oil_portal_and_bis_standards_have_different_outer_intervals` assumes the two stated calendar intervals and checks their different lengths. Actual launch and standards publication require dated records.

### 27. The Ministry's used-oil extension has a narrower role list than the enabling rule

Rule 30(5) permits a further period of up to nine months by Central Government order and names producers, collection agents, recyclers and used-oil importers. The 27 August 2026 memorandum extends FY 2025–26 annual returns for producers and recyclers from the ordinary 30 June date to 30 November. [Enabling power and full oil role list](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=4) · [Order limits its grant to producers and recyclers](https://files.indusdesk.com/moefcc/office-memorandums/2026/extension-of-timeline-for-filing-of-annual-returns-epr-for-used-oil.pdf#page=1) · [New November date](https://files.indusdesk.com/moefcc/office-memorandums/2026/extension-of-timeline-for-filing-of-annual-returns-epr-for-used-oil.pdf#page=1)

**Lean** `the_oil_memorandum_extends_annual_returns_for_two_named_roles` assumes the two named categories and the two dates and checks the extension and the order's role scope. Later orders require separate review.

### 28. The oil platform provision calls the existing sub-rule a sub-paragraph

The March insertion places the new regulation under rule 29(7) but describes the existing platform route as “sub-paragraphs (6)”. G.S.R. 677(E) placed it in rule 29(6). The same amendment separately uses paragraph numbering for Schedule IX. [Inserted provision's cross-reference](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=4) · [Existing oil rule 29(6)](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=15)

**Lean** `the_oil_platform_instruction_calls_the_existing_sub_rule_a_sub_paragraph` assumes the existing provision's type and the amended wording, then checks the difference. The numeric reference remains identifiable in rule 29.

### 29. The three exchange-price bands use separate compensation provisions

The tyre and used-oil amendments and the final non-ferrous rules use ceiling and floor amounts of 100% and 30% of their respective environmental compensation rates. The three references are Schedule IX paragraph 10, rule 39 and rule 60. [Used-oil compensation reference](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=4) · [Tyre compensation reference](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=4) · [Non-ferrous compensation reference](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=17)

**Lean** `the_three_market_bands_use_common_rates_and_separate_compensation_addresses` assumes the three addresses and an illustrative compensation benchmark of 200 in one currency unit. It checks the 60-to-200 band and the distinct addresses.

### 30. The November amendment replaces both earlier prosecution clauses

The original tyre paragraph 11 and oil rule 40 provided for prosecution and referred to environmental compensation separately. G.S.R. 698(E), which cites the Jan Vishwas reform, substitutes action-for-contravention clauses at both addresses and expressly references section 15 of the Environment (Protection) Act. [Former tyre prosecution](https://egazette.gov.in/WriteReadData/2022/237454.pdf#page=15) · [Former oil prosecution](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=18) · [New rule 40 and section 15](https://egazette.gov.in/WriteReadData/2024/258602.pdf#page=2) · [New Schedule IX paragraph 11 and section 15](https://egazette.gov.in/WriteReadData/2024/258602.pdf#page=3)

**Lean** `the_2024_penalty_instrument_replaces_both_former_prosecution_clauses` assumes the former addresses, the two substitution instructions and the statute section they name. It verifies the two substitutions and the section reference. Dates, enforcement and other legal grounds require their own records.

### 31. The March 2024 instrument delays two oil instructions to the chapter's April start

G.S.R. 177(E) makes its ordinary changes effective on publication. It expressly delays instructions 6 and 7, amending used-oil rules 29 and 30, to 1 April 2024. The September 2023 instrument had set the same date for commencement of the chapter. [Electronic Gazette marker](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=1) · [Two exceptions to publication commencement](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=3) · [Amended oil rule addresses](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=4) · [Commencement of the used-oil chapter](https://egazette.gov.in/WriteReadData/2023/248814.pdf#page=12)

**Lean** `the_march_amendment_delays_its_two_used_oil_changes_to_the_chapter_start` assumes the electronic Gazette date marker, the two printed exceptions and the chapter's start date. It verifies the date order and the exception list.

## Non-ferrous scrap Chapter VIII

### 32. The non-ferrous recycled-content rule and schedule use different denominators

Rule 51(3) directs assessment in respect of the total weight of the new product. The Schedule XIII footnote applies its percentage to the quantity of non-ferrous metal used to manufacture that product. Those amounts can differ for a mixed-material product. [Total product weight in rule 51(3)](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=17) · [Non-ferrous metal quantity in the footnote](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=23)

**Lean** `the_total_product_and_metal_content_bases_can_produce_different_minima` assumes an in-scope product weighing 1,000 kg, including 600 kg of the relevant metal, and the first 5% rate. It verifies 50 kg under the literal rule basis and 30 kg under the schedule basis. These are the numerical results of the two textual readings.

### 33. The non-ferrous return-relaxation provision leaves out the manufacturer role

Rule 51(4) sets a 31 October half-yearly return and a 30 June annual return for manufacturers. Rule 50(4) names producers, collection agents, refurbishers and recyclers for relaxation of returns. Rule 45(1) defines manufacturers as a separate registration capacity. [Distinct registration capacities](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=15) · [Roles named in rule 50(4)](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=17) · [Manufacturer return dates](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=17)

**Lean** `the_metal_relaxation_list_does_not_name_the_manufacturer_role` assumes a manufacturer acting solely in that capacity, the four named roles and the two filing dates. It checks the gap in the relaxation list. An entity that is also a producer requires a duty-by-duty reading.

### 34. The motor entry for refurbishment drops the automotive-grade qualifier

Schedule X qualifies its entry for motors, pumps and alternators to exclude automobile grade. Schedule XII lists those items for refurbishment without the qualifier. The definitions and rules link to the separate lists. [Recycling product list and grade qualifier](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=22) · [Refurbishment list's corresponding entry](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=23)

**Lean** `the_two_metal_product_lists_use_different_motor_grade_wording` assumes the wording of the two entries and checks the qualifier's presence in one. Eligibility of particular equipment requires its product classification and the applicable construction.

### 35. The final metal chapter commences a year after the draft's proposed date

G.S.R. 499(E) proposed commencement on 1 April 2025. G.S.R. 438(E) was issued in July 2025 and sets commencement on 1 April 2026. [Draft start](https://egazette.gov.in/WriteReadData/2024/256481.pdf#page=18) · [Enacted start](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=13)

**Lean** `the_first_metal_commencement_date_moved_by_one_year_after_consultation` assumes the proposed and enacted start dates and checks the year difference.

### 36. The metal producer target ramps to 75% and the used-importer rate is 100%

Schedule XI sets seven first-period rates based on the quantity of products in the life-adjusted year. Its separate used-device, product or scrap importer clause uses 100% of the previous year's imports. [First and continuing producer rates](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=22) · [Prior-year import rate](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=22)

**Lean** `the_metal_producer_ramp_and_used_import_rate_differ_for_the_same_mass` assumes an illustrative base quantity of 1,000 kg in each applicable year. It verifies the producer series from 100 kg to 750 kg and the distinct 1,000 kg importer example.

### 37. The metal producer baseline depends on the CPCB's product-life determination

Schedule XI calculates ordinary producer targets using Y−X and calls for CPCB to specify average product life X. Identical current target years can point to different historical data for different products. [Product-life formula](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=22) · [CPCB assigns average lives](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=22)

**Lean** `the_metal_baseline_changes_with_the_prescribed_product_life` assumes two illustrative lives of six and ten years. It calculates 2020 and 2016 as the respective base start years for FY 2026–27. The product-specific life is a separate input.

### 38. The final metal certificate purchase cadence changed from quarterly to half-yearly

Draft rule 48(2) proposed proportional certificate purchases every quarter. Enacted rule 49(2) specifies half-yearly purchases, and rule 50(1) also reflects half-yearly filing. [Draft quarterly purchases](https://egazette.gov.in/WriteReadData/2024/256481.pdf#page=22) · [Final half-yearly purchases](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=16) · [Final half-yearly and annual returns](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=17)

**Lean** `the_enacted_metal_purchase_interval_is_longer_than_the_drafts` assumes a conventional twelve-month financial year and the two printed intervals. It verifies the difference between four draft and two enacted windows.

### 39. Three quarters of the deferred metal refurbishment mass is added back

Rule 48(2) defers the relevant target through the extended life of the refurbished product. Rule 48(3) specifies a 75% add-back. The draft also had a 75% rule, while the tyre regime uses a one-year deferral and its own disposal condition. [Final amount added back](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=16) · [Draft had the same rate](https://egazette.gov.in/WriteReadData/2024/256481.pdf#page=22)

**Lean** `the_metal_refurbishment_rule_returns_three_quarters_of_the_deferred_mass` assumes a valid certificate deferring 1,000 kg and expiry of the corresponding extended life. It verifies a 750 kg add-back and the 250 kg arithmetic difference.

### 40. The metal content exemption has grounds and a separate CPCB decision

Rule 51(3) allows CPCB to grant a case-specific exemption for statutory or technical reasons. The notes describe a prohibition under other law and unsuitability for the intended use. [Grant and two possible grounds](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=17) · [Definitions of the two grounds](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=17)

**Lean** `the_metal_content_exemption_requires_a_qualifying_basis_and_a_grant` assumes whether either stated basis exists and whether CPCB granted relief. It checks both bases and the distinct grant condition.

### 41. The metal portal and standards deadlines both fall in the first filing year

Rule 50(3) allows six months from commencement for the portal and rule 59 gives BIS six months for standards. Rule 51(4) gives a 31 October half-yearly report date. The rules commence on 1 April 2026. [April commencement](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=13) · [Portal and first half-yearly return](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=17) · [BIS standards interval](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=20)

**Lean** `the_metal_portal_and_standards_intervals_coincide_before_the_october_filing_date` assumes whole-month arithmetic from 1 April and no extension for the example. The proof compares the illustrative six-month point of 1 October with the 31 October filing date. Actual availability requires dated records.

### 42. The metal content table ends at FY 2031–32 while the recycling table expressly continues

Schedule XIII supplies four explicit periods for recycled content and ends at FY 2031–32. Schedule XI gives a 75% recycling rate from FY 2032–33 onwards. Rule 51(3) continues to direct a manufacturer to Schedule XIII. [Continuing recycling row](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=22) · [Four-period content header](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=23) · [No onwards label in Schedule XIII](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=23)

**Lean** `the_metal_content_table_stops_at_an_explicit_year_while_the_recycling_table_continues` assumes the headings as published and checks the last explicit content year and the difference in continuation language. Rates for later years require their own source.

### 43. The last printed recycled-content column has three distinct metal rates

The FY 2031–32 column gives aluminium 10%, copper 20% and zinc 25%. The figures are printed separately even though all three began at 5% in FY 2028–29. [Three printed rates by metal](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=23)

**Lean** `the_last_printed_metal_content_column_assigns_three_different_rates` assumes 1,000 kg as the chosen denominator in each row. It checks the arithmetic for 100, 200 and 250 kg while leaving the denominator discrepancy in case 32 open.

### 44. The ordinary bulk-metal threshold differs from the registration capacities

Rule 44(a) uses at least 1,000 tonnes of listed products and separately includes e-retailers. Rule 45(1) lists five registration capacities and rule 56 supplies bulk-consumer collection duties. [At-least threshold and e-retailer wording](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=13) · [The five capacities](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=15) · [Bulk-consumer collection duties](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=18)

**Lean** `the_metal_bulk_threshold_and_the_five_registration_capacities_are_distinct` assumes a non-e-retailer assessed only by the quantity threshold. It checks 999 and 1,000 tonnes and counts the five registration categories a business could fall under.

### 45. The metal compensation refund cut-off names only one of the roles in its opening

Rule 60(5) opens with five actor types that may receive partial repayment on later compliance. Its last clause expressly names the producer when stating that compensation will not be returned after three years. [Opening scope](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=20) · [After-three-years clause](https://egazette.gov.in/WriteReadData/2025/264308.pdf#page=20)

**Lean** `the_metal_refund_cutoff_names_one_of_the_roles_in_its_opening` assumes the enumerated opening roles and the role in the final clause. It checks the difference without implying a right to a late refund for any other role.

## Hazardous-waste rule and schedule follow-through

### 46. The hazardous-waste deposition definition still names the superseded solid-waste rules

The March 2024 definition in rule 3(22A) expressly names the Solid Waste Management Rules, 2016. Rule 6(1B) then uses that definition to require State board authorisation. The 2026 solid-waste rules replace the 2016 instrument with a savings clause and retain a deposition-centre function for certain streams, including special care waste. [Definition and separate authorisation duty](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=3) · [Replacement and savings wording](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=79) · [Deposition-centre function in the 2026 rules](https://swm.cpcb.gov.in/images/solid-waste-management-rules-2026.pdf#page=88)

**Lean** `the_hazardous_deposition_definition_still_names_the_superseded_solid_waste_rules` assumes the two instrument years and that the newer text retains the function. It verifies the difference between the named older instrument and the successor. Continuity for a particular authorisation requires the applicable law and authorisation record.

### 47. The July 2026 amendment deletes the specific brine-sludge listing

G.S.R. 636(E) omits entry 16.3 for brine sludge against caustic soda and chlorine production in Schedule I. That deletion is the sole substantive instruction. The classification of an actual stream may depend on other entries and criteria. [Original brine-sludge entry](https://cpcb.gov.in/backend/storage/medias/HWM_Rules_2016.pdf#page=64) · [Named Schedule I deletion](https://egazette.gov.in/WriteReadData/2026/274613.pdf#page=2) · [Scope excludes a Schedule II instruction](https://egazette.gov.in/WriteReadData/2026/274613.pdf#page=2)

**Lean** `the_2026_gazette_deletes_the_named_brine_entry_only_at_its_schedule_address` assumes the original location and the scope of the deletion instruction. It verifies that the specified deletion hits Schedule I entry 16.3 and does not address Schedule II.

### 48. The March storage provision distinguishes two small-generator bands

Principal rule 8(1) gives a 90-day ordinary period and permits State board extensions in listed cases. The March substitution distinguishes small generators below five tonnes per year, up to 365 days of annual capacity, from those within the stated five-to-ten-tonne group, up to 180 days. [Ordinary 90-day period](https://cpcb.gov.in/backend/storage/medias/HWM_Rules_2016.pdf#page=58) · [Two small-generator bands](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=4)

**Lean** `the_small_generator_storage_extensions_are_distinct_from_the_ordinary_period` assumes eligible small generators with annual quantities of four and six tonnes and checks the stated limits alongside the ordinary period. The example assumes the State board separately exercises its extension power.

### 49. Form 2 adds a timing condition for routine hazardous waste

The March insertion distinguishes waste generated by unforeseen events from routine waste generated within the consented manufacturing process. Routine waste must be added to the authorisation within one month of identification. The proviso excludes production beyond consented capacity from that timing text. [Form 2 special condition](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=5) · [Routine waste and consented capacity](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=5)

**Lean** `form_two_distinguishes_routine_updates_from_sporadic_waste` assumes the type of generation and whether production is within consented capacity. It checks the scope and one-month interval of the stated update route.

### 50. The polysiloxane amendment uses two different schedule instructions

March 2024 inserts pre-consumer or post-industrial polysiloxanes into Schedule III Part B under B3011 and removes the polysiloxane word from the corresponding Schedule VI entry. The qualifier and entry addresses matter before deciding which other import conditions apply. [Qualified addition and separate omission](https://cpcb.gov.in/backend/storage/medias/DWOtLi2YHAHZfuijAgY7VHMdrzPZhLd2vlwCTs3K.pdf#page=4)

**Lean** `the_polysiloxane_change_has_distinct_schedule_addresses_and_named_input_classes` assumes the two addresses and the two listed material classes. It checks the destination difference and that the named input classes include the post-industrial category while omitting post-consumer.

## Reproduce

Save the manifest PDFs under their listed names. Prepare same-stem text sidecars using `--- PDF N ---` markers and retain each original page position. The manifest identifies the two signed return notices whose selected pages use Vision OCR. The manual observations record the separate readings from page images. [Visual observations](data/tyre-used-oil-and-metal/manual-evidence.csv)

```sh
python vulnerabilities/tools/scan_tyre_used_oil_and_metal.py /path/to/documents \
  vulnerabilities/data/tyre-used-oil-and-metal /tmp/tyre-used-oil-and-metal-audit
```

The replay records indexed rules, source anchors, selected-page coverage and 29 printed rates across four target tables. The nationwide replay is a separate candidate screen over the pinned India corpus. [Target rates](data/tyre-used-oil-and-metal/target-rates.csv) · [National replay directions](EXPANDED-AUDIT.md)
