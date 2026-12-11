import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaGroundwaterPermittingAndDisputes

-- Calendar dates are YYYYMMDD. The dates compared below lie strictly between
-- the two possible anniversary dates, so no anniversary-day convention is used.
private def printedGazetteAnniversary : Nat := 20271112
private def electronicIdentifierAnniversary : Nat := 20271117

theorem the_two_gazette_date_stamps_can_put_a_filing_on_different_sides_of_one_year :
    printedGazetteAnniversary < 20271115 ∧ 20271115 < electronicIdentifierAnniversary := by
  decide

private def protectedTimelyFiling (lastIntakeDay receivedDay : Nat) (conditionsMet : Bool) : Prop :=
  receivedDay ≤ lastIntakeDay ∧ conditionsMet = true

theorem receipt_by_the_last_day_can_preserve_conditional_eligibility_after_intake_closes :
    protectedTimelyFiling 365 365 true ∧ ¬ protectedTimelyFiling 365 366 true ∧
    ¬ protectedTimelyFiling 365 365 false := by
  unfold protectedTimelyFiling
  decide

private def schemeTerritories : List String :=
  ["Assam", "Arunachal Pradesh", "Bihar", "Chhattisgarh", "Gujarat", "Jharkhand",
   "Madhya Pradesh", "Maharashtra", "Manipur", "Meghalaya", "Mizoram", "Nagaland",
   "Odisha", "Rajasthan", "Sikkim", "Tripura", "Uttarakhand",
   "Andaman and Nicobar Islands", "Dadra and Nagar Haveli and Daman and Diu"]

theorem the_territorial_annex_has_nineteen_entries_and_does_not_include_haryana_or_uttar_pradesh :
    schemeTerritories.length = 19 ∧ schemeTerritories.contains "Rajasthan" = true ∧
    schemeTerritories.contains "Haryana" = false ∧ schemeTerritories.contains "Uttar Pradesh" = false := by
  decide

private def excludedByFinalDecision
    (finallyAdjudicated listedTribunalCompensationUnderChallenge : Bool) : Prop :=
  finallyAdjudicated = true ∨ listedTribunalCompensationUnderChallenge = true

theorem the_exclusion_includes_the_specified_tribunal_compensation_under_supreme_court_challenge :
    excludedByFinalDecision true false ∧ excludedByFinalDecision false true ∧
    ¬ excludedByFinalDecision false false := by
  unfold excludedByFinalDecision
  decide

private def pendingProceedingApplicationReady (pendingQuantumDispute undertakingFiled : Bool) : Prop :=
  pendingQuantumDispute = true ∧ undertakingFiled = true

theorem the_pending_quantum_dispute_route_requires_the_undertaking_with_the_application :
    pendingProceedingApplicationReady true true ∧ ¬ pendingProceedingApplicationReady true false := by
  unfold pendingProceedingApplicationReady
  decide

private def readyForFinalLitigationSettlement (paid provisionalOrder satisfactoryProof : Bool) : Prop :=
  paid = true ∧ provisionalOrder = true ∧ satisfactoryProof = true

theorem payment_and_a_provisional_order_leave_the_litigation_proof_outstanding :
    readyForFinalLitigationSettlement true true true ∧
    ¬ readyForFinalLitigationSettlement true true false := by
  unfold readyForFinalLitigationSettlement
  decide

private def revivedLiabilityBalance (originalLiability creditedPayment : Nat) : Nat :=
  originalLiability - creditedPayment

theorem payments_are_credited_against_the_revived_original_liability :
    revivedLiabilityBalance 100 40 = 60 ∧ revivedLiabilityBalance 100 0 = 100 := by
  decide

private def coveredByWithdrawal (samePeriod sameCategory : Bool) : Prop :=
  samePeriod = true ∧ sameCategory = true

theorem the_scheme_withdrawal_is_limited_to_the_settled_period_and_category :
    coveredByWithdrawal true true ∧ ¬ coveredByWithdrawal false true ∧
    ¬ coveredByWithdrawal true false := by
  unfold coveredByWithdrawal
  decide

private def earlierRejectionLeavesApplicationOpen
    (earlierRejected substantiveConditionsMet : Bool) : Prop :=
  substantiveConditionsMet = true ∧ (earlierRejected = true ∨ earlierRejected = false)

theorem an_earlier_rejection_can_be_reconsidered_but_the_substantive_conditions_still_apply :
    earlierRejectionLeavesApplicationOpen true true ∧ ¬ earlierRejectionLeavesApplicationOpen true false := by
  unfold earlierRejectionLeavesApplicationOpen
  decide

private def oldStandaloneRepresentationContinues (schemeApplicationFiled : Bool) : Prop :=
  schemeApplicationFiled = false

private def pendingCoveredRepresentationGoesToSic (schemeApplicationFiled sameProject : Bool) : Prop :=
  schemeApplicationFiled = true ∧ sameProject = true

theorem the_scheme_disposes_a_covered_representation_through_its_own_process :
    ¬ oldStandaloneRepresentationContinues true ∧ pendingCoveredRepresentationGoesToSic true true ∧
    ¬ pendingCoveredRepresentationGoesToSic true false := by
  unfold oldStandaloneRepresentationContinues pendingCoveredRepresentationGoesToSic
  decide

private def compensationBase (calculated minimum : Nat) : Nat :=
  max calculated minimum

private def amountPayable (base reliefPercent abstractionCharges : Nat) : Nat :=
  max (base * (100 - reliefPercent) / 100) abstractionCharges

theorem the_scheme_applies_separate_floors_before_and_after_calculating_relief :
    compensationBase 80 100 = 100 ∧ amountPayable (compensationBase 80 100) 50 60 = 60 ∧
    amountPayable (compensationBase 80 100) 50 45 = 50 := by
  decide

private def consumptionColumn (quantity : Nat) : Nat :=
  if quantity < 200 then 0
  else if quantity < 1000 then 1
  else if quantity < 5000 then 2
  else 3

private def reliefAtConsumption (row : List Nat) (quantity : Nat) : Option Nat :=
  (row.drop (consumptionColumn quantity)).head?

private def withoutNocOverExploited : List Nat := [60, 50, 40, 30]
private def lateRenewalOverExploited : List Nat := [70, 60, 50, 40]
private def excessExtractionOverExploited : List Nat := [75, 65, 55, 45]

theorem identical_consumption_and_category_can_give_three_different_relief_rates :
    reliefAtConsumption withoutNocOverExploited 500 = some 50 ∧
    reliefAtConsumption lateRenewalOverExploited 500 = some 60 ∧
    reliefAtConsumption excessExtractionOverExploited 500 = some 65 := by
  decide

theorem the_exact_consumption_breakpoints_enter_the_higher_columns :
    consumptionColumn 199 = 0 ∧ consumptionColumn 200 = 1 ∧
    consumptionColumn 999 = 1 ∧ consumptionColumn 1000 = 2 ∧
    consumptionColumn 4999 = 2 ∧ consumptionColumn 5000 = 3 := by
  decide

theorem using_excess_alone_can_select_a_different_group_three_column_from_total_consumption :
    consumptionColumn 100 ≠ consumptionColumn 1100 ∧
    reliefAtConsumption excessExtractionOverExploited 100 = some 75 ∧
    reliefAtConsumption excessExtractionOverExploited 1100 = some 55 := by
  decide

private def withinSixtyOfSchemeEvent (eventDay actionDay : Nat) : Prop :=
  eventDay ≤ actionDay ∧ actionDay ≤ eventDay + 60

theorem the_memo_issue_date_and_the_communication_date_produce_separate_sixty_day_clocks :
    ¬ withinSixtyOfSchemeEvent 0 62 ∧ withinSixtyOfSchemeEvent 5 62 := by
  unfold withinSixtyOfSchemeEvent
  decide

private def ordinarySchemeReviewRoute (portalGrievance missedPaymentPeriod : Bool) : Prop :=
  portalGrievance = true ∧ missedPaymentPeriod = false

theorem the_late_payment_representation_bar_does_not_erase_the_portal_grievance_route :
    ordinarySchemeReviewRoute true false ∧ ¬ ordinarySchemeReviewRoute true true := by
  unfold ordinarySchemeReviewRoute
  decide

private def compensationStartAfterScheme (projectStart : Nat) : Nat :=
  max 20200924 projectStart

theorem the_scheme_uses_the_later_of_the_2020_guidelines_date_and_project_commencement :
    compensationStartAfterScheme 20180101 = 20200924 ∧
    compensationStartAfterScheme 20210301 = 20210301 := by
  decide

private def stateConditionPreservedByNationalGuidelines (moreStringent inconsistent : Bool) : Prop :=
  moreStringent = true ∨ inconsistent = false

theorem the_guidelines_distinguish_inconsistent_state_rules_from_more_stringent_state_conditions :
    stateConditionPreservedByNationalGuidelines true true ∧
    ¬ stateConditionPreservedByNationalGuidelines false true := by
  unfold stateConditionPreservedByNationalGuidelines
  decide

private def onlyDomesticProjectExempt (onlyDrinkingAndDomestic : Bool) (dailyVolume : Nat) : Prop :=
  onlyDrinkingAndDomestic = true ∧ dailyVolume ≤ 5

private def residentialExemptionApplies (domesticUseOnly groundwaterPool : Bool) (dailyVolume : Nat) : Prop :=
  domesticUseOnly = true ∧ groundwaterPool = false ∧ dailyVolume ≤ 20

theorem the_two_domestic_exemptions_retain_their_distinct_purpose_and_pool_conditions :
    onlyDomesticProjectExempt true 5 ∧ ¬ onlyDomesticProjectExempt false 5 ∧
    residentialExemptionApplies true false 20 ∧ ¬ residentialExemptionApplies true true 20 := by
  unfold onlyDomesticProjectExempt residentialExemptionApplies
  decide

private def table51NoOrdinaryCharge (dailyVolume : Nat) : Prop :=
  dailyVolume ≤ 25

theorem the_table_five_one_no_charge_band_can_include_a_project_that_still_requires_a_permit :
    table51NoOrdinaryCharge 25 ∧ ¬ residentialExemptionApplies true false 25 := by
  unfold table51NoOrdinaryCharge residentialExemptionApplies
  decide

private def annualAuditInterval : Nat := 1
private def amendedAuditIntervalYears : Nat := 2
private def originalAuditSubmissionMonths : Nat := 3
private def amendedAuditSubmissionMonths : Nat := 3

theorem the_2023_amendment_separates_the_biennial_audit_from_the_three_month_submission_deadline :
    annualAuditInterval < amendedAuditIntervalYears ∧ amendedAuditIntervalYears = 2 ∧
    amendedAuditSubmissionMonths = 3 ∧ originalAuditSubmissionMonths = amendedAuditSubmissionMonths := by
  decide

private def projectPiezometerRequired
    (designatedIndustrialArea hardRock : Bool) (dailyVolume : Nat) : Prop :=
  designatedIndustrialArea = false ∧
  (if hardRock then 100 < dailyVolume else 500 < dailyVolume)

theorem the_project_monitoring_trigger_depends_on_area_status_and_aquifer_type :
    projectPiezometerRequired false true 101 ∧ ¬ projectPiezometerRequired false false 101 ∧
    projectPiezometerRequired false false 501 ∧ ¬ projectPiezometerRequired true false 501 := by
  unfold projectPiezometerRequired
  decide

private def impactStudyRequired (safe alluvium : Bool) (dailyVolume : Nat) : Prop :=
  (if safe then (if alluvium then 2000 else 500) else 100) < dailyVolume

theorem the_impact_study_threshold_changes_with_assessment_status_and_alluvium :
    impactStudyRequired false true 101 ∧ ¬ impactStudyRequired true true 501 ∧
    impactStudyRequired true false 501 ∧ ¬ impactStudyRequired true true 2000 := by
  unfold impactStudyRequired
  decide

private def wetlandAbstractionReviewReady (proposal priorAppropriateConsent : Bool) : Prop :=
  proposal = true ∧ priorAppropriateConsent = true

theorem the_wetland_proximity_proposal_does_not_supply_the_prior_local_consent :
    wetlandAbstractionReviewReady true true ∧ ¬ wetlandAbstractionReviewReady true false := by
  unfold wetlandAbstractionReviewReady
  decide

private def amendedOwnerChangeTrigger (possessionTaken : Bool) (elapsedDays : Nat) : Prop :=
  possessionTaken = true ∧ elapsedDays ≤ 60

theorem the_noc_ownership_change_clock_uses_possession_and_a_sixty_day_period :
    amendedOwnerChangeTrigger true 60 ∧ ¬ amendedOwnerChangeTrigger true 61 ∧
    ¬ amendedOwnerChangeTrigger false 30 := by
  unfold amendedOwnerChangeTrigger
  decide

private def originalChargeReference : Nat := 6
private def originalMonitoringReference : Nat := 15
private def currentChargeReference : Nat := 5
private def currentMonitoringReference : Nat := 14

theorem the_2023_substitutions_correct_the_two_original_noc_cross_references :
    originalChargeReference ≠ currentChargeReference ∧ currentChargeReference = 5 ∧
    originalMonitoringReference ≠ currentMonitoringReference ∧ currentMonitoringReference = 14 := by
  decide

private def qualifiesForDeemedRenewalExtension (daysBeforeExpiry : Nat) (authorityUnableToProcess : Bool) : Prop :=
  90 ≤ daysBeforeExpiry ∧ authorityUnableToProcess = true

theorem a_short_notice_renewal_filing_does_not_supply_the_timely_extension_condition :
    qualifiesForDeemedRenewalExtension 90 true ∧ ¬ qualifiesForDeemedRenewalExtension 89 true ∧
    ¬ qualifiesForDeemedRenewalExtension 90 false := by
  unfold qualifiesForDeemedRenewalExtension
  decide

private def industryRenewalYears (overExploited : Bool) : Nat :=
  if overExploited then 2 else 3

theorem an_industrial_renewal_uses_the_new_assessment_category :
    industryRenewalYears false = 3 ∧ industryRenewalYears true = 2 := by
  decide

private def constructionExtensionPermitted (alreadyExtended : Bool) (requestedYears : Nat) : Prop :=
  alreadyExtended = false ∧ requestedYears ≤ 2

theorem the_unbuilt_well_extension_is_limited_to_two_years_and_one_grant :
    constructionExtensionPermitted false 2 ∧ ¬ constructionExtensionPermitted false 3 ∧
    ¬ constructionExtensionPermitted true 1 := by
  unfold constructionExtensionPermitted
  decide

private def newIndustryEligibleInOverExploitedUnit (msme packagedWater : Bool) : Prop :=
  msme = true ∧ packagedWater = false

theorem a_new_packaged_water_industry_remains_outside_the_over_exploited_msme_exception :
    newIndustryEligibleInOverExploitedUnit true false ∧
    ¬ newIndustryEligibleInOverExploitedUnit true true ∧
    ¬ newIndustryEligibleInOverExploitedUnit false false := by
  unfold newIndustryEligibleInOverExploitedUnit
  decide

private def originalUpLegacyRegistrationDays : Nat := 90
private def amendedUpLegacyRegistrationMonths : Nat := 12
private def amendedUpRuleAnchor : String := "Rules"

theorem the_up_legacy_registration_amendment_changes_both_the_period_and_the_anchor :
    originalUpLegacyRegistrationDays = 90 ∧ amendedUpLegacyRegistrationMonths = 12 ∧
    amendedUpRuleAnchor ≠ "Act" := by
  decide

private def upFreshNoDecisionDeeming (isFresh undecided : Bool) (elapsedDays : Nat) : Prop :=
  isFresh = true ∧ undecided = true ∧ 30 < elapsedDays

theorem the_up_fresh_application_deeming_clause_does_not_describe_the_renewal_review :
    upFreshNoDecisionDeeming true true 31 ∧ ¬ upFreshNoDecisionDeeming false true 31 := by
  unfold upFreshNoDecisionDeeming
  decide

private def upOriginalTreatmentMonths : Nat := 12
private def upAmendedTreatmentMonths : Nat := 24
private def upOriginalInspectionMonths : Nat := 2
private def upAmendedInspectionMonths : Nat := 12

theorem the_up_first_amendment_lengthens_treatment_and_inspection_on_different_clocks :
    upOriginalTreatmentMonths < upAmendedTreatmentMonths ∧
    upOriginalInspectionMonths < upAmendedInspectionMonths ∧
    upAmendedInspectionMonths < upAmendedTreatmentMonths := by
  decide

private def haryanaLateFeeNoticeWindow (date : Nat) : Prop :=
  date ≤ 20261130

private def haryanaStateNocStillRequired (userExempt : Bool) : Prop :=
  userExempt = false

theorem the_haryana_late_fee_window_does_not_remove_the_groundwater_permission_requirement :
    haryanaLateFeeNoticeWindow 20261130 ∧ ¬ haryanaLateFeeNoticeWindow 20261201 ∧
    haryanaStateNocStillRequired false := by
  unfold haryanaLateFeeNoticeWindow haryanaStateNocStillRequired
  decide

private def haryanaTariffSubsectionApril2022 : Option Nat := some 1
private def haryanaTariffSubsectionAugust2022 : Option Nat := none
private def haryanaAppealTargetSubsection : Nat := 1

theorem the_haryana_tariff_appeal_still_points_to_the_subsection_removed_in_august_2022 :
    haryanaTariffSubsectionApril2022 = some haryanaAppealTargetSubsection ∧
    haryanaTariffSubsectionAugust2022 ≠ some haryanaAppealTargetSubsection := by
  decide

private def rajasthanAuthorityOperationalUnderAct (commencement establishment : Bool) : Prop :=
  commencement = true ∧ establishment = true

theorem the_rajasthan_act_requires_distinct_commencement_and_authority_establishment_evidence :
    rajasthanAuthorityOperationalUnderAct true true ∧
    ¬ rajasthanAuthorityOperationalUnderAct true false ∧
    ¬ rajasthanAuthorityOperationalUnderAct false true := by
  unfold rajasthanAuthorityOperationalUnderAct
  decide

private def rajasthanOverrideTextApplies (otherStateLaw conflicting : Bool) : Prop :=
  otherStateLaw = true ∧ conflicting = true

theorem the_rajasthan_override_clause_is_addressed_to_inconsistent_state_law :
    rajasthanOverrideTextApplies true true ∧ ¬ rajasthanOverrideTextApplies false true := by
  unfold rajasthanOverrideTextApplies
  decide

private def biharDecemberGazettePrintsBill : Bool := true
private def biharInNovemberSchemeAnnex : Bool := true
private def biharCentralCoverageDisplacedByBill (actOperative regulatoryChangeShown : Bool) : Prop :=
  actOperative = true ∧ regulatoryChangeShown = true

theorem publication_of_the_bihar_bill_does_not_itself_displace_the_scheme_annex :
    biharDecemberGazettePrintsBill = true ∧ biharInNovemberSchemeAnnex = true ∧
    ¬ biharCentralCoverageDisplacedByBill false false := by
  unfold biharCentralCoverageDisplacedByBill
  decide

private def haryanaAuthorityGrantsOrdinaryPermission
    (canalActPermission authorityConstituted : Bool) : Prop :=
  canalActPermission = false ∧ authorityConstituted = true

theorem the_haryana_permission_clause_distinguishes_canal_permissions_and_the_interim_issuer :
    haryanaAuthorityGrantsOrdinaryPermission false true ∧
    ¬ haryanaAuthorityGrantsOrdinaryPermission true true ∧
    ¬ haryanaAuthorityGrantsOrdinaryPermission false false := by
  unfold haryanaAuthorityGrantsOrdinaryPermission
  decide

end Legal.IndiaGroundwaterPermittingAndDisputes
