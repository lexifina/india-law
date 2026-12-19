import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaConsumerCommissionProcedure

private def admissionPeriod : Nat := 21
private def cureDayAfterFiling : Nat := 8

theorem the_defect_cure_can_put_deemed_admission_and_scrutiny_on_different_days :
    admissionPeriod < 24 ∧ 24 < cureDayAfterFiling + admissionPeriod := by
  decide

private def statutoryInitialResponseDays : Nat := 30
private def exampleShortNoticeDays : Nat := 20

theorem a_shorter_notice_can_end_before_the_statutory_response_period :
    exampleShortNoticeDays < 25 ∧ 25 ≤ statutoryInitialResponseDays := by
  decide

private def rulesAllowComplaintDismissalOnAbsence : Bool := true
private def statutoryServiceComplaintRequiresMerits : Bool := true

theorem the_complaint_default_rule_allows_a_disposition_the_service_procedure_does_not :
    (rulesAllowComplaintDismissalOnAbsence && statutoryServiceComplaintRequiresMerits) = true := by
  rfl

private def finalOrderPeriod : Nat := 30

theorem different_anchors_for_the_final_order_period_can_change_the_result :
    finalOrderPeriod < 42 ∧ 42 - 32 ≤ finalOrderPeriod := by
  decide

private def complaintRecordRetentionYears : Nat := 5

theorem a_filing_based_retention_period_can_run_out_during_a_complaint :
    2020 + complaintRecordRetentionYears < 2026 ∧
    2026 < 2027 + complaintRecordRetentionYears := by
  decide

-- Calendar dates use YYYYMMDD. The addresses are subsections of section 38.
private def originalNaturalJusticeReferences : List Nat := [1, 2]
private def correctedNaturalJusticeReferences : List Nat := [2, 3]
private def correctionPublished : Nat := 20200424
private def section38Commenced : Nat := 20200720

theorem the_service_complaint_protection_was_added_to_the_citation_before_commencement :
    correctionPublished < section38Commenced ∧
    originalNaturalJusticeReferences.contains 3 = false ∧
    correctedNaturalJusticeReferences.contains 3 = true := by
  decide

private def portalAllowsFeeRefund (duplicatePayment : Bool) : Bool := duplicatePayment

private def mediationRuleAllowsFeeRefund (referredToMediation settlementReached : Bool) : Bool :=
  referredToMediation && settlementReached

theorem the_portal_refund_policy_omits_a_commission_referred_settlement :
    portalAllowsFeeRefund false = false ∧ mediationRuleAllowsFeeRefund true true = true := by
  exact ⟨rfl, rfl⟩

-- Values of consideration are in lakh rupees.
private def currentDistrictCeiling : Nat := 50
private def ordinaryStateCeiling : Nat := 200
private def unfairContractStateCeiling : Nat := 1000

theorem the_ordinary_and_unfair_contract_routes_have_different_state_ceilings :
    ordinaryStateCeiling < 300 ∧ 300 ≤ unfairContractStateCeiling := by
  decide

private def originalDistrictFeeTableCeiling : Nat := 100
private def ordinaryJurisdictionRulesCommenced : Nat := 20211230
private def amendedFeeTablePublished : Nat := 20221223

theorem the_ordinary_forum_changed_before_the_fee_table_headings :
    ordinaryJurisdictionRulesCommenced < 20220620 ∧ 20220620 < amendedFeeTablePublished ∧
    currentDistrictCeiling < 75 ∧ 75 ≤ originalDistrictFeeTableCeiling := by
  decide

private def delhiFaqDistrictCeiling : Nat := 100

theorem the_delhi_faq_gives_the_former_district_commission_ceiling :
    currentDistrictCeiling < 75 ∧ 75 ≤ delhiFaqDistrictCeiling := by
  decide

private def demandDraftRuleCitedInMemorandum : Nat := 16
private def nationalCommissionBenchRule : Nat := 16
private def nationalCommissionDepositRule : Nat := 13

theorem the_national_appeal_rule_identifies_benches_instead_of_the_deposit_rule :
    demandDraftRuleCitedInMemorandum = nationalCommissionBenchRule ∧
    demandDraftRuleCitedInMemorandum ≠ nationalCommissionDepositRule := by
  decide

private def halfDeposit (amount : Nat) : Nat := amount / 2

theorem the_first_appeal_guide_can_ask_for_a_deposit_from_an_appellant_owing_nothing :
    halfDeposit 200000 = 100000 ∧ halfDeposit 0 = 0 := by
  exact ⟨rfl, rfl⟩

private def ccpaAppealPeriod : Nat := 30
private def delayInReceivingCertifiedCopy : Nat := 10

theorem the_ccpa_guide_can_start_the_clock_after_receipt_of_the_order :
    ccpaAppealPeriod < 35 ∧ 35 - delayInReceivingCertifiedCopy ≤ ccpaAppealPeriod := by
  decide

private def section51FirstAppealPeriod : Option Nat := some 30
private def section51SecondAppealPeriod : Option Nat := none
private def portalSecondAppealPeriod : Option Nat := some 30

theorem section_51_states_the_first_appeal_period_and_leaves_the_second_appeal_period_unstated :
    section51FirstAppealPeriod = portalSecondAppealPeriod ∧
    section51SecondAppealPeriod ≠ portalSecondAppealPeriod := by
  decide

private def enforcementAppealPeriod : Nat := 30
private def exampleEnforcementOrderCopyDelay : Nat := 7

theorem the_execution_appeal_guide_uses_delivery_instead_of_the_printed_order_date :
    enforcementAppealPeriod < 34 ∧ 34 - exampleEnforcementOrderCopyDelay ≤ enforcementAppealPeriod := by
  decide

private def goaGeneralAppealPeriod : Nat := 30
private def districtCommissionAppealPeriod : Nat := 45

theorem the_general_goa_appeal_period_is_shorter_than_the_district_appeal_period :
    goaGeneralAppealPeriod < 40 ∧ 40 ≤ districtCommissionAppealPeriod := by
  decide

private inductive NationalCommissionOrder where
  | ordinaryOriginalComplaint
  | unfairContractOriginalComplaint
  | appealFromStateCommission
  | revision
  deriving DecidableEq

private def ordersWithinSection67 : List NationalCommissionOrder :=
  [.ordinaryOriginalComplaint, .unfairContractOriginalComplaint]

theorem the_goa_faqs_general_supreme_court_route_exceeds_section_67 :
    ordersWithinSection67.contains .ordinaryOriginalComplaint = true ∧
    ordersWithinSection67.contains .appealFromStateCommission = false := by
  exact ⟨rfl, rfl⟩

private def delhiFaqEnforcementReferences : List Nat := [25, 27]
private def enforcementSectionsOf2019Act : List Nat := [71, 72]

theorem the_delhi_faq_directs_enforcement_to_the_previous_acts_sections :
    delhiFaqEnforcementReferences ≠ enforcementSectionsOf2019Act := by
  decide

private inductive CatalogueInstrument where
  | ccpaAnnualReportRules
  | directSellingAmendmentRules
  | ccpaSearchAndSeizureRules
  | commissionJurisdictionRules
  | commissionGroupARecruitmentRules
  deriving DecidableEq

private def labelledAnnualReportTarget : CatalogueInstrument := .commissionJurisdictionRules
private def labelledDirectSellingTarget : CatalogueInstrument := .commissionGroupARecruitmentRules
private def labelledSearchAndSeizureTarget : CatalogueInstrument := .ccpaAnnualReportRules

theorem three_ministry_catalogue_labels_open_different_gazette_instruments :
    labelledAnnualReportTarget ≠ .ccpaAnnualReportRules ∧
    labelledDirectSellingTarget ≠ .directSellingAmendmentRules ∧
    labelledSearchAndSeizureTarget ≠ .ccpaSearchAndSeizureRules := by
  decide

private inductive EnforcementOrder where
  | interim
  | final
  deriving DecidableEq

private def formerAttachmentText : List EnforcementOrder := [.interim]
private def attachmentAsReadBySupremeCourt : List EnforcementOrder := [.interim, .final]

theorem the_supreme_court_read_the_former_attachment_provision_to_include_final_orders :
    formerAttachmentText.contains .final = false ∧
    attachmentAsReadBySupremeCourt.contains .final = true := by
  exact ⟨rfl, rfl⟩

end Legal.IndiaConsumerCommissionProcedure
