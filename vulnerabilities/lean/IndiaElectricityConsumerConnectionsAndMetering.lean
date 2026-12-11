import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaElectricityConsumerConnectionsAndMetering

private def securityExcludedByPrepayment (prepaymentAccepted energyChargeSecurity : Bool) : Prop :=
  prepaymentAccepted = true ∧ energyChargeSecurity = true

theorem the_prepayment_security_exception_identifies_energy_charges_as_its_scope :
    securityExcludedByPrepayment true true ∧ ¬ securityExcludedByPrepayment true false := by
  unfold securityExcludedByPrepayment
  decide

private def noticeSatisfiesSection56 (written : Bool) (clearDays : Nat) : Prop :=
  written = true ∧ 15 ≤ clearDays

theorem the_nonpayment_notice_requires_writing_and_at_least_fifteen_clear_days :
    noticeSatisfiesSection56 true 15 ∧ ¬ noticeSatisfiesSection56 true 14 ∧
    ¬ noticeSatisfiesSection56 false 15 := by
  unfold noticeSatisfiesSection56
  decide

private def depositPreservesSupplyDuringDispute
    (underProtest pending : Bool) (claimed averageBased deposit : Nat) : Prop :=
  underProtest = true ∧ pending = true ∧ deposit = min claimed averageBased

theorem the_pending_dispute_deposit_uses_the_lesser_amount_and_requires_protest :
    depositPreservesSupplyDuringDispute true true 900 500 500 ∧
    depositPreservesSupplyDuringDispute true true 400 500 400 ∧
    ¬ depositPreservesSupplyDuringDispute false true 900 500 500 := by
  unfold depositPreservesSupplyDuringDispute
  decide

private def periodSinceFirstDemand (billedMonth comparisonMonth : Nat) : Nat :=
  comparisonMonth - billedMonth

theorem measuring_from_consumption_can_put_an_amount_on_the_wrong_side_of_two_years :
    24 < periodSinceFirstDemand 0 30 ∧ periodSinceFirstDemand 20 30 < 24 := by
  decide

private def section56AgeBarApplies (overTwoYears shownContinuously : Bool) : Prop :=
  overTwoYears = true ∧ shownContinuously = false

theorem the_section56_age_bar_has_a_separate_continuous_arrears_condition :
    section56AgeBarApplies true false ∧ ¬ section56AgeBarApplies true true ∧
    ¬ section56AgeBarApplies false false := by
  unfold section56AgeBarApplies
  decide

private def section56GovernsRecoveryRoute (usesDisconnection : Bool) : Prop :=
  usesDisconnection = true

theorem the_section56_disconnection_bar_does_not_decide_the_civil_recovery_route :
    section56GovernsRecoveryRoute true ∧ ¬ section56GovernsRecoveryRoute false := by
  unfold section56GovernsRecoveryRoute
  decide

private def satisfiesSamePremisesConditionForReconnection (samePremises : Bool) : Prop :=
  samePremises = true

theorem the_same_consumer_at_a_different_premises_does_not_satisfy_the_reconnection_condition :
    satisfiesSamePremisesConditionForReconnection true ∧
    ¬ satisfiesSamePremisesConditionForReconnection false := by
  unfold satisfiesSamePremisesConditionForReconnection
  decide

private def gujaratNewOwnerArrearsClauseApplies (freshApplicationYear : Nat) : Prop :=
  2010 ≤ freshApplicationYear

theorem the_later_gujarat_condition_does_not_supply_the_rule_for_the_2006_fresh_application :
    ¬ gujaratNewOwnerArrearsClauseApplies 2006 ∧ gujaratNewOwnerArrearsClauseApplies 2011 := by
  unfold gujaratNewOwnerArrearsClauseApplies
  decide

private inductive ConnectionArea where
  | metropolitan
  | otherMunicipal
  | rural

private def originalConnectionLimit : ConnectionArea → Nat
  | .metropolitan => 7
  | .otherMunicipal => 15
  | .rural => 30

private def connectionLimit2024 : ConnectionArea → Nat
  | .metropolitan => 3
  | .otherMunicipal => 7
  | .rural => 15

theorem the_2024_amendment_reduces_the_three_ordinary_connection_ceilings :
    connectionLimit2024 .metropolitan < originalConnectionLimit .metropolitan ∧
    connectionLimit2024 .otherMunicipal < originalConnectionLimit .otherMunicipal ∧
    connectionLimit2024 .rural < originalConnectionLimit .rural := by
  decide

private def ruralConnectionLimit2024 (listedHillyState : Bool) : Nat :=
  if listedHillyState then 30 else connectionLimit2024 .rural

theorem the_thirty_day_hilly_proviso_is_distinct_from_the_ordinary_rural_limit :
    ruralConnectionLimit2024 true = 30 ∧ ruralConnectionLimit2024 false = 15 := by
  decide

private def worksRouteWithinLimit (needsExtensionOrSubstation : Bool) (elapsedDays : Nat) : Prop :=
  needsExtensionOrSubstation = true ∧ elapsedDays ≤ 90

theorem the_ninety_day_works_route_depends_on_the_need_for_extension_or_a_substation :
    worksRouteWithinLimit true 90 ∧ ¬ worksRouteWithinLimit true 91 ∧
    ¬ worksRouteWithinLimit false 90 := by
  unfold worksRouteWithinLimit
  decide

private def ownersPreferIndividualByMajority (individualVotes ownerCount : Nat) : Prop :=
  2 * individualVotes > ownerCount

theorem an_evenly_divided_ballot_does_not_trigger_the_individual_connection_proviso :
    ¬ ownersPreferIndividualByMajority 50 100 ∧ ownersPreferIndividualByMajority 51 100 := by
  unfold ownersPreferIndividualByMajority
  decide

private def associationResponsibleForMeteringAndBilling (singlePointConnection : Bool) : Prop :=
  singlePointConnection = true

private def associationBillStreams : Nat := 3

theorem separate_association_billing_uses_three_streams_and_responsibility_follows_connection_type :
    associationBillStreams = 3 ∧ associationResponsibleForMeteringAndBilling true ∧
    ¬ associationResponsibleForMeteringAndBilling false := by
  unfold associationResponsibleForMeteringAndBilling
  decide

private def evSeparateConnectionLimit (area : ConnectionArea) : Nat :=
  connectionLimit2024 area

theorem the_ev_connection_rule_reuses_the_rule_four_connection_timeline :
    evSeparateConnectionLimit .metropolitan = 3 ∧ evSeparateConnectionLimit .rural = 15 := by
  decide

private def additionalMeterRequired (readingMismatchComplaint : Bool) : Prop :=
  readingMismatchComplaint = true

private def testingDeadlineDays : Nat := 30
private def additionalMeterDeadlineDays : Nat := 5
private def additionalMeterMinimumMonths : Nat := 3

theorem the_reading_mismatch_complaint_has_the_earlier_additional_meter_deadline :
    additionalMeterRequired true ∧ ¬ additionalMeterRequired false ∧
    additionalMeterDeadlineDays < testingDeadlineDays ∧ additionalMeterMinimumMonths = 3 := by
  unfold additionalMeterRequired
  decide

private def solarExemptFromFeasibility (capacityKw : Nat) : Prop := capacityKw ≤ 10
private def solarDefaultStrengtheningInArr (capacityKw : Nat) : Prop := capacityKw ≤ 5

theorem a_solar_project_can_be_deemed_accepted_without_falling_in_the_default_strengthening_band :
    solarExemptFromFeasibility 8 ∧ ¬ solarDefaultStrengtheningInArr 8 ∧
    solarDefaultStrengtheningInArr 5 := by
  unfold solarExemptFromFeasibility solarDefaultStrengtheningInArr
  decide

private def solarFeasibilityDeadline (applicationDay : Nat) : Nat := applicationDay + 15
private def solarCommissioningDeadline (installationCertificateDay : Nat) : Nat :=
  installationCertificateDay + 15

theorem the_two_solar_fifteen_day_periods_start_at_different_steps :
    solarFeasibilityDeadline 0 = 15 ∧ solarCommissioningDeadline 25 = 40 := by
  decide

private def nationalNetMeteringFallbackCovers
    (stateAlreadyProvidesArrangement : Bool) (sanctionedLoad newLoad : Nat) : Prop :=
  stateAlreadyProvidesArrangement = false ∧ newLoad ≤ min sanctionedLoad 500

theorem the_2021_net_metering_fallback_uses_the_lower_limit_and_depends_on_state_regulations :
    nationalNetMeteringFallbackCovers false 200 200 ∧
    ¬ nationalNetMeteringFallbackCovers false 200 201 ∧
    ¬ nationalNetMeteringFallbackCovers true 200 200 ∧
    ¬ nationalNetMeteringFallbackCovers false 800 501 := by
  unfold nationalNetMeteringFallbackCovers
  decide

private def temporaryConnectionLimitHours (augmentationRequired : Bool) : Nat :=
  if augmentationRequired then 7 * 24 else 48

theorem the_2022_temporary_connection_rule_distinguishes_whether_augmentation_is_needed :
    temporaryConnectionLimitHours false = 48 ∧ temporaryConnectionLimitHours true = 168 := by
  decide

-- Calendar dates are encoded as YYYYMMDD.
private def todLatestScheduledDate (commercialOrIndustrial agricultural : Bool)
    (maximumDemandKw : Nat) : Option Nat :=
  if agricultural then none
  else if commercialOrIndustrial && maximumDemandKw > 10 then some 20240401
  else some 20250401

theorem the_enacted_time_of_day_schedule_has_different_sector_and_demand_triggers :
    todLatestScheduledDate true false 11 = some 20240401 ∧
    todLatestScheduledDate true false 10 = some 20250401 ∧
    todLatestScheduledDate false false 11 = some 20250401 ∧
    todLatestScheduledDate false true 11 = none := by
  decide

private def monthlyBillingDemand (sanctioned actual : Nat) : Nat := max sanctioned actual
private def increasedSanctionedLoadResetNeeded (exceedanceCount : Nat) : Prop :=
  3 ≤ exceedanceCount

theorem a_single_above_load_month_can_change_billing_without_triggering_the_annual_reset :
    monthlyBillingDemand 10 12 = 12 ∧ ¬ increasedSanctionedLoadResetNeeded 1 ∧
    increasedSanctionedLoadResetNeeded 3 := by
  unfold increasedSanctionedLoadResetNeeded
  decide

private def protectedFromPriorPeriodSmartMeterPenalty
    (periodBeforeInstallation smartReadingBased : Bool) : Prop :=
  periodBeforeInstallation = true ∧ smartReadingBased = true

theorem the_smart_meter_maximum_demand_penalty_protection_covers_the_preinstallation_period :
    protectedFromPriorPeriodSmartMeterPenalty true true ∧
    ¬ protectedFromPriorPeriodSmartMeterPenalty false true := by
  unfold protectedFromPriorPeriodSmartMeterPenalty
  decide

private def provisionalBillAnnualCap : Nat := 2
private def provisionalPaymentRefusalCondition (consecutiveCycles : Nat) (forceMajeure : Bool) : Prop :=
  2 < consecutiveCycles ∧ forceMajeure = false

theorem the_annual_provisional_bill_cap_and_continuing_provisional_billing_condition_are_distinct :
    provisionalBillAnnualCap = 2 ∧ ¬ provisionalPaymentRefusalCondition 2 false ∧
    provisionalPaymentRefusalCondition 3 false ∧ ¬ provisionalPaymentRefusalCondition 3 true := by
  unfold provisionalPaymentRefusalCondition
  decide

private def originalRule10SupplyLabel : Nat := 1
private def originalRule10OutageParametersLabel : Nat := 1
private def rule10LastOriginalLabel : Nat := 2
private def firstRule10LabelInsertedIn2022 : Nat := 3

theorem the_two_original_rule_ten_paragraphs_share_a_label_and_2022_added_later_paragraphs :
    originalRule10SupplyLabel = originalRule10OutageParametersLabel ∧
    rule10LastOriginalLabel < firstRule10LabelInsertedIn2022 := by
  decide

private def automaticCompensationTriggered (remotelyMeasurable defaultEstablished : Bool) : Prop :=
  remotelyMeasurable = true ∧ defaultEstablished = true

theorem the_automatic_compensation_requirement_depends_on_remote_measurement_and_established_default :
    automaticCompensationTriggered true true ∧ ¬ automaticCompensationTriggered false true ∧
    ¬ automaticCompensationTriggered true false := by
  unfold automaticCompensationTriggered
  decide

private def ordinarySmartMeterRuleApplies (communicationsAvailable : Bool) : Prop :=
  communicationsAvailable = true

private def prepaymentAllowedWithoutNetwork (communicationsAvailable stateAllows : Bool) : Prop :=
  communicationsAvailable = false ∧ stateAllows = true

theorem without_a_communications_network_prepayment_depends_on_state_commission_permission :
    ordinarySmartMeterRuleApplies true ∧ ¬ ordinarySmartMeterRuleApplies false ∧
    prepaymentAllowedWithoutNetwork false true ∧ ¬ prepaymentAllowedWithoutNetwork false false := by
  unfold ordinarySmartMeterRuleApplies prepaymentAllowedWithoutNetwork
  decide

private def lowVoltageOpenAccessInterfaceRule (openAccess : Bool) (voltage : Nat) : Prop :=
  openAccess = true ∧ voltage ≤ 650

theorem the_low_voltage_open_access_meter_text_includes_exactly_six_hundred_and_fifty_volts :
    lowVoltageOpenAccessInterfaceRule true 650 ∧ ¬ lowVoltageOpenAccessInterfaceRule true 651 ∧
    ¬ lowVoltageOpenAccessInterfaceRule false 650 := by
  unfold lowVoltageOpenAccessInterfaceRule
  decide

private def smartPrepaymentDailyConditionsMet (dailyReading dailyConsumerAccess : Bool) : Prop :=
  dailyReading = true ∧ dailyConsumerAccess = true

theorem daily_consumer_access_does_not_supply_the_separate_daily_smart_meter_reading :
    smartPrepaymentDailyConditionsMet true true ∧
    ¬ smartPrepaymentDailyConditionsMet false true ∧
    ¬ smartPrepaymentDailyConditionsMet true false := by
  unfold smartPrepaymentDailyConditionsMet
  decide

private def maharashtraMeterReconciliationMonths (monthsSinceLastTest : Nat) : Nat :=
  min 6 monthsSinceLastTest

theorem the_maharashtra_meter_reconciliation_uses_the_shorter_of_six_months_and_time_since_last_testing :
    maharashtraMeterReconciliationMonths 4 = 4 ∧ maharashtraMeterReconciliationMonths 9 = 6 := by
  decide

private def originalMultiCircleForumRetainsCase (pendingAtNotification : Bool) : Prop :=
  pendingAtNotification = true

theorem the_maharashtra_circle_reorganisation_preserves_the_original_forum_for_pending_cases :
    originalMultiCircleForumRetainsCase true ∧ ¬ originalMultiCircleForumRetainsCase false := by
  unfold originalMultiCircleForumRetainsCase
  decide

private def puneMarch2026Ombudsman : String := "Mumbai"
private def puneSeparateOmbudsmanRetained : Bool := false

theorem the_march_2026_notification_assigns_pune_to_mumbai_and_cancels_the_separate_pune_office :
    puneMarch2026Ombudsman = "Mumbai" ∧ puneSeparateOmbudsmanRetained = false := by
  decide

private def delhiSection142RouteNoted (grievanceOrderNotCompliedWith : Bool) : Prop :=
  grievanceOrderNotCompliedWith = true

theorem noncompliance_with_the_grievance_order_has_a_separate_delhi_enforcement_route :
    delhiSection142RouteNoted true ∧ ¬ delhiSection142RouteNoted false := by
  unfold delhiSection142RouteNoted
  decide

private def delhiCorrigendumPaymentLimit : Nat := 45
private def delhiCorrectedClauseDProvidesInterest : Bool := false
private def delhiCorrectedClauseFProvidesInterest : Bool := false

theorem the_delhi_corrigendum_keeps_a_payment_deadline_and_deletes_the_two_interest_clauses :
    delhiCorrigendumPaymentLimit = 45 ∧ delhiCorrectedClauseDProvidesInterest = false ∧
    delhiCorrectedClauseFProvidesInterest = false := by
  decide

private def delhiSpecialEvDemandNote (schemeSite : Bool) (sanctionedLoadKw : Nat) : Prop :=
  schemeSite = true ∧ sanctionedLoadKw ≤ 200

theorem the_delhi_upstream_cost_demand_note_depends_on_scheme_site_and_load :
    delhiSpecialEvDemandNote true 200 ∧ ¬ delhiSpecialEvDemandNote true 201 ∧
    ¬ delhiSpecialEvDemandNote false 200 := by
  unfold delhiSpecialEvDemandNote
  decide

private def delhiSchemeCostIncludedInOrdinaryArr : Bool := false
private def delhiSchemeSeparateAccountsRequired : Bool := true

theorem the_delhi_ev_scheme_excludes_the_cost_from_arr_and_requires_separate_accounts :
    delhiSchemeCostIncludedInOrdinaryArr = false ∧
    delhiSchemeSeparateAccountsRequired = true := by
  decide

-- The remaining premises describe the November 2026 consultation proposal.
private def reviewDate : Nat := 20261209
private def draftCommentsClose : Nat := 20261223
private def draftProposedCommencement : Nat := 20270401

theorem the_revised_draft_was_still_within_its_comment_period_on_the_review_date :
    reviewDate < draftCommentsClose ∧ draftCommentsClose < draftProposedCommencement := by
  decide

private def draftMunicipalConnectionLimit (isMetropolitan municipalCorporation : Bool) : Nat :=
  if isMetropolitan || municipalCorporation then 3 else 7

theorem the_draft_would_change_the_limit_for_a_nonmetropolitan_municipal_corporation :
    connectionLimit2024 .otherMunicipal = 7 ∧ draftMunicipalConnectionLimit false true = 3 ∧
    draftMunicipalConnectionLimit false false = 7 := by
  decide

private def draftDefaultBillingReviewTrigger (sixCycleAverage thisCycleConsumption : Nat) : Prop :=
  5 * sixCycleAverage < thisCycleConsumption ∨ 5 * thisCycleConsumption < sixCycleAverage

theorem the_draft_default_billing_flags_use_strict_upper_and_lower_bounds :
    ¬ draftDefaultBillingReviewTrigger 100 500 ∧ draftDefaultBillingReviewTrigger 100 501 ∧
    ¬ draftDefaultBillingReviewTrigger 100 20 ∧ draftDefaultBillingReviewTrigger 100 19 := by
  unfold draftDefaultBillingReviewTrigger
  decide

private def draftBillingDisputeDisconnectionProtected
    (coveredReview unresolved paysAverage : Bool) : Prop :=
  coveredReview = true ∧ unresolved = true ∧ paysAverage = true

theorem the_draft_no_disconnection_proviso_depends_on_average_payments_while_review_is_pending :
    draftBillingDisputeDisconnectionProtected true true true ∧
    ¬ draftBillingDisputeDisconnectionProtected true true false ∧
    ¬ draftBillingDisputeDisconnectionProtected true false true := by
  unfold draftBillingDisputeDisconnectionProtected
  decide

private def draftNonAgriculturalTodLatestDate (demandKw : Nat) : Nat :=
  if 10 < demandKw then 20280401 else 20290401

theorem the_draft_tod_schedule_would_change_the_enacted_deadline_for_the_compared_consumers :
    todLatestScheduledDate true false 11 = some 20240401 ∧
    draftNonAgriculturalTodLatestDate 11 = 20280401 ∧ draftNonAgriculturalTodLatestDate 10 = 20290401 := by
  decide

private def draftStorageDefaultDate : Nat := 20280401

private def draftStorageThresholdApplies
    (specifiedThreshold : Option Nat) (date capacityKw : Nat) : Prop :=
  match specifiedThreshold with
  | some threshold => draftProposedCommencement ≤ date ∧ threshold < capacityKw
  | none => draftStorageDefaultDate ≤ date ∧ 10 < capacityKw

theorem the_draft_storage_fallback_has_its_own_2028_date_and_an_exclusive_ten_kw_threshold :
    draftStorageThresholdApplies (some 5) 20270401 8 ∧
    ¬ draftStorageThresholdApplies none 20270401 11 ∧
    ¬ draftStorageThresholdApplies none 20280401 10 ∧ draftStorageThresholdApplies none 20280401 11 := by
  unfold draftStorageThresholdApplies
  decide

private def draftReInjectionAuthorised
    (sanctionedLoad injection : Nat) (licenseeAuthorisedExcess : Bool) : Prop :=
  injection ≤ sanctionedLoad ∨ licenseeAuthorisedExcess = true

theorem under_the_draft_an_installed_capacity_permission_would_not_itself_authorise_excess_injection :
    ¬ draftReInjectionAuthorised 10 11 false ∧ draftReInjectionAuthorised 10 11 true ∧
    draftReInjectionAuthorised 10 10 false := by
  unfold draftReInjectionAuthorised
  decide

private def draftCompanyForumReviewPeriodDays : Nat := 90
private def draftInitialForumDisposalCeilingDays : Nat := 45

theorem the_draft_company_forum_approach_period_is_a_different_clock_from_initial_disposal :
    draftCompanyForumReviewPeriodDays = 90 ∧ draftInitialForumDisposalCeilingDays = 45 := by
  decide

end Legal.IndiaElectricityConsumerConnectionsAndMetering
