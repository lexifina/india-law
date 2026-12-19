import LegalProofs.History

/-!
# Central labour rules, 2026

The accompanying audit transcribes the relevant rule and form wording and
the parent Codes. The models check the consequences of those transcriptions
for the particular establishments, proceedings and dates described there.
-/

set_option autoImplicit false

namespace Legal.IndiaCentralLabourRules2026

-- A centrally regulated, ordinary business establishment outside the
-- hazardous-activity, mine and dock-work exceptions.
private def wageReturnApplies (employeeCount : Nat) : Bool :=
  decide (0 < employeeCount)

private def importedOshFormCovers (workerCount : Nat) : Bool :=
  decide (10 ≤ workerCount)

theorem wages_imports_a_return_with_a_narrower_establishment_definition :
    wageReturnApplies 5 = true ∧ importedOshFormCovers 5 = false ∧
      importedOshFormCovers 10 = true := by
  decide

-- Other statutory requirements for an appeal are assumed to be met.
private def code49WithinTime (filedOn : Nat) : Bool := decide (filedOn ≤ 90)
private def rule50EmployerDepositSatisfied (claim deposited : Nat) : Bool :=
  decide (claim ≤ deposited)

theorem wage_rule_adds_a_deposit_to_a_timely_employer_appeal :
    code49WithinTime 45 = true ∧
      rule50EmployerDepositSatisfied 80000 0 = false ∧
      rule50EmployerDepositSatisfied 80000 40000 = false ∧
      rule50EmployerDepositSatisfied 80000 80000 = true := by
  decide

private inductive Recipient where
  | administrativeEnquiryOfficer
  | courtHearingProsecution
  deriving DecidableEq

private def rule54Recipient : Recipient := .administrativeEnquiryOfficer
private def section56Recipient : Recipient := .courtHearingProsecution

theorem wage_compounding_rule_names_a_different_recipient_from_the_code :
    rule54Recipient = .administrativeEnquiryOfficer ∧
      section56Recipient = .courtHearingProsecution ∧
      rule54Recipient ≠ section56Recipient := by
  decide

private def conciliationReportProvision : Nat := 4
private def portalAccessProvision : Nat := 5
private def tribunalRuleCitedProvision : Nat := 5
private def tribunalRuleLastDay (reportDay : Nat) : Nat := reportDay + 90
private def tribunalCodeLastDay (receiptDay : Nat) : Nat := receiptDay + 90

theorem conciliation_rule_cites_portal_access_and_uses_an_earlier_clock
    (reportDay receiptDay : Nat) (laterReceipt : reportDay < receiptDay) :
    tribunalRuleCitedProvision = portalAccessProvision ∧
      tribunalRuleCitedProvision ≠ conciliationReportProvision ∧
      tribunalRuleLastDay reportDay < tribunalCodeLastDay receiptDay := by
  exact ⟨by decide, by decide, Nat.add_lt_add_right laterReceipt 90⟩

private def statutoryGratuityLastDay (becamePayable : Nat) : Nat := becamePayable + 30
private def rule33LatestOrdinaryPaymentDate (applicationReceived : Nat) : Nat := applicationReceived + 30

theorem gratuity_notice_can_set_payment_after_the_code_deadline
    (becamePayable applicationReceived : Nat)
    (laterApplication : becamePayable < applicationReceived) :
    statutoryGratuityLastDay becamePayable < rule33LatestOrdinaryPaymentDate applicationReceived :=
  Nat.add_lt_add_right laterApplication 30

private def originalGratuityNoticeDays : Nat := 30
private def appellateGratuityNoticeDays : Nat := 15
private def formEightPaymentDays : Nat := 30

theorem central_gratuity_form_gives_thirty_days_after_an_appeal :
    formEightPaymentDays = originalGratuityNoticeDays ∧
      appellateGratuityNoticeDays < 20 ∧ 20 ≤ formEightPaymentDays := by
  decide

private def paidOrPayableCap (paid outstanding : Nat) : Nat := (paid + outstanding) * 5 / 100
private def balanceOnlyCap (outstanding : Nat) : Nat := outstanding * 5 / 100

theorem balance_only_reading_of_aggregator_form_loses_paid_amounts :
    paidOrPayableCap 100000 0 = 5000 ∧ balanceOnlyCap 0 = 0 := by
  decide

private inductive AmbulanceClauseSubject where
  | mineAmbulanceEquipment
  | practitionerAppointment
  deriving DecidableEq

private def ambulanceClauses : List (Nat × AmbulanceClauseSubject) :=
  [(3, .mineAmbulanceEquipment), (4, .practitionerAppointment)]
private def ambulanceQualificationCrossReference : Nat := 3

theorem ambulance_qualification_points_to_the_equipment_clause :
    ambulanceClauses.lookup ambulanceQualificationCrossReference = some .mineAmbulanceEquipment ∧
      ambulanceClauses.lookup 4 = some .practitionerAppointment := by
  decide

private def legacyMedicalAct : History := [(20200925, false), (20200924, true)]
private def ambulanceQualificationActYear : Nat := 1956
private def mineMedicalOfficerActYear : Nat := 2019

theorem central_safety_rules_retain_a_repealed_medical_qualification_reference :
    legacyMedicalAct.at 20200924 = true ∧
      legacyMedicalAct.at 20260509 = false ∧
      ambulanceQualificationActYear = 1956 ∧
      mineMedicalOfficerActYear = 2019 := by
  decide

private inductive FilingCycle where
  | yearly
  | halfYearly
  deriving DecidableEq

private def generalReturnFormNumbers : List Nat := [17, 18]
private def formEighteenIssuedFor (isContractor : Bool) : Bool := isContractor
private def generalReturnCycle : FilingCycle := .yearly
private def formEighteenCycle : FilingCycle := .halfYearly

theorem occupational_rule_includes_a_contractor_form_in_the_general_return :
    generalReturnFormNumbers.contains 18 = true ∧
      formEighteenIssuedFor false = false ∧ formEighteenIssuedFor true = true ∧
      generalReturnCycle ≠ formEighteenCycle := by
  decide

end Legal.IndiaCentralLabourRules2026

#print axioms Legal.IndiaCentralLabourRules2026.wages_imports_a_return_with_a_narrower_establishment_definition
#print axioms Legal.IndiaCentralLabourRules2026.wage_rule_adds_a_deposit_to_a_timely_employer_appeal
#print axioms Legal.IndiaCentralLabourRules2026.wage_compounding_rule_names_a_different_recipient_from_the_code
#print axioms Legal.IndiaCentralLabourRules2026.conciliation_rule_cites_portal_access_and_uses_an_earlier_clock
#print axioms Legal.IndiaCentralLabourRules2026.gratuity_notice_can_set_payment_after_the_code_deadline
#print axioms Legal.IndiaCentralLabourRules2026.central_gratuity_form_gives_thirty_days_after_an_appeal
#print axioms Legal.IndiaCentralLabourRules2026.balance_only_reading_of_aggregator_form_loses_paid_amounts
#print axioms Legal.IndiaCentralLabourRules2026.ambulance_qualification_points_to_the_equipment_clause
#print axioms Legal.IndiaCentralLabourRules2026.central_safety_rules_retain_a_repealed_medical_qualification_reference
#print axioms Legal.IndiaCentralLabourRules2026.occupational_rule_includes_a_contractor_form_in_the_general_return
