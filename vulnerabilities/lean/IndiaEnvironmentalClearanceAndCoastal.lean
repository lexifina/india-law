import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaEnvironmentalClearanceAndCoastal

-- Days from receipt of the final report or the complete application.
private def combinedOrdinaryDecisionDays : Nat := 105
private def daysFromAppraisalRecommendation : Nat := 45
private def exampleLateRecommendationDay : Nat := 72

theorem delayed_appraisal_can_separate_the_two_printed_ordinary_decision_dates :
    combinedOrdinaryDecisionDays < exampleLateRecommendationDay + daysFromAppraisalRecommendation := by
  decide

private def assumedOutcomeAfterSilence (windowElapsed favourableRecommendation : Bool) :
    Option Bool :=
  if windowElapsed then some favourableRecommendation else none

theorem after_the_applicable_decision_window_the_assumed_outcome_tracks_the_recommendation :
    assumedOutcomeAfterSilence true true = some true ∧
    assumedOutcomeAfterSilence true false = some false ∧
    assumedOutcomeAfterSilence false true = none := by
  decide

private def processChangeExemptionSurvives
    (initialCertificate pollutionLoadIncreaseFound : Bool) : Prop :=
  initialCertificate = true ∧ pollutionLoadIncreaseFound = false

theorem the_later_pollution_load_finding_displaces_the_initial_certificate :
    processChangeExemptionSurvives true false ∧
    ¬ processChangeExemptionSurvives true true := by
  unfold processChangeExemptionSurvives
  decide

private def transferNeedsAppraisalRecommendation (splitsProject : Bool) : Prop :=
  splitsProject = true

theorem splitting_an_eligible_clearance_brings_back_the_appraisal_recommendation :
    ¬ transferNeedsAppraisalRecommendation false ∧ transferNeedsAppraisalRecommendation true := by
  unfold transferNeedsAppraisalRecommendation
  decide

-- A common illustrative duration isolates the two printed starting events.
private def exampleMiningClearanceYear : Nat := 2020
private def exampleMiningLeaseExecutionYear : Nat := 2022
private def exampleValidityYears : Nat := 30

theorem counting_from_original_grant_can_end_a_transferred_mining_clearance_earlier :
    exampleMiningClearanceYear + exampleValidityYears = 2050 ∧
    exampleMiningLeaseExecutionYear + exampleValidityYears = 2052 ∧
    exampleMiningClearanceYear < exampleMiningLeaseExecutionYear := by
  decide

private def absenceOfStateBodiesAutomaticallyRoutesToCentreBeforeAmendment : Bool := true
private def absenceOfStateBodiesAutomaticallyRoutesToCentreAfterAmendment : Bool := false

theorem the_july_amendment_removes_the_ordinary_central_fallback_for_absent_state_bodies :
    absenceOfStateBodiesAutomaticallyRoutesToCentreBeforeAmendment = true ∧
    absenceOfStateBodiesAutomaticallyRoutesToCentreAfterAmendment = false := by
  decide

private inductive Interruption where
  | tenureExpired
  | courtStay
  | memberAbsentMoreThanOneMonth
  deriving BEq

private def standingAuthorityTriggers : List Interruption :=
  [.tenureExpired, .courtStay, .memberAbsentMoreThanOneMonth]
private def standingCommitteeTriggers : List Interruption :=
  [.tenureExpired, .courtStay]

theorem the_standing_authority_has_an_absence_trigger_the_standing_committee_lacks :
    standingAuthorityTriggers.contains .memberAbsentMoreThanOneMonth = true ∧
    standingCommitteeTriggers.contains .memberAbsentMoreThanOneMonth = false := by
  decide

private def standingBodyInitialMonths : Nat := 6
private def standingBodyMaximumExtensionMonths : Nat := 6

theorem one_standing_body_activation_and_its_maximum_extension_cannot_cover_month_thirteen :
    standingBodyInitialMonths + standingBodyMaximumExtensionMonths = 12 ∧
    standingBodyInitialMonths + standingBodyMaximumExtensionMonths < 13 := by
  decide

-- The lease area is expressed in ten-thousandths of a hectare.
private def earlierNonCoalThreshold : Nat := 2500000
private def revisedNonCoalThreshold : Nat := 5000000
private def exampleRecordedLeaseArea : Nat := 4768022

theorem the_recorded_limestone_lease_changes_schedule_band_under_the_november_amendment :
    earlierNonCoalThreshold < exampleRecordedLeaseArea ∧
    exampleRecordedLeaseArea ≤ revisedNonCoalThreshold ∧
    5000000 ≤ revisedNonCoalThreshold := by
  decide

private def routedToCentre (sizeAlreadyCategoryA generalConditionApplies : Bool) : Prop :=
  sizeAlreadyCategoryA = true ∨ generalConditionApplies = true

theorem the_general_condition_can_keep_a_post_amendment_category_b_mine_at_the_centre :
    exampleRecordedLeaseArea ≤ revisedNonCoalThreshold ∧
    routedToCentre false true ∧ ¬ routedToCentre false false := by
  unfold routedToCentre
  decide

private def formerOrdinaryEcYears : Nat := 10
private def portEcInitialYears : Nat := 20
private def portEcFirstExtensionYears : Nat := 5
private def portEcFurtherExtensionYears : Nat := 5

theorem a_port_clearance_can_have_three_distinct_duration_stages :
    formerOrdinaryEcYears < portEcInitialYears ∧
    portEcInitialYears + portEcFirstExtensionYears = 25 ∧
    portEcInitialYears + portEcFirstExtensionYears + portEcFurtherExtensionYears = 30 := by
  decide

private def eiaDecemberReportDay : Nat := 1
private def coastalDecemberReportDay : Nat := 31
private def exampleDecemberReportDay : Nat := 15

theorem a_mid_december_submission_meets_the_printed_coastal_date_but_misses_the_eia_date :
    eiaDecemberReportDay < exampleDecemberReportDay ∧
    exampleDecemberReportDay ≤ coastalDecemberReportDay := by
  decide

private def coastalPopulationBoundary : Nat := 2161
private def coastalDensityLimbA (density : Nat) : Prop := coastalPopulationBoundary < density
private def coastalDensityLimbB (density : Nat) : Prop := density < coastalPopulationBoundary

theorem equality_at_the_coastal_density_boundary_fits_neither_literal_inequality :
    ¬ coastalDensityLimbA 2161 ∧ ¬ coastalDensityLimbB 2161 ∧
    coastalDensityLimbA 2162 ∧ coastalDensityLimbB 2160 := by
  unfold coastalDensityLimbA coastalDensityLimbB
  decide

-- Dates are in YYYYMMDD.
private def damanRecommendationDate : Nat := 20260508
private def damanApprovalDate : Nat := 20260601
private def exampleDamanFilingDate : Nat := 20260520

theorem the_daman_recommendation_and_plan_approval_are_distinct_events :
    damanRecommendationDate < exampleDamanFilingDate ∧
    exampleDamanFilingDate < damanApprovalDate := by
  decide

private def damanEarlierRouteAvailable (pendingUnderOldPlan requestsOldRoute : Bool) : Prop :=
  pendingUnderOldPlan = true ∧ requestsOldRoute = true

theorem the_daman_approval_preserves_the_earlier_route_for_the_pending_class :
    damanEarlierRouteAvailable true true ∧ ¬ damanEarlierRouteAvailable false true := by
  unfold damanEarlierRouteAvailable
  decide

private def formerDirectCentralRouteForStandaloneJetty : Bool := true
private def amendedDirectCentralRouteForStandaloneJetty : Bool := false

theorem the_amended_coastal_only_route_moves_the_listed_standalone_jetty_to_the_coastal_authority :
    formerDirectCentralRouteForStandaloneJetty = true ∧
    amendedDirectCentralRouteForStandaloneJetty = false := by
  decide

private def oldCentralRecommendationForCoastalCategoryB : Bool := true
private def revisedCentralRecommendationForCoastalCategoryB : Bool := false

theorem the_replaced_coastal_referral_removes_the_former_central_recommendation_step :
    oldCentralRecommendationForCoastalCategoryB = true ∧
    revisedCentralRecommendationForCoastalCategoryB = false := by
  decide

private def coastalSelfDwellingLimitSquareMetres : Nat := 300
private def requiresCoastalRecommendationForSelfDwelling (totalBuiltUpArea : Nat) : Prop :=
  coastalSelfDwellingLimitSquareMetres < totalBuiltUpArea

theorem the_coastal_self_dwelling_recommendation_exception_includes_exactly_three_hundred :
    ¬ requiresCoastalRecommendationForSelfDwelling 300 ∧
    requiresCoastalRecommendationForSelfDwelling 301 := by
  unfold requiresCoastalRecommendationForSelfDwelling
  decide

private inductive ListedMaterial where
  | bitumen
  | linearAlkylBenzene
  | nParaffin
  | carbonBlackFeedstock
  deriving BEq

private def coastalAnnexInitialEntries : List ListedMaterial := [.bitumen]
private def coastalAnnexRevisedEntries : List ListedMaterial :=
  [.bitumen, .linearAlkylBenzene, .nParaffin, .carbonBlackFeedstock]

theorem the_replaced_coastal_annex_block_retains_bitumen_and_adds_three_entries :
    coastalAnnexInitialEntries.contains .bitumen = true ∧
    coastalAnnexRevisedEntries.contains .bitumen = true ∧
    coastalAnnexRevisedEntries.length = coastalAnnexInitialEntries.length + 3 := by
  decide

private def firstApprovedLakshadweepPlans : Nat := 23
private def firstApprovedAndamanNicobarIcRzPlans : Nat := 7
private def firstApprovedAndamanNicobarManagementPlans : Nat := 5

theorem the_same_approval_date_covers_different_island_plan_sets :
    firstApprovedLakshadweepPlans = 23 ∧
    firstApprovedAndamanNicobarIcRzPlans + firstApprovedAndamanNicobarManagementPlans = 12 := by
  decide

private def printedIndustrialAndEducationalExemption : Bool := true
private def industrialAndEducationalExemptionAfterRuling : Bool := false
private def buildingThresholdSquareMetres : Nat := 20000

theorem the_compilation_retains_the_building_exemption_removed_by_the_judgment :
    buildingThresholdSquareMetres ≤ 25000 ∧
    printedIndustrialAndEducationalExemption = true ∧
    industrialAndEducationalExemptionAfterRuling = false := by
  decide

private def compilationPrintsDistrictMinorMineralRoute : Bool := true
private def tribunalSuspendedBasisForThatDistrictRoute : Bool := true

theorem the_deiaa_address_remains_in_the_compilation_with_a_suspension_note :
    compilationPrintsDistrictMinorMineralRoute = true ∧
    tribunalSuspendedBasisForThatDistrictRoute = true := by
  decide

private inductive ViolationApplicationStatus where
  | granted
  | pending
  | fresh
  deriving DecidableEq

private def mayRemainInOldViolationRegime (status : ViolationApplicationStatus) : Prop :=
  status = .granted ∨ status = .pending

theorem the_july_judgment_preserves_existing_and_pending_cases_but_blocks_fresh_ones :
    mayRemainInOldViolationRegime .granted ∧ mayRemainInOldViolationRegime .pending ∧
    ¬ mayRemainInOldViolationRegime .fresh := by
  unfold mayRemainInOldViolationRegime
  decide

private def satisfiesSoleGroundForReconsideration
    (dismissalBecauseOfListedRuling anotherIndependentGround : Bool) : Prop :=
  dismissalBecauseOfListedRuling = true ∧ anotherIndependentGround = false

theorem the_reconsideration_direction_depends_on_the_sole_reason_for_the_earlier_disposal :
    satisfiesSoleGroundForReconsideration true false ∧
    ¬ satisfiesSoleGroundForReconsideration true true := by
  unfold satisfiesSoleGroundForReconsideration
  decide

private def ministryJanuaryTamilNaduCutoff : Nat := 20210715
private def ministryJanuaryGeneralCutoff : Nat := 20240102
private def exampleOlderFiledViolationApplication : Nat := 20220115

theorem the_january_instruction_put_the_same_filing_date_on_opposite_sides_of_its_cutoffs :
    ministryJanuaryTamilNaduCutoff < exampleOlderFiledViolationApplication ∧
    exampleOlderFiledViolationApplication ≤ ministryJanuaryGeneralCutoff := by
  decide

private def exampleCoastalClearanceDay : Nat := 10
private def exampleBoardConsentDay : Nat := 12
private def exampleConstructionStartDay : Nat := 15

theorem the_coastal_rule_can_place_board_consent_after_clearance_and_before_construction :
    exampleCoastalClearanceDay < exampleBoardConsentDay ∧
    exampleBoardConsentDay < exampleConstructionStartDay := by
  decide

private def materialMaharashtraMapCorrectionNeedsTechnicalReview : Bool := true
private def nczmaHasApprovedExampleMapCorrection : Bool := false

theorem the_maharashtra_correction_reference_does_not_itself_put_a_revised_map_in_force :
    materialMaharashtraMapCorrectionNeedsTechnicalReview = true ∧
    nczmaHasApprovedExampleMapCorrection = false := by
  decide

end Legal.IndiaEnvironmentalClearanceAndCoastal
