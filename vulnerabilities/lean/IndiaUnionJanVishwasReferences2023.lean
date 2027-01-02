import LegalProofs.History

/-!
# Omissions and related enforcement in the 2023 Union Jan Vishwas Act

The report records the Gazette dates, surviving citations and competing
readings. These proofs check the corresponding finite models. A history of
printed text does not model judicial enforceability or repeal savings.
-/

set_option autoImplicit false

namespace Legal.IndiaUnionJanVishwasReferences2023

private def checkedOn : Date := 20261209

private inductive EmailDefinition where
  | informationTechnology66AExplanation
  | incomeTax501Text
  deriving DecidableEq

private def blackMoney74Target : EmailDefinition := .informationTechnology66AExplanation
private def incomeTaxRule233Target : EmailDefinition := .informationTechnology66AExplanation
private def incomeTaxAct501Definition : EmailDefinition := .incomeTax501Text
private def it66APrinted : History := [(20231130, false), (20231129, true)]
private def incomeTaxRulesStart : Date := 20260401

theorem tax_email_clauses_point_to_the_omitted_explanation :
    blackMoney74Target = .informationTechnology66AExplanation ∧
      incomeTaxRule233Target = blackMoney74Target ∧
      incomeTaxAct501Definition ≠ incomeTaxRule233Target ∧
      it66APrinted.at incomeTaxRulesStart = false ∧
      it66APrinted.at checkedOn = false := by
  decide

private def tea42Exceptions : List Nat := [36, 37, 38, 39, 41]
private def teaOmissions : List Nat := [38, 39, 40]

theorem tea_general_penalty_retains_two_omitted_exceptions :
    tea42Exceptions.filter (fun number => teaOmissions.contains number) = [38, 39] := by
  decide

-- The citation is only the exception in section 30. The rest of the
-- general penalty provision is outside this reference certificate.
private def spices30ReferenceTo28 : RefFlag where
  citing := [(20240809, true)]
  target := [(20240809, false), (20240808, true)]

theorem spices_general_penalty_retains_the_omitted_price_penalty :
    spices30ReferenceTo28.certified checkedOn = true := by
  decide

private def rubber13PriceOrderPower : History := [(20240808, true)]
private def rubber13SpecificPenalty : History := [(20240809, false), (20240808, true)]
private def rubber26GeneralPenaltyExceptions : List Nat := [11, 13]
private def rubber26BAdjudicationSections : List Nat := [11, 26]

private def rubberPenaltyForPriceOrderBreach (day : Date) : Bool :=
  rubber13SpecificPenalty.at day || !rubber26GeneralPenaltyExceptions.contains 13

theorem rubber_price_order_outlives_its_express_penalty :
    rubber13PriceOrderPower.at checkedOn = true ∧
      rubberPenaltyForPriceOrderBreach 20240808 = true ∧
      rubberPenaltyForPriceOrderBreach checkedOn = false ∧
      rubber26BAdjudicationSections.contains 13 = false := by
  decide

-- The proposed proceeding is assumed to satisfy section 47(2)'s own
-- elements. These functions model only the extra bar in section 47(7).
private def dicgcLiteralAllowsProceeding (complaintAgainstPerson : Bool) : Bool :=
  !complaintAgainstPerson

private def dicgcSameDefaultAllowsProceeding
    (complaintAgainstPerson sameDefault : Bool) : Bool :=
  !(complaintAgainstPerson && sameDefault)

theorem dicgc_person_wide_reading_bars_a_distinct_default :
    dicgcLiteralAllowsProceeding true = false ∧
      dicgcSameDefaultAllowsProceeding true false = true ∧
      dicgcSameDefaultAllowsProceeding true true = false := by
  decide

private inductive ItSectionRole where
  | definesOffence
  | territorialApplication
  deriving DecidableEq

private def earlierPmlaItEntries : List (Nat × ItSectionRole) :=
  [(72, .definesOffence), (75, .territorialApplication)]

private def amendedPmlaItEntries : List (Nat × ItSectionRole) := [(75, .territorialApplication)]

private def listsOffenceDefiningSection (entries : List (Nat × ItSectionRole)) : Bool :=
  entries.any (fun entry => decide (entry.2 = .definesOffence))

theorem pmla_it_entry_lists_only_a_territorial_rule :
    listsOffenceDefiningSection earlierPmlaItEntries = true ∧
      amendedPmlaItEntries.lookup 75 = some .territorialApplication ∧
      listsOffenceDefiningSection amendedPmlaItEntries = false := by
  decide

private inductive ReliefSchedule where
  | act
  | rules
  deriving DecidableEq

private def pliActScheduleOmission : Date := 20240401
private def pliRulesPrintedDate : Date := 20241217

-- Only the former statutory schedule and its published replacement
-- are counted. The printed date is the earliest start used here.
private def pliSchedule (day : Date) : Option ReliefSchedule :=
  if day < pliActScheduleOmission then some .act
  else if pliRulesPrintedDate ≤ day then some .rules
  else none

theorem pli_schedule_omission_precedes_the_replacement_rules :
    pliSchedule 20240331 = some .act ∧
      (∀ day : Date, pliActScheduleOmission ≤ day → day < pliRulesPrintedDate →
        pliSchedule day = none) ∧
      pliSchedule 20241001 = none ∧ pliSchedule 20250101 = some .rules := by
  refine ⟨by decide, ?_, by decide, by decide⟩
  intro day actInForce beforeRules
  simp [pliSchedule, Nat.not_lt.mpr actInForce, Nat.not_le.mpr beforeRules]

end Legal.IndiaUnionJanVishwasReferences2023

#print axioms Legal.IndiaUnionJanVishwasReferences2023.tax_email_clauses_point_to_the_omitted_explanation
#print axioms Legal.IndiaUnionJanVishwasReferences2023.tea_general_penalty_retains_two_omitted_exceptions
#print axioms Legal.IndiaUnionJanVishwasReferences2023.spices_general_penalty_retains_the_omitted_price_penalty
#print axioms Legal.IndiaUnionJanVishwasReferences2023.rubber_price_order_outlives_its_express_penalty
#print axioms Legal.IndiaUnionJanVishwasReferences2023.dicgc_person_wide_reading_bars_a_distinct_default
#print axioms Legal.IndiaUnionJanVishwasReferences2023.pmla_it_entry_lists_only_a_territorial_rule
#print axioms Legal.IndiaUnionJanVishwasReferences2023.pli_schedule_omission_precedes_the_replacement_rules
