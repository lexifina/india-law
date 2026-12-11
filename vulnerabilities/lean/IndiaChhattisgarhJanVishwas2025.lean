import LegalProofs.History

/-!
# The two Chhattisgarh Jan Vishwas Acts

The source facts and the scope of each claim appear in
`CHHATTISGARH-JAN-VISHWAS-2025-AUDIT.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaChhattisgarhJanVishwas2025

private def formerSocietySection39Cap : Nat := 20
private def amendedSocietySection39Cap : Nat := 200
private def societyCompositionAmount : Nat := 5000
private def womenSelfHelpCompositionLimit : Nat := 2000

theorem chhattisgarh_society_composition_amount_exceeds_single_section_39_fine_cap :
    formerSocietySection39Cap < amendedSocietySection39Cap ∧
      amendedSocietySection39Cap < societyCompositionAmount ∧
      amendedSocietySection39Cap < womenSelfHelpCompositionLimit := by
  decide

private def formerExciseFirstTierCap : Option Nat := some 25000
private def amendedExciseFirstTierFloor : Nat := 5000
private def amendedExciseFirstTierCap : Option Nat := none

theorem chhattisgarh_excise_first_tier_supplies_a_floor_but_no_express_cap :
    formerExciseFirstTierCap = some 25000 ∧
      amendedExciseFirstTierFloor = 5000 ∧ amendedExciseFirstTierCap = none := by
  decide

private def exciseSection36F2HindiTiers : Nat × Nat := (10000, 20000)
private def exciseSection36F2EnglishTiers : Nat × Nat := (10000, 25000)

theorem chhattisgarh_excise_section_36f_repeat_amount_differs_between_languages :
    exciseSection36F2HindiTiers.1 = exciseSection36F2EnglishTiers.1 ∧
      exciseSection36F2HindiTiers.2 ≠ exciseSection36F2EnglishTiers.2 := by
  decide

private def englishExcise39A (refusesRequestedMaterial obstructsOfficer : Bool) : Bool :=
  refusesRequestedMaterial || obstructsOfficer

private def hindiExcise39A (refusesRequestedMaterial : Bool) : Bool :=
  refusesRequestedMaterial

private def englishExcise39C (obstructsOfficer : Bool) : Bool :=
  obstructsOfficer

private def excise39ACap : Nat := 25000
private def excise39CCap : Nat := 100000

theorem chhattisgarh_excise_obstruction_can_reach_both_english_penalty_caps :
    englishExcise39A false true = true ∧
      englishExcise39C true = true ∧ hindiExcise39A false = false ∧
      excise39ACap < excise39CCap := by
  decide

private def hindiFireRepeatFine (monthsOfPay : Nat) : Prop :=
  6 < monthsOfPay

private def englishFireRepeatFine (monthsOfPay : Nat) : Prop :=
  monthsOfPay ≤ 6

theorem chhattisgarh_fire_repeat_fine_has_opposite_six_months_pay_bounds :
    englishFireRepeatFine 6 ∧ ¬ hindiFireRepeatFine 6 ∧
      hindiFireRepeatFine 7 ∧ ¬ englishFireRepeatFine 7 := by
  unfold hindiFireRepeatFine englishFireRepeatFine
  decide

private def inquiryRefusalMinimum : Nat := 20000
private def inquiryRefusalMaximum : Nat := 50000
private def irregularityMaximum : Nat := 25000

private def inquiryRefusalBand (amount : Nat) : Prop :=
  inquiryRefusalMinimum ≤ amount ∧ amount ≤ inquiryRefusalMaximum

private def irregularityBand (amount : Nat) : Prop :=
  amount ≤ irregularityMaximum

theorem chhattisgarh_cooperative_record_refusal_penalty_bands_can_give_different_limits :
    inquiryRefusalBand 25000 ∧ irregularityBand 25000 ∧
      inquiryRefusalBand 40000 ∧ ¬ irregularityBand 40000 := by
  unfold inquiryRefusalBand irregularityBand
  decide

private inductive DailyPenaltyClock where
  | conviction | administrativeOrder

private def municipalContinuingPenaltyClocks : List (Nat × DailyPenaltyClock) :=
  [(296, .conviction), (297, .conviction)]

private def municipalDailyPenaltyStart (sectionNumber : Nat) (conviction : Option Nat)
    (order : Nat) : Option Nat :=
  match municipalContinuingPenaltyClocks.lookup sectionNumber with
  | some .conviction => conviction
  | some .administrativeOrder => some order
  | none => none

theorem chhattisgarh_municipal_continuing_penalty_still_uses_a_conviction_date
    (order conviction : Nat) :
    municipalDailyPenaltyStart 296 none order = none ∧
      municipalDailyPenaltyStart 297 none order = none ∧
      municipalDailyPenaltyStart 296 (some conviction) order = some conviction ∧
      municipalDailyPenaltyStart 297 (some conviction) order = some conviction := by
  exact ⟨rfl, rfl, rfl, rfl⟩

private def cinemaLicenceRevocationTrigger (stateConviction centralConviction : Bool) : Bool :=
  stateConviction || centralConviction

theorem chhattisgarh_cinema_state_revocation_branch_requires_a_conviction :
    cinemaLicenceRevocationTrigger true false = true ∧
      cinemaLicenceRevocationTrigger false true = true ∧
      cinemaLicenceRevocationTrigger false false = false := by
  decide

private inductive GroundwaterPriorEvent where
  | administrativePenalty | conviction
  deriving DecidableEq

private def groundwaterRepeatProviso (priorEvents : List GroundwaterPriorEvent) : Bool :=
  priorEvents.contains .conviction

theorem chhattisgarh_groundwater_prior_administrative_penalty_does_not_satisfy_conviction_trigger :
    groundwaterRepeatProviso [.administrativePenalty] = false ∧
      groundwaterRepeatProviso [.conviction] = true := by
  decide

#print axioms chhattisgarh_society_composition_amount_exceeds_single_section_39_fine_cap
#print axioms chhattisgarh_excise_first_tier_supplies_a_floor_but_no_express_cap
#print axioms chhattisgarh_excise_section_36f_repeat_amount_differs_between_languages
#print axioms chhattisgarh_excise_obstruction_can_reach_both_english_penalty_caps
#print axioms chhattisgarh_fire_repeat_fine_has_opposite_six_months_pay_bounds
#print axioms chhattisgarh_cooperative_record_refusal_penalty_bands_can_give_different_limits
#print axioms chhattisgarh_municipal_continuing_penalty_still_uses_a_conviction_date
#print axioms chhattisgarh_cinema_state_revocation_branch_requires_a_conviction
#print axioms chhattisgarh_groundwater_prior_administrative_penalty_does_not_satisfy_conviction_trigger

end Legal.IndiaChhattisgarhJanVishwas2025
