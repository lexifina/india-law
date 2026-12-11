# Drugs, cosmetics and medical-device regulation

This pass records twenty-seven findings as of 9 December 2026. It compares the Drugs and Cosmetics Act and its commencement instruments with the current compounding rules, the July 2026 filing circular, and the amendments to the Drugs, Cosmetics and Medical Devices Rules. Findings concerning the June 2027 transition are prospective. [2026 Jan Vishwas schedule](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=13) · [Lean proofs](lean/IndiaMedicalProductsRegulation.lean)

## Statutory penalties and appeals

### 1. The AYUSH repeat provisions can reach a different branch of the same subsection

Since 1 July 2026, section 33-I(2)(a) covers the residual contravention and section 33-I(2)(b) separately covers failure to disclose under section 24 as applied by section 33H. Section 33J(c) distinguishes the prior conviction by clause, then describes the later conviction as one under that subsection in both limbs. A literal subsection-wide reading can attach the prior clause's sanction to a later conviction under the other clause. The wording in section 33J(a) and (b) separately uses the narrower clause-level reference. [Amended clauses](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=14) · [Commencement](https://egazette.gov.in/WriteReadData/2026/273752.pdf#page=2) · [Retained clauses](https://indiacode.gov.in/server/api/core/bitstreams/f775a727-4f6e-4da4-9a53-71865e8468ad/content#page=36)

**Lean.** `the_ayush_repeat_subsection_reading_can_reach_a_different_clause` checks that the later disclosure offence is in the same subsection as the earlier residual offence and belongs to a different clause. It assumes the literal subsection-wide reading and leaves its legal construction open.

### 2. The existing analyst-report penalty starts before the Act's new adjudication route

The first Jan Vishwas amendment made section 29 a liability to a monetary penalty from 31 December 2024. It inserted no adjudicating-officer provision into the Drugs and Cosmetics Act. Section 30A is due to supply a general adjudication route from 30 June 2027, when the later amendment also omits section 29. Section 32's existing trial procedure concerns offences. The Act thus gives no express matching adjudication timetable for a fresh section 29 penalty during the intervening period. This is separate from the earlier finding about repeat convictions under section 30(2). [2023 schedule, entry 6](https://egazette.gov.in/WriteReadData/2023/248047.pdf#page=11) · [2023 commencement](https://egazette.gov.in/WriteReadData/2024/253435.pdf) · [Section 32](https://indiacode.gov.in/server/api/core/bitstreams/f775a727-4f6e-4da4-9a53-71865e8468ad/content#page=28) · [New adjudication provision](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=13) · [2027 commencement](https://egazette.gov.in/WriteReadData/2026/273711.pdf#page=2) · [Earlier amendment review](AMENDMENT-REVIEW.md)

**Lean.** `the_analyst_report_penalty_precedes_the_new_adjudication_section` verifies the interval and the simultaneous future start of section 30A and omission of section 29. It leaves other legal routes and saved proceedings open.

### 3. The incoming cosmetics penalty uses confiscated value even when the administrative case yields no confiscation

Incoming section 27A(ii) sets a penalty at the higher of ₹1 lakh and three times the value of cosmetics confiscated. The ordinary confiscation route in section 31(1) starts from a conviction. Section 31(2) separately provides confiscation after a court inquiry for named grounds, including lack of standard quality. New section 30A authorises the adjudicating officer to impose a penalty and does not expressly confer that court confiscation power. A regulatory contravention with stock of ascertainable value can therefore reach the penalty stage without confiscated stock to value. [Incoming sections 27A and 30A](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=13) · [Confiscation provision](https://indiacode.gov.in/server/api/core/bitstreams/f775a727-4f6e-4da4-9a53-71865e8468ad/content#page=27)

**Lean.** `the_new_cosmetics_multiplier_can_depend_on_a_separate_confiscation` compares ₹50,000 of confiscated stock with an example where the confiscated value is treated as zero. The floor then gives ₹1 lakh and the other example gives ₹1.5 lakh. It assumes the stated valuation convention and leaves other confiscation routes open.

### 4. The sentence-publication provision still requires a conviction

Section 35 authorises publication through the convicting court after an Inspector's application. The new sanctions under sections 27A(ii) and 28A will be administrative penalties under the 30A route from June 2027. An adjudicating officer's order under that route supplies no convicting court for the section 35 mechanism. [Publication provision](https://indiacode.gov.in/server/api/core/bitstreams/f775a727-4f6e-4da4-9a53-71865e8468ad/content#page=39) · [Penalty conversions](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=13)

**Lean.** `a_cosmetics_penalty_order_is_outside_the_express_sentence_publication_trigger` checks the conviction condition against the administrative penalty and a conviction control. It leaves independent disclosure powers open.

### 5. The future adjudication section supplies an appeal period and leaves the timing of recovery unstated

Section 30A(2) gives thirty days from receipt to appeal a penalty order and subsection (5) gives sixty days from filing for disposal. Subsection (6) makes unpaid amounts recoverable as arrears of land revenue. It does not supply a payment deadline or an automatic standstill while the appeal period is open. The form and manner of appeal may be prescribed under section 33(2)(ob). [Appeal provision](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=13) · [Recovery and rule-making provisions](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=14)

**Lean.** `a_recovery_demand_can_precede_a_timely_adjudication_appeal` checks an illustrative demand on day ten and a filing on day nineteen. It assumes no separate stay or collection direction and leaves the treatment of recovery before appeal open.

### 6. The special-court provision retains the earlier bail citation

Section 36AC(3) expressly cites section 439 of the Code of Criminal Procedure, 1973. Section 483 of the Bharatiya Nagarik Suraksha Sanhita, 2023 supplies the corresponding High Court and Sessions Court bail power. The 2027 change to section 36AC(1) updates the offences listed there and leaves subsection (3)'s citation. The new Code's savings and corresponding-reference principles matter in practice. A Himachal Pradesh High Court proceeding under the Drugs and Cosmetics Act was already brought under section 483. [Act, section 36AC](https://indiacode.gov.in/server/api/core/bitstreams/f775a727-4f6e-4da4-9a53-71865e8468ad/content#page=40) · [Incoming amendments](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=15) · [New procedural code](https://www.indiacode.nic.in/bitstream/123456789/20335/1/a2023-46.pdf) · [Court proceeding](https://www.casemine.com/judgement/in/66deeb6331857f67060bac3c)

**Lean.** `the_special_court_bail_cross_reference_retains_the_earlier_section_number` compares the retained and corresponding addresses. It assumes a fresh matter under the new Code and leaves the court's power and the treatment of saved proceedings open.

## Compounding and debarment

### 7. The compounding maximum has no numerical fine ceiling for section 28

Section 32B prohibits compounding for more than the maximum fine that can be imposed under the Act for the offence. Section 28 states a minimum fine and supplies no numerical maximum. The general sentencing statute addresses fines without a stated ceiling by requiring that they be non-excessive. The 2027 amendment leaves section 28 in the compounding list. It therefore retains the compounding cap formula without a numerical maximum for this entry. [Section 28](https://indiacode.gov.in/server/api/core/bitstreams/f775a727-4f6e-4da4-9a53-71865e8468ad/content#page=26) · [Section 32B](https://indiacode.gov.in/server/api/core/bitstreams/f775a727-4f6e-4da4-9a53-71865e8468ad/content#page=28) · [2027 substitution](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=14) · [Bharatiya Nyaya Sanhita, section 8](https://www.indiacode.nic.in/bitstream/123456789/20062/1/a2023-45.pdf#page=20)

**Lean.** `the_future_compounding_list_retains_a_provision_with_no_numeric_fine_ceiling` checks continued eligibility in the list and the absence of an express number for the fine ceiling. It leaves the application of general sentencing and court-jurisdiction limits open.

### 8. Withdrawal of immunity cites the automatic-withdrawal paragraph as its grant source

Compounding rule 6 grants immunity. Rule 7(1) withdraws it automatically for nonpayment or breach of conditions. Rule 7(2) allows withdrawal on later discovery of concealment or false evidence and describes the immunity as granted under the preceding sub-rule. The preceding sub-rule provides for withdrawal. [Compounding Rules, rules 6–7](https://egazette.gov.in/WriteReadData/2025/262711.pdf#page=6)

**Lean.** `the_withdrawal_paragraph_points_to_withdrawal_instead_of_the_grant_rule` checks the two rule numbers. It assumes the printed reference and leaves a corrective construction of rule 7(2) open.

### 9. The payment rule and automatic withdrawal can use different time limits

Rule 5(5) gives the applicant thirty days from receipt of the order to pay and provide proof. Rule 7(1) withdraws immunity for nonpayment within the time stated in the order. A shorter deadline written in the order would place some payments inside the rule 5 period and outside the stated order period. [Compounding Rules, rules 5(5) and 7(1)](https://egazette.gov.in/WriteReadData/2025/262711.pdf#page=6)

**Lean.** `the_compounding_order_clock_can_expire_within_the_rules_payment_period` uses an order with a twenty-day deadline and a payment on day twenty-five. It assumes both intervals start on receipt and leaves the validity of a shorter ordered deadline open.

### 10. The compounding procedure measures the reporting month from a different event

Rule 5(2) starts the reporting authority's month on receipt of the compounding authority's communication. The January CDSCO procedure and its flowchart instead describe a month from receipt of the application. The procedure itself places the call for a report after application handling. The dates can differ when processing takes several days. [Compounding Rules, rule 5(2)](https://egazette.gov.in/WriteReadData/2025/262711.pdf#page=6) · [CDSCO procedure, paragraphs 5.1.2–5.1.5](https://cdsco.gov.in/opencms/resources/UploadCDSCOWeb/2018/UploadPublic_NoticesFiles/SoP%20-%20Compounding%20of%20Offences%20Rules%2C%202025.pdf#page=2)

**Lean.** `the_report_deadline_can_move_when_the_request_follows_the_application` assumes a seven-day difference between the two receipts and illustrates it with a thirty-one-day month. It compares the two end dates without assuming any extension.

### 11. The July circular can direct a state-collected sample in a central case to two authorities

Paragraph 3 of the signed July circular sends a matter to the Central Compounding Authority if a CDSCO inspector drew the sample or the offence concerns the Central Licensing Authority's jurisdiction. Paragraph 4 instead says to determine the authority by who drew the sample and sends a state inspector's sample to the state authority. Where a state inspector draws a sample in a central licensing matter, the two paragraphs give different directions. The circular also provides for return or rejection of filings made to an authority without jurisdiction. [Signed circular, paragraphs 1–5](https://www.simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL0NpcmN1bGFyIG9uIENsYXJpZmljYXRpb24gcmVnYXJkaW5nIFN1Ym1pc3Npb24gb2YgQXBwbGljYXRpb25zIHVuZGVyIFJ1bGUgNCBvZiB0aGUgRHJ1Z3MgYW5kIENvc21ldGljcyAoQ29tcG91bmRpbmcgb2YgT2ZmZW5jZXMpIFJ1bGVzLCAyMDI1LnBkZg==) · [CDSCO publication index](https://cdsco.gov.in/opencms/opencms/en/Notifications/Circulars/)

**Lean.** `the_compounding_circular_can_assign_a_state_sample_in_a_central_case_two_ways` checks the two resulting authorities in that mixed case. It assumes each sentence is read on its own terms and leaves priority and any applicable court order open.

### 12. One of the seven 2026 debarment rules omits an express appeal

G.S.R. 706(E) inserts seven debarment rules. Rules 29B, 66B, 84F, 93A, 122Q and 150L each provide a thirty-day appeal from receipt of the order. Rule 122DBA grants the power to debar and ends without the matching appeal paragraph. [Debarment rules, pages 5–6](https://egazette.gov.in/WriteReadData/2026/275233.pdf#page=5)

**Lean.** `one_new_debarment_rule_lacks_the_appeal_paragraph_printed_in_the_others` checks the set difference between the enacted rules and those that print the appeal paragraph. It leaves any separate statutory or judicial review route open.

### 13. The debarment power identifies more parties than its appeal paragraph

Rule 66B(1), like several of the new clauses, refers to the applicant and to another person acting on that person's behalf. The appeal clause refers to an aggrieved applicant. If the order directly debars an agent, a strictly applicant-only reading gives the agent no express standing under that appeal paragraph. [Rule 66B](https://egazette.gov.in/WriteReadData/2026/275233.pdf#page=5)

**Lean.** `the_debarment_power_names_a_representative_the_appeal_paragraph_does_not_name` compares the printed roles. It assumes a representative is the person directly affected and leaves any wider reading of applicant open.

### 14. The CDSCO catalogue lists two wholesale forms absent from the enacted supervision changes

The CDSCO Gazette index describes G.S.R. 135(E) as changing licence conditions for Forms 20B, 20BB, 21B and 21BB and adding the competent person's name in Form 20G. The enacted Schedule A amendment names Forms 20B, 20G and 21B. The catalogue makes the two additional forms look amended by this instrument. [CDSCO Gazette index](https://cdsco.gov.in/opencms/opencms/en/Notifications/Gazette-Notifications) · [Enacted Schedule A amendments, pages 3–4](https://egazette.gov.in/WriteReadData/2026/270343.pdf#page=3)

**Lean.** `the_catalogue_names_two_more_forms_than_the_final_competent_person_clauses` checks the printed form lists for this instrument. It leaves requirements imposed by other rules and instruments open.

## Medical-device rules and fees

### 15. The Health Ministry announces a loan-licence exemption that the device amendment does not expressly create

The 24 August release states that manufacturers outsourcing sterilisation to a licensed facility no longer need a separate loan licence for that activity. G.S.R. 743(E) changes definitions, labels and testing fees. It adds a requirement to identify the licensed facility on the device label. The underlying loan-licence provisions in rules 20, 21 and 25 continue to use their existing text, and the August amendment contains no express exemption from them. An independent regulatory review identified the same distinction. [Ministry release](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2302665&reg=48&lang=2) · [G.S.R. 743(E)](https://egazette.gov.in/WriteReadData/2026/275637.pdf#page=4) · [Medical Devices Rules, rules 20–25](https://static.investindia.gov.in/s3fs-public/2018-09/india-medical-devices-rules-2017.pdf#page=6) · [Independent reading](https://meddeviceguide.com/blog/india-cdsco-gsr-743e-outsourced-sterilization-label-ninth-schedule-2026-guide)

**Lean.** `the_device_amendment_leaves_the_loan_licence_rules_outside_its_operative_list` checks whether the amendment names the three underlying loan-licence rules. It leaves the authority's construction of a particular outsourcing arrangement open.

### 16. The label deferral names the general new requirement beneath a small-device change

Amending clause 4 introduces rule 44(p), which concerns devices manufactured with outsourced sterilisation. Clause 5 updates the cross-reference in rule 44(o), which concerns devices too small for legible printing of the full information. The six-month deferral sits beneath that cross-reference change and refers to compliance with clause (p) generally. The placement and the words of the proviso suggest different scopes for the deferral. [Original rule 44(o)](https://static.investindia.gov.in/s3fs-public/2018-09/india-medical-devices-rules-2017.pdf#page=13) · [Amending clauses 4–5](https://egazette.gov.in/WriteReadData/2026/275637.pdf#page=4)

**Lean.** `the_label_deferral_names_the_new_general_clause_and_sits_with_the_small_device_cross_reference` checks the stated target and where the proviso appears. It leaves whether placement limits the plain wording open.

### 17. Two new testing schedules state an annual increase without specifying the first increase date

The new Ninth Schedule for devices and the revised Drugs Rules Schedules B and B(1) provide automatic annual fee increases of five per cent. The instruments specify when each starts to apply. The increase provisions do not say whether the first annual increase is measured from that start, a calendar boundary or a financial-year boundary. A payment early in the following year could be calculated using different rates under those readings. [Medical-device fee schedule](https://egazette.gov.in/WriteReadData/2026/275637.pdf#page=5) · [Drugs fee schedules, pages 19–20](https://egazette.gov.in/WriteReadData/2026/272962.pdf#page=19)

**Lean.** `annual_fee_cycles_can_give_different_first_increase_dates` compares hypothetical first calendar and anniversary increases for the device schedule. It assumes the stated example dates and leaves the applicable administrative cycle and rounding open.

### 18. The EU addition changes the no-predicate-device permission rule and leaves the earlier import provision as a separate test

G.S.R. 744(E) adds EU countries to the fourth proviso of rule 63(1), for permission to import or manufacture a device without a predicate. Rule 36(3) already included EU countries in its import-licence list. The no-predicate proviso separately calls for at least two years of marketing and satisfaction of the authority on the stated evidence. Rule 36(6) still directs the reader to the prior-permission process for investigational devices. An EU free-sale certificate within rule 36(3) and the evidence under rule 63(1) therefore answer different questions. [Original import rule](https://static.investindia.gov.in/s3fs-public/2018-09/india-medical-devices-rules-2017.pdf#page=11) · [No-predicate provision](https://static.investindia.gov.in/s3fs-public/2018-09/india-medical-devices-rules-2017.pdf#page=18) · [August amendment](https://egazette.gov.in/WriteReadData/2026/275639.pdf#page=3)

**Lean.** `the_eu_insertion_changes_the_permission_list_a_separate_import_list_already_includes` checks the EU's presence in the three versions of the two lists. The conditions for a particular device require separate evidence.

### 19. The device information response period can extend beyond the decision clock

Under rule 63(2), the Central Licensing Authority decides an application within 120 days from filing, with up to thirty further days. It can request information within that interval, and the applicant is given up to ninety days from intimation before the specified rejection test applies. The text supplies no express pause in the first clock while the applicant is responding. [Rule 63(2)](https://static.investindia.gov.in/s3fs-public/2018-09/india-medical-devices-rules-2017.pdf#page=19)

**Lean.** `the_device_information_reply_can_be_timely_after_the_longest_permission_clock` uses a request on day 110 and an applicant reply on day 170. It checks both clocks without assuming a suspension of the decision period.

### 20. The no-predicate appeal rule sets a disposal deadline and gives no express filing period

Rule 63(3) allows an appeal when permission is rejected or the prescribed decision period expires. It gives the Central Government sixty days from appeal to decide. The paragraph gives no period for filing the appeal. The separate import-licence appeal provision in rule 36(2) expressly gives the applicant forty-five days. [Rule 63(3)](https://static.investindia.gov.in/s3fs-public/2018-09/india-medical-devices-rules-2017.pdf#page=19) · [Rule 36(2)](https://static.investindia.gov.in/s3fs-public/2018-09/india-medical-devices-rules-2017.pdf#page=11)

**Lean.** `the_no_predicate_appeal_rule_supplies_a_disposal_period_only` checks the two express durations in rule 63(3). It leaves any generally applicable limitation period open.

### 21. The government laboratory heading is narrower than the retained designation power

G.S.R. 744(E) renames rule 19 to refer to government medical-device testing laboratories. Rule 19(2) still allows the Central Government to designate any laboratory that has the facilities and required accreditation. The designation power can reach a non-government laboratory. The marginal heading does not express that scope. [Rule 19(2)](https://static.investindia.gov.in/s3fs-public/2018-09/india-medical-devices-rules-2017.pdf#page=6) · [New heading](https://egazette.gov.in/WriteReadData/2026/275639.pdf#page=3)

**Lean.** `the_device_testing_lab_heading_can_be_narrower_than_the_retained_designation_power` compares the heading's wording with the case of a qualifying external laboratory under the retained power. It assumes the laboratory meets the requirements and does not identify any particular designation.

## Cosmetics licences and import documents

### 22. The new suspension appeal is measured from the order date while the refusal appeal is measured from receipt

Rule 31A(2), inserted in 2025, gives a holder ninety days from the order to appeal a suspension or cancellation. Rule 29 gives ninety days from receipt for an appeal against refusal of a manufacturing licence. Delayed communication can put otherwise comparable domestic appeal filings on opposite sides of the deadlines. [New rule 31A](https://egazette.gov.in/WriteReadData/2025/265135.pdf#page=5) · [Original rule 29](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/gazette/2020/12/16/CG-DL-E-16122020-223714.md)

**Lean.** `a_cosmetics_appeal_can_be_late_from_order_and_timely_from_receipt` assumes twenty days between the order and receipt, and a filing on day 100. It checks the two ninety-day clocks and leaves available relief open.

### 23. The derivative import-number cancellation clause supplies no express appeal

Rule 16 provides an express appeal against suspension or cancellation of the main COS-2 import registration certificate. Rule 17(4) gives the Central Licensing Authority a separate power to suspend or cancel the derivative COS-4A number. It provides for a show-cause opportunity and a reasoned order, without an appeal paragraph. [Rules 16 and 17](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/gazette/2020/12/16/CG-DL-E-16122020-223714.md) · [2025 amendment](https://egazette.gov.in/WriteReadData/2025/265135.pdf)

**Lean.** `the_derivative_import_number_is_absent_from_the_express_cancellation_appeals` checks the printed credential types in the sampled cancellation routes. It leaves judicial review and any wider construction of the main appeal provision open.

### 24. A derivative import number can show remaining time after the underlying registration ends

Rule 17 creates COS-4A for cosmetics already registered under rule 13. Rule 17(3) gives its own three-year term unless it is suspended or cancelled. The form conditions require the importer to report deletion of a product from the original registration. Those provisions supply no express automatic change to a still-dated derivative number when the underlying COS-2 ends. Rule 12's registration requirement continues to apply to the product. [Rules 12–17 and Form COS-4A](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/gazette/2020/12/16/CG-DL-E-16122020-223714.md) · [2026 judgment quoting the import rules](https://medicaldialogues.in/pdf_upload/2026/03/15/2001000095720267-333080.pdf#page=26)

**Lean.** `a_derivative_cosmetics_number_can_show_remaining_time_after_its_source_is_cancelled` checks a hypothetical later end date on the derivative document after cancellation of the source registration. It concerns the document's stated period and leaves the regulator's handling of a particular record open.

### 25. The prescribed cosmetic import certificate has a fixed end field despite retention-based perpetual validity

Rule 14 gives a COS-2 registration perpetual validity subject to the five-year retention fee and applicable suspension or cancellation. The prescribed Form COS-2 instead contains a fixed date range. CDSCO has published a product cancellation entry describing a July 2024 certificate as valid until July 2029. A fixed date on the certificate can therefore be read as expiry even where the rule uses the date for the retention cycle. [Rule 14 and Form COS-2](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/gazette/2020/12/16/CG-DL-E-16122020-223714.md) · [CDSCO cancellation catalogue](https://www.cdsco.gov.in/opencms/en/Cosmetics/cosmetics/)

**Lean.** `the_perpetual_cosmetics_import_rule_coexists_with_a_fixed_end_field` checks the two express features. It leaves how CDSCO may label a particular retention date and the consequence of a late fee payment open.

### 26. The cosmetic certificate caps continuity after a change in constitution while the rule follows the pending decision

Rule 15(1) provides for a fresh COS-2 application within 180 days of a change in constitution and deems the existing registration valid until the new registration issues or the Central Licensing Authority rejects the application. Condition 4 of Form COS-2 says the existing registration is deemed valid for at most 180 days from the change unless a fresh certificate is obtained meanwhile. An application filed on time can still be pending on day 195. [Rule 15 and Form COS-2 condition 4](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/gazette/2020/12/16/CG-DL-E-16122020-223714.md)

**Lean.** `pending_cosmetics_registration_can_outlast_the_forms_constitution_change_limit` assumes a later decision on day 210. It checks that the certificate's cap has passed on day 195 while the decision is still pending. It leaves the rule and form's legal priority open.

### 27. The cosmetic certificate allows thirty days to notify changes that the rule requires within fifteen

Rule 15(2) gives fifteen days to notify the Central Licensing Authority of changes to labelling, composition, testing or specifications. Condition 3 of Form COS-2 gives thirty days for overlapping changes and also mentions changes to documentation. For one of the shared changes, a notification on day twenty satisfies the certificate period and misses the rule period. [Rule 15(2) and Form COS-2 condition 3](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/gazette/2020/12/16/CG-DL-E-16122020-223714.md)

**Lean.** `a_cosmetics_change_notice_can_fit_the_certificate_period_after_the_rule_period` checks the two stated intervals for one change with the same starting day. It leaves interpretation of the certificate and any administrative relief open.

## Evidence and replay

The [source manifest](data/medical-products-regulation/sources.csv) records 114 selected pages from 20 PDFs and three saved text sources. The [clause inventory](data/medical-products-regulation/numbered-units.csv) locates 72 statutory and regulatory entries. The [source anchors](data/medical-products-regulation/checked-anchors.csv) cover 70 searchable passages, and the [manual evidence](data/medical-products-regulation/manual-evidence.csv) records 18 observations. The [debarment inventory](data/medical-products-regulation/debarment-appeal-inventory.csv) replays the comparison of the seven enacted rules.

The [corpus screen](data/medical-products-regulation/corpus-coverage.csv) checked 96,813 records and found 37 topic-check matches in [29 distinct documents](data/medical-products-regulation/corpus-mentions.csv). These matches guide source review. They supplement the [nationwide detector run](EXPANDED-AUDIT.md#coverage-and-detector-results).

Use the [expanded audit instructions](EXPANDED-AUDIT.md#reproduce) to extract the India Law corpus. Save the sources under the filenames in the manifest. The unrecovered Cosmetics Rules PDF is represented by the pinned Gazette transcription. The CDSCO compounding procedure and catalogue descriptions were checked online. On macOS, extract selectable text and replay the evidence tables as follows.

```sh
swiftc vulnerabilities/tools/extract_paginated_pdf_text.swift -o extract-medical-products-pdfs
./extract-medical-products-pdfs medical-products-sources/*.pdf
python3 vulnerabilities/tools/scan_medical_products_regulation.py \
  india-legislation medical-products-sources vulnerabilities/data/medical-products-regulation medical-products-results
```

Build `IndiaMedicalProductsRegulation.lean` using the [Global Law setup](README.md#reproduce-the-flags). Each finding gives the premises and limits of its proof.
