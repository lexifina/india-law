import Lean

/-!
# Karnataka service guarantees and Bengaluru governance

The audit records the texts, versions and examples used as inputs here.
-/

namespace IndiaKarnatakaServicesAndGovernance

def sakalaAmendmentActNumber : Nat := 39
def grievanceNotificationActNumber : Nat := 28
def municipalitiesAmendmentActNumber : Nat := 28

theorem the_grievance_schedule_cites_the_municipalities_act_number_for_sakala :
    grievanceNotificationActNumber = municipalitiesAmendmentActNumber ∧
    grievanceNotificationActNumber ≠ sakalaAmendmentActNumber := by decide

def formerScheduleChangeWord : String := "shall"
def newScheduleChangeWord : String := "may"
def sakalaActAmendmentCommencement : Nat := 20260904
def illustrativeThreeMonthEnd : Nat := 20261204
def sakalaRateGazetteDate : Nat := 20261028

theorem the_schedule_power_uses_new_language_and_a_restart_of_the_three_month_clock :
    formerScheduleChangeWord ≠ newScheduleChangeWord ∧
    sakalaActAmendmentCommencement < sakalaRateGazetteDate ∧
    sakalaRateGazetteDate < illustrativeThreeMonthEnd := by decide

def rateNoticeStatedAmendmentInstruction : Nat := 4
def actualRateAmendmentInstruction : Nat := 2
def principalRatePowerAddress : Nat := 4

theorem the_rate_notice_uses_the_principal_section_number_as_the_amending_instruction :
    rateNoticeStatedAmendmentInstruction = principalRatePowerAddress ∧
    rateNoticeStatedAmendmentInstruction ≠ actualRateAmendmentInstruction := by decide

def englishRateHeadingHasDay : Bool := false
def grievanceOrderRecitedRateDay : Nat := 20261017

theorem the_rate_notice_omits_the_day_given_by_the_subsequent_grievance_order :
    englishRateHeadingHasDay = false ∧ grievanceOrderRecitedRateDay < sakalaRateGazetteDate := by decide

def dailyBandForDelayDay (day : Nat) : Nat :=
  if day ≤ 5 then 20 else if day ≤ 10 then 40 else
  if day ≤ 15 then 60 else if day ≤ 20 then 80 else 100

def tieredDelayCost (days : Nat) : Nat :=
  (List.range (min days 25)).foldl (fun cost slot => cost + dailyBandForDelayDay (slot + 1)) 0

theorem the_notice_sets_cumulative_delay_bands_and_a_total_cap :
    [5, 10, 15, 20, 25].map tieredDelayCost = [100, 300, 600, 1000, 1500] ∧
    tieredDelayCost 26 = 1500 := by decide

def statutoryFallbackDelayCost (days : Nat) : Nat := min (20 * days) 500

theorem the_default_act_rate_and_notified_tiers_yield_different_amounts :
    statutoryFallbackDelayCost 10 = 200 ∧ tieredDelayCost 10 = 300 ∧
    statutoryFallbackDelayCost 25 = 500 ∧ tieredDelayCost 25 = 1500 := by decide

def initialPunitiveCostCeiling : Nat := 1500
def initialPunitiveStatuteDescribesCeiling : Bool := true
def initialPunitiveNoticeDescribesFixedAmount : Bool := true

theorem the_first_grievance_cost_has_a_statutory_ceiling_and_a_notified_fixed_figure :
    initialPunitiveStatuteDescribesCeiling = true ∧ initialPunitiveNoticeDescribesFixedAmount = true ∧
    initialPunitiveCostCeiling = 1500 := by decide

def repeatPunitiveCostNotified : Nat := 1500

theorem the_notified_repeat_amount_equals_the_first_grievance_amount :
    repeatPunitiveCostNotified = initialPunitiveCostCeiling ∧
    repeatPunitiveCostNotified - initialPunitiveCostCeiling = 0 := by decide

def notifiedDeficientServiceCost : Nat := 1500
def revisionCompensationCondition (delayed deficient wronglyDenied : Bool) : Bool :=
  (delayed || deficient) && wronglyDenied

theorem the_deficiency_rate_and_revision_compensation_have_separate_conditions :
    notifiedDeficientServiceCost = 1500 ∧
    revisionCompensationCondition false true true = true ∧
    revisionCompensationCondition false true false = false := by decide

def permittedRevisionAge (completedMonths : Nat) : Bool := decide (completedMonths ≤ 3)

theorem the_suo_motu_revision_text_has_a_three_month_outer_limit :
    permittedRevisionAge 3 = true ∧ permittedRevisionAge 4 = false := by decide

def prejudicialRevisionOrderMayIssue (prejudicial heard : Bool) : Bool := !prejudicial || heard
def revisedJurisdictionBarNamesGovernment : Bool := true

theorem the_revision_hearing_condition_sits_alongside_the_government_jurisdiction_bar :
    prejudicialRevisionOrderMayIssue true false = false ∧
    prejudicialRevisionOrderMayIssue true true = true ∧
    revisedJurisdictionBarNamesGovernment = true := by decide

inductive CaseActor where
  | citizen | publicServant | competentOfficer | appellateAuthority | government
  deriving DecidableEq, BEq

def costOrderActors : List CaseActor := [.competentOfficer, .appellateAuthority, .government]
def officerAppealApplicant : CaseActor := .publicServant
def citizenAppealApplicant : CaseActor := .citizen
def punitiveOrderBorrowsCompensationRemedies : Bool := true

theorem the_punitive_cost_remedies_refer_back_to_procedures_with_different_parties :
    costOrderActors.contains .government = true ∧ officerAppealApplicant ≠ citizenAppealApplicant ∧
    punitiveOrderBorrowsCompensationRemedies = true := by decide

def officerReceiptAppealDays : Nat := 30
def citizenRejectionOrExpiryAppealDays : Nat := 30
def citizenAppealExpressCondonation : Bool := true
def officerAppealExpressCondonation : Bool := false

theorem the_two_sakala_appeal_clauses_share_a_duration_and_use_distinct_conditions :
    officerReceiptAppealDays = citizenRejectionOrExpiryAppealDays ∧
    citizenAppealExpressCondonation ≠ officerAppealExpressCondonation := by decide

inductive DefaultingRole where
  | designated | competent | appellate
  deriving DecidableEq

inductive RecoveryAuthority where
  | competentOfficer | appellateAuthority | departmentHead | administrativeSecretary
  deriving DecidableEq

def recoveryAuthority (role : DefaultingRole) (headIsAppellate : Bool) : RecoveryAuthority :=
  match role with
  | .designated => .competentOfficer
  | .competent => .appellateAuthority
  | .appellate => if headIsAppellate then .administrativeSecretary else .departmentHead

theorem revised_rule_fifteen_separates_recovery_by_the_officer_in_default :
    recoveryAuthority .designated false = .competentOfficer ∧
    recoveryAuthority .competent false = .appellateAuthority ∧
    recoveryAuthority .appellate false = .departmentHead ∧
    recoveryAuthority .appellate true = .administrativeSecretary := by decide

def liabilityNoticeDaysAfterPayment : Nat := 15
def liabilityRepresentationDaysAfterReceipt : Nat := 7

theorem the_sakala_liability_procedure_sets_separate_notice_and_representation_periods :
    liabilityNoticeDaysAfterPayment = 15 ∧ liabilityRepresentationDaysAfterReceipt = 7 := by decide

def satisfiesRecoveryProcedure (heard attributable : Bool) : Bool := heard && attributable

theorem recovery_under_revised_rule_fifteen_requires_a_hearing_and_a_finding_of_default :
    satisfiesRecoveryProcedure true true = true ∧ satisfiesRecoveryProcedure false true = false ∧
    satisfiesRecoveryProcedure true false = false := by decide

def sakalaRuleDraftPublication : Nat := 20261009
def sakalaRuleFinalOrderDate : Nat := 20261104
def sakalaRuleFinalPublication : Nat := 20261116

theorem the_sakala_rule_draft_order_and_final_publication_are_distinct_events :
    sakalaRuleDraftPublication < sakalaRuleFinalOrderDate ∧
    sakalaRuleFinalOrderDate < sakalaRuleFinalPublication := by decide

def grievanceServiceEligible (registered hasNumber : Bool) : Bool := registered && hasNumber

theorem the_grievance_service_uses_registration_and_a_praja_seva_number :
    grievanceServiceEligible true true = true ∧ grievanceServiceEligible true false = false ∧
    grievanceServiceEligible false true = false := by decide

def l1AssignedDays : Nat := 21
def wrongCategoryReassignmentDays : Nat := 7
def reassignmentOverallCap : Nat := 28

theorem the_grievance_reassignment_period_matches_the_notified_overall_cap :
    l1AssignedDays + wrongCategoryReassignmentDays = reassignmentOverallCap := by decide

def regularGrievanceClockHasAssignmentGate : Bool := true
def categoryRerouteCapRunsFromRegistration : Bool := true
def ordinaryGrievanceClockStart (registered assigned : Nat) : Nat := max registered assigned

theorem the_regular_grievance_clock_and_the_wrong_category_cap_use_different_events :
    regularGrievanceClockHasAssignmentGate = true ∧ categoryRerouteCapRunsFromRegistration = true ∧
    ordinaryGrievanceClockStart 0 3 = 3 ∧ ordinaryGrievanceClockStart 0 3 ≠ 0 := by decide

def portalEscalationTriggersAppeal (expired negativeFeedback : Bool) : Bool :=
  expired || negativeFeedback
def grievanceAppealDisposalDays : Nat × Nat := (21, 21)

theorem the_portal_counts_both_late_disposal_and_negative_feedback_as_escalation_cases :
    portalEscalationTriggersAppeal true false = true ∧ portalEscalationTriggersAppeal false true = true ∧
    portalEscalationTriggersAppeal false false = false ∧ grievanceAppealDisposalDays = (21, 21) := by decide

def grievanceLegallyRedressed (disposedOnMerits reportUploaded : Bool) : Bool :=
  disposedOnMerits && reportUploaded

theorem the_grievance_schedule_requires_both_merits_disposal_and_the_online_report :
    grievanceLegallyRedressed true true = true ∧ grievanceLegallyRedressed false true = false ∧
    grievanceLegallyRedressed true false = false := by decide

def bengaluruActAppointedDay : Nat := 20250515
def appointmentNoticeDay : Nat := 20250514
def transitionalFunctionaryPowersContinue (reconstituted : Bool) : Bool := !reconstituted

theorem the_bengaluru_commencement_and_bounded_functionary_continuation_have_separate_triggers :
    appointmentNoticeDay < bengaluruActAppointedDay ∧
    transitionalFunctionaryPowersContinue false = true ∧
    transitionalFunctionaryPowersContinue true = false := by decide

def formerBBMPAct : Nat × Nat := (2020, 53)
def bengaluruRepealAct : Nat × Nat := (2025, 36)
def savedMunicipalInstrumentRemains (saved superseded : Bool) : Bool := saved && !superseded

theorem the_bengaluru_repeal_retains_saved_instruments_subject_to_supersession :
    formerBBMPAct ≠ bengaluruRepealAct ∧ savedMunicipalInstrumentRemains true false = true ∧
    savedMunicipalInstrumentRemains true true = false := by decide

def firstBengaluruAmendedFunctionSections : List Nat := [8, 14]
def laterSectionEightUsesExpressCorporationRelation : Bool := false

theorem act_sixty_rewrites_both_bengaluru_function_provisions :
    firstBengaluruAmendedFunctionSections = [8, 14] ∧ laterSectionEightUsesExpressCorporationRelation = false := by decide

def secondBengaluruActNumber : Nat × Nat := (2026, 1)
def secondBengaluruAddedExOfficioSeats : Nat := 3

theorem the_second_bengaluru_amendment_adds_three_named_ex_officio_seats :
    secondBengaluruActNumber = (2026, 1) ∧ secondBengaluruAddedExOfficioSeats = 3 := by decide

def newAreaDelimitationMonths : Nat := 3
def newAreaElectionOuterMonths : Nat := 6
def remainingTermPermitsNewAreaElection (months : Nat) : Bool := decide (6 < months)

theorem the_new_area_election_clock_is_distinct_from_delimitation_and_the_remaining_term_rule :
    newAreaDelimitationMonths < newAreaElectionOuterMonths ∧
    remainingTermPermitsNewAreaElection 5 = false ∧ remainingTermPermitsNewAreaElection 7 = true := by decide

def januaryCompoundingRequiresGovernmentApproval : Bool := true
def januaryOccupancyProvisoRetained : Bool := false

theorem the_january_occupancy_amendment_adds_government_approval_and_omits_the_proviso :
    januaryCompoundingRequiresGovernmentApproval = true ∧ januaryOccupancyProvisoRetained = false := by decide

def streetCornerPrintedTarget : Nat := 234
def streetCornerFloorAreaTarget : Nat := 226
def streetCornerBillTarget : Nat := 226

theorem the_bill_redirects_the_street_corner_benefit_to_the_relinquishment_section :
    streetCornerPrintedTarget ≠ streetCornerFloorAreaTarget ∧
    streetCornerBillTarget = streetCornerFloorAreaTarget := by decide

def plinthPrintedModifiedLicenceTarget : Nat := 245
def modifiedLicenceActualTarget : Nat := 237
def plinthBillModifiedLicenceTarget : Nat := 237

theorem the_bill_redirects_the_plinth_reference_to_the_modified_licence_section :
    plinthPrintedModifiedLicenceTarget ≠ modifiedLicenceActualTarget ∧
    plinthBillModifiedLicenceTarget = modifiedLicenceActualTarget := by decide

def principalPlannerRankJoiningWord : String := "of"
def billPlannerRankJoiningWord : String := "or"

theorem the_bill_quotes_a_different_joining_word_in_the_existing_planner_rank_title :
    principalPlannerRankJoiningWord ≠ billPlannerRankJoiningWord := by decide

def principalSanctionPhrase : String := "verification and advice of"
def billSanctionAnchorPhrase : String := "verification and advise of"

theorem the_planning_insertion_uses_a_different_spelling_from_the_printed_trigger :
    principalSanctionPhrase ≠ billSanctionAnchorPhrase := by decide

inductive CorporationOfficer where
  | chiefCommissioner | cityCommissioner
  deriving DecidableEq

def proposedFeePublicationOfficer : CorporationOfficer := .cityCommissioner
def retainedRateNotificationOfficer : CorporationOfficer := .chiefCommissioner

theorem the_proposed_fee_publication_amendment_leaves_a_different_officer_in_subsection_two :
    proposedFeePublicationOfficer ≠ retainedRateNotificationOfficer := by decide

def oldCityBuildingByelawApproval : String := "Greater Bengaluru Authority"
def proposedCityBuildingByelawApproval : String := "Government"
def proposedCityByelawAmendmentDraftMonths : Nat := 1

theorem the_proposed_city_building_byelaw_route_changes_approval_and_adds_a_draft_period :
    oldCityBuildingByelawApproval ≠ proposedCityBuildingByelawApproval ∧
    proposedCityByelawAmendmentDraftMonths = 1 := by decide

def originalModelByelawRequiresGovernmentApproval : Bool := false
def proposedModelByelawRequiresGovernmentApproval : Bool := true
def proposedModelByelawDraftMonths : Nat := 1

theorem the_proposed_model_byelaw_route_adds_government_approval_to_a_month_of_prepublication :
    originalModelByelawRequiresGovernmentApproval ≠ proposedModelByelawRequiresGovernmentApproval ∧
    proposedModelByelawDraftMonths = 1 := by decide

def currentModelByelawOverrideText : String := "section 318"
def proposedModelByelawOverrideText : String := "existing bye-laws"

theorem the_bill_changes_the_object_of_the_model_byelaw_override :
    currentModelByelawOverrideText ≠ proposedModelByelawOverrideText := by decide

def fullPaymentPrecedesPermissionUnderBill (allRequiredPaid : Bool) : Bool := allRequiredPaid

theorem the_bill_places_complete_payment_before_the_building_permission :
    fullPaymentPrecedesPermissionUnderBill true = true ∧
    fullPaymentPrecedesPermissionUnderBill false = false := by decide

def proposedOccupancyPlannerTitle : String := "Chief Town Planner"
def originalOccupancyPlannerTitle : String := "Additional Chief Town Planner"
def proposedOccupancyArchitectCondition : String := "empanelled architect"

theorem the_bill_adds_a_planner_alternative_and_names_an_empanelled_architect :
    proposedOccupancyPlannerTitle ≠ originalOccupancyPlannerTitle ∧
    proposedOccupancyArchitectCondition = "empanelled architect" := by decide

def proposedDemolitionApplicationEligible (ownerRequests validGround : Bool) : Bool :=
  ownerRequests && validGround

theorem the_new_demolition_permission_clause_is_conditioned_on_an_owner_request :
    proposedDemolitionApplicationEligible true true = true ∧
    proposedDemolitionApplicationEligible false true = false := by decide

def statutoryPlinthCertificateDays : Nat := 15
def statutoryOccupancyApplicationDays : Nat := 30

theorem the_plinth_and_occupancy_provisions_use_separate_durations :
    statutoryPlinthCertificateDays = 15 ∧ statutoryOccupancyApplicationDays = 30 ∧
    statutoryPlinthCertificateDays < statutoryOccupancyApplicationDays := by decide

def advertisementDraftCataloguedInForce : Nat := 20251113
def advertisementFinalPublication : Nat := 20260113

theorem the_advertisement_draft_metadata_date_precedes_final_publication :
    advertisementDraftCataloguedInForce < advertisementFinalPublication := by decide

def advertisementRepealedInstrumentKind : String := "bye-laws"
def advertisementPendingProceedingInstrumentKind : String := "Rules"
def advertisementSavingsPrintedTarget : Nat := 1
def advertisementRepealHasPrintedSubRuleOne : Bool := false

theorem the_advertisement_saving_clause_uses_a_different_type_and_an_unprinted_subdivision :
    advertisementRepealedInstrumentKind ≠ advertisementPendingProceedingInstrumentKind ∧
    advertisementSavingsPrintedTarget = 1 ∧ advertisementRepealHasPrintedSubRuleOne = false := by decide

def advertisementDemandAppealPriorDepositPercent : Nat := 50
def advertisementOrdinaryAppealDays : Nat := 30
def advertisementAppealCondonationCapDays : Nat := 30

theorem the_advertisement_rules_use_a_demand_appeal_deposit_and_separate_time_limits :
    advertisementDemandAppealPriorDepositPercent * 12000 / 100 = 6000 ∧
    advertisementOrdinaryAppealDays = 30 ∧ advertisementAppealCondonationCapDays = 30 := by decide

def legacyAdvertisementOneTimeApplicationMonths : Nat := 3
def legacyAdvertisementNeedsNoArrears : Bool := true
def existingPublicAdvertisingRightsCanBeSaved : Bool := true

theorem the_advertisement_rules_distinguish_saved_public_rights_from_the_legacy_application_window :
    existingPublicAdvertisingRightsCanBeSaved = true ∧
    legacyAdvertisementOneTimeApplicationMonths = 3 ∧ legacyAdvertisementNeedsNoArrears = true := by decide

def illustrationLastInterestDay : Nat := 20231222
def illustrationPaymentDay : Nat := 20231223
def printedIllustrationIsAnExample : Bool := true

theorem the_tax_illustration_dates_precede_the_governance_acts_appointed_day :
    printedIllustrationIsAnExample = true ∧ illustrationLastInterestDay < illustrationPaymentDay ∧
    illustrationPaymentDay < bengaluruActAppointedDay := by decide

end IndiaKarnatakaServicesAndGovernance
