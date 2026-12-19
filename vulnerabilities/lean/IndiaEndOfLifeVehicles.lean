import Lean

/-!
# End-of-life vehicle responsibility and facility registration

The audit supplies the source passages and assumptions for the dates,
identifiers, rules and numerical examples represented here.
-/

namespace IndiaEndOfLifeVehicles

def printedNonTransport2033Row : Nat × Nat := (2023, 2034)
def printedTransport2033Row : Nat × Nat := (2023, 2034)
def chronological2033Row : Nat × Nat := (2033, 2034)

theorem both_enacted_steel_tables_misprint_the_first_year_of_the_same_row :
    printedNonTransport2033Row = printedTransport2033Row ∧
    printedNonTransport2033Row ≠ chronological2033Row ∧
    printedTransport2033Row.2 = chronological2033Row.2 := by decide

def enactedNonTransport2031Base : Nat × Option Nat := (2011, none)
def draftNonTransport2031Base : Nat × Option Nat := (2011, some 2012)

theorem the_draft_supplies_the_second_base_year_missing_from_the_enacted_row :
    enactedNonTransport2031Base.2 = none ∧ draftNonTransport2031Base.2 = some 2012 ∧
    enactedNonTransport2031Base.1 = draftNonTransport2031Base.1 := by decide

inductive VehicleClass where
  | transport | nonTransport
  deriving DecidableEq

def relevantSteelYears (kind : VehicleClass) : Nat :=
  match kind with
  | .transport => 15
  | .nonTransport => 20
def firstYearSteelRate : Nat := 8
def percentageOf (rate amount : Nat) : Nat := rate * amount / 100

theorem the_transport_and_non_transport_targets_start_from_different_base_years :
    2025 - relevantSteelYears .transport = 2010 ∧ 2025 - relevantSteelYears .nonTransport = 2005 ∧
    percentageOf firstYearSteelRate 1000 = 80 := by decide

def steelCarryForwardPercent : Nat := 30
def steelCarryForwardYears : Nat := 4

theorem the_schedule_limits_the_share_and_horizon_of_carry_forward :
    percentageOf steelCarryForwardPercent 1000 = 300 ∧ 2025 + steelCarryForwardYears = 2029 := by decide

def collectionAlsoRequired (certificateAvailable : Bool) : Bool := !certificateAvailable

theorem the_collection_duty_in_the_schedule_turns_on_certificate_availability :
    collectionAlsoRequired false = true ∧ collectionAlsoRequired true = false := by decide

def declarationMonthDay : Nat := 430
def annualReturnMonthDay : Nat := 630
def annualReturnFinancialYear (current : Nat) : Nat := current - 1

theorem the_producer_declaration_and_annual_return_use_distinct_periods_and_deadlines :
    declarationMonthDay < annualReturnMonthDay ∧ annualReturnFinancialYear 2026 = 2025 := by decide

def gazettePublicationMonth : Nat := 1
def onlinePortalRolloutMonths : Nat := 6

theorem the_first_june_online_return_precedes_the_outer_portal_rollout_month :
    annualReturnMonthDay / 100 < gazettePublicationMonth + onlinePortalRolloutMonths ∧
    gazettePublicationMonth + onlinePortalRolloutMonths = 7 := by decide

def facilityQuarterlyDueDay : Nat := 30

theorem the_july_facility_return_uses_day_thirty_rather_than_the_month_end :
    facilityQuarterlyDueDay = 30 ∧ facilityQuarterlyDueDay < 31 := by decide

inductive PeriodKind where
  | quarter | financialYear
  deriving DecidableEq

def facilityFormThreeFilingPeriod : PeriodKind := .quarter
def facilityFormThreeVehicleCountPeriod : PeriodKind := .financialYear

theorem the_quarterly_facility_form_asks_for_vehicle_counts_by_financial_year :
    facilityFormThreeFilingPeriod ≠ facilityFormThreeVehicleCountPeriod ∧
    facilityFormThreeFilingPeriod = .quarter := by decide

def stateReportAugustDay : Nat := 30
def centralReportAugustDay : Nat := 31
def centralStateDataPublicationDays : Nat := 60

theorem one_day_separates_the_august_state_and_central_report_deadlines :
    centralReportAugustDay - stateReportAugustDay = 1 ∧ centralStateDataPublicationDays = 60 := by decide

def isBulkConsumer (ownedVehicles : Nat) (stateTransportUndertaking : Bool) : Bool :=
  decide (100 < ownedVehicles) || stateTransportUndertaking

theorem the_bulk_consumer_definition_has_a_strict_count_and_an_institutional_branch :
    isBulkConsumer 100 false = false ∧ isBulkConsumer 101 false = true ∧
    isBulkConsumer 100 true = true := by decide

inductive ScopeVehicle where
  | passengerElectric | eCart | agriculturalTractor | agriculturalTrailer | combineHarvester | powerTiller
  deriving DecidableEq, BEq

def vehicleExceptions : List ScopeVehicle :=
  [.agriculturalTractor, .agriculturalTrailer, .combineHarvester, .powerTiller]

theorem the_environmental_application_clause_separates_electric_vehicles_from_the_farm_exceptions :
    vehicleExceptions.length = 4 ∧ vehicleExceptions.contains .agriculturalTractor = true ∧
    vehicleExceptions.contains .eCart = false ∧ vehicleExceptions.contains .passengerElectric = false := by decide

def ownerDepositDays : Nat := 180
def withinDepositPeriod (elapsedSinceEndOfLife : Nat) : Bool := decide (elapsedSinceEndOfLife ≤ ownerDepositDays)

theorem the_deposit_window_is_measured_from_end_of_life_status :
    withinDepositPeriod 180 = true ∧ withinDepositPeriod 181 = false := by decide

def bulkReturnDieselAge : Nat := 10
def bulkReturnOtherListedAge : Nat := 15
def depositTriggeredByEndOfLifeStatus (hasEndOfLifeStatus : Bool) : Bool := hasEndOfLifeStatus

theorem ages_in_the_bulk_return_are_not_the_operative_deposit_trigger :
    bulkReturnDieselAge = 10 ∧ bulkReturnOtherListedAge = 15 ∧
    depositTriggeredByEndOfLifeStatus false = false ∧ depositTriggeredByEndOfLifeStatus true = true := by decide

inductive Materials where
  | steel | battery | tyre | usedOil | eWaste | plasticPackaging | otherPlastic
  deriving DecidableEq, BEq

def originalSeparateStreams : List Materials := [.battery, .tyre, .usedOil, .eWaste, .plasticPackaging]

theorem the_principal_exclusions_name_plastic_packaging_and_specific_separately_regulated_streams :
    originalSeparateStreams.contains .plasticPackaging = true ∧ originalSeparateStreams.contains .otherPlastic = false ∧
    originalSeparateStreams.contains .steel = false ∧ originalSeparateStreams.contains .battery = true := by decide

def printedFormFiveWasteRuleTitle : String := "Hazardous Wastes (Management and Handling)"
def operativeWasteRuleTitle : String := "Hazardous and Other Wastes (Management and Transboundary Movement)"

theorem the_facility_registration_form_uses_a_different_hazardous_waste_title :
    printedFormFiveWasteRuleTitle ≠ operativeWasteRuleTitle := by decide

def environmentalDeemingDays : Nat := 15
def deemedEnvironmentalRegistration (received objected : Bool) (elapsed : Nat) : Bool :=
  received && !objected && decide (environmentalDeemingDays ≤ elapsed)

theorem the_environmental_registration_deeming_requires_an_application_and_no_objection :
    deemedEnvironmentalRegistration true false 14 = false ∧
    deemedEnvironmentalRegistration true false 15 = true ∧
    deemedEnvironmentalRegistration true true 15 = false ∧
    deemedEnvironmentalRegistration false false 15 = false := by decide

def environmentalAppealFilingDays : Nat := 45
def environmentalAppealDisposalDays : Nat := 45
def facilityAppealFilingDays : Nat := 30
def facilityAppealDisposalWorkingDays : Nat := 30

theorem the_two_vehicle_registration_regimes_have_different_appeal_clocks :
    facilityAppealFilingDays < environmentalAppealFilingDays ∧
    environmentalAppealDisposalDays = 45 ∧ facilityAppealDisposalWorkingDays = 30 := by decide

def compensationOrderConditions (nonCompliance harm heard : Bool) : Bool :=
  nonCompliance && harm && heard

theorem the_vehicle_compensation_rule_conditions_include_harm_and_an_opportunity_to_be_heard :
    compensationOrderConditions true true true = true ∧
    compensationOrderConditions true false true = false ∧ compensationOrderConditions true true false = false := by decide

inductive RegulatoryBoard where
  | central | state
  deriving DecidableEq

def vehicleCompensationAuthority (producer : Bool) : RegulatoryBoard :=
  if producer then .central else .state
def vehicleCompensationRefundTiers : List Nat := [75, 60, 40]

theorem the_vehicle_compensation_rule_distinguishes_authority_and_refund_tiers :
    vehicleCompensationAuthority true = .central ∧ vehicleCompensationAuthority false = .state ∧
    vehicleCompensationRefundTiers = [75, 60, 40] := by decide

def certificateFloorPercent : Nat := 30
def certificateCeilingPercent : Nat := 100

theorem the_vehicle_certificate_price_band_references_the_same_compensation_amount :
    percentageOf certificateFloorPercent 200 = 60 ∧ percentageOf certificateCeilingPercent 200 = 200 := by decide

def eprCertificateValidityYears : Nat := 5
def formerDepositCertificateValidityYears : Nat := 2
def updatedDepositCertificateValidityYears : Nat := 3

theorem the_deposit_certificate_period_changed_without_matching_the_epr_credit_period :
    formerDepositCertificateValidityYears < updatedDepositCertificateValidityYears ∧
    updatedDepositCertificateValidityYears < eprCertificateValidityYears := by decide

def producerCreditTransferPermitted : Bool := false
def ordinaryDepositCertificateTradeable : Bool := true

theorem a_deposit_certificate_and_a_purchased_producer_credit_have_different_transfer_rules :
    producerCreditTransferPermitted = false ∧ ordinaryDepositCertificateTradeable = true := by decide

def allowedVehicleCertificatePurchase (current past : Nat) : Nat := current + past

theorem the_vehicle_certificate_purchase_limit_adds_current_and_old_obligations :
    allowedVehicleCertificatePurchase 1000 200 = 1200 ∧
    allowedVehicleCertificatePurchase 1000 0 = 1000 := by decide

def vehicleSteelCertificate (steelKg : Nat) (otherMaterialsAccounted : Bool) : Option Nat :=
  if otherMaterialsAccounted then some steelKg else none

theorem steel_sets_the_credit_weight_and_other_materials_supply_a_separate_condition :
    vehicleSteelCertificate 600 true = some 600 ∧ vehicleSteelCertificate 600 false = none := by decide

def formerOtherAutomotiveSteelEligible : Bool := true
def amendedOtherAutomotiveSteelEligible : Bool := false
def producerReturnStillListsOtherAutomotiveSteel : Bool := true

theorem the_november_eligibility_deletion_leaves_the_original_producer_return_field :
    formerOtherAutomotiveSteelEligible = true ∧ amendedOtherAutomotiveSteelEligible = false ∧
    producerReturnStillListsOtherAutomotiveSteel ≠ amendedOtherAutomotiveSteelEligible := by decide

def amendedCessationTrigger (ceasedPermanently continuesOperating : Bool) : Bool :=
  ceasedPermanently && !continuesOperating

theorem the_november_proviso_limits_the_cessation_rule_to_permanent_closure :
    amendedCessationTrigger true false = true ∧ amendedCessationTrigger false false = false ∧
    amendedCessationTrigger false true = false := by decide

def marketHistoryEarliestYear (kind : VehicleClass) (cessationYear : Nat) : Nat :=
  cessationYear - relevantSteelYears kind
def cessationDutyValuationUsesClosureDate : Bool := true

theorem the_cessation_history_uses_fifteen_or_twenty_years_and_valuation_at_closure :
    marketHistoryEarliestYear .transport 2030 = 2015 ∧ marketHistoryEarliestYear .nonTransport 2030 = 2010 ∧
    cessationDutyValuationUsesClosureDate = true := by decide

def draftFormNineFilingDate : Nat := 20260630
def finalVehicleAmendmentHeading : Nat := 20261120
def finalVehicleAmendmentElectronicDate : Nat := 20261124
def novemberIntroducedFormNine : Bool := false

theorem the_draft_form_nine_date_precedes_the_final_gazette_and_the_form_was_not_inserted :
    draftFormNineFilingDate < finalVehicleAmendmentHeading ∧
    finalVehicleAmendmentHeading < finalVehicleAmendmentElectronicDate ∧ novemberIntroducedFormNine = false := by decide

def draftRecycledSteelMinimumPercent : Nat := 10
def novemberAddsRecycledSteelMinimum : Bool := false

theorem the_final_vehicle_amendment_does_not_insert_the_draft_recycled_steel_minimum :
    draftRecycledSteelMinimumPercent = 10 ∧ novemberAddsRecycledSteelMinimum = false := by decide

def draftInsuranceRules : List String := ["8A", "8B"]
def finalAddedVehicleRules : List String := []

theorem the_insurance_company_and_regulator_rules_proposed_in_march_are_absent_from_november :
    draftInsuranceRules = ["8A", "8B"] ∧
    draftInsuranceRules.any finalAddedVehicleRules.contains = false := by decide

def originalContinuingSteelPercent : Nat := 18
def draftNonTransportSteelPercent2045 : Nat := 50
def finalChangesSchedule : Bool := false

theorem the_draft_long_term_steel_rate_increase_is_not_in_the_november_schedule :
    originalContinuingSteelPercent < draftNonTransportSteelPercent2045 ∧ finalChangesSchedule = false := by decide

def facilityOperatingDecisionDays : Nat := 60
def facilityOperatingApplicationForm : String := "1"
def facilityEnvironmentalApplicationForm : String := "5"

theorem the_transport_facility_permission_and_environmental_registration_are_separate_procedures :
    facilityOperatingDecisionDays ≠ environmentalDeemingDays ∧
    facilityOperatingApplicationForm ≠ facilityEnvironmentalApplicationForm := by decide

def facilityOperatingTermYears : Option Nat := some 10
def facilityEnvironmentalTermYears : Option Nat := none

theorem the_facility_operating_registration_has_a_fixed_term_unlike_its_environmental_registration :
    facilityOperatingTermYears = some 10 ∧ facilityEnvironmentalTermYears = none := by decide

def receiptClauseAfter2022 : Nat := 8
def draft2024ReceiptClause : Nat := 8
def enacted2024ReceiptClause : Nat := 7

theorem the_2024_enacted_receipt_amendment_points_to_the_adjoining_clause :
    draft2024ReceiptClause = receiptClauseAfter2022 ∧ enacted2024ReceiptClause ≠ receiptClauseAfter2022 := by decide

def originalMassFlowForm : Option Nat := some 3
def draftMassFlowForm : Option Nat := some 3
def final2024AuditFormNumber : Option Nat := none

theorem the_2024_final_mass_flow_audit_reference_loses_its_form_number :
    originalMassFlowForm = draftMassFlowForm ∧ final2024AuditFormNumber = none ∧
    final2024AuditFormNumber ≠ originalMassFlowForm := by decide

def nonTransferabilityRuleAddress : Nat × Nat := (7, 5)
def facilitySubruleOmitted2024 : Nat × Nat := (7, 5)

theorem the_2024_facility_amendment_omits_the_express_non_transferability_subrule :
    nonTransferabilityRuleAddress = facilitySubruleOmitted2024 ∧ facilitySubruleOmitted2024 = (7, 5) := by decide

def olderPostStartConsentMonths : Nat := 6
def revisedConsentApplicationLeadDays : Nat := 60
def consentApplicationTimingSatisfied (consentAlreadyObtained : Bool) (leadDays : Nat) : Bool :=
  consentAlreadyObtained || decide (revisedConsentApplicationLeadDays ≤ leadDays)

theorem the_replacement_facility_consent_text_includes_a_pre_operation_application_clock :
    olderPostStartConsentMonths = 6 ∧ consentApplicationTimingSatisfied false 59 = false ∧
    consentApplicationTimingSatisfied false 60 = true := by decide

def recyclingBusinessExpresslyListedAfter2025 : Bool := true
def canOperateRegisteredFacility (eligible registered : Bool) : Bool := eligible && registered

theorem expressly_including_recyclers_in_eligibility_does_not_supply_a_facility_certificate :
    recyclingBusinessExpresslyListedAfter2025 = true ∧ canOperateRegisteredFacility true false = false ∧
    canOperateRegisteredFacility true true = true := by decide

def depositCertificateTradeability (governmentOwned enforcementImpounded : Bool) : Bool :=
  !governmentOwned && !enforcementImpounded

theorem the_deposit_certificate_tradeability_exception_covers_both_named_vehicle_groups :
    depositCertificateTradeability false false = true ∧ depositCertificateTradeability true false = false ∧
    depositCertificateTradeability false true = false := by decide

def ordinaryCertificateTaxConcessionCap (kind : VehicleClass) : Nat :=
  match kind with
  | .transport => 15
  | .nonTransport => 25
def certificateTaxConcessionYears (kind : VehicleClass) : Nat :=
  match kind with
  | .transport => 8
  | .nonTransport => 15
def specialOlderVehicleCap : Nat := 50

theorem ordinary_deposit_tax_caps_and_durations_differ_by_vehicle_class :
    ordinaryCertificateTaxConcessionCap .transport = 15 ∧ ordinaryCertificateTaxConcessionCap .nonTransport = 25 ∧
    certificateTaxConcessionYears .transport = 8 ∧ certificateTaxConcessionYears .nonTransport = 15 ∧
    specialOlderVehicleCap = 50 := by decide

def parliamentFacilitiesTotal : Nat := 129
def parliamentKarnatakaFacilities : Nat := 2
def parliamentBengaluruFacilities : Nat := 1
def facilitiesAnswerObservation : Nat := 20260202

theorem the_parliamentary_operational_counts_have_nested_geographic_scope :
    parliamentBengaluruFacilities < parliamentKarnatakaFacilities ∧
    parliamentKarnatakaFacilities < parliamentFacilitiesTotal ∧ facilitiesAnswerObservation = 20260202 := by decide

def originalDelhiDirectionStart : Nat := 20250701
def julyRevisedDelhiDirectionStart : Nat := 20251101
def julyRevisedRestOfNcrStart : Nat := 20260401
def caqmAbeyanceDecisionDate : Nat := 20251017

theorem the_july_timetable_was_followed_by_abeyance_before_its_revised_delhi_date :
    originalDelhiDirectionStart < caqmAbeyanceDecisionDate ∧
    caqmAbeyanceDecisionDate < julyRevisedDelhiDirectionStart ∧
    julyRevisedDelhiDirectionStart < julyRevisedRestOfNcrStart := by decide

def ageOnlyProtectionUnderDecemberOrder (bsStage : Nat) (ageGroundOnly : Bool) : Bool :=
  decide (4 ≤ bsStage) && ageGroundOnly

theorem the_december_court_order_limits_the_specific_age_protection_by_emission_stage_and_ground :
    ageOnlyProtectionUnderDecemberOrder 3 true = false ∧ ageOnlyProtectionUnderDecemberOrder 4 true = true ∧
    ageOnlyProtectionUnderDecemberOrder 6 false = false := by decide

def caqmLongTermMeasuresConsidered : Nat := 15
def januaryCourtImplementationPlanWeeks : Nat := 4
def separateTollInstallationRecommendationMonth : Nat := 10

theorem the_january_order_sets_a_plan_clock_separate_from_the_toll_installation_horizon :
    caqmLongTermMeasuresConsidered = 15 ∧ januaryCourtImplementationPlanWeeks = 4 ∧
    separateTollInstallationRecommendationMonth = 10 := by decide

def novemberCourtResponseTopics : List String :=
  ["entry and plying", "emissions and PUC", "over-age entry", "enforcement", "coordination", "future measures"]
def novemberRequiresEndOfLifeReporting : Bool := true

theorem the_november_order_requests_reporting_on_end_of_life_among_several_topics :
    novemberCourtResponseTopics.contains "over-age entry" = true ∧
    novemberCourtResponseTopics.contains "emissions and PUC" = true ∧
    novemberCourtResponseTopics.length = 6 ∧ novemberRequiresEndOfLifeReporting = true := by decide

def formSixSpecificFoundationDocuments : List String := ["state undertaking notification", "company registration"]

theorem the_bulk_threshold_is_broader_than_the_two_foundation_document_examples :
    isBulkConsumer 101 false = true ∧ formSixSpecificFoundationDocuments.contains "other legal form" = false := by decide

def analysedFacilityAuditFinancialYearEnd : Nat := 20260331
def mayInsideThatFinancialYear : Nat := 20250531
def mayFollowingThatFinancialYear : Nat := 20260531
def auditReportRuleAfter2024 : Nat × Nat := (14, 3)

theorem the_facility_audit_deadline_words_point_to_two_different_mays_on_a_literal_reading :
    mayInsideThatFinancialYear < analysedFacilityAuditFinancialYearEnd ∧
    analysedFacilityAuditFinancialYearEnd < mayFollowingThatFinancialYear ∧ auditReportRuleAfter2024 = (14, 3) := by decide

def elvUploadRuleReference : Nat := 182
def formerRetestStatusAddress : String := "182(1A)"
def operativeEndOfLifeStatusNote : String := "189(1), Note (b)"
def elvRetestStatusRuleAfter2026 : Nat := 189
def revisedRetestRuleContainsItsFormerStatusClause : Bool := false

theorem the_upload_reference_and_the_surviving_status_clock_have_distinct_rules :
    elvUploadRuleReference ≠ elvRetestStatusRuleAfter2026 ∧
    formerRetestStatusAddress ≠ operativeEndOfLifeStatusNote ∧
    revisedRetestRuleContainsItsFormerStatusClause = false := by decide

def statusClockDays : Nat := 180
def statusClockEnd (relevantTestDay fitnessExpiryDay : Nat) : Nat :=
  max relevantTestDay fitnessExpiryDay + statusClockDays

theorem the_first_unfit_date_can_yield_an_earlier_window_than_the_last_test_date :
    statusClockEnd 40 30 = 220 ∧ statusClockEnd 20 30 = 210 ∧
    statusClockEnd 20 30 < statusClockEnd 40 30 := by decide

def initialNonTransportFitnessYears : Nat := 15
def subsequentNonTransportFitnessYears : Nat := 5
def qualifiesForInitialDeemedFitness (newVehicle nonTransport fullyBuilt : Bool) : Bool :=
  newVehicle && nonTransport && fullyBuilt

theorem the_initial_deemed_fitness_rule_has_a_fully_built_non_transport_vehicle_condition :
    qualifiesForInitialDeemedFitness true true true = true ∧
    qualifiesForInitialDeemedFitness true true false = false ∧
    qualifiesForInitialDeemedFitness true false true = false ∧
    qualifiesForInitialDeemedFitness false true true = false ∧
    initialNonTransportFitnessYears = 15 ∧ subsequentNonTransportFitnessYears = 5 := by decide

end IndiaEndOfLifeVehicles
