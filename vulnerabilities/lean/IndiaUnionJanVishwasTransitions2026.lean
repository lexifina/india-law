import LegalProofs.History

/-!
# Union Jan Vishwas Act 8 of 2026

The Gazette facts and modeled readings are documented in
`UNION-JAN-VISHWAS-TRANSITIONS-2026-AUDIT.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaUnionJanVishwasTransitions2026

private def estateNoticePrintedItem : Nat := 36
private def estateNoticeHindiItem : Nat := 15
private def estateCorrigendumItem : Nat := 15
private def separatePublicPremisesNoticeItem : Nat := 36
private def estateNoticeAppointedDate : Date := 20260701
private def estateCorrigendumPublication : Date := 20260723

private def estateNoticeEnglishItem (gazetteCheckedOn : Date) : Nat :=
  if estateCorrigendumPublication ≤ gazetteCheckedOn then estateCorrigendumItem
  else estateNoticePrintedItem

theorem estate_corrigendum_changes_the_item_after_the_appointed_date :
    estateNoticeEnglishItem estateNoticeAppointedDate = separatePublicPremisesNoticeItem ∧
      estateNoticeEnglishItem estateCorrigendumPublication = 15 ∧
      estateNoticeHindiItem = estateCorrigendumItem ∧
      separatePublicPremisesNoticeItem = 36 ∧
      estateNoticeAppointedDate < estateCorrigendumPublication := by
  decide

private def drugsHealthNoticeItem : Nat := 8
private def drugsAyushNoticeItem : Nat := 8
private def drugsAyushNoticeClauses : List Char := ['H', 'I']
private def drugsHealthAppointedDate : Date := 20270630
private def drugsAyushAppointedDate : Date := 20260701

theorem drugs_appointment_for_two_clauses_overlaps_the_broad_item_appointment :
    drugsHealthNoticeItem = drugsAyushNoticeItem ∧
      drugsAyushNoticeClauses.contains 'H' = true ∧
      drugsAyushNoticeClauses.contains 'I' = true ∧
      drugsAyushNoticeClauses.contains 'G' = false ∧
      drugsAyushAppointedDate < drugsHealthAppointedDate := by
  decide

private def marineHeritagePenaltyMinimum : Option Nat := none
private def antarcticResidualPenaltyMinimum : Option Nat := none
private def antarcticObstructionFineMinimum : Option Nat := some 500000

private def sectionThreeIncrease (declaredMinimum : Option Nat) : Option Nat :=
  declaredMinimum.map (· / 10)

theorem union_revision_formula_needs_a_prescribed_minimum :
    sectionThreeIncrease marineHeritagePenaltyMinimum = none ∧
      sectionThreeIncrease antarcticResidualPenaltyMinimum = none ∧
      sectionThreeIncrease antarcticObstructionFineMinimum = some 50000 := by
  decide

private inductive NavigationTarget where
  | aid
  | heritageLighthouse
  | otherProperty
  deriving DecidableEq

private def isAidToNavigation (target : NavigationTarget) : Bool :=
  decide (target = .aid ∨ target = .heritageLighthouse)

private def marineCriminalDamage
    (target : NavigationTarget) (intentOrNegligence damage rescueException : Bool) : Bool :=
  isAidToNavigation target && intentOrNegligence && damage && !rescueException

private def marineHeritageAdministrativePenalty
    (target : NavigationTarget) (damage rescueException : Bool) : Bool :=
  decide (target = .heritageLighthouse) && damage && !rescueException

theorem marine_heritage_damage_can_match_both_criminal_and_administrative_provisions :
    marineCriminalDamage .heritageLighthouse true true false = true ∧
      marineHeritageAdministrativePenalty .heritageLighthouse true false = true ∧
      marineCriminalDamage .heritageLighthouse false true false = false := by
  decide

private inductive Inspection where
  | inspectorInIndia
  | inspectionTeamInAntarctica
  deriving DecidableEq

private def antarcticObstructionDuty : List Inspection :=
  [.inspectorInIndia, .inspectionTeamInAntarctica]

private def antarcticSection41fInspection : List Inspection := [.inspectionTeamInAntarctica]

private def antarcticSection44 (contravenesDuty specificPenalty : Bool) : Bool :=
  contravenesDuty && !specificPenalty

theorem antarctic_indiabased_inspector_remains_under_the_duty_and_residual_penalty :
    antarcticObstructionDuty.contains .inspectorInIndia = true ∧
      antarcticSection41fInspection.contains .inspectorInIndia = false ∧
      antarcticSection41fInspection.contains .inspectionTeamInAntarctica = true ∧
      antarcticSection44 (antarcticObstructionDuty.contains .inspectorInIndia)
        (antarcticSection41fInspection.contains .inspectorInIndia) = true := by
  decide

private def merchantCriminalFineCaps : List (Nat × Option Nat) :=
  [(3, some 200000), (9, none)]

private def merchantCompoundingFineCap (serialNumber : Nat) : Option Nat :=
  (merchantCriminalFineCaps.lookup serialNumber).join

private def merchantCompoundingNonpaymentIncrease (serialNumber : Nat) : Option Nat :=
  (merchantCompoundingFineCap serialNumber).map (· / 5)

theorem merchant_compounding_reference_includes_an_offence_without_a_maximum_fine :
    merchantCriminalFineCaps.lookup 9 = some none ∧
      merchantCompoundingFineCap 9 = none ∧
      merchantCompoundingNonpaymentIncrease 9 = none ∧
      merchantCompoundingNonpaymentIncrease 3 = some 40000 := by
  decide

private def clinicalInquiryTargets : List (Nat × Option Nat) :=
  [(40, none), (41, some 1), (41, some 2), (43, none), (44, some 1), (44, some 2)]

private def clinicalOrderTargets : List (Nat × Option Nat) := [(41, some 1), (41, some 2)]

theorem clinical_inquiry_scope_exceeds_the_retained_ordering_clause :
    [(40, none), (43, none), (44, some 1), (44, some 2)].all
      (fun target => clinicalInquiryTargets.contains target && !clinicalOrderTargets.contains target) = true ∧
      clinicalOrderTargets.contains (41, some 1) = true := by
  decide

private inductive ClinicalLiability where
  | offence
  | administrativeContravention
  deriving DecidableEq

private def clinicalSection40Liability : ClinicalLiability := .administrativeContravention
private def clinicalSection43Liability : ClinicalLiability := .administrativeContravention

private def clinicalDepartmentOffenceTrigger (liability : ClinicalLiability) : Bool :=
  decide (liability = .offence)

theorem clinical_department_clause_retains_a_criminal_offence_trigger :
    clinicalDepartmentOffenceTrigger clinicalSection40Liability = false ∧
      clinicalDepartmentOffenceTrigger clinicalSection43Liability = false ∧
      clinicalDepartmentOffenceTrigger .offence = true := by
  decide

private def merchantShippingReplacementCommenced : Date := 20260315
private def antarcticAmendmentCommenced : Date := 20260930

private def antarcticShippingAppointmentReference : RefFlag where
  citing := [(antarcticAmendmentCommenced, true)]
  target := [(merchantShippingReplacementCommenced, false), (20260314, true)]

theorem antarctic_reporting_retains_the_repealed_shipping_appointment_reference :
    antarcticShippingAppointmentReference.certified 20261209 = true := by
  decide

#print axioms estate_corrigendum_changes_the_item_after_the_appointed_date
#print axioms drugs_appointment_for_two_clauses_overlaps_the_broad_item_appointment
#print axioms union_revision_formula_needs_a_prescribed_minimum
#print axioms marine_heritage_damage_can_match_both_criminal_and_administrative_provisions
#print axioms antarctic_indiabased_inspector_remains_under_the_duty_and_residual_penalty
#print axioms merchant_compounding_reference_includes_an_offence_without_a_maximum_fine
#print axioms clinical_inquiry_scope_exceeds_the_retained_ordering_clause
#print axioms clinical_department_clause_retains_a_criminal_offence_trigger
#print axioms antarctic_reporting_retains_the_repealed_shipping_appointment_reference

end Legal.IndiaUnionJanVishwasTransitions2026
