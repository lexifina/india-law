# Wildlife permissions and Eco-Sensitive Zones

This pass follows protected-area permissions, Eco-Sensitive Zone (ESZ) restrictions and the wildlife registration and licensing rules. It compares published instruments through 9 December 2026 using Global Law's checks for missing cross-references, amendment history, inconsistent deadlines, overlapping jurisdiction and scope changes. The nationwide text screen identifies material for review. The legal findings use the Gazette, Ministry guidance and Supreme Court orders. [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Source manifest](data/wildlife-permissions-and-eco-sensitive-zones/sources.csv)

Each Lean theorem checks the consequences of stated inputs. The official documents establish the rules transcribed into those inputs, and the examples establish no facts about individual permit decisions. [Lean module](lean/IndiaWildlifePermissionsAndEcoSensitiveZones.lean)

## Protected areas and permissions

### 1. A sanctuary declaration of intention activates the section 29 safeguard

Section 18A(1) applies specified protections after the State publishes a notice of intention to constitute a sanctuary under section 18(1). The Ministry's guidance expressly includes section 29 activities covered during this period. A screening record that recognizes protected status only after the final notification can omit this consultation step. [Standing Committee guidance, paragraph 1.1](https://cpc.parivesh.nic.in/writereaddata/Final_Guidelines_NBWL_recomme_for_PA.pdf#page=3)

**Lean.** `a_sanctuary_intention_notice_activates_the_section_twenty_nine_screen` assumes an applicable section 18(1) notice and an activity covered by section 29. It checks the result when the final declaration is pending and compares it with a case where neither notification has issued.

### 2. The 2022 amendment brought forward protection at proposed national parks

Section 35(3A), effective on 1 April 2023, applies sections 27 to 33A as soon as the State declares its intention under section 35(1). The pending publication of the final section 35(4) notification leaves those safeguards in place. The Ministry applies this specifically to activities within section 29. [2022 Amendment Act, section 14](https://prsindia.org/files/bills_acts/acts_parliament/2022/The%20Wild%20Life%20%28Protection%29%20Amendment%20Act%2C%202022.pdf#page=4) · [Commencement Gazette](https://egazette.gov.in/WriteReadData/2023/244623.pdf) · [Standing Committee guidance, paragraph 1.2](https://cpc.parivesh.nic.in/writereaddata/Final_Guidelines_NBWL_recomme_for_PA.pdf#page=3)

**Lean.** `a_national_park_intention_notice_can_trigger_section_twenty_nine_without_final_status` assumes the activity is of a kind covered by section 29. It checks the effect of the amendment and a valid notice while final status is pending.

### 3. Park notification and settlement of community rights have separate safeguards

Section 35(3B) directs the State to make alternative arrangements for fuel, fodder and other forest produce while affected persons' rights remain unsettled. The duty is tied to rights evidenced by government records and the specified settlement provisions. Applying the interim restrictions without accounting for that duty leaves out part of the amendment. [2022 Amendment Act, section 14](https://prsindia.org/files/bills_acts/acts_parliament/2022/The%20Wild%20Life%20%28Protection%29%20Amendment%20Act%2C%202022.pdf#page=4)

**Lean.** `the_proposed_park_safeguard_continues_while_recognised_rights_remain_unsettled` assumes a covered park proposal and a recorded right of an affected person. It checks the outstanding duty before and after settlement under the cited provisions.

### 4. State authorisation and National Board consultation leave a permit decision outstanding

For activity within sections 29 or 35(6), the Chief Wild Life Warden grants the permit with the required State authorisation following consultation with the National Board for Wild Life (NBWL). The guidance describes the Board's review and earlier State-level stages. Completing the consultation and obtaining State authorisation still leaves the Warden's permit outstanding. [Wild Life Act, sections 29 and 35](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_16_18_00007_197253_1517807324579&filename=a1972-53.pdf&type=actfile#page=22) · [Standing Committee guidance, paragraphs 1.1–1.2 and 3](https://cpc.parivesh.nic.in/writereaddata/Final_Guidelines_NBWL_recomme_for_PA.pdf#page=3)

**Lean.** `consultation_and_state_authorisation_do_not_supply_the_wardens_permit` assumes a covered activity and tests combinations of consultation, State authorisation and the Warden's permit. Each is an independent input.

### 5. Prior Board approval covers government-run commercial tourist lodges

The amended proviso to section 33(a) expressly includes government lodges used for commercial purposes. The Ministry applies the safeguard to sanctuaries and, through the relevant cross-references, national parks and the areas covered by notices of intention. Government operation leaves the prior-approval requirement in place for the commercial lodge described in the section. [2022 Amendment Act, section 12](https://prsindia.org/files/bills_acts/acts_parliament/2022/The%20Wild%20Life%20%28Protection%29%20Amendment%20Act%2C%202022.pdf#page=4) · [Standing Committee guidance, paragraph 1.3](https://cpc.parivesh.nic.in/writereaddata/Final_Guidelines_NBWL_recomme_for_PA.pdf#page=4)

**Lean.** `government_and_private_commercial_lodges_both_need_prior_board_approval` assumes a commercial tourist lodge in a covered area and checks that either ownership status triggers the same requirement.

### 6. A tiger reserve boundary change requires two national decisions

The Ministry distinguishes a National Board recommendation for a sanctuary or national park boundary alteration from the requirements for a tiger reserve. Section 38W calls for a National Tiger Conservation Authority (NTCA) recommendation and NBWL approval. Substituting either decision for the pair loses a safeguard. [Standing Committee guidance, paragraph 1.5](https://cpc.parivesh.nic.in/writereaddata/Final_Guidelines_NBWL_recomme_for_PA.pdf#page=4)

**Lean.** `changing_a_tiger_reserve_boundary_requires_both_decisions` checks that the two section 38W inputs are jointly required in the covered boundary-change case. The theorem concerns those inputs and leaves any separately applicable court directions to source review.

### 7. The linking-area public-interest route still needs advice and approval

Section 38O(1)(g) covers ecologically unsustainable uses involving prescribed diversions in tiger reserves or areas linking protected areas or tiger reserves. For the public-interest route, the Ministry still identifies the NTCA's advice and the NBWL's approval. A public-interest finding alone leaves both review steps outstanding. [Standing Committee guidance, paragraph 1.4](https://cpc.parivesh.nic.in/writereaddata/Final_Guidelines_NBWL_recomme_for_PA.pdf#page=4) · [Ministry handbook, paragraph 11.5](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_16_18_00008_198069_1517807325332&filename=8.pdf&type=regulation#page=88)

**Lean.** `public_interest_alone_does_not_clear_a_covered_linking_area_diversion` assumes the use and area are within section 38O(1)(g). It checks the combination of public interest, authority advice and Board approval.

### 8. The ESZ referral rule can apply inside a conservation or community reserve

Paragraph 4 of the guidance ordinarily leaves conservation and community reserve projects outside Standing Committee review on that designation alone. It expressly applies paragraph 1.6 where those reserves form part of an ESZ. The reviewing office must check the ESZ rule independently. [Standing Committee guidance, paragraphs 1.6 and 4](https://cpc.parivesh.nic.in/writereaddata/Final_Guidelines_NBWL_recomme_for_PA.pdf#page=5) · [Paragraph 4](https://cpc.parivesh.nic.in/writereaddata/Final_Guidelines_NBWL_recomme_for_PA.pdf#page=8)

**Lean.** `an_independent_esz_trigger_still_applies_in_a_conservation_or_community_reserve` checks the outcome for a covered ESZ project and one without that trigger in the case described by paragraph 4.

### 9. A survey can trigger the full protected-area approval process

The Ministry distinguishes entry for survey or investigation from survey work involving an activity covered by section 29 or 35(6). For the covered work, it requires the full procedure and Standing Committee consideration. Treating habitat-affecting survey work as an entry-only request would omit that review. [Standing Committee guidance, paragraph 5](https://cpc.parivesh.nic.in/writereaddata/Final_Guidelines_NBWL_recomme_for_PA.pdf#page=8)

**Lean.** `calling_a_covered_activity_a_survey_does_not_remove_the_full_procedure` assumes an activity is within section 29 or 35(6). It checks whether changing its administrative description changes the modeled review requirement.

### 10. The additional accredited biodiversity report uses a strict area threshold

Paragraph 9 calls for an accredited biodiversity impact assessment for proposed use of more than 50 hectares within a sanctuary or national park. The measure is the area inside the protected area. Treating 50 hectares as inclusive or reading area from the overall project footprint can misapply this particular requirement. [Standing Committee guidance, paragraph 9](https://cpc.parivesh.nic.in/writereaddata/Final_Guidelines_NBWL_recomme_for_PA.pdf#page=10)

**Lean.** `exactly_fifty_hectares_is_outside_the_guidance_trigger_for_the_additional_report` tests 50 and 51 hectares of proposed use within the protected area. The threshold concerns this additional report.

### 11. Linear infrastructure proposals require a passage plan prepared with the Warden

Paragraph 6 calls for an animal passage plan for a linear infrastructure project through wildlife habitat. The user agency must prepare it in consultation with the Chief Wild Life Warden and submit it with the proposal. An ordinary proposal record supplies no evidence that either safeguard was met. [Standing Committee guidance, paragraph 6](https://cpc.parivesh.nic.in/writereaddata/Final_Guidelines_NBWL_recomme_for_PA.pdf#page=9)

**Lean.** `the_linear_project_plan_needs_both_submission_and_warden_consultation` assumes the project is within paragraph 6. It checks combinations with a missing plan or missing consultation.

## Eco-Sensitive Zones and tiger reserves

### 12. The general one-kilometre rule and the wider referral screen can coexist

Paragraph 1.6 applies a Standing Committee approval screen to listed environmental assessment projects and specified railway activity inside a notified ESZ or within ten kilometres of the national park or sanctuary if the ESZ is unnotified. The Court's general one-kilometre default concerns activity regulation. Using the default as the boundary of the Ministry's separate referral screen can miss covered projects. [Standing Committee guidance, paragraph 1.6](https://cpc.parivesh.nic.in/writereaddata/Final_Guidelines_NBWL_recomme_for_PA.pdf#page=5) · [Supreme Court order, 23 July 2025, paragraphs 4–6](https://api.sci.gov.in/supremecourt/1995/2997/2997_1995_1_811_62587_Order_23-Jul-2025.pdf#page=20)

**Lean.** `referral_guidance_can_apply_beyond_the_courts_general_one_kilometre_default` assumes the ordinary unnotified case and places a covered project three kilometres from a protected area. It verifies the scope difference and checks the project category as a separate input.

### 13. The January 2026 minutes describe a distinct limit on placing ESZ proposals on the agenda

The Chair directed that proposals falling in an ESZ should ordinarily await publication of the draft or final notification before being put on the Standing Committee's agenda. The published minutes allow exceptional or extraordinary cases individually, with the Chair's permission. Triggering the Ministry's referral screen leaves this agenda step to be considered separately. [Minutes of the 88th Standing Committee meeting, 19 January 2026, page 121](https://parivesh.nic.in/publicdocument/NBWL_MOM_DOCUMENT/MOM_WL_MoM_NBWL_134048_2026_MOM_NBWL_CATEGORY_NEW.pdf#page=121)

**Lean.** `an_unpublished_zone_proposal_needs_the_exceptional_agenda_route_in_the_minutes` models the recorded direction for an affected proposal and tests whether an exceptional case and the Chair's permission are both present. It concerns placement on the agenda.

### 14. The Court qualified the general default by notices, proposals and certain boundaries

In April 2023 the Court modified the general direction for qualifying draft or final ESZs and proposals received by the Ministry, with a separate qualification for parks or sanctuaries on interstate or common boundaries. The July 2025 order explains how draft limits and proposals affect ordinary regulation. The source of the applicable boundary therefore matters even before final publication. [Supreme Court judgment, 26 April 2023, paragraphs 61–64](https://api.sci.gov.in/supremecourt/1995/2997/2997_1995_8_1501_43924_Judgement_26-Apr-2023.pdf#page=50) · [Supreme Court order, 23 July 2025, paragraphs 4–6](https://api.sci.gov.in/supremecourt/1995/2997/2997_1995_1_811_62587_Order_23-Jul-2025.pdf#page=20)

**Lean.** `the_general_default_is_conditional_on_publication_proposal_and_boundary_status` checks whether the ordinary default applies under those modeled inputs. The applicable limits of any individual notification or proposal are source facts.

### 15. The final ESZ notice has a thirty-day period before it is given effect

Paragraph 62 of the April 2023 judgment directs that a final notification under Rule 5(3)(d) should be held from effect for 30 days from issuance. Paragraph 63 separately permits an aggrieved person to approach the Supreme Court by application in the existing proceedings. Recording the issuance date as the effective date would erase the stated waiting period. [Supreme Court judgment, 26 April 2023, paragraphs 62–63](https://api.sci.gov.in/supremecourt/1995/2997/2997_1995_8_1501_43924_Judgement_26-Apr-2023.pdf#page=50)

**Lean.** `the_court_keeps_the_final_notice_from_taking_effect_for_the_thirty_day_period` takes elapsed days since issuance as input. It checks one point inside and one point outside the period, independent of other effective-date conditions or any order in the individual case.

### 16. The mining restriction covers the notified zone and the independent buffer

The 28 April 2023 order clarified that mining is prohibited throughout a notified ESZ even where it extends beyond one kilometre. The independent kilometre applies where the ESZ is narrower. The July 2025 order preserves the mining restriction while discussing the different rules for ordinary activity. [Supreme Court judgment, 28 April 2023, paragraphs 22–25](https://api.sci.gov.in/supremecourt/1995/2997/2997_1995_8_55_44035_Judgement_28-Apr-2023.pdf#page=10) · [Supreme Court order, 23 July 2025, paragraph 6](https://api.sci.gov.in/supremecourt/1995/2997/2997_1995_1_811_62587_Order_23-Jul-2025.pdf#page=21)

**Lean.** `the_mining_bar_covers_both_a_wider_notified_zone_and_the_independent_floor` tests the two restrictions on abstract distances and membership in the applicable ESZ. No individual project's location or decision is assumed.

### 17. Tiger reserve ESZs have to include the buffer and fringe

In November 2025 the Supreme Court gave states one year to notify ESZs around all tiger reserves, including buffer and fringe areas. It approved the 2018 Ministry letter and specified the 2011 safeguards as a minimum. An ESZ record that covers a sanctuary or national park alone can miss land in the judgment's required scope. The one-year instruction is recorded here as a judicial direction, with compliance depending on the publication and order history of the reserve. [Supreme Court judgment, 17 November 2025, paragraphs 47.1.1–47.1.5](https://api.sci.gov.in/supremecourt/1995/2997/2997_1995_1_1501_66003_Judgement_17-Nov-2025.pdf#page=59)

**Lean.** `a_tiger_reserve_zone_omitting_its_buffer_or_fringe_misses_the_courts_minimum` assumes the applicable buffer and fringe have already been identified. It checks coverage of both and treats actual boundary and notification records as separate evidence.

### 18. Suitable land alone does not satisfy the tiger safari siting directions

The judgment excludes core or critical tiger habitat. In the buffer it addresses non-forest or degraded forest land and expressly excludes corridors. The broad description of a site as buffer land leaves the land classification and corridor exclusions to be checked. [Supreme Court judgment, 17 November 2025, paragraph 45](https://api.sci.gov.in/supremecourt/1995/2997/2997_1995_1_1501_66003_Judgement_17-Nov-2025.pdf#page=56)

**Lean.** `the_safari_site_conditions_exclude_core_and_corridor_even_with_qualifying_land` uses hypothetical site classifications. It checks that satisfying a land category leaves the two exclusions in force.

### 19. Rescue facilities and enclosure approval are separate safari safeguards

The Court also requires association with a full-fledged rescue and rehabilitation centre and approval of the enclosure design by the Central Zoo Authority. A clearance record that captures the rescue facility alone does not establish the enclosure decision. [Supreme Court judgment, 17 November 2025, paragraphs 45.3 and 46.1.7](https://api.sci.gov.in/supremecourt/1995/2997/2997_1995_1_1501_66003_Judgement_17-Nov-2025.pdf#page=56) · [Paragraph 46.1.7](https://api.sci.gov.in/supremecourt/1995/2997/2997_1995_1_1501_66003_Judgement_17-Nov-2025.pdf#page=58)

**Lean.** `the_safari_facilities_need_both_the_rescue_centre_and_enclosure_approval` checks those two conditions independently for a safari already in the class described by the judgment.

### 20. The resort direction also excludes identified corridors

The Court allows consideration of new eco-friendly resorts in buffer areas and expressly excludes new resorts in identified corridors. The judgment also regulates tourism infrastructure through the ESZ and conservation planning regimes. A buffer classification and a low-impact description leave the corridor issue outstanding. [Supreme Court judgment, 17 November 2025, paragraphs 47.2.3 and 48.1–48.3](https://api.sci.gov.in/supremecourt/1995/2997/2997_1995_1_1501_66003_Judgement_17-Nov-2025.pdf#page=63)

**Lean.** `a_new_eco_friendly_buffer_resort_still_fails_the_identified_corridor_condition` compares two assumed eco-friendly buffer projects with different corridor status. It checks the listed conditions and gives no general development entitlement.

### 21. The Chambal order directs environmental recovery as well as prosecution

In the April 2026 Chambal proceedings, direction E covers seizure, prosecution and confiscation proceedings. Direction F separately mandates time-bound assessment, imposition and recovery of environmental compensation on the Polluter Pays principle. The order addresses Madhya Pradesh, Rajasthan and Uttar Pradesh. A case record limited to prosecution can miss the court-ordered restoration and compensation process. [Supreme Court judgment, 17 April 2026, directions E–F](https://api.sci.gov.in/supremecourt/2026/15656/15656_2026_2_1501_70319_Judgement_17-Apr-2026.pdf#page=20)

**Lean.** `chambal_prosecution_and_polluter_pays_proceedings_are_separate_requirements` assumes the case is within these directions. It checks that recording a prosecution alone leaves the environmental compensation proceeding unaccounted for.

## Scheduled specimens, registration and licensing

### 22. The evidence cut-off for possession and the rules' commencement are different dates

Rule 3 uses commencement of the 2022 Amendment Act to distinguish evidence of earlier acquisition from the documentation required on and after commencement. That date was 1 April 2023. The registration rules commenced on publication on 29 February 2024, which is the date their initial filing period refers to. Applying the filing-period anchor to evidence of acquisition would misclassify some records. [Commencement Gazette](https://egazette.gov.in/WriteReadData/2023/244623.pdf) · [2024 Registration Rules, Gazette masthead and Rule 3](https://egazette.gov.in/WriteReadData/2024/252491.pdf#page=1) · [Rule 3](https://egazette.gov.in/WriteReadData/2024/252491.pdf#page=9)

**Lean.** `the_possession_rule_uses_the_act_commencement_for_evidence_and_the_rules_for_rollout` checks the ordering of the two dates and the evidence branch immediately before and on the Act's commencement.

### 23. The Warden's delegated registration authority is jurisdiction-specific

S.O. 943(E) authorises Chief Wild Life Wardens to perform the Management Authority's section 49M functions and those under its rules within their respective jurisdictions. The delegation names specific functions and a territorial limit. A register that records a Warden as the Management Authority for every Chapter VB decision overstates this notification. [S.O. 943(E), published 29 February 2024](https://egazette.gov.in/WriteReadData/2024/252478.pdf)

**Lean.** `the_wardens_registration_delegation_is_bounded_by_jurisdiction_and_section` checks the two express limits. Any other source of authority would require separate evidence.

### 24. The possession certificate rule points to the fee clause for its inspection report

Rule 3(7) triggers issuance after receiving a report it attributes to Rule 3(2). Rule 3(2) sets the fee. Rule 3(6) produces the Deputy Conservator's physical verification and Form II report. Form II itself points back to Rule 3(6). The birth procedure provides a correctly linked report and certificate in Rule 4(4)–(5). The printed possession citation can therefore break a workflow that tries to locate the inspection step from the certificate clause. [2024 Registration Rules, Rules 3–4](https://egazette.gov.in/WriteReadData/2024/252491.pdf#page=9) · [Form II](https://egazette.gov.in/WriteReadData/2024/252491.pdf#page=12)

**Lean.** `the_possession_certificate_points_to_the_fee_clause_instead_of_the_form_two_report` checks the equality between the literal citation and the fee clause, its mismatch with the report-producing clause, and the match between the report and the form's citation.

### 25. The birth reporting rule omits a class of parent registration certificates

Section 49M(5) obliges a person in possession of a covered specimen to report its offspring. Rule 4(1) expressly identifies a parent certificate under Rule 3(7), even though Rule 4(5) issues an equivalent certificate for an animal registered at birth. Rules 5 and 6 expressly refer to both certificate routes. The statutory birth reporting duty remains relevant to the omitted case. [2022 Amendment Act, section 49M(5)–(6)](https://prsindia.org/files/bills_acts/acts_parliament/2022/The%20Wild%20Life%20%28Protection%29%20Amendment%20Act%2C%202022.pdf#page=10) · [2024 Registration Rules, Rules 4–6](https://egazette.gov.in/WriteReadData/2024/252491.pdf#page=9)

**Lean.** `the_birth_rule_omits_parent_certificates_issued_under_its_own_birth_process` compares the two certificate sources against the literal cross-reference in Rule 4(1). It takes the Act's underlying reporting duty as a premise.

### 26. The death reporting rule sets a veterinary evidence requirement without stating a period

Section 49M(7) imposes the death reporting duty, and subsection (9) assigns the period for death reporting to the rules. Rule 6 requires a report with veterinary post-mortem evidence and gives no numerical period. Rule 4 expressly gives a period for reporting birth. An enforcement or compliance record that applies the birth deadline to death reports would need another authority. [2022 Amendment Act, section 49M(7)–(9)](https://prsindia.org/files/bills_acts/acts_parliament/2022/The%20Wild%20Life%20%28Protection%29%20Amendment%20Act%2C%202022.pdf#page=10) · [2024 Registration Rules, Rules 4 and 6](https://egazette.gov.in/WriteReadData/2024/252491.pdf#page=10)

**Lean.** `the_death_reporting_duty_has_no_numerical_period_in_rule_six` represents the statutory duty as present and the numerical period in Rule 6 as unspecified. It checks the contrast with the specified seven-day birth period. A different binding source could answer the outstanding timing question.

### 27. Rule 10 gives sixty days for a registration appeal but leaves the start unstated

Rule 9 calls for a written, signed and dated order. Rule 10 gives someone aggrieved by refusal or cancellation a sixty-day appeal to the Central Government without expressly choosing the event that starts the period. A decision can be signed and communicated on different days. The choice matters to a timeliness decision. [2024 Registration Rules, Rules 9–10](https://egazette.gov.in/WriteReadData/2024/252491.pdf#page=10)

**Lean.** `signing_and_communication_can_produce_different_sixty_day_appeal_results` assumes signing on day zero, communication on day ten and an appeal on day 65. It checks both readings without deciding which applies to a real appeal.

### 28. Schedule IV registration and breeding provisions have a domestic overlap rule

Section 49R directs readers to the applicable Schedule I or II provisions and expressly disapplies sections 49M, 49N and 49-O where the same species is also listed in Schedule IV. The registration rule's definition already refers to Schedule IV. Reading that definition without the Act's overlap rule could put a dual-listed species into the wrong domestic procedure. [2022 Amendment Act, section 49R](https://prsindia.org/files/bills_acts/acts_parliament/2022/The%20Wild%20Life%20%28Protection%29%20Amendment%20Act%2C%202022.pdf#page=11) · [2024 Registration Rules, Rule 2](https://egazette.gov.in/WriteReadData/2024/252491.pdf#page=9)

**Lean.** `the_three_cites_domestic_sections_drop_out_for_a_dual_listed_species` stipulates list membership and evaluates the three-section exclusion. It does not classify any particular species or resolve other Chapter VB obligations.

### 29. A possession certificate leaves the separate Appendix I breeding licence outstanding

Sections 49N and 49-O and the 2023 Breeders of Species Licence Rules establish a separate licence. Rule 7(1)(a) of the registration rules expressly carries that requirement forward for registered keepers. A record with only a possession certificate leaves the breeding licence outstanding. [2022 Amendment Act, sections 49N and 49-O](https://prsindia.org/files/bills_acts/acts_parliament/2022/The%20Wild%20Life%20%28Protection%29%20Amendment%20Act%2C%202022.pdf#page=10) · [Breeders Rules, Rules 3 and 7](https://egazette.gov.in/WriteReadData/2023/245505.pdf#page=8) · [2024 Registration Rules, Rule 7](https://egazette.gov.in/WriteReadData/2024/252491.pdf#page=10)

**Lean.** `possession_registration_cannot_supply_the_separate_appendix_one_breeding_licence` assumes that the registration and licensing regimes both apply, including the absence of a section 49R overlap. It checks that the possession certificate leaves the licensing condition outstanding.

### 30. The introduction-from-sea application clause names one of the Act's two appendices

Section 49L(1) requires a prior certificate for Schedule IV Appendix I or II. Its scientific condition appears in subsection (2). Rule 7(1) of the 2023 International Trade Rules expressly describes the application for Appendix I, leaving the Appendix II application unaddressed by that clause. The statutory certificate requirement still applies. [2022 Amendment Act, section 49L](https://prsindia.org/files/bills_acts/acts_parliament/2022/The%20Wild%20Life%20%28Protection%29%20Amendment%20Act%2C%202022.pdf#page=9) · [2023 International Trade Rules, Rule 7](https://egazette.gov.in/WriteReadData/2023/250841.pdf#page=16)

**Lean.** `the_introduction_from_sea_application_clause_omits_appendix_two` compares the two enumerated sets. It checks the missed case in the rule's literal application wording.

### 31. The introduction-from-sea decision deadline can run out before the scientific advice is due

Rule 7(3) allows up to fifteen days from the application to request scientific advice. Rule 7(4) gives the Scientific Authority up to thirty days after receipt of the request. Rule 7(5) prints a fifteen-day decision period measured from receipt of the application. Using each permitted step's full period can put the advice beyond the printed decision deadline. Section 49L(2) makes positive scientific advice a prerequisite to granting the certificate. [2023 International Trade Rules, Rule 7(3)–(5)](https://egazette.gov.in/WriteReadData/2023/250841.pdf#page=16) · [2022 Amendment Act, section 49L(2)](https://prsindia.org/files/bills_acts/acts_parliament/2022/The%20Wild%20Life%20%28Protection%29%20Amendment%20Act%2C%202022.pdf#page=9)

**Lean.** `using_the_printed_referral_and_advice_periods_can_push_advice_past_the_decision_deadline` assumes immediate delivery on referral and permitted use of both review periods. It proves that the advice can arrive on day 45 while the decision period ends on day 15. The statute supplies the dependency between the two.

### 32. The pre-convention certificate involves two distinct dates

Rule 4 of the Scheduled Specimen (Conditions and Procedure for exemption) Rules describes the application for a specimen acquired before commencement of the 2022 amendment. For the certificate, the Authority must also verify that the prescribed sourcing or possession date precedes first inclusion of the species in the Appendices. An acquisition record dated before the Indian amendment does not by itself establish the Convention comparison date. [2024 Exemption Rules, Rule 4](https://egazette.gov.in/WriteReadData/2024/252448.pdf#page=21)

**Lean.** `earlier_acquisition_alone_cannot_establish_the_pre_convention_date_condition` stipulates pre-amendment acquisition. It checks the outcome with and without the independent date relationship required by Rule 4.

### 33. The export decision clause leaves an explicit timing gap where a scientific study already exists

Rule 4(2) of the 2023 International Trade Rules calls for a referral for Appendix I or II specimens where non-detriment studies have yet to be carried out. Rule 4(4) starts a fifteen-day consideration period on receipt of Rule 4(3) advice, or on application receipt for Appendix III. If a study exists and no fresh advice issues under Rule 4(3), neither express clock covers that scenario for Appendix I or II. The finding concerns the printed clock and leaves applicable scientific standards in place. [2023 International Trade Rules, Rule 4(2)–(4)](https://egazette.gov.in/WriteReadData/2023/250841.pdf#page=15)

**Lean.** `a_prior_study_does_not_supply_either_express_export_clock_trigger_for_appendix_two` assumes the study exists and no fresh Rule 4(3) advice arrives. It checks both printed triggers and compares the result with cases where either trigger is satisfied.

### 34. The breeder appeal rule points to cancellation, while the Act and form also name refusal

Section 49-O(4) provides a State appeal from refusal or cancellation. Rule 10 points to orders under Rule 8, the cancellation rule. Form V, which Rule 10 cites, expressly asks for the reasons for cancellation or refusal. That internal inconsistency matters when an appeal is being classified. The statute's refusal appeal remains express. [2022 Amendment Act, section 49-O(4)](https://prsindia.org/files/bills_acts/acts_parliament/2022/The%20Wild%20Life%20%28Protection%29%20Amendment%20Act%2C%202022.pdf#page=11) · [2023 Breeders Rules, Rules 8–10](https://egazette.gov.in/WriteReadData/2023/245505.pdf#page=9) · [Form V](https://egazette.gov.in/WriteReadData/2023/245505.pdf#page=13)

**Lean.** `the_breeder_act_grants_a_refusal_appeal_that_the_rule_ten_reference_does_not_name` checks that a refusal alone is within the Act and Form V but outside the wording of the cited cancellation rule. It also checks that cancellation is described by the Act and Rule 10.

## Reproduction and coverage

The nationwide screen uses the same pinned 96,813-text inventory as the other targeted passes. The mechanical results record document paths, dates and reference counts. The principal 1972 Act and the applicable later Gazettes and court orders were checked from publisher sources to supplement that inventory. The selected documents support this pass's rule comparisons. Individual ESZ and clearance histories require the relevant State and Ministry records and any subsequent orders in the proceedings.

Download the documents in [sources.csv](data/wildlife-permissions-and-eco-sensitive-zones/sources.csv). Extract each PDF's text beside the PDF with `--- PDF N ---` page headings, using physical page numbers starting at one. Keep the source files unchanged to preserve their manifest checksums. The signed Act copy contains raster pages, which use separate visual observations. Run the scanner with the pinned corpus checkout, source directory, audit data directory and output directory.

```sh
python vulnerabilities/tools/scan_wildlife_permissions_and_eco_sensitive_zones.py \
  /path/to/india-corpus /path/to/sources \
  vulnerabilities/data/wildlife-permissions-and-eco-sensitive-zones /path/to/results
```

[Searchable source checks](data/wildlife-permissions-and-eco-sensitive-zones/checked-anchors.csv) · [Numbered provisions](data/wildlife-permissions-and-eco-sensitive-zones/numbered-units.csv) · [Visual source observations](data/wildlife-permissions-and-eco-sensitive-zones/manual-evidence.csv) · [Corpus coverage](data/wildlife-permissions-and-eco-sensitive-zones/corpus-coverage.csv) · [Corpus hits](data/wildlife-permissions-and-eco-sensitive-zones/corpus-mentions.csv)
