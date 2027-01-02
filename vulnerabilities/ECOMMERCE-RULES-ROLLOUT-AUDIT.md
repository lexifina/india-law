# E-commerce rules and product disclosure rollout

This audit records twenty-one findings as of 9 December 2026. It compares the original e-commerce rules, their 2020 correction and 2021 amendment, the September 2026 Gazette, packaged-commodity and food-labelling rules, and official implementation guidance. The September e-commerce amendment specifies 1 January 2027 as its commencement date. [2020 rules](https://consumeraffairs.gov.in/public/upload/files/E%20commerce%20rules_1732703966.pdf) · [2026 amendment](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=5) · [Lean proofs](lean/IndiaEcommerceRulesRollout.lean)

## Authority, officers and complaint handling

### 1. The original English notification cites the enabling clause under the wrong subsection

The original English Gazette for the 2020 rules cites section 101(1)(zg) of the Consumer Protection Act. Subsection (1) gives the general rulemaking power. The specific e-commerce clause (zg) is in subsection (2). The 2021 and 2026 amending notifications use subsection (2). The citation in the English preamble differs from the statutory address of the specific power. [Original preamble](https://consumeraffairs.gov.in/public/upload/files/E%20commerce%20rules_1732703966.pdf#page=7) · [Section 101](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=37) · [2021 amendment](https://egazette.gov.in/WriteReadData/2021/227003.pdf#page=2) · [2026 amendment](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=5)

**Lean.** `the_original_english_preamble_names_the_wrong_enabling_subsection` compares the printed and statutory subsection numbers. It assumes the original English Gazette and leaves the effect of the general rulemaking power open.

### 2. The original corporate-status and nodal-appointment clauses share the same label

English rule 4(1) as published labels both the corporate-status clause and the separate nodal-person appointment clause (a). The August 2020 corrigendum corrects six other labels. The May 2021 Gazette replaces rule 4(1) with a single provision. The duplicate identifier occurs in the earlier English text. [Original rule 4(1)](https://consumeraffairs.gov.in/public/upload/files/E%20commerce%20rules_1732703966.pdf#page=8) · [August corrigendum](https://egazette.gov.in/WriteReadData/2020/220863.pdf) · [2021 replacement](https://egazette.gov.in/WriteReadData/2021/227003.pdf#page=2)

**Lean.** `the_original_corporate_and_nodal_officer_requirements_share_one_label` checks the two labels. It assumes the original edition and leaves the interpretation of a historical reference to that label open.

### 3. The Hindi branch description still differs from the FEMA provision it cites

FEMA section 2(v)(iii) describes an office, branch or agency in India under the ownership or control of a person resident outside India. Clause (iv) describes one outside India under the ownership or control of a person resident in India. The 2020 English e-commerce rule described the latter and cited clause (iii). The 2021 English replacement corrected the citation to clause (iv). Its Hindi text also cites clause (iv) but describes the branch in India owned or controlled by someone outside India. The 2026 amendment leaves rule 4(1) as published in 2021. [FEMA section 2(v)](https://thc.nic.in/Central%20Governmental%20Acts/Foreign%20Exchange%20Management%20Act%2C%201999.pdf#page=8) · [2020 English text](https://consumeraffairs.gov.in/public/upload/files/E%20commerce%20rules_1732703966.pdf#page=8) · [2021 Hindi text](https://egazette.gov.in/WriteReadData/2021/227003.pdf#page=1) · [2021 English text](https://egazette.gov.in/WriteReadData/2021/227003.pdf#page=2)

**Lean.** `the_replacement_hindi_branch_description_does_not_match_its_fema_reference` compares the class described in each English edition and the revised Hindi wording with the two FEMA clauses. It isolates the branch limb and leaves the other corporate categories and the authority's interpretation open.

### 4. The ranking definition includes services while the disclosure clause names goods and sellers

The September amendment defines ranking by reference to sellers and to goods or services. Its replacement rule 5(3)(f) expressly requires an explanation of the main parameters for ranking goods or sellers. A marketplace can rank several services offered by the same seller without ranking the sellers themselves. That case is within the definition and lacks an express reference in the disclosure clause. [Ranking definition](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=5) · [Disclosure rule](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=6)

**Lean.** `the_ranking_definition_covers_services_which_the_disclosure_clause_does_not_name` checks the printed lists. It assumes a ranking of services as such and leaves any reading of the seller reference that covers those rankings open.

### 5. The new complaint-copy duty gives no separate delivery deadline

New rule 4(5) requires acknowledgement within 48 hours, a copy of the complaint as recorded by the grievance officer, and redress within one month of receipt. The copy requirement appears between the two timed duties and names no deadline of its own. A platform can acknowledge within 48 hours while sending the recorded copy later. [Rule 4(5)](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=5) · [Department explanation](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2308759&lang=1&reg=48)

**Lean.** `the_complaint_copy_may_fall_between_the_two_express_grievance_deadlines` places acknowledgement at hour 24 and the copy at hour 72. It assumes elapsed hours from receipt and an ordinary calendar month. The example leaves the interpretation of the copy deadline open.

### 6. The voluntary convergence description omits the incoming e-commerce duty

The National Consumer Helpline describes participation in its convergence programme as voluntary. Existing rule 4(7) calls for best efforts. The replacement rule requires every covered e-commerce entity to become a partner from 1 January 2027. The portal describes onboarding generally, and voluntary participation can continue for companies outside the amended duty. The distinction matters when an e-commerce entity consults the page for the new regime. [NCH programme](https://www.consumerhelpline.gov.in/public/index.php/convergenceprogram) · [Existing duty](https://consumeraffairs.gov.in/public/upload/files/E%20commerce%20rules_1732703966.pdf#page=9) · [Replacement and commencement](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=5)

**Lean.** `the_portals_voluntary_description_differs_from_the_future_convergence_duty` checks the date order and the two published descriptions. It assumes the platform is covered by the amendment and considers how the sampled wording reads after commencement.

## Offers, invoices and disclosures

### 7. The prior-price wording leaves the calculation window implicit

Rule 4(13) defines the prior price using the lowest price thirty days before the announcement. The Department's release expressly describes the lowest price offered during the preceding 30 days. A price recorded exactly 30 days before the announcement can differ from the minimum over the full period. The release supplies the window reading. [Rule 4(13)](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=6) · [Department explanation](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2308759&lang=1&reg=48)

**Lean.** `the_thirtieth_day_price_and_the_thirty_day_minimum_can_differ` uses ₹120 on day 30 and a lower ₹80 price on day 12. It assumes these are the relevant offers and compares the two calculations.

### 8. The prior-price rule gives no fallback where there is no earlier offer

Rule 4(13) requires a prior price when a platform or seller announces a reduction. The definition and Department release use earlier prices. Where a newly introduced item has no relevant offer in the 30-day window, there is no observed price from which to calculate the minimum. The rule leaves that case without an express fallback or an express older window. [Prior-price rule](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=6) · [Department explanation](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2308759&lang=1&reg=48)

**Lean.** `a_first_offer_has_no_price_in_the_preceding_window` calculates the minimum for an empty offer history. It assumes there really was no relevant earlier offer and leaves whether the announcement qualifies as a reduction open.

### 9. The rule leaves the source of the price history open on a marketplace

Rule 4(13) applies to announcements by either the e-commerce entity or the seller. Its definition identifies a price of the good or service. It gives no express instruction for the case where multiple sellers offered the same item at different prices. The historical minimum for the announcing seller and the marketplace-wide minimum can differ. [Rule 4(13)](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=6)

**Lean.** `the_announcing_sellers_minimum_can_differ_from_the_platform_minimum` checks a ₹100 minimum for one seller and an ₹80 minimum when another seller's offer is included. It assumes the listings concern the same good and leaves the applicable comparator open.

### 10. The consent exception follows the second of two marketplace data-use clauses

New rule 5(6)(a) concerns information used to sell goods bearing the marketplace's own brand or name. Clause (b) concerns promotion of sellers as associated with the marketplace and ends with the express-consent exception. The Department's summary describes the specified data uses together as subject to consent. The placement in the Gazette leaves room to read the exception as applying only to clause (b). [Rule 5(6)](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=6) · [Department explanation](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2308759&lang=1&reg=48)

**Lean.** `the_scope_of_the_consent_exception_changes_the_common_brand_result` holds affirmative consent constant and varies whether it qualifies both clauses. It models only the exception's scope and leaves broader consumer and data obligations open.

### 11. The invoice prominence rule names the entity's invoice while a separate seller can issue the tax invoice

Rule 4(14) requires an e-commerce entity to display the seller's name in its invoice at the same font size as its own name. In an ordinary marketplace sale, the supplier can be a separate seller who issues the tax invoice. GST rule 46(a) requires the supplier's details. Where only the seller issues the sale invoice, rule 4(14) gives no express instruction for applying the font comparison to that invoice. [Rule 4(14)](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=6) · [GST invoicing rule](https://cbic-gst.gov.in/pdf/amended-01012022-CGST-Rules-2017-Part-A.pdf#page=56)

**Lean.** `the_seller_invoice_can_have_a_different_issuer_from_the_equal_font_rule` compares the issuer in the assumed transaction with the issuer named in the e-commerce rule. It leaves orders for which the marketplace is itself the supplier, and any wider reading of the invoice requirement, open.

## Dark patterns and public certificates

### 12. The Department describes the advisory's encouraged declarations as mandatory submissions

The June 2025 advisory asks platforms to conduct self-audits within three months and encourages a self-declaration based on the audit. The Department's achievements page describes that advisory as mandating submission of self-declarations. The November release describes the declarations received as voluntary. The 2026 amendment separately requires prominent display of a certificate under its yearly audit rule. [Signed advisory, paragraph 5](https://consumeraffairs.gov.in/public/upload/admin/cmsfiles/whatsnews/CCPA_Advisory_in_terms_of_Consumer_Protection_Act%2C_2019_on_Self-Audit_by_E-Commerce_Platforms_for_detecting_the_Dark_Patterns_on_their_platforms_to_create_a_fair%2C_ethical%2C_and_consumer-centric_digital_ecosystem_dated_05.06.2025_whatsnews.pdf#page=2) · [Department achievements](https://consumeraffairs.gov.in/pages/achievements) · [November release](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2191948&lang=2&reg=3) · [New rule](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=6)

**Lean.** `the_department_summary_treats_an_encouraged_declaration_as_required` checks the two descriptions of the 2025 submission. It assumes the signed advisory and leaves the binding effect of later instruments open.

### 13. The yearly audit rule gives no period-end or first certificate date

Rule 4(15) requires a yearly self-audit and prominent display of a certificate. It gives no date for a first audit or a year-end that applies to an entity joining the market after commencement. A calendar-year rule and an operating-year rule would give different first deadlines to a business that starts in September. [Rule 4(15)](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=6) · [Department explanation](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2308759&lang=1&reg=48)

**Lean.** `the_first_audit_date_can_depend_on_the_unstated_annual_cycle` compares the end of 2027 with September 2028 for an example platform starting in September 2027. It assumes the stated alternative cycles and leaves the Authority's first audit timetable open.

## Packaged goods and import declarations

### 14. The April filter replacement starts a year after the February obligation's commencement

G.S.R. 128(E) inserts the searchable and sortable country-of-origin filter in rule 6(10A) from 1 July 2026. G.S.R. 312(E), published in April, substitutes the subrule and expressly commences on 1 July 2027. Its own replacement wording uses that same 2027 date. The April instrument gives no express suspension of the February duty between the two commencement dates. The later May and September amendments reviewed here address other packaging provisions. [February Gazette](https://egazette.gov.in/WriteReadData/2026/270123.pdf#page=2) · [April Gazette](https://egazette.gov.in/WriteReadData/2026/272105.pdf#page=2) · [May amendment](https://consumeraffairs.gov.in/public/upload/files/PCR_3rd_29May2026_1780375945.pdf#page=3) · [September amendment](https://consumeraffairs.gov.in/public/upload/files/PCR_4th_Amendment_Red_Green_dot_1790049731.pdf#page=2) · [Earlier analysis of the commencement interval](https://indusdesk.com/legal-metrology/insights/new-e-commerce-country-of-origin-filter-rule-from-july-1-2027/)

**Lean.** `the_original_filter_rule_begins_before_its_future_dated_replacement` puts 9 December 2026 after the original commencement and before the replacement. It proves the ordering of the two published dates. It leaves the construction of the two instruments and any separate direction on enforcement open.

### 15. The Department's July 2027 origin summary omits the existing and separate listing duties

The May Legal Metrology overview describes the introduction of country-of-origin disclosure on e-commerce platforms as effective from 1 July 2027. Rule 6(5)(d) of the original e-commerce rules already requires marketplace sellers to provide country-of-origin information. From January 2027 the September amendment separately requires the e-commerce entity to mention the full origin name for imported goods. The later replacement of the packaging rule concerns a searchable and sortable filter. [May overview](https://www.pib.gov.in/PressNoteDetails.aspx?ModuleId=3&NoteId=158657&lang=2&reg=3) · [Original seller duty](https://consumeraffairs.gov.in/public/upload/files/E%20commerce%20rules_1732703966.pdf#page=10) · [Platform duty from January](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=5) · [Filter replacement](https://egazette.gov.in/WriteReadData/2026/272105.pdf#page=2)

**Lean.** `the_sellers_origin_statement_and_the_later_filter_have_different_start_dates` places the original seller obligation before the May overview and the new platform obligation before the filter replacement. It checks the chronology of the separately stated duties.

### 16. The online origin rule refers to packaging rules that name other country alternatives

The packaging declaration under rule 6(1)(aa) expressly names the country of origin, manufacture or assembly for imported products. New e-commerce rule 4(6)(b) directs the platform to give the full name of the country of origin as provided under the packaging rules. A declaration of assembly alone is one of the listed packaging alternatives. The e-commerce clause expressly names origin. A package and its listing can therefore raise different questions about which country fact has been supplied. [Packaging alternatives](https://consumeraffairs.gov.in/public/upload/files/8%28xii%29_0_1732871346.pdf#page=10) · [E-commerce listing duty](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=5)

**Lean.** `the_online_origin_duty_and_packaging_alternatives_name_different_facts` checks the assembly alternative against both lists. It assumes that assembly and origin differ for the product and leaves how the cross-reference imports the alternatives open.

### 17. The annual packaged-goods update describes prior-year quantities in future terms

The May amendment to rule 27(3) introduces an annual update and describes the number of products to be manufactured, packed or imported during the previous year. A target recorded when the year began and the count after it closed can differ. The annual return's words combine a prospective description with a completed reporting period. [May registration amendment](https://consumeraffairs.gov.in/public/upload/files/PCR_3rd_29May2026_1780375945.pdf#page=3)

**Lean.** `projected_and_actual_prior_year_pack_counts_can_differ` compares a plan of 120 packs with an actual count of 100 for the same year. It assumes those two facts and leaves which figure the online form asks filers to enter open.

### 18. The October labelling guidance names sites outside the May explanation's wording

The May amendment's added explanation to rule 4 expressly allows mandatory declarations at bonded warehouses of Tier 2 and Tier 3 Authorised Economic Operators. The October letter describes labelling at approved importer premises where allowed by customs instructions. It also describes Customs or importer bonded warehouses for other importers and refers to permission under rule 4. The added explanation names the certified operator's bonded warehouse. The letter thus identifies locations beyond those expressly described in that explanation. [May explanation](https://consumeraffairs.gov.in/public/upload/files/PCR_3rd_29May2026_1780375945.pdf#page=3) · [October guidance](https://consumeraffairs.gov.in/public/upload/admin/cmsfiles/whatsnews/LM_Advisory_2026-10-09_11-13-54.pdf#page=1)

**Lean.** `the_october_advisory_names_sites_the_added_explanation_does_not_expressly_name` checks an approved importer premises and a Customs bonded warehouse outside the certified class against the location expressly named. It assumes the letter's other customs conditions are met and leaves independent customs authority open.

## Online food labelling

### 19. The December food-label compendium dates the base regulations to July 2027

The December 2026 FSSAI compilation places a July 2027 commencement and 365-day transition in regulation 1(3) of the 2020 base regulations. The original Gazette commenced the regulations on publication with a transition for compliance. The earlier compilation records the later compliance extension to July 2022. The January 2026 direction describes the July and 365-day framework for labelling amendments. The March 2026 final amendment separately starts in July 2027, and the November milk-logo amendment specifies July 2028. The new compilation presents an amendment timetable as the base regulations' commencement. [Original Gazette](https://egazette.gov.in/WriteReadData/2020/223635.pdf#page=28) · [Earlier compilation](https://stg-old.fssai.gov.in/upload/uploadfiles/files/Comp_Labelling%20Display_Version%20VIII_09_09_2025.pdf#page=1) · [January direction](https://fssai.gov.in/upload/advisories/2026/01/695cc8cc988f2order%20on%20Decision%20taken%20in%2048th%20Food%20Authority%20meeting.pdf#page=1) · [December compilation](https://www.fssai.gov.in/docs/food-law/regulations/Comp_Labelling_Display_Version_IX_04_12_2026.pdf#page=1)

**Lean.** `the_revised_food_compendium_dates_the_base_regulations_after_existing_compliance` places the compilation date between the earlier compliance date and the printed 2027 base commencement. It checks the dates supplied by the sources and leaves later amendment-specific obligations to their own instruments.

### 20. The e-commerce summary lists food dates without the before-sale exception

The Department's September summary lists best-before and use-by dates among the information marketplaces must provide for consumer decisions. The new marketplace, seller and inventory rules each make the food date requirement subject to Food Safety and Standards law. Food labelling regulation 4(2) expressly excepts those dates from the mandatory information supplied before an e-commerce sale. The summary omits that qualification. [September summary](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2308759&lang=1&reg=48) · [Marketplace rule](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=6) · [Seller and inventory rules](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=7) · [Food labelling regulation 4(2)](https://www.fssai.gov.in/docs/food-law/regulations/Comp_Labelling_Display_Version_IX_04_12_2026.pdf#page=4)

**Lean.** `the_ecommerce_summary_lists_food_dates_covered_by_the_before_sale_exception` checks that both date fields named in the summary appear in the food rule's exceptions. It assumes an online food sale before purchase and leaves physical package labelling and delivery obligations open.

## Seller identifiers

### 21. The public seller-identification rule names business examples without limiting the general phrase to them

Rule 6(5) concerns information sellers provide to a marketplace for display. New clause (j) asks for a Central Government-issued identification number and gives GST and small-enterprise registration numbers as examples. It gives no express business-identifier qualification. If a marketplace reads that general phrase to include a seller's Aadhaar number, section 29(4) of the Aadhaar Act still restricts public display to purposes specified by regulation. The two provisions need to be read together. [Display provision](https://consumeraffairs.gov.in/public/upload/files/E%20commerce%20rules_1732703966.pdf#page=10) · [New clause (j)](https://egazette.gov.in/WriteReadData/2026/276125.pdf#page=7) · [Aadhaar Act section 29](https://uidai.gov.in/images/Aadhaar_Act_2016_English.pdf#page=16)

**Lean.** `a_broad_seller_identifier_reading_reaches_numbers_subject_to_a_publication_restriction` tests the reading that includes Aadhaar and assumes no prescribed purpose for public display applies. It compares the scope of the hypothetical reading with the restriction. It leaves the meaning of the e-commerce clause open.

## Coverage and replay

The [source manifest](data/ecommerce-rules-rollout/sources.csv) records 23 PDFs and eight government web pages. The [PDF inventory](data/ecommerce-rules-rollout/pdf-coverage.csv) covers 81 selected pages, including the September amendment in both published languages. The [numbered inventory](data/ecommerce-rules-rollout/numbered-units.csv) locates 39 original rules, amending clauses and guideline entries, covering all eight original e-commerce rules, seven dark-pattern guideline clauses and 13 annexure headings. The [wording replay](data/ecommerce-rules-rollout/checked-anchors.csv) checks 55 source locations. The [manual evidence record](data/ecommerce-rules-rollout/manual-evidence.csv) gives seven observations from rendered pages or public sources read online, including the December FSSAI compilation and its January direction.

The [pinned corpus screen](data/ecommerce-rules-rollout/corpus-coverage.csv) checked 96,813 Act sections, regulator records and Gazette texts and identified [73 documents with subject references](data/ecommerce-rules-rollout/corpus-mentions.csv). The screen supplements the [earlier nationwide detector run](EXPANDED-AUDIT.md#coverage-and-detector-results). The findings concern the instruments and guidance listed above.

Use the [expanded audit instructions](EXPANDED-AUDIT.md#reproduce) to extract the pinned corpus. Save each public source under its manifest filename. Digests identify the versions used. Read the pages in `manual-evidence.csv` for the visual and online checks. On macOS, extract selectable text and replay the five generated CSVs as follows.

```sh
swiftc vulnerabilities/tools/extract_paginated_pdf_text.swift -o extract-ecommerce-pdfs
./extract-ecommerce-pdfs ecommerce-sources/*.pdf
python3 vulnerabilities/tools/scan_ecommerce_rules_rollout.py \
  india-legislation ecommerce-sources vulnerabilities/data/ecommerce-rules-rollout ecommerce-results
```

Build `IndiaEcommerceRulesRollout.lean` with the Global Law setup in the [first audit](README.md#reproduce-the-flags). Each finding identifies the premises and the questions left open by its theorem.
