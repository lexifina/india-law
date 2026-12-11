# Wetlands management and review

This pass checks the 2010 and 2017 Wetlands (Conservation and Management) Rules, the Ministry's implementation guidance, Supreme Court proceedings through 9 December 2026 and selected State Gazettes. It applies Global Law's checks for supersession, inconsistent time limits, overlapping permissions, mislabelled instruments and missing procedural steps. The pinned nationwide screen includes a separate check for Uttar Pradesh Gazettes whose English text and subject metadata describe different stages of notification. [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Source manifest](data/wetlands-management-and-review/sources.csv)

The Lean module checks consequences of the premises stated for each finding. The statutes, orders, published records and the examples below supply those premises. [Lean module](lean/IndiaWetlandsManagementAndReview.lean)

## Coverage, permissions and records

### 1. The replacement rules preserve earlier acts and omissions

The 2017 Rules supersede the 2010 Rules and expressly preserve matters done or omitted before supersession. The original system assigned functions to a Central Wetlands Regulatory Authority. A historical case can therefore still require the rule and authority applicable when the earlier act or omission occurred. The separately continued court protection for mapped wetlands is addressed below. [2010 Rules, Goa Gazette reprint](https://goaprintingpress.gov.in/downloads/1213/1213-25-SI-OG.pdf#page=8) · [2017 Rules, Gazette recital and Rule 1](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=8)

**Lean.** `the_supersession_clause_preserves_earlier_acts_and_omissions` uses 26 September 2017 as the publication and commencement date. It compares assumed events immediately before and after supersession.

### 2. Ramsar designation and domestic publication trigger different coverage checks

Rule 3(a) covers wetlands designated under the Ramsar Convention. Rule 3(b) separately recognises domestic Gazette notifications. Paragraph 66 of the implementation guidance still calls for domestic notification of Ramsar sites to make detailed boundaries publicly available. Waiting for domestic publication before even checking Ramsar applicability can omit Rule 3(a). Both limbs are subject to the express overlap proviso. [2017 Rules, Rule 3](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=9) · [Implementation guidance, paragraph 66](https://indianwetlands.in/uploads/final-version-and-printed-wetland-guidelines-rules-2017-03.01.20.pdf#page=18)

**Lean.** `ramsar_designation_and_domestic_notification_are_distinct_rule_three_triggers` stipulates no overlapping exclusion. It checks cases with either kind of designation and a case with neither.

### 3. A wetland's current use does not establish why it was constructed

Rule 2(1)(g) excludes certain human-made water bodies and structures specifically constructed for named purposes. The Ministry distinguishes the purpose of construction from later irrigation, aquaculture or other use of a natural wetland. A current-use field alone cannot establish the construction-purpose exclusion. [2017 Rules, Rule 2(1)(g)](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=9) · [Implementation guidance, paragraphs 4–6](https://indianwetlands.in/uploads/final-version-and-printed-wetland-guidelines-rules-2017-03.01.20.pdf#page=4)

**Lean.** `a_natural_water_body_later_used_for_a_listed_purpose_does_not_meet_the_construction_exclusion` checks whether a human-made origin and a specified original purpose are both present. Other definitional exclusions are outside this example.

### 4. One legal designation can cover part of a Ramsar site

The Rule 3 proviso names protected forest, wildlife and coastal legal frameworks. The Ministry's guidance explains that a Ramsar site may be delineated and notified as a whole, with the corresponding law governing each overlapping part and the Wetlands Rules applying to remaining areas. Treating an overlap in one parcel as the designation for the entire site can leave another parcel without the applicable review. [2017 Rules, Rule 3 proviso](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=9) · [Implementation guidance, paragraph 7 and illustration 1](https://indianwetlands.in/uploads/final-version-and-printed-wetland-guidelines-rules-2017-03.01.20.pdf#page=4)

**Lean.** `the_overlap_proviso_can_apply_to_one_part_without_removing_the_other_part` assumes two parcels in a Ramsar site with different coverage under the specified frameworks. It checks the ordinary Rule 3 result for each parcel.

### 5. The construction restriction uses a fixed historical flood reference

Rule 4(2)(vi) uses the mean high flood level observed during the ten years calculated from commencement of the Rules, with a fifty-metre measure and an express boat-jetty exception. Substituting the project filing date or current edge of standing water changes the reference the text calls for. [2017 Rules, Rule 4(2)(vi)](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=9)

**Lean.** `the_permanent_construction_measure_is_tied_to_the_rules_commencement` checks the date, historical lookback and measurement separately. It assumes the use falls within the permanent-construction provision and uses no site-specific flood data.

### 6. A State proposal to omit a prohibited activity leaves a central decision outstanding

The Rule 4 proviso gives the Central Government consideration of State or Union Territory proposals based on a Wetlands Authority recommendation. The Ministry specifies that permission for an activity prohibited by Rule 4(2) may be given by MoEF&CC. It asks for evidence and justification from the State. A local permission or forwarded proposal cannot serve as the central decision. [2017 Rules, Rule 4 proviso](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=10) · [Implementation guidance, paragraphs 46–47](https://indianwetlands.in/uploads/final-version-and-printed-wetland-guidelines-rules-2017-03.01.20.pdf#page=14)

**Lean.** `a_state_recommendation_and_proposal_leave_the_central_omission_decision_outstanding` checks the recommendation, proposal and central decision for an assumed Rule 4(2) case. All three are separate inputs.

### 7. Existing rights belong in the record and still need an ecological assessment

Rule 7(1)(d) requires the Brief Document to record pre-existing rights and privileges. Rule 5(4)(h) calls for continuation and support of traditional uses harmonised with ecological character. The guidance expressly asks how an existing right or privilege affects that character when considering whether to regulate or allow it. Recording the right establishes one part of the enquiry. [2017 Rules, Rules 5(4)(h) and 7(1)(d)](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=11) · [Brief Document provision](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=13) · [Implementation guidance, paragraphs 57–58](https://indianwetlands.in/uploads/final-version-and-printed-wetland-guidelines-rules-2017-03.01.20.pdf#page=17)

**Lean.** `recording_a_pre_existing_right_does_not_settle_wise_use_compatibility` stipulates a recorded right and tests the two possible ecological-compatibility inputs. It concerns retention under the modeled management plan.

### 8. The national rules set three separate inventory milestones

Rule 5(4) gives the Authority three months for a list of all State or territory wetlands, six months for the list to be notified, and a year for the comprehensive digital inventory. Each runs from publication of the Rules and concerns a different document. Counting a notification-candidate list as the general inventory can mask an unperformed duty. [2017 Rules, Rule 5(4)(a)–(d)](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=11)

**Lean.** `the_full_state_list_candidate_list_and_digital_inventory_have_different_deadlines` assumes the common publication anchor and checks the ordering of the three periods in months.

### 9. Ten-year inventory updates do not displace twice-yearly enforcement reports

Rule 5(4)(d) requires ten-year updates of the digital inventory. Rule 5(4)(k) separately requires June and December status reporting for notified wetlands. During the interval between inventory updates, the status reports still track enforcement and condition under their own timetable. [2017 Rules, Rule 5(4)(d) and (k)](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=11)

**Lean.** `the_inventory_refresh_does_not_replace_june_and_december_reporting` models the two reporting months and the inventory interval as separate inputs. It checks the two months expressly specified by the Rules.

### 10. Digitisation alone leaves the Brief Document incomplete

Rule 7(1)(a) calls for an accurate digital boundary validated by ground truthing. Clause (b) separately requires demarcation and mapped land use and land cover for the zone of influence. The October 2026 order asks states to demonstrate compliance with the Brief Document requirements. A satellite polygon alone supplies neither physical verification nor the second map. [2017 Rules, Rule 7(1)](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=13) · [October 2026 Supreme Court order, paragraphs 3 and 7](https://api.sci.gov.in/supremecourt/2018/4365/4365_2018_10_43_75208_Order_12-Oct-2026.pdf#page=10)

**Lean.** `a_digital_boundary_needs_ground_validation_and_a_separate_influence_map` checks completeness of these three spatial inputs. It concerns the spatial part of the Brief Document.

### 11. The zone of influence is defined by catchment impact

Rule 2(1)(j) takes the part of the catchment in which development induces adverse changes to the wetland's ecology and ecosystem services. The Ministry's guidance considers local hydrology and different mapping approaches. A fixed-distance ring alone does not answer the question that definition poses. [2017 Rules, Rule 2(1)(j)](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=9) · [Implementation guidance, paragraphs 32–36](https://indianwetlands.in/uploads/final-version-and-printed-wetland-guidelines-rules-2017-03.01.20.pdf#page=11)

**Lean.** `the_zone_of_influence_uses_catchment_and_ecological_effect_rather_than_a_fixed_distance` stipulates catchment membership and ecological effect. It checks the outcome when both facts hold and when either is missing.

### 12. The Rules and Ministry guidance start the 240-day clock on different events

Rule 7(3) starts the final notification period on the Authority's recommendation. Paragraph 64 of the Ministry's implementation guidance starts the same nominal period on the draft notification. Paragraph 63 separately provides 60 days of public consultation. A lag between recommendation and draft publication changes the timing result under the two texts. The enacted Rule supplies the statutory clock. [2017 Rules, Rule 7(3)](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=13) · [Implementation guidance, paragraphs 63–64](https://indianwetlands.in/uploads/final-version-and-printed-wetland-guidelines-rules-2017-03.01.20.pdf#page=18)

**Lean.** `starting_the_notification_clock_at_the_draft_changes_which_final_notices_are_timely` assumes a recommendation on day zero, a draft on day 30 and final publication on day 250. It checks both 240-day clocks. No date for an actual State recommendation is assumed.

### 13. Transboundary notification brings in the Central Government and National Committee

Rule 7(2)–(3) describes an ordinary State or Union Territory notification after recommendation by its Authority. Rule 7(4) assigns cross-boundary coordination to the Central Government, recommendation to the National Wetlands Committee and final publication to the Central Government. A single State recommendation leaves the applicable transboundary steps outstanding. [2017 Rules, Rule 7(2)–(4)](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=13) · [Implementation guidance, paragraphs 60 and 65](https://indianwetlands.in/uploads/final-version-and-printed-wetland-guidelines-rules-2017-03.01.20.pdf#page=17)

**Lean.** `a_transboundary_notice_requires_the_national_committee_and_central_publication` assumes Rule 7(4) applies and checks the three named components of its procedure.

### 14. Management plans for Ramsar and transboundary wetlands have a further endorsement step

Paragraph 70 calls for Wetlands Authority endorsement before implementing management plans. It also calls for Ministry review and endorsement of plans for Ramsar sites and transboundary wetlands. Completion of a site plan at State level leaves that second step outstanding for those categories. [Implementation guidance, paragraph 70](https://indianwetlands.in/uploads/final-version-and-printed-wetland-guidelines-rules-2017-03.01.20.pdf#page=21)

**Lean.** `the_plan_guidelines_require_an_additional_endorsement_for_ramsar_and_transboundary_sites` compares cases with and without the additional category and tests the effect of a missing Ministry endorsement.

## Public review and court protection

### 15. The grievance committee has an original deadline and a later enforcement direction

Rule 5(6) required the Authority to constitute the technical and four-member grievance committees within 90 days of publication. The 16 November 2026 Supreme Court order required States to constitute the grievance committee forthwith where it was still missing and to have it discharge its functions. The order addresses the outstanding obligation rather than giving a fresh 90-day period. [2017 Rules, Rule 5(6)](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=12) · [November 2026 Supreme Court order, paragraph 1](https://www.sci.gov.in/sci-get-pdf/?diary_no=43652018&from=latest_judgements_order&order_date=2026-11-16&type=o#page=18)

**Lean.** `the_november_direction_requires_action_where_the_original_committee_is_missing` checks the original written period and compares the November direction for States with and without an existing committee.

### 16. The grievance and technical committees must meet each quarter

Rule 5(7) sets a quarterly minimum for the committees. Rule 5(8) separately sets at least three meetings per year for the Authority itself. A count of four committee meetings is insufficient if one quarter had no meeting. [2017 Rules, Rules 5(7)–(8)](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=12) · [Implementation guidance, paragraphs 16–18](https://indianwetlands.in/uploads/final-version-and-printed-wetland-guidelines-rules-2017-03.01.20.pdf#page=8)

**Lean.** `four_meetings_do_not_satisfy_a_quarter_with_no_meeting` compares an uneven schedule and a quarterly schedule of four meetings each. It tests distribution in time.

### 17. The grievance committee's referral and the Authority's decision are distinct steps

Rule 5(6)(b) gives the grievance committee a hearing and forwarding function. The guidance contemplates empowering it for local resolution and specifies recommendations to the Authority for finality. A case record showing a committee hearing or referral is incomplete evidence of the final decision where one is required. [2017 Rules, Rule 5(6)(b)](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=12) · [Implementation guidance, paragraphs 17–19](https://indianwetlands.in/uploads/final-version-and-printed-wetland-guidelines-rules-2017-03.01.20.pdf#page=8)

**Lean.** `a_hearing_or_referral_is_not_the_final_wetlands_authority_decision` assumes a complaint requiring Authority disposition. It checks what is missing if the record ends at the committee hearing.

### 18. The 2011 Atlas court protection can apply before domestic notification

In February 2017, the Supreme Court directed protection on the principles of Rule 4 of the 2010 Rules for the 2,01,503 mapped wetlands. In October 2017 it reiterated that direction after the change in rules. The March 2022 Ministry memorandum applied Rule 4 protection to that 2011 inventory irrespective of applicability or notification under the 2017 Rules. A notification-only query cannot establish absence of this protection. [February 2017 Supreme Court order](https://api.sci.gov.in/jonew/bosir/orderpdf/2858690.pdf#page=4) · [Supreme Court office report quoting the October order](https://api.sci.gov.in/officereport/2000/17346/17346_2000_2017-11-09.pdf#page=1) · [March 2022 Ministry memorandum](https://www.moef.gov.in/uploads/2022/03/Reiteration-OM_Protection-of-Wetlands_08032022.pdf)

**Lean.** `the_mapped_wetland_direction_can_apply_without_an_ordinary_notification` assumes an entry in the specified 2011 inventory and no Ramsar or ordinary domestic designation. It checks the separate source of protection.

### 19. Futala's statutory exclusion and the continuing site restriction coexist

The Supreme Court found that Futala Tank was a human-made water body constructed for an excluded purpose and outside the Rule 2(1)(g) definition. It nevertheless continued the direction against permanent construction in the lake, considering the Ministry memorandum and the mapped-wetlands proceedings. Recording the statutory classification alone misses the continuing court direction in this case. [Futala judgment, paragraphs 5.3–5.7](https://api.sci.gov.in/supremecourt/2024/551/551_2024_16_1501_64835_Judgement_07-Oct-2025.pdf#page=16) · [Court's continuation of the restriction](https://api.sci.gov.in/supremecourt/2024/551/551_2024_16_1501_64835_Judgement_07-Oct-2025.pdf#page=19)

**Lean.** `the_futala_judgment_combines_statutory_exclusion_with_a_continuing_site_direction` encodes both stated conclusions of the case. It checks that the site record can preserve both without treating one as the other.

### 20. The public-trust duty can apply to artificial water bodies

In *Futala*, the Supreme Court held that the public trust doctrine reaches artificial water bodies created from natural resources that contribute to ecology and the environment. The reasoning concerned the protection of the resource and public use under Article 21. A screening rule that asks only whether a water body is naturally formed would miss this route. [Futala judgment, paragraphs 6–10](https://api.sci.gov.in/supremecourt/2024/551/551_2024_16_1501_64835_Judgement_07-Oct-2025.pdf#page=22)

**Lean.** `an_ecologically_relevant_artificial_water_body_can_remain_under_the_public_trust` assumes the ecological premise from the judgment. It checks that artificial origin alone does not change the modeled duty.

### 21. Kolleru's protected traditional fishing rights did not validate unlawful obstructions

In the Kolleru proceedings, the Supreme Court distinguished traditional methods of fishing protected by the sanctuary notification from illegal bunds and harmful activities that obstructed the flow of water. The order records earlier rejection of reliance on expenditure and Collector permission for those obstructions. Administrative permission asserted by an operator did not dispose of regulation of water flow under the wildlife law. [Supreme Court order, 16 January 2025, Kolleru discussion, paragraphs 13–18](https://www.sci.gov.in/sci-get-pdf/?diary_no=29971995&from=latest_judgements_order&order_date=2025-01-16&type=o#page=17)

**Lean.** `the_kolleru_decision_distinguishes_traditional_fishing_from_illegal_obstructions` compares the protected traditional use and an assumed unlawful obstruction under the ruling. It leaves the classification of any individual fishing activity to the record.

### 22. The Court directed verification against the newer national Atlas baseline

The December 2024 order recorded the change from 2,01,503 to 2,31,195 sites in the 2021 data for the larger-wetland comparison and directed physical verification and boundary demarcation of the wetlands identified by the SAC Atlas 2021. A checklist built only against the earlier count covers a different screening population. The two totals are the figures cited by the Court. [December 2024 Supreme Court order, pages 5 and 10](https://api.sci.gov.in/supremecourt/2018/4365/4365_2018_13_6_57772_Order_11-Dec-2024.pdf#page=5) · [Verification direction](https://api.sci.gov.in/supremecourt/2018/4365/4365_2018_13_6_57772_Order_11-Dec-2024.pdf#page=10)

**Lean.** `the_courts_2021_atlas_baseline_exceeds_the_earlier_total_by_twenty_nine_thousand_six_hundred_and_ninety_two` checks the arithmetic difference between the reported totals. It assumes no site-level match or overlap between the datasets.

### 23. The online register must distinguish identification, ground verification and demarcation

In August 2025, the Supreme Court directed State Wetland Authorities to publish identified wetlands on State websites and distinctly show where ground truthing and boundary demarcation had been undertaken. It required an affidavit after the exercise. An undifferentiated list of site names omits important evidence of the process. [August 2025 Supreme Court order, paragraphs 5–6](https://www.sci.gov.in/sci-get-pdf/?diary_no=43652018&from=latest_judgements_order&order_date=2025-08-19&type=o#page=7)

**Lean.** `an_identified_wetland_entry_alone_cannot_be_reported_as_ground_verified_and_demarcated` assumes a site is identified. It checks whether the two other completion flags are supported in the modeled record.

### 24. Smaller wetlands are expressly within the affidavit direction

The August 2025 order expressly required identification of wetlands under 2.25 hectares under the extant rules and evidence in the affidavits of measures to protect them. The October 2026 order reiterates that paragraph. A reporting template that treats the larger-inventory comparison as a legal minimum omits the smaller-site requirement. [August 2025 Supreme Court order, paragraph 8](https://www.sci.gov.in/sci-get-pdf/?diary_no=43652018&from=latest_judgements_order&order_date=2025-08-19&type=o#page=8) · [October 2026 order, paragraph 6](https://api.sci.gov.in/supremecourt/2018/4365/4365_2018_10_43_75208_Order_12-Oct-2026.pdf#page=14)

**Lean.** `the_affidavit_direction_explicitly_includes_wetlands_below_the_atlas_threshold` checks the strict wording of the smaller-site limb for 2.24 hectares and the exact boundary. Other directions determine treatment at or above that boundary.

### 25. The October ground-truthing order also covers other water bodies

The 12 October 2026 order expressly includes other water bodies in the ground-truthing exercise and directs that they be identified and marked in the report. The survey obligation reaches a broader class than the Gazette notification procedure for wetlands. [October 2026 Supreme Court order, paragraphs 6–8](https://api.sci.gov.in/supremecourt/2018/4365/4365_2018_10_43_75208_Order_12-Oct-2026.pdf#page=14)

**Lean.** `the_october_ground_truthing_direction_adds_other_water_bodies` assumes the operative direction and compares a wetland, an otherwise covered water body and an item in neither class. The predicate concerns the survey and reporting direction.

### 26. The affidavit about the method is due before the full survey

The October order grants four months to complete the physical exercise and separately gives four weeks for affidavits describing the mode and method. Waiting to report until every field check was complete would omit the earlier obligation. The 2 and 9 December records checked for this pass contain listing directions. [October 2026 Supreme Court order, paragraphs 5 and 7–8](https://api.sci.gov.in/supremecourt/2018/4365/4365_2018_10_43_75208_Order_12-Oct-2026.pdf#page=13) · [2 December order](https://www.sci.gov.in/sci-get-pdf/?diary_no=43652018&from=latest_judgements_order&order_date=2026-12-02&type=o#page=8) · [9 December order](https://www.sci.gov.in/sci-get-pdf/?diary_no=173462000&from=latest_judgements_order&order_date=2026-12-09&type=o#page=8)

**Lean.** `the_october_order_requires_the_method_affidavit_before_the_completion_target` uses the ordinary calendar targets of 9 November 2026 and 12 February 2027 from the 12 October order. It compares those targets and assumes no later variation for the application at issue.

### 27. Karnataka's two matching totals leave both a numerical difference and a supporting-record gap

The October order quotes Karnataka's affidavit with 14,936 sites in the Ministry data and 14,355 each for ground truthing and available boundary demarcation data. The Court observed that supporting documents and methods had not accompanied the affidavit and directed the State to provide them within four weeks. Matching reported counts do not establish either full inventory coverage or the underlying verification method. [October 2026 Supreme Court order, paragraphs 1–2](https://api.sci.gov.in/supremecourt/2018/4365/4365_2018_10_43_75208_Order_12-Oct-2026.pdf#page=9)

**Lean.** `equal_karnataka_progress_counts_still_leave_both_a_coverage_difference_and_an_evidence_gap` checks the equality of the two reported totals, the numerical difference of 581, and the Court's premise about missing records. It assumes no site-by-site pairing.

### 28. Tamil Nadu's note illustrates why an overlay and a revenue check need separate fields

The October order reproduced the State's description of cadastral overlay for 15,029 water bodies and completed revenue survey verification for 9,202, then directed States to undertake similar physical work in accordance with Rule 7(1). A dashboard that treats overlay completion as revenue verification would report a different figure from the State's own note. [October 2026 Supreme Court order, Tamil Nadu note and paragraph 5](https://api.sci.gov.in/supremecourt/2018/4365/4365_2018_10_43_75208_Order_12-Oct-2026.pdf#page=12)

**Lean.** `the_tamil_nadu_note_reports_different_counts_for_overlay_and_revenue_verification` checks the stated difference of 5,827. It treats the counts as the State's reported process totals and establishes no individual site status.

### 29. The proposed national identification note has a timetable distinct from the hearings

In November the Court gave counsel two weeks to produce a tentative note for a uniform policy, with possible State variations. The 2 December order made the Balakrishnan case the main matter and relisted it. The 9 December order listed the matter for 16 December. The operative policy and accepted outline would require their own court record. [16 November order, paragraph 3](https://www.sci.gov.in/sci-get-pdf/?diary_no=43652018&from=latest_judgements_order&order_date=2026-11-16&type=o#page=18) · [2 December order](https://www.sci.gov.in/sci-get-pdf/?diary_no=43652018&from=latest_judgements_order&order_date=2026-12-02&type=o#page=8) · [9 December order](https://www.sci.gov.in/sci-get-pdf/?diary_no=173462000&from=latest_judgements_order&order_date=2026-12-09&type=o#page=8)

**Lean.** `the_two_week_policy_note_target_precedes_each_of_the_december_listings` checks the order of the printed meeting dates against the ordinary two-week target from 16 November. It supplies no conclusion about when a note was filed or accepted.

## State notification and administrative records

### 30. A Goa draft expressly states a pending-decision construction safeguard

The March 2023 Goa draft for Said Parra Lake contains an ownership status quo direction and language withholding permanent construction in the draft-notified wetland pending the final decision. This shows why reviewing the status label alone can miss a restriction expressly framed for the pending period. The finding records the printed draft provision and leaves its legal effect in an individual case to the applicable instruments. [Goa Gazette, 31 March 2023, Said Parra Lake draft, paragraph 11](https://www.goa.gov.in/wp-content/uploads/2023/04/Wetland-notifications.pdf#page=2)

**Lean.** `the_goa_draft_itself_contains_a_pending_decision_construction_safeguard` checks the period the draft describes under stipulated publication and final decision status.

### 31. A Goa corrigendum prints two different consultation periods

The June 2023 corrigendum for Betal Lake and Karmale Lake says the draft will be considered after 60 days from public availability of that Gazette. It also provides a 45-day extension for the two drafts measured from public availability of that same Gazette and links objections to the period specified. The two periods cannot be used interchangeably when validating the consultation record. [Goa Gazette, 30 June 2023, Corrigendum No. 11-2/GSWA/2023-2024/Pub./447](https://goaprintingpress.gov.in/downloads/2324/2324-13-SII-OG-0.pdf#page=6)

**Lean.** `the_goa_corrigendum_contains_two_materially_different_periods` assumes that the public availability date is the common starting point. It checks that day 50 falls after the extension period and before the stated consideration period expires.

### 32. Uttar Pradesh Gazette metadata can label a draft as a completed designation

The corpus subject for the Karanpur instrument says the area has been declared a wetland. The issuing Gazette says the Governor proposes to issue the draft and expressly invites public objections within 60 days. All 27 Uttar Pradesh records flagged by this check have draft language in their Gazette PDFs, including the earlier Bhaghar Jheel draft. The final Bhaghar Jheel Gazette expressly records the preceding draft and then declares the wetland from publication. [Karanpur Gazette, English notice](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-03-23.c_202604091503000328/pdf/#page=4) · [Pinned Karanpur metadata](https://github.com/lexifina/india-law/blob/a53f391f0aa24e9c4a8ef69dd46a0ca7ad28f786/states/uttar-pradesh/gazette/2026/03/23/uttarpradesh-extraordinary-c-202604091503000328.md) · [Bhaghar Jheel draft Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2025-12-03.c_202602121506217132/pdf/#page=7) · [Bhaghar Jheel final Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-04-29.c_202605231604507219/pdf/#page=7)

**Lean.** `the_karanpur_metadata_label_disagrees_with_the_draft_instrument` encodes the repository subject and operative Gazette wording. It concerns this instrument's status and assumes no facts about separate subsequent notices.

### 33. Bhaghar Jheel's local schedule places some construction in two categories

Schedule III of the final notification lists construction activities other than boat jetties under prohibited activities. It also lists certain roads and public projects including construction under regulated activities. A covered public construction project can therefore match both descriptions. For permanent construction within the central Rule 4(2)(vi) restriction, the separate central omission procedure remains material. [Bhaghar Jheel Gazette, Schedule III](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-04-29.c_202605231604507219/pdf/#page=10) · [2017 Rules, Rule 4](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=9)

**Lean.** `a_public_construction_project_can_match_both_bhaghar_schedule_entries` stipulates a covered public project involving construction other than a boat jetty. It checks literal membership in both local entries. The theorem gives no permission and resolves no priority between the entries.

### 34. The Bhaghar Jheel note for earlier construction does not settle other applicable restrictions

Schedule III states that earlier construction will face no adverse effect under the final notification. That date follows the 2017 court directions and the March 2022 memorandum for mapped wetlands. Where an earlier, independent protection applies, the State schedule's note leaves its effect to be assessed separately. [Bhaghar Jheel Gazette, Schedule III](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-04-29.c_202605231604507219/pdf/#page=10) · [March 2022 Ministry memorandum](https://www.moef.gov.in/uploads/2022/03/Reiteration-OM_Protection-of-Wetlands_08032022.pdf)

**Lean.** `the_bhaghar_local_saving_can_coexist_with_an_independent_rule_four_constraint` assumes construction predates the final notice and the independent mapped-wetland protection applies. It checks that the two predicates can both hold. It stipulates the map status without determining it for the site.

### 35. Bhaghar Jheel's district recommendation is distinct from the State grant

Schedule III of the final notice allows the Uttar Pradesh State Wetland Authority to grant permission for regulated activity in the wetland and its zone of influence on a District Wetland Committee recommendation where required. A recorded recommendation cannot be substituted for the State grant. [Bhaghar Jheel Gazette, Schedule III](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-04-29.c_202605231604507219/pdf/#page=10)

**Lean.** `the_district_recommendation_is_not_the_bhaghar_state_authority_permission` assumes the recommendation route applies. It checks whether the record has the State grant in addition to the recommendation.

### 36. Karnataka's grievance order calls its four-member roster technical

The Karnataka notice dated 20 February 2024 and published on 13 March has operative words constituting a Grievance Committee and assigns hearing and forwarding of public grievances. The sentence introducing the four-member roster calls it the Technical Committee. The immediately preceding Gazette instrument creates a separate technical committee. The labels can lead an indexer or reader to attach the grievance roster to the wrong instrument. [Karnataka Gazette, physical pages 27–29](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2024-03-13.7051/pdf/#page=28) · [2017 Rules, Rule 5(6)](https://indianwetlands.in/uploads/Wetlands2017.pdf#page=12)

**Lean.** `the_karnataka_grievance_order_labels_the_four_member_roster_as_technical` checks the stated labels and the size of the roster. It takes the operative and functional wording from the Gazette.

## Reproduction and coverage

The nationwide pass scans the pinned 96,813-text inventory. The source checks include the original national rules, later guidance, court directions and State Gazette instruments. Individual wetland notification and clearance histories can require additional map, recommendation, objection and publication records. In particular, a draft and a final notice can establish their own stage but cannot by themselves establish the date on which the Wetlands Authority recommended publication.

Download the PDFs in [sources.csv](data/wetlands-management-and-review/sources.csv). Extract each PDF's text beside the PDF with `--- PDF N ---` page delimiters using physical page numbers starting at one. Run the scanner with the pinned corpus, the PDF and text directory, the data directory and an output directory. The layout observations identify passages checked on the PDF pages. The status scan looks for explicit English draft and final wording in Uttar Pradesh Extraordinary Gazette records, using the pinned corpus subjects as inputs.

```sh
python vulnerabilities/tools/scan_wetlands_management_and_review.py \
  /path/to/india-corpus /path/to/sources \
  vulnerabilities/data/wetlands-management-and-review /path/to/results
```

[Source checks](data/wetlands-management-and-review/checked-anchors.csv) · [Numbered provisions](data/wetlands-management-and-review/numbered-units.csv) · [Layout observations](data/wetlands-management-and-review/manual-evidence.csv) · [Corpus coverage](data/wetlands-management-and-review/corpus-coverage.csv) · [Corpus hits](data/wetlands-management-and-review/corpus-mentions.csv) · [Notice status check](data/wetlands-management-and-review/state-notice-status.csv)
