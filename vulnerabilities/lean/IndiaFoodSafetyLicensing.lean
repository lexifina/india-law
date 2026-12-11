import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaFoodSafetyLicensing

private inductive RevocationTarget where
  | licence
  | suspension
  deriving DecidableEq

private def englishRevocationTarget : RevocationTarget := .licence
private def hindiRevocationTarget : RevocationTarget := .suspension

theorem the_two_gazette_languages_revoke_different_things_after_cure :
    englishRevocationTarget ≠ hindiRevocationTarget := by
  decide

private def englishReturnDefaultNamesDueDate : Bool := true
private def hindiReturnDefaultNamesDueDate : Bool := false

theorem the_hindi_return_default_has_no_express_due_date_qualifier :
    englishReturnDefaultNamesDueDate ≠ hindiReturnDefaultNamesDueDate := by
  decide

private def deemedSuspended (feeUnpaid returnOverdue : Bool) : Bool := feeUnpaid || returnOverdue
private def statedCure (feePaid returnFiledWithPenalty : Bool) : Bool :=
  feePaid || returnFiledWithPenalty

theorem settling_one_default_can_fit_the_cure_words_while_the_other_still_triggers_suspension :
    deemedSuspended true true = true ∧ statedCure true false = true ∧
    deemedSuspended false true = true := by
  exact ⟨rfl, rfl, rfl⟩

private def appealDeadline (noticeServedOn : Option Nat) : Option Nat :=
  noticeServedOn.map (fun day => day + 15)

private def noticeOfExampleAutomaticSuspension : Option Nat := none

theorem the_service_based_appeal_clock_has_no_date_without_service :
    appealDeadline noticeOfExampleAutomaticSuspension = none ∧
    appealDeadline (some 4) = some 19 := by
  exact ⟨rfl, rfl⟩

private def subsectionCitedForShorterAppealPeriod : Nat := 1
private def subsectionConferringImprovementNoticeAppeal : Nat := 4

theorem the_shorter_improvement_notice_appeal_period_cites_the_notice_power :
    subsectionCitedForShorterAppealPeriod ≠ subsectionConferringImprovementNoticeAppeal := by
  decide

private inductive UrgentAction where
  | suspend
  | cancel
  deriving DecidableEq

private def urgentActionsInStatute : List UrgentAction := [.suspend]
private def urgentActionsInRegulation : List UrgentAction := [.suspend, .cancel]

theorem the_public_health_regulation_names_an_urgent_action_the_statute_does_not :
    urgentActionsInRegulation.contains .cancel = true ∧
    urgentActionsInStatute.contains .cancel = false := by
  exact ⟨rfl, rfl⟩

-- Dates use YYYYMMDD. Use the later Gazette identifier date for the March comparison.
private def laterMarchPublicationDate : Nat := 20260312
private def faqThresholdDate : Nat := 20260401

theorem a_march_grant_can_postdate_the_gazette_and_predate_the_faq_cutoff :
    laterMarchPublicationDate ≤ 20260320 ∧ 20260320 < faqThresholdDate := by
  decide

private def examplePendingApplicationDate : Nat := 20260330
private def examplePendingGrantDate : Nat := 20260404

theorem the_faqs_application_and_grant_triggers_can_fall_on_opposite_sides_of_april_first :
    examplePendingApplicationDate < faqThresholdDate ∧
    faqThresholdDate ≤ examplePendingGrantDate := by
  decide

private def elapsedDaysInJulyAndAugust : Nat := 31 + 31
private def regulationCommencementWaitingDays : Nat := 60

theorem the_sixty_day_commencement_rule_can_arrive_before_two_calendar_months :
    regulationCommencementWaitingDays < elapsedDaysInJulyAndAugust := by
  decide

private def elapsedDaysInJuneThroughAugust : Nat := 30 + 31 + 31
private def regulationSuccessorDays : Nat := 90

theorem the_ninety_day_successor_period_can_be_shorter_than_three_calendar_months :
    regulationSuccessorDays < elapsedDaysInJuneThroughAugust := by
  decide

private def scheduleCRequestsRenewalTerm : Bool := true
private def newPerpetualGrantRequiresRenewal : Bool := false

theorem the_prescribed_licence_form_retains_a_renewal_period_for_a_perpetual_grant :
    scheduleCRequestsRenewalTerm ≠ newPerpetualGrantRequiresRenewal := by
  decide

private def cottageBusinessExcludedUnderBroadEnglishReading : Bool := true
private def cottageBusinessExcludedByHindiDefinition : Bool := false

theorem a_broad_reading_of_the_english_exception_reverses_the_hindi_cottage_industry_classification :
    cottageBusinessExcludedUnderBroadEnglishReading ≠ cottageBusinessExcludedByHindiDefinition := by
  decide

-- Turnover is in lakh rupees and dairy capacity is in litres per day.
private def registrationCeiling : Nat := 150
private def stateLicenceCeiling : Nat := 5000
private def scheduleDairyCapacityThreshold : Nat := 50000
private def exampleDairyCapacity : Nat := 60000
private def exampleDairyTurnover : Nat := 1000

theorem a_dairy_can_meet_the_printed_central_capacity_test_and_the_portals_state_turnover_band :
    scheduleDairyCapacityThreshold < exampleDairyCapacity ∧
    registrationCeiling < exampleDairyTurnover ∧ exampleDairyTurnover ≤ stateLicenceCeiling := by
  decide

private def portalStateRowCoversAllMills : Bool := true
private def exampleMillTurnover : Nat := 75

theorem a_small_mill_can_fit_both_rows_of_the_printed_eligibility_table :
    portalStateRowCoversAllMills = true ∧ exampleMillTurnover ≤ registrationCeiling := by
  decide

private def scheduledStateRestaurantFee : Nat := 2000
private def publishedStateRestaurantFee : Nat := 5000

theorem the_published_state_restaurant_fee_differs_from_schedule_three :
    scheduledStateRestaurantFee ≠ publishedStateRestaurantFee := by
  decide

-- Use kilograms per day for the non-dairy manufacturing threshold.
private def scheduleCapacitySplit : Nat := 1000
private def exampleFactoryCapacity : Nat := 1000

theorem a_factory_at_exactly_one_tonne_fits_neither_printed_capacity_fee_band :
    (¬ (scheduleCapacitySplit < exampleFactoryCapacity)) ∧
    (¬ (exampleFactoryCapacity < scheduleCapacitySplit)) := by
  decide

private inductive Document where
  | vendingCertificate
  | foodRegistrationCertificate
  | foodRegistrationPhotoCard
  deriving DecidableEq

private def exampleDeemedVendorsDocuments : List Document := [.vendingCertificate]
private def displayDocumentsInOrdinaryProcedure : List Document :=
  [.foodRegistrationCertificate, .foodRegistrationPhotoCard]

theorem a_vendor_can_have_the_deeming_document_without_the_two_ordinary_display_documents :
    exampleDeemedVendorsDocuments.contains .vendingCertificate = true ∧
    displayDocumentsInOrdinaryProcedure.map exampleDeemedVendorsDocuments.contains = [false, false] := by
  exact ⟨rfl, rfl⟩

private inductive EndOfValidity where
  | suspension
  | cancellation
  | surrender
  | vendingCertificateExpiry
  deriving DecidableEq

private def listedEventsEndingSubsistence : List EndOfValidity :=
  [.suspension, .cancellation, .surrender]

theorem expiry_of_the_vending_certificate_is_absent_from_the_food_certificate_events :
    listedEventsEndingSubsistence.contains .vendingCertificateExpiry = false := by
  rfl

private def registeredEstablishmentMaximumMonths : Nat := 12
private def exampleLowRiskInspectionIntervalMonths : Nat := 18

theorem an_eighteen_month_inspection_plan_would_miss_the_retained_annual_floor :
    registeredEstablishmentMaximumMonths < exampleLowRiskInspectionIntervalMonths := by
  decide

private inductive ReturnCycle where
  | twiceYearlyD2
  | annualD1
  deriving DecidableEq

private def dairyCycleInCompendium : ReturnCycle := .twiceYearlyD2
private def dairyCycleInFilingOrder : ReturnCycle := .annualD1

theorem the_compendium_and_signed_order_specify_different_dairy_returns :
    dairyCycleInCompendium ≠ dairyCycleInFilingOrder := by
  decide

private inductive FilingMode where
  | electronically
  | physically
  deriving DecidableEq

private def filingModesInRegulation : List FilingMode := [.electronically, .physically]
private def modesInNationalFilingOrder : List FilingMode := [.electronically]

theorem the_national_order_uses_a_narrower_set_of_return_filing_channels :
    filingModesInRegulation.contains .physically = true ∧
    modesInNationalFilingOrder.contains .physically = false := by
  exact ⟨rfl, rfl⟩

private def warrantyFormNamedInMainClause : String := "E"
private def warrantyFormNamedInParenthesis : String := "A"

theorem the_warranty_requirement_refers_to_two_different_forms :
    warrantyFormNamedInMainClause ≠ warrantyFormNamedInParenthesis := by
  decide

private inductive BusinessType where
  | manufacturer
  | wholesaler
  | retailer
  deriving DecidableEq

private def businessesExemptFromStockRotationInGazette : List BusinessType := [.retailer]
private def businessesExemptUnderMinistrySummary : List BusinessType := [.wholesaler, .retailer]

theorem the_ministry_summary_implies_a_broader_stock_rotation_exemption_for_wholesalers :
    businessesExemptUnderMinistrySummary.contains .wholesaler = true ∧
    businessesExemptFromStockRotationInGazette.contains .wholesaler = false := by
  exact ⟨rfl, rfl⟩

private def firstDeliveredBatch : Nat × Nat := (1, 20)
private def secondDeliveredBatch : Nat × Nat := (3, 14)

theorem the_first_delivered_batch_can_expire_after_the_second_batch :
    firstDeliveredBatch.1 < secondDeliveredBatch.1 ∧
    secondDeliveredBatch.2 < firstDeliveredBatch.2 := by
  decide

private inductive Conduct where
  | obstruct
  | impersonate
  | threaten
  | intimidate
  | assault
  deriving DecidableEq

private def conductNamedInSectionHeading : List Conduct := [.obstruct, .impersonate]
private def conductNamedInAmendedSectionBody : List Conduct :=
  [.impersonate, .threaten, .intimidate, .assault]

theorem the_section_sixty_two_heading_retains_conduct_removed_from_its_body :
    conductNamedInSectionHeading.contains .obstruct = true ∧
    conductNamedInAmendedSectionBody.contains .obstruct = false := by
  exact ⟨rfl, rfl⟩

private def fssaiTurnoverOrderSigned : Nat := 20260313
private def instrumentDateCitedByChhattisgarhRule : Nat := 20260327

theorem the_municipal_cross_reference_has_the_faq_date_instead_of_the_turnover_order_date :
    instrumentDateCitedByChhattisgarhRule ≠ fssaiTurnoverOrderSigned ∧
    instrumentDateCitedByChhattisgarhRule = 20260327 := by
  decide

private inductive FoodCredential where
  | registration
  | licence
  deriving DecidableEq

private def credentialsNamedInMunicipalBakeryRow : List FoodCredential := [.licence]
private def exampleBakeryTurnover : Nat := 75

theorem a_bakery_can_fit_fssai_registration_while_the_municipal_bakery_row_names_a_licence :
    exampleBakeryTurnover ≤ registrationCeiling ∧
    credentialsNamedInMunicipalBakeryRow.contains .registration = false := by
  decide

end Legal.IndiaFoodSafetyLicensing
