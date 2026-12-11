import LegalProofs.History

/-!
# Odisha's Jan Vishwas and shops amendments

The source facts and the limits of the modeled readings are documented in
`ODISHA-JAN-VISHWAS-2026-AUDIT.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaOdishaJanVishwas2026

private def recoveryClauseOriginalTarget : String := "Any fine"
private def recoveryClauseOrdinanceTarget : String := "Any penalty"
private def recoveryClauseReplacementActTarget : String := "Any fine"

theorem odisha_municipal_recovery_target_is_corrected_in_the_replacement_act :
    recoveryClauseOrdinanceTarget ≠ recoveryClauseOriginalTarget ∧
      recoveryClauseReplacementActTarget = recoveryClauseOriginalTarget := by
  decide

private inductive BreachClock where
  | conviction | firstBreach

private def municipalBylawClock : BreachClock := .conviction
private def corporationBylawClock : BreachClock := .firstBreach
private def municipalAlternativeNoticeBefore : Bool := true
private def municipalAlternativeNoticeAfter : Bool := false
private def corporationAlternativeNoticeAfter : Bool := true

private def dailyChargeStart (clock : BreachClock) (firstBreach : Nat)
    (convictionDay : Option Nat) : Option Nat :=
  match clock with
  | .conviction => convictionDay
  | .firstBreach => some firstBreach

theorem odisha_municipal_daily_bylaw_penalty_requires_a_conviction_date
    (firstBreach : Nat) :
    dailyChargeStart municipalBylawClock firstBreach none = none ∧
      dailyChargeStart corporationBylawClock firstBreach none = some firstBreach ∧
      municipalAlternativeNoticeBefore = true ∧ municipalAlternativeNoticeAfter = false ∧
      corporationAlternativeNoticeAfter = true := by
  exact ⟨rfl, rfl, by decide⟩

private inductive LabourAct where
  | shops | industryHolidays | welfareFund
  deriving DecidableEq

private def actsGrantingInspectorPenaltyPower : List LabourAct :=
  [.shops, .industryHolidays, .welfareFund]

private def actsRequiringSeniorOrAuthorisedAdjudicator : List LabourAct :=
  [.shops, .industryHolidays, .welfareFund]

private def adjudicationAllowed (act : LabourAct) (senior authorised : Bool) : Bool :=
  !actsRequiringSeniorOrAuthorisedAdjudicator.contains act || senior || authorised

theorem odisha_three_labour_acts_place_different_conditions_on_imposition_and_adjudication :
    actsGrantingInspectorPenaltyPower = [.shops, .industryHolidays, .welfareFund] ∧
      actsGrantingInspectorPenaltyPower.all
        (fun act => !adjudicationAllowed act false false) = true := by
  decide

private def proceedsClauseRequiresProsecution : Bool := true

private def developmentAuthorityReceivesUnderSection112 (connectedWithProsecution : Bool) : Bool :=
  !proceedsClauseRequiresProsecution || connectedWithProsecution

theorem odisha_development_authority_proceeds_clause_covers_prosecution_linked_penalties :
    developmentAuthorityReceivesUnderSection112 true = true ∧
      developmentAuthorityReceivesUnderSection112 false = false := by
  decide

private def printedDevelopmentActYearAndNumber : Nat × Nat := (14, 1982)
private def developmentActYearAndNumber : Nat × Nat := (1982, 14)

theorem odisha_development_act_year_and_number_are_reversed_in_the_schedule :
    printedDevelopmentActYearAndNumber ≠ developmentActYearAndNumber ∧
      printedDevelopmentActYearAndNumber.swap = developmentActYearAndNumber := by
  decide

private def shopsRegistrationWorkerThreshold : Nat := 20
private def shopsRegistrationMonthsFromOpening : Nat := 6

theorem odisha_shops_can_cross_the_registration_threshold_after_the_opening_deadline :
    19 < shopsRegistrationWorkerThreshold ∧ 20 ≥ shopsRegistrationWorkerThreshold ∧
      shopsRegistrationMonthsFromOpening < 7 := by
  decide

private def requisitionAppealDays : Nat := 30

theorem odisha_requisition_appeal_deadlines_differ_when_communication_follows_issuance
    (issued communicated : Nat) (later : issued < communicated) :
    communicated + 30 ≤ communicated + requisitionAppealDays ∧
      ¬ communicated + 30 ≤ issued + requisitionAppealDays := by
  refine ⟨Nat.le_refl _, ?_⟩
  exact Nat.not_le_of_lt (Nat.add_lt_add_right later 30)

private def roadBarIfEitherMissing (permission intimation : Bool) : Bool :=
  !permission || !intimation

private def roadBarIfNeitherObtained (permission intimation : Bool) : Bool :=
  !(permission || intimation)

theorem odisha_municipal_road_clause_has_two_readings_with_only_one_credential :
    roadBarIfEitherMissing true false = true ∧
      roadBarIfNeitherObtained true false = false ∧
      roadBarIfEitherMissing false true = true ∧
      roadBarIfNeitherObtained false true = false := by
  decide

private def privateMarketLicenceCapYears : Nat := 1
private def privateMarketRenewalIntervalYears : Nat := 3

theorem odisha_private_market_licence_can_expire_before_the_first_scheduled_renewal :
    privateMarketLicenceCapYears < 2 ∧ 2 < privateMarketRenewalIntervalYears := by
  decide

private inductive SlaughterLicenceSubject where
  | useOfPremises | butcherTradeOrSale
  deriving DecidableEq

private def corporationSlaughterLicenceSections : List (Nat × SlaughterLicenceSubject) :=
  [(564, .useOfPremises), (573, .butcherTradeOrSale)]

private def corporationTradeLicenceExemptionSection : Nat := 573

theorem odisha_corporation_trade_licence_exemption_targets_a_separate_provision :
    corporationSlaughterLicenceSections.lookup corporationTradeLicenceExemptionSection =
      some .butcherTradeOrSale ∧
      corporationSlaughterLicenceSections.lookup 564 = some .useOfPremises ∧
      corporationTradeLicenceExemptionSection ≠ 564 := by
  decide

-- The pairs are the expressly stated minimum, if any, and the ceiling in rupees.
private def livestockFirstPenalty : Option Nat × Nat := (none, 10000)
private def livestockRepeatPenalty : Option Nat × Nat := (none, 20000)

theorem odisha_livestock_penalty_tiers_supply_no_stated_minimum_for_periodic_revision :
    livestockFirstPenalty = (none, 10000) ∧ livestockRepeatPenalty = (none, 20000) := by
  decide

#print axioms odisha_municipal_recovery_target_is_corrected_in_the_replacement_act
#print axioms odisha_municipal_daily_bylaw_penalty_requires_a_conviction_date
#print axioms odisha_three_labour_acts_place_different_conditions_on_imposition_and_adjudication
#print axioms odisha_development_authority_proceeds_clause_covers_prosecution_linked_penalties
#print axioms odisha_development_act_year_and_number_are_reversed_in_the_schedule
#print axioms odisha_shops_can_cross_the_registration_threshold_after_the_opening_deadline
#print axioms odisha_requisition_appeal_deadlines_differ_when_communication_follows_issuance
#print axioms odisha_municipal_road_clause_has_two_readings_with_only_one_credential
#print axioms odisha_private_market_licence_can_expire_before_the_first_scheduled_renewal
#print axioms odisha_corporation_trade_licence_exemption_targets_a_separate_provision
#print axioms odisha_livestock_penalty_tiers_supply_no_stated_minimum_for_periodic_revision

end Legal.IndiaOdishaJanVishwas2026
