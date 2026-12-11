# Consumer commission procedure and e-Jagriti filing

This audit records twenty findings as of 9 December 2026. It follows the Consumer Protection Act, 2019 into the commission procedure rules, fee and jurisdiction instruments, mediation rules, and public filing instructions. The historical entries give the dates and editions affected. [Enacted Act](https://egazette.gov.in/WriteReadData/2019/210422.pdf) · [Commission rules](https://consumeraffairs.gov.in/public/upload/files/Consumer%20Commission%20Rules%20%26%20General%20Rules_1732703661.pdf) · [Procedure regulations](https://consumeraffairs.gov.in/public/upload/files/220667_1732707483.pdf) · [Lean proofs](lean/IndiaConsumerCommissionProcedure.lean)

## Admission, hearings and records

### 1. The scrutiny regulation can restart a clock the Act measures from filing

Section 36(2) gives an ordinary 21-day period to decide admissibility from filing. Section 36(3) deems the complaint admitted if the Commission leaves admissibility undecided during that period. Regulation 9(7) begins its 21 days when defects noted by the Registrar have been removed. If the original lodging qualifies as filing, the express triggers produce different dates. Regulation 9 also provides for disputed defects to go to the Commission. [Section 36](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=18) · [Regulation 9](https://consumeraffairs.gov.in/public/upload/files/220667_1732707483.pdf#page=10)

**Lean.** `the_defect_cure_can_put_deemed_admission_and_scrutiny_on_different_days` assumes a complaint was filed, the defect was cured on day eight and the Commission made no admissibility decision. Day 24 is after the filing-based limit and before the cure-based limit. The proof leaves the legal filing date of a defective submission open.

### 2. A shortened notice can be confused with a shortened statutory reply period

Regulation 10(1) permits the Commission to issue notice for less than the ordinary 30 days. Section 38(2)(a) and (3)(a) give the opposite party 30 days to respond to a complaint, with up to 15 more days if granted. An earlier notice return date can coexist with the statutory reply period. Treating that return date as the deadline for the written version produces a shorter period than the Act states. [Regulation 10](https://consumeraffairs.gov.in/public/upload/files/220667_1732707483.pdf#page=11) · [Section 38](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=19)

**Lean.** `a_shorter_notice_can_end_before_the_statutory_response_period` places a day-25 reply after a hypothetical 20-day notice but within the initial statutory reply period. It assumes the same starting date. The incompatibility arises if the date in the notice is used as the deadline to respond.

### 3. The complaint rule permits default dismissal where the Act directs decision on the merits

Rule 12(4)(a), in the procedure for complaints, permits default dismissal or a merits decision when the party it calls the appellant fails to appear. Rule 12(9) applies the procedure to State and District complaints with necessary modifications. For a District Commission service complaint under section 38(3), clause (c) directs decision on the merits when the complainant is absent. The statutory direction governs a service complaint falling within that provision. [Rule 12](https://consumeraffairs.gov.in/public/upload/files/Consumer%20Commission%20Rules%20%26%20General%20Rules_1732703661.pdf#page=12) · [Section 38(3)](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=20)

**Lean.** `the_complaint_default_rule_allows_a_disposition_the_service_procedure_does_not` checks the two printed dispositions for the same assumed absence. It reads the rule's reference to the appellant in its complaint context and leaves the necessary modifications and case-specific orders open.

### 4. The final-order regulation gives a period without a starting event

Regulation 18(7) says the Commission is to pass its final order within 30 days. It gives no event that starts this period. The immediately preceding paragraphs address the dates of filing, order and dispatch. Section 38(7) gives a different overall disposal timetable measured from the opposite party's receipt of notice. Counting from the end of argument gives a different result from counting from receipt of notice. [Regulation 18](https://consumeraffairs.gov.in/public/upload/files/220667_1732707483.pdf#page=12) · [Section 38(7)](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=20)

**Lean.** `different_anchors_for_the_final_order_period_can_change_the_result` tests an order on day 42 after receipt of notice, with final argument on day 32. It compares the two possible clocks without selecting the legally applicable one.

### 5. The complaint record retention period omits the event that starts it

Regulation 20(1) requires the main complaint record and original order sheet to be retained for five years. It gives no start date. Subregulation (2) expressly measures the separate three-year period for appeals and revisions from disposal. A filing-based reading can run through the entire complaint period, including proceedings still pending after five years. [Regulation 20](https://consumeraffairs.gov.in/public/upload/files/220667_1732707483.pdf#page=13)

**Lean.** `a_filing_based_retention_period_can_run_out_during_a_complaint` places 2026 after five years from a 2020 filing and before the anniversary of a hypothetical 2027 disposal. It tests one consequence of the choice of start date and leaves actual record retention instructions open.

### 6. The assent text's procedural reference was corrected before commencement

As enacted, section 38(5) attached its natural-justice provision to compliance with subsections (1) and (2). Subsection (1) directs the Commission to proceed with a complaint, while subsection (3) gives the procedure for service complaints and other cases outside subsection (2). The April 2020 corrigendum changed the reference to subsections (2) and (3), before section 38 commenced in July. [Assent text](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=20) · [Corrigendum](https://consumeraffairs.gov.in/public/upload/files/CP%20Act%202019-corrigendum_1732702741.pdf#page=1) · [Commencement](https://consumeraffairs.gov.in/public/upload/files/Act%20into%20force_1732702865.pdf#page=2)

**Lean.** `the_service_complaint_protection_was_added_to_the_citation_before_commencement` checks that subsection (3) appears in the corrected pair and that the correction predates commencement. It compares the printed references and dates, without deciding the scope of review in a particular case.

## Fees and jurisdiction

### 7. The portal refund policy omits the mediation settlement refund

E-Jagriti's payment policy generally excludes fee refunds and identifies duplicate payments caused by technical problems as the exception. Rule 5 of the Consumer Protection (Mediation) Rules entitles the complainant to the full application fee when the Commission refers the parties to mediation and they settle. The Department's mediation handbook also explains the refund. [Portal refund policy](https://e-jagriti.gov.in/cancellation-returns-and-refund-policy) · [Mediation rule 5](https://consumeraffairs.gov.in/public/upload/files/Mediation%20Rules_1732703912.pdf#page=4) · [Department handbook](https://consumeraffairs.nic.in/sites/default/files/file-uploads/latestnews/ConsumerHandbook_Mediation.pdf#page=52)

**Lean.** `the_portal_refund_policy_omits_a_commission_referred_settlement` checks a single fee payment followed by a Commission referral and settlement. It assumes the rule's conditions are met and leaves the mechanism for issuing the refund open.

### 8. The forum labels in the fee guidance omit the special unfair-contract jurisdiction

E-Jagriti's fee FAQ and Goa's complaint guidance group the ordinary fees by commission. At more than ₹2 crore they show the National Commission. The 2021 jurisdiction rules set the ₹2-crore ceiling for ordinary State Commission complaints under section 47(1)(a)(i). Section 47(1)(a)(ii) separately assigns unfair-contract complaints with consideration up to ₹10 crore to the State Commission. The fee rule applies to that clause as well. The 2023 fee table states amounts without the commission headings. [E-Jagriti fee FAQ](https://e-jagriti.gov.in/faq) · [Goa fee FAQ](https://goacivilsupplies.gov.in/faq/) · [Section 47](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=23) · [Jurisdiction rules](https://consumeraffairs.gov.in/public/upload/files/232278_1732705029.pdf#page=2) · [Rule 7(1)](https://consumeraffairs.gov.in/public/upload/files/Consumer%20Commission%20Rules%20%26%20General%20Rules_1732703661.pdf#page=10) · [Replacement fee table](https://consumeraffairs.gov.in/public/upload/files/CDRC%20Amendment%20Rules%202023-1_1732707073.pdf#page=2)

**Lean.** `the_ordinary_and_unfair_contract_routes_have_different_state_ceilings` checks ₹3 crore of consideration under the two ceilings. It assumes a complaint invoking the special unfair-contract head. Classification of an individual complaint and other jurisdictional requirements remain open.

### 9. The ordinary forum changed before the fee table's commission headings

The jurisdiction rules of 30 December 2021 moved an ordinary ₹75-lakh complaint from District to State Commission. Rule 7's fee table continued to group that bracket under District Commission until the December 2022 replacement. The amount was ₹2,000 under both schedules. The mismatched heading meant the fee table was inconsistent with the new ordinary filing venue during that interval. The 2023 replacement subsequently removed the headings. [Original fee table](https://consumeraffairs.gov.in/public/upload/files/Consumer%20Commission%20Rules%20%26%20General%20Rules_1732703661.pdf#page=11) · [New ordinary jurisdiction](https://consumeraffairs.gov.in/public/upload/files/232278_1732705029.pdf#page=2) · [2022 fee table](https://egazette.gov.in/WriteReadData/2022/241325.pdf#page=2) · [2023 fee table](https://consumeraffairs.gov.in/public/upload/files/CDRC%20Amendment%20Rules%202023-1_1732707073.pdf#page=2)

**Lean.** `the_ordinary_forum_changed_before_the_fee_table_headings` uses a June 2022 filing and compares the ₹75-lakh transaction with the former fee heading and the new ordinary jurisdiction limit. It assumes the complaint falls under the ordinary head.

### 10. The Delhi FAQ retains the original 2019 thresholds for ordinary complaints

Delhi's State Commission FAQ still directs complaints involving consideration up to ₹1 crore to the District Forum and those between ₹1 crore and ₹10 crore to the State Commission. The 2021 rules changed those ordinary thresholds to ₹50 lakh and ₹2 crore. The ₹75-lakh example therefore goes to a different commission under the current rules. The Supreme Court's *Panchal* decision upheld the Act's use of consideration paid as the measure of ordinary pecuniary jurisdiction. [Delhi FAQ](https://scdrc.delhi.gov.in/faqs) · [2021 jurisdiction rules](https://consumeraffairs.gov.in/public/upload/files/232278_1732705029.pdf#page=2) · [*Rutu Mihir Panchal*](https://api.sci.gov.in/supremecourt/2020/25636/25636_2020_11_1501_61287_Judgement_29-Apr-2025.pdf#page=16)

**Lean.** `the_delhi_faq_gives_the_former_district_commission_ceiling` tests ₹75 lakh against the two printed ceilings. It assumes an ordinary complaint under the current rules and leaves the forum for proceedings commenced under a saved earlier regime open.

## Appeals and enforcement

### 11. The National Commission appeal rule points to the bench rule for the demand draft

Rule 14(3) directs that the appeal memorandum be accompanied by the crossed demand draft specified in rule 16. Rule 16 covers sitting in benches and signing orders. Rule 13 supplies the form and payee of a deposit under section 51. [Rules 13 and 14](https://consumeraffairs.gov.in/public/upload/files/Consumer%20Commission%20Rules%20%26%20General%20Rules_1732703661.pdf#page=13) · [Rule 16](https://consumeraffairs.gov.in/public/upload/files/Consumer%20Commission%20Rules%20%26%20General%20Rules_1732703661.pdf#page=14)

**Lean.** `the_national_appeal_rule_identifies_benches_instead_of_the_deposit_rule` checks the citation against the subjects at the two rule numbers. The proof leaves the machinery for accepting the deposit and any later practice direction open.

### 12. The first-appeal guide gives a deposit instruction broader than section 51

The e-Jagriti first-appeal checklist calls for a 50% deposit based on the amount awarded by the State Commission under the 2019 Act. Its form asks for a demand draft. The second proviso to section 51(1) requires a deposit from an appellant who is required to pay an amount by the State Commission. A complainant appealing to seek a higher award can be aggrieved without owing that award. [First-appeal checklist](https://e-jagriti.gov.in/help-docs/fa) · [Section 51(1)](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=24)

**Lean.** `the_first_appeal_guide_can_ask_for_a_deposit_from_an_appellant_owing_nothing` compares half of a ₹2-lakh award with half of the ₹0 owed by the assumed appellant. It models a complainant appealing the amount and excludes any separate obligation to pay costs.

### 13. The CCPA appeal guide starts the period at receipt of a specific copy

Section 24 provides 30 days to appeal specified Central Consumer Protection Authority orders, measured from receipt of the order. The e-Jagriti guide and its checklist use receipt of the free certified copy. If a valid communication of the order precedes delivery of that copy, the guide can give a later deadline than a receipt-based reading of the section. [Section 24](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=16) · [CCPA appeal guide](https://e-jagriti.gov.in/help-docs/ccpa)

**Lean.** `the_ccpa_guide_can_start_the_clock_after_receipt_of_the_order` places a filing 35 days after the assumed first receipt and 25 days after the certified copy. It assumes the earlier delivery qualifies as receipt under section 24 and leaves the effect of the means of service open.

### 14. The second-appeal guide gives 30 days without identifying the source of that limit

The e-Jagriti second-appeal guide specifies 30 days from receipt of the free certified copy and cites section 51(2) and (3). Those subsections specify the substantial-question-of-law threshold and the required memorandum content. The explicit 30-day period in section 51(1) is in the provision covering the State Commission's original orders. Rule 14(4) refers generally to the period stated in section 51. The source of the guide's clock for the distinct second-appeal route remains unclear from those provisions. [Second-appeal guide](https://e-jagriti.gov.in/help-docs/sa) · [Section 51](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=24) · [Rule 14(4)](https://consumeraffairs.gov.in/public/upload/files/Consumer%20Commission%20Rules%20%26%20General%20Rules_1732703661.pdf#page=14)

**Lean.** `section_51_states_the_first_appeal_period_and_leaves_the_second_appeal_period_unstated` checks the presence of the period in subsection (1) and its absence in subsection (2) against the portal statement. It leaves the applicable limit under other law and decisions open.

### 15. The execution appeal guide replaces the printed order-date trigger with a receipt date

Section 73(3) gives 30 days from the date of the order in an appeal against a penalty for non-compliance. The execution appeal guide instead measures from receipt of the free certified State Commission order. The statute expressly allows condonation for sufficient cause. Decisions concerning other appeal provisions distinguish a pronouncement from communication of the completed order. The discrepancy here is between the guide and the text of this particular section. [Section 73](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=29) · [Execution appeal guide](https://e-jagriti.gov.in/help-docs/ae) · [Supreme Court on communication of orders](https://api.sci.gov.in/supremecourt/2025/12480/12480_2025_13_26_60901_Judgement_15-Apr-2025.pdf#page=9)

**Lean.** `the_execution_appeal_guide_uses_delivery_instead_of_the_printed_order_date` tests a filing 34 days after the order and 27 days after delivery of the certified copy. It compares the printed clocks and leaves the legally operative date and any condonation open.

### 16. Goa's general appeal answer gives 30 days before listing the District appeal's 45 days

The Goa consumer affairs FAQ initially gives aggrieved consumers a general 30-day period from the order. The same answer correctly gives 45 days in its next line for District Commission appeals. Section 41 supplies the 45 days and a sufficient-cause proviso. The general sentence can suggest an earlier deadline to a District Commission litigant. [Goa FAQ](https://goacivilsupplies.gov.in/faq/) · [Section 41](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=22)

**Lean.** `the_general_goa_appeal_period_is_shorter_than_the_district_appeal_period` checks a day-40 appeal against both numbers. It assumes the order and the start date are the same in both readings.

### 17. Goa's general Supreme Court appeal guidance omits the limits in section 67

The same Goa answer gives an appeal to the Supreme Court against a National Commission order without identifying how the National Commission acted. The statutory appeal under section 67 covers orders in the two original complaint heads under section 58(1)(a)(i) and (ii). The Supreme Court distinguished that route from National Commission appellate and revisional orders in *Universal Sompo*. Section 73 separately governs appeals against non-compliance penalties. [Goa FAQ](https://goacivilsupplies.gov.in/faq/) · [Section 67](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=28) · [Section 73](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=29) · [*Universal Sompo*](https://api.sci.gov.in/supremecourt/2023/10076/10076_2023_1_1501_45411_Judgement_26-Jul-2023.pdf)

**Lean.** `the_goa_faqs_general_supreme_court_route_exceeds_section_67` compares an original complaint order with a National Commission order passed in appeal. It holds the statutory route fixed and leaves constitutional review and other specific routes open.

### 18. Delhi's current enforcement FAQ still identifies the 1986 Act sections

The Delhi FAQ directs parties seeking implementation of District or State Commission orders to sections 25 and 27. Those were the execution and penalty routes under the 1986 Act. Under the 2019 Act, sections 71 and 72 provide for enforcement and penalties for non-compliance. The current sections 25 and 27 instead deal with Central Authority grants and annual reports. The earlier statute still matters for proceedings preserved under the transition. [Delhi enforcement FAQ](https://scdrc.delhi.gov.in/faqs) · [Current sections 25–27](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=16) · [Enforcement and penalties](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=29) · [Supreme Court on pending consumer proceedings](https://api.sci.gov.in/supremecourt/2020/24527/24527_2020_36_1501_26993_Judgement_16-Mar-2021.pdf#page=80)

**Lean.** `the_delhi_faq_directs_enforcement_to_the_previous_acts_sections` compares the two sets of section numbers. It concerns a Commission order under the 2019 Act and leaves the transition and remedy for a particular judgment open.

### 19. Three entries in the Department's rules catalogue deliver different instruments

The Department's consumer-protection rules index points the Central Authority annual-report label to the 2021 Commission jurisdiction Gazette. Its Direct Selling amendment label opens the National Commission Group A recruitment rules. The search, seizure and compounding label opens the Central Authority annual-report rules. The titles on the documents confirm the three mismatches. The [source manifest](data/consumer-commission-procedure/sources.csv) records the link targets and the intended publications. [Department catalogue](https://consumeraffairs.gov.in/pages/consumer-protection-acts) · [Intended direct-selling amendment](https://egazette.gov.in/WriteReadData/2023/246732.pdf#page=2)

**Lean.** `three_ministry_catalogue_labels_open_different_gazette_instruments` checks the three label-to-document pairs captured in the index. It assumes the sampled index and published PDF titles. It leaves the availability of correct copies through other routes open.

### 20. The Supreme Court corrected a drafting omission in the former attachment provision

Section 25(1) of the 1986 Act described attachment for failure to comply with an interim order. In *Palm Groves*, the Supreme Court found that reading the provision literally left an enforcement gap and construed it to cover any order. It also read in enforcement as a civil decree under Order XXI. The 2019 Act expressly provides for enforcement of every Commission order as a decree. The finding concerns the printed 1986 provision and the Court's construction in proceedings governed by that Act. [*Palm Groves*, 2025 INSC 1023](https://api.sci.gov.in/supremecourt/2019/39913/39913_2019_15_1501_63541_Judgement_22-Aug-2025.pdf#page=67) · [2019 Act section 71](https://egazette.gov.in/WriteReadData/2019/210422.pdf#page=29)

**Lean.** `the_supreme_court_read_the_former_attachment_provision_to_include_final_orders` compares the categories in the printed phrase and the Court's reading. It assumes the judgment's construction and leaves the prerequisites for attachment in a particular proceeding open.

## Coverage and replay

The [source manifest](data/consumer-commission-procedure/sources.csv) identifies 25 PDFs and five public HTML sources. The [PDF inventory](data/consumer-commission-procedure/pdf-coverage.csv) covers 160 selected pages, including three image pages read from the rendered corrigendum and the two intended catalogue documents. The [numbered inventory](data/consumer-commission-procedure/numbered-units.csv) locates all 107 sections of the original 2019 Act, 18 commission rules, 26 procedure regulations, seven mediation rules and 13 mediation regulations. The original Gazette is read with the commencement orders, the corrigendum and later rules. The [e-Jagriti asset manifest](data/consumer-commission-procedure/portal-assets.csv) records the deployed public text used to replay the wording checks. The portal pages were also read in the browser. [Portal help](https://e-jagriti.gov.in/help-docs)

The [wording replay](data/consumer-commission-procedure/checked-anchors.csv) checks 56 locations, and the [catalogue replay](data/consumer-commission-procedure/catalogue-links.csv) checks three labels and their current destinations. The [corpus screen](data/consumer-commission-procedure/corpus-coverage.csv) covered 96,813 Act sections, regulator records and Gazette texts, with [227 documents matching the subject terms](data/consumer-commission-procedure/corpus-mentions.csv). The screen supplements the [earlier nationwide detector run](EXPANDED-AUDIT.md#coverage-and-detector-results). The complaint procedure findings concern the listed instruments and published guidance.

Use the [expanded audit instructions](EXPANDED-AUDIT.md#reproduce) to extract the pinned corpus. Save sources and the portal asset under the names in the two manifests. Digests identify the checked revisions. Open the image pages to read the three documents without selectable text. On macOS, extract the selectable text and replay the six generated CSVs as follows.

```sh
swiftc vulnerabilities/tools/extract_paginated_pdf_text.swift -o extract-consumer-pdfs
./extract-consumer-pdfs consumer-sources/*.pdf
python3 vulnerabilities/tools/scan_consumer_commission_procedure.py \
  india-legislation consumer-sources vulnerabilities/data/consumer-commission-procedure consumer-results
```

Build `IndiaConsumerCommissionProcedure.lean` with the Global Law Lean setup in the [first audit](README.md#reproduce-the-flags). The individual findings state the assumptions and legal questions left open by each theorem.
