import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaMutualFundsRollout

private def mutualFundGazetteNumber : Nat := 294
private def consolidatedHeaderNumber : Nat := 296
private def debtSecuritiesAmendmentNumber : Nat := 296

theorem the_consolidated_header_names_the_debt_securities_notice :
    consolidatedHeaderNumber ≠ mutualFundGazetteNumber ∧
    consolidatedHeaderNumber = debtSecuritiesAmendmentNumber := by
  decide

-- Dates in YYYYMMDD order. The hypothetical launch is strictly after both January dates.
private def infrastructureDebtSavingCutoff : Nat := 20260115
private def repealDate : Nat := 20260401

theorem an_interim_launch_misses_the_express_infrastructure_debt_saving :
    infrastructureDebtSavingCutoff < 20260201 ∧ 20260201 < repealDate ∧
    ¬ (20260201 < infrastructureDebtSavingCutoff) := by
  decide

private inductive WindingRoute where
  | trusteeEvent
  | unitholderResolution
  | boardDirection
  deriving DecidableEq

private def regulation36AdditionalConsentApplies (route : WindingRoute) : Prop :=
  route = .trusteeEvent

private def regulation38IntroCitesAdditionalConsent : Bool := true

theorem the_winding_up_intro_cites_a_condition_for_only_one_route :
    regulation38IntroCitesAdditionalConsent = true ∧
    regulation36AdditionalConsentApplies .trusteeEvent ∧
    ¬ regulation36AdditionalConsentApplies .unitholderResolution ∧
    ¬ regulation36AdditionalConsentApplies .boardDirection := by
  unfold regulation36AdditionalConsentApplies
  decide

private def originalCategorizationDate : Nat := 20260226
private def masterCircularIssueDate : Nat := 20260320
private def generalExistingSchemeDeadline : Nat := 20260826
private def addThreeYears (date : Nat) : Nat := date + 30000

theorem the_two_overlap_instruments_and_general_deadline_give_different_dates :
    addThreeYears originalCategorizationDate = 20290226 ∧
    addThreeYears masterCircularIssueDate = 20290320 ∧
    generalExistingSchemeDeadline < addThreeYears originalCategorizationDate ∧
    addThreeYears originalCategorizationDate < addThreeYears masterCircularIssueDate := by
  decide

private def broadenedBorrowingRegulationStart : Nat := 20260707
private def deferredMarchConditionsStart : Nat := 20260715
private def julyBorrowingConditionsStart : Nat := 20260901

private inductive BorrowingPurpose where
  | unitholderPayment
  | investmentPayIn
  | settlementObligation
  | repayExistingBorrowing
  deriving BEq

private def marchPurposes : List BorrowingPurpose := [.unitholderPayment]

private def julyPurposes : List BorrowingPurpose :=
  [.unitholderPayment, .investmentPayIn, .settlementObligation, .repayExistingBorrowing]

theorem the_broader_conditions_start_after_the_amended_intraday_rule :
    broadenedBorrowingRegulationStart < deferredMarchConditionsStart ∧
    deferredMarchConditionsStart ≤ 20260720 ∧ 20260720 < julyBorrowingConditionsStart ∧
    marchPurposes.contains .investmentPayIn = false ∧
    julyPurposes.contains .investmentPayIn = true := by
  exact ⟨by decide, by decide, by decide, rfl, rfl⟩

private inductive IntradayExceptionScope where
  | sizeLimitOnly
  | allOfSubregulationOneForTimingMismatch
  deriving BEq, DecidableEq

private def amendedIntradayException : IntradayExceptionScope := .allOfSubregulationOneForTimingMismatch
private def draftIntradayDescriptions : List IntradayExceptionScope :=
  [.sizeLimitOnly, .allOfSubregulationOneForTimingMismatch]

theorem the_draft_offer_document_retains_the_superseded_intraday_description :
    amendedIntradayException ≠ .sizeLimitOnly ∧
    draftIntradayDescriptions.contains .sizeLimitOnly = true ∧
    draftIntradayDescriptions.contains amendedIntradayException = true := by
  exact ⟨by decide, rfl, rfl⟩

private def etfFeeCitation : List String := ["66", "b", "i"]
private def regulation66Children : List String :=
  ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11"]
private def etfBaseFeeAddress : List String := ["66", "7", "b", "i"]

theorem the_etf_fee_footnote_lacks_the_subregulation_number :
    etfFeeCitation.head? = etfBaseFeeAddress.head? ∧
    (etfFeeCitation.drop 1).head? = some "b" ∧
    regulation66Children.contains "b" = false ∧
    regulation66Children.contains "7" = true ∧
    etfFeeCitation.length < etfBaseFeeAddress.length := by
  exact ⟨rfl, rfl, rfl, rfl, by decide⟩

private def quotaCitation : List Nat := [13, 11, 3, 1]
private def overseasInvestmentHeadings : List (List Nat) :=
  (List.range 11).map (fun index => [13, 11, index + 1])
private def twoRepeatedCapCitations : List (List Nat) := [[13, 11, 3], [13, 11, 3]]
private def overseasCapTable : List Nat := [13, 11, 2]

theorem the_overseas_cross_references_miss_the_caps_table :
    overseasInvestmentHeadings.contains quotaCitation = false ∧
    overseasInvestmentHeadings.contains overseasCapTable = true ∧
    twoRepeatedCapCitations.contains overseasCapTable = false ∧
    twoRepeatedCapCitations.contains [13, 11, 3] = true := by
  exact ⟨rfl, rfl, rfl, rfl⟩

private def liquidTransferFootnoteAddress : List Nat := [13, 1, 10]
private def liquidMaturityRuleAddress : List Nat := [13, 2, 1]

theorem the_liquid_transfer_footnote_misses_the_maturity_paragraph :
    liquidTransferFootnoteAddress ≠ liquidMaturityRuleAddress := by
  decide

-- Volatility is in basis points. Each printed dash is treated as a closed range.
private def commodityScoreFour (volatility : Nat) : Prop := 1000 ≤ volatility ∧ volatility ≤ 1500
private def commodityScoreFive (volatility : Nat) : Prop := 1500 ≤ volatility ∧ volatility ≤ 2000

theorem fifteen_percent_commodity_volatility_can_match_both_score_rows :
    commodityScoreFour 1500 ∧ commodityScoreFive 1500 ∧
    ¬ commodityScoreFive 1499 ∧ ¬ commodityScoreFour 1501 := by
  unfold commodityScoreFour commodityScoreFive
  decide

private def reportExampleCalendarDay : Nat := 3
private def september2028WorkingDaysAtStart : List Nat := [1, 4, 5]

theorem the_monthly_report_example_can_precede_the_third_working_day :
    (september2028WorkingDaysAtStart.drop 2).head? = some 5 ∧
    reportExampleCalendarDay < 5 := by
  exact ⟨rfl, by decide⟩

private def ordinaryPerformanceDisplayForbidden (months : Nat) : Prop := months < 6
private def shortPerformanceDisclosureRequired (months : Nat) : Prop := 6 < months ∧ months < 12

theorem the_short_performance_rule_omits_exactly_six_months :
    ordinaryPerformanceDisplayForbidden 5 ∧
    ¬ ordinaryPerformanceDisplayForbidden 6 ∧
    ¬ shortPerformanceDisclosureRequired 6 ∧
    shortPerformanceDisclosureRequired 7 := by
  unfold ordinaryPerformanceDisplayForbidden shortPerformanceDisclosureRequired
  decide

private inductive AdvertisementCode where
  | fifthSchedule
  | chapterIIID
  deriving DecidableEq

private def circularChecklistCode : AdvertisementCode := .fifthSchedule
private def advertisementTransferDate : Nat := 20270408
private def regulation28Code (date : Nat) : AdvertisementCode :=
  if date < advertisementTransferDate then .fifthSchedule else .chapterIIID

theorem the_advertisement_checklist_names_the_omitted_schedule_after_transfer :
    regulation28Code 20270407 = circularChecklistCode ∧
    regulation28Code 20270408 = .chapterIIID ∧
    regulation28Code 20270408 ≠ circularChecklistCode := by
  decide

end Legal.IndiaMutualFundsRollout
