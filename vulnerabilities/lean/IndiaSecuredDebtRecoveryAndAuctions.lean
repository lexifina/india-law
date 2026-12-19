import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaSecuredDebtRecoveryAndAuctions

private def demandStepReady (written identifiesDebt identifiesAssets discharged : Bool) (days : Nat) : Prop :=
  written = true ∧ identifiesDebt = true ∧ identifiesAssets = true ∧
  discharged = false ∧ 60 ≤ days

theorem the_written_demand_and_sixty_day_period_are_separate_enforcement_inputs :
    demandStepReady true true true false 61 ∧ ¬ demandStepReady true true true false 59 ∧
    ¬ demandStepReady true true false false 61 := by
  unfold demandStepReady
  decide

private def classificationConditionForDefault (debtSecurities npa : Bool) : Prop :=
  debtSecurities = true ∨ npa = true

theorem the_debt_securities_proviso_removes_the_npa_classification_gate_for_its_own_case :
    classificationConditionForDefault true false ∧ ¬ classificationConditionForDefault false false ∧
    classificationConditionForDefault false true := by
  unfold classificationConditionForDefault
  decide

private def formerObjectionReplyDays : Nat := 7
private def currentObjectionReplyDays : Nat := 15

theorem the_2013_substitution_changed_the_rejection_reasons_deadline_from_one_week :
    formerObjectionReplyDays < 12 ∧ 12 ≤ currentObjectionReplyDays := by
  decide

private def section17MeasureTrigger (onlyReasonsCommunicated measureTaken : Bool) : Prop :=
  onlyReasonsCommunicated = false ∧ measureTaken = true

theorem a_reply_rejecting_an_objection_alone_does_not_supply_a_section17_measure :
    ¬ section17MeasureTrigger true false ∧ section17MeasureTrigger false true := by
  unfold section17MeasureTrigger
  decide

private def creditorsAgreeByValue (supportingOutstanding totalOutstanding : Nat) : Prop :=
  60 * totalOutstanding ≤ 100 * supportingOutstanding

theorem the_sixty_percent_consortium_threshold_uses_outstanding_value :
    creditorsAgreeByValue 60 100 ∧ ¬ creditorsAgreeByValue 59 100 := by
  unfold creditorsAgreeByValue
  decide

private def registrationGateSatisfied (enforcementUnderAct registered : Bool) : Prop :=
  enforcementUnderAct = false ∨ registered = true

theorem section26d_requires_registration_for_enforcement_under_the_act :
    registrationGateSatisfied true true ∧ ¬ registrationGateSatisfied true false := by
  unfold registrationGateSatisfied
  decide

private def ordinaryRegisteredPriority (registered insolvencyPending : Bool) : Prop :=
  registered = true ∧ insolvencyPending = false

theorem during_pending_insolvency_the_section26e_priority_must_account_for_the_code :
    ordinaryRegisteredPriority true false ∧ ¬ ordinaryRegisteredPriority true true ∧
    ¬ ordinaryRegisteredPriority false false := by
  unfold ordinaryRegisteredPriority
  decide

private def nominalFinancialAssetExcluded (assetRupees : Nat) : Prop := assetRupees ≤ 100000
private def lowRemainingDebtExcluded (amountDue principalAndInterest : Nat) : Prop :=
  amountDue * 100 < principalAndInterest * 20

theorem the_two_section31_monetary_exclusions_use_different_bases_and_boundary_rules :
    nominalFinancialAssetExcluded 100000 ∧ ¬ nominalFinancialAssetExcluded 100001 ∧
    lowRemainingDebtExcluded 19 100 ∧ ¬ lowRemainingDebtExcluded 20 100 := by
  unfold nominalFinancialAssetExcluded lowRemainingDebtExcluded
  decide

private def possessionAffidavitShows
    (demandPeriodElapsed objectionsAddressed complianceStated : Bool) : Prop :=
  demandPeriodElapsed = true ∧ objectionsAddressed = true ∧ complianceStated = true

theorem an_assistance_application_needs_more_than_an_assertion_of_default :
    possessionAffidavitShows true true true ∧ ¬ possessionAffidavitShows true false true := by
  unfold possessionAffidavitShows
  decide

private def possessionOrderOrdinaryDays : Nat := 30
private def possessionOrderAggregateDays : Nat := 60
private def brightDelayAloneExtinguishesAuthority : Bool := false

theorem the_section14_time_limits_survive_without_making_late_action_void_by_itself :
    possessionOrderOrdinaryDays < possessionOrderAggregateDays ∧
    possessionOrderAggregateDays = 60 ∧ brightDelayAloneExtinguishesAuthority = false := by
  decide

private def hindonPossessionTrigger (rule8Measure physicalControl : Bool) : Prop :=
  rule8Measure = true ∧ (physicalControl = true ∨ physicalControl = false)

theorem a_rule8_possession_measure_can_be_challenged_before_physical_dispossession :
    hindonPossessionTrigger true false ∧ ¬ hindonPossessionTrigger false false := by
  unfold hindonPossessionTrigger
  decide

private def section17LocalJurisdiction (cause asset accountBranch : Bool) : Prop :=
  cause = true ∨ asset = true ∨ accountBranch = true

theorem the_section17_venue_clause_provides_three_alternative_territorial_links :
    section17LocalJurisdiction true false false ∧ section17LocalJurisdiction false true false ∧
    section17LocalJurisdiction false false true ∧ ¬ section17LocalJurisdiction false false false := by
  unfold section17LocalJurisdiction
  decide

private def section17RestorationAvailable
    (properApplicant invalidMeasure restorationRequired : Bool) : Prop :=
  properApplicant = true ∧ invalidMeasure = true ∧ restorationRequired = true

theorem invalidating_an_enforcement_measure_and_ordering_restoration_have_distinct_inputs :
    section17RestorationAvailable true true true ∧ ¬ section17RestorationAvailable true true false := by
  unfold section17RestorationAvailable
  decide

private def section17OrdinaryDisposalDays : Nat := 60
private def section17OverallPendencyMonths : Nat := 4
private def directionApplicationAvailable (overallPeriodExceeded pending : Bool) : Prop :=
  overallPeriodExceeded = true ∧ pending = true

theorem continued_pendency_past_the_four_month_period_opens_a_direction_application :
    section17OrdinaryDisposalDays = 60 ∧ section17OverallPendencyMonths = 4 ∧
    directionApplicationAvailable true true ∧ ¬ directionApplicationAvailable false true := by
  unfold directionApplicationAvailable
  decide

private def statutoryFilingWindow (startDay filedDay limit : Nat) : Prop :=
  startDay ≤ filedDay ∧ filedDay ≤ startDay + limit

theorem measuring_the_application_and_appeal_from_the_same_event_can_misstate_both_deadlines :
    ¬ statutoryFilingWindow 0 50 45 ∧ statutoryFilingWindow 70 99 30 ∧
    ¬ statutoryFilingWindow 60 99 30 := by
  unfold statutoryFilingWindow
  decide

private def sarfaesiPredepositBase (claimed determined : Nat) : Nat := min claimed determined
private def rdbPredepositBase (determinedUnderSection19 : Nat) : Nat := determinedUnderSection19

theorem the_sarfaesi_and_rdb_appeal_predeposit_formulas_use_different_debt_bases :
    sarfaesiPredepositBase 100 140 = 100 ∧ rdbPredepositBase 140 = 140 ∧
    sarfaesiPredepositBase 140 100 = 100 := by
  decide

private def rdbOrdinaryAppealAvailable (consentOrder aggrieved : Bool) : Prop :=
  consentOrder = false ∧ aggrieved = true

theorem the_rdb_consent_order_exclusion_limits_the_general_right_of_appeal :
    rdbOrdinaryAppealAvailable false true ∧ ¬ rdbOrdinaryAppealAvailable true true := by
  unfold rdbOrdinaryAppealAvailable
  decide

private def caveatLegacyReferences : List String := ["17", "17A", "18", "18B"]
private def omittedLocalRoutes : List String := ["17A", "18B"]

theorem the_caveat_text_still_names_the_two_routes_omitted_in_the_adapted_territories :
    caveatLegacyReferences.contains "17A" = true ∧ caveatLegacyReferences.contains "18B" = true ∧
    omittedLocalRoutes.contains "17A" = true ∧ omittedLocalRoutes.contains "18B" = true := by
  decide

private def rule8NamesOldJammuTransferAct : Bool := true
private def table2InitiallyListedActXLII1977 : Bool := true
private def table3ListsActXLII1977AsRepealed : Bool := true
private def table2RetentionEntrySurvives2019Order : Bool := false

theorem the_territorial_rule_reference_survives_the_removal_of_the_old_property_act_retention_entry :
    rule8NamesOldJammuTransferAct = true ∧ table2InitiallyListedActXLII1977 = true ∧
    table3ListsActXLII1977AsRepealed = true ∧ table2RetentionEntrySurvives2019Order = false := by
  decide

private def rule8PossessionPublicationDays : Nat := 7
private def firstSaleOrdinaryNoticeDays : Nat := 30

theorem the_possession_publication_clock_does_not_replace_the_first_sale_notice_clock :
    rule8PossessionPublicationDays = 7 ∧ firstSaleOrdinaryNoticeDays = 30 := by
  decide

private def reservePreparationReady (approvedValuation obtainedCreditorConsultation : Bool) : Prop :=
  approvedValuation = true ∧ obtainedCreditorConsultation = true

theorem the_sale_reserve_process_needs_a_valuation_and_creditor_consultation :
    reservePreparationReady true true ∧ ¬ reservePreparationReady true false := by
  unfold reservePreparationReady
  decide

private def compositeNoticeTreatedAsSingle (served publicised otherRequiredStepsComplete : Bool) : Prop :=
  served = true ∧ publicised = true ∧ otherRequiredStepsComplete = true

theorem simultaneous_service_and_publication_can_form_part_of_one_composite_notice :
    compositeNoticeTreatedAsSingle true true true ∧
    ¬ compositeNoticeTreatedAsSingle true true false := by
  unfold compositeNoticeTreatedAsSingle
  decide

private def lastRequiredPublicSaleNoticeStep (served affixed published : Nat) : Nat :=
  max served (max affixed published)

private def afterFirstSaleWaitingPeriod (lastStep saleDay : Nat) : Prop :=
  lastStep + firstSaleOrdinaryNoticeDays ≤ saleDay

theorem the_first_public_sale_gap_is_measured_from_the_latest_applicable_notice_step :
    lastRequiredPublicSaleNoticeStep 0 5 10 = 10 ∧
    ¬ afterFirstSaleWaitingPeriod (lastRequiredPublicSaleNoticeStep 0 5 10) 32 ∧
    afterFirstSaleWaitingPeriod (lastRequiredPublicSaleNoticeStep 0 5 10) 41 := by
  unfold afterFirstSaleWaitingPeriod
  decide

private def saleNoticeDays (earlierSaleFailed : Bool) : Nat :=
  if earlierSaleFailed then 15 else firstSaleOrdinaryNoticeDays

theorem a_subsequent_sale_after_a_failed_attempt_has_its_own_fifteen_day_minimum :
    saleNoticeDays true = 15 ∧ saleNoticeDays false = 30 := by
  decide

private def needsNewspaperNotice (publicAuctionOrPublicTender : Bool) : Prop :=
  publicAuctionOrPublicTender = true

private def privateTermsReady (termsInWriting : Bool) : Prop :=
  termsInWriting = true

theorem a_private_sale_does_not_use_the_public_newspaper_route_but_keeps_written_terms :
    ¬ needsNewspaperNotice false ∧ privateTermsReady true ∧ ¬ privateTermsReady false := by
  unfold needsNewspaperNotice privateTermsReady
  decide

private def publicSaleDisclosureComplete (shortAdvertisement detailOnCreditorWebsite : Bool) : Prop :=
  shortAdvertisement = true ∧ detailOnCreditorWebsite = true

theorem a_short_sale_advertisement_does_not_supply_the_detailed_website_disclosures :
    publicSaleDisclosureComplete true true ∧ ¬ publicSaleDisclosureComplete true false := by
  unfold publicSaleDisclosureComplete
  decide

private def tenderBeforeCutoff (tenderDay cutoffDay : Nat) : Prop := tenderDay < cutoffDay

theorem moving_the_redemption_cutoff_from_the_sale_date_can_change_the_result_for_the_same_tender :
    tenderBeforeCutoff 45 50 ∧ ¬ tenderBeforeCutoff 45 40 := by
  unfold tenderBeforeCutoff
  decide

-- Calendar dates use YYYYMMDD only for ordering dated records.
private def amendmentCommencement : Nat := 20160901
private def laterEnforcementUsesAmendedRule (actionDate : Nat) : Prop :=
  amendmentCommencement ≤ actionDate

theorem an_earlier_loan_date_does_not_determine_the_rule_for_a_later_enforcement_event :
    20080101 < amendmentCommencement ∧ laterEnforcementUsesAmendedRule 20200110 ∧
    ¬ laterEnforcementUsesAmendedRule 20160110 := by
  unfold laterEnforcementUsesAmendedRule
  decide

theorem the_rajendran_publication_analysis_can_place_redemption_after_the_first_advertisement :
    ¬ tenderBeforeCutoff 25 10 ∧
    tenderBeforeCutoff 25 (lastRequiredPublicSaleNoticeStep 12 14 10 + firstSaleOrdinaryNoticeDays) := by
  unfold tenderBeforeCutoff
  decide

private def belowReserveConfirmationReady (borrowerConsent creditorConsent : Bool) : Prop :=
  borrowerConsent = true ∧ creditorConsent = true

theorem the_below_reserve_confirmation_proviso_requires_both_consents :
    belowReserveConfirmationReady true true ∧ ¬ belowReserveConfirmationReady true false ∧
    ¬ belowReserveConfirmationReady false true := by
  unfold belowReserveConfirmationReady
  decide

private def firstDepositComplete (price earnest additional : Nat) : Prop :=
  25 * price ≤ 100 * (earnest + additional)

theorem the_twenty_five_percent_initial_deposit_includes_the_earnest_money :
    firstDepositComplete 100 10 15 ∧ ¬ firstDepositComplete 100 0 15 := by
  unfold firstDepositComplete
  decide

private def ordinaryBalanceTimely (confirmationDay paymentDay : Nat) : Prop :=
  statutoryFilingWindow confirmationDay paymentDay 15

private def writtenExtensionValid (written : Bool) (periodMonths : Nat) : Prop :=
  written = true ∧ periodMonths ≤ 3

theorem the_balance_clock_starts_at_confirmation_and_the_current_extension_needs_writing_and_a_cap :
    ordinaryBalanceTimely 5 19 ∧ ¬ ordinaryBalanceTimely 0 19 ∧
    writtenExtensionValid true 3 ∧ ¬ writtenExtensionValid false 3 ∧
    ¬ writtenExtensionValid true 4 := by
  unfold ordinaryBalanceTimely statutoryFilingWindow writtenExtensionValid
  decide

private def forfeitureConsequenceTriggered
    (defaultEstablished validAuction laterLoss : Bool) : Prop :=
  defaultEstablished = true ∧ validAuction = true ∧ (laterLoss = true ∨ laterLoss = false)

theorem statutory_forfeiture_under_rule9_does_not_turn_on_a_later_sale_loss :
    forfeitureConsequenceTriggered true true true ∧ forfeitureConsequenceTriggered true true false ∧
    ¬ forfeitureConsequenceTriggered false true false := by
  unfold forfeitureConsequenceTriggered
  decide

private def saleCertificateReady (confirmed paidComplies : Bool) : Prop :=
  confirmed = true ∧ paidComplies = true

theorem a_highest_bid_or_confirmation_alone_cannot_supply_the_certification_conditions :
    saleCertificateReady true true ∧ ¬ saleCertificateReady true false ∧ ¬ saleCertificateReady false true := by
  unfold saleCertificateReady
  decide

private def vasumathiBalanceDue : Nat := 20100326
private def vasumathiBalancePaid : Nat := 20100331
private def vasumathiWrittenExtensionShown : Bool := false

theorem the_vasumathi_balance_record_is_late_and_lacks_the_written_extension :
    vasumathiBalanceDue < vasumathiBalancePaid ∧ vasumathiWrittenExtensionShown = false := by
  decide

private def vasumathiSaleSetAside : Bool := true
private def vasumathiCondonationQuestionDecided : Bool := false

theorem the_vasumathi_sale_ruling_does_not_settle_the_condonation_question :
    vasumathiSaleSetAside = true ∧ vasumathiCondonationQuestionDecided = false := by
  decide

private def vasumathiRefundDueToAuctionPurchaser : Bool := true
private def vasumathiRestorationReady (orderedAmountPaid : Bool) : Prop :=
  orderedAmountPaid = true

theorem the_vasumathi_order_separates_bidder_restitution_from_conditional_restoration :
    vasumathiRefundDueToAuctionPurchaser = true ∧ vasumathiRestorationReady true ∧
    ¬ vasumathiRestorationReady false := by
  unfold vasumathiRestorationReady
  decide

private def saleFinalityModel (validConfirmation validPayment certificateIssued : Bool) : Prop :=
  validConfirmation = true ∧ validPayment = true ∧ certificateIssued = true

theorem the_april_2026_decision_tests_finality_in_light_of_the_missing_sale_steps :
    saleFinalityModel true true true ∧ ¬ saleFinalityModel true true false ∧
    ¬ saleFinalityModel false true false := by
  unfold saleFinalityModel
  decide

-- Lakhs of rupees, for the notified RDB jurisdiction boundary.
private def rdbOrdinaryDebtAmountQualifies (amount : Nat) : Prop := 20 ≤ amount

theorem the_rdb_notified_minimum_includes_twenty_lakh_and_excludes_nineteen :
    rdbOrdinaryDebtAmountQualifies 20 ∧ ¬ rdbOrdinaryDebtAmountQualifies 19 := by
  unfold rdbOrdinaryDebtAmountQualifies
  decide

private def electronicFilingRequiredIn2021 (debtCrore : Nat) : Prop := 100 ≤ debtCrore
private def electronicFilingRequiredUnder2025Rule (prescribedApplicantPleading : Bool) : Prop :=
  prescribedApplicantPleading = true

theorem the_earlier_hundred_crore_e_filing_trigger_is_absent_from_the_substituted_2025_rule :
    ¬ electronicFilingRequiredIn2021 50 ∧ electronicFilingRequiredIn2021 100 ∧
    electronicFilingRequiredUnder2025Rule true := by
  unfold electronicFilingRequiredIn2021 electronicFilingRequiredUnder2025Rule
  decide

private def mumbaiChairAdditionalDelhiAssignment (listedAppealOrConnected : Bool) : Prop :=
  listedAppealOrConnected = true

theorem the_2024_additional_drat_assignment_is_tied_to_listed_matters :
    mumbaiChairAdditionalDelhiAssignment true ∧ ¬ mumbaiChairAdditionalDelhiAssignment false := by
  unfold mumbaiChairAdditionalDelhiAssignment
  decide

private def mpidPriorityReferredToLargerBench : Bool := true
private def november2026ReferenceFinallySettlesPriority : Bool := false

theorem the_november_2026_mpid_reference_leaves_the_priority_question_for_a_larger_bench :
    mpidPriorityReferredToLargerBench = true ∧ november2026ReferenceFinallySettlesPriority = false := by
  decide

private def november2026ParticularTransferStayed : Bool := true
private def november2026GeneralAttachmentInvalidated : Bool := false

theorem the_interim_stay_concerns_the_particular_transfer_direction :
    november2026ParticularTransferStayed = true ∧ november2026GeneralAttachmentInvalidated = false := by
  decide

end Legal.IndiaSecuredDebtRecoveryAndAuctions
