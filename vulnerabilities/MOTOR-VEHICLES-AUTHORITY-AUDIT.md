# Motor Vehicles Act authority audit

This pass records 20 findings and checks through 10 December 2026. It resolves 438 previously unindexed citations to the Motor Vehicles Act, 1988 across 47 sections and 77 section, subsection and clause combinations. The corpus contributes 215 central, 203 state and 20 Union territory Gazette records. The replay preserves nested clause addresses and also picks up two citations whose extracted text has no space between the section number and “of”. [Resolution ledger](data/motor-vehicles-authority/authority-resolutions.csv) · [Address register](data/motor-vehicles-authority/parent-addresses.csv) · [Lean proofs](lean/IndiaMotorVehiclesAuthority.lean)

The Act, commencement notices and selected original PDFs provide the evidence for the cases below. A match to the locator register establishes a statutory address in the reviewed text. Authority and effect depend on the particular instrument, date and facts. The earlier accident-compensation and end-of-life vehicle reports cover distinct provisions. [Source manifest](data/motor-vehicles-authority/sources.csv) · [Accident compensation audit](MOTOR-ACCIDENT-COMPENSATION-AUDIT.md) · [End-of-life audit](END-OF-LIFE-VEHICLES-AUDIT.md)

## Act identifiers and State transport powers

### MV01. The international classification notice gives the wrong Act year

S.O. 2159(E), dated 28 May 2021, cites section 41(4) and identifies the parent as the Motor Vehicles Act, 1988. Its English recital prints “59 of 1989.” The Act is No. 59 of 1988. The same Act gives the Central Government a role in specifying vehicle types for registration. [Gazette recital](https://egazette.gov.in/WriteReadData/2021/227363.pdf#page=3) · [Principal Act](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=1)

**Lean** · `the_international_classification_notice_misstates_the_act_year` assumes the two transcribed identifiers. It compares the matching Act number and different year.

### MV02. The Delhi auto and taxi fare notice gives the wrong Act number

Delhi's 9 January 2023 English fare direction cites section 67(1) and calls the parent Act “15 of 1988.” It also labels section 2(41) as a subsection. That locator is a definition clause identifying the Administrator as the State Government for a Union territory. [Delhi Gazette](https://egazette.gov.in/WriteReadData/2023/241867.pdf#page=2) · [Section 2(41)](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=13)

**Lean** · `the_delhi_fare_notice_misstates_the_act_number` checks the printed Act identifier against the principal number. The locator-type observation comes from the source review.

### MV03. Haryana's November 2019 fare direction cites a replaced clause

The 30 May 2019 and 4 November 2019 Haryana notices both cite section 67(1)(i). Section 31 of the 2019 amendment replaces subsection (1). S.O. 3110(E) commences that change on 1 September 2019. The replacement uses factors (a) to (d) and retains the general power to issue directions on economically competitive fares. The November notice therefore gives an address from the previous wording. [May Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2019-05-30.Extra-Ordinary_22-22-2019-3TI/pdf/#page=2) · [November Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2019-11-04.Extra-Ordinary_22-76-2003-2T-I-/pdf/#page=2) · [Amendment](https://morth.gov.in/sites/default/files/notifications_document/Motor%20Vehicle%20Amendment%20Act%2C%202019-%20English.pdf#page=12) · [Commencement](https://cgtransport.gov.in/GadgetPDF_File/28082019_S.O.%203110%28E%29%20dated%2028%20august%202019%20regarding%20implementation%20of%20certain%20sections%20of%20Motor%20Vehicles%20%28Amendment%29%20Act%2C%202019.pdf#page=3)

**Lean** · `the_november_haryana_fare_notice_reuses_a_superseded_address` assumes the Gazette dates and replacement factors. It checks that the notices fall on opposite sides of commencement and that the new factor list lacks (i).

### MV04. The Telangana airport fare direction cites a child clause absent from section 67(1)(d)

The 9 December 2022 instrument prints section 67(1)(d)(i) in its heading and spells out the same locator in its recital. Factor (d) concerns competition and is followed directly by the operative direction power. It contains no child (i). The general fare-direction wording remains available for legal interpretation. [Telangana Gazette](https://archive.org/download/in.gazette.telangana.2022-12-09.1675159991173/1675159991173.pdf#page=1) · [Section 67](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=49)

**Lean** · `the_telangana_fare_notice_names_a_child_address_absent_from_factor_d` checks the existence of factor (d) and the absence of the printed child locator. It assumes the published heading and subsection structure.

### MV05. A timetable direction and a transport scheme use separate statutory powers

Punjab's September 2025 timetable directions cite section 67(1) and address the Regional Transport Authorities. Kerala's February 2026 integration scheme cites section 67(3), which permits the State Government to modify permits or make transport schemes and issue licences under them. These are separate paths in the same section. [Punjab direction](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2025-09-26.88015/pdf/#page=1) · [Kerala scheme](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-02-23.extraordinary-46830/pdf/#page=2) · [Section 67](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=49)

**Lean** · `the_punjab_timetable_and_kerala_scheme_use_different_subsections` compares the two cited subsection numbers. It assumes the roles described in their operative wording.

## Restrictions, penalties and compounding

### MV06. The Delhi highway order uses the old statutory fine figure

The June 2025 Delhi order attributes a ₹2,000 fine for breach of its restrictions to section 194(1). It separately sets ₹2,000 as the sum specified for compounding under section 200. The 2019 amendment had replaced the section 194(1) base fine with ₹20,000 from 1 September 2019. It also separately revised the per-tonne amount for excess load. Section 194(1) expressly covers section 115. The discrepancy concerns the notice's statement of the statutory fine. The stated composition sum has a separate statutory route. [Delhi Gazette](https://egazette.gov.in/WriteReadData/2025/263631.pdf#page=3) · [2019 amendment](https://morth.gov.in/sites/default/files/notifications_document/Motor%20Vehicle%20Amendment%20Act%2C%202019-%20English.pdf#page=37) · [Amended section 194](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=106)

**Lean** · `the_delhi_highway_notice_uses_the_pre_amendment_base_fine` assumes the four transcribed amounts. It verifies the match with the old base fine, the discrepancy with the amended base, and the separate value printed for composition. It makes no decision about liability for a particular vehicle or whether earlier instruments remain available.

### MV07. The 2026 compounding list drops section 194

The version of section 200(1) substituted by the Jan Vishwas Act, 2023 expressly includes section 194. The 2026 substitution, operative from 15 August, drops section 194 and keeps a separate entry for second or subsequent offences under section 194E. The June 2025 Delhi order uses section 200 to compound an offence under section 194(1). Any application of that order after the change needs to account for the narrower statutory list and any relevant savings. [2023 list](https://egazette.gov.in/WriteReadData/2023/248047.pdf#page=49) · [2026 substitution](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=79) · [August commencement](https://morth.gov.in/backend/documents/uploaded/S%20O%204100%20dated%2024072026.pdf#page=2) · [Delhi order](https://egazette.gov.in/WriteReadData/2025/263631.pdf#page=3)

**Lean** · `the_august_compounding_list_omits_the_delhi_highway_provision` checks that the former list includes section 194, the current list excludes it, and a 194E entry survives. It compares the labels and leaves temporal savings and repeat-offence facts to the source review.

### MV08. A route in Delhi's highway order expressly reaches an endpoint in Haryana

The Delhi Lieutenant Governor's notice lists NH-248 BB to its junction with NH 48 at Kherki Daula, which the table places in Haryana. The same notice relies on the section 2(41) definition for a Union territory. The description crosses the stated jurisdictional line, so a reader must determine the territorial effect from the operative authority for each part of the route. [Delhi Gazette, route table](https://egazette.gov.in/WriteReadData/2025/263631.pdf#page=2) · [Section 2(41)](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=13)

**Lean** · `the_delhi_highway_table_names_a_terminal_point_in_haryana` checks that the jurisdiction named for the endpoint differs from the issuing jurisdiction. It assumes the locations in the Gazette and makes no finding about enforcement in Haryana.

### MV09. The annual revision provision adds penalties but retains an “existing fines” base

The 2026 amendment changes section 199B to cover fines and penalties. The amended text still limits annual increases by reference to the value of “existing fines.” Section 210A's separate State multiplier language was expressly changed to refer to each fine or penalty. Section 199B uses a central notification route. [Section 199B](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=110) · [Section 210A](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=115) · [Amendment instructions](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=78)

**Lean** · `the_annual_revision_mentions_penalties_but_keeps_the_existing_fines_base` uses the transcribed scope and base labels. It checks the difference and the separate wording in section 210A. It supplies no amount for any future penalty change.

### MV10. Section 177 gives a first-contravention warning in its general fallback

The August 2026 version of section 177 applies where a contravention has no specific fine or penalty. It provides a warning for the first contravention and a monetary penalty range for later contraventions. Section 210C(ba) separately gives the Centre rulemaking power over how warnings are recorded. [Section 177](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=100) · [Warning rulemaking provision](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=115)

**Lean** · `the_general_traffic_penalty_uses_a_warning_only_in_its_first_fallback_case` assumes the two facts about a specific sanction and a first contravention. It checks the warning branch, the repeat branch and the example outside the fallback.

### MV11. Goa sign notices and Uttar Pradesh route notices use nested clauses

The Goa Gazette prints section 116(1)(a) for traffic signs. Uttar Pradesh route notices in the pinned corpus cite section 68(3)(ca), which concerns the Government's formulation of stage-carriage routes. Their outer subsections alone miss the specific addresses. [Goa Gazette](https://goaprintingpress.gov.in/downloads/1819/1819-37-SIII-OG-37.pdf#page=2) · [Uttar Pradesh record](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/states/uttar-pradesh/gazette/2022/06/28/uttarpradesh-extraordinary-c-202208051330289758.md) · [Section 68](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=50) · [Section 116](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=77)

**Lean** · `the_sign_and_route_notices_reach_distinct_nested_authorities` compares the two fully transcribed addresses. The replay independently retains their inner clause labels.

## Electronic challans

### MV12. The contest window starts at issuance while delivery uses separate deadlines

Rule 167(3) allows fifteen days for physical delivery and three days for authorised electronic delivery. Rule 167(5) starts acceptance or contest from issuance and gives forty-five days. The two service methods can leave different time after delivery within the same contest window. [Final rule 167(3) and (5)](https://egazette.gov.in/WriteReadData/2026/269493.pdf#page=5)

**Lean** · `the_challan_contest_clock_runs_from_issuance_for_both_delivery_modes` assumes delivery at the end of each stated interval measured from the same issuance date. It computes thirty and forty-two days left in those examples.

### MV13. The authority's resolution clock starts when the contest window expires

Under rule 167(8), the thirty-day period runs from the end of the period in rule 167(5). The rule provides for the challan to cease to have effect if the authority fails to resolve it within the stated time or quashes it. A contest filed early therefore has a different potential waiting time from one filed at the end of the contest window. [Final rule 167(5) and (8)](https://egazette.gov.in/WriteReadData/2026/269493.pdf#page=5)

**Lean** · `the_resolution_deadline_uses_expiry_of_the_contest_period` assumes elapsed-day arithmetic from issuance. For a contest on day ten and a decision on day fifty it checks the printed day-seventy-five boundary and the earlier date produced by starting from filing.

### MV14. Receipt and portal upload can give different response dates

Rules 167(9) and (10) use receipt or uploading of the rejection order in the thirty-day response wording. The text states no priority between those events. Rule 167(9) separately requires a fifty-percent deposit for the court application. [Final rule 167(9)–(10)](https://egazette.gov.in/WriteReadData/2026/269493.pdf#page=5)

**Lean** · `receipt_and_upload_can_produce_two_response_dates` checks a hypothetical five-day gap and a date that falls between the resulting deadlines. It records the printed deposit fraction. Which event governs an actual case remains a legal question.

### MV15. The final notification moves the start of daily reminders to expiry

The 2025 draft starts reminders fifteen days before the relevant default payment period expires. Final rule 167(11) starts the daily reminders from expiry. This shifts the period covered by the daily reminder duty. [Draft rule](https://egazette.gov.in/WriteReadData/2025/266589.pdf#page=5) · [Final rule](https://egazette.gov.in/WriteReadData/2026/269493.pdf#page=5)

**Lean** · `the_final_reminder_start_differs_from_the_draft` holds the hypothetical expiry fixed and checks the two reminder start days.

### MV16. The registration restriction refers to two paths that a single challan takes separately

Rule 167(7) concerns payment after a challan is deemed accepted because it was not contested. Rule 167(10) concerns default following rejection of a timely contest and supplies a further payment window. Rule 167(12) joins the two references with “and” when prescribing non-processing of licence or registration applications and the portal flag. The operative paths require opposite facts about a timely contest. [Final rule 167(6)–(12)](https://egazette.gov.in/WriteReadData/2026/269493.pdf#page=5) · [Portal flag](https://egazette.gov.in/WriteReadData/2026/269493.pdf#page=6)

**Lean** · `an_uncontested_challan_and_a_rejected_contest_take_different_default_paths` proves for the modeled facts that both routes cannot apply to the same challan. It leaves the interpretation of the joined reference open.

### MV17. The final repeat-contravention rule has separate periods from 1 January 2026

Draft rule 21(1)(25) referred to five contraventions as substantiated by challan history. The final clause starts separate one-year periods on 1 January 2026 and bars carrying a prior period's contravention into the next. That first counting date precedes publication on 21 January. The rule describes a ground for action. Application of the licensing process and the status of each alleged contravention require their own facts. [Draft clause](https://egazette.gov.in/WriteReadData/2025/266589.pdf#page=4) · [Final clause](https://egazette.gov.in/WriteReadData/2026/269493.pdf#page=4)

**Lean** · `the_final_repeat_rule_uses_separate_periods_and_an_earlier_counting_start` checks the two dates and a three-and-two split across consecutive periods. It assumes the counted acts are established for this purpose.

### MV18. The first electronic notice names the owner and keeps a driver-identity objection

Final rule 167A(7) names the registered owner. The original rule 167A(10) allows the owner to show they were not driving. The 2026 amendment directs that objection to the authority under rule 167(5), including through the portal. [Original rule 167A(10)](https://static.pib.gov.in/WriteReadData/specificdocs/documents/2021/aug/doc202181901.pdf#page=12) · [Final amendments to rule 167A](https://egazette.gov.in/WriteReadData/2026/269493.pdf#page=6)

**Lean** · `the_registered_owner_notice_allows_a_separate_driver_identity_issue` checks the two transcribed features together. It assumes the owner is using the procedure to dispute driver identity and does not determine who drove in any case.

### MV19. The 2021 licensing rules give clause (q) the wrong locator type

The April 2021 licensing amendment's recital calls section 27(q) a “sub-section.” Section 27 opens directly into a lettered list, including clause (q). The reference reaches a recognizable letter in the statute but uses the wrong structural name. [April Gazette](https://egazette.gov.in/WriteReadData/2021/226344.pdf#page=34) · [Section 27](https://indiacode.gov.in/server/api/core/bitstreams/a09c9061-bfb4-4e00-8192-3599a940601b/content#page=27)

**Lean** · `the_2021_licensing_rules_mislabel_clause_q` compares the Gazette's printed type word with the type of the provision in the Act.

### MV20. The camera-certificate clause retains the repealed Evidence Act citation

Rule 167A(6)(v) prints section 65B(4) of the Indian Evidence Act, 1872. The January 2026 amendment changes sub-rules (7)–(10) and leaves that clause's wording untouched. The Bharatiya Sakshya Adhiniyam repealed the former Act on 1 July 2024 and gives electronic evidence certificates a corresponding address in section 63(4). Section 170(2) saves pending proceedings. S.O. 2790(E) directs that references in subordinate instruments be read as their corresponding new provisions. The rule's stale wording therefore matters when identifying the certificate requirements, including the new Act's references to an expert and the Schedule. [Original camera rule](https://static.pib.gov.in/WriteReadData/specificdocs/documents/2021/aug/doc202181901.pdf#page=12) · [2026 amendments](https://egazette.gov.in/WriteReadData/2026/269493.pdf#page=6) · [New evidence certificate](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=23) · [Reading of old references](https://egazette.gov.in/WriteReadData/2024/255467.pdf#page=2)

**Lean** · `the_traffic_certificate_citation_differs_from_the_new_evidence_provision` assumes the two certificate addresses and commencement dates. It checks the difference in references and places the final amendment after the evidence-law transition. Admissibility in an individual case is outside the model.

## Verification and reproduction

The replay uses 59 wording checks across 86 selected pages of 22 checksummed PDFs. It also checks four express nested Gazette addresses and the original wording behind the six observations in the ledger. The full suite compiled under Lean 4.35.0 with warnings as errors. All 20 new theorems have no axiom dependencies, and each rejected a tested change. The national replay reproduced 7,030 candidate flags across 102,255 records, 1,162 cross-Act candidates and 202 enabling-authority flags. All 29 Global Law detector tests passed. [Wording checks](data/motor-vehicles-authority/checked-anchors.csv) · [Selected pages](data/motor-vehicles-authority/pdf-coverage.csv) · [Original observations](data/motor-vehicles-authority/original-observations.csv)

The four Gazette authority passes together resolve 3,634 of the 19,334 originally unindexed rows, leaving 15,700 in that intake queue. This pass verifies the recorded section addresses and selected instrument applications. Unreviewed amendments, court decisions and publications outside the inventories limit wider conclusions. [Expanded audit scope](EXPANDED-AUDIT.md)

Use the cross-Act output for the India Law corpus at `758a0a03fcbecc8579e061fd4681f2662a2c9506` and the PDFs listed in the manifest. Save UTF-8 text next to the PDFs using physical-page markers of the form `--- PDF N ---`. Compare the generated CSVs with the committed files.

```sh
python3 vulnerabilities/tools/scan_motor_vehicles_authority.py \
  /path/to/cross-act-output/authority.csv /path/to/documents \
  vulnerabilities/data/motor-vehicles-authority /path/to/results

lean -DwarningAsError=true vulnerabilities/lean/IndiaMotorVehiclesAuthority.lean
```
