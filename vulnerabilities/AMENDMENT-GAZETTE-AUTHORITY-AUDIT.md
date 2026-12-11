# Gazette amendments and enabling provisions

This pass traces 532 first-recital citations and 319 later occurrences to Act and Gazette pages. The cases distinguish the printed defects from edition changes and statutory controls. The underlying corpus is India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. The selected source review runs through 11 December 2026 local time. [First-recital ledger](data/amendment-gazette-authorities/authority-resolutions.csv) · [Later-recital totals](data/amendment-later-gazette-authorities/review-totals.csv) · [Lean proofs](lean/IndiaAmendmentGazetteAuthorities.lean)

## State notices and enactments

### AD01. Five Karnataka recitals give 1980 as the Civil Services Act's enactment year

The Karnataka State Civil Services Act, 1978 was published as Karnataka Act 14 of 1990. The reviewed March and May 2023 issues and the January and February 2024 issues identify it as Act 14 of 1980 in five section 8 recitals. The February issue repeats the number in the references to the draft and the final rules. The short title and rulemaking address allow the cited parent Act to be identified. [Act number and title](https://indiacode.gov.in/server/api/core/bitstreams/84352cff-3fc7-4af6-ab3d-be219b9d713a/content#page=3) · [March 2023 notice](https://archive.org/download/in.gazette.karnataka_d.2023-03-21.5455/5455.pdf#page=6) · [May 2023 notice](https://archive.org/download/in.gazette.karnataka_d.2023-05-12.5594/5594.pdf#page=2) · [January 2024 notice](https://archive.org/download/in.gazette.karnataka_d.2024-01-12.6721/6721.pdf#page=311) · [Two February 2024 recitals](https://archive.org/download/in.gazette.karnataka_d.2024-02-02.6815/6815.pdf#page=323)

**Lean** · `five_karnataka_recitals_give_a_different_enactment_year` counts the five modeled citations and checks that the enacted year is absent from them. The Gazette pages supply the transcriptions and the Act supplies the comparison year.

### AD02. The Karnataka co-operative service recital gives the final rules the draft date

The January Gazette publishes the draft Karnataka Co-operative Service rule amendment. The final notification has a 2 February 2024 header. Its recitals say that the draft Gazette was available on 12 January 2024 and describe the final rules as dated 12 January 2024. The text thereby assigns two dates to the final instrument. The recitals also describe a fifteen-day comment period. [Draft in the January Gazette](https://archive.org/download/in.gazette.karnataka_d.2024-01-12.6721/6721.pdf#page=311) · [Final notification and dated recitals](https://archive.org/download/in.gazette.karnataka_d.2024-02-02.6815/6815.pdf#page=323)

**Lean** · `cooperative_rules_recital_and_header_give_different_final_dates` compares the date given for the final rules in the recital with the draft availability date and the final notification header. It assumes the two dates describe the roles indicated in the quoted clauses.

### AD03. A Telangana adaptation order straddles the two-year anniversary

Section 101 of the Andhra Pradesh Reorganisation Act authorizes adaptations by order before the expiration of two years from the appointed day. The Union appointed 2 June 2014. G.O.Ms. No. 58 adapting agricultural-service rules is dated 1 June 2016, appears in the 3 June 2016 Gazette, and deems the rules effective from 2 June 2014. Those three dates matter when assessing the time limit and the order's retrospective operation. [Two-year adaptation provision](https://indiacode.gov.in/server/api/core/bitstreams/b810e413-8a17-42f1-bfb9-0dcdb0c64d80/content#page=30) · [Union appointed-day notification](https://mha.gov.in/files/notice_document/NotiAPReOrgAct_150414_1.pdf#page=1) · [Date of order and Gazette masthead](https://archive.org/download/in.gazette.telangana.2016-06-03.1496826078749/1496826078749.pdf#page=1) · [Deemed date in the order](https://archive.org/download/in.gazette.telangana.2016-06-03.1496826078749/1496826078749.pdf#page=2)

**Lean** · `agricultural_adaptation_order_and_publication_straddle_the_anniversary` computes the second anniversary from the appointed date and compares the dates of signature, publication and deemed commencement. The theorem leaves the legal significance of publication to the applicable law.

### AD04. Goa's ecological exception prints “if” in the phrase identifying protected land

The original 2024 Gazette text introducing section 39A(1) gives a thirty-day public comment period and states that the change of zone shall not be “in respect if” any prescribed eco-sensitive land. The printed word disrupts the phrase identifying the land to which the exception applies. The surrounding words still identify the subject of the exception. [Printed proviso](https://goaprintingpress.gov.in/downloads/2324/2324-47-SI-EOG-1.pdf#page=2)

**Lean** · `goa_zone_proviso_prints_a_different_word_in_the_exception` compares the word in the Gazette image with the ordinary preposition in that phrase and checks the transcribed comment period. It takes the statutory language as printed.

### AD05. Goa backdates the omission of section 16B separately from the insertion of section 39A

Goa Act 3 of 2024 comes into force at once except for section 2, which is deemed effective from 3 October 2018. Section 2 omits principal Act section 16B. The new change-of-zone provision in section 39A comes from amending section 3. The amendment assigns different temporal treatment to the two provisions. [Backdated omission and separate insertion](https://goaprintingpress.gov.in/downloads/2324/2324-47-SI-EOG-1.pdf#page=1)

**Lean** · `goa_change_of_zone_insertion_is_outside_the_backdated_amendment_clause` checks that the deemed day predates publication and that the amending section inserting section 39A lies outside the expressly backdated set. It uses the commencement and insertion language as printed.

### AD06. Goa's final change-of-zone notice uses the sub-rule after the comment stage

The June 2024 amendment to Rule 4 assigns the initial publication and thirty-day public suggestion period to sub-rule (2). The Board considers suggestions and the proposal then goes to the Government. After Government approval, sub-rule (5) authorizes the Chief Town Planner to alter or modify the plan. An 8 October 2026 Gazette notice cites principal Act section 39A and Rule 4(5). [Public-comment step](https://archive.org/download/in.goa.egaz.2425-10.SI/2425-10-SI-OG-0.pdf#page=7) · [Decision and alteration steps](https://archive.org/download/in.goa.egaz.2425-10.SI/2425-10-SI-OG-0.pdf#page=8) · [October 2026 final notice](https://archive.org/download/in.goa.egaz.2627-28.SII/2627-28-SII-OG.pdf#page=35)

**Lean** · `goa_october_notice_names_the_final_alteration_subrule` checks the modeled order of the proposal, Government decision and final alteration and matches the actual notice citation to that final step. The cited notice and rules supply the locators.

### AD07. Haryana backdates its enacted planning amendment and saves ordinance actions

Haryana Ordinance 5 of 2025 was published on 13 November 2025. Haryana Act 15 of 2026 received assent on 15 January 2026 and was published on 2 March 2026. The Act deems commencement on 13 November 2025, repeals the Ordinance and deems actions under it to have been taken under the Act. [Ordinance publication](https://prsindia.org/files/bills_acts/bills_states/haryana/2025/Ord5of2025HR.pdf#page=1) · [Act and deemed commencement](https://prsindia.org/files/bills_acts/acts_states/haryana/1963/1963HR41.pdf#page=36) · [Ordinance savings](https://prsindia.org/files/bills_acts/acts_states/haryana/1963/1963HR41.pdf#page=36)

**Lean** · `haryana_planning_act_deems_the_ordinance_date_and_saves_its_actions` compares the Ordinance date, deemed date, assent and publication date and checks the encoded savings statement. The Act's transition clauses supply that last premise.

### AD08. Haryana's industrial self-certification proviso uses the final plan address

The new proviso to section 8(1) concerns industrial purposes in a conforming zone of a plan published under section 5(7), with specified online information and payment requirements. Section 5(4) governs publication of the plan for objections. The new proviso to section 8(2) dispenses with a further Director inquiry where permission for a conforming zone is granted through self-certification. [Industrial self-certification provisions](https://prsindia.org/files/bills_acts/acts_states/haryana/1963/1963HR41.pdf#page=36) · [Draft and final plan provisions](https://indiacode.gov.in/server/api/core/bitstreams/91c129d7-9ed0-465a-b40b-5606651ce8c3/content#page=7)

**Lean** · `haryana_self_certification_points_to_the_published_final_plan` compares the referenced subsection with the draft and final publication provisions and preserves the stated industrial-purpose qualification. It assumes the roles of the subsections as read from the Act.

## Finance Act corrections

### AD09. The Finance Act corrigenda correct the title in the IFSC definition

The definition of International Financial Services Centre in the 28 March 2021 Gazette cites the Special Economic Zone Act, 2005. The 6 April corrigenda direct that the singular title word be read in the plural. This is a correction of the title used to identify the Act containing the definition. [Original cross-reference](https://egazette.gov.in/WriteReadData/2021/226208.pdf#page=34) · [April 6 corrigenda](https://thc.nic.in/Central%20Governmental%20Acts/Finance%20Act%2C2021.pdf#page=194)

**Lean** · `finance_ifsc_definition_corrigendum_changes_the_title_word` compares the original and corrected title words. The original Gazette and corrigenda supply the readings.

### AD10. The Finance Act corrigenda correct the director's time qualification

In the Life Insurance Corporation amendment, the original Gazette describes the Chief Executive Officer and Managing Director as a “who-time” director. The 6 April corrigenda supply “whole-time” for that role. The corrected word identifies the nature of the appointment. [Original director qualification](https://egazette.gov.in/WriteReadData/2021/226208.pdf#page=69) · [April 6 corrigenda](https://thc.nic.in/Central%20Governmental%20Acts/Finance%20Act%2C2021.pdf#page=194)

**Lean** · `finance_director_corrigendum_changes_the_time_qualification` verifies the difference between the printed and corrected role words. The two Gazette issues supply those words.

### AD11. The Finance Act corrigenda repair the commencement notification formula

Section 151 starts the Part amending the Economic Offences (Inapplicability of Limitation) Act. The original Gazette has “be notification” in the provision for a commencement date appointed by the Central Government. The corrigenda supply “by notification”. The change concerns how the commencement date is to be appointed. [Original commencement formula](https://egazette.gov.in/WriteReadData/2021/226208.pdf#page=102) · [April 6 corrigenda](https://thc.nic.in/Central%20Governmental%20Acts/Finance%20Act%2C2021.pdf#page=194)

**Lean** · `finance_commencement_corrigendum_repairs_the_notice_formula` compares the printed and corrected words for the recorded section. The theorem assumes the two source readings.

### AD12. A second Finance Act corrigendum identifies the auditor's report

The original Life Insurance Corporation audit paragraph refers to qualifications, observations or comments in “there port” of the auditor. A separate Gazette correction of 15 April changes that phrase to “the report”. The corrected reference is to the auditor's document. [Original auditor paragraph](https://egazette.gov.in/WriteReadData/2021/226208.pdf#page=94) · [April 15 corrigendum](https://thc.nic.in/Central%20Governmental%20Acts/Finance%20Act%2C2021.pdf#page=195)

**Lean** · `finance_audit_report_wording_changes_in_the_second_gazette` checks the two phrases and orders the separate April correction dates. Its inputs are the headline dates and the text identified in the corrigendum.

## Proceedings and local government transitions

### AD13. Odisha's confiscation chapter provides appeal and restoration routes

Section 15 provides for an order of confiscation. Section 17 permits an appeal to the High Court. Section 19 requires return of the money or property where the High Court modifies or annuls the order in appeal or the Special Court acquits the affected person. It also specifies a payment route where return of the property is impossible. [Confiscation provision](https://indiacode.gov.in/server/api/core/bitstreams/db9b09f3-055b-4364-9d69-a473f823de2c/content#page=6) · [Appeal provision](https://indiacode.gov.in/server/api/core/bitstreams/db9b09f3-055b-4364-9d69-a473f823de2c/content#page=7) · [Return and price provisions](https://indiacode.gov.in/server/api/core/bitstreams/db9b09f3-055b-4364-9d69-a473f823de2c/content#page=8)

**Lean** · `odisha_confiscation_chapter_has_a_distinct_return_provision` checks the three section addresses and takes the statutory effect of acquittal as an input. Its premises are the order, appeal and return provisions.

### AD14. Tamil Nadu's municipal repeal preserves qualifying earlier instruments

Section 200 lists the former Chennai, district municipalities, Madurai and Coimbatore Acts among the repeals. Section 200(3)(c) continues earlier rules, notifications and other listed instruments to the extent they are consistent with the new Act and until they are superseded, modified or reissued under it. A historical reference to a repealed city Act and the continued operation of a particular instrument therefore require separate checks. [Beginning of the repeal list](https://www.tnurbantree.tn.gov.in/wp-content/uploads/2023/07/Act-2023.pdf#page=137) · [Further municipal Acts in the repeal list](https://www.tnurbantree.tn.gov.in/wp-content/uploads/2023/07/Act-2023.pdf#page=138) · [Savings for existing instruments](https://www.tnurbantree.tn.gov.in/wp-content/uploads/2023/07/Act-2023.pdf#page=139)

**Lean** · `tamil_municipal_repeal_and_instrument_savings_have_separate_conditions` checks selected years in the repeal list and tests the modeled consistency and supersession conditions. It assumes the instrument belongs to the class covered by the savings clause.

### AD15. Tamil Nadu uses distinct provisions for proposed, declared and altered market areas

Section 3 of the marketing Act addresses a proposed regulated area. Section 4 concerns the final declaration after the earlier period and consideration of objections. Section 6(2) deals with the area of a market already established by the market committee. Section 9 supplies a separate power to alter the notified area. The order and subject of the Gazette matter when comparing these locators. [Proposed and final area provisions](https://indiacode.gov.in/server/api/core/bitstreams/b240bdd2-432f-4537-b8a2-50c6f236282e/content#page=5) · [Declaration of the established market area](https://indiacode.gov.in/server/api/core/bitstreams/b240bdd2-432f-4537-b8a2-50c6f236282e/content#page=6) · [Alteration provision](https://indiacode.gov.in/server/api/core/bitstreams/b240bdd2-432f-4537-b8a2-50c6f236282e/content#page=9)

**Lean** · `tamil_marketing_act_separates_proposal_declaration_and_alteration` checks the four section numbers. The Act supplies the roles assigned to them.

### AD16. Telangana's current municipal Act repeals two earlier Acts with savings

Section 299 of the 2019 Telangana Municipalities Act repeals the Telangana Municipalities Act, 1965 and the Telangana Municipal Corporations Act, 1994. It is followed by conditions for application of the General Clauses Act and continuity for earlier appointments, notices, rules and other listed actions. [Act repeal and savings](https://indiacode.gov.in/server/api/core/bitstreams/0981f9f8-6e27-437b-80fb-fff2017f60c1/content#page=218)

**Lean** · `telangana_municipal_replacement_names_both_repealed_acts_and_savings` checks the repeal location and the listed predecessor years and uses the encoded presence of savings. The effect of those savings depends on the applicable instrument.

### AD17. Odisha saves description errors where the person or property remains identifiable

Section 20 of the Odisha Special Courts Act saves notices, declarations and orders from invalidity on account of a description error if the person or property is identifiable from the description. The saving depends on that condition. [Savings clause for description errors](https://indiacode.gov.in/server/api/core/bitstreams/db9b09f3-055b-4364-9d69-a473f823de2c/content#page=8)

**Lean** · `odisha_description_saving_depends_on_identifiability` checks the modeled application of the saving for the identifiable and unidentifiable cases. It takes the identity of the person or property as an input supplied by the source and case facts.

## Reproduction and remaining coverage

Reconstruct the incoming queues as described in the [preceding review](PENDING-GAZETTE-COHORTS-AUDIT.md#reproduction-and-remaining-coverage). Download the identified PDF versions and provide page text marked `--- PDF N ---`. The appointed-day notice and the place-of-sitting provision in the Chhattisgarh civil courts copy use visual transcriptions. The selected Haryana statutory pages use OCR. [PDF register](data/amendment-gazette-authorities/sources.csv)

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first.csv documents vulnerabilities/data/amendment-gazette-authorities first-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later.csv documents vulnerabilities/data/amendment-later-gazette-authorities later-review

python vulnerabilities/tools/rebuild_gazette_queue.py first \
  previous-first.csv remaining-first.csv first-review/authority-resolutions.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  previous-later.csv remaining-later.csv later-review/reviewed-occurrences.csv

lean -DwarningAsError=true vulnerabilities/lean/IndiaAmendmentGazetteAuthorities.lean
```

The Odisha notices that cite section 4(5) of the Odisha Municipal Act remain queued for an enacted edition containing that subsection. The earlier consolidation ends section 4 at subsection (4). The official Aska notice also invokes subsection (5) for an inclusion of contiguous villages. [Earlier municipal compilation](https://indiacode.gov.in/server/api/core/bitstreams/477ce538-2c18-469b-ab8d-280a125a71b4/content#page=8) · [Aska notification](https://urban.odisha.gov.in/sites/default/files/2026-01/31611-Aska%20NAC%20Final%20Notification%20on%20Area%20Inclusion.pdf#page=1)

The two queues have checked 14,941 of 19,334 first-recital citations and 12,624 of 14,630 additional occurrences. The open counts are 4,393 and 2,006 respectively. These totals measure the selected Gazette citations against the evidenced statutory editions. The formal models use the transcribed facts and assumptions in the case notes.

AI assisted with screening, source review, drafting and formalization.
