# Tribunals Reforms Act and 2026 implementation

This pass records twelve findings as of 9 December 2026. It compares the two Tribunals Reforms Acts, the Supreme Court’s 2025 judgment, the new service rules, Gazette notices, and consequential amendments to other statutes. The [Lean module](lean/IndiaTribunalsReforms.lean) checks the textual comparison or example under each finding. [2026 Act](https://egazette.gov.in/WriteReadData/2026/275447.pdf) · [Commencement on 25 August](https://egazette.gov.in/WriteReadData/2026/275749.pdf#page=2) · [Service rules](https://egazette.gov.in/WriteReadData/2026/276693.pdf#page=22)

## Selection and inquiry procedure

### 1. The Act and the rules count different days for a selection recommendation

Section 14(7) requires the Secretariat to send a Search-cum-Selection Committee recommendation to the Central Government within three days. Rule 22(8) specifies three working days. For a recommendation on Friday, with a Monday working day and no holiday in the period, the third calendar day is Monday and the third working day is Wednesday. The difference matters because government receipt also starts the appointment clock in section 14(8). [Section 14(7)–(8)](https://egazette.gov.in/WriteReadData/2026/275447.pdf#page=7) · [Rule 22(8)](https://egazette.gov.in/WriteReadData/2026/276693.pdf#page=30)

**Lean.** `a_recommendation_can_meet_the_rule_but_miss_the_act` checks the third working day in the Friday example against the statutory day count. It assumes the start day is excluded and the succeeding Monday to Wednesday are working days.

### 2. The two chairperson search waivers leave a single assessment method

Rule 24(1) requires at least two of three methods: expert assessment, personal interaction, and an order-writing exercise. Its proviso allows a search committee to dispense with both personal interaction and order writing when searching for a chairperson. Rule 22(5) also permits waiving the interaction for that route. The expert assessment has multiple possible inputs but remains one of the three methods. The proviso can be read as a specific exception to the minimum. The text gives no express replacement method when both waivers are used. [Rule 22(5)](https://egazette.gov.in/WriteReadData/2026/276693.pdf#page=29) · [Rule 24(1)](https://egazette.gov.in/WriteReadData/2026/276693.pdf#page=30)

**Lean.** `the_two_chair_search_waivers_can_leave_only_one_method` removes the two waivable methods from the three listed methods and compares the remaining count with two. It assumes that the expert assessment counts once and leaves the legal relationship between the proviso and the minimum open.

### 3. The inquiry officer’s deadline can extend past the Commission’s deadline

Under rule 30(5), the inquiry officer has 120 days from appointment to report. Under rule 30(6), the Commission has 180 days from the earlier referral to forward the report and its recommendation. Rule 30 gives no separate interval from referral to appointment. If the officer is appointed on day 90 and uses the stated period, the report arrives on day 210. The officer can meet the inner deadline even though the Commission cannot forward that report within its own 180 days. [Rule 30](https://egazette.gov.in/WriteReadData/2026/276693.pdf#page=39)

**Lean.** `an_officers_timely_report_can_arrive_after_the_commissions_deadline` checks the officer’s 120 elapsed days and the Commission’s 180-day limit using the same referral timeline. It assumes the stated example and leaves any duty to arrange an earlier appointment open.

### 4. A report deadline does not end the interim bar on a Commission member

Rule 14(4) bars the Commission chairperson or member from discharging their functions upon service of the inquiry notice. The bar lasts until both the committee’s report and the Central Government’s final decision. Rule 16(1) gives the committee 180 days to report, while rules 12–16 give no interval for a final government decision. A timely report can therefore coexist with a continuing bar during the decision stage. [Rules 12–14](https://egazette.gov.in/WriteReadData/2026/276693.pdf#page=25) · [Rule 14(4) and rule 16](https://egazette.gov.in/WriteReadData/2026/276693.pdf#page=26)

**Lean.** `the_commission_member_can_remain_barred_after_a_timely_report` tests service on day 2, a report on day 180 and a final decision on day 240. It checks that the bar still applies on day 200 under the printed two-event rule.

### 5. The six-month recruitment lead time has no express adjustment for early vacancies

Rule 20(2) tells the new Secretariat to start filling vacancies at least six months before they arise. For a vacancy expected on 15 January 2027, that would require starting by 15 July 2026. The new Act commenced on 25 August and the service rules were issued at the end of September. The rule gives no shorter initial lead time for vacancies expected in the first months of the new process. Section 24(3)(a) preserves qualifying earlier committees, which can address some of those vacancies through a separate route. [Rule 20](https://egazette.gov.in/WriteReadData/2026/276693.pdf#page=29) · [Commencement](https://egazette.gov.in/WriteReadData/2026/275749.pdf#page=2) · [Saved committees](https://egazette.gov.in/WriteReadData/2026/275447.pdf#page=10)

**Lean.** `a_january_vacancy_can_require_initiation_before_the_act` subtracts six months from January 2027 and places the resulting month before both the new Act’s commencement month and the September date on the rules. It assumes the hypothetical vacancy and leaves any earlier selection process open.

## Recruitment and transitional tenure

### 6. The ITAT vacancies combine saved selection with a new eligibility threshold

The November ITAT vacancy notices, posted in December, use section 24(3)(a) for the selection process and cite the 2026 rules for qualifications. The saving directs a qualifying earlier committee to complete selection under the 2021 regime and applies the 2026 Act to the appointment and service conditions. The former ITAT accountancy-practice route required 25 years. Rule 25(XV)(d)(i), reproduced in the Member vacancy notice, requires ten. A first-time applicant relying on 15 years of chartered accountancy practice meets the published new threshold and falls short of the old practice threshold. The notice leaves the treatment of qualifications during the saved selection stage unclear. [Section 24(3)(a)](https://egazette.gov.in/WriteReadData/2026/275447.pdf#page=10) · [2021 rule 3(2)(d)](https://www.thc.nic.in/Central%20Governmental%20Rules/Tribunal%20%28Condition%20%26%20Service%29%20Rules%2C2021.pdf#page=1) · [Member notice and selection procedure](https://www.legalaffairs.gov.in/static/uploads/2026/12/90e485d908d2690ffc0a151de75ba32c.pdf#page=3) · [Notice continuation](https://www.legalaffairs.gov.in/static/uploads/2026/12/90e485d908d2690ffc0a151de75ba32c.pdf#page=4)

**Lean.** `the_itat_notice_and_saved_rule_can_treat_the_same_experience_differently` compares 15 years against each threshold. It assumes the applicant relies on the practice route and leaves court directions, reappointment exceptions, and how the committee actually screens applicants open.

### 7. The statutory saving has an appointment cutoff absent from the judicial direction

Paragraph 155 of the Supreme Court’s November 2025 judgment protects candidates whose selection or recommendation was completed before the 2021 Act commenced and whose appointments were issued afterwards. It specifies the parent statute and the service conditions identified in the earlier judgments. Section 24(2)(c) of the 2026 Act protects appointments based on the parent-law selection process made on or before 1 October 2021. A qualifying recommendation before 4 April followed by an appointment on 2 October meets the judicial description but misses the express statutory cutoff. The Court’s protection, general savings, and any particular appointment order remain relevant. [Judgment, paragraphs 154–155](https://api.sci.gov.in/supremecourt/2021/20410/20410_2021_1_1502_66136_Judgement_19-Nov-2025.pdf#page=136) · [2021 commencement](https://egazette.gov.in/WriteReadData/2021/228989.pdf#page=1) · [Section 24(2)(c) and (4)](https://egazette.gov.in/WriteReadData/2026/275447.pdf#page=10)

**Lean.** `a_prior_selection_can_fit_the_judgment_but_miss_the_statutory_saving` compares a hypothetical 31 March recommendation and 2 October appointment with the two cutoffs. It assumes a qualifying selection under the parent rules and leaves the enforceability of individual terms open.

### 8. Two extension notices add a third end condition to the statutory formula

Section 24(2)(d) continues qualifying incumbents to the earlier of five years from appointment or the applicable age cap. The September ITAT President and National Consumer Disputes Redressal Commission notices include both dates and add an earlier end if further orders are issued. The Act separately provides a removal process. Reading the extra phrase as confined to otherwise lawful steps can reconcile the instruments. The printed notice formula by itself has an additional way to arrive at an earlier date. [Section 24(2)(d)](https://egazette.gov.in/WriteReadData/2026/275447.pdf#page=10) · [Removal section 16](https://egazette.gov.in/WriteReadData/2026/275447.pdf#page=7) · [ITAT notice](https://egazette.gov.in/WriteReadData/2026/275983.pdf#page=2) · [NCDRC notice](https://egazette.gov.in/WriteReadData/2026/276012.pdf#page=2)

**Lean.** `a_further_order_can_move_the_notice_end_before_the_statutory_end` compares the two-date statutory calculation with the notice’s three-date calculation. The earlier order and age-cap date are hypothetical.

## Consequential amendments and remaining parent-act text

### 9. The Industrial Relations Code referral includes a tribunal omitted from the First Schedule

The substituted section 44(4) refers qualifications, appointments and service conditions for Judicial and Administrative Members of an Industrial Tribunal under the Code to the 2026 Act. The former subsection expressly limited that referral to tribunals constituted by the Central Government. The 2026 First Schedule retains the Central Government qualifier and the Code still assigns State tribunal service conditions to State rules under section 44(5). Reading the referral within the receiving Act’s narrower scope leaves State appointments under the separate regime. The texts give different answers if the new referral is read literally in isolation. [Original section 44](https://egazette.gov.in/WriteReadData/2020/222118.pdf#page=22) · [First Schedule, item 15](https://egazette.gov.in/WriteReadData/2026/275447.pdf#page=11) · [Substitution of section 44(4)](https://egazette.gov.in/WriteReadData/2026/275447.pdf#page=14)

**Lean.** `a_state_industrial_tribunal_fits_the_referral_but_not_the_schedule` tests a State-constituted Industrial Tribunal against the two printed classes. It assumes the literal referral and leaves the interaction with State rules open.

### 10. Central Industrial Tribunals lose the express pending-case continuation clause

Former Industrial Relations Code section 44(9) told a National Industrial Tribunal or any Industrial Tribunal how to resume proceedings after a non-temporary vacancy was filled. The replacement names National Industrial Tribunals and State-constituted Industrial Tribunals. It omits ordinary Central Government Industrial Tribunals, which perform a separate function under section 44(1). The new Act supplies selection and appointment machinery for those tribunals, and the replacement clause gives their pending cases no express resumption point. [Former section 44(9)](https://egazette.gov.in/WriteReadData/2020/222118.pdf#page=23) · [New section 44(9)](https://egazette.gov.in/WriteReadData/2026/275447.pdf#page=14)

**Lean.** `the_vacancy_continuation_clause_loses_central_industrial_tribunals` checks the classes enumerated by each version. It assumes the distinction between National Industrial Tribunals and ordinary Central Government Industrial Tribunals, and leaves case-management powers from other provisions open.

### 11. The debt recovery statute still states a lower age ceiling

Section 6 of the Recovery of Debts and Bankruptcy Act states that a Debts Recovery Tribunal Presiding Officer cannot serve after 65. The 2026 Act includes Presiding Officers in its chairperson definition and uses 70 as the age ceiling for chairpersons of scheduled tribunals. Its Second Schedule replaces section 6A of the parent Act and leaves section 6 in place. Sections 17 and 22 of the 2026 Act expressly provide priority over inconsistent law. The retained age text appears alongside the controlling framework for appointments within the 2026 Act’s scope. [Parent Act, section 6](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_2_33_00045_199351_1524048948493&filename=A1993-51.pdf&type=actfile#page=4) · [Definition](https://egazette.gov.in/WriteReadData/2026/275447.pdf#page=2) · [2026 age ceiling](https://egazette.gov.in/WriteReadData/2026/275447.pdf#page=7) · [Amendment to section 6A](https://egazette.gov.in/WriteReadData/2026/275447.pdf#page=13)

**Lean.** `the_drt_age_texts_treat_a_sixty_six_year_old_differently` compares age 66 with the 65 and 70 ceilings. It treats the Presiding Officer as a chairperson under the 2026 definition and assumes the five-year term has time remaining.

### 12. The general practice restriction is phrased more narrowly than the Customs Act bar

Rule 38(2) uses retirement as the trigger for a former member’s restriction on practice before their tribunal. Rule 29 separately recognises resignation. Customs Act section 129(6) bars appearance, acting or pleading before the Customs, Excise and Service Tax Appellate Tribunal upon ceasing to hold office, which also covers resignation. The 2026 amendment changes section 129(7). The two triggers differ on a reading that treats retirement and resignation as distinct forms of departure. [Rule 29](https://egazette.gov.in/WriteReadData/2026/276693.pdf#page=39) · [Rule 38](https://egazette.gov.in/WriteReadData/2026/276693.pdf#page=42) · [Customs Act, section 129(6)](https://www.indiacode.nic.in/bitstream/123456789/2475/5/A1962-52.pdf#page=94) · [2026 amendment to section 129(7)](https://egazette.gov.in/WriteReadData/2026/275447.pdf#page=12)

**Lean.** `resignation_fits_the_customs_bar_but_not_the_retirement_wording` checks resignation against the two textual scopes. It assumes the narrow reading of retirement for the comparison. The Customs Act independently covers the resignation case.

## Coverage and replication

The [source manifest](data/tribunals-reforms/sources.csv) lists 16 PDFs with hashes and [selected pages](data/tribunals-reforms/pdf-coverage.csv). The [numbered index](data/tribunals-reforms/numbered-index.csv) locates all 24 enacted sections, 16 First Schedule entries, 14 Second Schedule items, 39 rules, 15 qualification entries, and four forms. The [explicit reference check](data/tribunals-reforms/rule-references.csv) resolves the numbered headings for the screened rule and parent-Act citations. Content and scope checks use the cited pages, so an address can resolve while its rule still disagrees with another provision. The November ITAT notices are image pages inspected visually. Two additional parent provisions were checked through the official India Code viewer.

The [corpus screen](data/tribunals-reforms/corpus-coverage.csv) searched 69,900 pinned texts for references to the reform Acts, Commission and service rules, and recorded [48 matching documents](data/tribunals-reforms/corpus-mentions.csv). The NCDRC English table uses a shared date cell for two members. The original appointments and intervening extension establish the date and continuity reference for both. The September court record lists the next hearing. [Original appointments](https://egazette.gov.in/WriteReadData/2022/238250.pdf#page=2) · [Interim extension](https://egazette.gov.in/WriteReadData/2026/275161.pdf#page=2) · [NCDRC table](https://egazette.gov.in/WriteReadData/2026/276012.pdf#page=2) · [September court record](https://www.sci.gov.in/sci-get-pdf/?diary_no=259202022&from=latest_judgements_order&order_date=2026-09-15&type=o)

Download the listed PDFs under the names in the manifest and use [extract_paginated_pdf_text.swift](tools/extract_paginated_pdf_text.swift) to produce page-marked text files. Run the scanner from the repository root with the pinned corpus, PDF directory, manifest and output directory.

```sh
python3 vulnerabilities/tools/scan_tribunals_reforms.py \
  /path/to/india-corpus /path/to/tribunal-pdfs \
  vulnerabilities/data/tribunals-reforms/sources.csv /path/to/results
```
