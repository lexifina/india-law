# Commencement, repeal and saved authorities

This pass checks 72 first-recital citations and 27 later occurrences from India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506` against identified Act and Gazette editions. The source review runs through 11 December 2026. A located address identifies the provision in the cited edition. Whether it governs an instrument depends on the applicable commencement, scope and savings. [First-recital ledger](data/saved-authority-citations/authority-resolutions.csv) · [Later-recital totals](data/saved-authority-later-citations/review-totals.csv) · [Lean proofs](lean/IndiaSavedAuthorities.lean)

## National Dental Commission transition

### SA01. The interim staff period ends before the old Council is dissolved

Section 1(3) of the National Dental Commission Act, 2023 reads references to commencement by the start date of the particular provision. Section 58(5) gives regular staff of the old Council an interim period of at most one year after that commencement. S.O. 990(E) starts subsection (5) on 29 February 2024. S.O. 1445(E) appoints 19 March 2026 for repeal of the Dentists Act and dissolution of the Council under subsection (1). The one-year period measured from subsection (5)'s start therefore ends before dissolution. Rule 20 refers to that same statutory period for deciding premature termination and compensation. The source comparison identifies a timing gap in the published framework. The treatment of individual staff depends on the applicable service facts and orders. [Provision-specific meaning of commencement](https://jsdc.org.in/wp-content/uploads/2026/10/National_Dental_Commission_Act_2023.pdf#page=1) · [One-year regular staff provision](https://jsdc.org.in/wp-content/uploads/2026/10/National_Dental_Commission_Act_2023.pdf#page=28) · [February 2024 commencement of section 58(5)](https://egazette.gov.in/WriteReadData/2024/252536.pdf#page=1) · [March 2026 appointed day for repeal and dissolution](https://egazette.gov.in/WriteReadData/2026/271095.pdf#page=1) · [Rule 20 uses the same period](https://www.mohfw-dohfw.gov.in/static/uploads/2026/10/fdb61445be954ca154d02dcb3826f5d3.pdf#page=12)

**Lean** · `the_dental_staff_year_finishes_before_dissolution_on_both_calendar_readings` compares the recorded commencement and dissolution dates with 28 February and 1 March 2025 as possible anniversary dates for the leap-day start. The inequality holds on either calendar reading. The proof assumes the section-specific reading in section 1(3) and the one-year reference transcribed from rule 20.

### SA02. The first dental rules predate commencement of the statutory laying provision

Section 53, the rulemaking power, came into force on 29 February 2024. The 13 March 2024 Gazette makes the National Dental Commission Rules under that section. Section 55 requires rules, regulations and notifications to be laid before both Houses and is among the provisions commenced on 19 March 2026. The chronology separates the date the rules were made from the commencement of that express laying provision. The record of any laying is a separate parliamentary fact. [Printed March 2024 Gazette date](https://www.mohfw-dohfw.gov.in/static/uploads/2026/10/fdb61445be954ca154d02dcb3826f5d3.pdf#page=1) · [Rules made under section 53](https://www.mohfw-dohfw.gov.in/static/uploads/2026/10/fdb61445be954ca154d02dcb3826f5d3.pdf#page=8) · [Early commencement of rulemaking power](https://egazette.gov.in/WriteReadData/2024/252536.pdf#page=1) · [March 2026 inclusion of section 55](https://egazette.gov.in/WriteReadData/2026/271096.pdf#page=1) · [Rules and regulations to be laid before Parliament](https://jsdc.org.in/wp-content/uploads/2026/10/National_Dental_Commission_Act_2023.pdf#page=27)

**Lean** · `the_first_dental_rules_follow_rulemaking_commencement_and_precede_section55` orders the three source dates.

### SA03. The dental removal-of-difficulties power has its own commencement clock

Section 57 limits orders to the period of two years from commencement. It is among the provisions started on 19 March 2026. Section 1(3) measures the reference in section 57 from that provision's start. Starting the period in the February 2024 phase would produce an earlier endpoint and a different result for a hypothetical order in March 2027. [Two-year condition on the removal power](https://jsdc.org.in/wp-content/uploads/2026/10/National_Dental_Commission_Act_2023.pdf#page=27) · [March 2026 inclusion of section 57](https://egazette.gov.in/WriteReadData/2026/271096.pdf#page=1) · [Provision-specific meaning of commencement](https://jsdc.org.in/wp-content/uploads/2026/10/National_Dental_Commission_Act_2023.pdf#page=1)

**Lean** · `the_dental_difficulty_power_has_a_provision_specific_clock` tests an example date in March 2027 against the earlier-phase and section-specific two-year periods. It assumes the given calendar boundaries and the commencement instruction in the Act.

### SA04. The saving for licences and registrations tests status at the later date

Section 58(6) preserves the specified orders, licences, registrations and recognitions in force at commencement until their expiry, subject to the section's terms. The March 2026 notification commenced subsection (6) along with subsections (1) to (4). A licence issued under the former Act between the first phase in 2024 and the March 2026 phase can therefore meet the condition by remaining in force on 19 March 2026. [Saving for licences and registrations in force](https://jsdc.org.in/wp-content/uploads/2026/10/National_Dental_Commission_Act_2023.pdf#page=28) · [March 2026 commencement of section 58(6)](https://egazette.gov.in/WriteReadData/2026/271096.pdf#page=1) · [Provision-specific meaning of commencement](https://jsdc.org.in/wp-content/uploads/2026/10/National_Dental_Commission_Act_2023.pdf#page=1)

**Lean** · `a_licence_issued_between_the_dental_phases_can_meet_the_later_saving` compares the two phase dates for an example licence issued in May 2025 and expiring in May 2027. It assumes that the licence stays in force between those dates and otherwise falls within subsection (6).

## Electricity service regulations and saved State law

### SA05. The catalogue takes its effective date from the earlier engineers’ order

Haryana's 19 April 2019 engineers notification cites the earlier office order dated 7 May 1986 and refers to the effect of that office order. Its operative clause substitutes Regulation 9 with immediate effect. The pinned catalogue assigns the 2019 notification an effective date of 7 May 1986. The two passages provide different evidence for timing, so the earlier date in the metadata alone does not settle the substitution's scope. [Earlier office order in the introductory recital](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2019-04-19.Extra-Ordinary_1/pdf/#page=3) · [2019 substitution with immediate effect](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2019-04-19.Extra-Ordinary_1/pdf/#page=3) · [Pinned Gazette metadata](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/states/haryana/gazette/2019/04/19/haryana-extra-ordinary-1.md)

**Lean** · `haryana_engineers_metadata_uses_the_prior_order_day` compares the recorded metadata and office-order dates, orders the two publication-history events and records the operative wording.

### SA06. The 2019 engineers’ notice invokes a repealed power originally conferred on the Board

The Gazette names the Governor of Haryana and invokes section 79(c) of the Electricity (Supply) Act, 1948, expressly describing that Act as repealed. Section 79 gave the regulation power to the Board, including over service conditions under clause (c). The Electricity Act, 2003 repealed the 1948 Act. The difference in named actors and the repeal are relevant when identifying the power supporting a later amendment. [Historical regulation power of the Board](https://cercind.gov.in/ElectSupplyAct1948.pdf#page=88) · [2019 Gazette names the Governor and the repealed Act](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2019-04-19.Extra-Ordinary_1/pdf/#page=3) · [Repeal of the 1948 Act](https://thc.nic.in/Central%20Governmental%20Acts/Electricity%20Act%2C%202003.pdf#page=82)

**Lean** · `haryana_engineers_notice_names_a_repealed_power_of_a_different_actor` compares the stated actors and checks that the notice follows the repeal. The proof takes the statutory allocation and notice wording as inputs.

### SA07. The Haryana Electricity Reform Act has a separate saving

Electricity Act section 185(2)(a) preserves the specified earlier instruments where consistent with the new Act. Section 185(3) separately continues the scheduled State laws where consistent. The Schedule names the Haryana Electricity Reform Act, 1997, Haryana Act 10 of 1998. The saved State enactment and the repealed 1948 central Act have different statutory identities. The applicable State or successor power must be identified for a later instrument. [Saving for earlier consistent instruments](https://thc.nic.in/Central%20Governmental%20Acts/Electricity%20Act%2C%202003.pdf#page=82) · [Conditional continuation of scheduled laws](https://thc.nic.in/Central%20Governmental%20Acts/Electricity%20Act%2C%202003.pdf#page=83) · [Haryana Act in the Schedule](https://thc.nic.in/Central%20Governmental%20Acts/Electricity%20Act%2C%202003.pdf#page=84)

**Lean** · `the_scheduled_haryana_act_has_a_distinct_conditional_saving` checks the two Act identifiers and evaluates the modeled section 185(3) condition for a consistent and an inconsistent provision.

## Gazette identifiers and statutory references

### SA08. The 2009 rural employment amendment backdated the change of short title

Act 46 of 2009 substitutes the short title Mahatma Gandhi National Rural Employment Guarantee Act and deems the substitution effective from 2 October 2009. It received assent on 31 December 2009. The 2026 repeal notice uses the renamed title for Act 42 of 2005. The citation ledger locates section addresses in the earlier print of that same Act. [Name substitution and deemed date](https://www.tniuscbe.org/download/gg11/gg4/11gg81.pdf#page=33) · [Renamed Act in the 2026 repeal notice](https://egazette.gov.in/WriteReadData/2026/272414.pdf#page=2)

**Lean** · `the_rural_guarantee_amendment_backdates_the_change_to_the_short_title` compares the transcribed short titles and checks the ordering of the deemed date and assent date.

### SA09. The 2026 safety rules cite section 62 to identify earlier instruments in the supersession list

G.S.R. 345(E) makes the new central rules under sections 133 and 134 of the Occupational Safety, Health and Working Conditions Code, 2020. Its supersession list uses section 62 of the Building and Other Construction Workers Act, 1996 to identify the extent to which the 2017 register rules are superseded. The role of that citation is apparent from its position in the supersession list. [New rules under the 2020 Code](https://egazette.gov.in/WriteReadData/2026/272379.pdf#page=139) · [Former section 62 in the supersession list](https://egazette.gov.in/WriteReadData/2026/272379.pdf#page=139)

**Lean** · `the_may_2026_section62_reference_identifies_the_earlier_rules` compares the years of the two enactments and checks the role of the earlier address, using the printed list position as an input.

### SA10. Ten additional Tamil Nadu plan recitals print the short-title year as the Act-number year

Seven source Gazettes from 2017 to 2019 contain ten section 32(4) plan-variation recitals giving Tamil Nadu Act 35 of 1971. The short title is the Tamil Nadu Town and Country Planning Act, 1971, and its identifier is Tamil Nadu Act 35 of 1972. The September 2019 issue accounts for four of these recitals across two pages. The ledger records each citation occurrence. [Parent Act title and number](https://cag.gov.in/uploads/media/tntcp-act-20200726071405.pdf#page=1) · [March 2017 recital cites Act 35 of 1971](https://www.stationeryprinting.tn.gov.in/gazette/2017/11_VI_1.pdf#page=4) · [July 2018 recital cites Act 35 of 1971](https://www.stationeryprinting.tn.gov.in/gazette/2018/30_VI_1.pdf#page=6) · [January 2019 recital cites Act 35 of 1971](https://www.stationeryprinting.tn.gov.in/gazette/2019/3_VI_1.pdf#page=9) · [July 2019 recital cites Act 35 of 1971](https://www.stationeryprinting.tn.gov.in/gazette/2019/31_VI_1.pdf#page=2) · [August 2019 recital cites Act 35 of 1971](https://www.stationeryprinting.tn.gov.in/gazette/2019/35_VI_1.pdf#page=4) · [September 2019 recitals on PDF page four](https://www.stationeryprinting.tn.gov.in/gazette/2019/39_VI_1.pdf#page=4) · [September 2019 recitals on PDF page five](https://www.stationeryprinting.tn.gov.in/gazette/2019/39_VI_1.pdf#page=5) · [October 2019 recital cites Act 35 of 1971](https://www.stationeryprinting.tn.gov.in/gazette/2019/44_VI_1.pdf#page=3)

**Lean** · `the_ten_planning_recitals_use_the_short_title_year_in_the_act_number` checks the issue count, the sum of the transcribed occurrences and the repeated use of the short-title year in the Act number.

### SA11. The Water Act still points to the earlier corporate auditor qualification

Section 40(2) of the Water Act uses section 226 of the Companies Act, 1956 to identify eligible auditors. Section 141 of the Companies Act, 2013 contains the corresponding eligibility, qualifications and disqualifications provision. The 2019 repeal notice brought section 465 into force for repeal of the 1956 Act within its stated scope. Section 40(3) separately assigns appointment to the appropriate Government on the advice of the Comptroller and Auditor General. The construction of a reference to a re-enacted provision may affect how this qualification is applied. [Water Act qualification references the 1956 Act](https://cat.org.in/wp-content/uploads/2016/07/The-Water-Prevention-and-Control-of-Pollution-Act-1974-23.03.1974.pdf#page=22) · [Companies Act 2013 auditor qualification](https://indiacode.gov.in/server/api/core/bitstreams/95902c38-5947-4457-a431-5062e234cab0/content#page=100) · [2019 notification on repeal of the 1956 Act](https://egazette.gov.in/WriteReadData/2019/196365.pdf#page=1) · [General Clauses Act, section 8](https://www.indiacode.nic.in/bitstream/123456789/2328/1/A1897-10.pdf)

**Lean** · `the_water_act_auditor_reference_uses_the_earlier_companies_act_address` compares the printed and corresponding Act-year and section pairs. The proof takes the cited repeal notification as an input and leaves a particular appointment to the applicable law and facts.

## Reproduction and remaining coverage

Reconstruct the incoming queues using the [fiscal-authority review](FISCAL-AUTHORITY-AUDIT.md#reproduction-and-remaining-coverage). Download the PDFs in the source register and supply adjacent UTF-8 page text marked `--- PDF N ---`. The manual ledger links particular stored Gazette occurrences to the checked pages. [Source register](data/saved-authority-citations/sources.csv) · [Checked page wording](data/saved-authority-citations/source-checklist.csv)

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first.csv documents vulnerabilities/data/saved-authority-citations first-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later.csv documents vulnerabilities/data/saved-authority-later-citations later-review

python vulnerabilities/tools/rebuild_gazette_queue.py first \
  previous-first.csv remaining-first.csv first-review/authority-resolutions.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  previous-later.csv remaining-later.csv later-review/reviewed-occurrences.csv

lean -DwarningAsError=true vulnerabilities/lean/IndiaSavedAuthorities.lean
```

The first-recital queue has 16,183 of 19,334 citations checked and 3,151 open. The later-recital queue has 13,456 of 14,630 occurrences checked and 1,174 open. Those figures apply to the pinned queues and the identified editions. Each Lean theorem uses the stated facts and assumptions.

AI assisted with screening, research, drafting and formalization.
