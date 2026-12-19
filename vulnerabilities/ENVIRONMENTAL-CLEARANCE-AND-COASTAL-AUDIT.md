# Environmental clearance and coastal regulation

This pass compares the Environment Impact Assessment (EIA) Notification, later Gazettes, Coastal Regulation Zone (CRZ) and Island Coastal Regulation Zone (ICRZ) instruments, published plan decisions and Supreme Court orders through 9 December 2026. The Ministry's posted EIA compilation incorporates amendments through January 2026 and directs readers to the underlying Gazette in case of discrepancy. The signed July, September and November Gazettes and the July judgment are part of the operative comparison. The audit applies Global Law's checks for amendment history, jurisdiction, cross-references, thresholds and procedural consequences. [Ministry EIA compilation](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf) · [July EIA amendment](https://egazette.gov.in/WriteReadData/2026/274485.pdf) · [September EIA amendment](https://egazette.gov.in/WriteReadData/2026/276370.pdf) · [November EIA amendment](https://egazette.gov.in/WriteReadData/2026/278027.pdf)

Each finding explains the statutory or documented inputs and the limited consequence checked by Lean. Example dates, project areas and procedural states are stated alongside the corresponding proof.

## Environmental appraisal and transfer

### 1. Late appraisal can separate the two ordinary decision clocks

EIA paragraph 8(i) gives a regulatory authority 45 days from receipt of the appraisal recommendation and restates this as 105 days from receipt of the final EIA report or complete application where an EIA report is unnecessary. Those dates coincide when delivery of the recommendation takes 60 days. A later recommendation separates them. The special disagreement and reconsideration procedure in paragraph 8(ii) has its own deadlines. [EIA paragraph 8(i)–(ii)](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=12)

**Lean.** `delayed_appraisal_can_separate_the_two_printed_ordinary_decision_dates` assumes a completed application on day zero and receipt of the recommendation on day 72. It compares day 105 with day 117. It leaves the legal deadline for a particular delayed appraisal to the applicable procedure.

### 2. Silence after the applicable deadline can leave an applicant relying on the committee's final recommendation

Under paragraph 8(iii), if the applicable decision window expires without communication, the applicant may proceed on the footing of a grant or denial in accordance with the final appraisal recommendation. Paragraph 8(iv) describes the decision and final recommendation as public documents on expiry. The direction of the recommendation is therefore essential even when the formal decision has yet to be communicated. [EIA paragraph 8(iii)–(iv)](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=13)

**Lean.** `after_the_applicable_decision_window_the_assumed_outcome_tracks_the_recommendation` assumes silence and a final recommendation. It compares favourable and unfavourable recommendations after expiry and the favourable recommendation before expiry.

### 3. A later load finding can displace an initial no-increase certificate

Paragraph 7(ii)(b) allows qualifying changes to proceed on a no-increase route after the information and certificate requirements have been met, with continuous monitoring conditions and category limits. If the Pollution Control Board or Committee finds an increase after hearing the proponent, it invalidates the exemption and deems prior clearance to have been required throughout. An initial certificate alone therefore supplies no protection against that later finding under the same clause. [EIA paragraph 7(ii)(b)](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=11)

**Lean.** `the_later_pollution_load_finding_displaces_the_initial_certificate` assumes the initial certification and all other conditions. It checks the status of the exemption before and after a valid finding that pollution load increased.

### 4. Splitting a clearance has a referral step an ordinary transfer omits

Paragraph 11(1) permits an ordinary transfer during validity on the original terms and remaining period, without referral to the appraisal committee. Paragraph 11(1A) provides for splitting an eligible clearance among legal persons on the committee's recommendation. It excludes mining projects. Treating a division of project responsibility as an ordinary whole-project transfer can skip the appraisal step applicable to the split. [EIA paragraphs 11(1)–(1A)](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=16)

**Lean.** `splitting_an_eligible_clearance_brings_back_the_appraisal_recommendation` compares the referral conditions for the two specified routes. It assumes a valid non-mining clearance and eligible legal persons.

### 5. The deemed mining transfer refers to the original grant date while the mining validity rule refers to lease execution

Paragraph 9(i) starts mining clearance validity from execution of the mining lease. Paragraph 11(3) dates the deemed transfer to commencement of the successor lease and separately describes the remaining period as calculated from the date the clearance was initially granted. If the original grant and execution dates differ, calculating the same duration from each date gives different endpoints. The general mining limits and any extensions remain separately applicable. [EIA paragraph 9(i)](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=13) · [EIA paragraph 11(3)](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=16)

**Lean.** `counting_from_original_grant_can_end_a_transferred_mining_clearance_earlier` holds an illustrative 30-year duration constant and compares a 2020 grant with 2022 execution. It verifies the two date calculations without deciding which date governs a contested successor lease.

## Standing state bodies and the November mining amendment

### 6. The July amendment removes the ordinary central fallback for absent state bodies

The earlier paragraph 4(iii) sent Category B projects to the Centre when the state authority or appraisal committee was absent. S.O. 3862(E) omits that sentence and establishes the basis for standing state-level bodies. The old compilation still directs a reader to the former fallback. The General Condition and paragraph 4(iiia), which includes qualifying cases with inordinate delay, provide separate routes for central appraisal. [Former paragraph 4(iii) and continuing paragraph 4(iiia)](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=4) · [S.O. 3862(E), amendment to paragraph 4](https://egazette.gov.in/WriteReadData/2026/274485.pdf#page=6)

**Lean.** `the_july_amendment_removes_the_ordinary_central_fallback_for_absent_state_bodies` checks the before-and-after presence of the express referral rule. It assumes an ordinary Category B case that would stay at state level with functioning bodies.

### 7. Prolonged member absence is a stand-in trigger for one body only

S.O. 3863(E) says the standing authority can act for a non-functional state authority. The note includes absence of its chair or a member for more than one month. The separate note for the standing committee lists expiry of the state committee's tenure and a judicial stay, without the corresponding absence trigger. In a case of absence alone, a substitute decision-maker and substitute appraiser can therefore have different activation conditions. [S.O. 3863(E), paragraphs 5–6 and notes](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-07-14.274486/pdf/#page=4)

**Lean.** `the_standing_authority_has_an_absence_trigger_the_standing_committee_lacks` checks the listed conditions in the two notes for the same prolonged-absence scenario. It assumes no other trigger or Central Government assignment applies.

### 8. The new stand-in route has a finite extension

Paragraphs 3(6b) and 5(cb) allow the standing bodies to discharge the ordinary body's functions for up to six months in an individual case and another extension of up to six months. The same July amendment deletes the general fallback to the Centre based solely on absence. For an interruption that continues after a maximum extension, the July text supplies no continuing power through that same activation. Reconstitution or another applicable source of authority may affect an actual case. [S.O. 3862(E), paragraphs 3(6b), 4(iii) and 5(cb)](https://egazette.gov.in/WriteReadData/2026/274485.pdf#page=6) · [S.O. 3863(E), paragraphs 5–6](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-07-14.274486/pdf/#page=4)

**Lean.** `one_standing_body_activation_and_its_maximum_extension_cannot_cover_month_thirteen` computes the outer duration of the initial activation plus the maximum extension. The example assumes continuous operation under that single activation.

### 9. A November central appraisal illustrates the classification change for non-coal leases

The 18 November amendment replaces the 250-hectare threshold for major non-coal leases in schedule item 1(a) with 500 hectares, including 500 on the Category B side. The central committee's 16–17 November minutes describe the 476.8022-hectare HPB19 limestone proposal as Category A and record that it did not attract the General Condition. The old and new item 1(a) thresholds place that area in different bands. The minutes also identify a crusher under another schedule item, so the example supplies a measured area and chronology for the lease rather than a conclusion about reassignment of the whole project. [November Gazette](https://egazette.gov.in/WriteReadData/2026/278027.pdf#page=3) · [Central appraisal minutes, HPB19 agenda](https://environmentclearance.nic.in/writereaddata/Form-1A/Minutes/3011202640221702MoM15thEAC%28NCM%29meeting16-17thNovember2026-Parivesh.pdf#page=226)

**Lean.** `the_recorded_limestone_lease_changes_schedule_band_under_the_november_amendment` checks the recorded area against both ceilings and includes exactly 500 hectares under the revised amount test. It does not assign a forum for a pending or multi-item proposal.

### 10. The retained General Condition can keep a smaller major mine at the Centre

The November amendment changes the size entries in columns (3) and (4) of item 1(a). The Schedule keeps its General Condition, including central appraisal for covered Category B projects within the specified distance of a protected area. The item has an exception for mining of minor minerals. An ordinary major non-coal lease below 500 hectares can therefore still require central appraisal when the distance and location requirements are met. [November amendment, operative changes](https://egazette.gov.in/WriteReadData/2026/278027.pdf#page=3) · [Mining Schedule](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=18) · [General Condition](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=30)

**Lean.** `the_general_condition_can_keep_a_post_amendment_category_b_mine_at_the_centre` starts below the revised size threshold and compares the central-appraisal result depending on whether the General Condition applies.

## Ports and coastal administration

### 11. The revised port clearance period separates the initial term and two conditional extensions

S.O. 5189(E) removes ports, harbours, breakwaters and dredging from the former general ten-year paragraph 9(ii)(c) and introduces an initial 20-year period. Five further years depend on appraisal of safeguards. A second five-year period is available in deserving cases on fresh consideration when the project was not operationalised in the extended period. Treating 30 years as the initial term skips both appraisal points. [Former paragraph 9(ii)](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=13) · [September 2026 Gazette](https://egazette.gov.in/WriteReadData/2026/276370.pdf#page=4)

**Lean.** `a_port_clearance_can_have_three_distinct_duration_stages` checks the initial, first-extension and maximum second-extension durations. It assumes that both extensions are actually approved for the 30-year example.

### 12. The printed EIA and coastal monitoring clauses have different December dates

EIA paragraph 10(ii) specifies 1 June and 1 December for half-yearly reports. CRZ paragraph 8(vi)(a) specifies 1 June and 31 December. The mainland coastal amendment inspected for November 2022 does not replace that subparagraph. A party reading a composite approval against only the later coastal date can miss the earlier EIA date where both duties apply. An individual approval and applicable later directions can supply further reporting conditions. [EIA paragraph 10(ii)](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=15) · [CRZ paragraph 8(vi)](https://tnsczma.tn.gov.in/assets/images/2019crz-english.pdf#page=12) · [November 2022 amendment](https://egazette.gov.in/WriteReadData/2022/240560.pdf#page=5)

**Lean.** `a_mid_december_submission_meets_the_printed_coastal_date_but_misses_the_eia_date` checks a submission on 15 December against both printed dates. It assumes both reporting schedules apply.

### 13. Exact equality is omitted from the two printed coastal density comparisons

The 2019 notification uses more than 2,161 persons per square kilometre for CRZ-III A and less than 2,161 for CRZ-III B, both on the 2011 Census base. The NDZ normally differs between the two. The words “all other” in III B can support a catch-all construction. The printed strict inequality that follows them leaves exactly 2,161 unassigned if applied literally. [CRZ paragraphs 2.3.1–2.3.2](https://tnsczma.tn.gov.in/assets/images/2019crz-english.pdf#page=3)

**Lean.** `equality_at_the_coastal_density_boundary_fits_neither_literal_inequality` tests equality and the nearest whole-number values on both sides. It models the two express comparisons, with actual designation depending on the applicable approved map and interpretation.

### 14. The Daman and Diu recommendation and the plan approval occurred on different dates

Paragraph 6 puts appraisal on the approved updated plan and preserves the 2011 framework until the update. The National Coastal Zone Management Authority recommended Daman and Diu's plan on 8 May 2026. The Ministry conveyed approval on 1 June. The May minutes also direct treatment of proposals received henceforth under the new regime, but ask for map publication after approval. A May recommendation date and the later approval date therefore give different boundaries for an intervening application. [CRZ paragraph 6](https://tnsczma.tn.gov.in/assets/images/2019crz-english.pdf#page=10) · [May minutes](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/CRZ_DOCS/4015_26052026062145.pdf#page=3) · [Ministry approval, 1 June](https://cdnbbsr.s3waas.gov.in/s371e09b16e21f7b6919bbfc43f6a5b2f0/uploads/2026/07/202607171152348614.pdf#page=1)

**Lean.** `the_daman_recommendation_and_plan_approval_are_distinct_events` places a hypothetical 20 May filing between those dates. The test does not establish that any particular proposal was filed then.

### 15. Daman and Diu's approval preserves a route for proposals already pending under 2011

The June approval directs that newly received proposals follow the 2019 notification. It permits proposals already pending under the 2011 notification to be considered at the proponent's discretion. Using only a project's district or the fact of plan approval can therefore give the wrong regime for a pending file. [Daman and Diu plan approval, paragraph 3](https://cdnbbsr.s3waas.gov.in/s371e09b16e21f7b6919bbfc43f6a5b2f0/uploads/2026/07/202607171152348614.pdf#page=1)

**Lean.** `the_daman_approval_preserves_the_earlier_route_for_the_pending_class` assumes a request for the older route. It checks the saved option for a pending 2011 proposal and its absence for a newly filed proposal.

### 16. The 2022 coastal amendment moves listed stand-alone works to the coastal authority

The 2019 text sent regulated CRZ-I and CRZ-IV development to the Ministry. S.O. 5495(E) substitutes paragraph 7(ii) and identifies matters such as stand-alone jetties as exceptions dealt with by the concerned Coastal Zone Management Authority. The amendment also changes the paragraph 8 referrals. An applicant using the original rule alone can conclude that every otherwise permissible CRZ-I or CRZ-IV work must start a direct central clearance. [Former paragraph 7(ii)](https://tnsczma.tn.gov.in/assets/images/2019crz-english.pdf#page=10) · [S.O. 5495(E), paragraphs 7(ii) and 8(ii)](https://egazette.gov.in/WriteReadData/2022/240560.pdf#page=5)

**Lean.** `the_amended_coastal_only_route_moves_the_listed_standalone_jetty_to_the_coastal_authority` checks whether the direct central route applies before and after the substitution. It assumes the otherwise permissible jetty is stand-alone and the case requires coastal clearance alone.

### 17. The replaced composite referral omits the former extra central recommendation for certain Category B projects

Former CRZ paragraph 8(ii)(a) added a final Ministry recommendation for Category B composite projects in CRZ-I or CRZ-IV before the state authority could give composite clearance. S.O. 5495(E) substitutes that clause with Category A and B referral and a separate note for designated strategic cases. The additional sentence for every otherwise ordinary B project in CRZ-I or IV no longer appears. The underlying coastal authority recommendation is still specified. [Original paragraph 8(ii)(a)](https://tnsczma.tn.gov.in/assets/images/2019crz-english.pdf#page=12) · [Substituted paragraph 8(ii)(a) and note](https://egazette.gov.in/WriteReadData/2022/240560.pdf#page=5)

**Lean.** `the_replaced_coastal_referral_removes_the_former_central_recommendation_step` models a non-strategic project remaining in Category B after application of the EIA rules. It compares the presence of the former additional central recommendation.

### 18. The coastal self-dwelling exception includes the exact 300-square-metre boundary

Paragraph 7(vi) allows the local authority to approve a qualifying self-dwelling up to a total built-up area of 300 square metres without the coastal authority's recommendation. The local authority must still examine the proposal under the CRZ notification. In the neighbouring sub-threshold building route, paragraph 7(v) requires a recommendation. A building's use and its total built-up area decide the availability of the shorter route. [CRZ paragraph 7(v)–(vi)](https://tnsczma.tn.gov.in/assets/images/2019crz-english.pdf#page=11)

**Lean.** `the_coastal_self_dwelling_recommendation_exception_includes_exactly_three_hundred` assumes otherwise qualifying self-dwellings subject to these routes. It checks the recommendation condition at 300 and 301 square metres.

### 19. September's parallel coastal amendments retain bitumen and add three list entries

The mainland and island 2019 lists already included bitumen at entry (xxiii). The September 2026 Gazettes substitute that entry with a four-entry block, retaining bitumen and adding linear alkyl benzene, N-paraffin and carbon black feedstock. The baseline provisions concern receipt and storage under the coastal controls, with CRZ-IA excluded in the amendment's stated scope. A count of all four rows as new permissions would overstate the change, while following the original list alone would miss the three additions. [Mainland 2019 Annexure II](https://tnsczma.tn.gov.in/assets/images/2019crz-english.pdf#page=18) · [September mainland Gazette](https://egazette.gov.in/WriteReadData/2026/276460.pdf#page=3) · [September island Gazette](https://egazette.gov.in/WriteReadData/2026/276457.pdf#page=3)

**Lean.** `the_replaced_coastal_annex_block_retains_bitumen_and_adds_three_entries` checks the contents and size of the amended block. It supplies no approval for any particular coastal project or transfer.

### 20. The same October island-plan approval date covers different sets

The May 2026 NCZMA minutes record approval on 23 October 2025 of all 23 Lakshadweep Integrated Island Management Plans, seven Island Coastal Regulation Zone Plans and five Integrated Island Management Plans in Andaman and Nicobar. Its status register details other Andaman and Nicobar plans still in preparation or review at the May meeting. A territory-wide switch inferred from the October date can therefore include proposals outside the particular approved plans. [NCZMA action taken, May 2026](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/CRZ_DOCS/4015_26052026062145.pdf#page=1) · [Additional island plan status](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/CRZ_DOCS/4015_26052026062145.pdf#page=8)

**Lean.** `the_same_approval_date_covers_different_island_plan_sets` checks the recorded counts on the shared date. It does not infer which later plans were approved or identify the legal regime for an individual unverified island.

## Published guidance and judicial changes

### 21. The later compilation still prints the industrial and educational building exemption quashed by the Court

The compilation through January 2026 still prints Note 1 to entry 8(a), excluding specified industrial sheds and educational buildings. The Supreme Court's 5 August 2025 judgment in *Vanashakti* quashed that note and upheld the remainder of the January 2025 notification and the Kerala clarification. The stated built-up area threshold therefore remains relevant for buildings in the former excluded classes. [Published compilation, entry 8(a)](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=28) · [Supreme Court operative order](https://api.sci.gov.in/supremecourt/2025/8830/8830_2025_1_2_63013_Judgement_05-Aug-2025.pdf#page=24)

**Lean.** `the_compilation_retains_the_building_exemption_removed_by_the_judgment` checks a 25,000-square-metre building against the threshold and compares the printed exemption with its status under the judgment. It assumes the building meets the other entry 8(a) conditions.

### 22. The district clearance route remains printed beside a suspension warning

Paragraphs 4(iv) and 5 of the Ministry compilation still describe the district authority and appraisal committee route for Category B2 minor mineral leases up to five hectares and print the associated form references. The footnote identifies the 11 December 2018 Tribunal suspension of S.O. 141(E) and an appeal. A routing or form index based on the numbered paragraph alone would miss that qualification. The text must be read with the applicable later orders. [Compilation paragraphs 4–5 and notes](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=5) · [Form 1M reference](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=6)

**Lean.** `the_deiaa_address_remains_in_the_compilation_with_a_suspension_note` checks the coexistence of the printed route and the recorded suspension. It does not decide current jurisdiction for an application governed by a subsequent order.

### 23. The July judgment closes the old route to fresh filings while saving specified existing statuses

In the final 29 July 2026 *Vanashakti* judgment, the Supreme Court upheld the time-bound 2017 notification, prospectively quashed the 2021 office memorandum, preserved clearances already granted subject to challenge, and directed disposal of pending applications in accordance with law. It bars fresh requests under either instrument. The January memorandum's earlier directions and the interim relief for named units in May must be read in that chronology. [July judgment, paragraphs 79–80](https://api.sci.gov.in/supremecourt/2023/50009/50009_2023_1_1501_72722_Judgement_29-Jul-2026.pdf#page=74) · [November 2025 recall](https://api.sci.gov.in/supremecourt/2025/41929/41929_2025_1_1501_66095_Judgement_18-Nov-2025.pdf#page=83) · [May 2026 case-specific orders](https://api.sci.gov.in/supremecourt/2021/16264/16264_2021_3_1502_70801_Judgement_06-May-2026.pdf#page=26)

**Lean.** `the_july_judgment_preserves_existing_and_pending_cases_but_blocks_fresh_ones` classifies the three statuses for this narrow question. For a granted clearance the model assumes no separate order or merits challenge displaces it. For a pending application it models continued consideration, rather than an entitlement to clearance.

### 24. The July reconsideration direction turns on the sole reason for disposal

Paragraph 79(c) permits reconsideration of applications dismissed, returned or delisted solely because of the 2 January 2024 stay or the earlier *Vanashakti* judgment. A file that also has an independent rejection ground cannot establish the sole-ground condition just by finding a stay reference in the order. [July judgment, paragraph 79(c)](https://api.sci.gov.in/supremecourt/2023/50009/50009_2023_1_1501_72722_Judgement_29-Jul-2026.pdf#page=75)

**Lean.** `the_reconsideration_direction_depends_on_the_sole_reason_for_the_earlier_disposal` compares a disposal on the listed ground alone and one with another independent ground. It checks eligibility for that direction only.

### 25. The January instruction used an earlier pending-case date for Tamil Nadu

The Ministry's 20 January 2026 instruction used 2 January 2024 as the general processing cutoff for pending applications under the 2021 memorandum and 15 July 2021 for Tamil Nadu because of the earlier territorial stay. The July Court's final directions distinguish pending, disposed and fresh cases and do not restate those two dates in paragraph 79. A status dataset recording one uniform January cutoff would misstate the earlier administrative rule. The treatment of a specific subsequent application depends on the final judgment and applicable directions. [January instruction](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1002_23012026121714.pdf#page=2) · [July judgment, paragraphs 79(b)–(d)](https://api.sci.gov.in/supremecourt/2023/50009/50009_2023_1_1501_72722_Judgement_29-Jul-2026.pdf#page=74)

**Lean.** `the_january_instruction_put_the_same_filing_date_on_opposite_sides_of_its_cutoffs` gives a 15 January 2022 application assumed to remain pending for the relevant processing check. It tests both historical dates.

## Coastal clearance dependencies and maps

### 26. The coastal clause lets Board consent follow coastal clearance in the specified case

CRZ paragraph 8(i)(h) asks for consent to establish or a no-objection certificate for projects involving treated discharge. Its continuation says that when prior Board consent has yet to be obtained, the proponent must secure it before construction after receiving coastal clearance. The EIA procedure separately preserves sequencing requirements arising from law or technical necessity. Which permission is required for a filing and which is required before breaking ground can therefore be different questions. [CRZ paragraph 8(i)(h)](https://tnsczma.tn.gov.in/assets/images/2019crz-english.pdf#page=11) · [Continuation and timing](https://tnsczma.tn.gov.in/assets/images/2019crz-english.pdf#page=12) · [EIA paragraph 8(v)](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/IA_DOCS/1018_12032026061714.pdf#page=13)

**Lean.** `the_coastal_rule_can_place_board_consent_after_clearance_and_before_construction` assumes the deferred-consent route applies. It tests a day-10 clearance, day-12 consent and day-15 construction start.

### 27. Calling a Maharashtra map change a correction did not remove technical scrutiny

In May 2026 the NCZMA considered six approved Maharashtra map sheets with proposed changes involving the high tide line and CRZ-IV classifications. It treated the changes as material and directed technical scrutiny before considering them, noting that the original plans had also received it. The status of a proposed correction is therefore different from an approved revision. Paragraph 6 ordinarily limits revisions before five years. [CRZ paragraph 6](https://tnsczma.tn.gov.in/assets/images/2019crz-english.pdf#page=10) · [NCZMA minutes, agenda 4.4](https://parivesh.nic.in/publicdocument/UPLOAD_OM_NOTIFICATION/CRZ_DOCS/4015_26052026062145.pdf#page=4)

**Lean.** `the_maharashtra_correction_reference_does_not_itself_put_a_revised_map_in_force` records the technical-review requirement and the lack of approval at that meeting. A later approval requires its own source.

## Coverage and replay

The [source manifest](data/environmental-clearance-and-coastal/sources.csv) pins 23 PDFs and 78 selected pages. The [searchable checklist](data/environmental-clearance-and-coastal/source-checklist.csv), [numbered provisions](data/environmental-clearance-and-coastal/numbered-units.csv) and [visual observations](data/environmental-clearance-and-coastal/manual-evidence.csv) record 65 searchable anchors, 33 provision locations and 12 observations from inspected pages. The October Gazette that amends the Paris Agreement implementation committee and the November Kerala appointment notice were checked separately from the principal EIA amendments.

The [corpus screen](data/environmental-clearance-and-coastal/corpus-coverage.csv) uses 96,813 pinned texts. The [871 term matches across 462 documents](data/environmental-clearance-and-coastal/corpus-mentions.csv) are leads for source review. The [nationwide audit](EXPANDED-AUDIT.md) records the broader dataset and detector results. The [water pollution audit](WATER-POLLUTION-ROLLOUT-AUDIT.md) covers the separate consent reforms, including its distinct finding about the body named in the siting guideline.

Use the [paginated extractor](tools/extract_paginated_pdf_text.swift) to save text beside the manifest PDFs. The [audit index](README.md) records the pinned revisions.

```sh
# From India Law
python3 vulnerabilities/tools/scan_environmental_clearance_and_coastal.py \
  /path/to/pinned-india-law /path/to/clearance-sources \
  vulnerabilities/data/environmental-clearance-and-coastal /tmp/clearance-audit-replay

# From global-law/lean-proofs with Lean 4.35.0
lake env lean -DwarningAsError=true \
  /path/to/india-law/vulnerabilities/lean/IndiaEnvironmentalClearanceAndCoastal.lean
```
