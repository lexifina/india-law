import Lean

/-!
# Kerala building tax and repeal history

The companion report identifies the printed texts behind the inputs and
states the assumptions for each date, reference and worked example.
-/

namespace IndiaKeralaLegislativeAudit

def buildingNoticeSignedOn : Nat := 20261107
def buildingNoticePublishedOn : Nat := 20261117
def buildingDateAppointedInNotice : Nat := 20240607

theorem the_published_building_tax_notice_appoints_a_date_before_both_notice_dates :
    buildingDateAppointedInNotice < buildingNoticeSignedOn ∧
    buildingNoticeSignedOn < buildingNoticePublishedOn := by decide

def buildingDateInPinnedGazetteMetadata : Nat := 20261117

theorem the_pinned_building_tax_metadata_uses_a_different_date_from_the_notice :
    buildingDateInPinnedGazetteMetadata = buildingNoticePublishedOn ∧
    buildingDateInPinnedGazetteMetadata ≠ buildingDateAppointedInNotice := by decide

def buildingAmendmentAssent : Nat := 20240402
def buildingAmendmentGazettePublication : Nat := 20240607

theorem the_appointed_day_matches_the_parent_amendments_publication_day :
    buildingAmendmentAssent < buildingAmendmentGazettePublication ∧
    buildingAmendmentGazettePublication = buildingDateAppointedInNotice := by decide

def buildingAmendmentShortTitleYear : Nat := 2023
def buildingAmendmentActNumber : Nat × Nat := (2024, 11)
def buildingExplanatoryNoteShortTitleYear : Nat := 2024

theorem the_building_tax_explanatory_note_uses_the_act_number_year_as_the_title_year :
    buildingExplanatoryNoteShortTitleYear = buildingAmendmentActNumber.1 ∧
    buildingExplanatoryNoteShortTitleYear ≠ buildingAmendmentShortTitleYear := by decide

def originalBuildingTaxDeemedStart : Nat := 19730401
def latestAmendmentHasPrintedDeemingDate : Bool := false
def latestAmendmentRequiresGazetteAppointment : Bool := true

theorem the_principal_act_deeming_text_and_the_amendment_appointment_clause_are_distinct :
    originalBuildingTaxDeemedStart = 19730401 ∧ latestAmendmentHasPrintedDeemingDate = false ∧
    latestAmendmentRequiresGazetteAppointment = true := by decide

def englishRetainedFlatArea (areas : List Nat) : Nat := areas.sum
def malayalamRetainedFlatLargestArea (areas : List Nat) : Nat := areas.foldl max 0

theorem the_retained_flat_aggregation_and_largest_area_readings_can_differ :
    englishRetainedFlatArea [100, 160] = 260 ∧ malayalamRetainedFlatLargestArea [100, 160] = 160 ∧
    englishRetainedFlatArea [100, 160] ≠ malayalamRetainedFlatLargestArea [100, 160] := by decide

def annualWordInEnglishSectionFiveAOne : Bool := true
def annualWordInMalayalamSectionFiveAOne : Bool := false
def principalAnnualAdvanceDate : Nat := 331

theorem the_building_tax_language_versions_differ_on_express_annual_wording :
    annualWordInEnglishSectionFiveAOne ≠ annualWordInMalayalamSectionFiveAOne ∧
    principalAnnualAdvanceDate = 331 := by decide

def formerSeparateFlatClause (differentOwners jointlyFunded : Bool) : Bool :=
  differentOwners && jointlyFunded
def updatedSeparateFlatClause (differentOwners : Bool) : Bool := differentOwners

theorem the_amended_separate_flat_clause_drops_the_joint_cost_condition :
    formerSeparateFlatClause true false = false ∧ updatedSeparateFlatClause true = true ∧
    formerSeparateFlatClause true true = true := by decide

def additionalTaxAreaTenths : Nat := 2787
def draftAdditionalThreshold (area : Nat) : Bool := decide (additionalTaxAreaTenths < area)
def finalAdditionalThreshold (area : Nat) : Bool := decide (additionalTaxAreaTenths ≤ area)

theorem the_final_additional_tax_threshold_includes_the_exact_area_where_the_bill_did_not :
    draftAdditionalThreshold 2787 = false ∧ finalAdditionalThreshold 2787 = true ∧
    finalAdditionalThreshold 2786 = false := by decide

def residentialCompletionThreshold : Nat := 19990401
def meetsCompletionThreshold (date : Nat) : Bool := decide (residentialCompletionThreshold ≤ date)

theorem the_residential_completion_threshold_and_amendment_appointment_use_different_dates :
    meetsCompletionThreshold 19990331 = false ∧ meetsCompletionThreshold 19990401 = true ∧
    residentialCompletionThreshold < buildingDateAppointedInNotice := by decide

def ratePrintedInOlderBuildingTaxText : Nat := 2000
def amendedAdditionalTaxRateSchedule : Nat := 2

theorem the_updated_additional_tax_subsection_uses_a_schedule_rate_reference :
    ratePrintedInOlderBuildingTaxText = 2000 ∧ amendedAdditionalTaxRateSchedule = 2 := by decide

inductive AreaSource where
  | approvedPlan | approvedSoftware | occupancyCertificate | taxAssessment
  deriving DecidableEq, BEq

def formerPlinthSources : List AreaSource := [.approvedPlan]
def replacementPlinthSources : List AreaSource := [.approvedSoftware, .occupancyCertificate, .taxAssessment]

theorem the_new_plinth_area_clause_names_three_record_types_and_differs_from_the_plan_rule :
    formerPlinthSources.contains .approvedPlan = true ∧ replacementPlinthSources.length = 3 ∧
    replacementPlinthSources.contains .occupancyCertificate = true ∧
    replacementPlinthSources.contains .approvedPlan = false := by decide

def formerSectionSixExpressGarageProviso : Bool := true
def replacementSectionSixExpressGarageProviso : Bool := false
def sectionFiveHasSeparateGarageProviso : Bool := true

theorem the_full_section_six_substitution_differs_from_the_separate_garage_charge_clause :
    formerSectionSixExpressGarageProviso = true ∧ replacementSectionSixExpressGarageProviso = false ∧
    sectionFiveHasSeparateGarageProviso = true := by decide

inductive TaxKind where
  | building | additional
  deriving DecidableEq, BEq

def retainedFlatsTaxes : List TaxKind := [.building, .additional]
def laterSaleReassessmentTaxes : List TaxKind := [.additional]

theorem the_post_assessment_sale_clause_names_one_of_the_two_retained_flat_taxes :
    retainedFlatsTaxes.contains .building = true ∧ laterSaleReassessmentTaxes.contains .building = false ∧
    laterSaleReassessmentTaxes.contains .additional = true := by decide

def purchasedFlatAssessmentAreas (connected : Bool) (areas : List Nat) : List Nat :=
  if connected then [areas.sum] else areas

theorem the_amendment_distinguishes_interconnected_and_separate_purchases :
    purchasedFlatAssessmentAreas true [140, 160] = [300] ∧
    purchasedFlatAssessmentAreas false [140, 160] = [140, 160] := by decide

def formerCollectorInitiatedRevisionMonths : Nat := 3
def amendedCollectorInitiatedRevisionMonths : Nat := 12
def partyRevisionDays : Nat := 30

theorem the_collector_initiated_revision_window_expands_while_the_party_clock_is_separate :
    formerCollectorInitiatedRevisionMonths = 3 ∧ amendedCollectorInitiatedRevisionMonths = 12 ∧
    partyRevisionDays = 30 := by decide

def appealPrepaymentPercent : Nat := 100
def partyRevisionPrepaymentPercent : Nat := 50
def percentOf (rate amount : Nat) : Nat := rate * amount / 100

theorem the_building_tax_appeal_and_party_revision_provisions_use_different_prepayments :
    percentOf appealPrepaymentPercent 12000 = 12000 ∧
    percentOf partyRevisionPrepaymentPercent 12000 = 6000 := by decide

def governmentRevisionSourceCondition (collectorOnOwnMotion : Bool) : Bool := collectorOnOwnMotion
def governmentRevisionCommunicationDays : Nat := 60

theorem the_government_revision_clause_keys_off_a_collector_initiated_order :
    governmentRevisionSourceCondition true = true ∧ governmentRevisionSourceCondition false = false ∧
    governmentRevisionCommunicationDays = 60 := by decide

def apparentMistakeRectificationYears : Nat := 3
def statutoryEnhancementHearingRequired : Bool := true

theorem rectification_has_a_longer_clock_and_its_own_enhancement_hearing_condition :
    apparentMistakeRectificationYears * 12 > amendedCollectorInitiatedRevisionMonths ∧
    statutoryEnhancementHearingRequired = true := by decide

def oldFalseDeclarationReferences : List Nat := [7, 11]
def newFalseReturnReferences : List Nat := [7, 8]
def newFalseReturnFinePercent : Nat := 50
def oldFalseDeclarationIPCSection : Nat := 177

theorem the_false_statement_substitution_changes_the_listed_documents_and_the_sanction_formula :
    oldFalseDeclarationReferences ≠ newFalseReturnReferences ∧ oldFalseDeclarationIPCSection = 177 ∧
    percentOf newFalseReturnFinePercent 12000 = 6000 := by decide

def prosecutionGateSections : List Nat := [21, 23]
def newSectionTwentyOneExpressIPCReferral : Bool := false

theorem the_prosecution_reference_remains_after_section_twenty_one_loses_the_ipc_route :
    prosecutionGateSections.contains 21 = true ∧ prosecutionGateSections.contains 23 = true ∧
    newSectionTwentyOneExpressIPCReferral = false := by decide

def printedCompoundableProsecutionSections : List Nat := [21]

theorem the_compounding_text_has_a_separate_exception_for_the_inspection_offence :
    printedCompoundableProsecutionSections.contains 21 = true ∧
    printedCompoundableProsecutionSections.contains 23 = false ∧
    prosecutionGateSections.contains 23 = true := by decide

def lateReturnDailyCapRupees : Nat := 5
def lateReturnQuotedCap (days : Nat) : Nat := days * lateReturnDailyCapRupees

theorem late_filing_and_false_return_provisions_use_different_calculation_bases :
    lateReturnQuotedCap 10 = 50 ∧ percentOf newFalseReturnFinePercent 10000 = 5000 := by decide

def principalTaxPaymentByInstalments : Bool := true
def localCertificateOrdinaryRemittanceBasis : Nat := 100

theorem the_building_tax_payment_schedule_and_certificate_remittance_requirement_are_distinct :
    principalTaxPaymentByInstalments = true ∧ localCertificateOrdinaryRemittanceBasis = 100 := by decide

def oldBuildingDirectionAuthority : String := "Board of Revenue"
def abolitionTransferChoices : List String := ["Government", "Commissioner", "District Collector"]
def successorAssignmentRequiresGazette : Bool := true

theorem the_abolition_act_replaces_a_named_board_reference_with_a_notified_assignment :
    abolitionTransferChoices.contains oldBuildingDirectionAuthority = false ∧
    abolitionTransferChoices.length = 3 ∧ successorAssignmentRequiresGazette = true := by decide

def boardStandingOrdersSuccessorName : String := "Revenue Standing Orders"
def boardPendingProceedingContinuesByTransfer : Bool := true

theorem the_abolition_savings_distinguish_standing_orders_and_pending_proceedings :
    boardStandingOrdersSuccessorName = "Revenue Standing Orders" ∧
    boardPendingProceedingContinuesByTransfer = true := by decide

def firstRepealScheduleLastOrdinal : Nat := 105
def firstRepealActCoversPrincipalInstruments : Bool := true

theorem the_2022_schedule_counts_its_rows_and_includes_former_principal_instruments :
    firstRepealScheduleLastOrdinal = 105 ∧ firstRepealActCoversPrincipalInstruments = true := by decide

def secondRepealScheduleLastOrdinal : Nat := 110
def secondRepealActHeading : String := "Amendment Acts"

theorem the_2024_repeal_schedule_has_its_own_amendment_act_list :
    secondRepealScheduleLastOrdinal = 110 ∧ secondRepealActHeading = "Amendment Acts" ∧
    secondRepealScheduleLastOrdinal ≠ firstRepealScheduleLastOrdinal := by decide

abbrev ActNumber := Nat × Nat
def final2026RepealRoster : List ActNumber :=
  [(2009, 29), (2015, 1), (2016, 8), (2017, 13), (2018, 29)]

theorem the_2026_repeal_schedule_lists_five_distinct_amending_acts :
    final2026RepealRoster.length = 5 ∧ final2026RepealRoster.eraseDups.length = 5 ∧
    final2026RepealRoster.contains buildingAmendmentActNumber = false := by decide

def recommendationCountStatedIn2026Bill : Nat := 218

theorem the_three_enacted_printed_schedule_counts_do_not_equal_the_stated_recommendation_count :
    firstRepealScheduleLastOrdinal + secondRepealScheduleLastOrdinal = 215 ∧
    firstRepealScheduleLastOrdinal + secondRepealScheduleLastOrdinal + final2026RepealRoster.length = 220 ∧
    firstRepealScheduleLastOrdinal + secondRepealScheduleLastOrdinal + final2026RepealRoster.length ≠
      recommendationCountStatedIn2026Bill := by decide

def draft2026RepealRoster : List ActNumber :=
  [(2009, 29), (2015, 1), (2016, 8), (2017, 13), (2018, 29)]
def draftRepealingBillPublished : Nat := 20261012
def enactedRepealGazettePublished : Nat := 20261031

theorem the_final_repeal_schedule_matches_the_earlier_bill_roster :
    draft2026RepealRoster = final2026RepealRoster ∧ draftRepealingBillPublished < enactedRepealGazettePublished := by decide

def generalClausesSectionInSaving : Nat := 4
def newRepealingActExpresslySavesIncorporatedText : Bool := true
def newRepealingActExpresslyRevivesFormerLaw : Bool := false

theorem the_2026_saving_clause_preserves_incorporations_and_rules_out_revival_by_repeal :
    newRepealingActExpresslySavesIncorporatedText = true ∧
    newRepealingActExpresslyRevivesFormerLaw = false ∧ generalClausesSectionInSaving = 4 := by decide

def landConservancyAmendmentDeemedStart : Nat := 20081108
def landConservancyAmendmentPublication : Nat := 20091007
def landConservancyOrdinanceReplaced : Nat × Nat := (2009, 18)
def landConservancyAmendingActId : ActNumber := (2009, 29)

theorem the_land_conservancy_amendment_distinguishes_its_earlier_ordinance_from_the_later_repeal :
    landConservancyAmendmentDeemedStart < landConservancyAmendmentPublication ∧
    landConservancyOrdinanceReplaced ≠ landConservancyAmendingActId ∧
    final2026RepealRoster.contains landConservancyAmendingActId = true := by decide

def landConservancyPrincipalShortTitleYear : Nat := 1957
def landConservancyPrincipalActNumber : ActNumber := (1958, 8)

theorem the_land_conservancy_principal_act_has_distinct_title_and_act_number_years :
    landConservancyPrincipalShortTitleYear = 1957 ∧ landConservancyPrincipalActNumber = (1958, 8) ∧
    final2026RepealRoster.contains landConservancyPrincipalActNumber = false := by decide

def paddyAndWetlandPrincipalId : ActNumber := (2008, 28)
def paddyAndWetlandAmendmentId : ActNumber := (2018, 29)

theorem the_2026_paddy_land_repeal_names_the_2018_amendment_and_identifies_its_distinct_parent :
    final2026RepealRoster.contains paddyAndWetlandAmendmentId = true ∧
    final2026RepealRoster.contains paddyAndWetlandPrincipalId = false := by decide

def pinnedInForceDateForRepealBill : Nat := 20261012
def gazetteItemLabelIsBill : Bool := true
def finalRepealStartsAtOnce : Bool := true

theorem the_gazette_bill_metadata_date_precedes_the_published_act_that_enacts_the_repeals :
    gazetteItemLabelIsBill = true ∧ pinnedInForceDateForRepealBill = draftRepealingBillPublished ∧
    pinnedInForceDateForRepealBill < enactedRepealGazettePublished ∧ finalRepealStartsAtOnce = true := by decide

def formerElectricDutyRate : Nat := 6
def revisedElectricDutyRate : Nat := 10
def retainedElectricSalePriceThreshold : Nat := 12
def retainedElectricThresholdCurrency : String := "naye Paise"
def revisedElectricDutyCurrency : String := "paise"

theorem the_2024_electricity_duty_substitution_leaves_a_differently_named_currency_in_the_threshold :
    formerElectricDutyRate < revisedElectricDutyRate ∧ retainedElectricSalePriceThreshold = 12 ∧
    retainedElectricThresholdCurrency ≠ revisedElectricDutyCurrency := by decide

def originalFiscalTargetPeriodEnd : Nat := 20260331
def proposedFiscalDeemingStart : Nat := 20210401
def fiscalAmendmentBillPublication : Nat := 20261129
def earlierFinalYearFiscalCeilingTenths : Nat := 30
def proposedFinalYearFiscalCeilingTenths : Nat := 35

theorem the_fiscal_bill_proposes_a_higher_ceiling_for_a_period_already_ended_on_publication :
    proposedFiscalDeemingStart < originalFiscalTargetPeriodEnd ∧
    originalFiscalTargetPeriodEnd < fiscalAmendmentBillPublication ∧
    proposedFinalYearFiscalCeilingTenths - earlierFinalYearFiscalCeilingTenths = 5 := by decide

def earlierPowerSectorBorrowingLastFinancialStart : Nat := 2024
def proposedPowerSectorBorrowingLastFinancialStart : Nat := 2025
def proposedCapitalBorrowingOnlyFinancialStart : Nat := 2021

theorem the_fiscal_bill_uses_distinct_financial_year_scopes_for_two_borrowing_components :
    earlierPowerSectorBorrowingLastFinancialStart + 1 = proposedPowerSectorBorrowingLastFinancialStart ∧
    proposedCapitalBorrowingOnlyFinancialStart < proposedPowerSectorBorrowingLastFinancialStart := by decide

end IndiaKeralaLegislativeAudit
