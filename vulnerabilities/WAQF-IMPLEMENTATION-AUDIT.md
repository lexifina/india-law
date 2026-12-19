# Waqf registration, accounts and review

This audit follows the 2025 Waqf amendment into the Central rules, the UMEED portal rollout, and published State procedures. It records twenty-two findings as of 9 December 2026. A finding about a consolidation compares the published copy with the Gazette that enacted the change. Each [Lean theorem](lean/IndiaWaqfImplementation.lean) checks the stated dates, citations, scopes or example under the assumptions below. [2025 amendment](https://egazette.gov.in/WriteReadData/2025/262316.pdf) · [Commencement](https://egazette.gov.in/WriteReadData/2025/262340.pdf) · [Central rules](https://egazette.gov.in/WriteReadData/2025/264358.pdf)

The Supreme Court’s September 2025 interim judgment stayed the specified part of section 3(r) until State verification rules are framed, stayed the proviso to section 3C(2) and sections 3C(3) and (4), and protected possession and records pending adjudication subject to its directions. It also set interim limits for Council and Board composition. Its written December 2025 order directed extension applicants to the Tribunal. The later orders reviewed dealt with hearing and submissions, with the November 2026 order listing the matters for 21 January 2027. The statutory comparisons below incorporate those orders where relevant. [September judgment, paragraphs 209–210](https://api.sci.gov.in/supremecourt/2025/18261/18261_2025_1_1501_64403_Judgement_15-Sep-2025.pdf#page=124) · [December order](https://www.sci.gov.in/sci-get-pdf/?diary_no=182612025&from=latest_judgements_order&order_date=2025-12-01&type=o#page=16) · [October order](https://api.sci.gov.in/supremecourt/2025/18261/18261_2025_1_8_75514_Order_15-Oct-2026.pdf#page=20) · [November order](https://www.sci.gov.in/sci-get-pdf/?diary_no=182612025&from=latest_judgements_order&order_date=2026-11-03&type=o#page=25)

## Portal filing and registration

### 1. The ministry and section 3B use different dates to start the legacy filing clock

Section 3B(1) gives waqfs registered before the amendment six months from its commencement to upload their details. The Gazette appoints 8 April 2025. The ministry counted six months from the 6 June portal launch and closed general uploads on 6 December. Its March 2026 answer again used the portal launch. The Supreme Court’s written December order grants liberty to ask the Tribunal for time under section 3B(1). Individual extensions can affect when a particular filing is due. [Section 3B](https://egazette.gov.in/WriteReadData/2025/262316.pdf#page=3) · [Commencement](https://egazette.gov.in/WriteReadData/2025/262340.pdf) · [Portal closure](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2199974&lang=11&reg=6) · [March answer](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2234794&lang=1&reg=3) · [Written court order](https://www.sci.gov.in/sci-get-pdf/?diary_no=182612025&from=latest_judgements_order&order_date=2025-12-01&type=o#page=17)

**Lean.** `the_legacy_filing_clocks_disagree_for_a_november_upload` compares 1 November with the two six-month anniversaries using calendar months. It assumes the original filing period and leaves the legal treatment of the deployment delay and any individual extension open.

### 2. The new-registration module launched near the end of the earliest filing periods

Section 36(3) directs applicants to the portal and section 36(8) measures the three-month period from creation. The amendment commenced on 8 April. Rule 10 prescribes electronic Form 4 and was published on 3 July. The government’s Lok Sabha reply dates the launch of the Collector module for new waqf registration to 4 July. For a waqf created on 9 April, the three-month anniversary was 9 July. The statutory clock ran for most of that period before the published launch of the designated new-registration module. [Section 36 amendment](https://egazette.gov.in/WriteReadData/2025/262316.pdf#page=8) · [Current section 36(8)](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=24) · [Rule 10](https://egazette.gov.in/WriteReadData/2025/264358.pdf#page=20) · [Module launch dates](https://sansad.in/getFile/lsapps/loksabhaquestions/annex/187/AU3088_VNQ8AZ.pdf?source=lsapps#page=1)

**Lean.** `the_new_registration_module_launched_near_the_first_deadline` checks the April creation example against the July launch and filing anniversary. It models the published module dates and leaves any alternate filing arrangement or relief open.

### 3. Rule 6 describes a broader legacy-upload group than section 3B

Section 3B(1) covers waqfs registered before the amendment commenced. Rule 6(1) describes waqfs existing on or before commencement and directs their mutawallis to file under section 3B. A waqf that existed earlier without registration satisfies the rule’s description and falls outside the statutory legacy-upload cohort. Section 36 separately governs original registration. Reading the rule’s reference to section 3B as importing the registration condition resolves the broader wording. [Section 3B](https://egazette.gov.in/WriteReadData/2025/262316.pdf#page=3) · [Rule 6](https://egazette.gov.in/WriteReadData/2025/264358.pdf#page=19) · [Section 36](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=23)

**Lean.** `the_legacy_filing_rule_describes_some_unregistered_waqfs` models an existing unregistered waqf. It compares the literal descriptions and leaves original registration and the effect of the statutory reference open.

### 4. The grievance rule points to a decision the cited subrule does not assign

Rule 4(3) requires the portal to establish a grievance procedure. Rule 4(4) tells officials to implement the Joint Secretary’s decision under Rule 4(3). The referenced subrule assigns no decision-maker. Rule 3(2) separately gives the Joint Secretary general supervision and control of the portal. A procedure established under Rule 4(3) may identify who decides grievances, while the rules’ own cross-reference leaves the assignment implicit. [Rules 3 and 4](https://egazette.gov.in/WriteReadData/2025/264358.pdf#page=18)

**Lean.** `the_grievance_decision_citation_has_no_named_decider` checks the named decision-maker in the implementation instruction and the text of the cited subrule. It leaves other sources of delegated authority and the portal’s actual decisions open.

### 5. Form 4 leaves out the registration photograph

Rule 10(2)(l) includes the property’s area, demarcation and photograph in the electronic Form 4 application. Form 4 item 19 lists area and demarcation. Its separately listed attachments include a deed and proof of identity, with no property photograph entry. Rule 11(3) later directs the Chief Executive Officer to arrange photographs and video for the register. The printed form leaves applicants to find the photograph requirement in Rule 10. [Rule 10 and Form 4](https://egazette.gov.in/WriteReadData/2025/264358.pdf#page=21) · [Form 4 items](https://egazette.gov.in/WriteReadData/2025/264358.pdf#page=28) · [Rule 11(3)](https://egazette.gov.in/WriteReadData/2025/264358.pdf#page=22)

**Lean.** `form_four_omits_the_required_property_photograph` compares the field in Rule 10 with the printed Form 4 entry. It assumes the printed schedule and leaves any extra fields in the live portal open.

### 6. Form 5 has no dedicated entry for succession to the office of mutawalli

Section 37(1)(c) requires the register to record the rule of succession to the office of mutawalli, whether it comes from a deed, custom or usage. Rule 11(2)(e) repeats that requirement. The printed Form 5 has a field for a deed when available and omits a dedicated succession field. The omission matters for succession by custom or usage, where a deed entry alone supplies no answer. [Section 37](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=25) · [Rule 11](https://egazette.gov.in/WriteReadData/2025/264358.pdf#page=22) · [Form 5](https://egazette.gov.in/WriteReadData/2025/264358.pdf#page=28) · [Continuation](https://egazette.gov.in/WriteReadData/2025/264358.pdf#page=29)

**Lean.** `form_five_omits_the_express_succession_field` checks for that item in the rule and the form. It models a dedicated field and leaves the scope of supplemental entries in the electronic register open.

## Accounts, penalties and notices

### 7. The Act and Rule 12 treat 1 October differently

Section 46(2) requires the statement of accounts before 1 October. Rule 12(2) says on or before 1 October. A statement furnished on 1 October falls within the rule’s printed deadline and outside the Act’s literal deadline. [Section 46](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=28) · [Rule 12](https://egazette.gov.in/WriteReadData/2025/264358.pdf#page=22)

**Lean.** `the_accounts_rule_accepts_the_day_the_act_excludes` evaluates a 1 October filing against an inclusive and a strict date. It leaves any applicable relief and the treatment of a real filing open.

### 8. Rule 10 asks new waqfs for an audited statement regardless of income

Section 47(1)(a) treats submission of accounts as sufficient under section 46 for waqfs with annual net income up to ₹1 lakh and provides for annual audits of a two-per-cent sample. Above that amount, section 47(1)(b) requires an annual audit. Rule 10(9), under registration of new waqfs, directs the mutawalli to file an annual report with an audited statement and gives no income threshold. Even a newly registered low-income waqf outside the sample is covered by the literal direction. [Section 47](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=28) · [Rule 10(9)](https://egazette.gov.in/WriteReadData/2025/264358.pdf#page=22)

**Lean.** `a_new_low_income_waqf_can_be_outside_the_statutory_audit_sample` checks a newly registered waqf with ₹50,000 net income outside the sample. It assumes no separate audit direction and leaves whether the rule can be read as requiring an audited statement only when one is due open.

### 9. The notice rule cites the Tribunal review subsection for a Board order

Section 48(1) gives the Board the power to make orders on the auditor’s report. Section 48(2) lets an aggrieved person apply to the Tribunal within thirty days of receiving the Board order. Rule 14(1) correctly points to subsection (1) for publication, but Rule 14(2) calls for immediate Board notice of an order under subsection (2). The notice instruction therefore points to the review stage, even though receipt of the Board order starts the review clock. [Section 48](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=29) · [Rule 14](https://egazette.gov.in/WriteReadData/2025/264358.pdf#page=23)

**Lean.** `the_audit_notice_cites_review_instead_of_the_board_order` compares the notice citation with the two subsection addresses. It leaves the legal effectiveness of service and the deadline in an individual case open.

### 10. Two penalty clauses cover the same failure to furnish accounts

Section 61(1)(b) covers failure to furnish required accounts. Its penalty is a ₹20,000–₹50,000 fine, with an express reasonable-cause exception. The 2025 amendment added section 61(1A)(iv) for failure to provide the section 46 statement. That subsection prescribes up to six months of imprisonment and a ₹20,000–₹1 lakh fine, with no express reasonable-cause wording. On their face the clauses overlap for an omitted section 46 statement, with different penalties and wording about the excuse. [Amending clause](https://egazette.gov.in/WriteReadData/2025/262316.pdf#page=11) · [Current section 61](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=34)

**Lean.** `a_section46_omission_matches_two_penalty_clauses` checks membership of the omitted statement in both clauses and compares the printed consequences. It leaves the resolution of general and specific offences and the treatment of a defence open.

## Older text retained in the official consolidation

### 11. The consolidation retains two provisos from an omitted survey subsection

The amendment omitted sections 4(3) and 4(6), including the former second-survey provision. India Code’s consolidation after the amendment retains the two old section 4(6) provisos below section 4(5). One still measures a ten-year period from the report under the omitted section 4(3). The old Act identifies the provisos as part of subsection (6). [Before amendment](https://cdnbbsr.s3waas.gov.in/s3970c2bcc136ea3a96efd60166b154fba/uploads/2025/03/202503291113298789.pdf#page=8) · [Gazette omission](https://egazette.gov.in/WriteReadData/2025/262316.pdf#page=4) · [Consolidation](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=11)

**Lean.** `the_printed_second_survey_proviso_points_to_an_omitted_report` checks that the displayed reference and its former parent were both omitted. It assumes the page placement verified against the pre-amendment text and leaves any transitional survey issue open.

### 12. The consolidation prints two deadlines for appealing committee supersession

The 2025 Gazette replaces section 67(4) with a ninety-day appeal from the Board order under section 67(2). India Code’s consolidation includes the new text and keeps the old sixty-day proviso for the same order. It also keeps the former proviso restricting a stay pending appeal. The older Act locates both provisos inside the substituted subsection. [Old section 67](https://cdnbbsr.s3waas.gov.in/s3970c2bcc136ea3a96efd60166b154fba/uploads/2025/03/202503291113298789.pdf#page=34) · [2025 Gazette](https://egazette.gov.in/WriteReadData/2025/262316.pdf#page=12) · [Published consolidation](https://centralwaqfcouncil.gov.in/sites/default/files/The%20Unified%20Waqf%20Management%2C%20Empowerment%2C%20Efficiency%20and%20Development%20Act%2C%201995.pdf#page=37)

**Lean.** `the_retained_committee_proviso_changes_a_day75_appeal` puts the same appeal on day 75 under both readings. It assumes the order and appeal are governed by the new provision and leaves the adjudication of an actual appeal open.

### 13. The consolidation keeps the old statutory revision route after the appeal amendment

The 2025 Gazette substitutes all of section 83(9) with a High Court appeal within ninety days of receipt of the Tribunal’s order. The India Code consolidation follows the new text with the old proviso allowing a High Court to call for the record on its own motion or on an application and review the determination. The pre-amendment Act shows that the proviso belonged to the substituted subsection. Readers of the consolidation encounter both routes as if they were part of the new text. [Old Act](https://cdnbbsr.s3waas.gov.in/s3970c2bcc136ea3a96efd60166b154fba/uploads/2025/03/202503291113298789.pdf#page=42) · [2025 Gazette](https://egazette.gov.in/WriteReadData/2025/262316.pdf#page=13) · [Consolidation](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=45)

**Lean.** `the_consolidation_displays_the_displaced_statutory_revision_route` checks that the old route appears in the copy and is absent from the Gazette substitution. It leaves constitutional supervision and proceedings governed by the former Act open.

## State rules and forms

### 14. Two State rulebooks cite the omitted Board chair election provision

The amended section 14(1) provides for nominated State Board members, including a Chairperson, and the amendment omits section 14(8). Maharashtra Rule 12(8) still sends the result of a chair election for publication under section 14(8). Uttarakhand Rule 2(1)(d) still defines the Chairperson by an election under that subsection. The 2025 Act protects the terms of previously elected Board members. The obsolete citations remain in the published rules used to read the procedure for new appointments. [2025 amendment](https://egazette.gov.in/WriteReadData/2025/262316.pdf#page=7) · [Maharashtra Rule 12](https://mahawakf.com/wp-content/uploads/2022/08/Waqf-Rule-2022.pdf#page=6) · [Uttarakhand Rule 2](https://cdnbbsr.s3waas.gov.in/s3970c2bcc136ea3a96efd60166b154fba/uploads/2018/07/20250308728072548.pdf#page=1)

**Lean.** `the_state_chair_rules_cite_the_omitted_election_subsection` checks both State references against section 14(8)’s omission. It leaves saved terms and any State replacement instruments open.

### 15. State survey forms still point to the Survey Commissioner’s former report

Maharashtra Rule 5 and Uttarakhand Rule 4 prescribe reports by the Survey Commissioner under section 4(3). The amendment omits section 4(3) and moves pending surveys to the Collector, who reports under section 4(1). A survey pending on commencement therefore has a different reporting officer and statutory reference from those in the published State provisions. This concerns a survey transferred under section 4(1), which is distinct from the inquiry about Government property under section 3C. [Transfer and omission](https://egazette.gov.in/WriteReadData/2025/262316.pdf#page=4) · [Maharashtra Rule 5](https://mahawakf.com/wp-content/uploads/2022/08/Waqf-Rule-2022.pdf#page=3) · [Uttarakhand Rule 4](https://cdnbbsr.s3waas.gov.in/s3970c2bcc136ea3a96efd60166b154fba/uploads/2018/07/20250308728072548.pdf#page=3)

**Lean.** `the_state_survey_reports_name_the_former_address_and_officer` compares the two State descriptions with the report for a transferred survey. It assumes the survey was pending on commencement and leaves the reuse of State forms as administrative templates open.

### 16. State inquiry and appeal rules still depend on omitted section 40

Maharashtra Rule 18 directs the Chief Executive Officer to collect information and conduct enquiries for sections 40(1) and (3). Maharashtra Rule 44(1) and Uttarakhand Rule 64(1) give thirty days to appeal Board decisions under those same subsections. The 2025 amendment omits section 40 in its entirety. The printed procedure and appeal provisions still name the old inquiry as their trigger for a new case. [Omission](https://egazette.gov.in/WriteReadData/2025/262316.pdf#page=9) · [Maharashtra Rule 18](https://mahawakf.com/wp-content/uploads/2022/08/Waqf-Rule-2022.pdf#page=9) · [Maharashtra Rule 44](https://mahawakf.com/wp-content/uploads/2022/08/Waqf-Rule-2022.pdf#page=22) · [Uttarakhand Rule 64](https://cdnbbsr.s3waas.gov.in/s3970c2bcc136ea3a96efd60166b154fba/uploads/2018/07/20250308728072548.pdf#page=26)

**Lean.** `the_state_enquiry_and_appeal_rules_require_omitted_section40` checks the three citations against the omitted section. It leaves other procedures and savings for past decisions open.

### 17. Both State rulebooks use the former seven-per-cent contribution rate

Maharashtra Rule 40(1) permits annual contributions up to seven per cent of net income and Uttarakhand Rule 61(1) prints seven per cent. Amended section 72(1) caps the rate at five per cent, with Central Rule 15 also setting an overall ceiling of ₹1 crore. For a waqf with ₹1 lakh of net annual income, the old rate gives ₹7,000 and the statutory percentage ceiling gives ₹5,000. [Amended section 72](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=39) · [Central Rule 15](https://egazette.gov.in/WriteReadData/2025/264358.pdf#page=23) · [Maharashtra Rule 40](https://mahawakf.com/wp-content/uploads/2022/08/Waqf-Rule-2022.pdf#page=17) · [Uttarakhand Rule 61](https://cdnbbsr.s3waas.gov.in/s3970c2bcc136ea3a96efd60166b154fba/uploads/2018/07/20250308728072548.pdf#page=21)

**Lean.** `the_printed_state_rates_exceed_the_amended_statutory_ceiling` computes both amounts in the example and checks the additional cap. It assumes an assessment after commencement and leaves the rate actually fixed by a Board open.

### 18. The State chair appointment rules describe serving officers while section 83 includes former District Judges

Amended section 83(4)(a) allows a person who is or has been a District Judge to chair a Tribunal. Maharashtra Rule 45(A) describes an appointee who is a member of the State Judicial Service and specifies deputation. Uttarakhand Rule 65(1) likewise prescribes appointment on deputation. A former District Judge under the statutory age limit can satisfy the amended rank language without meeting the serving-officer conditions in the State routes. Section 83 separately saves existing Tribunal terms. [Gazette, amendment to section 83](https://egazette.gov.in/WriteReadData/2025/262316.pdf#page=13) · [Maharashtra Rule 45](https://mahawakf.com/wp-content/uploads/2022/08/Waqf-Rule-2022.pdf#page=22) · [Uttarakhand Rule 65](https://cdnbbsr.s3waas.gov.in/s3970c2bcc136ea3a96efd60166b154fba/uploads/2018/07/20250308728072548.pdf#page=26)

**Lean.** `a_former_district_judge_meets_the_new_rank_condition` checks the two route descriptions for a hypothetical retired District Judge aged 62. It assumes a new appointment and leaves other appointment conditions and actual selections open.

### 19. Maharashtra Form 25 gives an audit warning under a provision for different conduct

The audit notice in Form 25 directs the recipient to produce records and warns of action under section 61(2) for failure to comply. The cited subsection concerns intentional concealment through non-registration or knowingly furnishing false or materially misleading information. The notice also names Maharashtra Waqf Rules, 2021 inside the 2022 Gazette. Section 61(1) separately covers certain omissions of accounts and refusals of inspection, and the amendment adds section 61(1A). [State Gazette, Form 25](https://mahawakf.com/wp-content/uploads/2022/08/Waqf-Rule-2022.pdf#page=73) · [Maharashtra title](https://mahawakf.com/wp-content/uploads/2022/08/Waqf-Rule-2022.pdf#page=1) · [Section 61](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=34)

**Lean.** `the_audit_notice_cites_a_different_offence_and_rule_year` checks simple failure to produce records against the offences listed in section 61(2) and compares the two rule years. It assumes no concealment or false submission and leaves prosecution under other provisions and individual notice validity open.

### 20. Uttarakhand’s committee-removal rule and its notice name different sections

Rule 58(5) calls for a show-cause notice before removing a committee member and attributes that step to section 62(6). Section 62 is an unnumbered provision about using waqf money for one’s defence. Form 31, which Rule 58(5) prescribes, names section 67(6). That is where the Act authorises removal of a committee member and requires a reasonable opportunity to show cause. [Uttarakhand Rule 58](https://cdnbbsr.s3waas.gov.in/s3970c2bcc136ea3a96efd60166b154fba/uploads/2018/07/20250308728072548.pdf#page=21) · [Form 31](https://cdnbbsr.s3waas.gov.in/s3970c2bcc136ea3a96efd60166b154fba/uploads/2018/07/20250308728072548.pdf#page=65) · [Section 62](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=35) · [Section 67(6)](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=37)

**Lean.** `the_uttarakhand_removal_rule_points_to_a_nonexistent_subsection` checks the two addresses and the absence of subsection (6) in section 62. It leaves the sufficiency of an actual notice open.

### 21. Maharashtra’s no-confidence rule cites the omitted removal procedure

Maharashtra Rule 12(12) sends a no-confidence motion against a Board Chairperson to the procedure in section 20A. The 2025 Act omits section 20A, which previously provided for removal by no confidence. The State rule gives only that reference for the no-confidence procedure. [2025 Gazette](https://egazette.gov.in/WriteReadData/2025/262316.pdf#page=8) · [Maharashtra Rule 12(12)](https://mahawakf.com/wp-content/uploads/2022/08/Waqf-Rule-2022.pdf#page=6)

**Lean.** `the_no_confidence_rule_points_to_omitted_section20A` checks the State citation against the omitted section. It assumes a new proceeding and leaves savings and any other removal route open.

### 22. Maharashtra’s Chief Executive Officer rule has a lower minimum rank

Maharashtra Rule 13(1) permits appointment of a Deputy Secretary through its deputation route and also uses that minimum rank for retired officers. Amended section 23(1) requires a person who holds at least Joint Secretary rank. Maharashtra’s recruitment rules treat the Deputy Secretary post as a feeder for promotion to Joint Secretary. An officer whose rank is Deputy Secretary and who holds no equivalent higher rank satisfies the published State minimum and falls short of the amended statutory minimum. [State Rule 13](https://mahawakf.com/wp-content/uploads/2022/08/Waqf-Rule-2022.pdf#page=6) · [Amended section 23(1)](https://egazette.gov.in/WriteReadData/2025/262316.pdf#page=8) · [Maharashtra recruitment rules](https://maharashtra.gov.in/Upload/PDF/JS%20RR%202016.pdf#page=4) · [State pay-scale table](https://plan.maharashtra.gov.in/en/pay-scale-2025/)

**Lean.** `the_state_ceo_minimum_rank_is_below_the_amended_act` compares the two thresholds for a Deputy Secretary. It assumes the State rank ordering and leaves equivalent posts and other appointment conditions open.

## Coverage and replay

The [source manifest](data/waqf-implementation/sources.csv) records the 13 PDFs and five HTML sources used for replay. The [PDF inventory](data/waqf-implementation/pdf-coverage.csv) covers 228 selected pages, including 76 pages of the Uttarakhand rules. The [numbered index](data/waqf-implementation/numbered-index.csv) covers all 48 amending sections and the Central Rules’ 15 rules, six forms and two schedules. The [matched text](data/waqf-implementation/text-checks.csv) records the source checks. The Maharashtra provisions with garbled selectable text were checked against the page images.

The [legacy reference screen](data/waqf-implementation/legacy-references.csv) checks explicit Uttarakhand references against the specified omissions. All three matches are addressed above. The [corpus screen](data/waqf-implementation/corpus-coverage.csv) checked 69,900 documents at India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506` and recorded [210 files with subject references](data/waqf-implementation/corpus-mentions.csv). The [continuing audit](CONTINUING-AUDIT.md) already records the separate omission cited in section 106(2).

Save the public files using the manifest names. Use [extract_paginated_pdf_text.swift](tools/extract_paginated_pdf_text.swift) to produce numbered text for the PDFs. Run the script from the repository root with the pinned India Law corpus.

```sh
python3 vulnerabilities/tools/scan_waqf_implementation.py \
  /path/to/india-corpus /path/to/waqf-sources \
  vulnerabilities/data/waqf-implementation/sources.csv /path/to/results
```
