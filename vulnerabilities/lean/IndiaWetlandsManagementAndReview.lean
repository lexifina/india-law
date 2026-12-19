import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaWetlandsManagementAndReview

-- Transcribed calendar dates are encoded as YYYYMMDD.
private def rules2017Publication : Nat := 20170926

private def preSupersessionMatterSaved (matterDate : Nat) : Prop :=
  matterDate < rules2017Publication

theorem the_supersession_clause_preserves_earlier_acts_and_omissions :
    preSupersessionMatterSaved 20170925 ∧ ¬ preSupersessionMatterSaved 20170927 := by
  unfold preSupersessionMatterSaved rules2017Publication
  decide

private def ordinaryRule3Coverage
    (ramsar domesticallyNotified overlappingExclusion : Bool) : Prop :=
  (ramsar = true ∨ domesticallyNotified = true) ∧ overlappingExclusion = false

theorem ramsar_designation_and_domestic_notification_are_distinct_rule_three_triggers :
    ordinaryRule3Coverage true false false ∧ ordinaryRule3Coverage false true false ∧
    ¬ ordinaryRule3Coverage false false false := by
  unfold ordinaryRule3Coverage
  decide

private def specificallyConstructedPurposeExclusion
    (humanMade builtForListedPurpose : Bool) : Prop :=
  humanMade = true ∧ builtForListedPurpose = true

theorem a_natural_water_body_later_used_for_a_listed_purpose_does_not_meet_the_construction_exclusion :
    specificallyConstructedPurposeExclusion true true ∧
    ¬ specificallyConstructedPurposeExclusion false true ∧
    ¬ specificallyConstructedPurposeExclusion true false := by
  unfold specificallyConstructedPurposeExclusion
  decide

theorem the_overlap_proviso_can_apply_to_one_part_without_removing_the_other_part :
    ¬ ordinaryRule3Coverage true false true ∧ ordinaryRule3Coverage true false false := by
  unfold ordinaryRule3Coverage
  decide

private def constructionDistanceMetres : Nat := 50
private def referencePeriodYears : Nat := 10
private def usesRule4Reference (endDate : Nat) (lookback distance : Nat) : Prop :=
  endDate = rules2017Publication ∧ lookback = referencePeriodYears ∧
  distance = constructionDistanceMetres

theorem the_permanent_construction_measure_is_tied_to_the_rules_commencement :
    usesRule4Reference 20170926 10 50 ∧ ¬ usesRule4Reference 20261012 10 50 ∧
    ¬ usesRule4Reference 20170926 10 60 := by
  unfold usesRule4Reference rules2017Publication referencePeriodYears constructionDistanceMetres
  decide

private def rule4OmissionApproved
    (authorityRecommendation stateOrTerritoryProposal centralDecision : Bool) : Prop :=
  authorityRecommendation = true ∧ stateOrTerritoryProposal = true ∧ centralDecision = true

theorem a_state_recommendation_and_proposal_leave_the_central_omission_decision_outstanding :
    rule4OmissionApproved true true true ∧ ¬ rule4OmissionApproved true true false := by
  unfold rule4OmissionApproved
  decide

private def canRemainInWiseUsePlan (rightRecorded compatibleWithEcologicalCharacter : Bool) : Prop :=
  rightRecorded = true ∧ compatibleWithEcologicalCharacter = true

theorem recording_a_pre_existing_right_does_not_settle_wise_use_compatibility :
    canRemainInWiseUsePlan true true ∧ ¬ canRemainInWiseUsePlan true false := by
  unfold canRemainInWiseUsePlan
  decide

private def allWetlandsListMonths : Nat := 3
private def notificationCandidateListMonths : Nat := 6
private def digitalInventoryMonths : Nat := 12

theorem the_full_state_list_candidate_list_and_digital_inventory_have_different_deadlines :
    allWetlandsListMonths < notificationCandidateListMonths ∧
    notificationCandidateListMonths < digitalInventoryMonths := by
  decide

private def stateWetlandsStatusMonths : List Nat := [6, 12]
private def digitalInventoryRefreshYears : Nat := 10

theorem the_inventory_refresh_does_not_replace_june_and_december_reporting :
    digitalInventoryRefreshYears = 10 ∧ stateWetlandsStatusMonths.contains 6 = true ∧
    stateWetlandsStatusMonths.contains 12 = true ∧ stateWetlandsStatusMonths.contains 10 = false := by
  decide

private def spatialPartOfBriefReady (digitisedBoundary groundVerified influenceMapped : Bool) : Prop :=
  digitisedBoundary = true ∧ groundVerified = true ∧ influenceMapped = true

theorem a_digital_boundary_needs_ground_validation_and_a_separate_influence_map :
    spatialPartOfBriefReady true true true ∧ ¬ spatialPartOfBriefReady true false true ∧
    ¬ spatialPartOfBriefReady true true false := by
  unfold spatialPartOfBriefReady
  decide

private def inModelledZoneOfInfluence (inCatchment ecosystemAdverselyAffected : Bool) : Prop :=
  inCatchment = true ∧ ecosystemAdverselyAffected = true

theorem the_zone_of_influence_uses_catchment_and_ecological_effect_rather_than_a_fixed_distance :
    inModelledZoneOfInfluence true true ∧ ¬ inModelledZoneOfInfluence true false ∧
    ¬ inModelledZoneOfInfluence false true := by
  unfold inModelledZoneOfInfluence
  decide

private def withinNotificationDays (startDay publishedDay : Nat) : Prop :=
  startDay ≤ publishedDay ∧ publishedDay ≤ startDay + 240

theorem starting_the_notification_clock_at_the_draft_changes_which_final_notices_are_timely :
    ¬ withinNotificationDays 0 250 ∧ withinNotificationDays 30 250 := by
  unfold withinNotificationDays
  decide

private def transboundaryNoticeReady
    (centralCoordination nationalCommitteeRecommendation centralGazette : Bool) : Prop :=
  centralCoordination = true ∧ nationalCommitteeRecommendation = true ∧ centralGazette = true

theorem a_transboundary_notice_requires_the_national_committee_and_central_publication :
    transboundaryNoticeReady true true true ∧ ¬ transboundaryNoticeReady true false true ∧
    ¬ transboundaryNoticeReady true true false := by
  unfold transboundaryNoticeReady
  decide

private def managementPlanEndorsed (ramsarOrTransboundary authority ministry : Bool) : Prop :=
  authority = true ∧ (ramsarOrTransboundary = false ∨ ministry = true)

theorem the_plan_guidelines_require_an_additional_endorsement_for_ramsar_and_transboundary_sites :
    managementPlanEndorsed false true false ∧ ¬ managementPlanEndorsed true true false ∧
    managementPlanEndorsed true true true := by
  unfold managementPlanEndorsed
  decide

private def originalCommitteeFormationDays : Nat := 90
private def novemberCourtFormationRequired (alreadyConstituted : Bool) : Prop :=
  alreadyConstituted = false

theorem the_november_direction_requires_action_where_the_original_committee_is_missing :
    originalCommitteeFormationDays = 90 ∧ novemberCourtFormationRequired false ∧
    ¬ novemberCourtFormationRequired true := by
  unfold novemberCourtFormationRequired
  decide

private def committeeMetEveryQuarter (first second third fourth : Nat) : Prop :=
  0 < first ∧ 0 < second ∧ 0 < third ∧ 0 < fourth

theorem four_meetings_do_not_satisfy_a_quarter_with_no_meeting :
    2 + 1 + 1 + 0 = 4 ∧ ¬ committeeMetEveryQuarter 2 1 1 0 ∧
    committeeMetEveryQuarter 1 1 1 1 := by
  unfold committeeMetEveryQuarter
  decide

private def complaintReachedFinalAuthority (committeeHeard authorityDisposed : Bool) : Prop :=
  committeeHeard = true ∧ authorityDisposed = true

theorem a_hearing_or_referral_is_not_the_final_wetlands_authority_decision :
    complaintReachedFinalAuthority true true ∧ ¬ complaintReachedFinalAuthority true false := by
  unfold complaintReachedFinalAuthority
  decide

private def rule4ProtectionUnderMappedWetlandDirection (listedIn2011 : Bool) : Prop :=
  listedIn2011 = true

theorem the_mapped_wetland_direction_can_apply_without_an_ordinary_notification :
    rule4ProtectionUnderMappedWetlandDirection true ∧
    ¬ ordinaryRule3Coverage false false false := by
  unfold rule4ProtectionUnderMappedWetlandDirection ordinaryRule3Coverage
  decide

private def futalaWithinStatutoryDefinition : Bool := false
private def futalaPermanentConstructionDirectionContinues : Bool := true

theorem the_futala_judgment_combines_statutory_exclusion_with_a_continuing_site_direction :
    futalaWithinStatutoryDefinition = false ∧ futalaPermanentConstructionDirectionContinues = true := by
  decide

private def waterBodyWithinPublicTrust (natural ecologicallyRelevant : Bool) : Prop :=
  ecologicallyRelevant = true ∧ (natural = true ∨ natural = false)

theorem an_ecologically_relevant_artificial_water_body_can_remain_under_the_public_trust :
    waterBodyWithinPublicTrust false true ∧ waterBodyWithinPublicTrust true true := by
  unfold waterBodyWithinPublicTrust
  decide

private def kolleruDecisionPreservesTheseRights
    (traditionalFishing illegalCommercialObstruction : Bool) : Prop :=
  traditionalFishing = true ∧ illegalCommercialObstruction = false

theorem the_kolleru_decision_distinguishes_traditional_fishing_from_illegal_obstructions :
    kolleruDecisionPreservesTheseRights true false ∧
    ¬ kolleruDecisionPreservesTheseRights true true := by
  unfold kolleruDecisionPreservesTheseRights
  decide

private def earlierAtlasCount : Nat := 201503
private def atlas2021Count : Nat := 231195

theorem the_courts_2021_atlas_baseline_exceeds_the_earlier_total_by_twenty_nine_thousand_six_hundred_and_ninety_two :
    earlierAtlasCount + 29692 = atlas2021Count := by
  decide

private def markedCompleteProgressSupported
    (identified groundVerified boundaryDemarcated : Bool) : Prop :=
  identified = true ∧ groundVerified = true ∧ boundaryDemarcated = true

theorem an_identified_wetland_entry_alone_cannot_be_reported_as_ground_verified_and_demarcated :
    markedCompleteProgressSupported true true true ∧ ¬ markedCompleteProgressSupported true false false := by
  unfold markedCompleteProgressSupported
  decide

-- Hundredths of a hectare, matching the Atlas comparison at 2.25 hectares.
private def verySmallWetlandsReportingRequired (area : Nat) : Prop :=
  area < 225

theorem the_affidavit_direction_explicitly_includes_wetlands_below_the_atlas_threshold :
    verySmallWetlandsReportingRequired 224 ∧ ¬ verySmallWetlandsReportingRequired 225 := by
  unfold verySmallWetlandsReportingRequired
  decide

private def octoberGroundTruthingScope (wetland otherWaterBody : Bool) : Prop :=
  wetland = true ∨ otherWaterBody = true

theorem the_october_ground_truthing_direction_adds_other_water_bodies :
    octoberGroundTruthingScope true false ∧ octoberGroundTruthingScope false true ∧
    ¬ octoberGroundTruthingScope false false := by
  unfold octoberGroundTruthingScope
  decide

private def octoberAffidavitOrdinaryTarget : Nat := 20261109
private def octoberSurveyOrdinaryTarget : Nat := 20270212

theorem the_october_order_requires_the_method_affidavit_before_the_completion_target :
    octoberAffidavitOrdinaryTarget < octoberSurveyOrdinaryTarget := by
  decide

private def karnatakaMinistryInventory : Nat := 14936
private def karnatakaReportedGroundTruthing : Nat := 14355
private def karnatakaReportedBoundaryData : Nat := 14355
private def karnatakaSupportingDocumentsAccompaniedAffidavit : Bool := false

theorem equal_karnataka_progress_counts_still_leave_both_a_coverage_difference_and_an_evidence_gap :
    karnatakaReportedGroundTruthing = karnatakaReportedBoundaryData ∧
    karnatakaReportedGroundTruthing + 581 = karnatakaMinistryInventory ∧
    karnatakaSupportingDocumentsAccompaniedAffidavit = false := by
  decide

private def tamilNaduCadastralOverlayCount : Nat := 15029
private def tamilNaduRevenueVerificationCount : Nat := 9202

theorem the_tamil_nadu_note_reports_different_counts_for_overlay_and_revenue_verification :
    tamilNaduRevenueVerificationCount + 5827 = tamilNaduCadastralOverlayCount := by
  decide

private def novemberCounselNoteOrdinaryTarget : Nat := 20261130
private def firstDecemberRelisting : Nat := 20261202
private def secondDecemberRelisting : Nat := 20261209
private def thirdDecemberRelisting : Nat := 20261216

theorem the_two_week_policy_note_target_precedes_each_of_the_december_listings :
    novemberCounselNoteOrdinaryTarget < firstDecemberRelisting ∧
    firstDecemberRelisting < secondDecemberRelisting ∧
    secondDecemberRelisting < thirdDecemberRelisting := by
  decide

private def goaDraftPermanentWorkHold (draftPublished finalDecisionTaken : Bool) : Prop :=
  draftPublished = true ∧ finalDecisionTaken = false

theorem the_goa_draft_itself_contains_a_pending_decision_construction_safeguard :
    goaDraftPermanentWorkHold true false ∧ ¬ goaDraftPermanentWorkHold true true := by
  unfold goaDraftPermanentWorkHold
  decide

private def goaCorrigendumConsiderationDays : Nat := 60
private def goaCorrigendumExtensionDays : Nat := 45

theorem the_goa_corrigendum_contains_two_materially_different_periods :
    goaCorrigendumExtensionDays < 50 ∧ 50 < goaCorrigendumConsiderationDays := by
  decide

private def karanpurMetadataSaysDeclared : Bool := true
private def karanpurInstrumentInvitesObjectionsToDraft : Bool := true
private def karanpurInstrumentIsFinal : Bool := false

theorem the_karanpur_metadata_label_disagrees_with_the_draft_instrument :
    karanpurMetadataSaysDeclared = true ∧ karanpurInstrumentInvitesObjectionsToDraft = true ∧
    karanpurInstrumentIsFinal = false := by
  decide

private def bhagharListedAsProhibitedConstruction (construction boatJetty : Bool) : Prop :=
  construction = true ∧ boatJetty = false

private def bhagharListedAsRegulatedPublicProject (coveredPublicProject : Bool) : Prop :=
  coveredPublicProject = true

theorem a_public_construction_project_can_match_both_bhaghar_schedule_entries :
    bhagharListedAsProhibitedConstruction true false ∧ bhagharListedAsRegulatedPublicProject true := by
  unfold bhagharListedAsProhibitedConstruction bhagharListedAsRegulatedPublicProject
  decide

private def bhagharLocalConstructionSaving (earlierThanFinalNotice : Bool) : Prop :=
  earlierThanFinalNotice = true

theorem the_bhaghar_local_saving_can_coexist_with_an_independent_rule_four_constraint :
    bhagharLocalConstructionSaving true ∧ rule4ProtectionUnderMappedWetlandDirection true := by
  unfold bhagharLocalConstructionSaving rule4ProtectionUnderMappedWetlandDirection
  decide

private def bhagharRegulatedActivityPermissionRecorded
    (districtRecommendation stateAuthorityGrant : Bool) : Prop :=
  districtRecommendation = true ∧ stateAuthorityGrant = true

theorem the_district_recommendation_is_not_the_bhaghar_state_authority_permission :
    bhagharRegulatedActivityPermissionRecorded true true ∧
    ¬ bhagharRegulatedActivityPermissionRecorded true false := by
  unfold bhagharRegulatedActivityPermissionRecorded
  decide

private def karnatakaRule5bCommitteeOperativeLabel : String := "Grievance Committee"
private def karnatakaRule5bCommitteeRosterLabel : String := "Technical Committee"
private def karnatakaRule5bCommitteeMemberPlaces : Nat := 4

theorem the_karnataka_grievance_order_labels_the_four_member_roster_as_technical :
    karnatakaRule5bCommitteeOperativeLabel ≠ karnatakaRule5bCommitteeRosterLabel ∧
    karnatakaRule5bCommitteeMemberPlaces = 4 := by
  decide

end Legal.IndiaWetlandsManagementAndReview
