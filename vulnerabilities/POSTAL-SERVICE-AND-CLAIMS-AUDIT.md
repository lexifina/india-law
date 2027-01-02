# Postal services, compensation and claims

Reviewed on 9 December 2026. This pass records 21 findings from the Post Office Act, 2023, the rules and regulations made under it, and India Post's published complaint and service instructions. The [Lean module](lean/IndiaPostalServiceAndClaims.lean) checks one stated consequence or example for each finding. The correspondence between the text and the premises comes from the source review.

The Act took effect on 18 June 2024 and preserves consistent earlier subordinate instruments until superseded. The 2024 rules and regulations supply the current compensation framework. The review tracked all six located amendments for 2025 and seven for 2026 through the Seventh Amendment effective 17 August. Those instruments cover changes to service categories, premium delivery, insurance, postage refunds and parcel rates. The January 2026 letter expressly called the early premium booking programme a pilot. The March regulations supply the formal premium product terms. The audit uses the signed March clarification and the departmental procedure copies it refers to for operational details. [Act and savings](https://egazette.gov.in/WriteReadData/2023/250875.pdf#page=4) · [Commencement](https://egazette.gov.in/WriteReadData/2024/254753.pdf) · [Post Office Rules, 2024](https://egazette.gov.in/WriteReadData/2024/259441.pdf) · [Principal regulations](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf) · [Premium-service Gazette](https://egazette.gov.in/WriteReadData/2026/270950.pdf#page=4) · [Seventh Amendment](https://egazette.gov.in/WriteReadData/2026/275494.pdf#page=2) · [Source register](data/postal-service-and-claims/sources.csv)

## Domestic complaint and payment clocks

### 1. The public delivery-norm gate can open before the domestic non-receipt rule

India Post's complaint guidance says a complaint may be registered after the prescribed service norm expires. For local Speed Post parcels, its service page gives a one-to-two-day norm. Regulation 75(1)(a) opens a non-receipt complaint after 15 days from booking. For a parcel still missing on day 3, the public description has opened while the specific regulation's condition has yet to be met. [Complaint guidance](https://www.indiapost.gov.in/grievance-redressal/guidelines) · [Local Speed Post parcel standard](https://www.indiapost.gov.in/mailproducts/domesticservices/speedpostparceldomestic) · [Regulation 75](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=130)

**Lean.** `public_service_norm_can_invite_a_non_receipt_complaint_before_regulation_allows_it` compares day 3 with the two-day service norm, the public 60-day outer limit and the regulatory opening after day 15.

### 2. A complaint about early damage can expire before the generic gate opens

Regulation 75(1)(b) gives two days after receipt to complain about damage or loss of contents. The public guidance applies its expiry-of-service-norm wording to complaints about a service generally. The parcel page lists an outer delivery norm of five days for its rest-of-country category. If an article in that category arrives damaged on day 1, the regulation allows a complaint through day 3. Applying the public gate to the damage complaint gives no common filing day. The published description could distinguish damage following receipt from failure to meet the delivery norm. [Regulation 75(1)(b)](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=130) · [Complaint guidance](https://www.indiapost.gov.in/grievance-redressal/guidelines) · [Speed Post parcel service standards](https://www.indiapost.gov.in/mailproducts/domesticservices/speedpostparceldomestic)

**Lean.** `early_damage_complaint_window_can_end_before_the_public_gate_opens` checks that the end of the two-day period falls on or before the chosen service norm. The example assumes day 1 receipt and a public gate that opens only after day 5.

### 3. Loss assessment can fall after the domestic compensation filing cutoff

Regulation 75(2) bars compensation claims made more than 60 days after posting. Where there is still no final delivery status, regulation 77(1) sets the outer point for treating an item as lost at the later of 60 days after booking and 30 days after receipt of a timely complaint. A complaint on day 45 can therefore leave the outer assessment date at day 75. A claimant who waits for the assessment before requesting compensation encounters the earlier filing limit. A timely written request can preserve the claim if that request is accepted before the loss assessment. The rules leave that sequencing unclear to someone who files a complaint alone. [Regulations 75(2) and 77](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=130)

**Lean.** `latest_domestic_loss_assessment_can_fall_after_the_filing_limit` verifies that the complaint is timely and that the later-of calculation gives day 75. It assumes posting and booking on the same date, a missing final delivery status, and use of the outer assessment date.

### 4. The ordinary settlement clock can end before the latest loss assessment

Regulation 81(1) gives 30 days from complaint or receipt of claim application, with a recorded-reasons proviso for delay. Regulation 77(2) allows ten days after an item is declared lost. On the complaint-based reading of regulation 81, a day-20 complaint leads to day 50 for settlement. The outer loss assessment is day 60 and payment within ten more days can fall on day 70. If the formal claim date supplies the start under regulation 81, the result may differ. The two provisions do not identify a common starting event for a claim awaiting a no-status assessment. [Regulation 77](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=130) · [Regulation 81](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=134)

**Lean.** `default_settlement_clock_can_end_before_the_no_status_loss_assessment` checks the comparison between day 50 and the day-60 assessment and day-70 outer payment points. It assumes the ordinary complaint-based clock and no earlier declaration.

## International complaints and insured items

### 5. The generic 60-day guidance omits longer international complaint periods

The public complaint guidance gives a general outside period of 60 days from the transaction. Regulation 79 specifies four months for Express Mail Service and six months for parcels and registered or insured items, alongside a separate receipt-based rule for damage. A non-receipt complaint lodged on 15 March for an item posted on 1 January fits either product period and is beyond 60 days. The source review concerns the published guidance and does not establish whether the portal accepts each product's longer period. [Complaint guidance](https://www.indiapost.gov.in/grievance-redressal/guidelines) · [International complaint regulation](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=132)

**Lean.** `foreign_complaint_can_be_within_the_regulatory_period_but_past_public_guidance` checks elapsed days against 60 and compares the example date with the four- and six-month points.

### 6. The tracked-packet inquiry rule names a service the complaint provision leaves out

Regulation 78(2)(l) includes International Tracked Packet Service in its six-month no-inquiry exclusion. Regulation 79(1)(b)–(c) lists periods for parcels, registered items, insured items and Express Mail Service. It gives International Tracked Packet Service no separate slot. Regulation 116 establishes tracked packets as a distinct product, and Table IX gives them their own compensation entries. The six-month condition supplies evidence of intended treatment, while the specific complaint provision does not identify the product by name. [Regulations 78–79](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=132) · [Regulation 116](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=152) · [Table IX](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=199)

**Lean.** `tracked_packet_is_named_in_the_no_inquiry_rule_but_not_the_complaint_period_list` checks the express product lists. It assumes a tracked packet without a separate registered or insured classification.

### 7. The international compensation table has no delay category

Regulation 78(3) refers international delay, loss and damage compensation to Schedule III, Table IX. The table gives loss and damage entries, including separate merchandise and document treatment for Express Mail Service. There is no delay category in the table. Regulation 78 points claimants to a schedule without specifying an amount for delayed but intact delivery. [Regulation 78(3)](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=132) · [Schedule III, Table IX](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=199)

**Lean.** `international_compensation_reference_includes_delay_without_a_delay_rate` checks event membership in the regulation and the tariff categories. Other instruments or service-specific terms could supply a separate rule.

### 8. Total loss of an insured international parcel appears in a grant and an exclusion

Regulation 142(1) grants compensation up to the insured amount where an item booked and insured by India Post is lost, subject to its conditions. Regulation 80(1)(k) places loss, destruction or complete abstraction of an insured letter, box or parcel in the no-compensation list. Regulation 80(2) separately addresses refunds. The two compensation provisions assign different treatment to the same total-loss example once the ordinary conditions of the insurance grant are met. [Regulation 80](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=134) · [Regulation 142](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=163)

**Lean.** `total_loss_of_an_insured_international_parcel_is_in_both_grant_and_exclusion` verifies the two source classifications. It assumes an otherwise eligible parcel insured by India Post and does not decide which clause controls payment.

### 9. The foreign-insured addressee route asks for a delivery reservation even for a lost item

Regulation 142(3) covers a foreign-insured item that is lost or whose contents are abstracted or damaged. It conditions payment to the addressee on having reserved their rights when taking delivery and proving the sender waived the claim in their favour. For a completely lost item, no delivery occurred at which the addressee could reserve rights. The same condition appears to govern both the delivered-damage and complete-loss branches. [Regulation 142(3)](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=164)

**Lean.** `complete_non_delivery_prevents_the_reservation_named_in_foreign_insured_claim` evaluates the listed conditions for a fully lost item with a valid sender waiver. It checks the missing delivery reservation and leaves the sender's alternative route open.

### 10. A timely international damage complaint can still face an immediate-notice condition

Regulation 79(1)(a) gives 24 hours from receipt to complain about damage or partial loss. The insured-item exclusion in regulation 80(1)(c) refers to taking delivery without protest or failing to complain immediately to the delivering administration. A complaint submitted later on the day of receipt can meet the general clock without satisfying a delivery-time-protest reading of the specific condition. The regulations give no numerical definition of immediate notice. [Regulation 79(1)(a)](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=132) · [Regulation 80(1)(c)](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=133)

**Lean.** `a_report_within_twenty_four_hours_need_not_be_a_delivery_time_protest` checks a twelve-hour report and the absence of a protest at the moment of delivery. It does not equate the statutory word immediate with a fixed number of hours.

## Domestic service rates and benefits

### 11. The Speed Post product page leaves out the actual-loss cap

The Speed Post Parcel page gives double the postage or ₹1,000, whichever is less, for loss, pilferage or damage. Rule 19(2) limits compensation to the amount actually lost or damaged. The domestic compensation table also qualifies the Speed Post rate by actual value. Applying the public formula alone to an illustrative ₹300 postage and ₹200 loss produces ₹600. The statutory cap changes the result. [Speed Post Parcel compensation](https://www.indiapost.gov.in/mailproducts/domesticservices/speedpostparceldomestic) · [Rule 19](https://egazette.gov.in/WriteReadData/2024/259441.pdf#page=8) · [Domestic Table V](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=178)

**Lean.** `advertised_loss_formula_can_exceed_the_actual_loss_cap` computes the two amounts for an otherwise eligible uninsured loss. The inputs are illustrative amounts.

### 12. Last Mile parcel compensation points to a missing product row

New regulation 96A(6) imports the India Post Parcel compensation provisions of Schedule I, Table V into Last Mile. The principal table gives rates for domestic Speed Post and formerly a row for registered items. The October 2025 amendment directs removal of the registered entry. The August 2026 Last Mile amendment changes parcel tariff tables and supplies no India Post Parcel compensation row in Table V. The reference identifies neither a standard India Post Parcel amount nor a way to compute the Last Mile amount from that table. [New regulation 96A](https://egazette.gov.in/WriteReadData/2026/275011.pdf#page=4) · [Domestic Table V](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=178) · [Registered-item row removal](https://egazette.gov.in/WriteReadData/2025/266429.pdf#page=5)

**Lean.** `last_mile_compensation_imports_a_product_absent_from_its_table` checks that the product imported by regulation 96A is absent from the operative row list. It does not decide what compensation a contractual customer could receive under another applicable instrument.

### 13. The scheme-specific insurance offers extend beyond the general domestic product gate

Regulation 92A(6) offers insurance for Gyan Post, and new regulation 96A(3) makes insurance available for Last Mile parcels on the terms applicable to India Post Parcel. The October 2025 amendment narrowed regulation 133(1) from accountable items to Speed Post items. The March 2026 amendment raised the monetary ceiling and kept the product wording. The scheme-specific offers can be read as exceptions. The general gate and insurance tariff are still framed for Speed Post and do not spell out how to process and charge insurance for these other products. [Gyan Post regulation 92A](https://egazette.gov.in/WriteReadData/2025/262728.pdf#page=4) · [Scope narrowing](https://egazette.gov.in/WriteReadData/2025/266429.pdf#page=4) · [Monetary ceiling amendment](https://egazette.gov.in/WriteReadData/2026/271369.pdf#page=2) · [Last Mile regulation 96A(3)](https://egazette.gov.in/WriteReadData/2026/275011.pdf#page=4)

**Lean.** `gyan_and_last_mile_insurance_offers_extend_beyond_the_general_product_gate` checks the two named offers and the scope of the general product condition. It leaves the priority between the scheme provisions and the general rule open.

## Premium Speed Post

### 14. A premium non-receipt claim can have no common filing day under the two clocks

The departmental 24 and 48 Speed Post procedures include loss and delay in their compensation cases. They use seven calendar days from the promised delivery date and specify rejection after that period. Regulation 75(1)(a) opens a domestic non-receipt complaint after 15 days from booking. The new premium regulation applies the Speed Post compensation table and leaves operational standards to instructions. It gives no express replacement for the non-receipt complaint clock. In the 24 Speed Post example, the promised day is day 1 and the procedure's last claim day is day 8. A piece that is still missing then has no filing day if both conditions are applied to the same claim. [Regulation 75](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=130) · [New regulation 99A](https://egazette.gov.in/WriteReadData/2026/270950.pdf#page=4) · [24 Speed Post procedure, parts 9.1–9.3](https://www.fnpo.org/files/Introduction%20of%20new%20premium%20product%2024%20SPEED%20POST.pdf#page=11) · [48 Speed Post procedure, parts 10.1–10.3](https://www.fnpo.org/files/Introduction%20of%20new%20premium%20product%2048%20SPEED%20POST.pdf#page=11)

**Lean.** `premium_claim_deadline_can_precede_the_domestic_non_receipt_opening` computes the day-8 premium cutoff and compares it with day 15. It assumes an eligible booking with a next-day commitment and continued non-receipt, and treats the two time conditions as applied to the same filing.

### 15. The 48 Speed Post public card omits the working-day qualification

Regulation 99A(1)(b) promises delivery within two working days. The premium product card describes guaranteed delivery within two days and displays D+2. Where a Sunday is excluded from the working-day count, a calendar reading and the statutory reading give different dates. The issue concerns how the public deadline is described. Whether a particular route delivers on a Sunday depends on the service arrangements. [Regulation 99A(1)(b)](https://egazette.gov.in/WriteReadData/2026/270950.pdf#page=4) · [48 Speed Post public product card](https://www.indiapost.gov.in/speedpost/homepage)

**Lean.** `second_working_day_can_fall_after_advertised_second_calendar_day` models a Friday booking, Saturday as the first working day, and an excluded Sunday. The second working day is Monday, after the second calendar day.

### 16. The 48 Speed Post retail tariff retains a local heading despite the booking restriction

The March implementation circular bars local articles under 48 Speed Post and retains local booking for 24 Speed Post. The August retail tariff for 48 Speed Post labels its first rate column local up to 200 km. The new contractual 48 Speed Post table does not have a separate local heading. The retail label creates uncertainty for genuinely local bookings. A short-distance intercity route within the same first band is a separate case. The tariff amendment does not expressly announce that local 48 Speed Post booking has opened. [March implementation circular](https://dhenkanalpostaldivision.org/updates/uploads/Guidelines_regarding_24_48_SPEED_POST_services.pdf#page=1) · [August Tables IV C and IV F](https://egazette.gov.in/WriteReadData/2026/274848.pdf#page=5)

**Lean.** `forty_eight_retail_tariff_names_local_while_booking_instruction_excludes_it` verifies the source premises of the local-labelled tariff and the contrary booking instruction. It does not infer that a tariff column by itself authorises booking.

### 17. The seven-day next-day-service description leaves out three national holidays

The premium page advertises delivery throughout the week including Sundays, and the 24 Speed Post FAQ repeats seven-day operation. The implementation circular lists Republic Day, Independence Day and Gandhi Jayanti as exceptions to 24 Speed Post delivery. The standard procedure excludes destination delivery holidays from delay. The published seven-day statement and refund summary do not state that qualification. [Premium homepage](https://www.indiapost.gov.in/speedpost/homepage) · [Premium FAQ](https://www.indiapost.gov.in/speedpost/faqs) · [March clarification](https://dhenkanalpostaldivision.org/updates/uploads/Guidelines_regarding_24_48_SPEED_POST_services.pdf#page=2) · [24 Speed Post procedure, part 9.7](https://www.fnpo.org/files/Introduction%20of%20new%20premium%20product%2024%20SPEED%20POST.pdf#page=12)

**Lean.** `seven_day_next_day_service_has_a_national_holiday_exception` checks that 15 August is in the excluded list and that the seven-day statement is present. It does not calculate the substituted delivery date for a particular shipment.

## References, returned items and fees

### 18. The value-added services schedule still points to an omitted domestic registration provision

The October 2025 amendment omitted regulation 132 and changed registration to a value-added addressee-specific service for Speed Post items. It also changed the domestic registration fee entry in Schedule IV. The schedule's opening cross-reference still names regulation 132(1). The operative entry supplies the current fee, while the old address gives readers an obsolete source for registration. [Original Schedule IV](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=202) · [Omission and new registration definition](https://egazette.gov.in/WriteReadData/2025/266429.pdf#page=4) · [Schedule IV fee amendment](https://egazette.gov.in/WriteReadData/2025/266429.pdf#page=5)

**Lean.** `value_added_schedule_still_points_to_omitted_domestic_registration_regulation` checks that the same number appears in the heading's references and in the amendment's omissions.

### 19. The returned-item rules give different timing signals for disposal of printed material

Regulation 67 requires 30 days in the Returned Letter Office for an accountable item and 15 days for an unaccountable item. Regulation 68(1)(a) calls for printed or handwritten items without intrinsic value to be disposed of forthwith. Regulation 68(2) refers to disposal when the regulation 67 period expires, and the proviso in regulation 68(1) separately addresses immediate destruction for public good. Reading the first clause as a disposal method after detention reconciles it with regulation 67. Its timing word still supports an earlier reading for ordinary printed material. [Regulations 67–68](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=127)

**Lean.** `immediate_disposal_reading_can_precede_accountable_item_retention_end` compares disposal at entry to the Returned Letter Office with the thirty-day retention point. It assumes an accountable item containing printed material and no exceptional destruction ground.

### 20. The domestic request rule bars refunds that the next regulation expressly permits

Regulation 57(2) says postage and an applicable fee for the request shall never be refunded once paid. Regulation 58 directs refund of the request fee when the post office fails to fulfil the sender's recall or alteration request. The July 2026 amendment altered the international procedures and removed the proviso in regulation 57(1). It left the blanket language in regulation 57(2) and the domestic fee exception in regulation 58. The exception supplies the basis for refunding the request fee in the failed-request case. The two clauses still give different instructions without an express cross-reference. [Regulations 55–58](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=125) · [Request fee in Schedule I, Table VI](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf#page=179) · [July 2026 amendment](https://egazette.gov.in/WriteReadData/2026/274553.pdf#page=3)

**Lean.** `general_no_refund_and_failed_request_exception_give_different_fee_amounts` compares zero with the ₹6 request fee in the example. It assumes a fee was paid and the post office failed to fulfil the applicable request. It checks the fee, leaving postage separate.

### 21. The Gyan Post regulation points to a table number its tariff does not print

Regulation 92A(11) sets Gyan Post postage by Table X of Schedule I. The same instrument inserts the tariff after Table IX, headed only Table, followed by its Gyan Post title and price rows. Its location and subject identify the intended rate schedule. The missing number makes the cross-reference depend on that inference. [Gyan Post tariff and cross-reference](https://egazette.gov.in/WriteReadData/2025/262728.pdf#page=5)

**Lean.** `gyan_tariff_at_expected_position_has_no_printed_table_number` checks the intended position after Table IX and the absence of the corresponding printed number.

## Coverage and replay

The [manifest](data/postal-service-and-claims/sources.csv) pins 27 sources, including 80 selected pages across 22 PDFs. The [source checklist](data/postal-service-and-claims/source-checklist.csv) records 69 tests, including tests of the relevant public guidance. The [numbered inventory](data/postal-service-and-claims/numbered-units.csv) indexes 42 rules, regulations, tables and amendment headings. The [layout observations](data/postal-service-and-claims/manual-evidence.csv) record six visual checks of the cited tables.

The corpus screen reviewed 96,813 records and logged 720 term-and-check matches across 328 documents. The matches are leads. The findings draw on the exact notices and publications listed above. This pass compared published rules and instructions without submitting test bookings or claims. [Corpus coverage](data/postal-service-and-claims/corpus-coverage.csv) · [Corpus mentions](data/postal-service-and-claims/corpus-mentions.csv) · [Nationwide audit coverage](EXPANDED-AUDIT.md)

Use the raw sources and the selected pages in the source manifest. Save PDF text next to the PDFs with the [paginated extractor](tools/extract_paginated_pdf_text.swift). The [audit index](README.md) records the pinned India Law and Global Law revisions.

```sh
# From India Law
python3 vulnerabilities/tools/scan_postal_service_and_claims.py \
  /path/to/pinned-india-law /path/to/postal-audit-sources \
  vulnerabilities/data/postal-service-and-claims /tmp/postal-audit-replay

# From global-law/lean-proofs, with Lean 4.35.0
lake env lean -DwarningAsError=true \
  /path/to/india-law/vulnerabilities/lean/IndiaPostalServiceAndClaims.lean
```
