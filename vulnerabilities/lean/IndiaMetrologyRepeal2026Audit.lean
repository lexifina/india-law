import LegalProofs.History

/-!
# The 2026 state legal metrology amendments

The Gazette pages and textual assumptions behind each comparison are recorded
in `METROLOGY-AND-REPEAL-2026-AUDIT.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaMetrologyRepeal2026Audit

private inductive AppealAuthority where
  | assistantController | deputyController | controller | stateGovernment
  deriving DecidableEq

private def biharRuleInspectorAppeal : AppealAuthority := .assistantController
private def biharRuleAssistantAppeal : AppealAuthority := .deputyController
private def biharRuleControllerAppeal : Option AppealAuthority := some .stateGovernment
private def section50StateOfficerAppeal : AppealAuthority := .controller

private def section50ControllerAppeal (orderWasOnAppeal : Bool) : Option AppealAuthority :=
  if orderWasOnAppeal then none else some .stateGovernment

private def biharAppealFees : List (AppealAuthority × Nat) :=
  [(.controller, 200), (.stateGovernment, 500)]

theorem bihar_appeal_ladder_differs_from_section_50_and_its_fee_table :
    biharRuleInspectorAppeal ≠ section50StateOfficerAppeal ∧
      biharRuleAssistantAppeal ≠ section50StateOfficerAppeal ∧
      biharRuleControllerAppeal ≠ section50ControllerAppeal true ∧
      biharAppealFees.lookup biharRuleInspectorAppeal = none ∧
      biharAppealFees.lookup biharRuleAssistantAppeal = none := by
  decide

private def biharCertificateSaysStatewide : Bool := true

private def certificateTerritory (inBihar : Prop) : Prop :=
  biharCertificateSaysStatewide = true ∧ inBihar

theorem bihar_repairer_form_and_rule_differ_outside_a_listed_area
    {District : Type} (inBihar specifiedForRepairer : District → Prop) (district : District)
    (withinBihar : inBihar district) (outsideSpecifiedArea : ¬ specifiedForRepairer district) :
    certificateTerritory (inBihar district) ∧ ¬ specifiedForRepairer district := by
  exact ⟨⟨rfl, withinBihar⟩, outsideSpecifiedArea⟩

-- Encode the literal difference between a mandatory and a permissive payment mode.
private def depositAllows (requiresOnline paidOnline : Bool) : Prop :=
  requiresOnline = false ∨ paidOnline = true

private def biharRuleRequiresOnline : Bool := true
private def biharScheduleRequiresOnline : Bool := false

theorem bihar_deposit_rule_and_schedule_use_different_modalities :
    ¬ depositAllows biharRuleRequiresOnline false ∧
      depositAllows biharScheduleRequiresOnline false := by
  unfold depositAllows
  decide

private inductive PackageSubject where
  | retailPriceAdvertisement | errorInNetQuantity
  deriving DecidableEq

private def packageProvisions : List ((Nat × Nat) × PackageSubject) :=
  [((18, 2), .retailPriceAdvertisement), ((36, 2), .errorInNetQuantity)]

private def biharItem13SubstantiveReference : Nat × Nat := (18, 2)
private def biharItem13PenalReference : Nat × Nat := (36, 2)

theorem bihar_net_quantity_row_cites_an_advertising_subsection :
    packageProvisions.lookup biharItem13SubstantiveReference = some .retailPriceAdvertisement ∧
      packageProvisions.lookup biharItem13PenalReference = some .errorInNetQuantity := by
  decide

private def biharNetQuantitySums : List (Nat × Nat) :=
  [(1, 15000), (2, 25000)]

private def section36ThirdOffenceFineCeiling : Nat := 5000000

theorem bihar_net_quantity_compounding_table_has_no_third_offence_sum :
    biharNetQuantitySums.lookup 2 = some 25000 ∧
      biharNetQuantitySums.lookup 3 = none ∧
      0 < section36ThirdOffenceFineCeiling := by
  decide

private inductive FeeBasis where
  | annual | periodUnstated
  deriving DecidableEq

private def tamilNaduFeePublicationDay : Nat := 20260910
private def tamilNaduFeeErratumDay : Nat := 20260924
private def tamilNaduFeesAsPublished : List (Nat × FeeBasis) :=
  [(40000, .annual), (15000, .annual), (5000, .annual)]
private def tamilNaduFeesAsCorrected : List (Nat × FeeBasis) :=
  [(40000, .periodUnstated), (15000, .periodUnstated), (5000, .periodUnstated)]

theorem tamil_nadu_erratum_removes_periods_from_all_three_issue_fees :
    tamilNaduFeePublicationDay < tamilNaduFeeErratumDay ∧
      tamilNaduFeesAsPublished.map Prod.fst = tamilNaduFeesAsCorrected.map Prod.fst ∧
      tamilNaduFeesAsPublished.map Prod.snd = [.annual, .annual, .annual] ∧
      tamilNaduFeesAsCorrected.map Prod.snd = [.periodUnstated, .periodUnstated, .periodUnstated] := by
  decide

private inductive RulePart where
  | heading | proviso | cancellationBody | suspensionBody
  deriving DecidableEq

private inductive Credential where
  | licence | registrationCertificate
  deriving DecidableEq

private def tamilNaduRule12ReplacementScope : List RulePart := [.heading, .proviso]
private def tamilNaduRule11Credential : Credential := .registrationCertificate

private def tamilNaduRule12Credential (part : RulePart) : Credential :=
  if tamilNaduRule12ReplacementScope.contains part then .registrationCertificate else .licence

theorem tamil_nadu_heading_and_proviso_substitution_leaves_rule_12_body_in_licence_terms :
    tamilNaduRule12Credential .heading = tamilNaduRule11Credential ∧
      tamilNaduRule12Credential .cancellationBody ≠ tamilNaduRule11Credential ∧
      tamilNaduRule12Credential .suspensionBody ≠ tamilNaduRule11Credential := by
  decide

private def rajasthanReturnWindowDays : Nat := 10

private def inRajasthanReturnWindow (returnDay verificationDay : Nat) : Prop :=
  returnDay ≤ verificationDay ∧ verificationDay ≤ returnDay + rajasthanReturnWindowDays

theorem rajasthan_prerelease_verification_cannot_occur_in_the_postreturn_window
    (returnDay : Nat) :
    (¬ ∃ verificationDay, verificationDay < returnDay ∧
      inRajasthanReturnWindow returnDay verificationDay) ∧
      inRajasthanReturnWindow returnDay (returnDay + 10) := by
  constructor
  · rintro ⟨_, beforeReturn, fromReturn, _⟩
    exact Nat.not_le_of_lt beforeReturn fromReturn
  · exact ⟨Nat.le_add_right _ _, Nat.le_refl (returnDay + 10)⟩

private def originalRajasthanSection36Entries : List Nat :=
  [1, 2]

private def rajasthanSchedule11ActSections : List Nat :=
  [25, 26, 27, 28, 29, 30, 31, 33, 34, 35, 37, 41, 45, 46, 47, 53]

private def section48StateOffenceRange (number : Nat) : Prop :=
  (25 ≤ number ∧ number ≤ 31) ∨ (33 ≤ number ∧ number ≤ 37) ∨
    number = 41 ∨ (45 ≤ number ∧ number ≤ 47)

theorem rajasthan_compounding_schedule_omits_section_36_within_state_power :
    section48StateOffenceRange 36 ∧
      originalRajasthanSection36Entries = [1, 2] ∧
      rajasthanSchedule11ActSections.contains 36 = false ∧
      rajasthanSchedule11ActSections.contains 35 = true ∧
      rajasthanSchedule11ActSections.contains 37 = true := by
  unfold section48StateOffenceRange
  decide

private def rajasthanEnforcementRulesYear : Nat := 2011
private def rajasthanItem17RuleCitation : Nat × Nat := (2001, 23)

theorem rajasthan_pump_measure_row_names_the_wrong_year_for_rule_23 :
    rajasthanItem17RuleCitation.2 = 23 ∧
      rajasthanItem17RuleCitation.1 ≠ rajasthanEnforcementRulesYear := by
  decide

#print axioms bihar_appeal_ladder_differs_from_section_50_and_its_fee_table
#print axioms bihar_repairer_form_and_rule_differ_outside_a_listed_area
#print axioms bihar_deposit_rule_and_schedule_use_different_modalities
#print axioms bihar_net_quantity_row_cites_an_advertising_subsection
#print axioms bihar_net_quantity_compounding_table_has_no_third_offence_sum
#print axioms tamil_nadu_erratum_removes_periods_from_all_three_issue_fees
#print axioms tamil_nadu_heading_and_proviso_substitution_leaves_rule_12_body_in_licence_terms
#print axioms rajasthan_prerelease_verification_cannot_occur_in_the_postreturn_window
#print axioms rajasthan_compounding_schedule_omits_section_36_within_state_power
#print axioms rajasthan_pump_measure_row_names_the_wrong_year_for_rule_23

end Legal.IndiaMetrologyRepeal2026Audit
