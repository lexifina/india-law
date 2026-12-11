import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaPublicProcurementAndRemedies

-- Money amounts in the first group are in rupees.
private def ordinaryGlobalEnquiryLimit : Nat := 2000000000
private def globalEnquiryBarred (estimate : Nat) : Prop :=
  estimate ≤ ordinaryGlobalEnquiryLimit
private def inPrintedGlobalEnquiryExceptionBand (estimate : Nat) : Prop :=
  estimate < ordinaryGlobalEnquiryLimit

theorem exactly_two_hundred_crore_is_barred_and_outside_the_printed_exception_band :
    globalEnquiryBarred 2000000000 ∧
    ¬ inPrintedGlobalEnquiryExceptionBand 2000000000 ∧
    inPrintedGlobalEnquiryExceptionBand 1999999999 := by
  unfold globalEnquiryBarred inPrintedGlobalEnquiryExceptionBand
  decide

private def independentLocalContentCertificateLimit : Nat := 100000000
private def independentCertificateRequired (procurementValue : Nat) : Prop :=
  independentLocalContentCertificateLimit < procurementValue

theorem the_independent_certificate_trigger_excludes_exactly_ten_crore :
    ¬ independentCertificateRequired 100000000 ∧
    independentCertificateRequired 100000001 := by
  unfold independentCertificateRequired
  decide

private def certificateDueDay (completion acceptableDelay : Nat) : Nat :=
  completion + acceptableDelay
private def categoryDropAlonePermitsTermination : Bool := false
private def categoryDropPenaltyCapPercent : Nat := 10

theorem accepted_certificate_delay_can_put_verification_after_completion :
    100 < certificateDueDay 100 15 ∧
    categoryDropAlonePermitsTermination = false ∧
    categoryDropPenaltyCapPercent = 10 := by
  decide

private def otherBuyerPreferenceWithdrawn (today listedDay endDay : Nat) : Prop :=
  listedDay ≤ today ∧ today < endDay

theorem another_buyers_make_in_india_preference_changes_when_the_list_is_uploaded :
    ¬ otherBuyerPreferenceWithdrawn 9 10 90 ∧
    otherBuyerPreferenceWithdrawn 10 10 90 ∧
    ¬ otherBuyerPreferenceWithdrawn 90 10 90 := by
  unfold otherBuyerPreferenceWithdrawn
  decide

-- 200 units avoid fractional quantities. The first preference takes 50 units.
private def halfOfRemaining (total firstAward : Nat) : Nat := (total - firstAward) / 2
private def halfOfTotalLessFirstAward (total firstAward : Nat) : Nat :=
  total / 2 - firstAward

theorem the_two_readings_of_the_divisible_award_formula_give_different_quantities :
    halfOfRemaining 200 50 = 75 ∧
    halfOfTotalLessFirstAward 200 50 = 50 := by
  decide

private inductive BidderGroup where
  | mseClassOne
  | mseOther
  | otherClassOne
  | other
  deriving DecidableEq

private inductive Rank where
  | first
  | second

private def exampleBidderGroup : Rank → BidderGroup
  | .first => .other
  | .second => .otherClassOne

private def fallbackAppliesAtRank (rank : Rank) : Prop :=
  exampleBidderGroup rank = .other

theorem the_services_fallback_can_miss_the_lowest_bid_when_it_tests_second_place :
    fallbackAppliesAtRank .first ∧ ¬ fallbackAppliesAtRank .second := by
  unfold fallbackAppliesAtRank
  decide

private def eligibleMseGroupForGoods (bid : BidderGroup) : Prop :=
  bid = .mseClassOne ∨ bid = .mseOther
private def eligibleMseGroupInServicesAnnex (bid : BidderGroup) : Prop :=
  bid = .mseOther

theorem a_dual_qualified_mse_passes_the_goods_branch_but_misses_the_printed_services_group :
    eligibleMseGroupForGoods .mseClassOne ∧
    ¬ eligibleMseGroupInServicesAnnex .mseClassOne := by
  unfold eligibleMseGroupForGoods eligibleMseGroupInServicesAnnex
  decide

private def barredByReservedItemRule (reserved approvedCaseExemption isMse : Bool) : Prop :=
  reserved = true ∧ approvedCaseExemption = false ∧ isMse = false

theorem a_reserved_item_can_still_be_covered_by_a_case_specific_open_tender_exemption :
    barredByReservedItemRule true false false ∧
    ¬ barredByReservedItemRule true true false := by
  unfold barredByReservedItemRule
  decide

-- Dates in YYYYMMDD. The High Court supplies the April 2025 expiry month.
private def endOfRecordedExpiryMonth : Nat := 20250430
private def delhiFollowUpDecision : Nat := 20260217
private def originalJudicialPeriodDays : Nat := 60
private def renewedJudicialPeriodDays : Nat := 60

theorem the_delhi_follow_up_came_after_the_month_when_the_supreme_court_period_expired :
    endOfRecordedExpiryMonth < delhiFollowUpDecision ∧
    originalJudicialPeriodDays = renewedJudicialPeriodDays := by
  decide

private def qualifiesToSeekOrdinaryInternalReview
    (directlyAffected participated : Bool) : Prop :=
  directlyAffected = true ∧ participated = true

theorem injury_from_a_tender_condition_does_not_by_itself_open_the_participant_review_route :
    ¬ qualifiesToSeekOrdinaryInternalReview true false ∧
    qualifiesToSeekOrdinaryInternalReview true true := by
  unfold qualifiesToSeekOrdinaryInternalReview
  decide

private def defaultReviewDays : Nat := 5
private def exampleServicesReviewDays : Nat := 3
private def exampleReviewFilingDay : Nat := 4

theorem a_day_four_application_can_fit_the_model_but_miss_a_shorter_tender_deadline :
    exampleReviewFilingDay ≤ defaultReviewDays ∧
    exampleServicesReviewDays < exampleReviewFilingDay := by
  decide

private def allowedFinalReplyDay (received award response : Nat) : Prop :=
  received < award ∧ award < response

theorem a_timely_pre_award_complaint_can_receive_its_final_reply_after_award :
    3 ≤ defaultReviewDays ∧ allowedFinalReplyDay 3 10 11 ∧
    ¬ allowedFinalReplyDay 3 10 9 := by
  unfold allowedFinalReplyDay
  decide

-- The two-year printed reference is to the single-Ministry ground.
private def singleMinistryMaximumMonths : Nat := 24
private def allMinistriesMaximumMonths : Nat := 36

theorem a_thirty_month_order_fits_the_all_ministries_ceiling_but_exceeds_the_local_ceiling :
    singleMinistryMaximumMonths < 30 ∧ 30 ≤ allMinistriesMaximumMonths := by
  decide

private def rulePermitsLocalDecision
    (breachFound opportunityToRespond ordersDebarment : Bool) : Prop :=
  ordersDebarment = true → breachFound = true ∧ opportunityToRespond = true

private def guidelineAcceptsLocalDecision
    (breachFound opportunityToRespond ordersDebarment : Bool) : Prop :=
  rulePermitsLocalDecision breachFound opportunityToRespond ordersDebarment ∧
  (breachFound = true ∧ opportunityToRespond = true → ordersDebarment = true)

theorem the_rule_power_and_the_guideline_direction_differ_on_declining_a_local_order :
    rulePermitsLocalDecision true true false ∧
    ¬ guidelineAcceptsLocalDecision true true false ∧
    guidelineAcceptsLocalDecision true true true ∧
    ¬ rulePermitsLocalDecision true false true := by
  unfold guidelineAcceptsLocalDecision rulePermitsLocalDecision
  decide

private def repeatedWageGround (qualifyingLocalOrders : Nat) (buyerRequiredToPay : Bool) : Prop :=
  1 < qualifyingLocalOrders ∧ buyerRequiredToPay = true
private def allMinistriesBanInForce
    (qualifyingLocalOrders : Nat) (buyerRequiredToPay expenditureOrder : Bool) : Prop :=
  repeatedWageGround qualifyingLocalOrders buyerRequiredToPay ∧ expenditureOrder = true

theorem repeated_qualifying_wage_orders_still_need_an_expenditure_decision :
    repeatedWageGround 2 true ∧
    ¬ repeatedWageGround 1 true ∧
    ¬ repeatedWageGround 2 false ∧
    ¬ allMinistriesBanInForce 2 true false ∧
    allMinistriesBanInForce 2 true true := by
  unfold allMinistriesBanInForce repeatedWageGround
  decide

private def wageLiabilityTriggered (dueDay today : Nat) (unpaidBalance : Bool) : Prop :=
  dueDay < today ∧ unpaidBalance = true

private def exampleContractDirectPaymentTriggerDay : Nat := 15

theorem the_wage_liability_trigger_can_precede_the_example_contract_direct_payment_date :
    wageLiabilityTriggered 7 8 true ∧ 8 < exampleContractDirectPaymentTriggerDay := by
  unfold wageLiabilityTriggered
  decide

private def integrityDefinitionSubrule : Nat := 1
private def integrityMeasuresSubrule : Nat := 2
private def worksAndServicesCitedSubrule : Nat := 2

theorem the_manual_reference_points_to_the_measures_subrule :
    worksAndServicesCitedSubrule = integrityMeasuresSubrule ∧
    worksAndServicesCitedSubrule ≠ integrityDefinitionSubrule := by
  decide

private def debarredOn (firstDay endDay checkDay : Nat) : Prop :=
  firstDay ≤ checkDay ∧ checkDay < endDay

private def clearAtBothTenderDates (firstDay endDay opening award : Nat) : Prop :=
  ¬ debarredOn firstDay endDay opening ∧ ¬ debarredOn firstDay endDay award

theorem a_debarment_ending_before_award_can_still_exclude_the_opened_bid :
    ¬ debarredOn 1 20 30 ∧ ¬ clearAtBothTenderDates 1 20 10 30 := by
  unfold clearAtBothTenderDates debarredOn
  decide

private def requiredAbnormallyLowBidExamination (estimate bid : Nat) : Prop :=
  100 * bid < 70 * estimate

theorem exactly_thirty_percent_below_the_estimate_is_outside_mandatory_low_bid_review :
    ¬ requiredAbnormallyLowBidExamination 10000 7000 ∧
    requiredAbnormallyLowBidExamination 10000 6999 := by
  unfold requiredAbnormallyLowBidExamination
  decide

private def exampleDivisibleOrderUnits : Nat := 100
private def exampleMsePoolUnits : Nat := exampleDivisibleOrderUnits * 25 / 100
private def exampleRoundedMseUnitShare : Nat := (exampleMsePoolUnits + 1) / 2

theorem rounding_both_mse_shares_up_exceeds_the_published_example_pool :
    exampleMsePoolUnits = 25 ∧
    2 * exampleRoundedMseUnitShare = 26 ∧
    exampleMsePoolUnits < 2 * exampleRoundedMseUnitShare ∧
    exampleDivisibleOrderUnits - 2 * exampleRoundedMseUnitShare = 74 := by
  decide

-- Rupees, with examples whose one percent calculation is exact.
private def telecomLocalContentComplaintFee (coveredValue : Nat) : Nat :=
  min 500000 (max 200000 (coveredValue / 100))

theorem telecom_local_content_complaints_have_a_floor_and_a_cap :
    telecomLocalContentComplaintFee 500000 = 200000 ∧
    telecomLocalContentComplaintFee 30000000 = 300000 ∧
    telecomLocalContentComplaintFee 60000000 = 500000 := by
  decide

end Legal.IndiaPublicProcurementAndRemedies
