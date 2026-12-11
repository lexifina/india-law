import Lean

/-!
# E-waste and battery producer responsibility

The models use dates, actors, addresses and quantities transcribed from the
Gazettes and named public records. The accompanying audit gives the source
and the interpretation used for every example.
-/

namespace IndiaElectronicAndBatteryWaste

def scheduleOneCaptionReference : Nat × Nat := (10, 7)
def stateGovernmentSubrules : List Nat := [1, 2]
def recyclerOffScheduleWasteRule : Nat × Nat := (9, 7)

theorem the_e_waste_schedule_names_a_missing_state_government_subrule :
    stateGovernmentSubrules.contains scheduleOneCaptionReference.2 = false ∧
    scheduleOneCaptionReference.1 = 10 ∧ scheduleOneCaptionReference ≠ recyclerOffScheduleWasteRule := by decide

inductive EActor where
  | manufacturer | producer | refurbisher | recycler | dismantler
  deriving DecidableEq, BEq

def eWastePortalActors : List EActor := [.manufacturer, .producer, .refurbisher, .recycler]
def dismantlerCanDeliver (registeredRecycler : Bool) : Bool := registeredRecycler

theorem the_dismantler_role_and_its_recycler_handoff_survive_without_a_portal_category :
    eWastePortalActors.contains .dismantler = false ∧
    dismantlerCanDeliver true = true ∧ dismantlerCanDeliver false = false := by decide

def electronicTargetWeight (yearsOfSales productLife twoYearSales lifeYearSales : Nat) : Nat :=
  if yearsOfSales < productLife then twoYearSales * 20 / 100 else lifeYearSales * 70 / 100

theorem reaching_the_average_life_switches_the_e_waste_target_basis :
    electronicTargetWeight 4 5 1000 2000 = 200 ∧
    electronicTargetWeight 5 5 1000 2000 = 1400 := by decide

def usedEquipmentTarget (importedWeight : Nat) (endOfLife reexported : Bool) : Nat :=
  if endOfLife && !reexported then importedWeight else 0

theorem the_used_electronics_import_target_turns_on_end_of_life_and_reexport :
    usedEquipmentTarget 400 true false = 400 ∧ usedEquipmentTarget 400 false false = 0 ∧
    usedEquipmentTarget 400 true true = 0 := by decide

def solarHasRecyclingScheduleTarget : Bool := false
def solarStorageLastFinancialYear : Nat := 2035
def solarRegistrationRequired : Bool := true

theorem solar_producer_registration_and_storage_survive_the_recycling_target_exception :
    solarHasRecyclingScheduleTarget = false ∧ solarRegistrationRequired = true ∧
    solarStorageLastFinancialYear = 2035 := by decide

def generalAnnualMonthDay : Nat := 430
def solarAnnualMonthDay : Nat := 331

theorem the_special_solar_annual_return_clock_ends_before_the_general_one :
    solarAnnualMonthDay = 331 ∧ solarAnnualMonthDay < generalAnnualMonthDay := by decide

def electronicRulesStart : Nat := 20230401
def firstElectronicAmendmentStart : Nat := 20230401
def amendedRohsDocumentationTrigger : Bool → Bool := fun requested => requested

theorem the_rohs_disclosure_amendment_started_with_the_principal_rules :
    firstElectronicAmendmentStart = electronicRulesStart ∧
    amendedRohsDocumentationTrigger false = false ∧ amendedRohsDocumentationTrigger true = true := by decide

def medicalLeadEntryAfterJanuary : Option Nat := some 37
def medicalLeadEntryAfterJuly : Option Nat := none
def medicalApplicationScheduleEntryCount : Nat := 24

theorem july_replaced_the_general_medical_device_lead_entry_with_a_specific_list :
    medicalLeadEntryAfterJanuary = some 37 ∧ medicalLeadEntryAfterJuly = none ∧
    medicalApplicationScheduleEntryCount = 24 := by decide

inductive RohsSchedule where
  | two | twoA
  deriving DecidableEq, BEq

def rohsExemptionSchedules : List RohsSchedule := [.two, .twoA]
def rohsExpressLimitsSchedules : List RohsSchedule := [.two]

theorem the_exemption_and_express_limits_clauses_list_different_rohs_schedules :
    rohsExemptionSchedules.contains .twoA = true ∧
    rohsExpressLimitsSchedules.contains .twoA = false := by decide

def eligibleOlderListedEquipment (listed : Bool) (placementDate : Nat) : Bool :=
  listed && decide (placementDate ≤ 20250401)
def eligibleOlderListedPart (parentEligible substituteAvailable : Bool) (date : Nat) : Bool :=
  parentEligible && !substituteAvailable && decide (date ≤ 20280401)

theorem a_listed_products_spare_uses_two_rohs_dates_and_an_availability_condition :
    eligibleOlderListedEquipment true 20250401 = true ∧
    eligibleOlderListedEquipment true 20250402 = false ∧
    eligibleOlderListedPart true false 20280331 = true ∧
    eligibleOlderListedPart true true 20280331 = false ∧
    eligibleOlderListedPart true false 20280402 = false := by decide

def scheduleOneProductCount : Nat := 106
def earlierRohsProductCount : Nat := 21
def laterRohsProductCount : Nat := 85

theorem the_two_rohs_product_lists_account_for_the_schedule_one_product_count :
    earlierRohsProductCount + laterRohsProductCount = scheduleOneProductCount ∧
    earlierRohsProductCount ≠ laterRohsProductCount := by decide

-- Day numbers in calendar year 2026.
def aprilEnd : Nat := 31 + 28 + 31 + 30
def juneEnd : Nat := aprilEnd + 31 + 30
def augustOrderDay : Nat := juneEnd + 31 + 27
def septemberEnd : Nat := juneEnd + 31 + 31 + 30
def novemberEnd : Nat := septemberEnd + 31 + 30

theorem the_e_waste_return_extension_was_issued_after_the_ordinary_deadline :
    aprilEnd < augustOrderDay ∧ augustOrderDay < septemberEnd ∧
    augustOrderDay - aprilEnd = 119 ∧ septemberEnd - aprilEnd = 153 := by decide

inductive ReturnKind where
  | annual | quarterly
  deriving DecidableEq

def cpcbNoticeCovers (actor : EActor) (_kind : ReturnKind) : Bool :=
  eWastePortalActors.contains actor
def ministryEwasteExtensionCovers (actor : EActor) (kind : ReturnKind) : Bool :=
  ([EActor.producer, .recycler].contains actor) && decide (kind = .annual)

theorem the_cpcb_e_waste_notice_announces_more_coverage_than_the_attached_ministry_order :
    cpcbNoticeCovers .producer .quarterly = true ∧ ministryEwasteExtensionCovers .producer .quarterly = false ∧
    cpcbNoticeCovers .manufacturer .annual = true ∧ ministryEwasteExtensionCovers .manufacturer .annual = false ∧
    ministryEwasteExtensionCovers .recycler .annual = true := by decide

def boardImplementationReportMonthDay : Nat := 430
def centralExtensionCanCoverActor (actor : EActor) : Bool := eWastePortalActors.contains actor

theorem extending_regulated_returns_does_not_in_itself_change_the_boards_reporting_clock :
    boardImplementationReportMonthDay = generalAnnualMonthDay ∧
    ministryEwasteExtensionCovers .refurbisher .annual = false ∧
    centralExtensionCanCoverActor .refurbisher = true ∧ aprilEnd < septemberEnd := by decide

def copperCompensationRupees : Nat := 1875
def copperPrintedFloorRupees : Nat := 562
def itEquipmentCompensationRupees : Nat := 112
def itEquipmentPrintedFloorRupees : Nat := 34

theorem two_printed_e_waste_price_floors_round_the_thirty_percent_rule_differently :
    100 * copperPrintedFloorRupees < 30 * copperCompensationRupees ∧
    30 * itEquipmentCompensationRupees < 100 * itEquipmentPrintedFloorRupees := by decide

-- Amounts in thousandths of a rupee. The conversion here compares only the
-- units of a rate, and assumes no recovery yield or allocation of costs.
def collectionRupeesPerKg : Nat := 25
def goldProcessingRupeesPerGram : Nat := 2550
def printedGoldCompensationRupeesPerGram : Nat := 2575

theorem the_gold_table_adds_the_kg_based_charge_as_a_whole_rupee_amount_per_gram :
    goldProcessingRupeesPerGram + collectionRupeesPerKg = printedGoldCompensationRupeesPerGram ∧
    1000 * goldProcessingRupeesPerGram + collectionRupeesPerKg ≠ 1000 * printedGoldCompensationRupeesPerGram := by decide

inductive ContraventionRoute where
  | specifiedProsecution | section15Penalty
  deriving DecidableEq

def oldElectronicRule23 : ContraventionRoute := .specifiedProsecution
def currentElectronicRule23 : ContraventionRoute := .section15Penalty
def separateElectronicCompensationRule : Nat := 22

theorem the_november_amendment_replaces_prosecution_language_with_a_penalty_reference :
    oldElectronicRule23 ≠ currentElectronicRule23 ∧ currentElectronicRule23 = .section15Penalty ∧
    separateElectronicCompensationRule ≠ 23 := by decide

def ministryIndexLabelOrdinal : Nat := 3
def novemberGazetteTitleOrdinal : Nat := 2
def novemberGazetteInstrumentNumber : Nat := 699

theorem the_ministry_index_ordinal_differs_from_the_linked_gazette_title :
    ministryIndexLabelOrdinal ≠ novemberGazetteTitleOrdinal ∧ novemberGazetteInstrumentNumber = 699 := by decide

def electronicDeferredReturnPercent : Nat := 75
def laterElectronicRecyclingDue (deferredWeight : Nat) : Nat := deferredWeight * electronicDeferredReturnPercent / 100

theorem the_refurbishment_example_defers_forty_but_returns_thirty_to_recycling :
    60 + 40 = 100 ∧ laterElectronicRecyclingDue 40 = 30 ∧ 2023 + 5 = 2028 := by decide

def electronicCertificateYearsAfterFinancialYear : Nat := 2
def batteryCertificateValidityYears : Nat := 7

theorem the_two_waste_regimes_state_different_certificate_validity_periods :
    electronicCertificateYearsAfterFinancialYear = 2 ∧ batteryCertificateValidityYears = 7 ∧
    electronicCertificateYearsAfterFinancialYear < batteryCertificateValidityYears := by decide

def ngtReportNumberOfJurisdictionsWithoutFacility : Nat := 17
def ngtReportNumberWithRegisteredFacilities : Nat := 19
def ngtReportListsJammuKashmirWithoutFacility : Bool := true
def ngtReportNamesJammuKashmirAsRegisteredRecyclerException : Bool := true

theorem the_cpcb_tribunal_report_describes_jammu_and_kashmir_in_both_ways :
    ngtReportNumberOfJurisdictionsWithoutFacility + ngtReportNumberWithRegisteredFacilities = 36 ∧
    ngtReportListsJammuKashmirWithoutFacility = true ∧
    ngtReportNamesJammuKashmirAsRegisteredRecyclerException = true := by decide

def originalBatteryPlacementCovered (market : Bool) : Bool := market
def amendedBatteryPlacementCovered (market selfUse : Bool) : Bool := market || selfUse
def batteryPreConsumerAnnualReturnRequired : Bool := true

theorem the_amended_battery_rule_reaches_self_use_and_names_a_preconsumer_return :
    originalBatteryPlacementCovered false = false ∧ amendedBatteryPlacementCovered false true = true ∧
    batteryPreConsumerAnnualReturnRequired = true := by decide

def batteryCessationLeavesDuty (stopped alreadyMarketed : Bool) : Bool := stopped && alreadyMarketed

theorem producer_closure_leaves_duties_on_batteries_already_marketed :
    batteryCessationLeavesDuty true true = true ∧ batteryCessationLeavesDuty true false = false := by decide

def batteryRegistrationDefaultDays : Nat := 14
def formerProducerRegistrationYears : Option Nat := some 5
def currentProducerRegistrationYears : Option Nat := none
def batteryDeemedRegistration (complete refused : Bool) (elapsedDays : Nat) : Bool :=
  complete && !refused && decide (batteryRegistrationDefaultDays ≤ elapsedDays)

theorem completed_battery_registration_can_be_deemed_and_no_longer_has_a_fixed_term :
    batteryDeemedRegistration true false 14 = true ∧ batteryDeemedRegistration true false 13 = false ∧
    batteryDeemedRegistration true true 14 = false ∧ formerProducerRegistrationYears = some 5 ∧
    currentProducerRegistrationYears = none := by decide

inductive BatteryFiling where
  | responsibilityPlan | marketReturn | complianceReturn
  deriving DecidableEq, BEq

def oldBatteryFormOneC : BatteryFiling := .responsibilityPlan
def currentBatteryFormOneC : BatteryFiling := .marketReturn
def currentBatteryFormThree : BatteryFiling := .complianceReturn

theorem the_amendment_converts_form_one_c_and_preserves_a_separate_form_three :
    oldBatteryFormOneC ≠ currentBatteryFormOneC ∧ currentBatteryFormOneC = .marketReturn ∧
    currentBatteryFormThree = .complianceReturn ∧ currentBatteryFormOneC ≠ currentBatteryFormThree := by decide

def originalImportedBatteryMultiplierPercent : Nat := 80
def importedWasteBatteryCertificateAllowed : Bool := false
def importedWasteBatterySeparateAccountingRequired : Bool := true

theorem imported_waste_batteries_lost_the_explicit_fractional_certificate_route :
    1000 * originalImportedBatteryMultiplierPercent / 100 = 800 ∧
    importedWasteBatteryCertificateAllowed = false ∧ importedWasteBatterySeparateAccountingRequired = true := by decide

def recyclerReturnTargetAddress : Nat × Nat := (10, 4)
def omittedBatteryCertificateSubrules : List Nat := [4, 5]

theorem the_battery_recycler_return_still_points_to_an_omitted_recovery_target :
    recyclerReturnTargetAddress = (10, 4) ∧
    omittedBatteryCertificateSubrules.contains recyclerReturnTargetAddress.2 = true := by decide

def namedDownstreamWasteRuleYears : Nat × Nat := (2016, 2016)
def successorDownstreamWasteRuleYears : Nat × Nat := (2026, 2022)

theorem the_battery_recycler_rule_keeps_two_older_waste_rule_names :
    namedDownstreamWasteRuleYears.1 < successorDownstreamWasteRuleYears.1 ∧
    namedDownstreamWasteRuleYears.2 < successorDownstreamWasteRuleYears.2 := by decide

inductive BatteryActor where
  | producer | recycler | refurbisher | collector
  deriving DecidableEq, BEq

def batteryFormsTwoAAndFourUsers : List BatteryActor := [.recycler, .refurbisher]
def batteryFormsPrintedNameField : BatteryActor := .recycler

theorem two_battery_forms_accept_refurbishers_but_label_the_name_field_recycler :
    batteryFormsTwoAAndFourUsers.contains .refurbisher = true ∧
    batteryFormsPrintedNameField ≠ .refurbisher := by decide

def originalBatteryRuleNineFiveActor : BatteryActor := .refurbisher
def currentBatteryRuleNineFiveActor : BatteryActor := .recycler

theorem the_battery_recycler_rule_corrected_the_refurbisher_label_in_2023 :
    originalBatteryRuleNineFiveActor ≠ currentBatteryRuleNineFiveActor ∧
    currentBatteryRuleNineFiveActor = .recycler := by decide

def formerAutomotiveAndIndustrialContentStartYear : Nat := 2024
def currentAutomotiveAndIndustrialContentStartYear : Nat := 2027
def firstAutomotiveAndIndustrialContentPercent : Nat := 35

theorem the_first_automotive_and_industrial_content_target_moved_three_years :
    currentAutomotiveAndIndustrialContentStartYear - formerAutomotiveAndIndustrialContentStartYear = 3 ∧
    firstAutomotiveAndIndustrialContentPercent = 35 := by decide

def threeWheelerFirstTargetYear : Nat := 2026
def threeWheelerFirstBaseYear : Nat := 2021
def threeWheelerFirstCollectionPercent : Nat := 70

theorem the_first_three_wheeler_collection_target_uses_a_five_year_lookback :
    threeWheelerFirstTargetYear - threeWheelerFirstBaseYear = 5 ∧
    threeWheelerFirstCollectionPercent = 70 ∧
    threeWheelerFirstTargetYear < currentAutomotiveAndIndustrialContentStartYear := by decide

def batteryCarryForwardExample (referenceWeight : Nat) : Nat := 60 * referenceWeight / 100
def batteryCarryForwardNewBase (totalAlreadyMarketed weightAlreadyAccounted : Nat) : Nat :=
  totalAlreadyMarketed - weightAlreadyAccounted

theorem the_battery_cycle_carry_forward_now_uses_remaining_weight_in_covered_tables :
    batteryCarryForwardExample 100 = 60 ∧
    batteryCarryForwardExample (batteryCarryForwardNewBase 700 670) = 18 := by decide

def batteryScheduleTwelveFormerLastLabel : Nat := 8
def batteryScheduleTwelveAmendedLastLabel : Nat := 15

theorem the_fourteen_year_battery_table_relabels_the_row_after_fourteen :
    batteryScheduleTwelveFormerLastLabel ≠ 14 + 1 ∧ batteryScheduleTwelveAmendedLastLabel = 14 + 1 := by decide

def batterySameCategoryRequired : Bool := true
def oldRefurbishingSurplusBarPrinted : Bool := true
def currentRuleTenNineExplicitRefurbishingBar : Bool := false

theorem battery_surplus_retains_the_category_rule_after_deleting_the_express_process_bar :
    batterySameCategoryRequired = true ∧ oldRefurbishingSurplusBarPrinted = true ∧
    currentRuleTenNineExplicitRefurbishingBar = false := by decide

def eWastePurchaseMarginPercent : Nat := 5
def batteryPurchaseMarginPercent : Nat := 10
def permittedPurchaseWeight (current past margin : Nat) : Nat := current + past + current * margin / 100

theorem the_battery_purchase_margin_is_larger_than_the_e_waste_margin :
    permittedPurchaseWeight 1000 200 batteryPurchaseMarginPercent = 1300 ∧
    permittedPurchaseWeight 1000 200 eWastePurchaseMarginPercent = 1250 := by decide

inductive GuidelineAuthor where
  | implementationCommittee | centralBoard
  deriving DecidableEq

def originalBatteryGuidelineAuthor : GuidelineAuthor := .implementationCommittee
def currentBatteryGuidelineAuthor : GuidelineAuthor := .centralBoard
def batteryMinistryConcurrenceDate : Nat := 20240909

theorem the_battery_compensation_guideline_amendment_changes_the_drafting_actor :
    originalBatteryGuidelineAuthor ≠ currentBatteryGuidelineAuthor ∧
    currentBatteryGuidelineAuthor = .centralBoard ∧ batteryMinistryConcurrenceDate = 20240909 := by decide

def removedBatteryPenaltySubrule : Nat := 2
def revisedBatteryPenaltySubrule : Nat := 9
def survivingBatteryStateCompensationSubrule : Nat := 5
def stateBatteryActionDays : Nat := 60

theorem the_battery_penalty_amendment_leaves_the_state_compensation_route_distinct :
    removedBatteryPenaltySubrule = 2 ∧ revisedBatteryPenaltySubrule = 9 ∧
    survivingBatteryStateCompensationSubrule ≠ revisedBatteryPenaltySubrule ∧ stateBatteryActionDays = 60 := by decide

def batteryRefundPercent : List Nat := [75, 60, 40]
def eWasteRefundPercent : List Nat := [85, 60, 30]

theorem the_battery_and_e_waste_refund_tiers_only_match_in_the_middle :
    batteryRefundPercent.head? ≠ eWasteRefundPercent.head? ∧
    (batteryRefundPercent.drop 1).head? = (eWasteRefundPercent.drop 1).head? ∧
    batteryRefundPercent.getLast? ≠ eWasteRefundPercent.getLast? := by decide

def batteryExtensionCovers (actor : BatteryActor) (filing : BatteryFiling) : Bool :=
  decide (actor = .producer ∧ filing = .complianceReturn)

theorem the_august_battery_extension_is_late_and_names_the_producers_annual_return :
    augustOrderDay - juneEnd = 58 ∧ novemberEnd - juneEnd = 153 ∧
    batteryExtensionCovers .producer .complianceReturn = true ∧
    batteryExtensionCovers .producer .marketReturn = false ∧
    batteryExtensionCovers .recycler .complianceReturn = false := by decide

def batteryRegistrationNumberLabelRequired (packagingWithinRule26 : Bool) : Bool :=
  !packagingWithinRule26
def packagingCrossReference : Nat := 26

theorem the_battery_registration_number_carve_out_is_tied_to_covered_packaging :
    packagingCrossReference = 26 ∧ batteryRegistrationNumberLabelRequired true = false ∧
    batteryRegistrationNumberLabelRequired false = true := by decide

def batteryAlternateMarking (writtenNotice permittedBarcode brochureNumber : Bool) : Bool :=
  writtenNotice && (permittedBarcode || brochureNumber)

theorem both_alternate_battery_marking_routes_require_written_information :
    batteryAlternateMarking true true false = true ∧ batteryAlternateMarking true false true = true ∧
    batteryAlternateMarking false true true = false := by decide

def cadmiumSymbolExcludedAt (ppm : Nat) : Bool := decide (ppm ≤ 20)
def leadSymbolExcludedAt (ppm : Nat) : Bool := decide (ppm ≤ 40)

theorem the_battery_metal_symbol_exceptions_include_the_printed_ppm_boundaries :
    cadmiumSymbolExcludedAt 20 = true ∧ cadmiumSymbolExcludedAt 21 = false ∧
    leadSymbolExcludedAt 40 = true ∧ leadSymbolExcludedAt 41 = false := by decide

def decemberBatteryEnglishRules : List Nat := [2]
def decemberBatteryHindiRules : List Nat := [2]

theorem the_december_battery_notification_starts_at_rule_two_in_both_languages :
    decemberBatteryEnglishRules.head? = some 2 ∧ decemberBatteryHindiRules.head? = some 2 ∧
    decemberBatteryEnglishRules.contains 1 = false ∧ decemberBatteryHindiRules.contains 1 = false := by decide

def ngtReportWithInterstateRecords : Nat := 12
def ngtReportWithoutMaintainedOrReportedInterstateRecords : Nat := 24

theorem the_tribunal_filing_records_an_interstate_record_gap_for_two_thirds_of_boards :
    ngtReportWithInterstateRecords + ngtReportWithoutMaintainedOrReportedInterstateRecords = 36 ∧
    ngtReportWithoutMaintainedOrReportedInterstateRecords * 3 = 36 * 2 := by decide

end IndiaElectronicAndBatteryWaste
