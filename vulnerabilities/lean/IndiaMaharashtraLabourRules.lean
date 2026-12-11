import LegalProofs.History

/-!
# Maharashtra labour rules

The Gazette addresses, statutory inputs, and scope of each theorem are
documented in `MAHARASHTRA-LABOUR-RULES.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaMaharashtraLabourRules

private inductive WagesChapter where
  | minimumWages | paymentOfWages
  deriving DecidableEq

private structure CoveredEmployment where
  stateDepartment : Bool
  withinEmployeeDefinition : Bool
  stateIsAppropriateGovernment : Bool

private def codeMinimumWageDuty (job : CoveredEmployment) : Bool :=
  job.withinEmployeeDefinition && job.stateIsAppropriateGovernment

private def stateRuleProvidesForFixation (job : CoveredEmployment) : Bool :=
  !job.stateDepartment

private def codeGovernmentEstablishmentException : WagesChapter := .paymentOfWages
private def exampleStateEmployee : CoveredEmployment := ⟨true, true, true⟩

theorem state_employee_wage_floor_exclusion_reaches_the_minimum_wages_chapter :
    codeMinimumWageDuty exampleStateEmployee = true ∧
      stateRuleProvidesForFixation exampleStateEmployee = false ∧
      codeGovernmentEstablishmentException ≠ .minimumWages := by
  decide

private inductive CompositionStep where
  | certificate | prosecuteAfterNonpayment | notifyPendingProsecution
  deriving DecidableEq

private def wageCompositionEnglishLabels : List (Nat × CompositionStep) :=
  [(3, .certificate), (4, .prosecuteAfterNonpayment), (3, .notifyPendingProsecution)]

private def wageCompositionMarathiLabels : List (Nat × CompositionStep) :=
  [(3, .certificate), (4, .prosecuteAfterNonpayment), (5, .notifyPendingProsecution)]

theorem wage_composition_english_text_repeats_a_subrule_number :
    (wageCompositionEnglishLabels.filter (fun entry => entry.1 == 3)).map Prod.snd =
      [.certificate, .notifyPendingProsecution] ∧
      wageCompositionMarathiLabels.lookup 5 = some .notifyPendingProsecution := by
  decide

private inductive FormPurpose where
  | employerRegister | employeeWageSlip
  deriving DecidableEq

private def wageFormPurposes : List (Nat × FormPurpose) :=
  [(4, .employerRegister), (5, .employeeWageSlip)]

private def marathiWageSlipForm : Nat := 4
private def englishWageSlipForm : Nat := 5

theorem marathi_wage_slip_rule_points_to_the_employer_register :
    wageFormPurposes.lookup marathiWageSlipForm = some .employerRegister ∧
      wageFormPurposes.lookup englishWageSlipForm = some .employeeWageSlip ∧
      marathiWageSlipForm ≠ englishWageSlipForm := by
  decide

private def wageReturnAppliesToOrdinaryBusiness (employees : Nat) : Prop := 0 < employees
private def oshOrdinaryBusinessThreshold : Nat := 10

theorem wage_return_rule_borrows_form_from_narrower_ordinary_osh_scope :
    ∃ employees, wageReturnAppliesToOrdinaryBusiness employees ∧
      employees < oshOrdinaryBusinessThreshold := by
  refine ⟨6, ?_, by decide⟩
  unfold wageReturnAppliesToOrdinaryBusiness
  decide

private def tribunalApplicationDays : Nat := 90

private def codeConciliationDeadline (_reportDay receiptDay : Nat) : Nat :=
  receiptDay + tribunalApplicationDays

private def stateConciliationDeadline (reportDay _receiptDay : Nat) : Nat :=
  reportDay + tribunalApplicationDays

theorem industrial_conciliation_report_date_shortens_the_receipt_based_window
    (reportDay receiptDay : Nat) (receivedLater : reportDay < receiptDay) :
    ∃ filingDay, receiptDay ≤ filingDay ∧
      filingDay ≤ codeConciliationDeadline reportDay receiptDay ∧
      stateConciliationDeadline reportDay receiptDay < filingDay := by
  refine ⟨codeConciliationDeadline reportDay receiptDay, ?_, Nat.le_refl _, ?_⟩
  · exact Nat.le_add_right _ _
  · exact Nat.add_lt_add_right receivedLater _

private def firstAnnualStatementPeriodEnd : Date := 20261231
private def annualStatementFilingDeadline : Date := 20270430
private def latestFiledReturnRequiredForRecognition : Bool := true
private def recognitionSupportThreshold : Nat := 51

theorem new_union_can_meet_support_threshold_before_any_annual_return_is_due :
    ∃ (registration application : Date) (supportPercent : Nat),
      (20251231 : Date) < registration ∧
      registration ≤ application ∧ application < firstAnnualStatementPeriodEnd ∧
      firstAnnualStatementPeriodEnd < annualStatementFilingDeadline ∧
      recognitionSupportThreshold ≤ supportPercent ∧ supportPercent ≤ 100 ∧
      latestFiledReturnRequiredForRecognition = true :=
  ⟨20261202, 20261209, 60, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide⟩

private structure BoardAttendance where
  total : Nat
  government : Nat
  employers : Nat
  unorganisedWorkers : Nat

private def englishOrdinaryBoardQuorum (attendance : BoardAttendance) : Prop :=
  10 ≤ attendance.total

private def marathiOrdinaryBoardQuorum (attendance : BoardAttendance) : Prop :=
  10 ≤ attendance.total ∧ 0 < attendance.government ∧
    0 < attendance.employers ∧ 0 < attendance.unorganisedWorkers

private def exampleBoardAttendance : BoardAttendance := ⟨10, 0, 4, 6⟩
private def exampleCommitteeMembership : Nat := 6
private def exampleCommitteeAttendance : Nat := 2

theorem social_security_quorum_texts_use_different_board_requirements :
    englishOrdinaryBoardQuorum exampleBoardAttendance ∧
      ¬ marathiOrdinaryBoardQuorum exampleBoardAttendance ∧
      exampleCommitteeMembership ≤ 3 * exampleCommitteeAttendance ∧
      exampleCommitteeAttendance < 10 := by
  unfold englishOrdinaryBoardQuorum marathiOrdinaryBoardQuorum
  decide

private def insuranceCourtFormCaption : Nat × Nat := (37, 3)
private def insuranceCourtFormBody : Nat × Nat := (36, 3)
private def insuranceCourtRuleSubdivisions : List (Nat × List Nat) :=
  [(36, []), (37, [1, 2, 3, 4])]

private def hasCourtRuleAddress (reference : Nat × Nat) : Bool :=
  match insuranceCourtRuleSubdivisions.lookup reference.1 with
  | some subdivisions => subdivisions.contains reference.2
  | none => false

theorem insurance_court_form_cites_nonexistent_subrule_in_its_body :
    hasCourtRuleAddress insuranceCourtFormCaption = true ∧
      hasCourtRuleAddress insuranceCourtFormBody = false ∧
      insuranceCourtFormCaption.2 = insuranceCourtFormBody.2 := by
  decide

private def initialGratuityOrderDays : Nat := 30
private def modifiedGratuityOrderDays : Nat := 15
private def formSixteenPaymentDays : Nat := 30

theorem gratuity_form_allows_payment_after_the_modified_order_deadline :
    initialGratuityOrderDays = formSixteenPaymentDays ∧
      ∃ dayAfterReceipt, modifiedGratuityOrderDays < dayAfterReceipt ∧
        dayAfterReceipt ≤ formSixteenPaymentDays :=
  ⟨by decide, 20, by decide, by decide⟩

private inductive SocialSecurityChapter where
  | providentFund | stateInsurance | other
  deriving DecidableEq

private inductive Government where
  | central | state | appropriate
  deriving DecidableEq

private def codeCompoundingAuthoriser : SocialSecurityChapter → Government
  | .providentFund | .stateInsurance => .central
  | .other => .appropriate

private def ruleSeventyEightInvokedScope : List SocialSecurityChapter :=
  [.providentFund, .stateInsurance, .other]

private def ruleSeventyEightAuthoriser : Government := .state

theorem state_compounding_wording_reaches_categories_reserved_to_central_authorisation :
    ruleSeventyEightInvokedScope.filter (fun chapter => codeCompoundingAuthoriser chapter == .central) =
      [.providentFund, .stateInsurance] ∧
      ruleSeventyEightAuthoriser ≠ .central ∧ codeCompoundingAuthoriser .other = .appropriate := by
  decide

private def citedExemptionRenewalRule : Nat := 91
private def exemptionEligibilityRule : Nat := 92
private def exemptionRenewalExceptionClause : Char := 'd'
private def exemptionRelevantClauses : List (Nat × List Char) :=
  [(91, ['a', 'b', 'c']), (92, ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i'])]

theorem exemption_renewal_reference_lacks_its_named_exception_clause :
    ((exemptionRelevantClauses.lookup citedExemptionRenewalRule).getD []).contains
      exemptionRenewalExceptionClause = false ∧
      ((exemptionRelevantClauses.lookup exemptionEligibilityRule).getD []).contains
        exemptionRenewalExceptionClause = true := by
  decide

private inductive StatuteSubject where
  | offences | criminalProcedure | evidence
  deriving DecidableEq

private def socialSecurityRuleNinetySixSubjects : List StatuteSubject :=
  [.offences, .evidence]

theorem social_security_procedure_fallback_names_the_offences_statute :
    socialSecurityRuleNinetySixSubjects.contains .offences = true ∧
      socialSecurityRuleNinetySixSubjects.contains .evidence = true ∧
      socialSecurityRuleNinetySixSubjects.contains .criminalProcedure = false := by
  decide

#print axioms state_employee_wage_floor_exclusion_reaches_the_minimum_wages_chapter
#print axioms wage_composition_english_text_repeats_a_subrule_number
#print axioms marathi_wage_slip_rule_points_to_the_employer_register
#print axioms wage_return_rule_borrows_form_from_narrower_ordinary_osh_scope
#print axioms industrial_conciliation_report_date_shortens_the_receipt_based_window
#print axioms new_union_can_meet_support_threshold_before_any_annual_return_is_due
#print axioms social_security_quorum_texts_use_different_board_requirements
#print axioms insurance_court_form_cites_nonexistent_subrule_in_its_body
#print axioms gratuity_form_allows_payment_after_the_modified_order_deadline
#print axioms state_compounding_wording_reaches_categories_reserved_to_central_authorisation
#print axioms exemption_renewal_reference_lacks_its_named_exception_clause
#print axioms social_security_procedure_fallback_names_the_offences_statute

end Legal.IndiaMaharashtraLabourRules
