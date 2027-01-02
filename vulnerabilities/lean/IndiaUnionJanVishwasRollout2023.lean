import LegalProofs.History

/-!
# The 2023 and 2026 Union Jan Vishwas rollouts

The transcribed dates, reference targets and competing readings are
documented in `UNION-JAN-VISHWAS-2023-ROLLOUT-AUDIT.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaUnionJanVishwasRollout2023

private def pharmacyPaymentDaysFromRemoval : Nat := 10
private def pharmacyMinimumShowCauseDays : Nat := 7

-- Every day here is measured from removal, the event named in section 43(2).
private def pharmacyNoticeDay : Nat := 2
private def pharmacyAdjudicationDay : Nat := 20

theorem pharmacy_payment_period_can_expire_before_the_penalty_order :
    pharmacyNoticeDay + pharmacyMinimumShowCauseDays ≤ pharmacyAdjudicationDay ∧
      pharmacyPaymentDaysFromRemoval < pharmacyAdjudicationDay := by
  decide

private def teaReasonedOrderRules : List String := ["8", "8A"]
private def teaAppealCopyRules : List String := ["8"]

theorem tea_warning_order_is_missing_from_the_appeal_attachment_rule :
    teaReasonedOrderRules.contains "8A" = true ∧
      teaAppealCopyRules.contains "8A" = false ∧
      teaAppealCopyRules.contains "8" = true := by
  decide

private def teaActFilingDeadline (orderReceived : Nat) : Nat := orderReceived + 60
private def teaRuleFilingDeadline (orderIssued : Nat) : Nat := orderIssued + 60
private def teaActDisposalDeadline (appealFiled : Nat) : Nat := appealFiled + 60
private def teaRuleDisposalDeadline (appealAdmitted : Nat) : Nat := appealAdmitted + 60

theorem tea_appeal_rules_use_different_start_events_for_filing_and_disposal :
    teaRuleFilingDeadline 0 < 65 ∧ 65 ≤ teaActFilingDeadline 10 ∧
      teaActDisposalDeadline 65 < teaRuleDisposalDeadline 70 := by
  decide

private inductive EnforcementStatus where
  | criminalOffence
  | monetaryPenalty
  | omitted
  deriving DecidableEq

private def tradeMarksCourtTargets : List (Nat × EnforcementStatus) :=
  [(107, .monetaryPenalty), (108, .omitted), (109, .omitted)]

private def geographicalIndicationsCourtTargets : List (Nat × EnforcementStatus) :=
  [(42, .monetaryPenalty), (43, .omitted), (44, .omitted)]

private def hasCriminalTarget (targets : List (Nat × EnforcementStatus)) : Bool :=
  targets.any (fun target => decide (target.2 = .criminalOffence))

theorem trade_marks_and_geographical_indications_court_clauses_retain_noncriminal_targets :
    tradeMarksCourtTargets.lookup 107 = some .monetaryPenalty ∧
      geographicalIndicationsCourtTargets.lookup 42 = some .monetaryPenalty ∧
      hasCriminalTarget tradeMarksCourtTargets = false ∧
      hasCriminalTarget geographicalIndicationsCourtTargets = false := by
  decide

private def metrology2023Commencement : Date := 20231001
private def metrology2026Commencement : Date := 20260501
private def metrologySubsequentFineFloor : Nat := 50000

-- On these two month-start dates, advancing the YYYYMMDD year reaches
-- the three-year anniversary without changing the month or day.
theorem metrology_rollouts_supply_different_three_year_anniversaries :
    metrology2023Commencement + 30000 < 20261209 ∧
      20261209 < metrology2026Commencement + 30000 ∧
      metrologySubsequentFineFloor / 10 = 5000 := by
  decide

private def cantonmentScheduleFourWholeSections : List Nat := [296, 300]

private def cantonmentSection296SubsectionTwo : EnforcementStatus := .monetaryPenalty

private def cantonmentArrestClauseApplies
    (sectionNumber : Nat) (observedInCantonment provisoBarsArrest : Bool) : Bool :=
  cantonmentScheduleFourWholeSections.contains sectionNumber && observedInCantonment && !provisoBarsArrest

theorem cantonment_arrest_schedule_still_cites_the_civil_branch_of_section_296 :
    cantonmentSection296SubsectionTwo = .monetaryPenalty ∧
      cantonmentArrestClauseApplies 296 true false = true ∧
      cantonmentArrestClauseApplies 296 true true = false := by
  decide

private def cantonmentNonpaymentFineTrigger (paid appealed : Bool) : Bool :=
  !paid || !appealed

private def cantonmentNeitherPayNorAppeal (paid appealed : Bool) : Bool :=
  !paid && !appealed

theorem cantonment_fine_readings_differ_when_the_penalty_is_paid_without_appeal :
    cantonmentNonpaymentFineTrigger true false = true ∧
      cantonmentNeitherPayNorAppeal true false = false ∧
      cantonmentNonpaymentFineTrigger false false = true ∧
      cantonmentNeitherPayNorAppeal false false = true := by
  decide

#print axioms pharmacy_payment_period_can_expire_before_the_penalty_order
#print axioms tea_warning_order_is_missing_from_the_appeal_attachment_rule
#print axioms tea_appeal_rules_use_different_start_events_for_filing_and_disposal
#print axioms trade_marks_and_geographical_indications_court_clauses_retain_noncriminal_targets
#print axioms metrology_rollouts_supply_different_three_year_anniversaries
#print axioms cantonment_arrest_schedule_still_cites_the_civil_branch_of_section_296
#print axioms cantonment_fine_readings_differ_when_the_penalty_is_paid_without_appeal

end Legal.IndiaUnionJanVishwasRollout2023
