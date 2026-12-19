import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaMedicalProductsRegulation

private inductive AyushOffence where
  | otherContravention
  | failureToDisclose
  deriving DecidableEq

private def offencesInAyushSubsectionTwo : List AyushOffence :=
  [.otherContravention, .failureToDisclose]

private def earlierAyushOffence : AyushOffence := .otherContravention
private def laterAyushOffence : AyushOffence := .failureToDisclose

theorem the_ayush_repeat_subsection_reading_can_reach_a_different_clause :
    offencesInAyushSubsectionTwo.contains earlierAyushOffence = true ∧
    offencesInAyushSubsectionTwo.contains laterAyushOffence = true ∧
    laterAyushOffence ≠ earlierAyushOffence := by
  decide

-- Dates use YYYYMMDD.
private def analystReportPenaltyCommencement : Nat := 20241231
private def newAdjudicationSectionCommencement : Nat := 20270630
private def formerAnalystReportSectionOmission : Nat := 20270630

theorem the_analyst_report_penalty_precedes_the_new_adjudication_section :
    analystReportPenaltyCommencement ≤ 20261209 ∧
    20261209 < newAdjudicationSectionCommencement ∧
    newAdjudicationSectionCommencement = formerAnalystReportSectionOmission := by
  decide

private def cosmeticsPenaltyFromConfiscation (confiscatedValue : Nat) : Nat :=
  max 100000 (3 * confiscatedValue)

private def exampleCosmeticStockValue : Nat := 50000
private def exampleValueWithoutConfiscation : Nat := 0

theorem the_new_cosmetics_multiplier_can_depend_on_a_separate_confiscation :
    cosmeticsPenaltyFromConfiscation exampleValueWithoutConfiscation = 100000 ∧
    cosmeticsPenaltyFromConfiscation exampleCosmeticStockValue = 150000 := by
  decide

private inductive EnforcementResult where
  | conviction
  | administrativePenalty
  deriving DecidableEq

private def outcomesNamedInPublicationClause : List EnforcementResult := [.conviction]

theorem a_cosmetics_penalty_order_is_outside_the_express_sentence_publication_trigger :
    outcomesNamedInPublicationClause.contains .administrativePenalty = false ∧
    outcomesNamedInPublicationClause.contains .conviction = true := by
  exact ⟨rfl, rfl⟩

private def newAdjudicationAppealDays : Nat := 30
private def exampleRecoveryDemandDay : Nat := 10
private def exampleAppealFilingDay : Nat := 19
private def recoverySubsectionExpresslyPausesForAppeal : Bool := false

theorem a_recovery_demand_can_precede_a_timely_adjudication_appeal :
    exampleRecoveryDemandDay < exampleAppealFilingDay ∧
    exampleAppealFilingDay ≤ newAdjudicationAppealDays ∧
    recoverySubsectionExpresslyPausesForAppeal = false := by
  decide

private def retainedBailProcedureSection : Nat := 439
private def currentBailProcedureSection : Nat := 483

theorem the_special_court_bail_cross_reference_retains_the_earlier_section_number :
    retainedBailProcedureSection ≠ currentBailProcedureSection := by
  decide

private def fineCeilingForSectionTwentyEight : Option Nat := none
private def afterTransitionCompoundingIncludesSectionTwentyEight : Bool := true

theorem the_future_compounding_list_retains_a_provision_with_no_numeric_fine_ceiling :
    afterTransitionCompoundingIncludesSectionTwentyEight = true ∧
    fineCeilingForSectionTwentyEight = none := by
  exact ⟨rfl, rfl⟩

private def ruleConferringImmunity : Nat := 6
private def immunityGrantRuleNamedInWithdrawalParagraph : Nat := 7

theorem the_withdrawal_paragraph_points_to_withdrawal_instead_of_the_grant_rule :
    immunityGrantRuleNamedInWithdrawalParagraph ≠ ruleConferringImmunity := by
  decide

private def statutoryRulePaymentDays : Nat := 30
private def examplePaymentDaySpecifiedInOrder : Nat := 20

theorem the_compounding_order_clock_can_expire_within_the_rules_payment_period :
    examplePaymentDaySpecifiedInOrder < 25 ∧ 25 ≤ statutoryRulePaymentDays := by
  decide

private def compoundingApplicationReceiptDay : Nat := 0
private def compoundingReportRequestReceiptDay : Nat := 7
private def exampleMonthDays : Nat := 31

theorem the_report_deadline_can_move_when_the_request_follows_the_application :
    compoundingApplicationReceiptDay + exampleMonthDays <
      compoundingReportRequestReceiptDay + exampleMonthDays := by
  decide

private inductive CompoundingAuthority where
  | central
  | state
  deriving DecidableEq

private def authorityUnderCircularParagraphThree : CompoundingAuthority := .central
private def authorityUnderCircularParagraphFour : CompoundingAuthority := .state

theorem the_compounding_circular_can_assign_a_state_sample_in_a_central_case_two_ways :
    authorityUnderCircularParagraphThree ≠ authorityUnderCircularParagraphFour := by
  decide

private def newlyAddedDebarmentRules : List String :=
  ["29B", "66B", "84F", "93A", "122DBA", "122Q", "150L"]
private def debarmentRulesWithAppealParagraph : List String :=
  ["29B", "66B", "84F", "93A", "122Q", "150L"]

theorem one_new_debarment_rule_lacks_the_appeal_paragraph_printed_in_the_others :
    newlyAddedDebarmentRules.filter (fun rule => !debarmentRulesWithAppealParagraph.contains rule) =
      ["122DBA"] := by
  rfl

private inductive DebarmentRole where
  | applicant
  | representativeActingForApplicant
  deriving DecidableEq

private def rolesNamedByDebarmentPower : List DebarmentRole :=
  [.applicant, .representativeActingForApplicant]
private def rolesExpresslyNamedInDebarmentAppeal : List DebarmentRole := [.applicant]

theorem the_debarment_power_names_a_representative_the_appeal_paragraph_does_not_name :
    rolesNamedByDebarmentPower.contains .representativeActingForApplicant = true ∧
    rolesExpresslyNamedInDebarmentAppeal.contains .representativeActingForApplicant = false := by
  exact ⟨rfl, rfl⟩

private def drugFormsInPublishedDescription : List String := ["20B", "20BB", "20G", "21B", "21BB"]
private def drugFormsInFinalCompetentPersonClauses : List String := ["20B", "20G", "21B"]

theorem the_catalogue_names_two_more_forms_than_the_final_competent_person_clauses :
    drugFormsInPublishedDescription.filter
      (fun form => !drugFormsInFinalCompetentPersonClauses.contains form) = ["20BB", "21BB"] := by
  rfl

private def deviceRulesAmendedBySecondInstrument : List Nat := [3, 19, 44, 69]
private def operativeDeviceLoanLicenceRules : List Nat := [20, 21, 25]

theorem the_device_amendment_leaves_the_loan_licence_rules_outside_its_operative_list :
    (operativeDeviceLoanLicenceRules.map deviceRulesAmendedBySecondInstrument.contains) =
      [false, false, false] := by
  rfl

private def labelDeferralExpresslyNamesClauseP : Bool := true
private def clauseContainingUpdatedCrossReferenceNamesSmallDevices : Bool := true

theorem the_label_deferral_names_the_new_general_clause_and_sits_with_the_small_device_cross_reference :
    (labelDeferralExpresslyNamesClauseP &&
      clauseContainingUpdatedCrossReferenceNamesSmallDevices) = true := by
  rfl

-- This is a hypothetical comparison of the first fee increase under two possible cycles.
private def exampleFirstCalendarFeeIncrease : Nat := 20270101
private def exampleFirstAnniversaryFeeIncrease : Nat := 20270819

theorem annual_fee_cycles_can_give_different_first_increase_dates :
    exampleFirstCalendarFeeIncrease ≤ 20270301 ∧
    20270301 < exampleFirstAnniversaryFeeIncrease := by
  decide

private def euAlreadyNamedInImportLicenceRule : Bool := true
private def euNamedInFormerNoPredicatePermissionRule : Bool := false
private def euNamedInAmendedNoPredicatePermissionRule : Bool := true

theorem the_eu_insertion_changes_the_permission_list_a_separate_import_list_already_includes :
    euAlreadyNamedInImportLicenceRule = true ∧
    euNamedInFormerNoPredicatePermissionRule = false ∧
    euNamedInAmendedNoPredicatePermissionRule = true := by
  exact ⟨rfl, rfl, rfl⟩

private def longestDevicePermissionPeriod : Nat := 120 + 30
private def clockStartForExampleInformationNotice : Nat := 110
private def deviceInformationResponseDays : Nat := 90

theorem the_device_information_reply_can_be_timely_after_the_longest_permission_clock :
    longestDevicePermissionPeriod < 170 ∧
    170 ≤ clockStartForExampleInformationNotice + deviceInformationResponseDays := by
  decide

private def deviceAppealFilingPeriodNamedInRuleSixtyThree : Option Nat := none
private def deviceAppealDisposalPeriodNamedInRuleSixtyThree : Option Nat := some 60

theorem the_no_predicate_appeal_rule_supplies_a_disposal_period_only :
    deviceAppealFilingPeriodNamedInRuleSixtyThree = none ∧
    deviceAppealDisposalPeriodNamedInRuleSixtyThree = some 60 := by
  exact ⟨rfl, rfl⟩

private inductive TestingLab where
  | establishedByGovernment
  | designatedNonGovernmentLab
  deriving DecidableEq

private def labsDescribedByNewHeading : List TestingLab := [.establishedByGovernment]
private def labsReachableUnderRetainedDeviceRule : List TestingLab :=
  [.establishedByGovernment, .designatedNonGovernmentLab]

theorem the_device_testing_lab_heading_can_be_narrower_than_the_retained_designation_power :
    labsDescribedByNewHeading.contains .designatedNonGovernmentLab = false ∧
    labsReachableUnderRetainedDeviceRule.contains .designatedNonGovernmentLab = true := by
  exact ⟨rfl, rfl⟩

private def domesticCosmeticsAppealPeriod : Nat := 90
private def exampleCosmeticsOrderDay : Nat := 0
private def exampleCosmeticsReceiptDay : Nat := 20
private def exampleCosmeticsAppealDay : Nat := 100

theorem a_cosmetics_appeal_can_be_late_from_order_and_timely_from_receipt :
    exampleCosmeticsOrderDay + domesticCosmeticsAppealPeriod < exampleCosmeticsAppealDay ∧
    exampleCosmeticsAppealDay ≤ exampleCosmeticsReceiptDay + domesticCosmeticsAppealPeriod := by
  decide

private def cosmeticsCredentialsWithExpressCancellationAppeal : List String := ["COS-2", "COS-8", "COS-9"]

theorem the_derivative_import_number_is_absent_from_the_express_cancellation_appeals :
    cosmeticsCredentialsWithExpressCancellationAppeal.contains "COS-2" = true ∧
    cosmeticsCredentialsWithExpressCancellationAppeal.contains "COS-4A" = false := by
  exact ⟨rfl, rfl⟩

private def exampleDerivativeRegistrationPrintedUntil : Nat := 20280531
private def exampleUnderlyingCosmeticsCancellation : Nat := 20261201

theorem a_derivative_cosmetics_number_can_show_remaining_time_after_its_source_is_cancelled :
    exampleUnderlyingCosmeticsCancellation ≤ 20261209 ∧
    20261209 < exampleDerivativeRegistrationPrintedUntil := by
  decide

private def cosmeticsImportRuleDescribesPerpetuity : Bool := true
private def cosmeticsImportFormHasFixedEndDate : Bool := true

theorem the_perpetual_cosmetics_import_rule_coexists_with_a_fixed_end_field :
    (cosmeticsImportRuleDescribesPerpetuity && cosmeticsImportFormHasFixedEndDate) = true := by
  rfl

private def formContinuityAfterCosmeticsConstitutionChange : Nat := 180
private def exampleDecisionOnFreshCosmeticsApplication : Nat := 210

theorem pending_cosmetics_registration_can_outlast_the_forms_constitution_change_limit :
    formContinuityAfterCosmeticsConstitutionChange < 195 ∧
    195 < exampleDecisionOnFreshCosmeticsApplication := by
  decide

private def cosmeticsChangeNoticeDaysInRule : Nat := 15
private def cosmeticsChangeNoticeDaysInCertificate : Nat := 30

theorem a_cosmetics_change_notice_can_fit_the_certificate_period_after_the_rule_period :
    cosmeticsChangeNoticeDaysInRule < 20 ∧ 20 ≤ cosmeticsChangeNoticeDaysInCertificate := by
  decide

end Legal.IndiaMedicalProductsRegulation
