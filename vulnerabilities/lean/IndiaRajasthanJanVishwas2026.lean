import LegalProofs.History

/-!
# Rajasthan's 2026 Jan Vishwas Act

The Gazette facts and the readings modeled here are documented in
`RAJASTHAN-JAN-VISHWAS-2026-AUDIT.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaRajasthanJanVishwas2026

-- A complete entry identifies both the affected subsection and the payment power.
private def forestPenaltySectionsInEnglish : Option (List Nat) := some [26, 33]
private def forestPenaltySectionsInHindiOrdinance : Option (List Nat) := some [26, 33]
private def forestPenaltySectionsInHindiAct : Option (List Nat) := none

theorem rajasthan_forest_payment_clause_is_truncated_in_the_hindi_act :
    forestPenaltySectionsInHindiAct = none ∧
      forestPenaltySectionsInEnglish = some [26, 33] ∧
      forestPenaltySectionsInHindiOrdinance = forestPenaltySectionsInEnglish := by
  decide

private inductive BoatingSection where
  | penalties | compounding
  deriving DecidableEq

private def printedBoatingCompoundingTarget : BoatingSection := .compounding
private def boatingContraventionPenalty : BoatingSection := .penalties

theorem rajasthan_boating_compounding_points_to_its_own_procedure :
    printedBoatingCompoundingTarget = .compounding ∧
      printedBoatingCompoundingTarget ≠ boatingContraventionPenalty := by
  decide

private inductive ProvisoInstruction where
  | deleteProviso | unfinished
  deriving DecidableEq

private def electricityProvisoHindiAct : ProvisoInstruction := .unfinished
private def electricityProvisoEnglishAct : ProvisoInstruction := .deleteProviso
private def electricityProvisoHindiOrdinance : ProvisoInstruction := .deleteProviso

theorem rajasthan_electricity_proviso_deletion_is_incomplete_in_the_hindi_act :
    electricityProvisoHindiAct ≠ electricityProvisoEnglishAct ∧
      electricityProvisoEnglishAct = .deleteProviso ∧
      electricityProvisoHindiOrdinance = electricityProvisoEnglishAct := by
  decide

private def rajasthanDutyDisconnectionCitation : Nat × Nat × Nat := (1910, 24, 1)
private def electricityDisconnectionSuccessor : Nat × Nat × Nat := (2003, 56, 1)
private def repealedElectricityActs : List Nat := [1910, 1948, 1998]
private def previousClearDaysNotice : Nat := 7
private def successorClearDaysNotice : Nat := 15

theorem rajasthan_duty_cites_repealed_disconnection_section_with_shorter_notice :
    repealedElectricityActs.contains rajasthanDutyDisconnectionCitation.1 = true ∧
      rajasthanDutyDisconnectionCitation ≠ electricityDisconnectionSuccessor ∧
      previousClearDaysNotice < successorClearDaysNotice := by
  decide

-- A subsection number of zero denotes an unqualified reference to a whole section.
private def lenderRevisedSection40Subjects : List (Nat × Nat) :=
  [(5, 0), (22, 1), (22, 2), (22, 3), (23, 0), (30, 0), (37, 0)]

private def lenderSection43CompositionSubjects : List (Nat × Nat) :=
  [(22, 4), (22, 5), (29, 0), (38, 0), (39, 0)]

private def lenderInterestDeemingTarget : Nat := 40

theorem rajasthan_lender_composition_names_three_items_dropped_from_section_40 :
    lenderSection43CompositionSubjects.take 3 = [(22, 4), (22, 5), (29, 0)] ∧
      (lenderSection43CompositionSubjects.take 3).all
        (fun item => !lenderRevisedSection40Subjects.contains item) = true ∧
      lenderInterestDeemingTarget = 40 := by
  decide

private def earlierMunicipalDailyCharge (firstConviction day : Nat) (persisted : Prop) : Prop :=
  firstConviction < day ∧ persisted

private def revisedMunicipalDailyCharge (penalisedBreach day : Nat) (continuingCase : Prop) : Prop :=
  penalisedBreach < day ∧ continuingCase

theorem rajasthan_municipal_literal_daily_charge_can_count_a_day_after_persistence_ends
    (penalisedBreach firstConviction day : Nat) (continuingCase persistedOnDay : Prop)
    (afterBreach : penalisedBreach < day) (continuing : continuingCase)
    (stopped : ¬ persistedOnDay) :
    revisedMunicipalDailyCharge penalisedBreach day continuingCase ∧
      ¬ earlierMunicipalDailyCharge firstConviction day persistedOnDay := by
  exact ⟨⟨afterBreach, continuing⟩, fun charge => stopped charge.2⟩

private def jaipurSection59DailyMinimum : Nat := 1000
private def jaipurSection59Maximum : Nat := 10000

private def jaipurSection59Literal (days amount : Nat) : Prop :=
  days * jaipurSection59DailyMinimum ≤ amount ∨ amount ≤ jaipurSection59Maximum

theorem jaipur_section_59_disjunction_admits_amounts_outside_the_two_bounds :
    jaipurSection59Literal 1 500 ∧ 500 < jaipurSection59DailyMinimum ∧
      jaipurSection59Literal 1 11000 ∧ jaipurSection59Maximum < 11000 := by
  unfold jaipurSection59Literal
  decide

private def jaipurSmallDailySchedule : Nat × Nat := (200, 1000)
private def jaipurLargeDailySchedule : Nat × Nat := (1000, 10000)

private def jaipurCappedDailyPenalty (schedule : Nat × Nat) (days amount : Nat) : Prop :=
  days * schedule.1 ≤ amount ∧ amount ≤ schedule.2

theorem jaipur_uncapped_daily_minimum_eventually_exceeds_the_total_cap :
    (¬ ∃ amount, jaipurCappedDailyPenalty jaipurSmallDailySchedule 6 amount) ∧
      (¬ ∃ amount, jaipurCappedDailyPenalty jaipurLargeDailySchedule 11 amount) := by
  constructor
  · rintro ⟨_, minimum, maximum⟩
    exact Nat.not_le_of_lt (by decide : 1000 < 6 * 200) (Nat.le_trans minimum maximum)
  · rintro ⟨_, minimum, maximum⟩
    exact Nat.not_le_of_lt (by decide : 10000 < 11 * 1000) (Nat.le_trans minimum maximum)

private inductive JaipurPenaltyOrigin where
  | magistrateConviction (magistrate : Nat)
  | administrativeOrder

private def jaipurNotifiedOfficerSections : List Nat := [59, 60, 61, 62, 63, 64, 66, 69]

private def jaipurSection84DecisionMaker : JaipurPenaltyOrigin → Option Nat
  | .magistrateConviction magistrate => some magistrate
  | .administrativeOrder => none

theorem jaipur_disputed_board_damage_clause_has_no_convicting_magistrate_for_an_officer_order
    (magistrate : Nat) :
    jaipurNotifiedOfficerSections.contains 62 = true ∧
      jaipurSection84DecisionMaker (.magistrateConviction magistrate) = some magistrate ∧
      jaipurSection84DecisionMaker .administrativeOrder = none := by
  exact ⟨by decide, rfl, rfl⟩

#print axioms rajasthan_forest_payment_clause_is_truncated_in_the_hindi_act
#print axioms rajasthan_boating_compounding_points_to_its_own_procedure
#print axioms rajasthan_electricity_proviso_deletion_is_incomplete_in_the_hindi_act
#print axioms rajasthan_duty_cites_repealed_disconnection_section_with_shorter_notice
#print axioms rajasthan_lender_composition_names_three_items_dropped_from_section_40
#print axioms rajasthan_municipal_literal_daily_charge_can_count_a_day_after_persistence_ends
#print axioms jaipur_section_59_disjunction_admits_amounts_outside_the_two_bounds
#print axioms jaipur_uncapped_daily_minimum_eventually_exceeds_the_total_cap
#print axioms jaipur_disputed_board_damage_clause_has_no_convicting_magistrate_for_an_officer_order

end Legal.IndiaRajasthanJanVishwas2026
