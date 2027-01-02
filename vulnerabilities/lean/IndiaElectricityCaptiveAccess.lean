import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaElectricityCaptiveAccess

-- Dates are ordered using YYYYMMDD. Consumption examples use percentages
-- or identify the finer units needed to represent the published figures.
private def amendmentPublished : Nat := 20260314
private def newProportionalCapStarts : Nat := 20260401

theorem the_excess_surcharge_proviso_precedes_the_new_cap :
    amendmentPublished ≤ 20260325 ∧ 20260325 < newProportionalCapStarts := by
  decide

private def exemptOwnershipPercent : Nat := 26
private def exampleThreeOwnerPercent : Nat := 30
private def exampleThreeConsumptionBasisPoints : Nat := 8000
private def exampleThreeCapBasisPoints : Nat := 5820

theorem the_large_owner_example_passes_the_exception_and_exceeds_the_raw_cap :
    exemptOwnershipPercent ≤ exampleThreeOwnerPercent ∧
    exampleThreeCapBasisPoints < exampleThreeConsumptionBasisPoints := by
  decide

private def minimumOwnershipPercent : Nat := 26
private def minimumConsumptionPercent : Nat := 51

private def captivePlantMeetsThresholds (ownership consumption : Nat) : Bool :=
  decide (minimumOwnershipPercent ≤ ownership) && decide (minimumConsumptionPercent ≤ consumption)

private def wholePlantConsumptionTrigger (consumption : Nat) : Bool :=
  decide (consumption < minimumConsumptionPercent)

theorem ownership_failure_can_fall_outside_the_express_consumption_trigger :
    captivePlantMeetsThresholds 25 60 = false ∧ wholePlantConsumptionTrigger 60 = false := by
  exact ⟨rfl, rfl⟩

private def exampleOneTotalCaptiveOwnership : Nat := 30
private def exampleOneTotalConsumption : Nat := 70
private def exampleOneUserBOwnership : Nat := 10
private def exampleOneUserBConsumption : Nat := 28

theorem example_one_user_b_exceeds_the_stated_proportionate_limit :
    exampleOneTotalConsumption * exampleOneUserBOwnership <
    exampleOneUserBConsumption * exampleOneTotalCaptiveOwnership := by
  decide

private def newVerificationStarts : Nat := 20260401
private def firstPublicInterstateDraft : Nat := 20260601
private def revisedPrepublicationConsultation : Nat := 20261023

theorem interstate_declaration_protection_predates_the_public_draft :
    newVerificationStarts < firstPublicInterstateDraft ∧
    firstPublicInterstateDraft < revisedPrepublicationConsultation := by
  decide

private inductive Verifier where
  | centralElectricityAuthority
  | nationalLoadDespatchCentre
  deriving DecidableEq

private def gujaratPrintedInterstateVerifier : Verifier := .centralElectricityAuthority

private def nationalInterstateVerifier (financialYearStart : Nat) : Verifier :=
  if financialYearStart < 2026 then .centralElectricityAuthority else .nationalLoadDespatchCentre

theorem the_gujarat_text_names_the_old_interstate_verifier_for_the_new_year :
    gujaratPrintedInterstateVerifier = nationalInterstateVerifier 2025 ∧
    gujaratPrintedInterstateVerifier ≠ nationalInterstateVerifier 2026 := by
  decide

private def exampleTwoUserAConsumptionTenths : Nat := 200
private def exampleTwoUserAProportionateTenths : Nat := 255
private def oldBandLowerBoundPercent : Nat := 90

theorem example_two_passes_the_collective_test_and_misses_the_old_individual_floor :
    captivePlantMeetsThresholds 30 (20 + 28 + 3) = true ∧
    exampleTwoUserAConsumptionTenths * 100 <
      exampleTwoUserAProportionateTenths * oldBandLowerBoundPercent := by
  decide

private def mpProcedureEnd : Nat := 20260312
private def mpDesignatedAuthorityEnd : Nat := 20260331
private def mpAmendmentPublished : Nat := 20260529

theorem the_madhya_pradesh_expiry_was_published_after_both_cutoffs :
    mpProcedureEnd < 20260325 ∧ 20260325 < mpDesignatedAuthorityEnd ∧
    mpDesignatedAuthorityEnd < mpAmendmentPublished := by
  decide

private def lastRequestedMeterDataDay : Nat := 20250331
private def recordedGrossGenerationMeterInstallation : Nat := 20250510

theorem the_historical_meter_data_period_ends_before_installation :
    lastRequestedMeterDataDay < recordedGrossGenerationMeterInstallation := by
  decide

private def minimumGreenOpenAccessLoad : Nat := 100

private def eligibleAggregatedLoad (totalLoad : Nat) (withinRequiredArea : Bool) : Bool :=
  decide (minimumGreenOpenAccessLoad ≤ totalLoad) && withinRequiredArea

private def exampleConnectionsShareALicensee : Bool := true
private def exampleConnectionsShareADivision : Bool := false

theorem delhi_and_central_aggregation_differ_across_divisions :
    eligibleAggregatedLoad (60 + 50) exampleConnectionsShareALicensee = true ∧
    eligibleAggregatedLoad (60 + 50) exampleConnectionsShareADivision = false := by
  exact ⟨rfl, rfl⟩

private inductive Surcharge where
  | crossSubsidy
  | additional
  deriving DecidableEq

private def chargeNamedInSection42Four : Surcharge := .additional
private def chargeNamedInRegulation19Opening : Surcharge := .crossSubsidy

theorem the_territory_additional_surcharge_rule_opens_with_the_other_charge :
    chargeNamedInRegulation19Opening ≠ chargeNamedInSection42Four := by
  decide

private def replacementBankingRegulationGazetteDate : Nat := 20260819
private def replacementBankingRegulationSignatureDate : Nat := 20260821
private def replacementBankingRateStarts : Nat := 20260901

theorem the_banking_rate_publication_cutoff_can_precede_the_new_rate :
    replacementBankingRegulationGazetteDate < 20260825 ∧
    replacementBankingRegulationSignatureDate < 20260825 ∧ 20260825 < replacementBankingRateStarts := by
  decide

private def publishedNetBankingCost (revenue cost : Int) : Int := revenue - cost
private def ordinaryNetCost (revenue cost : Int) : Int := cost - revenue

theorem the_banking_cost_and_revenue_differences_have_opposite_signs :
    publishedNetBankingCost 20 50 < 0 ∧ 0 < ordinaryNetCost 20 50 := by
  decide

private def bankedEnergyInMonth : Nat := 12
private def lapsedEnergyInMonth : Nat := 12

theorem a_banking_month_with_all_credits_lapsed_has_zero_denominator :
    0 < bankedEnergyInMonth ∧ bankedEnergyInMonth - lapsedEnergyInMonth = 0 := by
  decide

private inductive FilingBody where
  | distributionLicensee
  | stateLoadDespatchCentre
  deriving DecidableEq

private def meritOrderFilingBody : FilingBody := .stateLoadDespatchCentre
private def formF8AffidavitBody : FilingBody := .distributionLicensee

theorem the_despatch_centre_filing_has_no_matching_signer_in_form_f8 :
    meritOrderFilingBody ≠ formF8AffidavitBody := by
  decide

private def consumerCodeInstructionParagraph : Nat := 4
private def consumerCodeCitationInForm : Nat := 5
private def nilReturnParagraph : Nat := 5

theorem the_consumer_code_form_points_to_the_nil_return_paragraph :
    consumerCodeCitationInForm = nilReturnParagraph ∧
    consumerCodeCitationInForm ≠ consumerCodeInstructionParagraph := by
  decide

private def sameRecordedValue (entered recorded : Option Nat) : Prop :=
  entered = recorded

private def numericCellIsFilled (entered : Option Nat) : Prop :=
  entered.isSome = true

theorem no_recorded_meter_value_can_fill_a_required_numeric_cell (entered : Option Nat) :
    ¬ (sameRecordedValue entered none ∧ numericCellIsFilled entered) := by
  intro ⟨recorded, filled⟩
  change entered = none at recorded
  subst entered
  change false = true at filled
  cases filled

private def thirdQuarterOrdinaryDueDate : Nat := 20261030
private def bankingDataGuidelinesPublished : Nat := 20261117

theorem the_third_quarter_due_date_precedes_the_first_guidelines :
    thirdQuarterOrdinaryDueDate < bankingDataGuidelinesPublished := by
  decide

private def gujaratRegisterFifthAmendmentYear : Nat := 2016
private def gujaratGazetteFifthAmendmentYear : Nat := 2026

theorem the_gujarat_registry_and_gazette_give_different_notification_years :
    gujaratRegisterFifthAmendmentYear ≠ gujaratGazetteFifthAmendmentYear := by
  decide

private def exampleSlotCount : Nat := 2
private def singleMonthlyBankedEnergy : Nat := 10 - 2

theorem the_nested_banking_denominator_can_double_count_the_monthly_sum :
    singleMonthlyBankedEnergy = 8 ∧ exampleSlotCount * singleMonthlyBankedEnergy = 16 := by
  decide

end Legal.IndiaElectricityCaptiveAccess
