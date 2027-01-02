import LegalProofs.History

/-!
# State and territory amendment checks

The Gazette text, dates and assumptions are recorded in
`STATE-AMENDMENT-REVIEW.md`. These statements check the consequences of
those inputs.
-/

set_option autoImplicit false

namespace Legal.IndiaStateAmendmentReview

-- Ordinal days in 2026, which is not a leap year.
private def assemblyReassembly : Nat := 31 + 2
private def ordinaryOrdinanceLimit : Nat := assemblyReassembly + 6 * 7
private def replacementPublication : Nat := 31 + 28 + 31

theorem jk_ordinary_ordinance_limit_precedes_replacement :
    ordinaryOrdinanceLimit = 31 + 28 + 16 ∧
      ordinaryOrdinanceLimit + 15 = replacementPublication ∧
      ordinaryOrdinanceLimit < replacementPublication := by decide

private inductive AppealEvent where
  | receiptOfAppeal | receiptOfOrder | filing
  deriving DecidableEq

private def waterUsersDisposalLimits : List (AppealEvent × Nat) :=
  [(.receiptOfAppeal, 30), (.filing, 60)]
private def irrigationDisposalLimits : List (AppealEvent × Nat) :=
  [(.receiptOfOrder, 30), (.filing, 60)]

theorem assam_irrigation_disposal_clocks_conflict_for_a_late_admitted_appeal :
    waterUsersDisposalLimits ≠ irrigationDisposalLimits ∧
      List.lookup .receiptOfOrder irrigationDisposalLimits = some 30 ∧
      List.lookup .filing irrigationDisposalLimits = some 60 ∧
      ∀ (orderReceiptDay filingDay hearingDay : Nat),
        orderReceiptDay + 30 < filingDay → filingDay ≤ hearingDay →
          ¬ hearingDay ≤ orderReceiptDay + 30 := by
  refine ⟨by decide, rfl, rfl, ?_⟩
  intro orderReceiptDay filingDay hearingDay lateFiling hearingAfterFiling
  exact Nat.not_le_of_lt (Nat.lt_of_lt_of_le lateFiling hearingAfterFiling)

private inductive AppealsParty where
  | appellant | appellateAuthority
  deriving DecidableEq

private def sufficientCauseHolders : List (String × AppealsParty) :=
  [("Infrastructure Act 52A(3)", .appellateAuthority),
    ("Public Order Act 14A(3)", .appellateAuthority),
    ("Cinema Act 7A(3)", .appellateAuthority)]
private def partyFilingAppeal : AppealsParty := .appellant

theorem assam_late_appeal_clauses_assign_cause_to_the_authority :
    sufficientCauseHolders.length = 3 ∧
      sufficientCauseHolders.all (fun entry => entry.2 == .appellateAuthority) = true ∧
      sufficientCauseHolders.any (fun entry => entry.2 == partyFilingAppeal) = false := by decide

private inductive DecisionRole where
  | adjudication | appeal
  deriving DecidableEq

private def forestRecoveryReferences : List Nat := [1, 3]
private def forestSubsections : List (Nat × DecisionRole) :=
  [(1, .adjudication), (3, .appeal)]

theorem assam_forest_recovery_labels_an_appeal_as_adjudication :
    forestRecoveryReferences.map (fun number => List.lookup number forestSubsections) =
      [some .adjudication, some .appeal] := by decide

private def formerPenaltyClauses : List Char :=
  ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q']
private def restatedPenaltyClauses : List Char := []
private def penaltyEditAddresses : List Char :=
  ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q']

theorem arunachal_cooperative_replacement_drops_the_clauses_its_edits_require :
    formerPenaltyClauses = penaltyEditAddresses ∧
      (penaltyEditAddresses.filter (fun letter => !restatedPenaltyClauses.contains letter)).length = 17 :=
  by decide

private inductive ScheduledPunishment where
  | imprisonmentMonths (months : Nat)
  | fineRupees (rupees : Nat)
  deriving DecidableEq

private def municipalScheduledProvisions : List (Nat × Option Nat) :=
  [(309, none), (310, some 1), (311, none)]
private def earlier310Sanctions : List ScheduledPunishment := [.imprisonmentMonths 1, .fineRupees 1000]
private def removed310Sanctions : List ScheduledPunishment := [.imprisonmentMonths 1, .fineRupees 1000]
private def current310Sanctions : List ScheduledPunishment :=
  earlier310Sanctions.filter (fun sanction => !removed310Sanctions.contains sanction)

theorem arunachal_municipal_rule_still_refers_to_the_emptied_penalty_row :
    municipalScheduledProvisions.contains (310, some 1) = true ∧
      earlier310Sanctions.length = 2 ∧ current310Sanctions = [] := by decide

private def primaryEducationPenalties : List Nat := [22, 23]
private def removedEducationSections : List Nat := [22, 23]
private def educationTrialSections : List Nat := [24, 25]

theorem chhattisgarh_education_trial_sections_survive_the_penalties :
    primaryEducationPenalties.filter (fun address => !removedEducationSections.contains address) = [] ∧
      educationTrialSections.all (fun address => !removedEducationSections.contains address) = true :=
  by decide

private def goaFormerImprisonmentProvisions : List Nat := [45, 48]
private def goaOmittedProvisions : List Nat := [45]
private def goaCivilProvisionsAfterAmendment : List Nat := [31, 48]
private def goaProsecutionProvisions : List Nat := [46, 47]

theorem goa_waste_prosecution_provisions_survive_conversion_and_omission :
    goaFormerImprisonmentProvisions.filter
      (fun address => !(goaOmittedProvisions.contains address || goaCivilProvisionsAfterAmendment.contains address))
      = [] ∧ goaProsecutionProvisions.all (fun address => !goaOmittedProvisions.contains address) = true :=
  by decide

#print axioms jk_ordinary_ordinance_limit_precedes_replacement
#print axioms assam_irrigation_disposal_clocks_conflict_for_a_late_admitted_appeal
#print axioms assam_late_appeal_clauses_assign_cause_to_the_authority
#print axioms assam_forest_recovery_labels_an_appeal_as_adjudication
#print axioms arunachal_cooperative_replacement_drops_the_clauses_its_edits_require
#print axioms arunachal_municipal_rule_still_refers_to_the_emptied_penalty_row
#print axioms chhattisgarh_education_trial_sections_survive_the_penalties
#print axioms goa_waste_prosecution_provisions_survive_conversion_and_omission

end Legal.IndiaStateAmendmentReview
