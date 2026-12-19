import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaStateProcurementAndTenderAppeals

private def defaultFirstAppealDays : Nat := 10
private def exampleAppealDaysInTender : Nat := 7
private def exampleFirstAppealFilingDay : Nat := 8

theorem an_eighth_day_filing_can_miss_the_states_tender_specific_first_appeal_period :
    exampleAppealDaysInTender < exampleFirstAppealFilingDay ∧
    exampleFirstAppealFilingDay ≤ defaultFirstAppealDays := by
  decide

private def firstAppealDecisionTargetDays : Nat := 30
private def secondAppealPeriodDays : Nat := 15
private def exampleReceiptOfLateOrderDay : Nat := 40
private def exampleSecondAppealDay : Nat := 50

theorem the_silence_and_order_receipt_routes_can_have_different_second_appeal_deadlines :
    firstAppealDecisionTargetDays + secondAppealPeriodDays < exampleSecondAppealDay ∧
    exampleSecondAppealDay ≤ exampleReceiptOfLateOrderDay + secondAppealPeriodDays := by
  decide

private def procurementPaused (stayOrderIssued : Bool) : Prop :=
  stayOrderIssued = true

theorem a_pending_appeal_with_an_unresolved_stay_application_leaves_procurement_unpaused :
    ¬ procurementPaused false ∧ procurementPaused true := by
  unfold procurementPaused
  decide

private inductive TenderDecision where
  | procurementNeed
  | participantLimits
  | choiceOfMethod
  | negotiations
  | cancellation
  | confidentiality
  deriving BEq

private def rajasthanExpressAppealBars : List TenderDecision :=
  [.procurementNeed, .participantLimits, .negotiations, .cancellation, .confidentiality]
private def punjabExpressAppealBars : List TenderDecision :=
  [.choiceOfMethod] ++ rajasthanExpressAppealBars

theorem punjab_expressly_adds_the_choice_of_procurement_method_to_the_appeal_bars :
    punjabExpressAppealBars.contains .choiceOfMethod = true ∧
    rajasthanExpressAppealBars.contains .choiceOfMethod = false := by
  decide

private def rajasthanFirstFee : Nat := 2500
private def rajasthanSecondFee : Nat := 10000
private def rajasthanFeesRefundableOnSuccess : Bool := false

theorem a_rajasthan_two_stage_appeal_has_twelve_thousand_five_hundred_in_nonrefundable_fees :
    rajasthanFirstFee + rajasthanSecondFee = 12500 ∧
    rajasthanFeesRefundableOnSuccess = false := by
  decide

private inductive Size where
  | microOrSmall
  | medium
  deriving BEq

private def oldRajasthanPreferenceClasses : List Size := [.microOrSmall, .medium]
private def juneRajasthanRegionalPreferenceClasses : List Size := [.microOrSmall]

theorem the_replacement_regional_share_excludes_the_old_medium_enterprise_category :
    oldRajasthanPreferenceClasses.contains .medium = true ∧
    juneRajasthanRegionalPreferenceClasses.contains .medium = false := by
  decide

private def juneInitialClassOneOutsideShare : Nat := 20
private def exampleAvailableRajasthanMseUnits : Nat := 0

theorem the_initial_award_and_available_preference_can_leave_eighty_units_unallocated :
    100 - (juneInitialClassOneOutsideShare + exampleAvailableRajasthanMseUnits) = 80 := by
  decide

private def rajasthanNondivisibleLocalPreferenceUnits : Nat := 0

theorem the_rajasthan_nondivisible_branch_has_no_regional_allotment :
    rajasthanNondivisibleLocalPreferenceUnits < 100 - juneInitialClassOneOutsideShare := by
  decide

private def nhmRule11AppliesToEarlyStage : Bool := false
private def rajasthanActRequiresInitialApproval : Bool := true
private def nhmCanIssueOrderBeforeBudgetAndSanction : Bool := false

theorem the_nhm_rule11_waiver_does_not_supply_act_approval_or_authority_to_order :
    nhmRule11AppliesToEarlyStage = false ∧
    rajasthanActRequiresInitialApproval = true ∧
    nhmCanIssueOrderBeforeBudgetAndSanction = false := by
  decide

-- Rajasthan serial 65 uses lakh rupees per case.
private def oldRajredcoLimitLakh : Nat := 50
private def amendedRajredcoLimitLakh : Nat := 100

theorem the_later_rajredco_limit_can_cover_a_case_omitted_by_the_january_edition :
    oldRajredcoLimitLakh < 75 ∧ 75 ≤ amendedRajredcoLimitLakh := by
  decide

private def assamOrdinaryPurchaseUsesChapterThree : Bool := true
private def assamSection34PurchaseUsesChapterThree : Bool := false

theorem assam_section34_withdraws_the_statutory_appeals_chapter_for_its_purchases :
    assamOrdinaryPurchaseUsesChapterThree = true ∧
    assamSection34PurchaseUsesChapterThree = false := by
  decide

private inductive GemOperator where
  | directorateGeneralOfSuppliesAndDisposal
  | specialPurposeVehicle
  deriving DecidableEq

private def assamActPrintedGemHost : GemOperator := .directorateGeneralOfSuppliesAndDisposal
private def centralGfrGemOperator : GemOperator := .specialPurposeVehicle

theorem the_assam_acts_named_marketplace_host_is_the_earlier_directorate :
    assamActPrintedGemHost ≠ centralGfrGemOperator := by
  decide

-- Tamil Nadu low-value thresholds are in lakh rupees.
private def earlierTamilNaduVehicleLimitLakh : Nat := 20
private def julyTamilNaduLimitLakh : Nat := 50
private def tamilNaduVehicleLowValue (priceLakh : Nat) : Prop :=
  priceLakh < julyTamilNaduLimitLakh
private def tamilNaduStartupLowValue (priceLakh : Nat) : Prop :=
  priceLakh ≤ julyTamilNaduLimitLakh

theorem the_tamil_nadu_vehicle_increase_still_leaves_the_exact_limit_to_the_startup_limb :
    earlierTamilNaduVehicleLimitLakh ≤ 35 ∧ tamilNaduVehicleLowValue 35 ∧
    ¬ tamilNaduVehicleLowValue 50 ∧ tamilNaduStartupLowValue 50 := by
  unfold tamilNaduVehicleLowValue tamilNaduStartupLowValue
  decide

private def tamilNaduSectionElevenAppeal (hasSectionTenOrder : Bool) : Prop :=
  hasSectionTenOrder = true

theorem a_tamil_nadu_exempt_purchase_with_no_section_ten_order_lacks_the_section_eleven_trigger :
    ¬ tamilNaduSectionElevenAppeal false ∧ tamilNaduSectionElevenAppeal true := by
  unfold tamilNaduSectionElevenAppeal
  decide

private def tamilNaduOriginalCombinedCap : Nat := 40
private def tamilNaduLaterDistinctShare : Nat := 5

theorem the_later_tamil_nadu_share_can_take_the_total_beyond_the_two_proviso_cap :
    tamilNaduOriginalCombinedCap + tamilNaduLaterDistinctShare = 45 ∧
    tamilNaduLaterDistinctShare > 0 := by
  decide

private def tamilNaduNomineeMustTender : Bool := true
private def manpowerWithinSectionSixteenBb : Bool := false

theorem nomination_of_a_tamil_nadu_manpower_agency_does_not_create_the_service_exemption :
    tamilNaduNomineeMustTender = true ∧ manpowerWithinSectionSixteenBb = false := by
  decide

private inductive ProcurementSubject where
  | specifiedResearchService
  | ordinaryVehiclePurchase
  deriving DecidableEq

private def tamilNaduBbCovers (subject : ProcurementSubject) : Prop :=
  subject = .specifiedResearchService

theorem the_gem_vehicle_clause_describes_a_purchase_outside_the_printed_bb_service_limb :
    ¬ tamilNaduBbCovers .ordinaryVehiclePurchase ∧
    tamilNaduBbCovers .specifiedResearchService := by
  unfold tamilNaduBbCovers
  decide

private def oldKarnatakaAppealDays : Nat := 30
private def currentKarnatakaAppealDays : Nat := 15
private def maximumKarnatakaExtensionDays : Nat := 15

theorem the_old_karnataka_copy_gives_a_longer_ordinary_period_and_outer_limit :
    currentKarnatakaAppealDays < 20 ∧ 20 ≤ oldKarnatakaAppealDays ∧
    currentKarnatakaAppealDays + maximumKarnatakaExtensionDays < 45 ∧
    45 ≤ oldKarnatakaAppealDays + oldKarnatakaAppealDays := by
  decide

private def karnatakaAuctionProhibitedAfterConstructionBid
    (lowestBid estimatedCost : Nat) : Prop := lowestBid < estimatedCost

theorem an_advertised_karnataka_construction_auction_can_be_barred_at_financial_opening :
    karnatakaAuctionProhibitedAfterConstructionBid 249 250 ∧
    ¬ karnatakaAuctionProhibitedAfterConstructionBid 250 250 := by
  unfold karnatakaAuctionProhibitedAfterConstructionBid
  decide

private def roundedAuctionPlaces (qualified : Nat) : Nat := (3 * qualified + 3) / 4
private def examplePreferredRank : Nat := 4
private def exampleFourthBidWithinPricePreferenceRange : Bool := true

theorem the_rank_cutoff_can_exclude_a_preferred_bidder_inside_the_price_range :
    exampleFourthBidWithinPricePreferenceRange = true ∧
    roundedAuctionPlaces 4 = 3 ∧ roundedAuctionPlaces 4 < examplePreferredRank ∧
    examplePreferredRank ≤ 4 := by
  decide

private def punjabOrdinaryAppealDays : Nat := 30
private def examplePunjabDecisionDay : Nat := 0
private def examplePunjabNotificationDay : Nat := 9
private def examplePunjabFilingDay : Nat := 35

theorem the_ordinary_punjab_filing_period_needs_a_starting_event :
    examplePunjabDecisionDay + punjabOrdinaryAppealDays < examplePunjabFilingDay ∧
    examplePunjabFilingDay ≤ examplePunjabNotificationDay + punjabOrdinaryAppealDays := by
  decide

private def punjabOrdinaryAppealCanChallengeOmission : Bool := true
private def punjabAppendixFiveHasOmissionAlternative : Bool := false

theorem punjabs_appeal_form_has_no_orderless_alternative_for_a_statutory_omission_claim :
    punjabOrdinaryAppealCanChallengeOmission = true ∧
    punjabAppendixFiveHasOmissionAlternative = false := by
  decide

private def punjabSecurityAfterAwardDays : Nat := 8
private def punjabAwardNotificationDay : Nat := 0
private def examplePunjabAppealPendingOnDay : Nat := 12

theorem punjabs_award_can_be_binding_with_security_due_before_a_timely_appeal_is_decided :
    punjabAwardNotificationDay < examplePunjabAppealPendingOnDay ∧
    punjabAwardNotificationDay + punjabSecurityAfterAwardDays < examplePunjabAppealPendingOnDay ∧
    examplePunjabAppealPendingOnDay ≤ punjabAwardNotificationDay + punjabOrdinaryAppealDays := by
  decide

private def punjabBlacklistingAppealDays : Nat := 21

theorem a_day_twenty_five_filing_can_fit_one_route_that_uses_punjab_appendix_five_but_miss_the_other :
    punjabBlacklistingAppealDays < 25 ∧ 25 ≤ punjabOrdinaryAppealDays := by
  decide

private def punjabTurnoverRelaxationSizes : List Size := [.microOrSmall, .medium]
private def punjabBidSecurityExemptionSizes : List Size := [.microOrSmall]

theorem a_punjab_medium_enterprise_can_pass_one_size_screen_but_not_the_bid_security_screen :
    punjabTurnoverRelaxationSizes.contains .medium = true ∧
    punjabBidSecurityExemptionSizes.contains .medium = false := by
  decide

-- Rajasthan rule 13(3) uses crore rupees for Government bids.
private def rajasthanInternationalBiddingLimitCrore : Nat := 200
private def rajasthanOrdinaryRestriction (value : Nat) : Prop :=
  value ≤ rajasthanInternationalBiddingLimitCrore
private def rajasthanPriorApprovalBand (value : Nat) : Prop :=
  value < rajasthanInternationalBiddingLimitCrore
private def rajasthanRecordedReasonsBand (value : Nat) : Prop :=
  rajasthanInternationalBiddingLimitCrore < value

theorem rajasthan_s_exact_two_hundred_crore_case_falls_between_the_two_listed_paths :
    rajasthanOrdinaryRestriction 200 ∧ ¬ rajasthanPriorApprovalBand 200 ∧
    ¬ rajasthanRecordedReasonsBand 200 := by
  unfold rajasthanOrdinaryRestriction rajasthanPriorApprovalBand rajasthanRecordedReasonsBand
  decide

private def punjabRuleThirtyEightCompletionDays : Nat := 15
private def examplePunjabSecurityFurnishedDay : Nat := 10

theorem a_day_ten_punjab_deposit_fits_rule_thirty_eight_but_exceeds_the_amended_appendix_period :
    punjabSecurityAfterAwardDays < examplePunjabSecurityFurnishedDay ∧
    examplePunjabSecurityFurnishedDay ≤ punjabRuleThirtyEightCompletionDays := by
  decide

end Legal.IndiaStateProcurementAndTenderAppeals
