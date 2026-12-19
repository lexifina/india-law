# Biological Diversity Act and administrative rollout

This pass records thirteen findings from the Biological Diversity (Amendment) Act, 2023, the 2024 and 2025 Rules, the 2025 benefit-sharing regulations, and State notices and procedures. The review date is 9 December 2026. Each [Lean theorem](lean/IndiaBiologicalDiversityRollout.lean) checks the dates, references or conditional example identified in the report. [Amendment Act](https://egazette.gov.in/WriteReadData/2023/247815.pdf) · [Act commencement](https://egazette.gov.in/WriteReadData/2024/251527.pdf) · [Benefit-sharing regulations](https://egazette.gov.in/WriteReadData/2025/262783.pdf#page=16)

## Publication and implementation dates

### 1. The rules commencement calculation uses two possible dates

The 2024 Rules are signed 22 October. The Gazette masthead and electronic Gazette identifier are dated 25 October. Rule 1(2) starts the rules on expiry of sixty days from their notification in the Official Gazette. The Authority’s February 2026 circular uses 22 October and states 21 December as the start for the declaration rule it addresses. Applying its sixty-day addition to 25 October yields 24 December. The signature, Gazette publication and commencement calculation are separate pieces of evidence. [Gazette masthead](https://egazette.gov.in/WriteReadData/2024/258244.pdf#page=1) · [Rule 1](https://egazette.gov.in/WriteReadData/2024/258244.pdf#page=50) · [Published copy of the Authority’s circular](https://lexradar.in/wp-content/uploads/2026/02/NBA-Circular-dated-4-Feb-2026-4-1.pdf#page=1)

**Lean.** `the_rules_dates_yield_two_sixty_day_calculations` calculates the December day using each October date and the circular’s arithmetic. It leaves legal counting conventions, the controlling publication date and the treatment of individual filings open.

### 2. The revised certificate rule precedes full portal operation

The replacement Rule 19 took effect on 1 November 2025. It requires the register, application and certificate for cultivated medicinal plants to run through the web portal. The minutes of the Authority’s 77th meeting record deployment and payment integration in January 2026 and full operation for those forms from 21 January. The replacement rule gives no express interim filing mechanism for that interval. The operational milestone concerns the national system and leaves the treatment of pre-existing records and any earlier individual cases open. [New Rule 19](https://egazette.gov.in/WriteReadData/2025/262974.pdf#page=4) · [Authority minutes](https://www.nbaindia.nic.in/sites/default/files/2026-05/authority77.pdf#page=18)

**Lean.** `the_online_certificate_rule_predates_full_portal_operation` uses a day after the rule started and before the Authority’s recorded milestone. It assumes the published rule and milestone and does not model individual service availability.

## State appointments and board composition

### 3. Punjab cited the amending Act for its board constitution power

Punjab’s 18 September 2026 notification, published on 30 October, reconstitutes its board and cites section 22(1) of the Biological Diversity (Amendment) Act, 2023. Section 22 of the amending Act changes the principal Act’s prior-intimation provisions in section 24. The board constitution power is section 22(1) of the principal Biological Diversity Act, 2002. The 2023 Act changes the composition clauses of that section through its own section 20. The purpose and membership of the notification identify the intended power despite the citation. [Punjab Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-10-30.92798/) · [Amendment sections 20–22](https://egazette.gov.in/WriteReadData/2023/247815.pdf#page=8)

**Lean.** `the_punjab_notification_names_the_amending_acts_section22` compares the two Act-and-section addresses and the section actually changed by amendment section 22. It leaves the legal effect of the appointment notice open.

### 4. A Punjab ex officio seat is assigned to a Union office

Item VIII of the same notice assigns an ex officio seat to the regional officer of the Union environment ministry or that officer’s representative. Principal Act section 22(4)(b), as amended, provides for up to seven ex officio members representing concerned State Government departments. The listed regional officer would represent a Union department if occupying the seat as named. The notice separately permits official and expert invitees at meetings. [Punjab membership list](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-10-30.92798/) · [Section 22(4)(b) substitution](https://egazette.gov.in/WriteReadData/2023/247815.pdf#page=8)

**Lean.** `the_punjab_regional_office_seat_can_represent_a_union_department` checks the government of the listed office against the class specified in the provision. It assumes the seat is filled by the named officeholder and leaves the status of meetings and decisions open.

### 5. Goa’s adjudicator appointment names a different appointing government

Goa’s 30 January 2025 notice, published on 6 February, appoints its Secretary for Environment and Climate Change as an adjudicating officer under section 55A(1). It is issued in the name of the Governor of Goa. The section gives the appointment power to the Central Government and allows an officer of Secretary rank from a State to hold the post. The state officer’s eligibility and the identity of the appointing authority are separate conditions. The Authority’s contact register also lists an officer appointed under section 55A(1) at the Union ministry. [Goa Gazette](https://goaprintingpress.gov.in/downloads/2425/2425-45-SII-OG-0.pdf#page=2) · [Section 55A(1)](https://egazette.gov.in/WriteReadData/2023/247815.pdf#page=13) · [Authority contact register](https://www.nbaindia.nic.in/index.php/contact-us?language_content_entity=en)

**Lean.** `the_goa_notice_uses_a_different_appointing_government` compares the government issuing the notice with the one named in the Act. It leaves any independent appointment or authority to act on the Centre’s behalf open.

## Adjudication, penalty and appeal

### 6. The penalty appeal rule points to the benefit-sharing appeal provision

Rule 24 cites section 52A for appeals against an adjudicating officer’s order. Section 52A addresses benefit-sharing determinations and orders of the Authority or a State Board. Section 55A(3)–(4) expressly covers adjudicating officers and gives sixty days from receipt. The ordinary tribunal limit for the section 52A route is thirty days from communication, with an extension of up to sixty more days for sufficient cause. The tribunal is the forum under both provisions. The different addresses identify different filing rules. [Rule 24](https://egazette.gov.in/WriteReadData/2024/258244.pdf#page=59) · [Section 55A(3)–(4)](https://egazette.gov.in/WriteReadData/2023/247815.pdf#page=14) · [Tribunal Act, section 16](https://megbiodiversity.nic.in/sites/default/files/national-green-tribunal-act.pdf#page=7)

**Lean.** `a_penalty_appeal_can_fall_between_the_two_ordinary_windows` compares the referenced ordinary periods and uses an appeal filed on day 45. It assumes communication and receipt occur on the same day and checks the ordinary periods before any extension.

### 7. The later inquiry date expressly goes only to the presenting officer

Rule 23(4) requires an initial notice to the respondent. If the allegations are contested, Rule 23(7) then requires a date for inquiry and expressly directs communication of it to the presenting officer. Sub-rules (8) and (9) provide for evidence from the respondent at that later hearing and allow an inquiry in their absence if sufficient cause is absent. Section 55A(2) requires an opportunity to be heard. The date may be communicated to the respondent during the first appearance or by another direction. The express requirement for communicating the later date omits that recipient. [Rule 23, initial notice](https://egazette.gov.in/WriteReadData/2024/258244.pdf#page=58) · [Later hearing](https://egazette.gov.in/WriteReadData/2024/258244.pdf#page=59) · [Section 55A(2)](https://egazette.gov.in/WriteReadData/2023/247815.pdf#page=14)

**Lean.** `the_required_communication_can_omit_the_respondent_at_the_inquiry_stage` checks the recipient expressly named for the later date. It assumes the officer follows the printed communication step, and leaves actual notice and procedural fairness open.

### 8. The penalty calculation points to hearing and compensation clauses

Rule 25(1)(c) compares damage with a penalty amount supposedly supplied by sub-rule (2). Sub-rule (2) supplies an opportunity to be heard. Rule 25(1)(d) describes an additional penalty on top of a penalty under sub-rule (2) or (3). Sub-rule (3) describes the relationship to relief or compensation. The ordinary monetary bounds are in Rule 25(1)(b) and section 55 of the Act. Those provisions supply the relevant amount range even though the internal links fail to do so. [Rule 25](https://egazette.gov.in/WriteReadData/2024/258244.pdf#page=60) · [Section 55](https://egazette.gov.in/WriteReadData/2023/247815.pdf#page=13)

**Lean.** `the_penalty_rule_points_to_subrules_that_do_not_supply_the_base_amount` checks each cited sub-rule’s role against the location of the ordinary amount. It assumes the published clause division and leaves the calculation in a particular order open.

### 9. A section 7 penalty matches both Fund instructions on a literal reading

Rule 26 sends all penalties realised under the rules to the National Biodiversity Fund. Its second limb sends all section 7 penalties to the concerned State Board or Union territory Council fund. A realised section 7 penalty falls within both descriptions. The specific destination can be read as an exception to the first limb. The text gives no express exception or transfer step. [Rule 26](https://egazette.gov.in/WriteReadData/2024/258244.pdf#page=60) · [Section 55 penalty scope](https://egazette.gov.in/WriteReadData/2023/247815.pdf#page=13)

**Lean.** `a_section7_penalty_matches_both_fund_instructions` fixes both facts, a penalty under section 7 and collection under the rules, and checks both literal categories. It assumes no implied exception in the model and leaves the actual accounting route open.

### 10. The 2023 amendment adds directions to the disapplied High Court appeal

Amendment section 36 adds directions to the language in section 52. The February 2024 corrigendum corrects the original amendment instruction by removing its reference to subsection (1). Section 52 itself contains the 2010 proviso disapplying the High Court route from tribunal commencement, with savings for then-pending appeals. Section 52A is the ordinary tribunal route and still expressly names determinations and orders. A direction can be treated as an order by its legal effect. The textual expansion nevertheless appears in the route disapplied for new cases. [Amendment section 36](https://egazette.gov.in/WriteReadData/2023/247815.pdf#page=13) · [February corrigendum](https://egazette.gov.in/WriteReadData/2024/252481.pdf#page=1) · [Tribunal Act amendments to sections 52 and 52A](https://megbiodiversity.nic.in/sites/default/files/national-green-tribunal-act.pdf#page=18) · [Authority FAQ on the transition](https://www.nbaindia.nic.in/about-us/faqs)

**Lean.** `the_direction_amendment_updates_a_disapplied_appeal_section` checks which clause now expressly mentions directions and whether that route applies to new cases after the tribunal’s commencement. It leaves classification of a particular direction and the power to review it open.

### 11. The general appeal text leaves out an issuer named in the rejection procedure

The 2025 Regulations distinguish a State Board and a Union territory Council. Form D is a rejection format for both, and regulation 5(3) provides an appeal against rejection. Regulation 5(6) names the Authority and State Board for appeals from determinations and orders, mirroring the list in section 52A. A Council has a distinct label in the rules and appears on the rejection form. For a Council determination outside that particular rejection route, treatment as an act of the Authority under delegation is a possible way to reconcile the texts. [Regulation 5](https://egazette.gov.in/WriteReadData/2025/262783.pdf#page=18) · [Form D](https://egazette.gov.in/WriteReadData/2025/262783.pdf#page=26) · [Section 52A text as inserted](https://megbiodiversity.nic.in/sites/default/files/national-green-tribunal-act.pdf#page=18)

**Lean.** `the_rejection_form_names_a_council_outside_the_literal_appeal_list` compares the named issuers in the rejection form with the general appeal list. It assumes the literal labels and leaves attribution of a Council decision under delegated authority open.

## Forms and retained statutory references

### 12. The published Punjab and national filing forms have different identifiers

Section 24(1), as amended, gives the State Government the power to prescribe the prior-intimation form. Punjab’s published 2016 Rules specify Form I for this filing. Regulation 5(1) of the 2025 national benefit-sharing regulations gives Form B for the same category of filing to a Board or Council. The Authority’s State Rules register still lists the Punjab rules. The forms may be reconciled through a later state instrument or a recognised common filing process. The two published requirements identify different forms. [Amended section 24](https://egazette.gov.in/WriteReadData/2023/247815.pdf#page=8) · [Punjab Rule 6](https://punjab.gov.in/wp-content/uploads/2023/04/Punjab-Biological-Diversity-Rules-2016.pdf#page=6) · [Regulation 5(1)](https://egazette.gov.in/WriteReadData/2025/262783.pdf#page=17) · [Authority’s State Rules register](https://www.nbaindia.nic.in/acts-and-rules/state-biodiversity-rules?page=1)

**Lean.** `two_published_rules_prescribe_different_labels_for_the_state_filing` checks the two published form identifiers for the overlapping filing case. It leaves their reconciliation and acceptance in a particular proceeding open.

### 13. The procedural deeming provisions still cite the earlier criminal codes

Section 50(7) names sections 193, 196 and 228 of the Indian Penal Code and section 195 and Chapter XXVI of the Code of Criminal Procedure, 1973. Section 51 uses IPC section 21 for its public-servant deeming rule. The corresponding new criminal codes commenced on 1 July 2024, subject to the exclusions in their notices. The current published consolidation still prints the earlier addresses. Construction of those references depends on the replacement and savings provisions. [Printed sections 50 and 51](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_16_18_000010_200318_1517807327125&filename=a2003-18.pdf&type=actfile#page=21) · [Substantive code commencement](https://egazette.gov.in/WriteReadData/2024/252353.pdf#page=2) · [Procedure code commencement](https://egazette.gov.in/WriteReadData/2024/252354.pdf#page=2)

**Lean.** `the_printed_code_references_remain_after_the_replacement_date` checks the earlier Code references in the model and the order of the replacement and review dates. It leaves construction of each reference and transitional cases open.

## Coverage and reproduction

The [numbered index](data/biological-diversity-rollout/numbered-index.csv) covers the 43 sections of the 2023 amendment, 26 central rules, three numbered 2025 amending entries and 14 benefit-sharing regulations. The [form index](data/biological-diversity-rollout/form-index.csv) locates 25 published forms across the original Rules, the 2025 replacement schedules and the benefit-sharing regulations. The [administrative address screen](data/biological-diversity-rollout/administrative-references.csv) records occurrences by page. The [corpus coverage](data/biological-diversity-rollout/corpus-coverage.csv) searches 69,900 pinned texts and the [matches](data/biological-diversity-rollout/corpus-mentions.csv) identify 181 documents naming the law, Authority or State Boards.

The [manifest](data/biological-diversity-rollout/sources.csv) records 19 published PDFs, selected page ranges, source URLs and SHA-256 hashes. The [page register](data/biological-diversity-rollout/pdf-coverage.csv) shows extraction coverage. Both corrigenda, the commencement order, the 2025 parliamentary laying record and the cited State gazettes were checked. The audit used the published Gazette records, Authority minutes and regulator-hosted or archived copies where applicable.

Use India Law revision `758a0a03fcbecc8579e061fd4681f2662a2c9506` and save the source PDFs under their manifest names. Run from the vulnerabilities directory.

```sh
swift tools/extract_paginated_pdf_text.swift "$documents"/*.pdf
python3 tools/scan_biological_diversity_rollout.py "$india_corpus" "$documents" \
  data/biological-diversity-rollout/sources.csv "$replay_output"
```

Use Lean 4.35.0 and Global Law revision `f2c98dd20ed447881b3e22f94c51c840faf89025`. From Global Law’s `lean-proofs` directory, run `lake env lean -DwarningAsError=true` with the path to `IndiaBiologicalDiversityRollout.lean`.
