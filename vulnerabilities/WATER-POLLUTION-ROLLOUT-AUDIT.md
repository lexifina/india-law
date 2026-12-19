# Water pollution amendment and state adoption

This pass records thirteen findings from the Water (Prevention and Control of Pollution) Amendment Act, 2024, state adoption notices, and the consent, adjudication and Fund instruments. The review date is 9 December 2026. The [Lean module](lean/IndiaWaterPollutionRollout.lean) records one theorem per finding. [Enacted amendment](https://egazette.gov.in/WriteReadData/2024/252144.pdf) · [Ministry annual report](https://moef.gov.in/uploads/pdf-uploads/Nitin_Rev_4.pdf#page=23)

## Adoption and territorial reach

### 1. Executive notices sometimes use dates later than the Assembly resolution

Section 1(3) makes the amendment effective in later-adopting states on the date of adoption under Article 252. Both Houses in Andhra Pradesh passed the resolution on 20 August 2026. G.O.Ms.No.47, dated 11 September, directs adoption with immediate effect. Meghalaya’s Gazette records Assembly passage on 5 March 2025 and makes the executive notice effective on Gazette publication on 24 April. Bihar’s notice similarly uses the notification date and records Assembly and Council votes on 25 and 26 March. The available Bihar copy has a blank operative dateline and a signed routing endorsement dated 11 April. Haryana and Uttar Pradesh expressly identify the dates of legislative adoption as the effective dates despite later publication. These distinctions matter when selecting the applicable version for conduct between the resolution and the later notice. [Act, section 1](https://egazette.gov.in/WriteReadData/2024/252144.pdf#page=2) · [Article 252](https://www.legislative.gov.in/static/uploads/2025/08/b9a933fb88c0a5afba254256bc55a3f0.pdf#page=178) · [Andhra Pradesh order](https://www.simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uLzE1MDkyMDI2X0VIU18wNC5wZGY%3D#page=2) · [Meghalaya notice and certification](https://megpns.gov.in/gazette/2025/04/24-04-25-IIA.pdf#page=34) · [Bihar notice](https://www.legalitysimplified.com/wp-content/uploads/2025/04/Bihar-Govt.-issued-a-notification-to-adopt-the-Water-Prevention-and-Control-of-Pollution-Amendment-Act-2024-enacted-by-the-Parliament-in-the-State-of-Bihar-April292025.pdf#page=1) · [Haryana Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-11-24.Ordinary_S-O-58-C-A-6-1974-2026/) · [Uttar Pradesh Gazette](https://dpsup.up.gov.in/app/writereaddata/UploadGazette/corrigendum/pdf/C_202510161519246717.pdf)

**Lean.** `legislative_and_executive_readings_cover_different_days` checks a day between the dates in each of Andhra Pradesh and Meghalaya. It assumes the two readings of each state record and leaves the legally controlling date to interpretation of the Act and Constitution.

### 2. Two implementation instruments print the wrong Act years

West Bengal’s July 2025 notice correctly identifies the Water Amendment Act, 2024 in its recitals. Its operative sentence retains Act No. 5 of 2024 and calls the instrument an Amendment Act of 1974. The Central Government’s 12 November 2024 adjudicating-officer appointment gives the principal Water Act its correct year in the title and identifies it parenthetically as Act 6 of 1981. The principal Water Act is Act 6 of 1974. The titles, case file and substantive sections provide other ways to identify the intended laws. [West Bengal Gazette](https://www.wbpcb.gov.in/files/Tu-06-2025-06-31-05Notification_170725%20on%20Water%20Act%202024.pdf#page=1) · [Appointment order](https://ospcbwebsite.orsac.in/admin/data/ckeditor/images/190520263803257742_015_Order_Section_45B_Water_Act-1974.pdf#page=1) · [Enacted Acts](https://egazette.gov.in/WriteReadData/2024/252144.pdf#page=1)

**Lean.** `the_two_implementation_notices_keep_act_numbers_with_wrong_years` checks the two Act-number and year pairs. It assumes the printed wording and leaves the validity of decisions made under either instrument open.

### 3. Karnataka’s published penalty table includes a provision its Board reported as inapplicable

The Karnataka investment portal’s Pollution Control Board penalty table lists Water Act section 45E, including the new offence concerning non-payment of an imposed penalty. Section 45E was inserted by Act 5 of 2024. In the Union ministry's 2–4 November 2026 appraisal minutes, the Karnataka State Pollution Control Board reports that the State had yet to adopt the amendment and would continue processing consent under the earlier Water Act. The published penalty guide and the Board’s recorded adoption status therefore point to different versions. [Karnataka penalty table](https://investkarnataka.co.in/wp-content/uploads/2025/09/Penalty-Details-KSPCB.pdf#page=1) · [Union appraisal minutes](https://environmentclearance.nic.in/writereaddata/Form-1A/Minutes/1411202610793757FinalMoM-14thEAC%28NCM%292-4NOV2026-Parivesh.pdf#page=70) · [Section 45E](https://egazette.gov.in/WriteReadData/2024/252144.pdf#page=4)

**Lean.** `the_karnataka_penalty_table_lists_an_amended_section_early` checks the table’s section label against the version recorded in the minutes. It assumes the documented adoption status and leaves enforcement against any particular party open.

### 4. The portal mandate is written more broadly than the Water Act’s delegated power

Amended Consent Guideline 16(2), made under section 27A, directs all states and Union territories to use the unified portal exclusively once it is operational. The pre-portal clause continues existing arrangements for processing applications, and the parliamentary answer describes a portal developed for all boards. Section 27A is itself subject to the 2024 amendment’s territorial rule. Karnataka’s November 2026 statement gives an example of a State Board still using the earlier Water Act procedure. The Air Act's parallel consent rules have their own enabling provision. [2026 Water Guideline 16](https://egazette.gov.in/WriteReadData/2026/269603.pdf#page=7) · [Territorial provision and section 27A](https://egazette.gov.in/WriteReadData/2024/252144.pdf#page=2) · [Parliamentary answer](https://sansad.in/getFile/loksabhaquestions/annex/187/AU3724_MjEnDz.pdf?source=pqals#page=3) · [Karnataka minutes](https://environmentclearance.nic.in/writereaddata/Form-1A/Minutes/1411202610793757FinalMoM-14thEAC%28NCM%292-4NOV2026-Parivesh.pdf#page=70)

**Lean.** `the_all_states_portal_prescription_reaches_a_state_without_section27a` applies the literal all-states instruction with the portal operating and the earlier version of the Water Act in force. It assumes Karnataka’s recorded status and leaves the effect of later adoption or separate authority open.

## Penalty and Fund procedure

### 5. A timely appeal can fall after the payment clock expires

Section 45C(2) gives an aggrieved person 60 days from receipt of the order to appeal. Section 45E(3) uses 90 days from imposition for payment before a separate non-payment offence can arise. Delayed communication of an order can leave the appeal open after the payment period expires. Section 45C(4) also requires a 10% deposit for the appeal to be entertained. The effect of a stay or other direction remains a separate question. [Water Act, sections 45C and 45E](https://egazette.gov.in/WriteReadData/2024/252144.pdf#page=4) · [Inquiry Rules, service and communication](https://egazette.gov.in/WriteReadData/2024/258578.pdf#page=6)

**Lean.** `delayed_receipt_can_leave_an_appeal_window_after_payment_is_due` uses a receipt 40 days after imposition and an appeal on day 95. It checks only the two clocks, assuming the imposition-based reading and leaving payment, stay and admission requirements open.

### 6. The inquiry rules credit penalties to section 16 of the wrong Act

Inquiry Rule 7(2) directs penalty receipts to the Fund established under 16 of the Act. Rule 2 defines the Act as the Water Act. Section 16 of the Water Act describes functions of the Central Pollution Control Board. Water Act section 45D correctly identifies the Fund through section 16 of the Environment (Protection) Act, 1986. The 2026 Fund rules also use the Environment Act address and expressly list Water Act penalties. [Rule 2](https://egazette.gov.in/WriteReadData/2024/258578.pdf#page=5) · [Rule 7](https://egazette.gov.in/WriteReadData/2024/258578.pdf#page=7) · [Water Act section 16](https://cpcb.gov.in/upload/home/water-pollution/WaterAct-1974.pdf#page=12) · [Water Act section 45D](https://egazette.gov.in/WriteReadData/2024/252144.pdf#page=4) · [2026 Fund Rules](https://egazette.gov.in/WriteReadData/2026/269414.pdf#page=14)

**Lean.** `the_inquiry_rule_and_water_act_name_different_section16_addresses` checks the two addresses under the rules’ defined meaning of the Act. It leaves the handling of an actual payment open.

### 7. The initial Water Act credit provision predates the Fund’s enabling section

Act 5 of 2024 inserted Water Act section 45D, directing the credit of penalties in the initial jurisdictions from February 2024. The Jan Vishwas commencement notice starts the Environment (Protection) Act provision that supplies section 16 on 1 April 2024. The inquiry rules followed in November and the Fund rules in January 2026. The initial Water Act text therefore referred to a new statutory Fund provision before that provision commenced. The chronology alone does not establish any penalty collection in the interval. [Water amendment commencement and application](https://egazette.gov.in/WriteReadData/2024/252144.pdf#page=2) · [Water Act section 45D](https://egazette.gov.in/WriteReadData/2024/252144.pdf#page=4) · [Environment Act commencement](https://egazette.gov.in/WriteReadData/2023/249517.pdf#page=1) · [Fund Rules](https://egazette.gov.in/WriteReadData/2026/269414.pdf#page=13)

**Lean.** `the_water_credit_provision_precedes_the_environment_fund_provision` gives a day on which the initial Water Act credit provision had commenced and the Environment Act Fund provision had yet to commence. It assumes the enacted dates and leaves actual collection and administration open.

### 8. The Fund rules refer to a local legislature some covered Union territories lack

Fund Rule 5(2)–(3) directs the territorial share through a State consolidated fund and reserve fund in the State public accounts. Rule 7(2) directs a Union territory administration to replicate the reporting process and lay reports before its respective State Legislature. Act 5 of 2024 includes all Union territories initially. The Comptroller and Auditor-General identifies Andaman and Nicobar Islands, among others, as having no legislature and receiving appropriations through the Union budget. That territory has no local legislature for the printed reporting instruction. Its accounts can still be presented through the ordinary Union process. [Fund provisions on remittance and reporting](https://egazette.gov.in/WriteReadData/2026/269414.pdf#page=15) · [Article 266](https://www.legislative.gov.in/static/uploads/2025/08/b9a933fb88c0a5afba254256bc55a3f0.pdf#page=183) · [CAG report](https://cag.gov.in/webroot/uploads/download_audit_report/2025/Report-No.-22-of-2025_CAO-%28Civil%29_English-%2803-10-2025%29-06943aa88578c10.37125079.pdf#page=19)

**Lean.** `fund_reporting_names_a_local_legislature_a_covered_territory_lacks` checks coverage, the printed reporting recipient and the absence of a local legislature for one documented territory. It leaves financial routing and Parliament’s reporting practice open.

### 9. A government office purchase can fall into both Fund lists

Fund Rule 3(1)(k) lists necessary office equipment and furniture for a project management unit as administrative expenses, subject to the five-percent ceiling. Rule 3(2)(d) prohibits Fund purchases of office equipment and furniture for government offices. Rule 6 requires units at the Centre and in the states or Union territories. Equipment for a unit housed in a government office can therefore meet the description in both clauses. Interpreting the unit-specific language as a limited permission could reconcile the text. [Fund Rule 3](https://egazette.gov.in/WriteReadData/2026/269414.pdf#page=14) · [Fund Rule 6](https://egazette.gov.in/WriteReadData/2026/269414.pdf#page=15)

**Lean.** `necessary_equipment_for_a_government_project_unit_office_matches_both_rules` gives a purchase necessary to a unit, within the ceiling and for a government office. It checks the two printed classifications, assuming the office arrangement in the example.

## Consent and environmental clearance

### 10. The cancellation sentence still relies on an expiry date for consent that can remain in force indefinitely

The January 2026 amendment makes consent to operate valid until cancelled under paragraph 13. It deletes the refusal-of-renewal words from paragraph 13(1) and leaves the provision that the Board may cancel before expiry of the period for which consent was granted. Paragraph 5 uses separate periods for fee payments. A new operating consent with no expiry date cannot use the retained expiry as a time boundary on a literal reading. Paragraph 13(2) still lists cancellation grounds, and the Water Act retains its independent powers. [2026 paragraph 4 amendment](https://egazette.gov.in/WriteReadData/2026/269603.pdf#page=5) · [Amendments to paragraph 13](https://egazette.gov.in/WriteReadData/2026/269603.pdf#page=7) · [Original paragraph 13](https://egazette.gov.in/WriteReadData/2025/260660.pdf#page=36)

**Lean.** `an_indefinite_consent_lacks_the_date_used_in_the_cancellation_sentence` checks that an uncancelled consent remains operative under the first clause and gives no date for the second comparison. It assumes a consent with no stated expiry and leaves construction of the cancellation power open.

### 11. The fee increase rule still cites the subparagraph that used to contain the ceiling

Paragraph 5(3) permits increases only within the ceiling prescribed in paragraph 5(1). The 2026 amendment replaced paragraph 5(1) with a provision for one-time operating fees and their payment periods. It contains no reference to the Schedule II ceiling. Paragraph 5(2) still expressly identifies the schedule amounts as the upper limit. The amount rule can be found in the same paragraph, and the internal locator in paragraph 5(3) points to the replaced text. [Earlier paragraph 5](https://egazette.gov.in/WriteReadData/2025/260660.pdf#page=33) · [2026 paragraph 5 amendments](https://egazette.gov.in/WriteReadData/2026/269603.pdf#page=6)

**Lean.** `the_fee_increase_citation_still_points_to_the_replaced_ceiling` checks the printed subparagraph number against the provision where the Schedule II ceiling remains. It assumes the consolidated wording and leaves validity of any particular fee schedule open.

### 12. The establishment table loses its express deadline for refusal

Paragraph 8(1) requires grant or refusal within the period in its table. The 2025 first row expressly covered both outcomes for consent to establish and gave 60, 45 and 30 days for the listed categories. The 2026 amendment removes refusal from that row and leaves both the general instruction and paragraph 13’s refusal procedure. A refusal for an establishment application can be assigned the category’s period through the general instruction, while the amended row by itself lists only grant. [Original table and general instruction](https://egazette.gov.in/WriteReadData/2025/260660.pdf#page=33) · [Amendment paragraph 8](https://egazette.gov.in/WriteReadData/2026/269603.pdf#page=6) · [Refusal procedure](https://egazette.gov.in/WriteReadData/2025/260660.pdf#page=36)

**Lean.** `the_amended_establishment_row_leaves_out_the_refusal_deadline` checks the old and new row labels and the unchanged red-category number. It assumes a literal reading of the row and leaves the combined effect of paragraph 8 and the Act to interpretation.

### 13. The site-conditions clause names the appraisal committee as the imposing authority

The 2026 replacement for paragraph 9 says the appraisal committee imposes location safeguards and conditions for projects requiring environmental clearance. Paragraph 8 of the Environment Impact Assessment Notification gives the regulatory authority the decision after it considers recommendations from the relevant expert appraisal committee. It also provides for disagreement and reconsideration. The ordinary process therefore distinguishes the recommendation of conditions from their imposition in the clearance. [Water Guideline 9](https://egazette.gov.in/WriteReadData/2026/269603.pdf#page=7) · [EIA Notification, paragraph 8](https://environmentclearance.nic.in/writereaddata/EIA_Notifications/1_SO1533E_14092006.pdf#page=42)

**Lean.** `the_guidelines_attribute_conditions_to_the_eia_recommending_body` compares the two named roles in the ordinary decision procedure. It assumes a clearance subject to that procedure and leaves the effect of a particular recommendation or clearance open.

## Coverage and reproduction

The [jurisdiction register](data/water-pollution-rollout/jurisdictions.csv) covers 28 states and 8 Union territories. It records the ten initial jurisdictions, eleven dated adoption records, nine further states named as adopters in the Ministry’s annual report, Karnataka’s dated statement and five unresolved statuses. The [date comparisons](data/water-pollution-rollout/date-comparisons.csv) keep the legislative date, signature, printed Gazette and stated executive effect distinct. For Sikkim the downloaded Gazette prints 10 August 2026 even though its file identifier and the archive listing use November. The notification specifies effect from 22 July. [Sikkim Gazette](https://sikkim.gov.in/uploads/Gazette/384_20261127.pdf#page=1) · [Ministry report](https://moef.gov.in/uploads/pdf-uploads/Nitin_Rev_4.pdf#page=23)

The [numbered index](data/water-pollution-rollout/numbered-index.csv) covers all 15 amendment sections, seven inquiry rules, 18 original consent paragraphs, 16 consent-amendment paragraphs and nine Fund rules. The [form index](data/water-pollution-rollout/form-index.csv) records nine forms. The [dependency screen](data/water-pollution-rollout/dependency-candidates.csv) records references for source review, including historical and duplicate mentions. The [pinned-corpus screen](data/water-pollution-rollout/corpus-coverage.csv) searches 69,900 Act, regulator and Gazette texts and returns [151 matching documents](data/water-pollution-rollout/corpus-mentions.csv). The 20 February 2024 central corrigendum and the 2024 Karnataka republication were reviewed as controls. [Central corrigendum](https://egazette.gov.in/WriteReadData/2024/252252.pdf#page=1)

The [manifest](data/water-pollution-rollout/sources.csv) records 22 official PDFs or copies of the published instruments, the reviewed page ranges and SHA-256 hashes. The [extraction coverage](data/water-pollution-rollout/pdf-coverage.csv) gives the pages with text. The officer appointment order was also checked in its scanned image. Use India Law revision `758a0a03fcbecc8579e061fd4681f2662a2c9506` and save the PDFs under their manifest names. Run these commands from the vulnerabilities directory.

```sh
swift tools/extract_paginated_pdf_text.swift "$documents"/*.pdf
python3 tools/scan_water_pollution_rollout.py "$india_corpus" "$documents" \
  data/water-pollution-rollout/sources.csv data/water-pollution-rollout/jurisdictions.csv "$replay_output"
```

Use Lean 4.35.0 and Global Law revision `f2c98dd20ed447881b3e22f94c51c840faf89025`. From Global Law’s `lean-proofs` directory, run `lake env lean -DwarningAsError=true` with the path to `IndiaWaterPollutionRollout.lean`.
