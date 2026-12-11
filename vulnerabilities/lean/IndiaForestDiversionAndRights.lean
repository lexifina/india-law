import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaForestDiversionAndRights

private def recordedOrNotified (notified recorded : Bool) : Prop :=
  notified = true ∨ recorded = true

private def interimScope (notified recorded ordinaryForestCharacter : Bool) : Prop :=
  recordedOrNotified notified recorded ∨ ordinaryForestCharacter = true

theorem the_interim_forest_test_can_cover_land_absent_from_both_printed_categories :
    ¬ recordedOrNotified false false ∧ interimScope false false true := by
  unfold interimScope recordedOrNotified
  decide

-- Calendar dates are encoded as YYYYMMDD.
private def lastConversionDate : Nat := 19961212

private def recordedLandConversionException
    (notified authorisedOrder : Bool) (conversionDate : Nat) : Prop :=
  notified = false ∧ authorisedOrder = true ∧ conversionDate ≤ lastConversionDate

theorem the_old_conversion_proviso_requires_an_authorised_order_for_the_recorded_land_limb :
    recordedLandConversionException false true 19961212 ∧
    ¬ recordedLandConversionException false false 19961212 ∧
    ¬ recordedLandConversionException true true 19961212 := by
  unfold recordedLandConversionException
  decide

private def earlierReportsForwardedBy : Nat := 20240331
private def earlierReportsPublishedBy : Nat := 20240415
private def ruleSixteenIllustrativeFirstAnniversary : Nat := 20241201

theorem the_order_dates_for_earlier_reports_can_precede_the_new_consolidated_record_target :
    earlierReportsForwardedBy < earlierReportsPublishedBy ∧
    earlierReportsPublishedBy < ruleSixteenIllustrativeFirstAnniversary := by
  decide

private def exampleMasterPlanDate : Nat := 20070207
private def exampleLaterForestCharacterDate : Nat := 20190101
private def forestCharacterAt (characterArises date : Nat) : Prop :=
  characterArises ≤ date

theorem the_master_plan_date_and_a_later_inspection_can_give_different_forest_character_inputs :
    ¬ forestCharacterAt exampleLaterForestCharacterDate exampleMasterPlanDate ∧
    forestCharacterAt exampleLaterForestCharacterDate 20260320 := by
  unfold forestCharacterAt
  decide

private def bijwasanGeneralForestApprovalRequired : Bool := false
private def bijwasanPreWorkPermissionConditionsApply : Bool := true

theorem the_bijwasan_disposition_combines_no_general_forest_approval_with_pre_work_conditions :
    bijwasanGeneralForestApprovalRequired = false ∧
    bijwasanPreWorkPermissionConditionsApply = true := by
  decide

private def originalNodalInspectionThresholdHa : Nat := 100
private def amendedRuleRequiresSeparateNodalInspection : Bool := false

theorem the_march_rule_removes_the_distinct_inspection_previously_keyed_to_over_one_hundred_hectares :
    originalNodalInspectionThresholdHa < 101 ∧ amendedRuleRequiresSeparateNodalInspection = false := by
  decide

private def needsForestCircleInspection (forestHectares : Nat) : Prop :=
  40 < forestHectares

theorem the_additional_forest_circle_inspection_begins_above_exactly_forty_hectares :
    ¬ needsForestCircleInspection 40 ∧ needsForestCircleInspection 41 := by
  unfold needsForestCircleInspection
  decide

private def pscFeasibilityRequired (forestHectares : Nat) : Prop := 5 < forestHectares
private def initialScreeningStillApplies : Bool := true

theorem a_five_hectare_proposal_can_pass_through_initial_screening_without_psc_feasibility_review :
    initialScreeningStillApplies = true ∧
    ¬ pscFeasibilityRequired 5 ∧ pscFeasibilityRequired 6 := by
  unfold pscFeasibilityRequired
  decide

private def maximumRelistingsOnSameNumber : Nat := 1

theorem the_original_portal_number_is_allowed_only_one_relisting_after_delisting :
    1 ≤ maximumRelistingsOnSameNumber ∧ maximumRelistingsOnSameNumber < 2 := by
  decide

private def oldAutomaticLapseAfterYears : Nat := 2
private def amendedPossibleRevocationAfterYears : Nat := 5
private def exampleAwaitedComplianceYears : Nat := 3

theorem three_years_of_pending_compliance_falls_on_different_sides_of_the_two_stage_one_rules :
    oldAutomaticLapseAfterYears < exampleAwaitedComplianceYears ∧
    exampleAwaitedComplianceYears ≤ amendedPossibleRevocationAfterYears := by
  decide

private def firstNewRegimeApprovalDate : Nat := 20231201

private def olderApprovalWithConditionsPreserved (approvalDate : Nat) (revoked : Bool) : Prop :=
  approvalDate < firstNewRegimeApprovalDate ∧ revoked = false

theorem the_transition_preserves_unrevoked_earlier_approvals_on_their_own_conditions :
    olderApprovalWithConditionsPreserved 20231130 false ∧
    ¬ olderApprovalWithConditionsPreserved 20231201 false ∧
    ¬ olderApprovalWithConditionsPreserved 20231130 true := by
  unfold olderApprovalWithConditionsPreserved
  decide

private def offlineApplicationAuthorised (specialCase permissionGranted : Bool) : Prop :=
  specialCase = true ∧ permissionGranted = true

theorem qualifying_for_the_offline_exception_still_requires_permission_to_use_it :
    offlineApplicationAuthorised true true ∧ ¬ offlineApplicationAuthorised true false := by
  unfold offlineApplicationAuthorised
  decide

private def eligibleForEarlyForestWorkingPermission
    (linearProject stageOne otherConditionsAndRightsMet : Bool) : Prop :=
  linearProject = true ∧ stageOne = true ∧ otherConditionsAndRightsMet = true

theorem stage_one_for_a_linear_project_does_not_replace_the_rights_and_other_working_conditions :
    eligibleForEarlyForestWorkingPermission true true true ∧
    ¬ eligibleForEarlyForestWorkingPermission true true false ∧
    ¬ eligibleForEarlyForestWorkingPermission false true true := by
  unfold eligibleForEarlyForestWorkingPermission
  decide

private def earlierCaLandFormalisation (notifiedProtected : Bool) : Prop :=
  notifiedProtected = true

private def amendedCaLandFormalisation (transferredAndMutated notifiedProtected : Bool) : Prop :=
  transferredAndMutated = true ∨ notifiedProtected = true

theorem the_amended_formalisation_rule_adds_transfer_and_mutation_as_an_alternative :
    ¬ earlierCaLandFormalisation false ∧ amendedCaLandFormalisation true false := by
  unfold earlierCaLandFormalisation amendedCaLandFormalisation
  decide

private def stateDiversionOrderReady (centralFinalApproval rightsSettled : Bool) : Prop :=
  centralFinalApproval = true ∧ rightsSettled = true

theorem the_ordinary_state_diversion_order_needs_more_than_a_central_recommendation :
    stateDiversionOrderReady true true ∧
    ¬ stateDiversionOrderReady true false ∧
    ¬ stateDiversionOrderReady false true := by
  unfold stateDiversionOrderReady
  decide

-- Area is expressed in hundredths of a hectare.
private def roadsideAccessMaximum : Nat := 10
private def meetsRoadsideAccessAreaLimit (area : Nat) : Prop :=
  area ≤ roadsideAccessMaximum

theorem the_roadside_access_area_limb_includes_exactly_one_tenth_of_a_hectare :
    meetsRoadsideAccessAreaLimit 10 ∧ ¬ meetsRoadsideAccessAreaLimit 11 := by
  unfold meetsRoadsideAccessAreaLimit
  decide

private def exemptionWorkDeadlineMonths : Nat := 24
private def exampleCommencementMonth : Nat := 18
private def exampleCompletionMonth : Nat := 30

theorem commencing_and_completing_an_exempt_work_can_fall_on_opposite_sides_of_two_years :
    exampleCommencementMonth ≤ exemptionWorkDeadlineMonths ∧
    exemptionWorkDeadlineMonths < exampleCompletionMonth := by
  decide

private def publicUtilityLevyDeadlineMonths : Nat := 1
private def suspensionForContinuedNonpaymentMonths : Nat := 3

theorem the_public_utility_clarification_has_distinct_payment_and_suspension_thresholds :
    publicUtilityLevyDeadlineMonths < 2 ∧ 2 < suspensionForContinuedNonpaymentMonths := by
  decide

private def undergroundWorkNeedsCa (hasSurfaceRights : Bool) : Prop :=
  hasSurfaceRights = true

theorem the_underground_afforestation_exception_depends_on_surface_rights :
    ¬ undergroundWorkNeedsCa false ∧ undergroundWorkNeedsCa true := by
  unfold undergroundWorkNeedsCa
  decide

private def forestRightsOrdinaryPetitionDays : Nat := 60
private def exampleAdverseResolutionDay : Nat := 0
private def examplePersonalCommunicationDay : Nat := 12
private def exampleClaimantPetitionDay : Nat := 65

theorem late_personal_service_can_leave_a_claimant_inside_one_clock_and_outside_the_other :
    exampleAdverseResolutionDay + forestRightsOrdinaryPetitionDays < exampleClaimantPetitionDay ∧
    exampleClaimantPetitionDay ≤ examplePersonalCommunicationDay + forestRightsOrdinaryPetitionDays := by
  decide

private def printedDiscretionaryExtensionDays : Nat := 30
private def exampleExtendedPetitionDay : Nat := 75

theorem adding_the_discretionary_interval_can_change_the_result_for_a_day_seventy_five_petition :
    forestRightsOrdinaryPetitionDays < exampleExtendedPetitionDay ∧
    exampleExtendedPetitionDay ≤ forestRightsOrdinaryPetitionDays + printedDiscretionaryExtensionDays := by
  decide

private def minimumForestClaimEvidenceItems : Nat := 2

theorem one_potentially_admissible_item_does_not_meet_the_claim_filing_count :
    1 < minimumForestClaimEvidenceItems ∧ minimumForestClaimEvidenceItems ≤ 2 := by
  decide

private def remandRequiredForIncompleteClaim (recommendationIncomplete : Bool) : Prop :=
  recommendationIncomplete = true

theorem an_incomplete_forest_rights_recommendation_triggers_remand_under_rule_twelve_a :
    remandRequiredForIncompleteClaim true ∧ ¬ remandRequiredForIncompleteClaim false := by
  unfold remandRequiredForIncompleteClaim
  decide

private def gramSabhaFieldFindingBecomesFinal
    (agencyObjectedAfterAbsence agencyAttendedReverification : Bool) : Prop :=
  agencyObjectedAfterAbsence = true ∧ agencyAttendedReverification = false

theorem repeated_absence_after_an_objection_changes_the_status_of_field_verification :
    gramSabhaFieldFindingBecomesFinal true false ∧
    ¬ gramSabhaFieldFindingBecomesFinal true true := by
  unfold gramSabhaFieldFindingBecomesFinal
  decide

private def recordsUpdateDeadline (stateMonths : Nat) : Nat := min stateMonths 3

theorem the_forest_rights_record_update_uses_the_earlier_of_the_two_periods :
    recordsUpdateDeadline 2 = 2 ∧ recordsUpdateDeadline 5 = 3 := by
  decide

-- Area is expressed in hundredths of a hectare.
private def meetsForestRightsFacilityCeilings (area treesPerHectare : Nat) : Prop :=
  area < 100 ∧ treesPerHectare ≤ 75

theorem the_government_facility_route_uses_a_strict_area_limit_and_an_inclusive_tree_limit :
    meetsForestRightsFacilityCeilings 99 75 ∧
    ¬ meetsForestRightsFacilityCeilings 100 75 ∧
    ¬ meetsForestRightsFacilityCeilings 99 76 := by
  unfold meetsForestRightsFacilityCeilings
  decide

private def criticalHabitatResettlementReady
    (otherFindingsComplete consentInWriting promisedSiteReady : Bool) : Prop :=
  otherFindingsComplete = true ∧ consentInWriting = true ∧ promisedSiteReady = true

theorem written_consent_alone_cannot_complete_critical_habitat_resettlement_conditions :
    criticalHabitatResettlementReady true true true ∧
    ¬ criticalHabitatResettlementReady true true false := by
  unfold criticalHabitatResettlementReady
  decide

private def barsLaterOtherUseOfCriticalHabitat
    (relocatedUnderHabitatProvision laterUseOtherThanConservation : Bool) : Prop :=
  relocatedUnderHabitatProvision = true ∧ laterUseOtherThanConservation = true

theorem completed_critical_habitat_relocation_can_bar_later_diversion_for_other_uses :
    barsLaterOtherUseOfCriticalHabitat true true ∧
    ¬ barsLaterOtherUseOfCriticalHabitat true false := by
  unfold barsLaterOtherUseOfCriticalHabitat
  decide

private def gramSabhaInstitutionCanQualify
    (hasPanchayat qualifyingTraditionalVillageInstitution : Bool) : Prop :=
  hasPanchayat = true ∨ qualifyingTraditionalVillageInstitution = true

theorem the_forest_rights_act_allows_a_village_institution_without_a_panchayat :
    gramSabhaInstitutionCanQualify false true ∧ ¬ gramSabhaInstitutionCanQualify false false := by
  unfold gramSabhaInstitutionCanQualify
  decide

private def oldFRAExtentIncludedFormerJammuKashmir : Bool := false
private def reorganisationScheduleMakesFRAApplicableInSuccessorTerritories : Bool := true

theorem the_reorganisation_schedule_expands_the_territorial_result_of_the_older_printed_extent :
    oldFRAExtentIncludedFormerJammuKashmir = false ∧
    reorganisationScheduleMakesFRAApplicableInSuccessorTerritories = true := by
  decide

private def minimumSpecifiedSeventhScheduleMultiplier (forestCoverPercent : Nat) : Nat :=
  if 33 < forestCoverPercent then 2 else 3

theorem the_special_afforestation_condition_distinguishes_exactly_thirty_three_percent :
    minimumSpecifiedSeventhScheduleMultiplier 33 = 3 ∧ minimumSpecifiedSeventhScheduleMultiplier 34 = 2 := by
  decide

private def offenceReferralComplaintPeriodDays : Nat := 45
private def exampleForestOffenceDay : Nat := 0
private def exampleReceiptOfReferralDay : Nat := 20
private def exampleForestComplaintDay : Nat := 60

theorem the_complaint_clock_may_run_from_receipt_of_the_referral_after_the_offence :
    exampleForestOffenceDay + offenceReferralComplaintPeriodDays < exampleForestComplaintDay ∧
    exampleForestComplaintDay ≤ exampleReceiptOfReferralDay + offenceReferralComplaintPeriodDays := by
  decide

private def subruleForApplication : Nat := 2
private def subruleForIdentityGeneration : Nat := 3
private def relistingProvisoCitedSubrule : Nat := 2

theorem the_relisting_proviso_points_to_application_submission_instead_of_identity_generation :
    relistingProvisoCitedSubrule = subruleForApplication ∧
    relistingProvisoCitedSubrule ≠ subruleForIdentityGeneration := by
  decide

private def subruleForCentralFinalApproval : Nat := 6
private def subruleForStateDiversionOrder : Nat := 7
private def handoverCitedSubrule : Nat := 7

theorem the_forest_handover_cross_reference_points_to_the_state_diversion_order :
    handoverCitedSubrule = subruleForStateDiversionOrder ∧
    handoverCitedSubrule ≠ subruleForCentralFinalApproval := by
  decide

end Legal.IndiaForestDiversionAndRights
