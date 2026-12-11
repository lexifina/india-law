# Mediation and MSMED dispute-resolution rollout

The Mediation Act, 2023 and the Micro, Small and Medium Enterprises Development (Amendment) Act, 2026 both have staggered commencement. This audit checks the two central Acts, their appointments, the enactments affected by the Mediation Act's schedules, and Bihar's October 2026 Facilitation Council rules. It records thirteen findings with [Lean proofs](lean/IndiaMediationRollout.lean). The date of review is 9 December 2026. [Mediation Act](https://egazette.gov.in/WriteReadData/2023/248775.pdf) · [Mediation commencement](https://egazette.gov.in/WriteReadData/2023/249277.pdf#page=2) · [MSMED amendment](https://egazette.gov.in/WriteReadData/2026/275448.pdf) · [MSMED commencement](https://egazette.gov.in/WriteReadData/2026/277080.pdf#page=2) · [Bihar Gazette](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=10)

## Mediation Act

### 1. Five commenced definitions point to provisions awaiting commencement

Section 3 commenced on 9 October 2023. Its definitions of mediation agreement, mediation service provider, mediated settlement agreement, online mediation and pre-litigation mediation refer to sections 4(1), 40(1), 19(1), 30 and 5 respectively. The commencement notice omitted all five targets. In November 2026 the Manipur High Court expressly distinguished the commenced definition of a mediated settlement agreement from the uncommenced statutory settlement and enforcement provisions. The August 2026 order establishes the Council under section 31(1). Its operative text concerns the Council's establishment. [Act, section 3](https://egazette.gov.in/WriteReadData/2023/248775.pdf#page=2) · [S.O. 4384(E)](https://egazette.gov.in/WriteReadData/2023/249277.pdf#page=2) · [Council establishment](https://egazette.gov.in/WriteReadData/2026/275840.pdf#page=2) · [Manipur High Court, Mat.App. 10/2026](https://legalfirms.in/judgments/priyobrata-thounaojam-vs-lisham-n-thounaojam-o-bijaya-devi-and-2-ors-20261117/)

**Lean.** `commenced_definitions_point_to_five_uncommenced_provisions` checks the five target numbers against the published appointment list. It assumes the cross-references and commencement register were correctly transcribed. The theorem covers the text's dependencies and leaves the legal effect of each definition open.

### 2. Section 57 uses two dates to switch court-annexed procedure

Section 57 continues existing court-annexed mediation rules until replacement regulations under section 15(1) are made. Its proviso saves proceedings pending when those regulations come into force. If regulations are made with a later effective date, a matter started and concluded between those events can miss both the ordinary saving and the proviso on a literal reading. Reading “made” as made operative would align the two dates. Section 57 is already in force. This is a prospective case under the printed wording. [Act, section 57](https://egazette.gov.in/WriteReadData/2023/248775.pdf#page=19) · [Commencement](https://egazette.gov.in/WriteReadData/2023/249277.pdf#page=2) · [General Clauses Act, section 22](https://www.indiacode.nic.in/bitstream/123456789/2328/1/189710.pdf)

**Lean.** `court_annexed_transition_text_can_leave_a_gap_between_two_dates` constructs a matter that begins after making and ends before effectiveness. It tests the two coverage conditions on that example, assuming a literal reading and a matter commenced after the Mediation Act's own relevant commencement.

### 3. The uncommenced procedure still identifies the repealed Evidence Act

Section 15(5) specifies that mediators are free from the Civil Procedure Code and the Indian Evidence Act, 1872. Section 170 of the Bharatiya Sakshya Adhiniyam, 2023 repealed the latter from 1 July 2024, subject to savings. Section 15 awaits its commencement and still gives the old Act's name. General Clauses Act section 8 and the scope of the replacement evidence law inform how the reference would be read. [Mediation Act, section 15](https://egazette.gov.in/WriteReadData/2023/248775.pdf#page=7) · [Bharatiya Sakshya Adhiniyam, section 170](https://enforcementdirectorate.gov.in/sites/default/files/Act%26rules/BSA%202023.pdf#page=45) · [S.O. 849(E)](https://egazette.gov.in/WriteReadData/2024/252352.pdf#page=2)

**Lean.** `dormant_mediation_procedure_retains_the_repealed_evidence_act` checks the reference year, the repeal date and the absence of section 15 in the appointment list. Its inputs describe the printed Act and the recorded dates.

### 4. The uncommenced labour exceptions retain two repealed Acts

Section 55 makes the overriding provision subject to the Second Schedule. Its list includes the Industrial Disputes Act, 1947 and the Cine-workers and Cinema Theatre Workers (Regulation of Employment) Act, 1981. Both were repealed from 21 November 2025 by the labour-code transitions. The Schedule already separately names the Industrial Relations Code, 2020. It has no express entry for the Occupational Safety, Health and Working Conditions Code, 2020, which repealed the Cine-workers Act. Section 55 and its power to amend the list await commencement. Existing savings and General Clauses Act section 8 remain relevant to construction. [Second Schedule](https://egazette.gov.in/WriteReadData/2023/248775.pdf#page=21) · [Industrial relations repeal](https://egazette.gov.in/WriteReadData/2026/269764.pdf#page=2) · [OSH commencement](https://egazette.gov.in/WriteReadData/2025/267884.pdf#page=1) · [Labour Ministry, repeal under section 143](https://egazette.gov.in/WriteReadData/2025/268944.pdf#page=95)

**Lean.** `second_schedule_retains_two_retired_labour_acts` checks that the published list still includes both named Acts and the Industrial Relations Code and omits the Occupational Safety Code. It also checks that the recorded repeal dates precede the review and the appointment list omits section 55. It leaves construction of the exceptions open.

## Bihar Facilitation Council rules

The rules specify immediate effect on Bihar Gazette publication, 29 October 2026. By then section 11 of the 2026 central amendment had substituted MSMED Act section 20, allowing additional Councils. The same appointment notice leaves amendment sections 8–10 without an appointed date and schedules section 12 for 15 December. Sections 8, 9 and 10 respectively change the procedure in section 18, insert recovery section 18A and substitute the setting-aside provision in section 19. Mediation Act section 62, which would supply the substituted section 18 assumed by the 2026 amendments, also awaits commencement. [Bihar rule 1](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=10) · [Central amendment, sections 8–12](https://egazette.gov.in/WriteReadData/2026/275448.pdf#page=3) · [S.O. 5575(E)](https://egazette.gov.in/WriteReadData/2026/277080.pdf#page=2) · [Mediation Act, Seventh Schedule](https://egazette.gov.in/WriteReadData/2023/248775.pdf#page=26)

### 5. Bihar directs the new mediation process before the central substitution

The preamble's Note 2 says the Seventh Schedule has switched the preliminary process from conciliation to mediation and ended the application of sections 65–81 of the Arbitration and Conciliation Act, 1996. Rules 2(d) and 6(vii) apply the Mediation Act to the reference. Operative MSMED Act section 18(2) still provides for conciliation under those Arbitration Act sections, followed by arbitration under section 18(3) if conciliation fails. The appointed-date condition matters both to the 2023 substitution and to the 2026 amendments drafted against the substituted text. [Bihar Note 2](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=10) · [Bihar rule 6](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=15) · [Operative MSMED Act, section 18](https://www.indiacode.nic.in/bitstream/123456789/19412/1/msme_act_2006.pdf#page=10) · [Supreme Court discussion of the two stages](https://api.sci.gov.in/supremecourt/2023/3776/3776_2023_1_1501_58592_Judgement_22-Jan-2025.pdf#page=4)

**Lean.** `bihar_switches_procedure_before_the_central_substitution` checks the state publication date, the absence of the two central appointments and the different named procedures. It uses the legal texts as transcribed and leaves the treatment of individual references open.

### 6. Bihar restarts the ninety-day clock from later events

Operative MSMED Act section 18(5) measures ninety days to decide the reference from the date it was made. Bihar rule 6(vii) gives ninety days for mediation alone from the date fixed for first appearance. Rule 6(ix) then sets a thirty-day period to move to arbitration and a further ninety-day award clock from completion of pleadings. The rule attributes those clocks to the uncommenced amendment. Even if first appearance comes only fifteen days after reference, the mediation clock already ends fifteen days after the statutory deadline for deciding the reference. [Operative MSMED Act, section 18(5)](https://www.indiacode.nic.in/bitstream/123456789/19412/1/msme_act_2006.pdf#page=10) · [Bihar rule 6(vii)–(ix)](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=15)

**Lean.** `bihar_mediation_deadline_can_outlast_the_statutory_reference_deadline` gives a reference and a later first appearance with noncoincident deadlines. It assumes the ordinary limits and leaves the consequences of delay outside the model.

### 7. The default institute report is due before mediation may finish

Rule 6(viii) describes recording a successful settlement and then tells the institute to submit its report within fifteen days of the Council's reference or such other time as the Council specifies. Rule 6(vii) allows the referred mediation to last ninety days from first appearance. An institute can therefore settle a matter within the specified mediation window after the default report date has passed. A Council-specified period or an interim reading of “report” can avoid that result. [Bihar rule 6(vii)–(viii)](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=15)

**Lean.** `default_institute_report_can_fall_before_a_timely_settlement` tests a day-20 settlement after day-10 first appearance and a day-zero referral. It assumes the Council did not specify another period and that the report follows the outcome.

### 8. Bihar relies on the new composition provision before 15 December

The preamble attributes the five-member composition in rules 3 and 4 to substituted section 21, including the new mandatory law member. The central appointment for the substitution is 15 December, after the state rules' immediate commencement. The older section 21 supplies its own qualifications, including the chairperson's rank and departmental role. Appointment under the earlier provision may still be possible for particular members. The creation of additional Councils itself has a separate commenced basis under substituted section 20. [Bihar preamble and rule 1](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=10) · [Bihar rules 3–4](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=12) · [Central amendment, sections 11–12](https://egazette.gov.in/WriteReadData/2026/275448.pdf#page=5) · [S.O. 5575(E)](https://egazette.gov.in/WriteReadData/2026/277080.pdf#page=2)

**Lean.** `bihar_applies_council_composition_before_its_appointed_date` checks the central composition provision's appointed date and the state commencement ordering as of review. It leaves the qualifications and appointments of particular members open.

### 9. Bihar directs recovery as land revenue under a section awaiting commencement

Rule 11(vi) uses MSMED Act section 18A to allow collection of a settlement or award as arrears of land revenue where the buyer's assets are located. It also repeats the new express link to legally enforceable debt under the Insolvency and Bankruptcy Code. Section 9 of Act 16 of 2026 would insert section 18A. S.O. 5575(E) gives it no appointed date. The problem concerns the specific recovery authority cited in the state rule. Existing mechanisms for enforcing awards remain relevant. [Bihar rule 11(vi)](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=19) · [Central amendment, section 9](https://egazette.gov.in/WriteReadData/2026/275448.pdf#page=4) · [S.O. 5575(E)](https://egazette.gov.in/WriteReadData/2026/277080.pdf#page=2)

**Lean.** `bihar_uses_section_18a_before_the_recovery_amendment_commences` compares the source of the state recovery instruction with the appointment for its inserting section. It leaves actual enforceability under other provisions open.

### 10. Bihar applies the future court-venue provision for setting aside

Rule 11(v) cites substituted MSMED Act section 19 and requires the setting-aside application to be filed where the supplier's official address under section 8 is located. The existing section 19 has a 75% deposit requirement for a non-supplier applicant. Its text contains no equivalent mandatory supplier-address venue. The venue clause is in the text that section 10 of Act 16 of 2026 would substitute. Rule 11(iii) also directs parties challenging a mediated settlement to the Mediation Act's challenge procedure. The competent court depends on the applicable procedural law while these provisions await commencement. [Bihar rule 11](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=19) · [Operative MSMED Act, section 19](https://www.indiacode.nic.in/bitstream/123456789/19412/1/msme_act_2006.pdf#page=10) · [Central amendment, venue](https://egazette.gov.in/WriteReadData/2026/275448.pdf#page=5) · [S.O. 5575(E)](https://egazette.gov.in/WriteReadData/2026/277080.pdf#page=2)

**Lean.** `bihar_uses_the_future_setting_aside_venue` checks the stated state-rule venue against the operative section 19 wording and the appointment list. It leaves the correct forum for a particular application open.

### 11. Bihar's application clause points new filings to the erstwhile Council

Rule 1(iv) says the rules apply to pending references and those instituted after commencement before the erstwhile Council constituted under the 2007 rules. It separately provides for transfer of pending references to a District Council. Rules 3, 6 and 9 expressly establish District Councils and provide for new filings to them. A new reference filed directly with a District Council is covered by the filing instructions and outside the literal reference to the erstwhile Council in rule 1(iv). Reading the clause with the later rules can resolve the scope. [Bihar rule 1(iv)](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=11) · [Rules 3 and 6](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=12) · [Rule 9](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=17)

**Lean.** `bihar_new_district_filing_route_exceeds_the_literal_application_clause` compares new filing destinations and assumes the case was filed directly with a new District Council. It leaves the effect of reading the filing rules together open.

### 12. Bihar's amendment clause cites the superseded 2007 rules

Rule 16 cites rule 12 of the 2007 Council rules as a source of power to amend, vary or substitute the new rules. The 2026 Gazette expressly supersedes the 2007 rules. Rule 17 preserves prior acts and proceedings subject to its conditions. The statutory power in MSMED Act section 30 remains a separate source of rulemaking authority. [Bihar resolution](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=10) · [Bihar rules 16–17](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=21) · [2007 rules](https://dcmsme.gov.in/publications/state_ut_rules/Bihar.pdf#page=3)

**Lean.** `bihar_amendment_power_cites_a_superseded_rulebook` checks the cited rulebook and number against the supersession and date. It assumes the 2026 instrument supersedes the 2007 rules as stated.

### 13. Bihar's filing-fee rule gives the arbitration statute an inexact title

Rule 14(i) calls for a filing fee computed under Schedule 4 of the “Arbitration and Consultation act 1996”. The statute named elsewhere in the same rules is the Arbitration and Conciliation Act, 1996. Its Fourth Schedule provides model arbitrator fees and an additional amount for a sole arbitrator. At filing, a tribunal configuration may have yet to be set. The 2007 rules used their own capped processing-fee formula. Reading the new rule as adopting only the tariff table can implement that reference, while the printed title and the scope of the schedule still require construction. The separate 2018 correction to the model tariff's fifth band is already in the Gazette. [Bihar rule 14](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1320_2_2026.pdf#page=20) · [Bihar 2007 rule 11](https://dcmsme.gov.in/publications/state_ut_rules/Bihar.pdf#page=3) · [Arbitration Act, Fourth Schedule and correction note](https://thc.nic.in/Central%20Governmental%20Acts/Arbitration%20and%20Conciliation%20Act%2C%201996.pdf#page=81)

**Lean.** `bihar_processing_fee_uses_an_inexact_arbitrator_fee_reference` checks the statutory title and the distinct subjects of the two fee provisions. It leaves the fee amount and treatment of the sole-arbitrator note open.

## Coverage and reproduction

The [heading index](data/mediation-rollout/headings.csv) covers all 65 sections and ten schedules of the Mediation Act, all 17 sections of the 2026 MSMED amendment and all 17 Bihar rules. The [commencement register](data/mediation-rollout/commencement.csv) records 21 commenced Mediation Act provisions. It also records twelve commenced MSMED amendment provisions, one future appointment and three sections for which the review identified no date. The [dependent amendment register](data/mediation-rollout/dependent-amendments.csv) records the eight target Acts in Schedules III–X, including the commercial mediation, company mediation and consumer procedure substitutions awaiting commencement. The [live-section reference screen](data/mediation-rollout/live-section-references.csv) records 21 explicit English references from commenced sections to provisions outside the commencement list. The rows are candidates for source review, including prospective rulemaking powers.

The [September 2023 corrigendum](data/mediation-rollout/corrigenda.csv) has ten entries and resolves the six erroneous references initially printed in section 52(2). It corrects the cost reference to section 25(1), the two Secretariat addresses to sections 37(3)–(4) and the three Council function addresses to sections 38(e), (j) and (n). S.O. 4506(E) separately changes the part-time member wording and edits the future consumer text in the Tenth Schedule. That order does not appoint commencement for section 65. The 2026 MSMED enactment was checked against the passed Bill. State republications of the national Act and petroleum lease rules were used as comparison texts. The petroleum lease clause referring to section 27 was already counted in the [oilfields audit](OILFIELDS-TRANSITION-AUDIT.md). [September corrigendum](https://egazette.gov.in/WriteReadData/2023/249053.pdf#page=3) · [Removal of Difficulties Order](https://egazette.gov.in/WriteReadData/2023/249412.pdf#page=3)

The [source manifest](data/mediation-rollout/sources.csv) records 17 PDFs, hashes and selected page ranges. The [corpus coverage](data/mediation-rollout/corpus-coverage.csv) and [mention inventory](data/mediation-rollout/corpus-mentions.csv) cover 69,900 pinned Act, regulator and Gazette texts, including Gazette files from 2023 through 2026. The 25 title matches include enacted rules, bills, republications and background material.

Use India Law revision `758a0a03fcbecc8579e061fd4681f2662a2c9506`, save the manifest PDFs under the listed filenames, then run these commands from the vulnerabilities directory.

```sh
swift tools/extract_paginated_pdf_text.swift "$documents"/*.pdf
python3 tools/scan_mediation_rollout.py "$india_corpus" "$documents" \
  data/mediation-rollout/sources.csv "$replay_output"
```

Use Lean 4.35.0 and Global Law revision `f2c98dd20ed447881b3e22f94c51c840faf89025`. Run `lake env lean -DwarningAsError=true` from Global Law's `lean-proofs` directory with the path to `IndiaMediationRollout.lean`.
