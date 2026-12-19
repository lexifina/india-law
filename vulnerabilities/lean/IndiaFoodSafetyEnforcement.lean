import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaFoodSafetyEnforcement

private def falseComplaintSection : Nat := 39
private def sectionsExpresslyListedForInquiry : List Nat :=
  [50, 51, 52, 53, 54, 55, 56, 57, 58, 61, 63, 64, 65, 66, 67]

theorem the_new_false_complaint_penalty_is_outside_the_express_inquiry_list :
    sectionsExpresslyListedForInquiry.contains falseComplaintSection = false := by
  rfl

private inductive Sanction where
  | imprisonment
  | fine
  | penalty
  deriving DecidableEq

private def outcomesNamedForRouting : List Sanction := [.imprisonment, .fine]
private def presentSectionSixtyThreeOutcome : Sanction := .penalty

theorem the_fine_only_routing_words_do_not_name_the_new_licensing_penalty :
    outcomesNamedForRouting.contains presentSectionSixtyThreeOutcome = false ∧
    sectionsExpresslyListedForInquiry.contains 63 = true := by
  exact ⟨rfl, rfl⟩

private def noticeRuleCallsForAnalystReport : Bool := true
private def licenceOnlyCaseHasAnalystReport : Bool := false

theorem a_licence_case_can_lack_the_analyst_report_named_in_the_notice_rule :
    noticeRuleCallsForAnalystReport = true ∧ licenceOnlyCaseHasAnalystReport = false := by
  exact ⟨rfl, rfl⟩

private def localLanguageIsPermittedForAppeal : Bool := true
private def documentsInLocalLanguageRequireEnglishCopy : Bool := true

theorem a_local_language_appeal_can_still_require_an_english_copy :
    (localLanguageIsPermittedForAppeal && documentsInLocalLanguageRequireEnglishCopy) = true := by
  rfl

private inductive SealExaminer where
  | analyst
  | officerAuthorisedByAnalyst
  deriving DecidableEq

private def sealExaminersNamedInAct : List SealExaminer := [.analyst]
private def sealExaminersNamedInRule : List SealExaminer := [.analyst, .officerAuthorisedByAnalyst]

theorem the_seal_check_rule_names_an_examiner_absent_from_the_statutory_clause :
    sealExaminersNamedInRule.contains .officerAuthorisedByAnalyst = true ∧
    sealExaminersNamedInAct.contains .officerAuthorisedByAnalyst = false := by
  exact ⟨rfl, rfl⟩

private def actRequiresOfficerCopy (_conforming : Bool) : Bool := true
private def purchaserRuleExpresslyRequiresOfficerCopy (conforming : Bool) : Bool := !conforming

theorem a_conforming_purchaser_report_still_calls_for_an_officer_copy_in_the_act :
    actRequiresOfficerCopy true = true ∧ purchaserRuleExpresslyRequiresOfficerCopy true = false := by
  exact ⟨rfl, rfl⟩

private inductive InterestedParty where
  | businessOperator
  | purchaser
  deriving DecidableEq

private def partiesExpresslyNamedInAnalysisAppealRule : List InterestedParty := [.businessOperator]

theorem the_analysis_appeal_rule_names_the_operator_without_naming_the_purchaser :
    partiesExpresslyNamedInAnalysisAppealRule.contains .businessOperator = true ∧
    partiesExpresslyNamedInAnalysisAppealRule.contains .purchaser = false := by
  exact ⟨rfl, rfl⟩

private inductive SampleSender where
  | safetyOfficer
  | purchaser
  deriving DecidableEq

private def sendersNamedInReplacementDispatchRule : List SampleSender := [.safetyOfficer]
private def purchaserLeavesReserveWithDesignatedOfficer : Bool := true

theorem the_purchasers_reserve_exists_outside_the_express_replacement_dispatch_rule :
    purchaserLeavesReserveWithDesignatedOfficer = true ∧
    sendersNamedInReplacementDispatchRule.contains .purchaser = false := by
  exact ⟨rfl, rfl⟩

private def analysisReportDay : Nat := 14
private def promptDeliveryAppealDeadline : Nat := analysisReportDay + 30
private def laterOperatorReceiptDay : Nat := 28

theorem different_operator_receipt_dates_can_move_the_same_reports_appeal_deadline :
    promptDeliveryAppealDeadline < laterOperatorReceiptDay + 30 := by
  decide

private inductive ReferralTrigger where
  | varianceBetweenTwoReports
  | appealToDesignatedOfficer
  deriving DecidableEq

private def routesWithExpressThirtyDayReferralClock : List ReferralTrigger :=
  [.appealToDesignatedOfficer]

theorem the_thirty_day_referral_clock_names_the_appeal_route_only :
    routesWithExpressThirtyDayReferralClock.contains .varianceBetweenTwoReports = false ∧
    routesWithExpressThirtyDayReferralClock.contains .appealToDesignatedOfficer = true := by
  exact ⟨rfl, rfl⟩

private def calendarDayReferralLimit : Nat := 14
private def workingDayReferralLimit : Nat := 14
private def nonWorkingDaysInExampleFortnight : Nat := 4

theorem the_working_day_order_can_allow_a_report_after_the_calendar_day_limit :
    calendarDayReferralLimit - nonWorkingDaysInExampleFortnight < workingDayReferralLimit := by
  decide

private def legacyLaboratoryReportForms : List String := ["A", "B"]
private def reportFormsNamedInRules : List String := ["XI", "VII A"]

theorem the_legacy_regulations_and_sampling_rules_name_different_report_forms :
    legacyLaboratoryReportForms ≠ reportFormsNamedInRules := by
  decide

-- Dates use YYYYMMDD.
private def laboratoryAmendmentCommencement : Nat := 20270401
private def octoberCompendiumDate : Nat := 20261026
private def legacyFormBodiesInOctoberCompendium : List String := []

theorem the_october_compendium_omits_form_bodies_before_the_omission_commences :
    octoberCompendiumDate < laboratoryAmendmentCommencement ∧
    legacyLaboratoryReportForms.contains "A" = true ∧
    legacyFormBodiesInOctoberCompendium.contains "A" = false := by
  decide

private def validAnnexEntry : String × String := ("42/S/FSSAI/2016", "TC-9951")
private def expiredAnnexEntry : String × String := ("42/S/FSSAI/2016", "TC-14591")

theorem one_fssai_registration_maps_to_two_accreditation_certificates :
    validAnnexEntry.1 = expiredAnnexEntry.1 ∧ validAnnexEntry.2 ≠ expiredAnnexEntry.2 := by
  decide

private def registerCoverDate : Nat := 20261201
private def registerAnnexDate : Nat := 20261204

theorem a_validity_change_can_fall_between_the_registers_two_reference_dates :
    registerCoverDate < 20261203 ∧ 20261203 < registerAnnexDate := by
  decide

private def statutoryImportReportDays : Nat := 5
private def noticeOfImportDelayDay : Nat := 5
private def exampleDelayedImportReportDay : Nat := 7

theorem reporting_import_delay_can_leave_the_statutory_report_period_unmet :
    noticeOfImportDelayDay ≤ statutoryImportReportDays ∧
    statutoryImportReportDays < exampleDelayedImportReportDay := by
  decide

private def recognisedFallbackPermitted (manualHasMethod recognisedMethod : Bool) : Bool :=
  !manualHasMethod && recognisedMethod
private def permissionRequiredForNewMethod (newToLaboratory : Bool) : Bool := newToLaboratory

theorem a_recognised_fallback_can_also_fit_the_import_rules_prior_permission_language :
    (recognisedFallbackPermitted false true && permissionRequiredForNewMethod true) = true := by
  rfl

private def earlyUnsafeReferralExpresslyAvailable (sampleFoundUnsafe : Bool) : Bool :=
  sampleFoundUnsafe
private def appealReferralRequired (appealFiled : Bool) : Bool := appealFiled

theorem the_import_appeal_referral_can_apply_outside_the_earlier_unsafe_route :
    earlyUnsafeReferralExpresslyAvailable false = false ∧ appealReferralRequired true = true := by
  exact ⟨rfl, rfl⟩

private def importLabAppealDays : Nat := 15
private def importOrderReviewWorkingDays : Nat := 15
private def exampleCalendarDaysSinceReceipt : Nat := 17
private def exampleWorkingDaysSinceReceipt : Nat := 13

theorem a_filing_can_be_late_for_lab_appeal_and_timely_for_review :
    importLabAppealDays < exampleCalendarDaysSinceReceipt ∧
    exampleWorkingDaysSinceReceipt ≤ importOrderReviewWorkingDays := by
  decide

private def importSampleRetentionDays : Nat := 30
private def firstReviewDenialDay : Nat := 36
private def secondImportAppealDays : Nat := 15
private def exampleDayBeforeSecondAppeal : Nat := 39

theorem a_first_review_can_end_while_time_remains_for_a_second_import_appeal :
    importSampleRetentionDays < firstReviewDenialDay ∧
    firstReviewDenialDay < exampleDayBeforeSecondAppeal ∧
    exampleDayBeforeSecondAppeal < firstReviewDenialDay + secondImportAppealDays := by
  decide

private def reviewDisposalWorkingDays : Nat := 10
private def importerFilingWorkingDay : Nat := 0
private def officerReplyWorkingDay : Nat := 8

theorem waiting_for_an_officer_reply_can_move_the_ten_day_review_deadline :
    importerFilingWorkingDay + reviewDisposalWorkingDays <
      officerReplyWorkingDay + reviewDisposalWorkingDays := by
  decide

private inductive SubjectOfProvision where
  | prohibitionPower
  | compositionOfMilkProducts
  deriving DecidableEq

private def subjectAscribedToSalesRuleByGujarat : SubjectOfProvision := .prohibitionPower
private def actualSubjectOfSalesRule : SubjectOfProvision := .compositionOfMilkProducts

theorem the_gujarat_recital_ascribes_the_commissioners_power_to_a_product_clause :
    subjectAscribedToSalesRuleByGujarat ≠ actualSubjectOfSalesRule := by
  decide

private def partCitedForReceivingTemperature : Nat := 3
private def partContainingGeneralReceivingTemperature : Nat := 2

theorem the_gujarat_recital_names_a_different_schedule_part_from_the_general_receiving_rule :
    partCitedForReceivingTemperature ≠ partContainingGeneralReceivingTemperature := by
  decide

private def exampleNationalStandardsNotification : Nat := 20270115
private def exampleNationalStandardsCommencement : Nat := 20270401
private def gujaratOrderOrdinaryAnniversary : Nat := 20270805

theorem a_notification_triggered_state_sunset_can_precede_new_national_duties :
    exampleNationalStandardsNotification < exampleNationalStandardsCommencement ∧
    exampleNationalStandardsCommencement < gujaratOrderOrdinaryAnniversary := by
  decide

private def haryanaPaneerSubjectApplies (marketedAsPaneer : Bool) : Bool := marketedAsPaneer
private def haryanaOperativeClauseApplies (isAnalogue : Bool) : Bool := isAnalogue

theorem the_haryana_operative_clause_covers_an_analogue_under_another_name :
    haryanaPaneerSubjectApplies false = false ∧ haryanaOperativeClauseApplies true = true := by
  exact ⟨rfl, rfl⟩

private def haryanaOrderDate : Nat := 20260817
private def haryanaGazetteIssueDate : Nat := 20260821

theorem the_haryana_order_dates_can_start_different_one_year_intervals :
    haryanaOrderDate ≤ 20260819 ∧ 20260819 < haryanaGazetteIssueDate := by
  decide

private def nationalDraftExplanatoryWordingAddressesExistingLabels : Bool := true
private def draftInsertionProvidesLegacyLabellingTransition : Bool := false

theorem the_dairy_proposal_describes_legacy_labels_without_an_express_operative_transition :
    nationalDraftExplanatoryWordingAddressesExistingLabels = true ∧
    draftInsertionProvidesLegacyLabellingTransition = false := by
  exact ⟨rfl, rfl⟩

end Legal.IndiaFoodSafetyEnforcement
