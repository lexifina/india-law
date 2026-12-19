# Civil aviation transition under the 2024 Act

The Bharatiya Vayuyan Adhiniyam, 2024 took effect on 1 January 2025. Section 43 repealed the Aircraft Act, 1934 and preserved compatible instruments and prior actions. That saving kept the Aircraft Rules, 1937 in use during the transition. The final Bharatiya Vayuyan Niyam, 2026, G.S.R. 957(E), sets its own start date of **1 January 2027**. Its rule 220 repeals the 1937 rules, Part IX of the 1920 rules and the 2025 radio licensing rules. This pass records twelve findings with [Lean proofs](lean/IndiaCivilAviationTransition.lean). Sources were checked through 9 December 2026. [Act 16 of 2024](https://egazette.gov.in/WriteReadData/2024/259352.pdf) · [S.O. 5646(E)](https://egazette.gov.in/WriteReadData/2024/259757.pdf#page=2) · [Ministry rules overview](https://civilaviation.gov.in/dg-section) · [G.S.R. 957(E), commencement](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=240)

## Replacement rules and transition

### 1. The English savings sentence ends before stating the legal effect

Rule 220 expressly repeals the three instruments subject to an exception for earlier acts and omissions. In the English text, the list of notifications, approvals, proceedings and other matters ends with “shall” followed by a consistency qualification and a full stop. The printed clause gives that verb no completion. The Hindi version attaches the prior-act exception to the repeal verb. Section 43(2) of the Act supplies a complete deeming formula for things done under the repealed Act. The exception in rule 220, the Act's savings and general savings provisions matter to the continued effect of any particular instrument. [English rule 220](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=397) · [Hindi rule 220](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=137) · [Act, section 43](https://egazette.gov.in/WriteReadData/2024/259352.pdf#page=16) · [General Clauses Act](https://www.indiacode.nic.in/bitstream/123456789/2328/1/189710.pdf#page=10)

**Lean.** `english_rule_220_ends_after_the_consistency_condition` compares the transcribed clauses after the auxiliary verb in rule 220 and section 43(2). It verifies that the Act supplies the deeming phrase and the English rule stops at the qualification. The model assumes the clause segmentation from the Gazette and leaves the legal effect of the exception and the two language versions open.

### 2. The radio renewal grant names one of the two preserved issuers

Rule 219(1) preserves an unexpired certificate and licence issued by the Wireless Planning and Coordination Wing or by DGCA under the 2025 rules. Sub-rule (2) lets holders of such a licence apply for renewal before expiry. Sub-rule (3) expressly conditions the Director General's mandatory corresponding grant on verification of a licence issued by the Wing. Sub-rule (4) waives re-examination for the transitional renewal. Rule 109(2) separately allows a new licence for an existing holder after the practical examination, and rule 219 begins with an overriding clause. A DGCA-issued licence therefore fits the preserved applicant class while the mandatory renewal sentence names only the Wing. [Rule 219(1)](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=396) · [Rule 219(2)–(4)](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=397) · [Rule 109](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=327) · [2025 radio rules](https://egazette.gov.in/WriteReadData/2025/264148.pdf#page=9)

**Lean.** `radio_renewal_grant_omits_an_issuer_allowed_to_apply` checks membership of the two issuers in the preserved applicant class and in the wording of the corresponding-grant step. It assumes that “such Certificate and Licence” in sub-rule (2) refers to the instruments identified in sub-rule (1). It leaves the treatment of any DGCA-issued renewal application open.

### 3. Two appeal rules omit the Central Government destination

Section 33(5) directs a covered appeal from the Director General of Civil Aviation to the Central Government. Section 33(6) gives finality to the Central Government's decision under that route. Rule 22(2) of the operative dangerous-goods rules names only the First and Second Appellate Officers. Rule 21 expressly permits the Director General to issue a suspension, cancellation or restriction order. The 2026 Niyam repeats the two-officer instruction in rule 216(2) and gives Form B the corresponding appellate-officer caption. Both rulebooks incorporate section 33 in the preceding sub-rule, so the statutory destination remains part of the applicable procedure. [Act, section 33](https://egazette.gov.in/WriteReadData/2024/259352.pdf#page=14) · [Dangerous-goods rules 21–22](https://egazette.gov.in/WriteReadData/2026/270340.pdf#page=33) · [Niyam, rule 216](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=395) · [Form B](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=516)

**Lean.** `aviation_appeal_rules_omit_the_central_government_destination` compares the stated recipients for an otherwise covered section 33 appeal. It assumes the order is within section 33 and was made by the Director General of Civil Aviation. It leaves the treatment of an appeal lodged under the governing statute to the competent authority.

### 4. A photographic aerial survey can fall in both offence tables

Rule 10 includes aerial surveying within in-flight photography or videography. Fifth Schedule Table 1 row 4 lists an unauthorised in-flight aerial survey and references rule 10. Table 2 row 2 references the same rule for unauthorised in-flight photography or videography. Table 1 provides a sentencing range that includes imprisonment. Table 2 provides a fine and sets an individual compounding amount of two lakh rupees. Rule 214(3) provides for compounding of Table 2 offences subject to section 30. Reading the more specific survey entry as controlling could resolve the overlap. The rule and entries give no express priority for conduct that satisfies both descriptions. [Rule 10](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=258) · [Rule 214](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=394) · [Fifth Schedule, Tables 1 and 2](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=500) · [Act, section 30](https://egazette.gov.in/WriteReadData/2024/259352.pdf#page=13)

**Lean.** `photographic_survey_can_match_both_offence_tables` constructs one unauthorised survey that uses photography and satisfies both row descriptions. It verifies that the compounding rule names Table 2. It assumes the ordinary overlap between a photographic survey and photography and leaves charging and composition decisions open.

### 5. A penalty row identifies the entire sub-rule and its proviso

Sixth Schedule Table 2 row 114 describes the Level 7 penalty as non-compliance with rule 177(3). Its relevant-rule column points specifically to the proviso to rule 177(3). The sub-rule conditions permission for in-flight connectivity. The proviso separately directs the Director General to certify the aircraft for the service. The differing scope matters when identifying the duty that the Level 7 penalty enforces. [Rule 177(3)](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=370) · [Sixth Schedule, Table 2 row 114](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=513)

**Lean.** `sixth_schedule_row_114_points_to_two_different_scopes` checks the two transcribed addresses. They agree on rule and sub-rule and differ on whether the address is the whole sub-rule or its proviso. The model leaves the interpretation of the penalty row open.

### 6. The penalty schedule adds a knowledge condition to the prior-action bar

The second proviso to Act section 32(4) bars the designated officer from proceeding with a civil penalty if another action under the Act has been initiated for the same provision and cause. Sixth Schedule paragraph 3(b) tells the officer to stop when such action comes to their notice. The distinction arises when another proceeding has already begun and the officer has yet to learn about it. Rule 215(1) expressly applies section 32, whose bar remains applicable. [Act, section 32](https://egazette.gov.in/WriteReadData/2024/259352.pdf#page=14) · [Rule 215](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=395) · [Sixth Schedule, paragraph 3(b)](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=516)

**Lean.** `previous_action_can_bar_penalty_before_the_officer_knows` models a separate action under the Act for the same provision and cause. It compares the statute's initiation condition with the schedule's notice condition in the case where the officer lacks notice.

## Rules already in force

### 7. Demolition enforcement anticipates a modified appeal order

Rule 7(1) of the 2026 obstruction rules tells the appellate authority to confirm or reject the final order. Rule 8 requires owners to comply with an order modified under rule 7. Rule 10(1) likewise tells the officer to forward a modified order to the District Collector in case of non-compliance. A partial allowance may be read as a partial rejection. The enforcement provisions nevertheless contemplate a disposition the appeal rule never expressly lists. [G.S.R. 236(E), rules 7–10](https://egazette.gov.in/WriteReadData/2026/271470.pdf#page=8)

**Lean.** `demolition_enforcement_calls_for_an_unlisted_appeal_disposition` checks the listed dispositions and the enforcement references. It treats modification as a distinct express disposition and leaves the implied scope of rejection open.

### 8. An aircraft interest can arise after its reporting deadline

Rule 6(1) of the Protection of Interests in Aircraft Objects Rules, 2026 starts the 30-day notice period from aircraft-object registration under aviation law. Its proviso gives six months for interests already in existence at commencement. An interest created on day 45 in an object registered on day 10 after commencement falls outside that proviso. The literal deadline is day 40, before the interest exists. Rule 5(3) preserves the separate treatment of creation and priority in the international registry. The example concerns the domestic reporting clock. [G.S.R. 77(E), rules 5–6](https://www.civilaviation.gov.in/sites/default/files/2026-02/gazette-notification-of-the-protection-of-interests-in-aircraft-objects-rules-2026.pdf#page=14) · [G.S.R. 124(E), corrigendum](https://egazette.gov.in/WriteReadData/2026/270086.pdf#page=2)

**Lean.** `registration_deadline_can_precede_creation_of_the_interest` uses the stated 30-day interval and constructs a registration and interest date after commencement. It proves that any filing on or after the interest date falls after the registration-based deadline in that example. It assumes the interest and registration satisfy the rule's eligibility conditions.

### 9. The aircraft-object dues form cites only the default procedure

Rule 7(4) requires Form II for ongoing quarterly reports. Rule 10(2) also requires Form II from the debtor for reporting dues in the default procedure. Appendix C labels the form with rule 10 alone. The February corrigendum updates other references in the notification and leaves this caption as printed. The two operative requirements still name the form. [Rules 7 and 10](https://www.civilaviation.gov.in/sites/default/files/2026-02/gazette-notification-of-the-protection-of-interests-in-aircraft-objects-rules-2026.pdf#page=14) · [Form II](https://www.civilaviation.gov.in/sites/default/files/2026-02/gazette-notification-of-the-protection-of-interests-in-aircraft-objects-rules-2026.pdf#page=17) · [G.S.R. 124(E), corrigendum](https://egazette.gov.in/WriteReadData/2026/270086.pdf#page=2)

**Lean.** `aircraft_object_dues_form_omits_the_quarterly_reporting_address` checks the two transcribed requirements against the one rule number in the caption. It verifies the printed omission and assumes the quarterly and default reports use the form with the same number.

## References between Acts and rules

### 10. The airport tariff Act cites the retiring passenger-service fee rule

Section 13(1)(c) of the Airports Economic Regulatory Authority of India Act, 2008 assigns the Authority the task of determining passenger-service fees levied under rule 88 of the Aircraft Rules, 1937. The Authority repeats that reference in its 4 December 2026 order for the 2026–31 Calicut control period. From 1 January 2027, the new passenger-service fee provision is rule 134, and its proviso refers back to section 13(1)(c) for major airports. That reverse reference and applicable savings inform how the power continues. The Act still identifies the retiring rule. [AERA Act, section 13](https://aera.gov.in/uploads/order/moca_000721_0.pdf#page=9) · [AERA Order 28/2026–27](https://aera.gov.in/uploads/topics/17964024771916.pdf#page=14) · [Niyam, rule 134](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=353) · [Rule 220](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=397)

**Lean.** `airport_tariff_act_cites_the_retiring_passenger_fee_rule` verifies the difference between the two rulebook and rule-number pairs and checks that the cutover is after the audit date. It assumes rule 134 is the successor passenger-service fee provision. The model leaves individual tariff orders and future constructions of the cross-reference open.

### 11. The new user development fee rule points to the passenger-service fee power

Niyam rule 135(i) cites AERA Act section 13(1)(c) for collection of user development fees at major airports. That clause addresses passenger-service fees and is also the clause cited by neighbouring rule 134. Section 13(1)(b) addresses development fees. The prior aircraft rule 89(i) cites clause (b), and the Authority applies that linkage when determining user development fees. The Hindi text of rule 135(i) points to clause (c) as well. The mismatch concerns the source of the rate identified by the new collection rule. It leaves the Authority's statutory tariff powers and the treatment of individual orders open. [AERA Act, section 13](https://aera.gov.in/uploads/order/moca_000721_0.pdf#page=9) · [AERA's discussion of rule 89](https://aera.gov.in/uploads/airports/5b1f92720989co381314.pdf#page=63) · [Niyam rules 134–135](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=353) · [Rule 135(i)](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=354) · [Hindi rule 135(i)](https://egazette.gov.in/WriteReadData/2026/277558.pdf#page=100)

**Lean.** `the_user_development_fee_rule_points_to_the_passenger_fee_function` looks up the statutory functions for the old and new clause letters. It checks that the new user development fee and passenger-service fee rules cite the same clause. It assumes the quoted statutory headings and fee cross-references have been transcribed correctly.

### 12. Aviation wreck and salvage still names the 1958 shipping regime

Aviation Act section 37(1) applies Part XIII of the Merchant Shipping Act, 1958 to aircraft on or over the sea or tidal waters. Section 324 of the 2025 Merchant Shipping Act repealed the 1958 Part XIII on 15 March 2026. Wreck and salvage now appears in Part XII. The new Part XIII concerns sailing, fishing and other vessels. The 2026 shipping rules also supersede the 1974 wreck and salvage rules, subject to savings. The aviation section cites a specific Part and section 37(2) allows modifications by notification. Section 324(2)(c) and General Clauses Act section 8 are relevant to construction of continued references. [Aviation Act, section 37](https://egazette.gov.in/WriteReadData/2024/259352.pdf#page=15) · [Merchant Shipping commencement](https://shipmin.gov.in/sites/default/files/MS%20Act%202025_merged.pdf#page=1) · [Part XII](https://shipmin.gov.in/sites/default/files/MS%20Act%202025_merged.pdf#page=81) · [Part XIII](https://shipmin.gov.in/sites/default/files/MS%20Act%202025_merged.pdf#page=89) · [Section 324](https://shipmin.gov.in/sites/default/files/MS%20Act%202025_merged.pdf#page=118) · [2026 wreck and salvage rules](https://www.dgma.gov.in/download/1793265474_6ae30f421a768_ms-published-wreck-and-salvage-rules-2026.pdf#page=38)

**Lean.** `aviation_wreck_reference_retains_the_old_part_and_act` verifies the repeal-date ordering, the old Act-and-Part pair, the current location of the wreck and salvage Part, and the reuse of the old Part number for a different subject. It uses the transcribed statutory addresses and leaves static incorporation and successor construction open.

## Coverage and review

The [heading index](data/civil-aviation-transition/headings.csv) covers all 43 sections of the 2024 Act, all 220 Niyam rules and 90 rules in five related final rulebooks. It records all six Niyam schedules and both forms. The [penalty row index](data/civil-aviation-transition/penalty-rows.csv) covers all 199 numbered entries in Fifth Schedule Tables 1 and 2 and both Sixth Schedule tables. Rule 1(1)–(2) needed image review on page 240. Its row uses line zero to show that its heading came from the page image. Selected penalty rows and forms were also checked on the rendered pages.

The [corpus coverage](data/civil-aviation-transition/corpus-coverage.csv) includes 63,804 pinned Act, Gazette and regulator texts. The [PDF manifest](data/civil-aviation-transition/sources.csv) records 23 official source documents with their hashes and review page ranges. The [PDF coverage](data/civil-aviation-transition/pdf-coverage.csv) shows where text could be extracted. The image-only Calicut order was checked on pages 1 and 14. The [Gazette screen](data/civil-aviation-transition/gazette-mentions.csv) identifies 24 related publications, including drafts and notices. The [reference screen](data/civil-aviation-transition/legacy-citations.csv) records 72 citations and compares their known dates with the relevant transition. Citations in historical recitals, savings and still-operative instruments remain in that inventory.

The [address screen](data/civil-aviation-transition/address-coverage.csv) matched 920 explicit English addresses, with zero missing-number or missing-subunit flags. A valid address can still point to the wrong legal function, as rule 135 shows. The audit also checked two corrections. S.O. 5656(E) corrected the draft label in the 2024 commencement notice. G.S.R. 647(E) in July 2026 made the amendment proposed in February, expressly adding supersession of the 2017 accident-investigation rules to the 2025 preamble. [S.O. 5656(E)](https://egazette.gov.in/WriteReadData/2024/259765.pdf#page=2) · [February draft amendment](https://egazette.gov.in/WriteReadData/2026/270308.pdf#page=2) · [July final amendment](https://egazette.gov.in/WriteReadData/2026/274731.pdf#page=3)

## Reproduce

Use India Law revision `758a0a03fcbecc8579e061fd4681f2662a2c9506`. Save the 23 PDFs under the manifest filenames and extract their text with the repository's PDFKit extractor. The source review includes rendered pages where the PDFs supply a page image or the columns need confirmation.

```sh
swift tools/extract_paginated_pdf_text.swift "$documents"/*.pdf
python3 tools/scan_civil_aviation_transition.py "$india_corpus" "$documents" \
  data/civil-aviation-transition/sources.csv "$replay_output"
```

Use Lean 4.35.0 and Global Law at `f2c98dd20ed447881b3e22f94c51c840faf89025`. From its `lean-proofs` directory, run `lake env lean -DwarningAsError=true` with the path to `IndiaCivilAviationTransition.lean`.
