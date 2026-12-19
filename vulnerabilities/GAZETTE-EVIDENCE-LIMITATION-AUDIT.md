# Evidence and limitation references in Gazette and regulatory publications

This audit reviews the 52 Gazette, legislative amendment and IBBI corpus records from the earlier banking evidence and limitation title scan. The ledger records the edition and legal status of each source.

The 50 entries include 3 drafting discrepancies, 1 Act-number discrepancy and 1 Gazette attribution discrepancy. The other entries record legacy locators, procedural tests and dated source comparisons. Each Lean proof takes the transcribed facts as inputs.

## Maritime rules for litigation involving seafarers

### 1. Adjacent maritime rules refer to different Limitation Acts

**Legacy citation.** Merchant Shipping (Maritime Labour) Rules 2026 rule 33(2) still names section 5 of the Indian Limitation Act 1908 for admission of late applications to set aside a decree or order. Rule 34 immediately names the Limitation Act 1963 for its distinct exclusion. The replacement Act, repeal and rules of construction govern how the older reference carries forward. [Old section 5 in the set-aside clock](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59) · [New Act in the time-exclusion rule](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59)

**Lean.** `adjacent_maritime_rules_name_different_limitation_acts` checks the Acts named by the adjacent rules and their different statutory identities.

### 2. The maritime two-month timeout points to labels in the exceptions to notice

**Drafting discrepancy.** Rule 32(3) refers to notices issued under sub-rules (1) and (2). Rule 32(4) measures the timeout from receipt of a notice under clause (a) or (b). Those labels appear in the proviso under sub-rule (1) describing when the court may refrain from giving notice. The stated reference makes the starting event imprecise. [Proviso labels and express notice paths](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59) · [Timeout names clauses a and b](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59)

**Lean.** `the_maritime_timeout_uses_labels_from_the_discretion_to_refrain` checks the textual distinction between the labels named in the timeout and the provision that actually authorises notice.

### 3. The maritime certificate rule labels rules 32 and 33 as sub-rules

**Drafting discrepancy.** Rule 35 allows a court to refer a question about serving status to the shipping master. It specifies the purposes of sub-rule 32 or sub-rule 33. The Gazette presents 32 and 33 as numbered rules containing sub-rules. The locator uses the wrong level of numbering. [Rule 35’s printed reference level](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59) · [Distinct rule 32 and rule 33 headings](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59)

**Lean.** `the_two_maritime_certificate_targets_are_rules_in_the_published_numbering` checks the level printed in rule 35 against the level of the two numbered provisions.

### 4. Serving status runs through the stated period after final discharge

**Procedural check.** Merchant Shipping Act section 94(1) starts serving status at the date of the agreement with seafarers and ends it thirty days after final discharge from that agreement. This supplies the status premise for the litigation rules. [Serving status begins with the agreement and extends after discharge](https://shipmin.gov.in/sites/default/files/MS%20Act%202025_merged.pdf#page=38)

**Lean.** `the_parent_shipping_act_extends_serving_status_thirty_days_after_final_discharge` checks dates immediately inside and outside the modeled thirty-day period.

### 5. A covered maritime filing must identify a believed serving seafarer on the adverse side

**Procedural check.** Rule 31(1) requires the person presenting a plaint, application or appeal to state that an adverse party is a serving seafarer if the filer has reason to believe it. Rule 31(2) provides a separate Collector certificate route. [Statement based on reason to believe](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=58)

**Lean.** `the_seafarer_statement_in_a_filing_depends_on_the_specified_belief` checks the filing and reasonable-belief predicates for the first route.

### 6. The notice rule has distinct party and non-party suspension routes

**Procedural check.** Rule 32(1) requires suspension and notice for the stated party trigger, subject to its discretionary exceptions. Rule 32(2) permits suspension and notice for a materially concerned non-party whose inability to attend is likely to prejudice their interests. [Mandatory party route](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59) · [Materially concerned non-party route](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59)

**Lean.** `the_maritime_notice_rule_separates_party_duty_and_nonparty_discretion` checks the required party route, its exceptions and the discretionary non-party route.

### 7. The response rule states a negative certification and a full timeout branch

**Procedural check.** Rule 32(3) sets out postponement following certification of serving status. Rule 32(4) allows the proceeding to continue following a negative certificate or the specified two-month non-response condition. Its separate locator wording is addressed above. [Negative certificate and two-month condition](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59)

**Lean.** `the_maritime_response_rule_has_a_negative_certificate_or_full_timeout_branch` checks the two branches and the two-month condition, assuming receipt of notice is otherwise established.

### 8. The set-aside clock has a distinct knowledge trigger when service failed

**Procedural check.** Rule 33(2) uses sixty days from the seafarer’s first cessation of serving status after the order. If notice or summons was not duly served it names the later of that date and the applicant’s knowledge. [Sixty days and the later start](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59)

**Lean.** `the_maritime_set_aside_period_uses_knowledge_in_the_later_of_test_when_service_failed` checks the base duration and which of the two inputs starts the modeled clock.

### 9. The discretionary damages trigger is separate from the condition for setting aside

**Procedural check.** Rule 33(1) connects setting aside to an opportunity for the opposite party to be heard and the interests of justice. It separately permits damages against an opposite party that failed to make the rule 31(1) statement. [Hearing, justice and rule 31 damages trigger](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59)

**Lean.** `the_maritime_set_aside_requirements_and_damages_trigger_are_separate` checks the two modeled set-aside predicates and the independent damages trigger.

### 10. Relisting and setting aside as to other parties have distinct conditions

**Procedural check.** Rule 33(3) provides for setting aside as to other parties if the decree or order cannot be set aside against the seafarer alone. Rule 33(4) directs the court to appoint a fresh day for proceeding once the decree or order has been set aside. [Indivisible decree and appointment of a new day](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59)

**Lean.** `setting_aside_beyond_the_seafarer_and_fixing_a_fresh_day_use_separate_conditions` checks the indivisibility condition and the relisting trigger.

### 11. The deceased seafarer case adds the first-intimation interval

**Procedural check.** Under rule 34, covered serving periods are excluded. If a seafarer died while serving, the exclusion also covers the period until the next-of-kin was first informed of the death. [Service and first death intimation](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59)

**Lean.** `the_maritime_exclusion_adds_the_first_intimation_interval_in_the_death_case` checks the addition of the intimation interval when the death predicate is supplied.

### 12. Pre-emption can use the maritime exclusion only within a notified exception

**Procedural check.** The rule 34 proviso excludes proceedings enforcing a right of pre-emption unless the Central Government has specified the relevant area and circumstances by Gazette notification. [Pre-emption and covering notification](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59)

**Lean.** `the_maritime_preemption_exception_depends_on_a_covering_notification` checks the general application, the pre-emption default and the covering-notification case.

### 13. Status certification and the onshore grievance clock address separate issues

**Procedural check.** Rule 35 describes the shipping master’s certificate as conclusive evidence on the referred serving-status question. Rule 29(7) separately gives a three-year period from the incident for the stated onshore grievance route. [Certificate conclusive on the referred question](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=60) · [Three years from the grievance incident](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=58)

**Lean.** `the_maritime_status_certificate_and_onshore_grievance_clock_address_distinct_questions` checks the scope of the certificate and the distinct three-year grievance period.

### 14. The parent shipping Act states the litigation protection and rule-making power separately

**Control.** Merchant Shipping Act section 94(2) grants the stated protection in litigation under prescribed terms. Section 113 identifies special provisions for protection in litigation among the matters for rules. The Gazette rules implement the stated form of that protection. [Protection to the extent prescribed](https://shipmin.gov.in/sites/default/files/MS%20Act%202025_merged.pdf#page=38) · [Litigation-specific rule-making](https://shipmin.gov.in/sites/default/files/MS%20Act%202025_merged.pdf#page=43)

**Lean.** `the_shipping_act_distinguishes_the_litigation_right_and_rule_making_provisions` checks the substantive and delegated addresses in the current Act.

## Karnataka depositor protection amendment

### 15. Karnataka’s enacted depositor proviso misnumbers the 1891 evidence Act

**Publication discrepancy.** Karnataka Act 9 of 2025 inserts section 6(2)(i) into the depositor protection statute. Its court-order deeming proviso names the Bankers’ Books Evidence Act 1891 as Central Act 13 of 1891. The evidence Act’s own heading gives Act 18 of 1891. The incorrect number appears in the enacted text. [Enacted measure and assent](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=12) · [Enacted 13 of 1891](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=15) · [1891 Act title and number](https://financialservices.gov.in/sites/default/files/Act-Policies/2026-01/The-Bankers-Book-Evidence-Act-1891.pdf#page=2)

**Lean.** `the_karnataka_summons_proviso_names_a_different_number_for_the_1891_act` checks the printed difference in the two Act numbers for the same year.

### 16. Karnataka’s electronic-record explanation cites the IT Act definition of electronic form

**Drafting discrepancy.** The explanation inserted under Karnataka section 6(2)(i) refers to electronic record by invoking IT Act section 2(1)(r) and section 4. Clause (r) defines electronic form. Clause (t) defines electronic record. Section 4 deals separately with legal recognition. [Explanation names electronic record and clause r](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=15) · [Distinct defined terms](https://indiacode.gov.in/server/api/core/bitstreams/770a7d02-48f2-4274-bab9-10d0f48ee264/content#page=9) · [Section 4 recognition heading](https://indiacode.gov.in/server/api/core/bitstreams/770a7d02-48f2-4274-bab9-10d0f48ee264/content#page=11)

**Lean.** `the_karnataka_electronic_record_explanation_points_to_electronic_form` checks the difference between the named subject and the subject of the cited definition, and the separate recognition address.

### 17. The depositor proviso names former procedures with corresponding successor provisions

**Legacy citation.** Karnataka’s deeming proviso names 1891 Act sections 5, 6 and 7. The 2026 Act puts the corresponding non-party protection, inspection and costs topics in sections 8, 9 and 10 and states a separate specified-officer rule in section 11. Section 16(2)(f) carries forward compatible references. The interaction with the state deeming language remains a construction question. [Original scope of the state deeming proviso](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=15) · [Current sections 8 to 10](https://egazette.gov.in/WriteReadData/2026/275446.pdf#page=5) · [Specified officer in section 11](https://egazette.gov.in/WriteReadData/2026/275446.pdf#page=6) · [Compatibility for older references](https://egazette.gov.in/WriteReadData/2026/275446.pdf#page=7)

**Lean.** `the_karnataka_deeming_proviso_uses_older_evidence_addresses` checks the printed former addresses and the different successor addresses.

### 18. The new depositor summons depends on actor, necessity and proceeding

**Procedural check.** Section 6(2)(i) lets the Special Court or Competent Authority require production when it considers the item necessary or desirable for a proceeding under the Act. [Actor and necessity predicates](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=15)

**Lean.** `the_depositor_law_summons_has_actor_necessity_and_proceeding_gates` checks those three predicates in the modeled summons route.

### 19. The new depositor production provision preserves named privileges and custody exceptions

**Procedural check.** Section 6(2)(j) preserves sections 129 and 130 of the Bharatiya Sakshya Adhiniyam and excludes the stated postal or telegraph custody. [BSA section pair and custody types](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=15)

**Lean.** `the_karnataka_production_power_retains_two_privileges_and_a_custody_exception` checks the two privilege addresses and the two custody inputs.

### 20. Effective claim publicity includes online and offline submission options

**Procedural check.** The new section 7 explanation describes qualifying public media, including social media, and requires both online and offline options for submitting claims. [Defined publicity and submission options](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=15)

**Lean.** `the_karnataka_claim_publication_definition_requires_both_submission_options` checks the two submission options and the assumed circulation requirement.

### 21. Unfunded exposures enter as contingent claims after assessment

**Procedural check.** The added section 7 proviso says assessed secured-creditor claims based on unfunded exposures enter as contingent claims. It calls for reducing the amount as those exposures expire or become no longer payable. [Assessment and contingent reduction](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=16)

**Lean.** `karnataka_contingent_claims_use_an_assessment_gate_and_a_later_reduction_trigger` checks the assessment gate and the two later reduction events.

### 22. Periodic payments use the stated one-month provisional attachment measure

**Procedural check.** The inserted section 7(6) restricts the stated periodic payments to amounts due and unpaid up to one month from provisional attachment. [Periodic claim cutoff](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=16)

**Lean.** `the_karnataka_periodic_payment_clause_keeps_the_one_month_cutoff` checks the stated one-month measure.

### 23. The amendment limits former officeholders’ stated liability to tenure

**Procedural check.** The section 6 definition in the amendment includes certain former officeholders and limits their liability to their period of office. The amendment similarly refers to former directors, partners and promoters in section 9. [Former officeholders and time limit](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=15) · [Section 9 former officeholder limit](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=16)

**Lean.** `the_karnataka_former_officer_clause_limits_the_modeled_liability_to_tenure` checks whether a hypothetical event falls inside the officeholder’s stated tenure.

### 24. The same Karnataka amendment updated the police report section expressly

**Control.** The enactment substitutes BNSS section 193 for Code of Criminal Procedure 1973 section 173 in section 9A(2), and updates the general procedure reference in section 10(4). Those express substitutions are controls beside the older citation in the summons clause. [Old and new police report references](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=16)

**Lean.** `the_same_karnataka_amendment_explicitly_updated_the_police_report_address` checks the former and replacement police report addresses.

## Insolvency regulations and proposed securities legislation

### 25. An October 2026 insolvency consolidation retains the earlier banking evidence Act

**Legacy citation.** IBBI’s consolidated CIRP regulations through 30 October 2026 print the 1891 Act in regulation 2A(a). The Bankers’ Books Evidence Act 2026 commenced on 1 October and repealed that Act. Section 16(2)(f) provides a compatibility-based bridge for references in other legislation and instruments. [October commencement](https://egazette.gov.in/WriteReadData/2026/276119.pdf#page=2) · [October consolidation date](https://ibbi.gov.in/uploads/legalframwork/e02981ba61996ccfde25af57218f5025.pdf#page=1) · [Retained old definition in the post-commencement edition](https://ibbi.gov.in/uploads/legalframwork/e02981ba61996ccfde25af57218f5025.pdf#page=3) · [Enacted repeal clause](https://egazette.gov.in/WriteReadData/2026/275446.pdf#page=6) · [Compatibility for older references](https://egazette.gov.in/WriteReadData/2026/275446.pdf#page=7)

**Lean.** `the_october_cirp_consolidation_retains_the_older_act_after_its_repeal_date` checks the order of the repeal commencement and consolidation dates and the original Act identity as printed.

### 26. Regulation 2A gives separate certified-entry and adjudicated-order evidence routes

**Procedural check.** Regulation 2A names a properly certified copy from the relevant bankers’ book account and an order adjudicating non-payment after the period to appeal has expired. These are separate evidentiary alternatives within the rule. [Certified copy alternative](https://ibbi.gov.in/uploads/legalframwork/e02981ba61996ccfde25af57218f5025.pdf#page=3) · [Adjudicated order and appeal period](https://ibbi.gov.in/uploads/legalframwork/e02981ba61996ccfde25af57218f5025.pdf#page=4)

**Lean.** `regulation_2a_has_a_certified_record_route_and_a_separate_order_route` checks the certified copy branch and the distinct appeal-period condition on the order branch.

### 27. The old and new banker-record definitions occupy different statutory coordinates

**Legacy citation.** Regulation 2A(a) points to the old section 2 clause (3) definition of bankers’ books. The 2026 Act uses section 2(1)(b) and expressly includes additional record media. [Old clause 3 definition reference](https://ibbi.gov.in/uploads/legalframwork/e02981ba61996ccfde25af57218f5025.pdf#page=3) · [New bankers’ books definition](https://egazette.gov.in/WriteReadData/2026/275446.pdf#page=2)

**Lean.** `the_bank_record_definition_has_a_different_locator_in_the_replacement_act` checks the two definition locators.

### 28. The Code’s information-utility sufficiency rule has distinct predicates

**Procedural check.** The 2026 Code amendment’s Explanation II to section 7(5) addresses a record of default recorded with an information utility for debt owed to a financial institution and furnished with that institution’s application. This is a separate statutory sufficiency route from the certified copy mentioned in regulation 2A. [Information utility record sufficient in the stated case](https://ibbi.gov.in/uploads/legalframwork/2026-04-07-115842-i5nsk-7ed69ef2a4d23a8b0d472cc0fcd55e79.pdf#page=3)

**Lean.** `the_code_sufficiency_rule_has_its_own_information_utility_predicates` checks the information-utility, financial-institution and furnishing predicates in the modeled sufficiency rule.

### 29. CIRP regulation 2A and regulation 8 concern different stages

**Procedural check.** Regulation 2A relates to evidence of default for a financial creditor’s application under Code section 7. Regulation 8 concerns a financial creditor’s proof of claim submitted to the interim resolution professional. [Provision for a section 7 record or evidence](https://ibbi.gov.in/uploads/legalframwork/e02981ba61996ccfde25af57218f5025.pdf#page=3) · [Financial creditor claim to the interim resolution professional](https://ibbi.gov.in/uploads/legalframwork/e02981ba61996ccfde25af57218f5025.pdf#page=17)

**Lean.** `the_cirp_default_evidence_and_financial_claim_regulations_address_distinct_stages` checks the different modeled stages of the two rules.

### 30. A financial creditor in a class has its own claim route

**Procedural check.** Regulation 8 excludes a financial creditor belonging to a class from its submission clause. Regulation 8A addresses the creditor-in-a-class claim, including its evidence and handling. [Class carve-out from regulation 8](https://ibbi.gov.in/uploads/legalframwork/e02981ba61996ccfde25af57218f5025.pdf#page=17) · [Regulation 8A class route](https://ibbi.gov.in/uploads/legalframwork/e02981ba61996ccfde25af57218f5025.pdf#page=18)

**Lean.** `the_cirp_rules_separate_the_financial_creditor_class_claim_route` checks which modeled submission provision is selected for a creditor in a class.

### 31. The old Act reference dates from the original insertion of regulation 2A

**Edition history.** The 13 November 2020 Gazette inserted regulation 2A with the reference to the 1891 Act. The 22 consolidated corpus editions in this pass preserve that wording through the 30 October 2026 edition. They are dated copies of one provision. [Original insertion and evidence statute](https://egazette.gov.in/WriteReadData/2020/223110.pdf#page=2) · [Original insertion date in the consolidation note](https://ibbi.gov.in/uploads/legalframwork/e02981ba61996ccfde25af57218f5025.pdf#page=3)

**Lean.** `the_cirp_post_repeal_edition_retains_the_original_insertion_reference` checks that the insertion predates repeal and that the final edition in the review keeps the earlier Act identity.

### 32. The proposed securities code repeats the depository evidence reference

**Bill control.** Clause 63 of the Securities Markets Code Bill as introduced treats a depository as a bank for the 1891 Act. It follows the subject of section 15 of the Depositories Act. The source tested here is the Bill wording. [Proposed clause 63](https://egazette.gov.in/WriteReadData/2025/268979.pdf#page=35) · [Existing section 15](https://indiacode.gov.in/server/api/core/bitstreams/f38fd55a-21ec-4b1e-833e-d69c1bd1dcf4/content#page=7)

**Lean.** `the_securities_bill_repeats_the_earlier_depository_evidence_act_reference` checks the proposed clause number, the earlier section number and the Act named in the proposal.

### 33. The Securities Markets Code Bill was examined by the Standing Committee

**Bill control.** The official committee report records introduction on 18 December 2025 and subsequent examination by the Standing Committee on Finance. Its July 2026 report belongs to the legislative history of the Bill. [December introduction and referral](https://www.sansad.in/getFile/app/lsscommittee/Finance/18_Finance_36.pdf?source=app#page=13) · [July 2026 committee report](https://www.sansad.in/getFile/app/lsscommittee/Finance/18_Finance_36.pdf?source=app#page=2)

**Lean.** `the_securities_bill_introduction_precedes_the_later_committee_report` checks the order of the introduction and committee-report dates.

## Historical Gazette and source-attribution checks

### 34. The 1958 Merchant Shipping Bill used actual notice subsections in its timeout

**Historical comparison.** The earlier Bill’s corresponding passage starts the two-month period on receipt of the notice under sub-section (1) or (2). In the 2026 rules those are still the notice-issuing paths but the clock clause now says clause (a) or (b). This comparison uses the archived Bill as a historical source. [Old Bill timeout refers to the two notice subsections](https://archive.org/download/in.gazette.e.1958.363/E-2092-1958-029A-94659.pdf#page=113) · [Current clause labels](https://egazette.gov.in/WriteReadData/2026/275217.pdf#page=59)

**Lean.** `the_1958_maritime_bill_used_notice_subsections_for_the_timeout` checks the notice-authorisation role of the earlier locator against the different label used in the current rule.

### 35. The original banking scheme clause used a statute that existed at the 1953 cutoff

**Historical comparison.** The 1953 Banking Companies Amendment Ordinance and subsequent Act used Companies Act 1913 section 153 for the scheme operating at the respective commencement. The current wording’s 1956 Act locator, identified in the banking audit, is a later substitution. [Ordinance section 45M header](https://archive.org/download/in.gazette.e.1953.600/E-2257-1953-0035-104556.pdf#page=10) · [Ordinance section 153 reference and commencement](https://archive.org/download/in.gazette.e.1953.600/E-2257-1953-0035-104556.pdf#page=11) · [Act 45M and the 1953 commencement](https://archive.org/download/in.gazette.e.1953.473/E-2258-1953-0041-104611.pdf#page=10)

**Lean.** `the_1913_banking_scheme_locator_precedes_the_original_1953_cutoff` checks that 1913 is earlier than the original 1953 cutoff and that 1956 follows it.

### 36. The 1959 Gazette contains the wakf clause in Act 29, after Road Transport Act 28

**Source attribution discrepancy.** The separately filed Road Transport Corporations amendment text contains the next Act’s wakf limitation clause. The scanned Gazette introduces the Public Wakfs (Extension of Limitation) Act under Act 29 of 1959. The candidate indexed under the Road Transport Corporations amendment therefore needs the correct Act attribution. [Road Transport Act 28](https://archive.org/download/in.gazette.e.1959.663/E-2039-1959-0024-91620.pdf#page=1) · [Public Wakfs Act 29](https://archive.org/download/in.gazette.e.1959.663/E-2039-1959-0024-91620.pdf#page=4)

**Lean.** `the_wakf_clause_is_in_the_next_act_in_the_same_gazette_file` checks the two Act numbers against the Gazette sequence.

### 37. The original wakf extension used a specified possession window

**Historical scope.** Public Wakfs (Extension of Limitation) Act 1959 section 3 originally addressed the specified suits with dispossession, discontinuance or adverse possession after 14 August 1947 and before 7 May 1954. In this original printing the endpoint for the extended period was 15 August 1967. [Original possession interval and visually transcribed endpoint](https://archive.org/download/in.gazette.e.1959.663/E-2039-1959-0024-91620.pdf#page=4)

**Lean.** `the_original_wakf_extension_has_two_open_boundaries_and_a_stated_final_day` checks the open boundaries and the endpoint in this original version.

### 38. The later repeal schedule covers the whole 1959 wakf extension Act

**Historical scope.** The Repealing and Amending Act 2016 lists the whole of the Public Wakfs (Extension of Limitation) Act 1959 in its repeal schedule. This classification concerns the identified historical extension. [Whole-act repeal entry](https://indiacode.gov.in/server/api/core/bitstreams/d6428c2f-ab22-4a77-8c54-9bd849aafa1e/content#page=7)

**Lean.** `the_later_repeal_schedule_lists_the_whole_1959_wakf_extension_act` checks the repealed Act year and the extent stated by the later schedule.

### 39. The two adaptation records distinguish a section omission and a schedule change

**Historical comparison.** Both archived adaptation records show omission of section 30 of the 1908 Limitation Act and a separate court-name substitution in First Schedule article 162. They reproduce the same pair of changes. [Omit section 30 and amend article 162](https://archive.org/download/in.gazette.e.1956.704/E-2189-1956-0334-100087.pdf#page=17) · [Parallel reproduction of the two changes](https://archive.org/download/in.gazette.e.1956.724/E-2191-1956-0334-100377.pdf#page=17)

**Lean.** `the_adaptation_order_distinguishes_an_omitted_section_and_a_schedule_article` checks the omission’s section number and the separate schedule article number.

### 40. The 1956 amending schedule changes the Limitation heading’s schedule ordinal

**Historical comparison.** The earlier Gazette amendment table records a substitution of Second for Third under the heading concerning amendment of the 1908 Limitation Act. The recorded substitution concerns the schedule’s address. [Third replaced by Second](https://archive.org/download/in.gazette.e.1956.474/E-2179-1956-0070-99410.pdf#page=16)

**Lean.** `the_historical_correction_replaces_the_third_schedule_reference_with_the_second` checks the two historical ordinals.

### 41. The evacuee recovery text expressly preserves covered sums despite the old clock

**Historical comparison.** The evacuee property Ordinance and subsequent amendment text provide that covered sums are deemed payable to the Custodian despite a limitation bar. The historic provision is limited to sums within the relevant statutory setting. [Earlier ordinance provision](https://archive.org/download/in.gazette.e.1956.664/E-2176-1956-0061-99252.pdf#page=9) · [Subsequent enactment confirmation](https://archive.org/download/in.gazette.e.1956.681/E-2176-1956-0078-99269.pdf#page=20)

**Lean.** `the_evacuated_property_amount_rule_preserves_covered_sums_despite_the_time_bar` checks that the modeled condition is a covered sum, including where the stated time bar is present.

### 42. The Ajmer Nyaya Panchayat provision used a specific statute or rules exception

**Historical control.** The 1954 Ajmer local self-government enactment’s Nyaya Panchayat provision lists several general statutes, including the old Limitation Act. It states that they do not apply to the named proceedings except as provided by the Act or as prescribed. [Exception to exclusion of the general statutes](https://archive.org/download/in.gazette.e.1954.573/E-2237-1954-0057-103745.pdf#page=21)

**Lean.** `the_ajmer_panchayat_rule_applies_the_named_codes_only_through_its_local_exception` checks the historical provision’s express local exception.

### 43. The earlier Ajmer tax publication and the 1955 Act use the same copy-time address

**Historical comparison.** The two historical Ajmer tax records refer to section 12 of the 1908 Limitation Act for computing the stated appeal period, so far as applicable. The Gazette dates distinguish the earlier text from the later Act. [Earlier section 12 reference](https://archive.org/download/in.gazette.e.1953.670/E-2257-1953-0027-104548.pdf#page=9) · [1955 Act’s parallel reference](https://archive.org/download/in.gazette.e.1955.709/E-2209-1955-0040-101513.pdf#page=10)

**Lean.** `the_two_historical_tax_appeal_texts_name_the_old_copy_time_section` checks the shared older computation address.

### 44. The small-cause review proposal gave separate payment and security routes

**Historical proposal.** The Gazette small-cause text conditions a set-aside or review application on depositing the due amount or providing security with the stated prior approval. The document separately invokes the old limitation computation for a related review route. [Deposit or security for review](https://archive.org/download/in.gazette.e.1957.1094/E-2158-1957-0006-98462.pdf#page=18) · [Time computed in reference to review](https://archive.org/download/in.gazette.e.1957.1094/E-2158-1957-0006-98462.pdf#page=20)

**Lean.** `the_small_cause_bill_proviso_allows_payment_or_preapproved_security` checks the two distinct modeled payment and security predicates.

### 45. The historic Wealth-tax Bill applied old section 5 to a High Court application

**Bill control.** The 1957 Gazette of the Wealth-tax Bill expressly applies 1908 section 5 to the High Court application in its reference provision. This identifies the proposal’s printed condonation address. [Section 5 for the High Court application](https://archive.org/download/in.gazette.e.1957.273/E-2145-1957-0008-97144.pdf#page=65)

**Lean.** `the_historical_wealth_tax_bill_names_section_five_for_a_high_court_application` checks the section specified in the historic text.

### 46. The Arms proposal and enacted appeal computation use the same historical reference

**Bill control.** The 1958 Arms Bill uses the Indian Limitation Act 1908 to compute the stated appeal period. The enacted Arms Act section 18 continued the reference. The archived Bill records the earlier proposal. [Arms Bill computation reference](https://archive.org/download/in.gazette.e.1958.338/E-2092-1958-0058-94690.pdf#page=10) · [Enacted computation reference](https://indiacode.gov.in/server/api/core/bitstreams/6330f0c6-34aa-48fe-a110-43253c8c784c/content#page=12)

**Lean.** `the_arms_bill_and_enacted_appeal_computation_name_the_same_older_act` checks the shared old Act number and year.

### 47. The infrastructure bank’s evidence clause carries the same number from Bill to Act

**Bill control.** The March 2021 Gazette publishes the introduced infrastructure bank Bill and its section 41 banking evidence provision. The enacted National Bank for Financing Infrastructure and Development statute preserves section 41 for the stated reference. [Introduced section 41](https://egazette.gov.in/WriteReadData/2021/226133.pdf#page=18) · [Enacted banking evidence provision](https://indiacode.gov.in/server/api/core/bitstreams/0d733c76-bb87-459a-b11b-d32056d1f7b9/content#page=21)

**Lean.** `the_infrastructure_bank_deeming_reference_survives_from_the_bill_to_the_act` checks the Bill-to-Act section number match.

### 48. Two BNSS Bill publications print the same former Act number in their margins

**Publication history.** Both the initial and second BNSS Bills have 13 of 1891 beside the bankers’ books reference. The enacted BNSS margin, already verified in the earlier audit, retains that number. The Bill records document the history of the same discrepancy. [First Bill margin](https://egazette.gov.in/WriteReadData/2023/248354.pdf#page=155) · [Second Bill margin](https://egazette.gov.in/WriteReadData/2023/251103.pdf#page=173)

**Lean.** `the_two_archived_bnss_bills_share_the_former_act_number_error` checks the shared number in the earlier two publications against the 1891 Act’s identifying number.

### 49. The bankers’ books repeal clause carries forward the old Act number from Bill to Act

**Bill control.** The 2026 Bankers’ Books Evidence Bill and the enacted section 16 both name the former evidence Act, and the Karnataka Gazette reproduces the enacted repeal. The Bill publication establishes the proposal, and the enacted Act and commencement notice establish the replacement. [Evidence Bill repeal](https://egazette.gov.in/WriteReadData/2026/275132.pdf#page=38) · [Enacted repeal](https://egazette.gov.in/WriteReadData/2026/275446.pdf#page=6) · [Karnataka reprint of the enacted repeal](https://archive.org/download/in.gazette.karnataka_d.2026-08-24.11045/11045.pdf#page=16)

**Lean.** `the_book_evidence_repeal_clause_keeps_the_old_act_number_from_bill_to_act` checks the Act number and repeal provision across the Bill and enacted sources.

### 50. The subsidiary banks proposal addressed the old evidence Act’s definition section

**Historical proposal.** The 1962 Gazette proposal printed amendments to the definition section of the 1891 bankers’ books statute while addressing subsidiary bank arrangements. The reference identifies the old Act and definition section in the historical Bill. [Older definition amendment](https://archive.org/download/in.gazette.e.1962.389/E-1896-1962-0046-85179.pdf#page=13)

**Lean.** `the_subsidiary_bank_bill_addresses_the_old_evidence_acts_definition_section` checks the Act identity and the definition section named in the proposal.

## Coverage and reproduction

The 52 corpus records cover 51 primary PDF files. They include 22 official dated consolidated IBBI publications and both the draft and enacted Karnataka Gazette printings. The title scan still covers 102,255 pinned legislative records and 70,908 searchable India Code section records. Earlier Act-level matches are recorded in the [preceding evidence and limitation audit](EVIDENCE-LIMITATION-REFERENCES-AUDIT.md).

Download the pinned PDFs and place their layout-text sidecars alongside them using physical page separators. For the listed archives, use the pinned public DjVu XML text layer. Each ordered OBJECT is one physical page and its LINE and WORD elements supply the page text. Visual observations record selected readings from the original Gazette scans.

```sh
python vulnerabilities/tools/scan_evidence_limitation_references.py \
  /path/to/india-corpus /path/to/global-law/vulnerabilities/scripts \
  /path/to/india-code-catalogue /path/to/pinned-documents \
  vulnerabilities/data/gazette-evidence-limitation /path/to/results
```

[Lean proofs](lean/IndiaGazetteEvidenceLimitation.lean) · [Reviewed corpus records](data/gazette-evidence-limitation/reviewed-corpus-items.csv) · [Pinned source PDFs](data/gazette-evidence-limitation/sources.csv) · [Archived OCR inputs](data/gazette-evidence-limitation/archive-ocr-sources.csv) · [Checked anchors](data/gazette-evidence-limitation/checked-anchors.csv) · [Visual observations](data/gazette-evidence-limitation/manual-evidence.csv)
