import Lean

/-!
# Waste tyres, used oil and non-ferrous scrap

The report records the Gazette passages and factual assumptions behind the
references, dates and numerical examples used here.
-/

namespace IndiaTyreUsedOilAndMetal

inductive Role where
  | producer | recycler | retreader | oilImporter | collector | manufacturer | refurbisher | bulkGenerator
  deriving DecidableEq, BEq

def tyreTargetDefinitionParagraph : Nat := 6
def tyreTargetTableParagraph : Nat := 4
def tyreTransactionParagraph : Nat := 6

theorem the_tyre_recycling_target_definition_points_to_transactions :
    tyreTargetDefinitionParagraph = tyreTransactionParagraph ∧
    tyreTargetDefinitionParagraph ≠ tyreTargetTableParagraph := by decide

def tyreRegistrationCategoriesParagraph : Nat := 2
def tyreRegistrationParagraph : Nat := 3
def tyreMultipleRegistrationCategoryReference : Nat := 3

theorem the_tyre_separate_registration_reference_points_to_its_own_paragraph :
    tyreMultipleRegistrationCategoryReference = tyreRegistrationParagraph ∧
    tyreMultipleRegistrationCategoryReference ≠ tyreRegistrationCategoriesParagraph := by decide

def tyrePrintedEarlyExtinguishment : Nat × Nat := (7, 2)
def tyreReturnClause : Nat × Nat := (7, 2)
def tyreEarlyUseClause : Nat × Nat := (6, 3)

theorem the_tyre_credit_expiry_reference_targets_return_filing :
    tyrePrintedEarlyExtinguishment = tyreReturnClause ∧
    tyrePrintedEarlyExtinguishment ≠ tyreEarlyUseClause := by decide

def tyreNoticeStatedEffectiveDate : Nat := 20220401
def tyreGazetteHeadingDate : Nat := 20220721
def tyreElectronicGazetteDate : Nat := 20220722

theorem the_date_stated_in_the_cpcb_tyre_notice_precedes_both_gazette_markers :
    tyreNoticeStatedEffectiveDate < tyreGazetteHeadingDate ∧
    tyreGazetteHeadingDate < tyreElectronicGazetteDate := by decide

def percentOf (rate mass : Nat) : Nat := rate * mass / 100
def tyreNominalCreditExpiry (generationFinancialYearEnd : Nat) : Nat :=
  generationFinancialYearEnd + 20000
def hasUnusedTyreCredit (hasBeenAdjusted : Bool) : Bool := !hasBeenAdjusted

theorem tyre_adjustment_can_end_a_certificate_before_its_financial_year_expiry :
    tyreNominalCreditExpiry 20250331 = 20270331 ∧
    hasUnusedTyreCredit false = true ∧ hasUnusedTyreCredit true = false := by decide

def tyreNewProductInitialRates : List Nat := [35, 70, 100]
def tyreNewProductBaseYear (target : Nat) : Nat := target - 2
def tyreWasteImportBaseYear (target : Nat) : Nat := target - 1

theorem the_tyre_tables_use_different_base_years_for_new_and_waste_imports :
    tyreNewProductInitialRates.map (fun rate => percentOf rate 1000) = [350, 700, 1000] ∧
    tyreNewProductBaseYear 2025 = 2023 ∧ tyreWasteImportBaseYear 2025 = 2024 := by decide

def newTyreUnitDateThreshold : Nat := 20220401
def newTyreUnitHasDeferredStart (establishedOn : Nat) : Bool :=
  decide (newTyreUnitDateThreshold < establishedOn)
def newTyreUnitDeferralYears : Nat := 2

theorem the_new_tyre_unit_clause_uses_a_strict_establishment_date_and_two_years :
    newTyreUnitHasDeferredStart 20220401 = false ∧ newTyreUnitHasDeferredStart 20220402 = true ∧
    newTyreUnitDeferralYears = 2 := by decide

def tyreRetreadDeferralYears : Nat := 1
def tyreRetreadLiabilityCleared (disposedThroughRegisteredRecycler : Bool) : Bool :=
  disposedThroughRegisteredRecycler

theorem a_retreading_certificate_changes_timing_while_disposal_clears_the_liability :
    tyreRetreadDeferralYears = 1 ∧ tyreRetreadLiabilityCleared false = false ∧
    tyreRetreadLiabilityCleared true = true := by decide

def crumbRubberConversionPerThousand : Nat := 1333
def crumbRubberWeightPercent : Nat := 100
def crumbRubberCreditKg (kilograms : Nat) : Nat :=
  kilograms * crumbRubberConversionPerThousand * crumbRubberWeightPercent / 100000

theorem the_cpcb_crumb_rubber_example_gives_thirteen_thousand_three_hundred_thirty_kg :
    crumbRubberCreditKg 10000 = 13330 := by decide

def ordinaryTyreQuarterEndMonthDay : Nat := 731
def tyreNoticeFormerDeadline : Nat := 20260430

theorem the_quarter_end_formula_and_the_2026_notice_use_different_calendar_inputs :
    ordinaryTyreQuarterEndMonthDay = 731 ∧ tyreNoticeFormerDeadline % 10000 = 430 := by decide

def tyreRetreaderInsertedAddress : String := "8(A)"
def tyreRetreaderMonthlyReports : Bool := true
def tyreRetreaderAnnualAndQuarterlyReturns : Bool := true

theorem the_inserted_retreader_paragraph_distinguishes_monthly_information_from_returns :
    tyreRetreaderInsertedAddress = "8(A)" ∧ tyreRetreaderMonthlyReports = true ∧
    tyreRetreaderAnnualAndQuarterlyReturns = true := by decide

def hindiTyreRelaxationRoles : List Role := [.producer, .collector, .recycler, .oilImporter]
def englishTyreRelaxationRoles : List Role := [.producer, .recycler, .retreader]

theorem the_tyre_relaxation_clause_lists_different_roles_in_hindi_and_english :
    hindiTyreRelaxationRoles.contains .oilImporter = true ∧
    hindiTyreRelaxationRoles.contains .collector = true ∧
    hindiTyreRelaxationRoles.contains .retreader = false ∧
    englishTyreRelaxationRoles.contains .retreader = true ∧
    englishTyreRelaxationRoles.contains .oilImporter = false ∧
    englishTyreRelaxationRoles.contains .collector = false := by decide

inductive ReturnKind where
  | annual | quarterly
  deriving DecidableEq, BEq

def tyreMinistryNoticeReturns : List ReturnKind := [.annual]
def tyreBoardNoticeReturns : List ReturnKind := [.annual, .quarterly]
def tyreMinistryNoticeRoles : List Role := [.producer, .recycler]
def tyreBoardNoticeRoles : List Role := [.producer, .recycler, .retreader]

theorem the_board_tyre_notice_announces_a_wider_set_of_returns_than_its_ministry_attachment :
    tyreBoardNoticeReturns.contains .quarterly = true ∧
    tyreMinistryNoticeReturns.contains .quarterly = false ∧
    tyreBoardNoticeRoles.contains .retreader = true ∧
    tyreMinistryNoticeRoles.contains .retreader = false := by decide

def purchaseCeiling (current prior marginPercent : Nat) : Nat :=
  current + prior + percentOf marginPercent current
def tyrePurchaseMarginPercent : Nat := 10
def vehiclePurchaseMarginPercent : Nat := 0

theorem the_tyre_and_elv_purchase_limits_use_different_margins :
    purchaseCeiling 1000 200 tyrePurchaseMarginPercent = 1300 ∧
    purchaseCeiling 1000 200 vehiclePurchaseMarginPercent = 1200 := by decide

def domesticTyreExampleWeightPercent : Nat := 130
def importedWasteTyreWeightPercent : Nat := 100
def neutralizedImportCredit (weightedMass weightPercent : Nat) : Nat := weightedMass * 100 / weightPercent

theorem the_tyre_importer_adjustment_normalizes_the_weightage :
    percentOf domesticTyreExampleWeightPercent 100 = 130 ∧
    percentOf importedWasteTyreWeightPercent 100 = 100 ∧
    neutralizedImportCredit 130 domesticTyreExampleWeightPercent = 100 := by decide

def oilDefinitionTargetSubdivisionKind : String := "rule"
def oilOperativeTargetSubdivisionKind : String := "sub-rule"
def oilTargetRule : Nat := 27

theorem the_used_oil_target_definition_misnames_the_subdivision_type :
    oilDefinitionTargetSubdivisionKind ≠ oilOperativeTargetSubdivisionKind ∧ oilTargetRule = 27 := by decide

def oilRuleThirtySevenPrintedSubrules : List Nat := [1, 1, 2]

theorem the_used_oil_rule_reuses_subrule_one_for_a_different_authority :
    oilRuleThirtySevenPrintedSubrules = [1, 1, 2] ∧
    oilRuleThirtySevenPrintedSubrules.length > oilRuleThirtySevenPrintedSubrules.eraseDups.length := by decide

def oilTargetObligors : List Role := [.producer, .oilImporter]
def oilThirdPartyProvisoNamedRole : Role := .producer

theorem the_importer_is_in_the_oil_target_rule_but_outside_the_proviso_wording :
    oilTargetObligors.contains .oilImporter = true ∧ oilThirdPartyProvisoNamedRole ≠ .oilImporter := by decide

def oilPurchaseCeilingNamedRole : Role := .producer
def oilQuarterlyPurchasers : List Role := [.producer, .oilImporter]
def oilProducerPurchaseMarginPercent : Nat := 10

theorem the_oil_purchase_ceiling_and_quarterly_duty_name_different_roles :
    oilPurchaseCeilingNamedRole ≠ .oilImporter ∧ oilQuarterlyPurchasers.contains .oilImporter = true ∧
    purchaseCeiling 1000 200 oilProducerPurchaseMarginPercent = 1300 := by decide

def oilRegistrableRoles : List Role := [.producer, .collector, .recycler, .oilImporter]
def oilBulkGeneratorRecipients : List Role := [.recycler, .producer, .collector]

theorem the_used_oil_bulk_generator_handover_provision_covers_a_role_outside_the_register_list :
    oilRegistrableRoles.contains .bulkGenerator = false ∧
    oilBulkGeneratorRecipients.contains .recycler = true ∧
    oilBulkGeneratorRecipients.all oilRegistrableRoles.contains = true := by decide

def ordinaryOilBulkGenerator (tonnesPerYear : Nat) : Bool := decide (100 < tonnesPerYear)

theorem the_oil_bulk_generator_threshold_requires_more_than_one_hundred_tonnes :
    ordinaryOilBulkGenerator 100 = false ∧ ordinaryOilBulkGenerator 101 = true := by decide

def oilDomesticInitialRates : List Nat := [5, 10, 20, 20, 40, 40, 50]
def usedOilImporterPercent : Nat := 100

theorem the_used_oil_domestic_target_ladder_differs_from_the_importer_rate :
    oilDomesticInitialRates.map (fun rate => percentOf rate 1000) = [50, 100, 200, 200, 400, 400, 500] ∧
    percentOf usedOilImporterPercent 1000 = 1000 := by decide

def twoYearsAfterIllustrativeDate (date : Nat) : Nat := date + 20000
def oilIllustrativeEstablishmentDate : Nat := 20240615

theorem the_oil_new_unit_clock_uses_the_end_of_the_establishment_financial_year :
    twoYearsAfterIllustrativeDate 20250331 = 20270331 ∧
    twoYearsAfterIllustrativeDate oilIllustrativeEstablishmentDate = 20260615 ∧
    twoYearsAfterIllustrativeDate 20250331 ≠ twoYearsAfterIllustrativeDate oilIllustrativeEstablishmentDate := by decide

def oilRefinedWeightPercent : Nat := 100
def oilQualifyingRecoveryWeightPercent : Nat := 25

theorem the_used_oil_certificate_table_assigns_distinct_weights_to_the_two_outputs :
    percentOf oilRefinedWeightPercent 150000 = 150000 ∧
    percentOf oilQualifyingRecoveryWeightPercent 150000 = 37500 := by decide

def oilAnnualReturnRoles : List Role := [.producer, .oilImporter, .collector, .recycler]
def oilExpressQuarterlyReturnRoles : List Role := [.collector, .recycler]

theorem the_oil_role_rules_distinguish_quarterly_purchases_from_quarterly_returns :
    oilAnnualReturnRoles.length = 4 ∧ oilExpressQuarterlyReturnRoles.length = 2 ∧
    oilQuarterlyPurchasers.contains .oilImporter = true ∧
    oilExpressQuarterlyReturnRoles.contains .oilImporter = false := by decide

def oilPortalMonths : Nat := 6
def oilStandardsMonths : Nat := 9

theorem the_used_oil_portal_and_bis_standards_have_different_outer_intervals :
    oilPortalMonths = 6 ∧ oilStandardsMonths = 9 ∧ oilPortalMonths < oilStandardsMonths := by decide

def oilMinisterialExtensionRoleList : List Role := [.producer, .recycler]
def oilReturnOriginalDate : Nat := 20260630
def oilReturnExtensionDate : Nat := 20261130

theorem the_oil_memorandum_extends_annual_returns_for_two_named_roles :
    oilMinisterialExtensionRoleList.length = 2 ∧
    oilMinisterialExtensionRoleList.contains .oilImporter = false ∧
    oilMinisterialExtensionRoleList.contains .collector = false ∧
    oilReturnOriginalDate < oilReturnExtensionDate := by decide

def printedOilPlatformSubdivision : String := "sub-paragraph"
def actualOilPlatformSubdivision : String := "sub-rule"

theorem the_oil_platform_instruction_calls_the_existing_sub_rule_a_sub_paragraph :
    printedOilPlatformSubdivision ≠ actualOilPlatformSubdivision := by decide

def marketFloorPercent : Nat := 30
def marketCeilingPercent : Nat := 100
def printedCompensationAddresses : List String := ["Schedule IX paragraph 10", "rule 39", "rule 60"]

theorem the_three_market_bands_use_common_rates_and_separate_compensation_addresses :
    percentOf marketFloorPercent 200 = 60 ∧ percentOf marketCeilingPercent 200 = 200 ∧
    printedCompensationAddresses.eraseDups.length = 3 := by decide

def oilProsecutionFormerAddress : String := "rule 40"
def tyreProsecutionFormerAddress : String := "Schedule IX paragraph 11"
def novemberPenaltySubstitutions : List String := ["rule 40", "Schedule IX paragraph 11"]
def newEnvironmentalPenaltySection : Nat := 15

theorem the_2024_penalty_instrument_replaces_both_former_prosecution_clauses :
    novemberPenaltySubstitutions.contains oilProsecutionFormerAddress = true ∧
    novemberPenaltySubstitutions.contains tyreProsecutionFormerAddress = true ∧
    newEnvironmentalPenaltySection = 15 := by decide

def marchOilDelayedInstructions : List Nat := [6, 7]
def marchHazardousElectronicDate : Nat := 20240313
def usedOilAprilStart : Nat := 20240401

theorem the_march_amendment_delays_its_two_used_oil_changes_to_the_chapter_start :
    marchOilDelayedInstructions = [6, 7] ∧ marchHazardousElectronicDate < usedOilAprilStart := by decide

def metalFirstContentPercent : Nat := 5
def scheduleContentMinimum (metalMass : Nat) : Nat := percentOf metalFirstContentPercent metalMass
def ruleContentMinimum (newProductMass : Nat) : Nat := percentOf metalFirstContentPercent newProductMass

theorem the_total_product_and_metal_content_bases_can_produce_different_minima :
    ruleContentMinimum 1000 = 50 ∧ scheduleContentMinimum 600 = 30 ∧
    ruleContentMinimum 1000 ≠ scheduleContentMinimum 600 := by decide

def metalStatutoryRelaxationRoles : List Role := [.producer, .collector, .refurbisher, .recycler]
def metalManufacturerFilingDates : Nat × Nat := (1031, 630)

theorem the_metal_relaxation_list_does_not_name_the_manufacturer_role :
    metalStatutoryRelaxationRoles.contains .manufacturer = false ∧
    metalStatutoryRelaxationRoles.contains .producer = true ∧ metalManufacturerFilingDates = (1031, 630) := by decide

def metalMotorRecyclingListExcludesAutoGrade : Bool := true
def metalMotorRefurbishmentListExcludesAutoGrade : Bool := false

theorem the_two_metal_product_lists_use_different_motor_grade_wording :
    metalMotorRecyclingListExcludesAutoGrade ≠ metalMotorRefurbishmentListExcludesAutoGrade := by decide

def proposedMetalStart : Nat := 20250401
def enactedMetalStart : Nat := 20260401

theorem the_first_metal_commencement_date_moved_by_one_year_after_consultation :
    proposedMetalStart + 10000 = enactedMetalStart := by decide

def firstMetalRecyclingRates : List Nat := [10, 10, 30, 30, 50, 50, 75]
def metalWasteImportPercent : Nat := 100

theorem the_metal_producer_ramp_and_used_import_rate_differ_for_the_same_mass :
    firstMetalRecyclingRates.map (fun rate => percentOf rate 1000) = [100, 100, 300, 300, 500, 500, 750] ∧
    percentOf metalWasteImportPercent 1000 = 1000 := by decide

def metalLifeBasedBaseYear (targetYear prescribedLife : Nat) : Nat := targetYear - prescribedLife

theorem the_metal_baseline_changes_with_the_prescribed_product_life :
    metalLifeBasedBaseYear 2026 6 = 2020 ∧ metalLifeBasedBaseYear 2026 10 = 2016 ∧
    metalLifeBasedBaseYear 2026 6 ≠ metalLifeBasedBaseYear 2026 10 := by decide

def draftMetalPurchaseWindowsPerYear : Nat := 4
def enactedMetalPurchaseWindowsPerYear : Nat := 2

theorem the_enacted_metal_purchase_interval_is_longer_than_the_drafts :
    draftMetalPurchaseWindowsPerYear = enactedMetalPurchaseWindowsPerYear * 2 := by decide

def metalDeferredShareAddedBack : Nat := 75

theorem the_metal_refurbishment_rule_returns_three_quarters_of_the_deferred_mass :
    percentOf metalDeferredShareAddedBack 1000 = 750 ∧
    1000 - percentOf metalDeferredShareAddedBack 1000 = 250 := by decide

def metalExemptionBasis (statutory technical : Bool) : Bool := statutory || technical
def metalExemptionApplies (statutory technical boardGranted : Bool) : Bool :=
  metalExemptionBasis statutory technical && boardGranted

theorem the_metal_content_exemption_requires_a_qualifying_basis_and_a_grant :
    metalExemptionApplies true false true = true ∧ metalExemptionApplies false true true = true ∧
    metalExemptionApplies true true false = false ∧ metalExemptionApplies false false true = false := by decide

def metalPortalFunctionalMonths : Nat := 6
def metalBISStandardsMonths : Nat := 6
def metalHalfReturnMonthDay : Nat := 1031

theorem the_metal_portal_and_standards_intervals_coincide_before_the_october_filing_date :
    metalPortalFunctionalMonths = 6 ∧ metalPortalFunctionalMonths = metalBISStandardsMonths ∧
    (4 + metalPortalFunctionalMonths) * 100 + 1 < metalHalfReturnMonthDay := by decide

def lastPrintedMetalContentFinancialYear : Nat := 2031
def printedContentContinuingRow : Bool := false
def printedRecyclingContinuingRow : Bool := true

theorem the_metal_content_table_stops_at_an_explicit_year_while_the_recycling_table_continues :
    lastPrintedMetalContentFinancialYear = 2031 ∧ printedContentContinuingRow ≠ printedRecyclingContinuingRow := by decide

def lastPrintedAluminiumContentRate : Nat := 10
def lastPrintedCopperContentRate : Nat := 20
def lastPrintedZincContentRate : Nat := 25

theorem the_last_printed_metal_content_column_assigns_three_different_rates :
    [lastPrintedAluminiumContentRate, lastPrintedCopperContentRate, lastPrintedZincContentRate].map
      (fun rate => percentOf rate 1000) = [100, 200, 250] := by decide

def ordinaryMetalBulkConsumer (tonnes : Nat) : Bool := decide (1000 ≤ tonnes)
def metalBusinessRegister : List Role := [.manufacturer, .producer, .collector, .refurbisher, .recycler]

theorem the_metal_bulk_threshold_and_the_five_registration_capacities_are_distinct :
    ordinaryMetalBulkConsumer 999 = false ∧ ordinaryMetalBulkConsumer 1000 = true ∧
    metalBusinessRegister.length = 5 ∧ metalBusinessRegister.contains .manufacturer = true := by decide

def metalCompensationPotentialRepaymentRoles : List Role :=
  [.manufacturer, .producer, .collector, .refurbisher, .recycler]
def metalAfterThirdYearNamedRole : Role := .producer

theorem the_metal_refund_cutoff_names_one_of_the_roles_in_its_opening :
    metalCompensationPotentialRepaymentRoles.length = 5 ∧
    metalCompensationPotentialRepaymentRoles.contains metalAfterThirdYearNamedRole = true ∧
    metalAfterThirdYearNamedRole ≠ .manufacturer := by decide

def hazardousDepositionCrossReferenceYear : Nat := 2016
def replacementSolidWasteRulesYear : Nat := 2026
def replacementSolidWasteRetainsCentreFunction : Bool := true

theorem the_hazardous_deposition_definition_still_names_the_superseded_solid_waste_rules :
    hazardousDepositionCrossReferenceYear < replacementSolidWasteRulesYear ∧
    replacementSolidWasteRetainsCentreFunction = true := by decide

def brineSourceAddress : String := "Schedule I 16.3"
def deletedHazardousScheduleAddresses : List String := ["Schedule I 16.3"]

theorem the_2026_gazette_deletes_the_named_brine_entry_only_at_its_schedule_address :
    deletedHazardousScheduleAddresses.contains brineSourceAddress = true ∧
    deletedHazardousScheduleAddresses.contains "Schedule II" = false := by decide

def smallGeneratorStorageExtensionLimit (annualTonnes : Nat) : Option Nat :=
  if annualTonnes < 5 then some 365 else if annualTonnes ≤ 10 then some 180 else none
def ordinaryHazardousStorageDays : Nat := 90

theorem the_small_generator_storage_extensions_are_distinct_from_the_ordinary_period :
    smallGeneratorStorageExtensionLimit 4 = some 365 ∧ smallGeneratorStorageExtensionLimit 6 = some 180 ∧
    ordinaryHazardousStorageDays = 90 := by decide

def routineWasteAuthorizationMonths : Nat := 1
def routineWasteTimingApplies (routine withinConsentedCapacity : Bool) : Bool :=
  routine && withinConsentedCapacity

theorem form_two_distinguishes_routine_updates_from_sporadic_waste :
    routineWasteAuthorizationMonths = 1 ∧
    routineWasteTimingApplies true true = true ∧ routineWasteTimingApplies false true = false ∧
    routineWasteTimingApplies true false = false := by decide

def polysiloxaneAddedDestination : String := "Schedule III Part B, B3011"
def polysiloxaneRemovedDestination : String := "Schedule VI, B3011"
def polysiloxaneQualifyingInputs : List String := ["post-industrial", "pre-consumer"]

theorem the_polysiloxane_change_has_distinct_schedule_addresses_and_named_input_classes :
    polysiloxaneAddedDestination ≠ polysiloxaneRemovedDestination ∧
    polysiloxaneQualifyingInputs.contains "post-industrial" = true ∧
    polysiloxaneQualifyingInputs.contains "post-consumer" = false := by decide

end IndiaTyreUsedOilAndMetal
