import LegalProofs.History

/-!
# Insolvency and Bankruptcy Code 2026 rollout

The audit report supplies the source addresses and premises. Calendar dates used
for ordering have the format YYYYMMDD. An absent appointment refers to the
published records reviewed through 9 December 2026.
-/

set_option autoImplicit false

namespace Legal.IndiaInsolvencyRollout

private def actStart : Nat := 20260526
private def juneRegulationsStart : Nat := 20260602

private def withinWithdrawalWindow (committeeDay submissionDay closingDay : Nat) : Bool :=
  decide (committeeDay ≤ submissionDay ∧ submissionDay ≤ closingDay)

theorem withdrawal_between_two_invitations_has_different_outcomes :
    ∃ committeeDay expressionDay filingDay planRequestDay : Nat,
      committeeDay < expressionDay ∧ expressionDay < filingDay ∧ filingDay < planRequestDay ∧
      withinWithdrawalWindow committeeDay filingDay planRequestDay = true ∧
      withinWithdrawalWindow committeeDay filingDay expressionDay = false := by
  exact ⟨23, 60, 80, 105, by decide⟩

private inductive Nominator where
  | applicant
  | board
  deriving DecidableEq

private def form6Nominator : Nominator := .applicant
private def section16ForSection10 : Nominator := .board

private def canCompleteForm6 (nominee : Option Nominator) : Bool :=
  nominee == some form6Nominator

theorem section10_appointment_can_proceed_without_an_applicant_nominee :
    canCompleteForm6 none = false ∧
      canCompleteForm6 (some section16ForSection10) = false ∧
      canCompleteForm6 (some .applicant) = true := by
  decide

private def omittedFastTrackSections : List Nat := [55, 56, 57, 58]
private def formFastTrackEligibility : Nat := 55
private def printedFilingChapters : List Nat := [2, 4]
private def omittedFastTrackChapter : Nat := 4
private def successorChapterAppointment : Option Nat := none

theorem the_forms_keep_omitted_fast_track_addresses :
    omittedFastTrackSections.contains formFastTrackEligibility = true ∧
      printedFilingChapters.contains omittedFastTrackChapter = true ∧
      successorChapterAppointment = none := by
  decide

private def dissolutionSurplus (realisation costs : Nat) : Nat := realisation - costs
private def earlyDissolutionStart : Nat := actStart
private def fundAppointment : Option Nat := none

theorem surplus_credit_starts_without_a_fund_appointment_in_the_register :
    earlyDissolutionStart = 20260526 ∧ fundAppointment = none ∧
      ∃ realisation costs : Nat, 0 < dissolutionSurplus realisation costs := by
  exact ⟨by decide, by decide, ⟨120, 100, by decide⟩⟩

private def ordinaryLiquidationDays : Nat := 180
private def largestExtensionDays : Nat := 90
private def daysInExampleLiquidationYear : Nat := 365

theorem liquidation_savings_can_preserve_a_longer_deadline :
    ∃ openingDate : Nat,
      actStart ≤ openingDate ∧ openingDate < juneRegulationsStart ∧
      ordinaryLiquidationDays + largestExtensionDays < daysInExampleLiquidationYear := by
  exact ⟨20260528, by decide⟩

private def oldStakeholderListAppealTarget : Nat := 42
private def omittedLiquidationClaimSections : List Nat := [38, 39, 40, 41, 42]
private def septemberCorrectionIssue : Nat := 20260922

theorem regulation31s_appeal_reference_outlived_section42 :
    omittedLiquidationClaimSections.contains oldStakeholderListAppealTarget = true ∧
      actStart < septemberCorrectionIssue := by
  decide

private inductive PrepackEvidence where
  | professionalApproval
  | directorsDeclaration
  deriving DecidableEq

private def section54aEvidence (clause : Char) : Option PrepackEvidence :=
  if clause == 'e' then some .professionalApproval
  else if clause == 'f' then some .directorsDeclaration
  else none

private def formP8DeclarationCitation : Char := 'e'

theorem form_p8_points_to_nomination_instead_of_the_directors_declaration :
    section54aEvidence formP8DeclarationCitation = some .professionalApproval ∧
      section54aEvidence 'f' = some .directorsDeclaration := by
  decide

private def former54c3Clauses : List Char := ['a', 'b', 'c', 'd']
private def substituted54c3Clauses : List Char := []
private def avoidanceDeclarationCitation : Char := 'c'

theorem avoidance_declaration_keeps_an_address_removed_by_the_section54c_substitution :
    former54c3Clauses.contains avoidanceDeclarationCitation = true ∧
      substituted54c3Clauses.contains avoidanceDeclarationCitation = false := by
  decide

private def penaltyFloor (days : Nat) : Nat := 100000 * days
private def quantifiableCap (loss gain : Nat) : Nat := 3 * max loss gain
private def unquantifiableCap : Nat := 50000000

theorem section235a_caps_can_fall_below_the_daily_floor :
    (∀ penalty : Nat, penaltyFloor 1 ≤ penalty → ¬ penalty ≤ quantifiableCap 20000 0) ∧
      (∀ penalty : Nat, penaltyFloor 501 ≤ penalty → ¬ penalty ≤ unquantifiableCap) := by
  constructor
  · intro penalty floor
    exact Nat.not_le_of_gt (Nat.lt_of_lt_of_le (by decide : quantifiableCap 20000 0 < penaltyFloor 1) floor)
  · intro penalty floor
    exact Nat.not_le_of_gt (Nat.lt_of_lt_of_le (by decide : unquantifiableCap < penaltyFloor 501) floor)

private def statuteRequiresNoPlanReport (noPlan : Bool) : Bool := noPlan
private def regulation17bAllowsApplication (noPlan creditorApproval : Bool) : Bool :=
  noPlan && creditorApproval

theorem creditor_approval_can_gate_a_report_the_code_requires :
    statuteRequiresNoPlanReport true = true ∧
      regulation17bAllowsApplication true false = false ∧
      regulation17bAllowsApplication true true = true := by
  decide

private inductive UtilityOutput where
  | recordOfDefault
  | informationOfDispute
  deriving DecidableEq

private def disputedOutput (day : Nat) : UtilityOutput :=
  if day < juneRegulationsStart then .recordOfDefault else .informationOfDispute

private def namedInSection7 (fromFinancialInstitution : Bool) (output : UtilityOutput) : Bool :=
  fromFinancialInstitution && (output == .recordOfDefault)

theorem disputed_record_can_match_section7s_sufficiency_description_during_rollout :
    actStart < juneRegulationsStart ∧
      namedInSection7 true (disputedOutput actStart) = true ∧
      namedInSection7 true (disputedOutput juneRegulationsStart) = false := by
  decide

private def retainedGovernmentRuleTarget : Nat × Nat × Char := (9, 3, 'e')
private def newBoardRegulationTarget : Nat × Nat × Char := (9, 3, 'e')
private def governmentRuleOmissionDate : Option Nat := none

theorem the_two_delegation_entries_can_overlap_after_commencement :
    retainedGovernmentRuleTarget = newBoardRegulationTarget ∧
      actStart = 20260526 ∧ governmentRuleOmissionDate = none := by
  decide

private def capitalReductionDefaultCitation : Nat × Option Nat := (6, none)
private def codeDefaultDefinition : Nat × Option Nat := (3, some 12)

theorem the_capital_reduction_reference_does_not_point_to_the_default_definition :
    capitalReductionDefaultCitation ≠ codeDefaultDefinition := by
  decide

end Legal.IndiaInsolvencyRollout
