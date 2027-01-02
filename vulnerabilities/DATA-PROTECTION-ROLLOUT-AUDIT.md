# Digital personal data protection rollout

The Digital Personal Data Protection Act, 2023 and the Digital Personal Data Protection Rules, 2025 have phased commencement. This pass checks the principal Act and rules, Board constitution and recruitment, Consent Manager procedure, the amendment to the RTI Act and a state Aadhaar instrument. It records twelve findings with individual [Lean proofs](lean/IndiaDataProtectionRollout.lean). The date of review is 9 December 2026. [Act](https://egazette.gov.in/WriteReadData/2023/248045.pdf) · [Commencement](https://egazette.gov.in/WriteReadData/2025/267647.pdf#page=2) · [Final rules](https://egazette.gov.in/WriteReadData/2025/267650.pdf#page=24)

## Commencement and the Consent Manager phase

### 1. The published records yield two dates for the registration anniversary

G.S.R. 843(E) and rule 1 of G.S.R. 846(E) use Gazette publication as the starting event for their phased dates. The issues are dated 13 November 2025. Their electronic Gazette identifiers carry 14 November and the published PDFs contain signatures dated 14 November. The Press Information Bureau's 2025 release says the rules were notified on 14 November. Its November 2026 launch release gives 13 November 2026 as the start of Consent Manager registration. Using the two dated records yields anniversaries a day apart. The PDF signatures show when those copies were signed. The statutory question turns on when publication occurred. [Act appointment, both Gazette pages](https://egazette.gov.in/WriteReadData/2025/267647.pdf) · [Final rule 1](https://egazette.gov.in/WriteReadData/2025/267650.pdf#page=24) · [2025 government release](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2190655&lang=2&reg=3) · [2026 government release](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2336151&lang=1&reg=3)

**Lean.** `gazette_dates_yield_distinct_registration_anniversaries` compares each recorded date's one-year anniversary with the launch release's stated start. It assumes the dates in the two official records and leaves the legal publication date open.

### 2. Application intake opened before a deciding Board was publicly identified

The November 2025 notices establish the Board and specify four Members besides the Chairperson. In August 2026 the Government told Parliament that those positions were to be filled through a selection committee. In October the Kerala High Court recorded the Union's statement that the Board had yet to be made functional and expressed its expectation that it would be made functional within eight weeks. The Government announced public application intake on 14 November, and rule 4(2) assigns evaluation and registration decisions to the Board. This review found no published appointment notice for a Chairperson or Member through 9 December. Those records establish the launch and a gap in public evidence of a body able to take the decisions. They leave any unpublished appointments or individual applications open. [Establishment](https://egazette.gov.in/WriteReadData/2025/267648.pdf#page=2) · [Board strength](https://egazette.gov.in/WriteReadData/2025/267649.pdf#page=2) · [Parliamentary answer](https://sansad.in/getFile/lsapps/loksabhaquestions/annex/188/AU3960_GyWSTk.pdf?source=lsapps) · [Kerala High Court, 2026:KER:77409](https://www.24law.in/story/make-data-protection-board-functional-within-8-weeks-kerala-high-court-flags-privacy-concerns-over) · [Government launch](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2336151&lang=1&reg=3) · [Rule 4](https://egazette.gov.in/WriteReadData/2025/267650.pdf#page=25)

**Lean.** `intake_can_open_without_enough_identified_appointees_for_a_meeting` checks the launched intake against the notified five seats and the rule's one-third quorum. It assumes the number of appointees identified in the reviewed public records and leaves the factual status of any unpublished appointments open.

### 3. The registration inquiry power begins before the general inquiry and penalty provisions

Section 27(1)(d) assigns the Board early inquiries into breaches of Consent Manager registration conditions and refers to penalties under the Act. Section 28 supplies the detailed procedure for inquiries and leads to section 33 for monetary penalties. Both sections are in the later tranche. Rule 4(4)–(6) separately provides for remediation, suspension, cancellation and information requests. The early regulator therefore has express rule-based tools over registration, while the commencement notice defers the Act's general inquiry and monetary-penalty sequence. [Act, sections 27–28](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=14) · [Section 33](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=16) · [Phase assignments](https://egazette.gov.in/WriteReadData/2025/267647.pdf#page=2) · [Rule 4](https://egazette.gov.in/WriteReadData/2025/267650.pdf#page=25)

**Lean.** `consent_manager_inquiry_opens_before_its_procedure_and_penalty` compares the three Gazette phases. It assumes section 28 and section 33 are the named general procedure and penalty provisions. It leaves scope for action under rule 4 and legal consequences of any inquiry to the applicable law.

### 4. A Rule 4 order can precede the ordinary tribunal appeal

Rule 4(2) authorises refusal of an application and rule 4(5) authorises suspension or cancellation of registration. Section 44(1), already in the first phase, gives the Telecom Disputes Settlement and Appellate Tribunal the jurisdiction conferred under the DPDP Act. The ordinary appeal right in DPDP section 29 and the digital appeal process in rule 22 both await the eighteen-month phase. The early application and registration rules can therefore produce decisions before the ordinary appellate route in the Act commences. A challenge under constitutional jurisdiction is a separate question. [Rule 4](https://egazette.gov.in/WriteReadData/2025/267650.pdf#page=25) · [Rule 22](https://egazette.gov.in/WriteReadData/2025/267650.pdf#page=31) · [Act, section 29](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=15) · [TRAI amendment](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=20) · [Phased appointment](https://egazette.gov.in/WriteReadData/2025/267647.pdf#page=2)

**Lean.** `rule4_orders_can_precede_the_ordinary_tribunal_appeal` compares the launch phase for registration orders with the phase for the statutory right and procedure. It also checks the earlier assignment of tribunal jurisdiction. It leaves the availability of other remedies open.

## Board procedure and statutory references

### 5. The meeting rule can select a different acting chair

Act section 23(3) gives the Chairperson's functions to the senior-most Member when the Chairperson is unable to discharge them, including because of absence. Rule 19(2) lets the Members present choose a Member to chair a meeting in the Chairperson's absence. When the senior-most Member is present, the two texts can still identify different people. Treating the meeting chair separately from the acting holder of the Chairperson's statutory functions could reconcile the provisions. [Act, section 23](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=13) · [Rule 19](https://egazette.gov.in/WriteReadData/2025/267650.pdf#page=31)

**Lean.** `meeting_choice_can_differ_from_the_statutory_acting_chair` constructs a meeting with both a senior and a junior Member present. It shows a choice among those present that differs from the senior member. It assumes the statute and rule are being compared for the same absence and leaves their legal reconciliation open.

### 6. The inquiry rule limits each extension and supplies no aggregate deadline

Rule 19(9) gives the Board six months for an inquiry and allows extensions of up to three months at a time, with written reasons. The phrase sets the length of one extension and supplies no express numerical limit on the number. The Act's general procedure and the rule's reasons requirement remain relevant to any particular extension. [Rule 19(9)](https://egazette.gov.in/WriteReadData/2025/267650.pdf#page=31) · [Act, section 28](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=14)

**Lean.** `per_extension_limit_does_not_supply_a_total_inquiry_limit` proves that repeated three-month extensions can exceed any proposed aggregate bound in the model. It assumes that the text's individual extension limit applies independently at each step. It leaves the legality of issuing or renewing a particular extension open.

### 7. The Board's public-servant provision retains the repealed Penal Code address

Section 25 deems Board Members, officers and employees acting under the Act to be public servants by reference to Indian Penal Code section 21. The Bharatiya Nyaya Sanhita repealed that Code from 1 July 2024 and defines public servant in section 2(28). Section 25 commenced in the November 2025 tranche. The General Clauses Act's rule for corresponding re-enacted provisions informs how the reference is read. [Act, section 25](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=13) · [BNS definitions and repeal](https://www.indiacode.nic.in/bitstream/123456789/20062/1/a2023-45.pdf) · [BNS commencement](https://egazette.gov.in/WriteReadData/2024/252353.pdf#page=2) · [General Clauses Act, section 8](https://www.indiacode.nic.in/bitstream/123456789/2328/1/189710.pdf#page=10)

**Lean.** `board_public_servant_deeming_provision_cites_the_repealed_code` checks the earlier repeal and the two Act-and-section addresses. It assumes the transcribed source provisions and leaves the legal status of particular officials open.

## Rules scheduled for the later phase

### 8. The grievance publication sentence omits what must be published

Rule 14(3) uses the verb “publish” followed by the medium and a reasonable period capped at ninety days. It gives the verb no express object. The later phrase refers to responding to grievances within that period. Section 13(2) requires a response within a prescribed period and section 40(2)(o) provides for prescribing the time. That context supports publishing the response period, while the printed sentence leaves the publication obligation incomplete. The December corrigenda did not amend this sentence. [Rule 14(3)](https://egazette.gov.in/WriteReadData/2025/267650.pdf#page=30) · [Act, section 13](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=10) · [Act, section 40](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=18) · [December corrigenda](https://egazette.gov.in/WriteReadData/2025/268455.pdf)

**Lean.** `rule14_grievance_sentence_gives_a_period_without_a_publication_object` checks the transcribed features of the sentence, including the period and the missing publication object. It leaves the operative interpretation to the applicable law.

### 9. A narrow reading of the rights request rule can omit voluntarily supplied data

Sections 11(1) and 12(1) include processing under section 7(a) in their references to previously given consent. Section 7(a) covers data voluntarily provided for a specified purpose where the person has not indicated that she objects to its use. Rule 14(2) identifies the Data Fiduciary to whom consent was previously given, with no matching express reference to section 7(a). Reading its words “under the Act” to incorporate the parent text preserves the statutory scope. A form or workflow that treats prior express consent as a separate prerequisite would miss the section 7(a) case. [Act, section 7](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=6) · [Section 11](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=9) · [Section 12](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=10) · [Rule 14](https://egazette.gov.in/WriteReadData/2025/267650.pdf#page=30)

**Lean.** `a_formal_consent_reading_of_rule14_is_narrower_than_the_act` checks the voluntarily supplied case against the express Act wording and the specified narrow reading of the rule. It assumes that narrow reading for the comparison and leaves the outcome of particular requests open.

### 10. The one-year deletion wording can reach data still needed to serve its purpose

Act section 8(7) starts general erasure on withdrawal or when the original purpose is reasonably assumed no longer served, subject to legally required retention. Rule 8(3) separately directs at least one year of retention for the Seventh Schedule purposes and erasure after that period unless further retention is required by another law or notified by the Government. One literal reading of “such personal data” reaches a working record whose one-year clock has elapsed even while the original purpose continues. Reading the direction as applying to the record retained for the specified regulatory purposes can preserve independently lawful service processing. Rule 8(1) separately supplies the inactivity test for listed classes. [Act, section 8](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=8) · [Rule 8](https://egazette.gov.in/WriteReadData/2025/267650.pdf#page=27) · [Seventh Schedule](https://egazette.gov.in/WriteReadData/2025/267650.pdf#page=40)

**Lean.** `rule8_one_year_erasure_text_can_reach_data_for_a_continuing_purpose` uses a continuing purpose, no withdrawal and a completed year. It assumes the working record falls within the rule's literal erasure direction, with no later processing or legal retention requirement changing the example. It leaves actual handling of a particular record open.

## References to the rollout in other laws

### 11. The broader RTI exemption starts before the DPDP access right

Section 44(3) replaced RTI Act section 8(1)(j) in the first phase. The old clause tested the relationship to public activity or interest and whether disclosure would cause an unwarranted invasion of privacy, with a public-interest qualification. The replacement exempts information relating to personal information without those tests in clause (j). RTI section 8(2) retains a public-interest override. The DPDP right of access in section 11 is separately in the eighteen-month phase. The Supreme Court office report records the challenge and relief sought. [Former RTI Act, section 8](https://www.indiacode.nic.in/bitstream/123456789/13072/1/rti_act_2005.pdf#page=8) · [Substituted section 8](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_26_36_00004_200522_1517807322955&filename=a2005-22.pdf&type=actfile#page=11) · [DPDP commencement](https://egazette.gov.in/WriteReadData/2025/267647.pdf#page=2) · [Supreme Court office report](https://api.sci.gov.in/officereport/2026/45589/45589_2026_2026-10-27_2261.pdf#page=1)

**Lean.** `broader_rti_clause_begins_before_the_data_access_right` compares clause (j) alone for personal information connected to public activity whose disclosure would not cause unwarranted invasion. It checks the earlier RTI start and the later DPDP section 11 start. It leaves the separate public-interest override, and the outcome of any request or litigation, open.

### 12. Bihar’s Aadhaar notice describes future processing safeguards as already operative

Bihar's 9 February 2026 Aadhaar notice for welfare schemes states that the DPDP Act has come into force as the framework mandating protection in digital processing. The provisions governing processing, safeguards and Data Principal rights are in the eighteen-month tranche. At that date the definitions, Board provisions and other first-phase provisions had commenced. The notice separately invokes the Aadhaar Act and its good governance rules for the authorisation. The timing mismatch concerns the stated operation of DPDP safeguards. [Bihar Gazette, recital](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/187_2_2026.pdf#page=1) · [Authorisation](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/187_2_2026.pdf#page=2) · [DPDP commencement](https://egazette.gov.in/WriteReadData/2025/267647.pdf#page=2)

**Lean.** `bihar_privacy_recital_predates_the_data_fiduciary_duties` checks the state notice falls between the first phase and even the earlier of the two eighteen-month date computations. It leaves continuing safeguards under other law and the Aadhaar authorisation open.

## Coverage and reproduction

The [heading index](data/data-protection-rollout/headings.csv) records all 44 Act sections, 23 rules and seven rule schedules. The [phase register](data/data-protection-rollout/phase-register.csv) has 71 entries for whole sections, separately timed subsections and all rules. Both date bases yield the same live versus future classifications at the review date. The [Gazette date evidence](data/data-protection-rollout/gazette-date-evidence.csv) records the issue dates, electronic identifiers and signature timestamps. The [address screen](data/data-protection-rollout/rule-address-coverage.csv) matched 26 explicit rule and parent-section addresses. Its [six flags](data/data-protection-rollout/rule-address-candidates.csv) all point to external Central Civil Services leave rules quoted in the Fifth Schedule. The [corpus screen](data/data-protection-rollout/corpus-mentions.csv) found 42 matching documents across 69,900 pinned [central, state and regulator texts](data/data-protection-rollout/corpus-coverage.csv). These hits include bills, republications and contractual or programme references as well as regulatory instruments.

The December 2025 corrigenda correct eight entries in the Rules, including the commencement wording and specified cross-references. S.O. 5458(E) in October 2026 corrects the wording in Act sections 9(1) and 10(2)(c)(ii). The phase review also checked that DPDP section 44(2), which omits IT Act section 43A, is still in the later tranche. Rule 22 and section 29 share that later phase. [Rules corrigenda](https://egazette.gov.in/WriteReadData/2025/268455.pdf) · [Act correction](https://egazette.gov.in/WriteReadData/2026/276885.pdf#page=3) · [Act, section 44](https://egazette.gov.in/WriteReadData/2023/248045.pdf#page=20)

The [source manifest](data/data-protection-rollout/sources.csv) gives the eleven reviewed PDFs and hashes. Use India Law revision `758a0a03fcbecc8579e061fd4681f2662a2c9506` and save the PDFs under the listed filenames. Run these commands from the vulnerabilities directory.

```sh
swift tools/extract_paginated_pdf_text.swift "$documents"/*.pdf
python3 tools/scan_data_protection_rollout.py "$india_corpus" "$documents" \
  data/data-protection-rollout/sources.csv "$replay_output"
```

Use Lean 4.35.0 and Global Law revision `f2c98dd20ed447881b3e22f94c51c840faf89025`. From its `lean-proofs` directory, run `lake env lean -DwarningAsError=true` with the path to `IndiaDataProtectionRollout.lean`.
