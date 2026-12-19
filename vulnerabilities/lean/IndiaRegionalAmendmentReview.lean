import LegalProofs.History

/-!
# Regional Gazette amendment review

The source facts and the limits of the encodings are recorded in
`REGIONAL-AMENDMENT-REVIEW.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaRegionalAmendmentReview

private def lastGujaratMarketSection : Nat := 64
private def gujaratMarketRuleReferences : List Nat :=
  [36, 38, 39, 42, 43, 44, 45, 45, 46, 47, 48, 49, 50, 55, 72, 75, 111, 112, 113,
    114, 115, 116, 117, 118, 119, 120, 121, 122, 123]

theorem gujarat_market_rule_references_exceed_principal_act_numbering :
    gujaratMarketRuleReferences.filter (fun n => decide (lastGujaratMarketSection < n)) =
      [72, 75, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123] := by
  decide

private inductive DeclarationAction where
  | executeAndRegister | fileDeclaration | sendCertifiedCopy
  deriving DecidableEq

private inductive DeclarationParty where
  | owner | managerOrBoard
  deriving DecidableEq

private def haryanaDeclarationDeadline : Nat × DeclarationParty × DeclarationAction :=
  (90, .owner, .executeAndRegister)
private def haryanaOmissionCharged : DeclarationParty × DeclarationAction :=
  (.owner, .fileDeclaration)
private def haryanaCopyDuty : DeclarationParty × DeclarationAction :=
  (.managerOrBoard, .sendCertifiedCopy)

theorem haryana_declaration_penalty_borrows_deadline_for_different_action :
    haryanaDeclarationDeadline.1 = 90 ∧
      haryanaOmissionCharged.1 = haryanaDeclarationDeadline.2.1 ∧
      haryanaOmissionCharged.2 ≠ haryanaDeclarationDeadline.2.2 ∧
      haryanaOmissionCharged.1 ≠ haryanaCopyDuty.1 := by
  decide

private def mpTaxOmittedSection : Nat := 12
private def mpOmissionDate : Date := 20260123
private def mpTokenIssuingSection : History := [(mpOmissionDate, false), (19920101, true)]
private def mpTokenReferences : List ((Nat × String) × (Nat × Nat × String)) :=
  [((2, "f"), (12, 10, "")), ((9, "1"), (12, 1, "a"))]

theorem mp_token_rules_cite_subdivisions_of_the_omitted_section :
    mpTokenIssuingSection.at 20261208 = false ∧
      mpTokenReferences.map (fun r => r.2.1) = [mpTaxOmittedSection, mpTaxOmittedSection] ∧
      mpTokenReferences.map (fun r => (r.2.2.1, r.2.2.2)) = [(10, ""), (1, "a")] := by
  decide

private def fisheriesScheduleCompoundingSection : Nat := 8
private def fisheriesSectionsRemovedOnCommencement : List Nat := [8]
private def fisheriesScheduleRetainedOnCommencement : Bool := true

theorem mp_fisheries_schedule_retains_reference_to_removed_compounding_power :
    fisheriesScheduleRetainedOnCommencement = true ∧
      fisheriesSectionsRemovedOnCommencement.contains fisheriesScheduleCompoundingSection = true := by
  decide

private def professionTaxCompositionIntimation : String × Nat := ("XX", 23)
private def professionTaxSectionsOmitted : List Nat := [20, 21, 23]

theorem maharashtra_profession_tax_intimation_depends_on_removed_section :
    professionTaxCompositionIntimation.1 = "XX" ∧
      professionTaxSectionsOmitted.contains professionTaxCompositionIntimation.2 = true := by
  decide

private def shopsAppealFilingDays : Nat := 60
private def shopsAppealDecisionDays : Nat := 60
private def shopsOrderComplianceDays : Nat := 90

theorem maharashtra_shops_order_deadline_can_arrive_during_timely_appeal :
    ∃ (filingDay decisionDay : Nat),
      filingDay ≤ shopsAppealFilingDays ∧
      filingDay ≤ shopsOrderComplianceDays ∧
      shopsOrderComplianceDays < decisionDay ∧
      decisionDay ≤ filingDay + shopsAppealDecisionDays :=
  ⟨55, 105, by decide, by decide, by decide, by decide⟩

private inductive RankBand where
  | belowCollector | atOrAboveCollector

private def penaltyBarApplies (band : RankBand) (collectorRank officerRank : Nat) : Prop :=
  match band with
  | .belowCollector => officerRank < collectorRank
  | .atOrAboveCollector => collectorRank ≤ officerRank

private def rajasthanStampHindiBar : RankBand := .atOrAboveCollector
private def rajasthanStampEnglishBar : RankBand := .atOrAboveCollector

theorem rajasthan_stamp_act_bars_collector_and_higher_ranks_in_both_texts
    (collectorRank officerRank : Nat) (atLeastCollector : collectorRank ≤ officerRank) :
    penaltyBarApplies rajasthanStampHindiBar collectorRank officerRank ∧
      penaltyBarApplies rajasthanStampEnglishBar collectorRank officerRank :=
  ⟨atLeastCollector, atLeastCollector⟩

private def tripuraMarketsActIdentifier : Nat × Nat := (1979, 10)
private def tripuraMarketsRepealDay : Date := 20251104
private def tripuraMarketLicenceRuleReference : (Nat × Nat) × Nat := ((1979, 10), 3)
private def tripuraProduceMarketExclusionAct : Nat × Nat := (1979, 10)

theorem tripura_market_licence_and_produce_exclusion_name_repealed_act :
    tripuraMarketsRepealDay ≤ (20261208 : Date) ∧
      tripuraMarketLicenceRuleReference.1 = tripuraMarketsActIdentifier ∧
      tripuraProduceMarketExclusionAct = tripuraMarketsActIdentifier := by
  decide

#print axioms gujarat_market_rule_references_exceed_principal_act_numbering
#print axioms haryana_declaration_penalty_borrows_deadline_for_different_action
#print axioms mp_token_rules_cite_subdivisions_of_the_omitted_section
#print axioms mp_fisheries_schedule_retains_reference_to_removed_compounding_power
#print axioms maharashtra_profession_tax_intimation_depends_on_removed_section
#print axioms maharashtra_shops_order_deadline_can_arrive_during_timely_appeal
#print axioms rajasthan_stamp_act_bars_collector_and_higher_ranks_in_both_texts
#print axioms tripura_market_licence_and_produce_exclusion_name_repealed_act

end Legal.IndiaRegionalAmendmentReview
