# Government savings nominations and claims

Reviewed on 9 December 2026. This pass records 23 findings from the Government Savings Promotion Act, 1873, its general rules, the published claim forms and the 2026 Post Office Savings Bank manual. It also checks the treatment of death claims in several individual schemes. Each [Lean theorem](lean/IndiaGovernmentSavingsClaims.lean) tests a stated consequence or concrete example. The source review supplies the legal and factual premises.

The banking directions examined in the previous pass exclude claims under government savings schemes. Here, the October 2018 general rules are read with the March and July 2023 amendments, the April 2025 fee amendment, and the scheme provisions. India Post circulated its revised CBS manual on 17 November 2026. The manual's stated correction date is 31 March 2026. The April 2026 postal tax order supplies a later instruction. The public forms were checked separately. [General Rules](https://www.indiapost.gov.in/VAS/DOP_PDFFiles/GSPREnglish.pdf) · [March 2023 Gazette](https://egazette.gov.in/WriteReadData/2023/244822.pdf#page=18) · [July 2023 Gazette enclosed in SB Order 16/2023](https://utilities.cept.gov.in/dop/pdfbind.ashx?id=8894#page=12) · [April 2025 Gazette](https://egazette.gov.in/WriteReadData/2025/262235.pdf#page=2) · [Manual circulation order](https://www.indiapost.gov.in/api/documents/file/1000g290uxhn3mpll3juqf07i86063gh0sjtd0josr3kbvb0fwg03ihqq01fk7) · [Current manual and appendices](https://www.indiapost.gov.in/documents/guidelines)

## Nomination and account forms

### 1. Nomination fee abolition is dated a day late in the manual

G.S.R. 214(E) deletes the ₹50 cancellation or variation charge on publication in the Gazette, dated 2 April 2025. India Post circulated the Gazette on 3 April. Manual paragraph 12(7) gives 3 April as the date from which a change is free. The dates differ for a request made on 2 April. The Gazette supplies the legal start date. The source record establishes the date discrepancy and gives no evidence of an actual charge on that day. [Gazette date and amendment](https://egazette.gov.in/WriteReadData/2025/262235.pdf#page=2) · [Circulation order](https://www.indiapost.gov.in/documents/posb/5_25ECE_11638.pdf#page=1) · [Manual paragraph 12(7)](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=44)

**Lean.** `gazette_and_manual_differ_on_april_two_nomination_fee` applies the former ₹50 tariff before each stated change date. On 2 April it calculates ₹0 using the Gazette date and ₹50 if the manual date is read as the only tariff cutoff.

### 2. A minor's power to operate an account is carried over to nomination

Section 3B permits eligible minors aged ten or older to open and operate certain accounts. Section 4(1) and general rule 14(5) reserve designation of the nominee for the guardian even where the account was opened by the minor. Manual paragraph 12(1)(v) says the guardian or minor can make the nomination for accounts from April 2018 onward. A nomination signed only by an otherwise eligible self-operating minor therefore encounters different instructions about who can designate the nominee. [Finance Act amendment to sections 3B and 4](https://thc.nic.in/Central%20Governmental%20Acts/Finance%20Act%2C%202018.pdf#page=43) · [General rule 14(5)](https://www.indiapost.gov.in/VAS/DOP_PDFFiles/GSPREnglish.pdf#page=5) · [Manual paragraph 12(1)(v)](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=43)

**Lean.** `self_operating_minor_is_named_by_manual_as_a_designator` compares the two enumerated sets of designators. It assumes a minor who can operate the account under the scheme and seeks to sign the nomination personally.

### 3. The nomination variation instruction gives an open-ended filing window

General rule 14(3) allows a variation by Form 10 before maturity. Manual paragraph 12(2) tells an existing depositor that a registration or variation can be filed at any time after opening. A deposit can be mature while the account remains open. For example, the PPF scheme allows continued holding without new deposits after maturity. Applying the two clauses to a variation after a completed term gives different eligibility outcomes unless a scheme-specific rule or another definition of the current term governs. [General rules 3(1)(f) and 14(3)](https://www.indiapost.gov.in/VAS/DOP_PDFFiles/GSPREnglish.pdf#page=5) · [Manual paragraph 12(2)](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=43) · [PPF Scheme paragraph 12](https://www.nsiindia.gov.in/writereaddata/SchemeRules/PublicProvidentFundSchemeRule.pdf#page=4)

**Lean.** `manual_after_opening_window_extends_past_rule_maturity_cutoff` checks a filing on day 370 for an account opened on day 0 and matured on day 365. The account remains open and the example assumes no intervening extension.

### 4. A minor nominee must have an appointed recipient at intake despite a statutory fallback

Section 4(3) permits the depositor to appoint a person to receive payment for a minor nominee. Section 4A(2) gives the minor's guardian the payment role if the depositor made no appointment. Rule 14(2) instructs the depositor to appoint someone on Form 10, and rule 15(5) still supplies the guardian fallback. A bank or post office using the appointment field as a mandatory intake check can treat the omission differently from the payment rule. [Act sections 4 and 4A](https://www.nsiindia.gov.in/writereaddata/FileUploads/The%20Government%20Savings%20Promotion%20Act%2C%201873.pdf#page=3) · [General rules 14(2) and 15(5)](https://www.indiapost.gov.in/VAS/DOP_PDFFiles/GSPREnglish.pdf#page=5) · [Current Form 10](https://www.indiapost.gov.in/api/documents/file/10064472ml8m3ojkp01f13063nq367vh0sjti3lpaj04nre08hgc0hbv83eonq)

**Lean.** `rule_requires_minor_receiver_appointment_but_payment_has_a_fallback` compares the express appointment conditions and guardian fallback. It checks the difference in the rules' instructions. The model leaves the validity of a particular incomplete designation open.

### 5. The cancellation form has no cancellation-only choice

India Post's Form 10 is labelled for cancellation and variation. Its effect section allows the applicant to say that the nomination supersedes a prior one or that no nomination previously existed. The form starts with designation of the new nominees and supplies no effect for cancellation without a replacement. This is a limitation of the public form. The April 2025 Gazette separately deletes the tariff entry for both cancellation and change. [Current Form 10](https://www.indiapost.gov.in/api/documents/file/10064472ml8m3ojkp01f13063nq367vh0sjti3lpaj04nre08hgc0hbv83eonq) · [April 2025 Gazette](https://egazette.gov.in/WriteReadData/2025/262235.pdf#page=2)

**Lean.** `nomination_form_has_no_cancellation_only_effect_box` checks that replacement is one of the stated effects and cancellation alone is absent.

### 6. The identity rule retains Form 60 after the postal declaration moved to Form 97

General rule 6(1)(b), as substituted in March 2023, still names PAN or Form 60 under the Income-tax Rules, 1962. General rule 15(7) imports rule 6 for surviving nominees' identity documents. SB Order 02/2026 instructs post offices to use Form 97 for a depositor without PAN in the specified transactions and Form 98 for reporting. The mismatch is in the cross-reference and the current operational form. A surviving nominee's particular identity documents depend on the claimant route and the application of rule 15(7). [March 2023 Gazette, rule 6](https://egazette.gov.in/WriteReadData/2023/244822.pdf#page=18) · [July 2023 Gazette, rule 15(7)](https://utilities.cept.gov.in/dop/pdfbind.ashx?id=8894#page=13) · [SB Order 02/2026](https://www.indiapost.gov.in/api/documents/file/1005niv2kphm3kbh500ged0iqrq0a9zg0sj623n3nv09ufa048ke000nm08vgw#page=3)

**Lean.** `no_pan_declaration_keeps_the_old_number_in_the_savings_rules` compares the incorporated Form 60 with the order's Form 97 and distinguishes the declaration from reporting Form 98.

## Claim evidence and payment routing

### 7. The published claim form omits a Tahsildar-level heir certificate

For the above-₹5 lakh no-nomination route, amended rule 15(6)(ii) and the current manual recognise a legal-heir certificate issued by a revenue authority of at least Tahsildar rank with jurisdiction. The operative proviso requires a court succession certificate when there is a dispute before payment. For an undisputed claim the public Form 11 still describes court-issued documents in its evidence field and omits the revenue certificate. A claimant with that certificate has a rule-based route and no matching entry in the form. [Amended rule 15(6)(ii)](https://utilities.cept.gov.in/dop/pdfbind.ashx?id=8894#page=13) · [Manual paragraph 172(3)(i)(b)](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=298) · [Current Form 11](https://www.indiapost.gov.in/api/documents/file/103datd0vdor0fhuh3csuf369dy0eio10s5e80fhhn39zwy0e1oq0cni80485u)

**Lean.** `above_limit_rule_has_a_heir_certificate_absent_from_form_eleven` verifies membership of the Tahsildar-level certificate in the rule's evidence list and its absence from the printed field. It assumes the qualifying, undisputed above-limit procedure.

### 8. The no-nomination waiver has no matching strike instruction

Rule 15(6)(i) permits discretionary settlement up to and including ₹5 lakh without the listed formal heirship evidence when the six-month and other conditions are met. Form 11 lists the supporting affidavit, disclaimer and indemnity for the low-value route. Its only express instruction for striking the court-evidence line names a valid nomination. That condition excludes the no-nomination example for which the rules permit the alternative. [Amended rule 15(6)(i)](https://utilities.cept.gov.in/dop/pdfbind.ashx?id=8894#page=12) · [Current Form 11, footnotes](https://www.indiapost.gov.in/api/documents/file/103datd0vdor0fhuh3csuf369dy0eio10s5e80fhhn39zwy0e1oq0cni80485u#page=1)

**Lean.** `no_nomination_claim_can_fit_discretionary_route_but_fail_form_strike_note` uses an exact ₹5 lakh example with no nomination. It checks the inclusive amount test and the printed nomination condition. It assumes the waiting period has elapsed and any other conditions for discretionary payment hold.

### 9. Postal intake adds two witness records to a signed claim

The Gazette's Form 11 has signature and thumb-impression options and provides for attesting the latter. The public postal form adds two witness signatures, contact details, and identity and address attachments. The manual's routine checks for a nominated claim require verifying both witnesses. The manual can dispense with their physical presence where their signed identity evidence is supplied. The additional documentary burden still applies under those instructions for an ordinarily signed nomination claim. [Gazetted Form 11](https://www.indiapost.gov.in/VAS/DOP_PDFFiles/GSPREnglish.pdf#page=21) · [Current postal Form 11](https://www.indiapost.gov.in/api/documents/file/103datd0vdor0fhuh3csuf369dy0eio10s5e80fhhn39zwy0e1oq0cni80485u#page=1) · [Manual paragraph 172(2)(viii)](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=296) · [Witness attendance note](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=306)

**Lean.** `signed_postal_claim_form_requires_two_witness_records` compares the routine witness records in the two forms for a signed claim. The comparison excludes thumb-impression attestation and concerns the printed requirements.

### 10. The low-value procedure's standard forms cannot be completed truthfully in a will case

The opening condition of rule 15(6) includes a will whose probate has yet to be produced after six months. The low-value branch requires Forms 13 and 14. Form 13 states that the depositor left no will. Form 14 states that the depositor died intestate. The form language closes off the stock affidavit route for a valid will disposing of the deposit even though the absence of probate fits the opening condition. Other evidence routes may still be available. [Amended rule 15(6)](https://utilities.cept.gov.in/dop/pdfbind.ashx?id=8894#page=12) · [Gazetted Forms 13 and 14](https://www.indiapost.gov.in/VAS/DOP_PDFFiles/GSPREnglish.pdf#page=23)

**Lean.** `affidavit_and_disclaimer_both_require_intestacy_in_the_will_example` checks that both prescribed forms carry the intestacy premise while the example assumes a valid will. The proof leaves the disposition of the estate and any alternative evidentiary route open.

### 11. Authorising another nominee to collect invokes a relinquishment form

Paragraph 172(2)(xi) first directs payment in the nominated shares. When nominees cannot attend or apply jointly, its note permits collection through another nominee with a Form 14 disclaimer. Form 14 declares intestacy and purports to relinquish a claim to the balance. It contains a different declaration from an authority to collect on behalf of someone retaining a share. [Manual paragraph 172(2)(xi)](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=297) · [Gazetted Form 14](https://www.indiapost.gov.in/VAS/DOP_PDFFiles/GSPREnglish.pdf#page=23)

**Lean.** `inability_to_attend_does_not_make_collection_authority_a_disclaimer` compares the effect the claimant seeks with the text of the prescribed disclaimer. It assumes consent to someone else collecting with beneficial rights retained.

### 12. The manual gives a probate holder priority over a nominee in a case the Act addresses

Section 4A(1) directs payment to the nominee where the nomination was in force at death. Manual paragraph 172(2) Note 4 first recognises the nominee's precedence. The note then directs settlement in favour of a probate, succession certificate or letters-of-administration holder who presented the claim before sanction in favour of the nominee. A court order directing the post office can determine a particular case. The note states the change in precedence by reference to the date evidence is presented. [Act section 4A(1)](https://www.nsiindia.gov.in/writereaddata/FileUploads/The%20Government%20Savings%20Promotion%20Act%2C%201873.pdf#page=3) · [Manual paragraph 172(2), Note 4](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=298)

**Lean.** `earlier_probate_and_valid_nomination_select_different_recipients_in_the_texts` compares the printed recipient in a case with an effective nomination, probate presented before sanction, and no order restraining the bank. It checks who is named for payment without deciding ultimate title.

### 13. Posthumous registration has an unresolved effective date

The manual allows an in-order nomination made during life to be recorded even after death when the post office omitted it and the Divisional Superintendent approves. Paragraph 12(3) assigns ordinary effect from formal entry. Paragraph 172(2)(i) measures effect at the depositor's death. The correction allows the post office to record the nomination and treats it as valid. It leaves the effective date of the correction unstated. [Manual paragraphs 12(1)–(3)](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=43) · [Manual paragraph 172(2)](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=295)

**Lean.** `later_postal_registration_can_follow_the_death_it_must_precede` checks the order of signing, death and recording in the approved-correction example. The theorem assumes the manual allows a posthumous entry and does not resolve how it relates back.

### 14. Two claim procedure cross-references misidentify their destinations

Manual paragraph 172(3)(ii) sends lower-grade post offices to rule 4(B) of Chapter 19 for their sanction limits. The limits appear in paragraph 172(4)(B), and the chapter's numbered rules are 172–174. Paragraph 172(4)(A)(ii) sends above-limit claims to a note below paragraph 172(3). The operative above-limit evidence list is in paragraph 172(3)(i)(b). The notes below it concern evidentiary copies and remittance through another post office. [Manual paragraph 172(3)](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=298) · [Above-limit and delegation references](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=301)

**Lean.** `references_to_claim_evidence_and_sanction_table_miss_their_locations` checks the rule-number inventory and the source premises for the note and operative evidence paragraph.

### 15. The last nominee instruction leaves a trustee appointment unaddressed

Section 4(1) and Form 10 allow a depositor to name a nominee as an owner or a trustee. Paragraph 172(2)(iv) directs the balance to the last nominee's legal heir if that nominee survived the depositor but died before payment. The instruction gives the same recipient for both roles. The payment route can therefore send money to a nominee's estate even where the recorded nomination assigned that nominee a fiduciary role. Section 5 preserves specified recovery rights from recipients. [Finance Act amendment to section 4](https://thc.nic.in/Central%20Governmental%20Acts/Finance%20Act%2C%202018.pdf#page=43) · [Act section 5](https://www.nsiindia.gov.in/writereaddata/FileUploads/The%20Government%20Savings%20Promotion%20Act%2C%201873.pdf#page=4) · [Manual paragraph 172(2)(iv)](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=296)

**Lean.** `last_nominee_payment_instruction_does_not_distinguish_owner_and_trustee` evaluates the printed routing for both designated capacities. The model assumes that death followed the depositor's death and preceded payment. It makes no finding about beneficial entitlement.

## Missing holders and foreign evidence

### 16. The missing-person procedure still cites the former Evidence Act

Manual paragraph 174 directs claimants to sections 107 and 108 of the Indian Evidence Act, 1872. The Bharatiya Sakshya Adhiniyam replaced that Act on 1 July 2024. Its sections 110 and 111 address the corresponding burdens of proof. Section 170 preserves the old Act for specified proceedings already pending at commencement. The November 2026 manual still directs a claimant starting a fresh proceeding to the old addresses. [Manual paragraph 174](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=323) · [Bharatiya Sakshya Adhiniyam sections 110–111](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=33) · [Repeal and savings](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=45) · [Commencement](https://egazette.gov.in/WriteReadData/2024/252352.pdf#page=2)

**Lean.** `missing_person_rule_cites_older_sections_after_evidence_law_replacement` checks the effective date and section pairs. It assumes a fresh matter outside the pending-proceeding savings.

### 17. The missing-person checklist and court instruction use different evidence conditions

The same paragraph instructs the nominee or heir to obtain a judicial presumption of death. Its document checklist asks for an FIR and indemnity, with either a police non-traceable report or a court certificate in between. The police alternative meets the list as written even where no court has found the depositor dead. The opening instruction still requires the judicial event. The procedure leaves the role of the police report as supporting evidence unclear. [Manual paragraph 174](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=323)

**Lean.** `police_only_missing_record_satisfies_checklist_but_fails_court_condition` evaluates both conditions for an FIR, non-traceable report and indemnity with no court finding. It does not authorise settlement of a claim based only on the checklist.

### 18. The postal apostille list overlooks bilateral objections

Paragraph 172(8) makes foreign-document treatment turn on applicable reciprocal arrangements, and the next page puts China and Kosovo in its list of Convention origins that need no further consular authentication under that route. The Hague Conference records India's objection to mainland China's accession and lists India among the parties for which the Convention does not take effect with Kosovo. An origin's appearance on a general list of Convention parties does not settle whether the Convention applies between that origin and India. The finding concerns the stated Convention basis and leaves other legalisation arrangements and the separate territorial treatment of Hong Kong and Macao outside the example. [Manual paragraph 172(8)](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=308) · [Hague Conference official status and objections](https://www.hcch.net/en/instruments/conventions/statustable/print/?cid=41)

**Lean.** `postal_convention_list_includes_two_origins_without_the_claimed_treaty_relation` checks the two printed inclusions and the bilateral statuses supplied by the official record. It assumes documents issued in mainland China or Kosovo and tests the treaty justification for the postal instruction.

## Amounts and scheme terms after death

### 19. A nominee with a fractional allocation is given a whole-balance claim sentence

General rule 15(3) pays surviving nominees in the recorded proportions. The current public Form 11 is written for one or more claimants and requests withdrawal of the entire amount or transfer of the account or certificates. It has no field for an individual claimant to state their nominated percentage. A claimant seeking only the allocated share encounters a broader form declaration than the underlying entitlement. The manual separately requires payment in shares. [General rule 15(2)–(4)](https://www.indiapost.gov.in/VAS/DOP_PDFFiles/GSPREnglish.pdf#page=6) · [Current Form 11](https://www.indiapost.gov.in/api/documents/file/103datd0vdor0fhuh3csuf369dy0eio10s5e80fhhn39zwy0e1oq0cni80485u#page=1) · [Manual paragraph 172(2)(xi)](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=297)

**Lean.** `individual_nominees_share_can_be_less_than_whole_balance_on_public_form` compares the form's entire-balance request with an assumed valid allocation of 25% to an individual surviving nominee. It leaves further filing requirements for multiple nominees outside the arithmetic.

### 20. The date-of-death balance note does not settle which interest counts for the claim cutoff

Amended rule 15(6) uses the eligible amount in the account. The general definition includes accrued interest. The postal manual specifies a date-of-death balance when discussing who may sanction a claim. The PPF scheme can accrue interest after death until the end of the month preceding payment. A ₹4.90 lakh balance at death with ₹20,000 of later accrued interest falls on opposite sides of ₹5 lakh depending on the valuation event. The source gap concerns which value to use to select the legal-evidence route. The sanction-authority note supplies an express date only for its stated purpose. [General rule 3(1)(c)](https://www.indiapost.gov.in/VAS/DOP_PDFFiles/GSPREnglish.pdf#page=1) · [Amended rule 15(6)](https://utilities.cept.gov.in/dop/pdfbind.ashx?id=8894#page=13) · [Manual paragraph 172(1), Note 2](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=295) · [PPF Scheme paragraph 14](https://www.nsiindia.gov.in/writereaddata/SchemeRules/PublicProvidentFundSchemeRule.pdf#page=5)

**Lean.** `threshold_test_can_change_when_interest_after_death_is_included` verifies the below-limit and above-limit comparisons under the stated amounts. It treats the later interest as an input and does not calculate a PPF interest rate or select the controlling valuation date.

### 21. The SCSS joint-survivor table equates eligibility with age 60

The amended Senior Citizens' Savings Scheme allows a surviving joint-account spouse to apply to continue the account if they satisfy the scheme's eligibility conditions at death. Scheme paragraph 3 includes qualifying retirees aged 55 to 59, subject to retirement and deposit conditions. The joint-survivor summary in the manual restates eligibility with a parenthetical age of 60. Elsewhere the manual gives the broader rule. A 56-year-old retiree who meets the applicable scheme conditions can be treated differently by the table and the eligibility clause. [SCSS amendment on eligible retirees and spouse continuation](https://egazette.gov.in/WriteReadData/2023/249981.pdf#page=3) · [Manual eligibility paragraph 110](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=189) · [Joint-survivor table](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=311)

**Lean.** `retirement_eligible_spouse_can_be_younger_than_postal_continuation_table_age` checks the age of the example against the retired-entrant lower limit and the postal summary age. The model assumes the surviving joint-account spouse meets the applicable retirement timing, funding and separate-account conditions.

### 22. Sukanya post-death interest uses different ending events

Sukanya Scheme paragraph 7(2) applies the Post Office Savings Account rate from the holder's death to closure of the account. The manual's SSA interest table uses the day preceding payment. Postal procedures describe closing the account and forwarding payment as separate steps where a claim was filed elsewhere. Those two events can occur on different dates. [Sukanya Scheme paragraph 7](https://www.indiapost.gov.in/documents/offerings/schemesandservices/posb/SukanyaSamriddhiAccountScheme2019English.pdf#page=3) · [Manual remittance steps](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=297) · [SSA interest table](https://www.indiapost.gov.in/api/documents/file/1009urp0pqol01gd534etd37nye000en0sj5t0iqff09v6e35slc3iv6a3agyf#page=311)

**Lean.** `sukanya_closure_endpoint_can_differ_from_preceding_payment_day` assumes closure on day 10 after death and payment on day 15. It checks that the two endpoints are day 10 and day 14. Rates and month-based interest calculations are separate from that comparison.

### 23. The false-statement provision still names IPC section 193

Section 7(2) of the Government Savings Promotion Act refers to section 193 of the Indian Penal Code for a knowingly false statement on oath or affirmation in the statutory inquiry. The Bharatiya Nyaya Sanhita took effect on 1 July 2024, repeals the IPC in section 358 and addresses punishment for false evidence in section 229. The reference still prints the old section. The repeal and interpretation provisions matter to how that reference applies to earlier or later conduct. [Savings Promotion Act section 7](https://www.nsiindia.gov.in/writereaddata/FileUploads/The%20Government%20Savings%20Promotion%20Act%2C%201873.pdf#page=4) · [BNS section 229](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=64) · [Repeal](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=102) · [Commencement](https://egazette.gov.in/WriteReadData/2024/252353.pdf#page=2)

**Lean.** `savings_oath_provision_retains_pre_replacement_penal_code_citation` compares the citation with the reenacted address after the BNS commencement. It makes no determination on an individual's conduct or liability.

## Coverage and replay

The [source manifest](data/government-savings-claims/sources.csv) pins 23 sources, including 72 selected pages across 20 PDFs. The [checklist](data/government-savings-claims/source-checklist.csv) tests 85 textual anchors. The [indexed units](data/government-savings-claims/numbered-units.csv) identify 35 provisions and forms. The [layout observations](data/government-savings-claims/manual-evidence.csv) record 11 checks on the rendered forms, tables and their reading order. For example, the pre-April-2018 limitation in the minor-account table belongs to the legacy account row and was excluded from the findings.

The targeted corpus screen read 96,813 records and retained 128 term-and-check matches across 73 documents for comparison. This count records leads. The findings use the particular source passages and evidence checks. This pass compares published law and instructions. No public office was asked to process a claim. [Corpus coverage](data/government-savings-claims/corpus-coverage.csv) · [Corpus mentions](data/government-savings-claims/corpus-mentions.csv) · [Nationwide audit coverage](EXPANDED-AUDIT.md)

Use the raw sources and selected pages listed in the source manifest. Save PDF extractions next to the PDFs using the [paginated extractor](tools/extract_paginated_pdf_text.swift). The [audit index](README.md) records the pinned India Law corpus and Global Law revisions.

```sh
# From India Law
python3 vulnerabilities/tools/scan_government_savings_claims.py \
  /path/to/pinned-india-law /path/to/government-savings-sources \
  vulnerabilities/data/government-savings-claims /tmp/government-savings-claims-replay

# From global-law/lean-proofs, with Lean 4.35.0
lake env lean -DwarningAsError=true \
  /path/to/india-law/vulnerabilities/lean/IndiaGovernmentSavingsClaims.lean
```
