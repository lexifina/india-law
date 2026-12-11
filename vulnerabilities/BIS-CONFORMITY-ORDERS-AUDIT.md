# BIS conformity assessment and quality control orders

This audit records sixteen findings as of 9 December 2026. It follows the latest household-appliance order, the Transition Facilitation Order, certification and provisional-standard rules, and selected import and hallmarking provisions. The [Lean proofs](lean/IndiaBisConformityOrders.lean) check the dates, scopes, references and examples specified below. [BIS Act](https://www.bis.gov.in/wp-content/uploads/2020/12/BIS-Act-2016.pdf) · [December appliance order](https://egazette.gov.in/WriteReadData/2026/278411.pdf) · [Transition Facilitation Order](https://egazette.gov.in/WriteReadData/2026/273832.pdf)

## Appliance certification and the transition scheme

### 1. A blanket table description survives the new listed-products rule

Paragraph 1(2) of the December order limits application to goods or articles specified in column (2), and the table introduces a list of 120 items. The same column starts with a blanket description of all household, commercial or similar electrical appliances within the voltage limits. A reader applying that description on its own could include an appliance missing from the numbered list. The preceding April order expressly covered all appliances within its conditions. [December scope and table](https://egazette.gov.in/WriteReadData/2026/278411.pdf#page=9) · [Table introduction](https://egazette.gov.in/WriteReadData/2026/278411.pdf#page=10) · [April order](https://egazette.gov.in/WriteReadData/2026/271584.pdf#page=6)

**Lean.** `the_appliance_table_heading_can_reach_beyond_the_numbered_list` checks a hypothetical appliance within the stated voltage and use limits that is absent from the list. It compares the two readings and leaves the legal scope for a particular product open.

### 2. The BIS Scheme I register still gives the April order and its shorter list

The official Scheme I register entry 607 links the April 2026 appliance order, its predecessors and the June transition order. In the recorded register snapshot the entry gives no link to the December superseding order. The newer order specifically lists, for example, yogurt makers at item 120, which the published entry omits. [Scheme I register, entry 607](https://www.bis.gov.in/product-certification/products-under-compulsory-certification/scheme-1/?lang=en) · [December supersession](https://egazette.gov.in/WriteReadData/2026/278411.pdf#page=9) · [Item 120](https://egazette.gov.in/WriteReadData/2026/278411.pdf#page=14)

**Lean.** `the_scheme_one_register_lacks_an_item_in_the_december_order` checks item 120 against the Gazette list and the recorded register entry. It assumes the captured register text and leaves other sources of current application guidance open.

### 3. The December small-enterprise proviso expressly defers conformity and leaves the marking date implicit

Paragraph 2 requires both conformance to the standard and the Standard Mark. The small- and micro-enterprise proviso expressly defers conformance to the respective dates in columns (6) and (7). A literal reading leaves the mark instruction in paragraph 2 on the general commencement date, even though using the mark presupposes compliance with the standard. The table calls the later dates the dates of implementation. Reading those dates as deferring both obligations makes the text work together. [Paragraph 2 and its proviso](https://egazette.gov.in/WriteReadData/2026/278411.pdf#page=9) · [General and enterprise dates](https://egazette.gov.in/WriteReadData/2026/278411.pdf#page=10)

**Lean.** `the_appliance_marking_and_conformity_dates_can_separate_on_a_literal_reading` places 15 December after the general order’s publication and before the two enterprise dates. It assumes the literal scope of the conformance proviso and leaves its proper application to the mark open.

### 4. The Transition Facilitation Schedule still identifies the superseded appliance order

The June order permits a conditional Scheme II route for goods covered by the orders specified in its Schedule. Item 10 gives the earlier appliance order’s title and 1 October commencement. December’s order supersedes that appliance instrument, names itself the Second Order, and changes the product scope. The June Schedule has no express entry for the new title. The relationship matters where a product was added to the compulsory list only by the Second Order. [Transition scope](https://egazette.gov.in/WriteReadData/2026/273832.pdf#page=4) · [Item 10](https://egazette.gov.in/WriteReadData/2026/273832.pdf#page=6) · [Superseding order](https://egazette.gov.in/WriteReadData/2026/278411.pdf#page=9)

**Lean.** `the_transition_schedule_names_the_displaced_appliance_order` checks the identity of the scheduled order and its successor. It leaves how DPIIT interprets the Schedule and how savings apply to earlier permissions open.

### 5. Five rows pair an order title with an earlier instrument’s issue year

The Transition Facilitation Schedule gives October 2020 for both named 2024 footwear orders, March 2024 for the named 2025 water-heating order, December 2023 for the named 2025 hinges order, and September 2024 for the named April 2026 appliance order. The issue dates of the five named orders are in 2024, 2024, 2025, 2025 and 2026 respectively. Several dates in the Schedule match earlier instruments in the same product families. The column describes the issue date of the listed order. [Transition Schedule](https://egazette.gov.in/WriteReadData/2026/273832.pdf#page=5) · [Continuation](https://egazette.gov.in/WriteReadData/2026/273832.pdf#page=6) · [Rubber footwear](https://egazette.gov.in/WriteReadData/2024/253089.pdf#page=4) · [Leather footwear](https://egazette.gov.in/WriteReadData/2024/253087.pdf#page=3) · [Water heating](https://egazette.gov.in/WriteReadData/2025/260384.pdf#page=3) · [Hinges](https://egazette.gov.in/WriteReadData/2025/261917.pdf) · [April appliances](https://egazette.gov.in/WriteReadData/2026/271584.pdf#page=6)

**Lean.** `the_transition_schedule_pairs_five_orders_with_earlier_issue_years` checks the five pairs against the Gazette years of the named orders. It leaves the legal effect of the dates and the identity of the intended predecessor instruments open.

### 6. A newly regulated product cannot build three years of compliance within the application window

The transition order accepts applications for 24 months after commencement on 25 June 2026. Its risk factors include three continuous years of default-free compliance with the concerned quality control order. A product first subject to mandatory requirements under the December appliance order would reach that milestone in December 2029, after the June 2028 application window. The order provides other assessment routes, including commitments to develop domestic supply capability. [Assessment and application window](https://egazette.gov.in/WriteReadData/2026/273832.pdf#page=5) · [December order](https://egazette.gov.in/WriteReadData/2026/278411.pdf#page=9)

**Lean.** `a_newly_listed_product_cannot_complete_three_years_inside_the_application_window` compares the two calendar anniversaries. It assumes the product had no qualifying prior history under another relevant order and leaves the alternative route and any special permission open.

## Licence terms and standards governance

### 7. Two initial licence-period provisions differed by language before their correction

The February 2026 conformity amendment originally gives a fixed five years in its Hindi text for the Scheme VII certificate and the Scheme IX licence. Its English text says up to five years for both. The corrigendum dated 28 April and electronically published in May brings those Hindi clauses into alignment. It also changes Scheme IV from five years to up to five years in both texts. The difference is historical and matters when reading the amendment as originally published. [Original Hindi clauses](https://egazette.gov.in/WriteReadData/2026/270512.pdf#page=36) · [English Scheme VII](https://egazette.gov.in/WriteReadData/2026/270512.pdf#page=70) · [English Scheme IX](https://egazette.gov.in/WriteReadData/2026/270512.pdf#page=71) · [Corrigendum](https://egazette.gov.in/WriteReadData/2026/272321.pdf#page=1)

**Lean.** `two_initial_validity_rules_disagreed_before_the_bilingual_correction` checks whether a four-year initial grant fits the original wording in each language and the corrected wording. It compares the printed periods and leaves the validity of a particular issued licence or certificate open.

### 8. The Scheme IX suspension exception names a different instrument in Hindi

In the 2026 amendment to Scheme IX paragraph 11(6), both versions discuss licence suspension for unpaid fees. In the exception for automatic suspension, the Hindi provision names a certificate of conformity and refers to Regulation 8. The English provision names the licence, and Regulation 8 addresses operation and renewal of a licence. The April corrigendum concerns validity provisions and leaves this exception as printed. [Regulation 8](https://egazette.gov.in/WriteReadData/2026/270512.pdf#page=38) · [Hindi Scheme IX](https://egazette.gov.in/WriteReadData/2026/270512.pdf#page=37) · [English Scheme IX](https://egazette.gov.in/WriteReadData/2026/270512.pdf#page=71)

**Lean.** `the_scheme_nine_exception_names_different_instruments_in_each_language` compares the named instruments with the type governed by Regulation 8. It leaves the resolution of the language difference in an actual suspension open.

### 9. The domestic and foreign BIS FAQs still give the former Scheme I maximum

The 2026 amendment to Scheme I paragraph 8 allows an initial licence of up to five years. BIS’s product-certification FAQ and its separate foreign-manufacturer FAQ still describe an initial period up to two years. A three-year initial term is within the amended regulatory maximum and outside the term described by both FAQs. [Amended Scheme I](https://egazette.gov.in/WriteReadData/2026/270512.pdf#page=41) · [Product certification FAQ](https://www.bis.gov.in/product-certification/product-certification-faq/?lang=en) · [Foreign-manufacturer FAQ](https://www.bis.gov.in/fmcs/fmcs-faqs/?lang=en)

**Lean.** `the_scheme_one_faqs_give_the_former_initial_maximum` tests a three-year term against the two stated maxima. It leaves licence-specific conditions and the duration BIS actually grants open.

### 10. Scheme II refers to an annual due date without naming its trigger

Amended Regulation 8(10) requires annual fees for continuation before the due date specified in the applicable scheme. Scheme II paragraph 8(3) in turn requires payment before the due date and refers back to Regulation 8 for non-payment. Scheme II gives a separate lead time for applying for renewal, but its annual-payment provision does not specify the day or event setting the annual due date. It therefore leaves that date to a licence condition, invoice or another instruction. [Regulation 8(10)–(12)](https://egazette.gov.in/WriteReadData/2026/270512.pdf#page=38) · [Scheme II validity and renewal](https://egazette.gov.in/WriteReadData/2026/270512.pdf#page=44)

**Lean.** `the_scheme_two_annual_due_date_reference_does_not_supply_a_trigger` checks the annual-payment provisions against their printed date anchors. It assumes the new Scheme II text and leaves any notified anniversary or invoice date open.

### 11. The standards manual assigns the validity decision to the recommending committee

The Standards Formulation Manual says the sectional committee decides the validity period of a provisional standard. Rule 27(3) assigns the decision to the Bureau on the committee’s recommendation. The November 2026 amendment retains that distinction. A recommendation and a decision by the Bureau are different events in the published procedure. [Manual](https://www.bis.gov.in/wp-content/uploads/2022/12/Revised-SFM.pdf#page=40) · [Rule 27 amendment](https://egazette.gov.in/WriteReadData/2026/277736.pdf#page=2)

**Lean.** `the_provisional_standard_manual_names_the_recommender_as_decider` compares the named decision-makers. It leaves how the Bureau records or adopts the committee’s recommendation in practice open.

### 12. The standards manual describes only the first provisional extension

The manual describes a maximum two-year initial period and an extension of no more than two years on sectional committee review. The amended Rule 27(3) allows a further extension with the committee’s recommendation and Central Government approval. A provisional standard with the maximum initial period and first extension can therefore have an authorised fifth year under the rule even though the manual gives only the first-extension procedure. Rule 27(4) still bars use of a provisional standard for the Standard Mark. [Manual](https://www.bis.gov.in/wp-content/uploads/2022/12/Revised-SFM.pdf#page=40) · [November amendment](https://egazette.gov.in/WriteReadData/2026/277736.pdf#page=2) · [Rule 27(4)](https://bis.gov.in/wp-content/uploads/2019/08/BIS-Rules-2018-Incorp-Amdt-dated-29-May-2019.pdf#page=45)

**Lean.** `the_provisional_standard_rule_adds_a_further_extension_route` tests a fifth year against the first two periods and a hypothetical one-year approved further extension. It assumes the specified recommendation and approval and leaves actual extension orders open.

## Hallmarking and import relief

### 13. The hallmarking FAQ still quotes the old gold charge

The BIS general hallmarking FAQ quotes ₹45 per gold article and a ₹200 minimum per consignment. The September 2026 replacement Schedule IV sets ₹75 per article payable by jewellers to recognised centres and keeps the same minimum. The separate silver rate remains ₹35. A five-article gold consignment therefore gives ₹225 in the FAQ and ₹375 under the new schedule before applicable taxes. [BIS hallmarking FAQ](https://www.bis.gov.in/hallmarking-overview/hallmarking-faqs/hallmarking-faq/?lang=en) · [Replacement Schedule IV](https://egazette.gov.in/WriteReadData/2026/276196.pdf#page=3)

**Lean.** `the_gold_hallmarking_faq_and_current_schedule_price_a_consignment_differently` evaluates the two per-article formulas and the minimum for five gold articles. It assumes the fee from jeweller to centre, before taxes and apart from other services.

### 14. The import exemption names two different documents

The operative English sentence in S.O. 775(E) calls the shipping document a Bill of Landing. The same Gazette’s documentation note asks the importer to provide a Bill of Lading and a Bill of Entry. The inconsistency concerns the document used to show shipment before the relevant implementation date. [Operative exemption](https://egazette.gov.in/WriteReadData/2026/270117.pdf#page=3) · [Documentation note](https://egazette.gov.in/WriteReadData/2026/270117.pdf#page=4)

**Lean.** `the_import_exemption_and_document_note_name_different_shipping_documents` compares the names as printed. It leaves how the authority reads the exemption with the note and Hindi text open.

### 15. Several import-exemption entry cutoffs predate publication of the exemption

S.O. 775(E) tests the Bill of Entry against 180 days after the listed implementation date. On an elapsed-days count, 24 of the 26 rows have a cutoff before publication on 13 February 2026. The flashlight row, for example, runs from 27 July 2025 to 23 January 2026. The exemption can assist qualifying past entries for those rows, while their printed deadlines leave no prospective entry time after publication. [Publication](https://egazette.gov.in/WriteReadData/2026/270117.pdf#page=1) · [Flashlight row and 180-day condition](https://egazette.gov.in/WriteReadData/2026/270117.pdf#page=3) · [All calculated windows](data/bis-conformity-orders/import-windows.csv)

**Lean.** `the_flashlight_entry_cutoff_precedes_publication_of_the_relief` compares the flashlight cutoff with the Gazette publication date and checks the count across the 26 calculated cutoffs. It leaves customs treatment of prior entries and any separate relief open.

### 16. The same import table pairs the water-heating date with the superseded title

S.O. 775(E) names the domestic water-heating order as the 2023 order but uses the January 2025 notification and the March 2025 general implementation date. The January 2025 order bears the 2025 title and expressly supersedes the 2023 order. The table therefore gives inconsistent identifiers for the instrument to which the waiver relates. [Import exemption, item 9](https://egazette.gov.in/WriteReadData/2026/270117.pdf#page=4) · [Successor water-heating order](https://egazette.gov.in/WriteReadData/2025/260384.pdf#page=3)

**Lean.** `the_import_table_mixes_the_water_heating_predecessor_and_successor` checks the edition year in the title and the year of the notification. It leaves the scope and application of the waiver open.

## Coverage and replay

The [source manifest](data/bis-conformity-orders/sources.csv) records 19 PDFs and six public web sources. The [PDF inventory](data/bis-conformity-orders/pdf-coverage.csv) covers 105 selected pages. The index records [31 amending or operative clauses and 13 Scheme II forms](data/bis-conformity-orders/numbered-index.csv), [all 120 December appliance items](data/bis-conformity-orders/appliance-schedule.csv), [the ten transition rows](data/bis-conformity-orders/transition-schedule.csv) and [the 26 import windows](data/bis-conformity-orders/import-windows.csv). The [corpus screen](data/bis-conformity-orders/corpus-coverage.csv) checked 69,900 pinned texts at India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506` and recorded [1,389 files with subject references](data/bis-conformity-orders/corpus-mentions.csv).

The separate Scheme X machinery withdrawal was checked as a control. The published Scheme X table links the rescission alongside the historical machinery schedule. [Scheme X register](https://www.bis.gov.in/products-under-compulsory-certification-scheme-x/?lang=en) · [January withdrawal](https://egazette.gov.in/WriteReadData/2026/269394.pdf)

Save the sources under the manifest names and use [extract_paginated_pdf_text.swift](tools/extract_paginated_pdf_text.swift) to create paginated text for the PDFs. Then run the scanner from the repository root.

```sh
python3 vulnerabilities/tools/scan_bis_conformity_orders.py \
  /path/to/india-corpus /path/to/bis-sources \
  vulnerabilities/data/bis-conformity-orders/sources.csv /path/to/results
```
