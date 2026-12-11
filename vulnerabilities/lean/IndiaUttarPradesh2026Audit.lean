import LegalProofs.History

/-!
# Uttar Pradesh's 2026 Acts and rules

The transcribed Gazette facts and the assumptions behind each comparison are
recorded in `UTTAR-PRADESH-2026-AUDIT.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaUttarPradesh2026Audit

-- Represent a proportional credit in twelfths of an annual fee's unit.
private def creditIncludingPartialYears (annualFee remainingMonths : Nat) : Nat :=
  remainingMonths * annualFee

private def creditCountingFullYears (annualFee remainingMonths : Nat) : Nat :=
  (remainingMonths / 12) * 12 * annualFee

theorem uttar_pradesh_metrology_conversion_drops_months_under_the_printed_formula
    (annualFee : Nat) (positiveFee : 0 < annualFee) :
    0 < creditIncludingPartialYears annualFee 6 ∧ creditCountingFullYears annualFee 6 = 0 := by
  constructor
  · exact Nat.mul_pos (by decide) positiveFee
  · change 0 * annualFee = 0
    exact Nat.zero_mul _

private inductive MetrologyRuleSubject where
  | suspension | revocation | earlyConversion | conversionAfterExpiry
  deriving DecidableEq

private def metrologyRuleSubjects : List ((Nat × Nat) × MetrologyRuleSubject) :=
  [((12, 1), .suspension), ((12, 2), .revocation),
   ((28, 2), .earlyConversion), ((28, 3), .conversionAfterExpiry)]

private def metrologyFeeItem6Reference : Nat × Nat := (12, 2)
private def metrologyFeeItem7Reference : Nat × Nat := (12, 1)

theorem uttar_pradesh_metrology_fee_items_point_to_disciplinary_rules :
    metrologyRuleSubjects.lookup metrologyFeeItem6Reference = some .revocation ∧
    metrologyRuleSubjects.lookup metrologyFeeItem7Reference = some .suspension ∧
    metrologyRuleSubjects.lookup (28, 2) = some .earlyConversion ∧
    metrologyRuleSubjects.lookup (28, 3) = some .conversionAfterExpiry := by
  decide

private def recordsFinePrintedNumber : Nat := 50000
private def recordsFineCap : Nat := 100000

private def literalRecordsFine (amount : Nat) : Prop :=
  amount ≠ recordsFinePrintedNumber ∧ amount ≤ recordsFineCap

private def recordsFineWithMinimum (amount : Nat) : Prop :=
  recordsFinePrintedNumber ≤ amount ∧ amount ≤ recordsFineCap

theorem legal_metrology_records_fine_differs_between_exclusion_and_minimum :
    ¬ literalRecordsFine 50000 ∧ recordsFineWithMinimum 50000 ∧
      literalRecordsFine 49999 ∧ ¬ recordsFineWithMinimum 49999 := by
  unfold literalRecordsFine recordsFineWithMinimum recordsFinePrintedNumber recordsFineCap
  decide

private def printedBuildingRegulationMaker : Option String := none

theorem uttar_pradesh_building_gazette_leaves_the_regulation_maker_blank :
    ¬ ∃ name, printedBuildingRegulationMaker = some name := by
  rintro ⟨_, printedName⟩
  cases printedName

private def certifiedFilingAllowsStart (filingDay startDay : Nat) : Prop :=
  filingDay ≤ startDay

private def deemedPermitAllowsStart (filingDay startDay : Nat) : Prop :=
  filingDay + 60 ≤ startDay

theorem uttar_pradesh_building_start_clauses_differ_before_sixty_days
    (filingDay startDay : Nat)
    (afterFiling : filingDay ≤ startDay) (beforeDeemedSanction : startDay < filingDay + 60) :
    certifiedFilingAllowsStart filingDay startDay ∧
      ¬ deemedPermitAllowsStart filingDay startDay := by
  exact ⟨afterFiling, Nat.not_le_of_lt beforeDeemedSanction⟩

private inductive ProfessionalAction where
  | warning | blacklistedYears (years : Nat) | professionalReferral
  deriving DecidableEq

private def planTestCheckAction : ProfessionalAction := .blacklistedYears 5

private def deemedPlanViolationAction : Nat → ProfessionalAction
  | 1 => .warning
  | 2 => .blacklistedYears 1
  | _ => .professionalReferral

theorem uttar_pradesh_building_rules_prescribe_distinct_professional_sanctions :
    planTestCheckAction = .blacklistedYears 5 ∧ deemedPlanViolationAction 1 = .warning ∧
      deemedPlanViolationAction 2 = .blacklistedYears 1 ∧
      planTestCheckAction ≠ deemedPlanViolationAction 1 ∧
      planTestCheckAction ≠ deemedPlanViolationAction 2 := by
  decide

private def shopRegistrationThreshold : Nat := 20
private def shopRegistrationWindowMonths : Nat := 6

theorem uttar_pradesh_shop_can_reach_registration_threshold_after_the_opening_clock
    (openingMonth thresholdMonth : Nat)
    (reachedAfterWindow : openingMonth + 6 < thresholdMonth) :
    19 < shopRegistrationThreshold ∧ shopRegistrationThreshold ≤ 20 ∧
      openingMonth + shopRegistrationWindowMonths < thresholdMonth := by
  exact ⟨by decide, by decide, reachedAfterWindow⟩

private inductive WageFormSubject where
  | authorization | claimNotice | claimOrder | appealNotice
  deriving DecidableEq

private def wageFormsTableAddresses : List (WageFormSubject × (Nat × Nat)) :=
  [(.authorization, (44, 1)), (.claimNotice, (44, 5)),
   (.claimOrder, (44, 6)), (.appealNotice, (45, 3))]

private def wageFormsOperativeAddresses : List (WageFormSubject × (Nat × Nat)) :=
  [(.authorization, (44, 2)), (.claimNotice, (44, 1)),
   (.claimOrder, (44, 4)), (.appealNotice, (45, 2))]

theorem uttar_pradesh_wages_forms_table_has_four_wrong_rule_addresses :
    (wageFormsTableAddresses.zip wageFormsOperativeAddresses).all
      (fun (listed, operative) => listed.2 != operative.2) = true ∧
    wageFormsTableAddresses.map Prod.fst = wageFormsOperativeAddresses.map Prod.fst := by
  decide

private inductive WageAppellant where
  | employer | employee
  deriving DecidableEq

private def printedEnglishDepositAppellant : String := "implied"
private def englishDepositAppellant : Option WageAppellant := none
private def hindiDepositAppellant : Option WageAppellant := some .employer

theorem uttar_pradesh_english_wage_appeal_proviso_loses_the_hindi_appellant :
    printedEnglishDepositAppellant = "implied" ∧
      englishDepositAppellant = none ∧ hindiDepositAppellant = some .employer := by
  decide

private def industrialCodeDeadline (reportReceiptDay : Nat) : Nat := reportReceiptDay + 90
private def industrialRuleDeadline (reportDate : Nat) : Nat := reportDate + 90

theorem uttar_pradesh_tribunal_rule_starts_the_clock_before_report_receipt
    (reportDay receiptDay : Nat) (receivedLater : reportDay < receiptDay) :
    ∃ filingDay, receiptDay ≤ filingDay ∧ filingDay ≤ industrialCodeDeadline receiptDay ∧
      industrialRuleDeadline reportDay < filingDay := by
  refine ⟨industrialCodeDeadline receiptDay, ?_, Nat.le_refl _, ?_⟩
  · exact Nat.le_add_right _ _
  · exact Nat.add_lt_add_right receivedLater _

-- Use half-day wage units to represent exactly 22.5 days of wages.
private def fixedTermCodeProRata (months : Nat) : Nat := months * 30 / 12
private def fixedTermRuleRounded (months : Nat) : Nat :=
  (months / 12 + if 6 < months % 12 then 1 else 0) * 30

theorem uttar_pradesh_fixed_term_gratuity_rounding_differs_from_pro_rata_at_eighteen_months :
    fixedTermCodeProRata 18 = 45 ∧ fixedTermRuleRounded 18 = 30 := by
  decide

private def gratuityCodePaymentDeadline (payableDay : Nat) : Nat := payableDay + 30
private def gratuityRuleNoticeLatestPayment (applicationReceiptDay : Nat) : Nat :=
  applicationReceiptDay + 30

theorem uttar_pradesh_gratuity_notice_can_set_a_date_after_the_code_deadline
    (payableDay receiptDay : Nat) (applicationLater : payableDay < receiptDay) :
    gratuityCodePaymentDeadline payableDay < gratuityRuleNoticeLatestPayment receiptDay := by
  exact Nat.add_lt_add_right applicationLater _

private inductive SocialSecurityRuleSubject where
  | insuranceCourtJudges | cessAppeal
  deriving DecidableEq

private def socialSecurityRuleSubjects : List (Nat × SocialSecurityRuleSubject) :=
  [(41, .insuranceCourtJudges), (80, .cessAppeal)]

private def cessAppealFormCaptionRule : Nat := 80
private def cessAppealCostDocumentsReference : Nat := 41

theorem uttar_pradesh_cess_appeal_documents_point_to_insurance_court_judges :
    socialSecurityRuleSubjects.lookup cessAppealFormCaptionRule = some .cessAppeal ∧
    socialSecurityRuleSubjects.lookup cessAppealCostDocumentsReference = some .insuranceCourtJudges := by
  decide

private def codeSiteAppraisalDays : Nat := 30
private def stateSiteAppraisalDays : Nat := 90

theorem uttar_pradesh_site_appraisal_rule_allows_sixty_additional_days
    (applicationReceiptDay : Nat) :
    applicationReceiptDay + codeSiteAppraisalDays < applicationReceiptDay + stateSiteAppraisalDays ∧
      stateSiteAppraisalDays - codeSiteAppraisalDays = 60 := by
  exact ⟨Nat.add_lt_add_left (by decide) applicationReceiptDay, by decide⟩

private def printedInspectionBookNumber : Option Nat := none
private def printedPlantationProtectionNumber : Option Nat := none
private def inspectionRecordCrossReference : Nat := 148
private def factoryLicenceFormCrossReference : Nat × Nat := (148, 2)

theorem uttar_pradesh_occupational_safety_has_two_unnumbered_rules :
    printedInspectionBookNumber = none ∧ printedPlantationProtectionNumber = none ∧
      inspectionRecordCrossReference = factoryLicenceFormCrossReference.1 := by
  decide

private def inspectionRecordMarginalSection : Nat := 33
private def adjoiningInspectionBookMarginalSection : Nat := 133
private def occupationalCodeSection33Subsections : List Nat := []

theorem uttar_pradesh_inspection_record_margin_points_to_an_absent_subsection :
    inspectionRecordMarginalSection = 33 ∧ adjoiningInspectionBookMarginalSection = 133 ∧
      ¬ 2 ∈ occupationalCodeSection33Subsections := by
  refine ⟨rfl, rfl, ?_⟩
  intro member
  cases member

private inductive LicenceRuleSubject where
  | establishmentRegistration | beediPremisesRenewal
  deriving DecidableEq

private def occupationalLicenceRuleSubjects : List (Nat × LicenceRuleSubject) :=
  [(4, .establishmentRegistration), (111, .beediPremisesRenewal)]

private def licenceRenewalTableReference : Nat := 4

theorem uttar_pradesh_industrial_premises_renewal_table_points_to_establishment_registration :
    occupationalLicenceRuleSubjects.lookup licenceRenewalTableReference =
      some .establishmentRegistration ∧
    occupationalLicenceRuleSubjects.lookup 111 = some .beediPremisesRenewal := by
  decide

private inductive SurveyRuleSubject where
  | employerFacilities | workerExaminationOrInformation
  deriving DecidableEq

private def surveyRuleSubjects : List (Nat × SurveyRuleSubject) :=
  [(2, .employerFacilities), (3, .workerExaminationOrInformation)]

private def surveyWorkerTimeReference : Nat := 2

theorem uttar_pradesh_survey_time_credit_points_to_employer_facilities :
    surveyRuleSubjects.lookup surveyWorkerTimeReference = some .employerFacilities ∧
    surveyRuleSubjects.lookup 3 = some .workerExaminationOrInformation := by
  decide

end Legal.IndiaUttarPradesh2026Audit

#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_metrology_conversion_drops_months_under_the_printed_formula
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_metrology_fee_items_point_to_disciplinary_rules
#print axioms Legal.IndiaUttarPradesh2026Audit.legal_metrology_records_fine_differs_between_exclusion_and_minimum
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_building_gazette_leaves_the_regulation_maker_blank
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_building_start_clauses_differ_before_sixty_days
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_building_rules_prescribe_distinct_professional_sanctions
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_shop_can_reach_registration_threshold_after_the_opening_clock
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_wages_forms_table_has_four_wrong_rule_addresses
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_english_wage_appeal_proviso_loses_the_hindi_appellant
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_tribunal_rule_starts_the_clock_before_report_receipt
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_fixed_term_gratuity_rounding_differs_from_pro_rata_at_eighteen_months
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_gratuity_notice_can_set_a_date_after_the_code_deadline
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_cess_appeal_documents_point_to_insurance_court_judges
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_site_appraisal_rule_allows_sixty_additional_days
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_occupational_safety_has_two_unnumbered_rules
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_inspection_record_margin_points_to_an_absent_subsection
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_industrial_premises_renewal_table_points_to_establishment_registration
#print axioms Legal.IndiaUttarPradesh2026Audit.uttar_pradesh_survey_time_credit_points_to_employer_facilities
