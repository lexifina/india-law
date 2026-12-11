import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaBisConformityOrders

private def blanketApplianceHeadingApplies (withinUseAndVoltage : Bool) : Bool :=
  withinUseAndVoltage

private def listedApplianceClauseApplies (withinUseAndVoltage listed : Bool) : Bool :=
  withinUseAndVoltage && listed

theorem the_appliance_table_heading_can_reach_beyond_the_numbered_list :
    blanketApplianceHeadingApplies true = true ∧
    listedApplianceClauseApplies true false = false := by
  exact ⟨rfl, rfl⟩

private def decemberOrderListsYogurtMakers : Bool := true
private def schemeOneRegisterListsYogurtMakers : Bool := false

theorem the_scheme_one_register_lacks_an_item_in_the_december_order :
    decemberOrderListsYogurtMakers ≠ schemeOneRegisterListsYogurtMakers := by
  decide

-- Dates are ordered using YYYYMMDD.
private def decemberOrderPublished : Nat := 20261203
private def smallApplianceConformityDate : Nat := 20270101
private def microApplianceConformityDate : Nat := 20270401

theorem the_appliance_marking_and_conformity_dates_can_separate_on_a_literal_reading :
    decemberOrderPublished < 20261215 ∧ 20261215 < smallApplianceConformityDate ∧
    20261215 < microApplianceConformityDate := by
  decide

private inductive ApplianceOrder where
  | aprilOrder
  | decemberSecondOrder
  deriving DecidableEq

private def scheduledApplianceOrder : ApplianceOrder := .aprilOrder
private def supersedingApplianceOrder : ApplianceOrder := .decemberSecondOrder

theorem the_transition_schedule_names_the_displaced_appliance_order :
    scheduledApplianceOrder ≠ supersedingApplianceOrder := by
  decide

-- The rows are rubber footwear, leather footwear, water heating, hinges and appliances.
private def scheduleIssueYears : List Nat := [2020, 2020, 2024, 2023, 2024]
private def namedOrdersIssueYears : List Nat := [2024, 2024, 2025, 2025, 2026]

theorem the_transition_schedule_pairs_five_orders_with_earlier_issue_years :
    List.zipWith (fun printed actual => decide (printed < actual))
      scheduleIssueYears namedOrdersIssueYears = [true, true, true, true, true] := by
  decide

private def calendarAnniversary (year month day monthsLater : Nat) : Nat :=
  let monthIndex := month - 1 + monthsLater
  (year + monthIndex / 12) * 10000 + (monthIndex % 12 + 1) * 100 + day

private def latestTransitionApplicationAnniversary : Nat := calendarAnniversary 2026 6 25 24
private def newlyListedProductHistoryAnniversary : Nat := calendarAnniversary 2026 12 3 36

theorem a_newly_listed_product_cannot_complete_three_years_inside_the_application_window :
    latestTransitionApplicationAnniversary < newlyListedProductHistoryAnniversary := by
  decide

private inductive InitialValidity where
  | fixedFiveYears
  | upToFiveYears

private def permitsFourYearInitialGrant : InitialValidity → Bool
  | .fixedFiveYears => false
  | .upToFiveYears => true

-- The pairs are ordered as Scheme VII and Scheme IX.
private def originalHindiPeriods : List InitialValidity := [.fixedFiveYears, .fixedFiveYears]
private def originalEnglishPeriods : List InitialValidity := [.upToFiveYears, .upToFiveYears]
private def correctedHindiPeriods : List InitialValidity := [.upToFiveYears, .upToFiveYears]

theorem two_initial_validity_rules_disagreed_before_the_bilingual_correction :
    originalHindiPeriods.map permitsFourYearInitialGrant = [false, false] ∧
    originalEnglishPeriods.map permitsFourYearInitialGrant = [true, true] ∧
    correctedHindiPeriods.map permitsFourYearInitialGrant = [true, true] := by
  exact ⟨rfl, rfl, rfl⟩

private inductive CertificationInstrument where
  | licence
  | certificateOfConformity
  deriving DecidableEq

private def schemeNineEnglishException : CertificationInstrument := .licence
private def schemeNineHindiException : CertificationInstrument := .certificateOfConformity
private def regulationEightInstrument : CertificationInstrument := .licence

theorem the_scheme_nine_exception_names_different_instruments_in_each_language :
    schemeNineEnglishException = regulationEightInstrument ∧
    schemeNineHindiException ≠ regulationEightInstrument := by
  decide

private def schemeOneFaqMaximumYears : Nat := 2
private def amendedSchemeOneMaximumYears : Nat := 5

theorem the_scheme_one_faqs_give_the_former_initial_maximum :
    schemeOneFaqMaximumYears < 3 ∧ 3 ≤ amendedSchemeOneMaximumYears := by
  decide

private def generalRuleDirectsReaderToScheme : Bool := true
private def schemeTwoAnnualDueDateTrigger : Option Nat := none
private def schemeTwoRenewalLeadMonths : Nat := 3

theorem the_scheme_two_annual_due_date_reference_does_not_supply_a_trigger :
    generalRuleDirectsReaderToScheme = true ∧
    schemeTwoAnnualDueDateTrigger = none ∧ schemeTwoRenewalLeadMonths = 3 := by
  exact ⟨rfl, rfl, rfl⟩

private inductive StandardsBody where
  | bureau
  | sectionalCommittee
  deriving DecidableEq

private def provisionalManualDecider : StandardsBody := .sectionalCommittee
private def provisionalRulesDecider : StandardsBody := .bureau
private def provisionalRulesRecommender : StandardsBody := .sectionalCommittee

theorem the_provisional_standard_manual_names_the_recommender_as_decider :
    provisionalManualDecider = provisionalRulesRecommender ∧
    provisionalManualDecider ≠ provisionalRulesDecider := by
  decide

private def maxInitialProvisionalYears : Nat := 2
private def maxFirstProvisionalExtensionYears : Nat := 2
private def exampleApprovedFurtherExtensionYears : Nat := 1

theorem the_provisional_standard_rule_adds_a_further_extension_route :
    maxInitialProvisionalYears + maxFirstProvisionalExtensionYears < 5 ∧
    5 ≤ maxInitialProvisionalYears + maxFirstProvisionalExtensionYears +
      exampleApprovedFurtherExtensionYears := by
  decide

private def oldGoldHallmarkFee : Nat := 45
private def newGoldHallmarkFee : Nat := 75
private def minimumGoldConsignmentFee : Nat := 200

theorem the_gold_hallmarking_faq_and_current_schedule_price_a_consignment_differently :
    max minimumGoldConsignmentFee (5 * oldGoldHallmarkFee) = 225 ∧
    max minimumGoldConsignmentFee (5 * newGoldHallmarkFee) = 375 := by
  decide

private inductive ShippingDocument where
  | billOfLanding
  | billOfLading
  deriving DecidableEq

private def importExemptionOperativeDocument : ShippingDocument := .billOfLanding
private def importExemptionDocumentationNote : ShippingDocument := .billOfLading

theorem the_import_exemption_and_document_note_name_different_shipping_documents :
    importExemptionOperativeDocument ≠ importExemptionDocumentationNote := by
  decide

private def flashlightEntryCutoffAfter180Days : Nat := 20260123
private def importExemptionPublished : Nat := 20260213

private def publishedTableEntryCutoffs : List Nat :=
  [20260330, 20260330, flashlightEntryCutoffAfter180Days, 20251228, 20251114, 20250928,
   20250928, 20250902, 20250828, 20250827, 20250810, 20250713,
   20250506, 20250417, 20250330, 20250309, 20250305, 20250305,
   20250305, 20250305, 20250305, 20250128, 20250128, 20241229,
   20241229, 20241228]

theorem the_flashlight_entry_cutoff_precedes_publication_of_the_relief :
    flashlightEntryCutoffAfter180Days < importExemptionPublished ∧
    (publishedTableEntryCutoffs.filter fun cutoff => decide (cutoff < importExemptionPublished)).length = 24 := by
  decide

private def waterHeatingOrderNamedInImportTable : Nat := 2023
private def supersedingWaterHeatingOrderYear : Nat := 2025
private def waterHeatingNotificationYearInImportTable : Nat := 2025

theorem the_import_table_mixes_the_water_heating_predecessor_and_successor :
    waterHeatingOrderNamedInImportTable ≠ supersedingWaterHeatingOrderYear ∧
    waterHeatingNotificationYearInImportTable = supersedingWaterHeatingOrderYear := by
  decide

end Legal.IndiaBisConformityOrders
