import LegalProofs.History

/-!
# Bihar labour rules and notifications

The source statements, calendar assumptions, and limits of the models are
documented in `BIHAR-LABOUR-RULES.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaBiharLabourRules

private inductive WageRuleSubject where
  | occupationClassification | overtime
  deriving DecidableEq

private def biharWageRuleSubjects : List ((Nat × Nat) × WageRuleSubject) :=
  [((4, 3), .occupationClassification), ((6, 3), .overtime)]

private def classificationNoticeReference : Nat × Nat := (6, 3)

theorem bihar_skill_classification_notice_names_the_overtime_rule :
    biharWageRuleSubjects.lookup classificationNoticeReference = some .overtime ∧
      biharWageRuleSubjects.lookup (4, 3) = some .occupationClassification := by
  decide

private inductive WageTableColumn where
  | category | allowance | payableRate
  deriving DecidableEq

private def agricultureNoticeRateColumn : Nat := 2
private def generalNoticeRateColumn : Nat := 2
private def agricultureScheduleColumns : List (Nat × WageTableColumn) :=
  [(2, .category), (4, .allowance), (5, .payableRate)]
private def generalScheduleColumns : List (Nat × WageTableColumn) :=
  [(2, .category), (6, .payableRate)]

theorem bihar_wage_notices_cite_the_category_column_for_the_rates :
    agricultureScheduleColumns.lookup agricultureNoticeRateColumn = some .category ∧
      generalScheduleColumns.lookup generalNoticeRateColumn = some .category ∧
      agricultureScheduleColumns.lookup 5 = some .payableRate ∧
      generalScheduleColumns.lookup 6 = some .payableRate := by
  decide

private inductive WagePeriod where
  | day | month
  deriving DecidableEq

private def agricultureRateHindi : Nat × WagePeriod := (419, .day)
private def agricultureRateEnglish : Nat × WagePeriod := (419, .month)
private def workingDaysInNoticeMonthlyConversion : Nat := 26

theorem bihar_general_agricultural_wage_has_different_hindi_and_english_units :
    agricultureRateHindi.1 = agricultureRateEnglish.1 ∧
      agricultureRateHindi.2 ≠ agricultureRateEnglish.2 ∧
      agricultureRateHindi.1 * workingDaysInNoticeMonthlyConversion = 10894 ∧
      agricultureRateEnglish.1 = 419 := by
  decide

private def generalWageScheduleEnglishHeadingDate : Date := 20251001
private def generalWageScheduleEnglishRateDate : Date := 20261001
private def generalWageScheduleHindiHeadingDate : Date := 20261001
private def wageFixationCodeCommencement : Date := 20251121

theorem bihar_wage_schedule_english_heading_predates_code_commencement :
    generalWageScheduleEnglishHeadingDate < wageFixationCodeCommencement ∧
      generalWageScheduleEnglishHeadingDate ≠ generalWageScheduleEnglishRateDate ∧
      generalWageScheduleHindiHeadingDate = generalWageScheduleEnglishRateDate := by
  decide

private inductive WageProcedure where
  | originalClaim | appeal
  deriving DecidableEq

private def biharWageProcedures : List (Nat × WageProcedure) :=
  [(41, .originalClaim), (42, .appeal)]
private def wageAppealFormCaptionRule : Nat := 41
private def ruleAssigningWageAppealForm : Nat := 42

theorem bihar_wage_appeal_form_points_to_the_original_claim_rule :
    biharWageProcedures.lookup wageAppealFormCaptionRule = some .originalClaim ∧
      biharWageProcedures.lookup ruleAssigningWageAppealForm = some .appeal := by
  decide

private def industrialDisputeFilingDays : Nat := 90

private def codeIndustrialDisputeDeadline (_reportDay receiptDay : Nat) : Nat :=
  receiptDay + industrialDisputeFilingDays

private def biharIndustrialDisputeDeadline (reportDay _receiptDay : Nat) : Nat :=
  reportDay + industrialDisputeFilingDays

theorem bihar_tribunal_filing_rule_starts_its_clock_before_report_receipt
    (reportDay receiptDay : Nat) (receivedLater : reportDay < receiptDay) :
    ∃ filingDay, receiptDay ≤ filingDay ∧
      filingDay ≤ codeIndustrialDisputeDeadline reportDay receiptDay ∧
      biharIndustrialDisputeDeadline reportDay receiptDay < filingDay := by
  refine ⟨codeIndustrialDisputeDeadline reportDay receiptDay, ?_, Nat.le_refl _, ?_⟩
  · exact Nat.le_add_right _ _
  · exact Nat.add_lt_add_right receivedLater _

private inductive IndustrialRuleSubject where
  | tradeUnionRecognition | conciliation
  deriving DecidableEq

private def biharIndustrialRuleSubjects : List (Nat × IndustrialRuleSubject) :=
  [(23, .tradeUnionRecognition), (39, .conciliation)]
private def lockoutNoticeReceivingReference : Nat := 23
private def strikeNoticeReceivingReference : Nat := 39

theorem bihar_lockout_notice_cross_reference_leads_to_union_recognition :
    biharIndustrialRuleSubjects.lookup lockoutNoticeReceivingReference = some .tradeUnionRecognition ∧
      biharIndustrialRuleSubjects.lookup strikeNoticeReceivingReference = some .conciliation := by
  decide

private def biharIndustrialRuleCount : Nat := 68
private def industrialComplaintFormCaptionRule : Nat := 58
private def industrialComplaintFormCopiesRule : Nat := 91
private def industrialComplaintCodeSection : Nat := 91

theorem bihar_industrial_complaint_form_uses_a_code_section_as_a_rule_number :
    industrialComplaintFormCaptionRule ≤ biharIndustrialRuleCount ∧
      biharIndustrialRuleCount < industrialComplaintFormCopiesRule ∧
      industrialComplaintFormCopiesRule = industrialComplaintCodeSection := by
  decide

private inductive InsuranceAppealRoute where
  | directFromMedicalBoard | secondFromMedicalAppealTribunal
  deriving DecidableEq

private inductive InsuranceAppellant where
  | insuredPerson | corporation
  deriving DecidableEq

private def insuranceAppealRuleRoutes : List InsuranceAppealRoute :=
  [.directFromMedicalBoard, .secondFromMedicalAppealTribunal]
private def insuranceAppealFormRoutes : List InsuranceAppealRoute :=
  [.secondFromMedicalAppealTribunal]
private def insuranceAppealRuleAppellants : List InsuranceAppellant :=
  [.insuredPerson, .corporation]
private def insuranceAppealFormAppellants : List InsuranceAppellant :=
  [.insuredPerson]

theorem bihar_insurance_appeal_form_omits_a_route_and_an_appellant_named_by_the_rule :
    insuranceAppealRuleRoutes.contains .directFromMedicalBoard = true ∧
      insuranceAppealFormRoutes.contains .directFromMedicalBoard = false ∧
      insuranceAppealRuleAppellants.contains .corporation = true ∧
      insuranceAppealFormAppellants.contains .corporation = false := by
  decide

private def initialGratuityFindingRuleCited : Nat := 5
private def gratuityFindingRule : Nat := 8
private def originalGratuityNoticeDays : Nat := 30
private def appealModifiedGratuityNoticeDays : Nat := 15
private def printedGratuityNoticeDays : Nat := 30

theorem bihar_gratuity_notice_has_a_stale_trigger_and_a_longer_appeal_payment_period :
    initialGratuityFindingRuleCited ≠ gratuityFindingRule ∧
      originalGratuityNoticeDays = printedGratuityNoticeDays ∧
      ∃ dayAfterReceipt, appealModifiedGratuityNoticeDays < dayAfterReceipt ∧
        dayAfterReceipt ≤ printedGratuityNoticeDays :=
  ⟨by decide, by decide, 20, by decide, by decide⟩

private def biharSocialSecurityRuleCount : Nat := 31
private def socialSecurityCompositionNoticeCaption : Nat := 28
private def socialSecurityCompositionNoticeBody : Nat := 38
private def socialSecurityCompositionNoticeCitedSection : Nat := 56
private def socialSecurityCompositionSection : Nat := 138

theorem bihar_social_security_compounding_notice_cites_the_gratuity_section :
    socialSecurityCompositionNoticeCaption ≤ biharSocialSecurityRuleCount ∧
      biharSocialSecurityRuleCount < socialSecurityCompositionNoticeBody ∧
      socialSecurityCompositionNoticeCitedSection ≠ socialSecurityCompositionSection := by
  decide

-- Calendar offsets from the Union OSH Code's commencement on 21 November 2025.
private def originalFeeWindowEnd : Nat := 60
private def biharSafetyRulesStart : Nat := 222
private def feeExtensionStatedStart : Nat := 222
private def feeExtensionPublication : Nat := 343
private def feeExtensionEnd : Nat := 405

theorem bihar_original_fee_free_window_ends_before_rule_and_extension_publication :
    originalFeeWindowEnd < biharSafetyRulesStart ∧
      originalFeeWindowEnd < feeExtensionStatedStart ∧
      feeExtensionStatedStart < feeExtensionPublication ∧
      feeExtensionPublication ≤ feeExtensionEnd := by
  decide

private def sixCalendarMonthsAfterSafetyCodeStart : Nat := 181
private def rulesBasedExistingRegistrationUpdateDays : Nat := 60

theorem bihar_existing_registrants_receive_two_different_update_deadlines :
    sixCalendarMonthsAfterSafetyCodeStart < biharSafetyRulesStart ∧
      biharSafetyRulesStart < biharSafetyRulesStart + rulesBasedExistingRegistrationUpdateDays ∧
      biharSafetyRulesStart + rulesBasedExistingRegistrationUpdateDays < feeExtensionPublication := by
  decide

private def stateRegistrationCertificateForm : Nat := 2
private def unionRegistrationCertificateForm : Nat := 3
private def unionRegistrationCancellationForm : Nat := 2
private def stateRegistrationFormConditionRule : Nat := 4
private def stateRuleAssigningRegistrationCertificate : Nat := 3

theorem bihar_registration_certificate_number_is_the_union_cancellation_form :
    stateRegistrationCertificateForm = unionRegistrationCancellationForm ∧
      stateRegistrationCertificateForm ≠ unionRegistrationCertificateForm ∧
      stateRegistrationFormConditionRule ≠ stateRuleAssigningRegistrationCertificate := by
  decide

private def medicalOfficerCitedRegisterClauses : List Char := ['e', 'l']
private def medicalOfficerCitedSections : List Nat := [35, 36, 37, 40]
private def currentNationalRegisterClause : Char := 'm'
private def currentStateRegisterClause : Char := 'v'
private def currentMedicalRegistersSection : Nat := 31

theorem bihar_medical_officer_rule_misses_the_current_register_addresses :
    medicalOfficerCitedRegisterClauses.contains currentNationalRegisterClause = false ∧
      medicalOfficerCitedRegisterClauses.contains currentStateRegisterClause = false ∧
      medicalOfficerCitedSections.contains currentMedicalRegistersSection = false ∧
      (20200925 : Date) < (20260701 : Date) := by
  decide

private def beediLicenceGrantRule : Nat × Nat := (60, 3)
private def beediLicenceRenewalFormReference : Nat × Nat := (63, 5)
private def beediLicenceRenewalFeeRule : Nat × Nat := (60, 5)
private def beediRuleSixtyThreeSubrules : List Nat := []

theorem bihar_beedi_licence_form_uses_a_missing_renewal_subrule :
    beediLicenceGrantRule.1 = beediLicenceRenewalFeeRule.1 ∧
      beediLicenceRenewalFormReference.1 = 63 ∧
      beediRuleSixtyThreeSubrules.contains beediLicenceRenewalFormReference.2 = false := by
  decide

private def beediLicenceExemptionCeiling : Nat := 10
private def beediFirstFeeBandFloor : Nat := 10
private def beediFirstFeeBandCeiling : Nat := 50

theorem bihar_beedi_licence_table_overlaps_at_ten_employees :
    ∃ employees, employees ≤ beediLicenceExemptionCeiling ∧
      beediFirstFeeBandFloor ≤ employees ∧ employees ≤ beediFirstFeeBandCeiling :=
  ⟨10, by decide, by decide, by decide⟩

#print axioms bihar_skill_classification_notice_names_the_overtime_rule
#print axioms bihar_wage_notices_cite_the_category_column_for_the_rates
#print axioms bihar_general_agricultural_wage_has_different_hindi_and_english_units
#print axioms bihar_wage_schedule_english_heading_predates_code_commencement
#print axioms bihar_wage_appeal_form_points_to_the_original_claim_rule
#print axioms bihar_tribunal_filing_rule_starts_its_clock_before_report_receipt
#print axioms bihar_lockout_notice_cross_reference_leads_to_union_recognition
#print axioms bihar_industrial_complaint_form_uses_a_code_section_as_a_rule_number
#print axioms bihar_insurance_appeal_form_omits_a_route_and_an_appellant_named_by_the_rule
#print axioms bihar_gratuity_notice_has_a_stale_trigger_and_a_longer_appeal_payment_period
#print axioms bihar_social_security_compounding_notice_cites_the_gratuity_section
#print axioms bihar_original_fee_free_window_ends_before_rule_and_extension_publication
#print axioms bihar_existing_registrants_receive_two_different_update_deadlines
#print axioms bihar_registration_certificate_number_is_the_union_cancellation_form
#print axioms bihar_medical_officer_rule_misses_the_current_register_addresses
#print axioms bihar_beedi_licence_form_uses_a_missing_renewal_subrule
#print axioms bihar_beedi_licence_table_overlaps_at_ten_employees

end Legal.IndiaBiharLabourRules
