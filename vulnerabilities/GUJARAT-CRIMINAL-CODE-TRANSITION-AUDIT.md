# Gujarat criminal-code transition and court manuals

This audit compares the High Court's three notices of 3 November 2026 with preceding editions, central statutes, commencement orders and a Supreme Court decision. It checks amendment instructions, code references, headings and courtroom or reporting conditions. The Lean models verify stated consequences under the transcribed rules and source comparisons.

Each notice specifies Gazette publication as the commencement event. The dated notices and the Vadodara forwarding packet establish notice and circulation dates. The separate Gazette publication dates remain open. This pass records the resulting commencement premises.

## Commencement, savings and court designations

### 1. All three Gujarat notices tie commencement to publication in the Official Gazette

The Criminal Manual, Civil Manual and High Court Rules notices dated 3 November 2026 each use Gazette publication as their commencement event. The Court index dates the notices and gives the linked text. The separate Gazette publication dates were unresolved in this pass. [Criminal Manual commencement instruction](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=1) · [Civil Manual commencement instruction](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/06._Notification_Civil_Manual_03.11.2026_14240_ocr.pdf#page=1) · [High Court Rules commencement instruction](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/05._Notification_High_Court_03.11.2026_4930_ocr.pdf#page=1)

**Lean.** `the_three_gujarat_notices_make_gazette_publication_the_commencement_gate` tests commencement using Gazette publication and the applicable date as separate premises.

### 2. The Criminal Manual notice and district forwarding carry different dates

The High Court's C.2001/93 is dated 3 November 2026. The Vadodara packet bears a district forwarding stamp dated 4 November. The stamped distribution and the commencement clause serve separate purposes. [High Court index date](https://gujarathighcourt.nic.in/rules) · [Vadodara packet's High Court forwarding letter](https://cdnbbsr.s3waas.gov.in/s3ec01494ba9ff03bdad881378a6fd4092/uploads/2026/11/2026110538.pdf#page=1) · [District forwarding stamp](https://cdnbbsr.s3waas.gov.in/s3ec01494ba9ff03bdad881378a6fd4092/uploads/2026/11/2026110538.pdf#page=2)

**Lean.** `the_criminal_notice_and_district_forwarding_have_separate_dates` compares the transcribed High Court notice date and the district forwarding date.

### 3. The original July BNS commencement order excepts section 106(2)

The Criminal Manual's new note uses 1 July 2024 as the commencement date of the new laws. The original BNS appointment order expressly excludes section 106(2) from that date. An inquiry into that subsection at a later date needs the subsequent commencement record. [Manual's general commencement date](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=1) · [Official exception to the date](https://egazette.gov.in/WriteReadData/2024/252353.pdf#page=2)

**Lean.** `the_original_bns_july_order_excludes_section_106_subsection_2` checks the stated exception while using the adjacent subsection as a control.

### 4. The BNSS commencement order separately excepts the corresponding First Schedule entry

The original BNSS order appointed 1 July 2024 with an exception for the First Schedule entry relating to BNS section 106(2). This is a separate reference in a separate instrument from the BNS subsection itself. [Appointment and First Schedule exception](https://egazette.gov.in/WriteReadData/2024/252354.pdf#page=2) · [BNS subsection exception for comparison](https://egazette.gov.in/WriteReadData/2024/252353.pdf#page=2)

**Lean.** `the_bnss_july_order_has_a_separate_corresponding_first_schedule_exception` checks the First Schedule exception for the stated section and subsection.

### 5. The BNSS savings test is statutory pendency in a named class

The local note refers generally to pending proceedings filed before 1 July 2024. Section 531(2)(a) identifies pending appeals, applications, trials, inquiries and investigations immediately before commencement. The statutory category and pendency both matter, including where the activity is an investigation. [Manual filed-proceeding wording](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=1) · [Central list and temporal predicate](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=156)

**Lean.** `the_bnss_saving_tests_the_statutory_pending_class` checks the statutory list and the immediately-before pendency requirement.

### 6. Parvinder Singh distinguishes filing from a judicial inquiry

The Supreme Court distinguished a ministerial filing act from a judicial inquiry for the statutory saving. In the case before it the complaint preceded commencement, while cognizance was taken on 2 July 2024. The earlier filing alone did not establish the saved pending inquiry. [Ministerial act and inquiry](https://api.sci.gov.in/supremecourt/2025/44465/44465_2025_5_1501_71414_Judgement_19-May-2026.pdf#page=21) · [Complaint filed before the cognizance date](https://api.sci.gov.in/supremecourt/2025/44465/44465_2025_5_1501_71414_Judgement_19-May-2026.pdf#page=23)

**Lean.** `filing_alone_does_not_establish_a_pending_inquiry_in_parvinder` compares the filed-complaint example with the separate judicial-act predicate.

### 7. Parvinder Singh applies a distinct prior-hearing gate to its cognizance order

For the complaint considered in Parvinder Singh, the Supreme Court applied the first proviso to BNSS section 223(1). It set aside cognizance because the required hearing had not occurred. The model assumes that the proviso governs the identified complaint. [Prior hearing proviso at cognizance](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=73) · [Supreme Court's decision on noncompliance](https://api.sci.gov.in/supremecourt/2025/44465/44465_2025_5_1501_71414_Judgement_19-May-2026.pdf#page=24)

**Lean.** `parvinder_applies_the_hearing_gate_to_the_identified_cognizance_order` tests the consequence of the hearing condition in a case to which the proviso applies.

### 8. The carry-forward of old procedural instruments excludes Special Magistrate appointments

Section 531(2)(b) carries forward identified instruments, powers, forms and appointments in force immediately before commencement. It expressly excludes appointments as Special Magistrates. Applying a general old-to-new mapping to all appointments ignores that exception. [Exception and immediately-before condition](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=157)

**Lean.** `the_general_carryforward_excludes_special_magistrate_appointments` checks the in-force premise and the stated class of excluded appointments.

### 9. Old consent and sanction use their own BNSS transition rule

Section 531(2)(c) treats sanction or consent under the old Code as given under the corresponding new provision where no old proceeding had commenced in pursuance of it. This differs from continuing a pending trial under the earlier procedure. [Old sanction and absence of proceeding](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=157)

**Lean.** `section_531_consent_branch_assumes_an_old_sanction_and_no_commenced_proceeding` checks the old-sanction and no-commenced-proceeding conditions of that statutory branch.

### 10. The BNSS longer period alone cannot reopen an expired filing period

Section 531(3) restricts revival where time under the earlier Code expired on or before commencement. A longer new period or a new provision for extension is insufficient on its own. [Earlier expired period](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=157)

**Lean.** `a_longer_new_period_alone_does_not_revive_an_expired_old_period` checks the statutory bar with expiration as an independent premise.

### 11. The Evidence Act saving has its own pending categories

The Civil Manual note describes pending proceedings filed before 1 July 2024. BSA section 170(2) specifies a pending application, trial, inquiry, investigation, proceeding or appeal immediately before commencement. BSA's own appointment order names 1 July. [Civil Manual filed-proceeding wording](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/06._Notification_Civil_Manual_03.11.2026_14240_ocr.pdf#page=2) · [Statutory evidence saving list](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=45) · [Evidence law's appointed date](https://egazette.gov.in/WriteReadData/2024/252352.pdf#page=2)

**Lean.** `evidence_savings_use_pending_status_and_the_listed_proceeding_classes` tests examples against the BSA pending list and the relevant temporal predicate.

### 12. The Ahmedabad designation note maps two distinct offices

The Criminal Manual instruction maps Chief Metropolitan Magistrate to Chief Judicial Magistrate and Metropolitan Magistrate to Additional Chief Judicial Magistrate for Ahmedabad City. The stated geographic and office distinctions determine which designation change is made. [Area specified in the note](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=2)

**Lean.** `the_criminal_manual_ahmedabad_designations_use_two_distinct_offices` checks both Ahmedabad outcomes and leaves another location outside this particular mapping.

### 13. An Additional Chief Judicial Magistrate's powers depend on the High Court's direction

BNSS section 10(2) permits appointment of an Additional Chief Judicial Magistrate and assigns all or any Chief Judicial Magistrate powers as the High Court directs. A label transposition in a court manual does not itself establish the scope of that direction. [All or any powers as High Court directs](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=5)

**Lean.** `an_additional_chief_judicial_magistrates_power_depends_on_high_court_direction` checks whether the particular power is directed, with the covered appointment assumed.

### 14. The Civil Manual's new note uses a different spelling of the evidence statute

The note on pending evidence proceedings spells the title Bharatiya Shakshya Adhiniyam. The enacted title and the neighboring section 129 and 130 insertion use Bharatiya Sakshya Adhiniyam. The spelling difference can break exact-title indexing. [Spelling in the note](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/06._Notification_Civil_Manual_03.11.2026_14240_ocr.pdf#page=2) · [Enacted title](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=1)

**Lean.** `the_civil_manual_introductory_note_uses_a_different_evidence_act_spelling` compares the two transcribed title spellings.

## Custody, disclosure, committal and trials

### 15. Criminal Manual paragraph 20 directs the reader to the wrong subsection at detention expiry

The new paragraph 20(2) sends readers to BNSS section 187(2) when the investigation or charge sheet has not been completed within the stated sixty- or ninety-day period. Section 187(3) sets those total limits and the release provision. Subsection (2) itself refers to the detention periods provided by subsection (3). [Paragraph 20's published expiry locator](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=6) · [Initial custody subsection points to subsection 3](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=59) · [Total-period expiry rule](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=60)

**Lean.** `criminal_manual_paragraph_20_puts_the_detention_expiry_in_the_wrong_subsection` compares the Manual's stated expiry address with the enacted subsection containing the rule.

### 16. BNSS section 187(2) uses both an aggregate and an initial-window limit

The central text permits the fifteen-day period in whole or in parts within the specified initial forty or sixty days of the applicable overall detention period. Reading only the fifteen-day number loses the independently stated initial window. [Manual's aggregate-period wording](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=5) · [Statute's separate initial window](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=59)

**Lean.** `the_new_police_custody_limit_has_a_total_and_an_initial_window` tests the total and initial-window limits as separate numerical inputs.

### 17. BNSS section 187(3) ties its overall period to the punishment class

The section gives ninety days for the class defined by death, life imprisonment or a term of ten years or more. It gives sixty days for the other class. The total-period choice has a separate statutory basis from the fifteen-day custody tranche. [Ninety-day class](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=60)

**Lean.** `section_187_uses_different_statutory_maxima_for_the_two_punishment_classes` checks the stated periods using the statutory punishment classification as an input.

### 18. Release under the expiry provision requires readiness and furnishing of bail

The expiry sentence in section 187(3) links release to being prepared to and furnishing bail. Explanation I separately describes detention while bail is not furnished. Expiry and the bail condition are distinct. [Readiness and furnishing requirement](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=60)

**Lean.** `section_187_release_at_expiry_has_a_separate_bail_condition` checks the expiry and furnishing premises independently.

### 19. Police-custody production retains the specific in-person requirement

The introductory Manual note recognizes electronic production generally. Paragraph 17's more specific insertion reproduces section 187(4), which requires in-person production the first time and subsequently while the accused remains in police custody. [General electronic production wording](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=2) · [Specific police-custody provision](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=4) · [Continued in-person requirement](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=60)

**Lean.** `electronic_production_does_not_supply_the_police_custody_production_condition` tests the in-person requirement in the police-custody branch.

### 20. Further judicial-custody detention has two stated production modes

The same Manual insertion and central provision permit further judicial-custody detention on production in person or by audio-video electronic means. That branch is distinct from the police-custody requirement. [Manual's further judicial custody wording](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=4) · [Permitted production modes in that branch](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=60)

**Lean.** `the_further_judicial_custody_route_allows_both_recorded_production_modes` tests each stated production mode and the absence of both, assuming the further judicial-custody branch.

### 21. Section 230 identifies a separate victim recipient condition

The enacted police-report disclosure provision identifies the accused as a recipient and also the victim if represented by an advocate. The victim condition is part of the recipient rule. [Recipients and advocate qualifier](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=75)

**Lean.** `the_section_230_victim_recipient_condition_is_separate_from_accused_status` checks the two recipient routes assuming the police-report provision applies.

### 22. The Manual's section 230 summary places the victim after the deadline trigger

Paragraph 81's replacement places the phrase about the accused and represented victim after the words describing production or appearance. In section 230 the time starts with production or appearance of the accused. The represented-victim phrase appears separately in the recipient clause. [Manual's phrase order](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=19) · [Accused appearance before the separate recipient clause](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=75)

**Lean.** `the_manual_places_the_victim_phrase_after_the_section_230_trigger` compares the placement of the recipient phrase with the enacted clock wording.

### 23. The fourteen-day ceiling is explicit in the new police-report disclosure section

The Manual groups CrPC section 207 and BNSS section 230 in one replacement. Section 207 uses a duty to furnish without delay. Section 230 adds a specific outer ceiling of fourteen days tied to production or appearance of the accused. [Earlier section 207 timing words](https://crpf.mha.gov.in/writereaddata/images/pdf/CrPC_1973_IN_ENGLISH.pdf#page=89) · [New fourteen-day ceiling](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=75)

**Lean.** `the_formal_fourteen_day_limit_is_stated_in_the_new_section` checks which enacted provision expressly supplies the fourteen-day cap.

### 24. An electronically supplied copy and the inspection route have different predicates

The central text deems electronically supplied documents duly furnished. For a voluminous document, it separately states the circumstances for permitting inspection in court. The Manual reproduces both routes in paragraph 81. [Deemed furnishing on electronic supply](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=20) · [Voluminous-document provision](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=75)

**Lean.** `section_230_distinguishes_an_electronic_copy_from_the_special_inspection_branch` checks electronic supply independently of the two conditions used for the inspection example.

### 25. Section 232 uses the disclosures applicable to either institution route

Before committing a case, section 232 expressly refers to compliance with section 230 or section 231. Section 230 concerns the police-report route. Section 231 concerns the stated class of cases instituted otherwise than on a police report. [Police-report disclosure](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=75)

**Lean.** `section_232_accepts_compliance_with_either_applicable_disclosure_section` selects the disclosure address using the manner of institution as the input.

### 26. Criminal Manual paragraph 83 names only one of the new committal disclosure routes

The new Manual paragraph introduces the section 232 procedure as a case where section 231 applies. Section 232 covers cases instituted on a police report or otherwise and expressly uses either section 230 or section 231 as applicable. The paragraph's introductory cross-reference leaves the police-report branch implicit. [Manual's introductory section 231 reference](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=22) · [Both statutory institution paths](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=75)

**Lean.** `criminal_manual_paragraph_83_mentions_only_one_of_two_committal_document_routes` computes the additional statutory disclosure section missing from the Manual's introductory list.

### 27. The earlier and new committal instructions use different start events

The old-code branch in paragraph 83 uses an administrative two-month target measured from submission of the charge sheet. The BNSS branch uses ninety days from the date on which the Magistrate takes cognizance. The measures describe distinct events and sources. [Earlier two-month instruction](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=22) · [New cognizance trigger](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=23) · [Enacted new committal period](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=76)

**Lean.** `the_two_committal_regimes_use_different_triggers_and_units` compares the trigger and duration in the two recorded instructions.

### 28. The committal extension separately requires recorded reasons

BNSS section 232 states the ordinary ninety days and provides for extension, with a stated ceiling of one hundred and eighty days and reasons recorded in writing. The Manual reproduces the two quantities and the reasons condition separately. [Official extension wording](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=76) · [Manual stated conditions](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=23)

**Lean.** `section_232_extension_has_a_stated_limit_and_recorded_reasons` checks the transcribed cap and reasons gate, without adding the cap to the ordinary period.

### 29. The second committal proviso requires forwarding qualifying applications

In cases triable by the Court of Session, the proviso covers an application before the Magistrate by the accused, the victim or a person authorised by such person. It directs forwarding the application with the committal. [Forwarding obligation](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=76) · [Applicants and forwarding event](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=23)

**Lean.** `the_committal_proviso_requires_forwarding_qualifying_applications` checks the case category, application and filer conditions.

### 30. The revised adjournment instructions have separate cause, hearing, reasons and cap conditions

The new paragraphs 93 and 94 record a beyond-control condition, hearing of the other party's objections, written reasons and up to two adjournments in the stated circumstance. Counting adjournments alone misses the gate described by BNSS section 346. [Manual states the two-adjournment cap and procedure](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=25) · [Central adjournment proviso](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=105)

**Lean.** `the_reported_adjournment_rule_requires_cause_hearing_reasons_and_the_cap` tests each condition in the printed exceptional route.

### 31. The optional BNSS summary trial category has a maximum term and separate exclusions

Section 283(2) addresses offences within a three-year maximum term and excludes offences punishable with death or life imprisonment. It uses distinct hearing and reason conditions in addition to the punishment class. [Ceiling and exclusions](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=89)

**Lean.** `the_new_optional_summary_gate_uses_a_ceiling_and_separate_exclusions` tests the punishment-class ceiling and exclusions under section 283(2).

### 32. The Manual's literal three-year phrase is narrower than the statutory ceiling

The new summary-trial paragraph describes the discretionary category as offences punishable with imprisonment for three years. The statute uses a term not exceeding three years, with its death and life exclusions. An exact three-year filter would miss otherwise eligible lower terms. [Manual's three-year description](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=27) · [Statutory term ceiling](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=89)

**Lean.** `the_literal_three_year_reading_is_narrower_than_the_statutory_ceiling` compares that literal filter with the statutory ceiling at two and three years.

### 33. The listed summary cases have a distinct mandatory branch

Section 283(1) directs the designated Chief Judicial Magistrates and Magistrates of the first class to try the listed offences summarily. The Manual places the listed clauses separately from the discretionary three-year category. [Manual's separate listed-offence branch](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=27) · [Statutory class of Magistrates](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=89)

**Lean.** `listed_summary_offences_use_a_separate_mandatory_route` checks the designated-Magistrate and listed-offence predicates together.

### 34. The optional summary route keeps the accused's hearing and written reasons separate

Section 283(2) requires a reasonable opportunity for the accused to be heard and reasons recorded in writing before the Magistrate makes the discretionary summary determination. The Manual preserves both conditions in the replacement. [Manual hearing and reasons](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=27) · [Central hearing and reason predicates](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=89)

**Lean.** `a_discretionary_summary_trial_uses_both_procedural_conditions` tests both conditions given an otherwise eligible case.

### 35. The summary sentence cap is three months, with eligibility measured separately

The discretionary eligibility threshold in section 283(2) uses years. After conviction in a summary trial, section 285(2) limits a sentence of imprisonment to three months. Paragraph 101 retains the distinction. [Manual three-month sentence cap](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=27) · [Central sentence cap](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=90)

**Lean.** `the_summary_sentence_cap_and_eligibility_ceiling_use_different_units` compares the quantities with their different units and tests the separate eligibility example.

### 36. The session-trial judgment direction gives an ordinary time and a reasons-based extension

The paragraph 115 insertion follows the trial-before-a-Court-of-Session rule in section 258(1). That section sets thirty days from completion of arguments and a period of up to forty-five days with written reasons. [Paragraph 115 identifies section 258](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=29) · [Manual extension and written reasons](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=30) · [Central session-trial period](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=83)

**Lean.** `the_sessions_judgment_rule_has_an_ordinary_and_a_reasons_based_period` checks the thirty-day and recorded-reasons branches.

### 37. The general judgment timing rule uses a different start event

Section 392(1) concerns pronouncement of judgment in every trial in a criminal court of original jurisdiction and uses termination of trial for its forty-five-day outer period. Section 258(1) measures the sessions-trial period from completion of arguments. [General pronouncement event and period](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=121) · [Sessions-trial clock starts with arguments](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=83)

**Lean.** `the_two_judgment_rules_use_distinct_starting_events` compares the two start events without treating the durations as interchangeable.

### 38. The Manual's absence paragraph includes two distinct correspondence branches

The earlier paragraph 97 uses old sections 256 and 317 for the absence of a complainant or an accused. The notice appends BNSS sections 279 and 355 together after the old section 317 wording. The two new provisions have separate subjects despite their shared position in the instruction. [Earlier paragraph contains both references](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/The_Criminal_Manual%2C_1977_amended_till_02.11.2026_679.pdf#page=66) · [One insertion gives both new sections](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=25)

**Lean.** `the_absence_paragraph_has_separate_complainant_and_accused_correspondences` checks the two pairings conditional on the transcribed old and new sections.

### 39. The Criminal Manual notice replaces an old section 503 witness-commission locator

The 2 November edition still names section 503 of the earlier Code in the witness-commission paragraph. The notice gives the 1973 Code's section 284 and BNSS section 319 as the two new addresses in the same instruction. [Earlier witness-commission locator](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/The_Criminal_Manual%2C_1977_amended_till_02.11.2026_679.pdf#page=49) · [Both replacement addresses](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=16)

**Lean.** `the_witness_commission_amendment_replaces_an_inherited_earlier_locator` checks the retained old locator against the two explicit replacement locators.

## Civil Manual and High Court Rules

### 40. The Civil Manual retains separate State-record and official-confidence locators

Civil Manual paragraph 84 adds BSA sections 129 and 130 alongside Evidence Act sections 123 and 124. The old and new Acts distinguish affairs-of-State records from official confidential communications. [Earlier privilege locators](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/06._Notification_Civil_Manual_03.11.2026_14240_ocr.pdf#page=2) · [Separate new privilege sections](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=37) · [Earlier affairs of State privilege](https://indiacode.gov.in/server/api/core/bitstreams/4a3677bf-e488-4689-bf30-6ae29255a3ba/content#page=51)

**Lean.** `the_civil_manual_preserves_separate_official_record_and_confidence_references` checks the two printed pairs and tests that they are not interchangeable.

### 41. Proof of legislative proceedings changes from a numbered paragraph to a lettered clause

The Civil Manual paragraph 90 insertion pairs Evidence Act section 78(2) with BSA section 77(b), and also inserts wording for Parliament or a State Legislature. A citation index that preserves the section number while discarding the subdivision will lose the actual change. [Old subsection and new clause](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/06._Notification_Civil_Manual_03.11.2026_14240_ocr.pdf#page=2) · [New public-document evidence section](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=26)

**Lean.** `proof_of_legislative_proceedings_uses_a_numbered_to_lettered_locator_change` compares the printed numbered and lettered addresses.

### 42. The Civil Manual replaces a historical list with separate 1973 Code and BNSS lists

The paragraph 286 instruction replaces the historical list 476, 476-A, 478 and 480 with sections 340, 341 and 345 of the 1973 Code and sections 379, 380 and 384 of BNSS. The historical citation inventory and the two explicitly named code inventories use different locator sets. [Historical list](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/06._Notification_Civil_Manual_03.11.2026_14240_ocr.pdf#page=3)

**Lean.** `the_civil_manual_replaces_the_historical_list_with_two_explicit_code_lists` checks the printed group sizes and the distinction between the two new lists, without treating it as a completeness determination.

### 43. The clerk-examination exemption wording changes the conjunction between the two codes

Civil Manual paragraph 569(14) concerns a degree-based exemption from two departmental examination papers. At the relevant subject list, the new notice substitutes and for or between the Criminal Procedure Code and BNSS. This amendment changes the text of an examination condition. [Existing subject-list conjunction](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/The_Civil_Manual%2C_1960_volume_1_amended_till_02.11.2026.pdf#page=296) · [New conjunction at paragraph 569](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/06._Notification_Civil_Manual_03.11.2026_14240_ocr.pdf#page=4)

**Lean.** `the_civil_exam_amendment_changes_the_join_between_the_two_codes` compares the conjunction in the preceding consolidation with the one in the substitution instruction.

### 44. The single-judge security classification correctly changes Chapter VIII to Chapter IX

Rule 2 under the Criminal heading, sub-rule (7), concerns appeals or revisions from old Chapter VIII security orders. Its new reference to BNSS Chapter IX matches the security chapter. BNSS Chapter X concerns maintenance. The preceding rule's actual subject resolves the apparent chapter mismatch. [Earlier rule refers to Chapter VIII](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/GHC_RULES_1993_AMENDED_ON_02.04.2026.pdf#page=6) · [New single-judge chapter text](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/05._Notification_High_Court_03.11.2026_4930_ocr.pdf#page=2) · [New security chapter](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=36) · [Separate new maintenance chapter](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=42)

**Lean.** `the_single_judge_security_rule_uses_the_security_chapter_in_both_codes` checks the security mapping while distinguishing the new chapter for maintenance.

### 45. The High Court appeal rule corrects an inherited roman subsection label

Rule 2 under the Criminal heading, sub-rule (6), prints section 341(i) in the April consolidation. The amendment replaces (i) with (1) and adds the corresponding BNSS section 380(1). The older label and new section address are separate changes. [Earlier roman-looking reference](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/GHC_RULES_1993_AMENDED_ON_02.04.2026.pdf#page=6) · [Subsection correction](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/05._Notification_High_Court_03.11.2026_4930_ocr.pdf#page=1)

**Lean.** `the_high_court_appeal_rule_corrects_the_old_subsection_and_names_the_new_one` checks the visual distinction between the two old-label spellings and the stated new address.

### 46. The High Court appearance rule adds the renumbered court-administration offences chapter

Rule 433(3)(xvi) concerns continuance of an advocate's appearance in the specified related proceedings. The previous text cites CrPC Chapter XXVI. The notice gives BNSS Chapter XXVIII for the new Code's provisions on offences affecting administration of justice. [Earlier advocate-appearance chapter reference](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/GHC_RULES_1993_AMENDED_ON_02.04.2026.pdf#page=167) · [New chapter under Rule 433](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/05._Notification_High_Court_03.11.2026_4930_ocr.pdf#page=5) · [New administration-of-justice heading](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=118)

**Lean.** `the_advocate_appearance_rule_adopts_the_distinct_new_court_justice_chapter` checks the two identified chapter numbers.

## Reporting returns and forms

### 47. Annual Statement 11 points public-tranquillity cases at the elections chapter

Item 219 adds BNS Chapter IX to the returns row for offences against public tranquillity. Chapter IX concerns elections and the public-tranquillity heading is Chapter XI. The directions as printed could put a different class of case in the row. [Annual Statement 11 public-tranquillity insertion](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=66) · [Chapter IX is elections](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=50) · [Chapter XI is public tranquillity](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=54)

**Lean.** `the_annual_return_gives_the_election_chapter_for_public_tranquillity` compares the inserted chapter with the enacted chapter headings for both subjects.

### 48. The rendered contempt row resolves a chapter-number OCR error

The embedded text of item 224 appears to give BNS Chapter XII for contempt of lawful authority. The rendered continuation gives Chapter XIII, which is the enacted chapter for that subject. The adjacent public-servant row uses Chapter XII. [Contempt row begins at item 224](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=66) · [Embedded text reads XII](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=67) · [Chapter XII is offences by or relating to public servants](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=57) · [Chapter XIII is contempt of authority](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=59)

**Lean.** `the_rendered_contempt_row_resolves_the_chapter_number_in_the_text_layer` compares the rendered and enacted locators with the distinct OCR output.

### 49. Annual Statement 11 leaves the BNS chapter implicit for document offences

Item 233 appends a BNS title to the row for document and trade or property-mark offences. It gives no new chapter number within that insertion. The enacted BNS chapter heading for the document and property-mark category is Chapter XVIII. [Document offences insertion leaves chapter implicit](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=68) · [Enacted subject heading](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=92)

**Lean.** `the_new_document_offence_label_leaves_its_chapter_implicit` records the omission of an express chapter number and the identifiable enacted number.

### 50. The preceding Annual Statement 2 cites chapters beyond the 1973 Code

Note (2) to Annual Statement 2 in the 2 November Criminal Manual assigns Chapters XLII and XLVI to the Criminal Procedure Code, 1973. The 1973 Code's final chapter is XXXVII. Those labels cannot resolve against the named code's chapter inventory. [Existing note prints XLII and XLVI](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/The_Criminal_Manual%2C_1977_amended_till_02.11.2026_679.pdf#page=320) · [1973 Code ends with Chapter XXXVII](https://crpf.mha.gov.in/writereaddata/images/pdf/CrPC_1973_IN_ENGLISH.pdf#page=164)

**Lean.** `the_existing_annual_note_names_two_chapters_outside_the_1973_code` checks the list of transcribed subsection-independent chapter numbers against the last chapter numbered in the 1973 Code.

### 51. Item 205's replacement anchor differs from the preceding Annual Statement 2 text

The November instruction seeks XXVII before section 369 in Note (2). The 2 November Manual instead prints XLVI before section 330 in that position. The nearby addition of a BNSS list is a separate operation. A literal replacement of the stated pair in the preceding consolidation cannot find it. [First half of the replacement anchor](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=62) · [Second half of the replacement anchor](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=63) · [Actual existing position in Note 2](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/The_Criminal_Manual%2C_1977_amended_till_02.11.2026_679.pdf#page=320)

**Lean.** `the_annual_note_chapter_replacement_names_a_different_parent_chapter_and_section` compares the chapter and section numbers in the instruction and the preceding note.

### 52. Form 88's update corrects the earlier police-report locator

The Form 88 amendment shows an existing heading using old section 172 for the date of final report. It substitutes section 173 of CrPC and section 193 of BNSS. In the old Code, section 172 concerns the case diary and section 173 concerns the report on completion. [Earlier heading and corrected old-code address](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=85) · [Old report provision](https://crpf.mha.gov.in/writereaddata/images/pdf/CrPC_1973_IN_ENGLISH.pdf#page=77) · [New report provision](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=62)

**Lean.** `the_police_report_register_amendment_corrects_the_crpc_locator_as_well` checks the earlier address and the two report addresses stated by the amendment.

### 53. Form 68's serial number is distinct from its two cited section addresses

In the Form 68 instruction the left column contains 68. The right column visibly cites CrPC section 356(1) and BNSS section 394(1). Reading across columns in the OCR layer made the automated pair scan assign 68 as the earlier statutory citation. The rendered page resolves that candidate as a layout artefact. [CrPC locator visible in the right column](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=84) · [Inserted BNSS counterpart](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=85)

**Lean.** `form_68s_label_is_distinct_from_the_two_visible_section_addresses` compares the form number with the two visible section addresses.

### 54. The public-health and religion rows document distinct new-code chapter numbers

The annual return adjusts old Chapter XIV on public health to BNS Chapter XV and old Chapter XV on religion to BNS Chapter XVI. The checks give positive controls for two adjacent rows where the chapter number changes correctly. [Public health receives BNS Chapter XV](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=68) · [Chapter XV public health heading](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=73) · [Chapter XVI religion heading](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=77)

**Lean.** `the_annual_return_uses_distinct_public_health_and_religion_changes` compares the two transcribed shifts and checks the distinct new addresses.

### 55. The Ahmedabad note separately changes the names of the courts

The new note maps the two office designations in one instruction and the corresponding Court of designations in a second instruction. The court-title strings preserve the distinction between the chief and additional office. [Separate court-designation instruction](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=2)

**Lean.** `the_designation_note_propagates_the_two_distinct_court_titles` checks the new titles in the two transcribed court-name pairs.

## Statements and procedural safeguards

### 56. The statement-recording provision has a conditional fallback when a woman Magistrate is unavailable

The Gujarat instruction for paragraph 39A reproduces the new section 183 safeguards for covered cases. The male Magistrate fallback in the central provision is conditional on the absence of a woman Magistrate and requires the presence of a woman. [Manual's woman Magistrate instruction](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=14) · [Central fallback and presence safeguard](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=57)

**Lean.** `the_section_183_fallback_preserves_the_presence_requirement` tests both availability and presence as independent inputs for the fallback.

### 57. The covered disability-statement route preserves both assistance and recording

For the covered temporarily or permanently disabled person, the provision requires assistance of an interpreter or special educator and audio-video recording of the statement. The Gujarat insertion separately reproduces the assistance and recording conditions. [Assistance in the Manual](https://gujarathighcourt.nic.in/hccms/sites/default/files/rules_files/07._Notification_Criminal_Manual_03.11.2026_21720_ocr.pdf#page=15) · [Recording requirement after assistance](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=57)

**Lean.** `the_disability_statement_route_keeps_assistance_and_recording_distinct` tests either listed type of assistance with recording, and the two failure cases with one condition absent.

### 58. A qualifying recorded disability statement has a distinct examination-in-chief effect

BNSS section 183(6)(b) treats the statement of the covered disabled person recorded under the stated clause as examination-in-chief under BSA section 142. It preserves the corresponding opportunity for cross-examination. The recorded statement and covered status both matter. [Evidence effect and correct statutory address](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=57)

**Lean.** `recorded_disability_statements_have_a_distinct_examination_in_chief_effect` checks the conditions for the stated examination-in-chief treatment.

## Scope and reproduction

The topic screen used the upstream file inclusion predicate on 102,255 pinned India Law records and found 4,686 category matches in 2,673 documents. The focused scan used all 98 PDF pages of the three notices and detected 437 instruction phrases and 184 candidate reference pairs. 183 pairs agree with a main section in the NCRB table. The remaining candidate joined a form number to a section address. The rendered page resolves that case.

The comparison tests detected main sections and captures subsection text separately. The manual review checks chapter headings, precise anchors and procedural conditions. The notices carry serials through 301 in the Criminal Manual, 10 in the Civil Manual and 23 in the High Court Rules. The direction count includes several instructions within single serial entries.

Use the PDFs and comparison tables recorded in the source manifest. Extract the PDF text with physical page delimiters `--- PDF N ---` from page one. Use the indicated text extraction mode for each PDF and keep blank page records for image-only pages. The layout observations document numeral and column checks against rendered pages.

```sh
python vulnerabilities/tools/scan_gujarat_criminal_code_transition.py \
  /path/to/india-corpus /path/to/global-law/vulnerabilities/scripts /path/to/sources \
  vulnerabilities/data/gujarat-criminal-code-transition /path/to/results
```

[Lean proofs](lean/IndiaGujaratCriminalCodeTransition.lean) · [Source manifest](data/gujarat-criminal-code-transition/sources.csv) · [Text checks](data/gujarat-criminal-code-transition/checked-anchors.csv) · [Numbered units](data/gujarat-criminal-code-transition/numbered-units.csv) · [Layout observations](data/gujarat-criminal-code-transition/manual-evidence.csv) · [Corpus coverage](data/gujarat-criminal-code-transition/corpus-coverage.csv) · [Corpus hits](data/gujarat-criminal-code-transition/corpus-mentions.csv) · [Detected instructions](data/gujarat-criminal-code-transition/notification-directions.csv) · [Detected citation pairs](data/gujarat-criminal-code-transition/notification-citation-pairs.csv)
