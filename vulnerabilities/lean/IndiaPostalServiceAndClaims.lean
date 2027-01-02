import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaPostalServiceAndClaims

-- Time examples use elapsed days from booking unless otherwise marked.
private def publicGeneralComplaintLimit : Nat := 60
private def domesticNonReceiptMinimum : Nat := 15
private def examplePromisedDomesticDeliveryDay : Nat := 2
private def exampleEarlyNonReceiptComplaintDay : Nat := 3

theorem public_service_norm_can_invite_a_non_receipt_complaint_before_regulation_allows_it :
    examplePromisedDomesticDeliveryDay < exampleEarlyNonReceiptComplaintDay ∧
    exampleEarlyNonReceiptComplaintDay ≤ publicGeneralComplaintLimit ∧
    ¬ domesticNonReceiptMinimum < exampleEarlyNonReceiptComplaintDay := by
  decide

private def exampleEarlyDamagedDeliveryDay : Nat := 1
private def damagedItemComplaintPeriod : Nat := 2
private def exampleOuterServiceNormDay : Nat := 5

theorem early_damage_complaint_window_can_end_before_the_public_gate_opens :
    exampleEarlyDamagedDeliveryDay + damagedItemComplaintPeriod ≤ exampleOuterServiceNormDay := by
  decide

private def domesticCompensationFilingLimit : Nat := 60
private def latestNoStatusAssessment (complaintDay : Nat) : Nat :=
  max 60 (complaintDay + 30)

private def exampleLateTimelyComplaintDay : Nat := 45

theorem latest_domestic_loss_assessment_can_fall_after_the_filing_limit :
    domesticNonReceiptMinimum < exampleLateTimelyComplaintDay ∧
    exampleLateTimelyComplaintDay ≤ domesticCompensationFilingLimit ∧
    latestNoStatusAssessment exampleLateTimelyComplaintDay = 75 ∧
    domesticCompensationFilingLimit < latestNoStatusAssessment exampleLateTimelyComplaintDay := by
  decide

private def exampleEarlierComplaintDay : Nat := 20
private def ordinarySettlementPeriodFromComplaint : Nat := 30
private def lostItemPaymentPeriodAfterDeclaration : Nat := 10

theorem default_settlement_clock_can_end_before_the_no_status_loss_assessment :
    exampleEarlierComplaintDay + ordinarySettlementPeriodFromComplaint <
      latestNoStatusAssessment exampleEarlierComplaintDay ∧
    latestNoStatusAssessment exampleEarlierComplaintDay + lostItemPaymentPeriodAfterDeclaration = 70 := by
  decide

-- Booked 1 January 2026 and raised after 73 elapsed days on 15 March 2026.
-- The four- and six-month points are 1 May and 1 July, respectively.
private def internationalExampleElapsedDays : Nat := 73
private def internationalExampleClaimDate : Nat := 20260315
private def exampleFourMonthPoint : Nat := 20260501
private def exampleSixMonthPoint : Nat := 20260701

theorem foreign_complaint_can_be_within_the_regulatory_period_but_past_public_guidance :
    publicGeneralComplaintLimit < internationalExampleElapsedDays ∧
    internationalExampleClaimDate < exampleFourMonthPoint ∧
    internationalExampleClaimDate < exampleSixMonthPoint := by
  decide

private inductive InternationalProduct where
  | registeredItem
  | parcel
  | insuredItem
  | expressMail
  | trackedPacket
  deriving DecidableEq

private def internationalProductsExpresslyInComplaintPeriods : List InternationalProduct :=
  [.registeredItem, .parcel, .insuredItem, .expressMail]

private def sixMonthNoInquiryProducts : List InternationalProduct :=
  [.registeredItem, .parcel, .trackedPacket]

theorem tracked_packet_is_named_in_the_no_inquiry_rule_but_not_the_complaint_period_list :
    sixMonthNoInquiryProducts.contains .trackedPacket = true ∧
    internationalProductsExpresslyInComplaintPeriods.contains .trackedPacket = false := by
  decide

private inductive CompensationEvent where
  | delay
  | loss
  | damage
  deriving DecidableEq

private def eventsReferredToInternationalTable : List CompensationEvent :=
  [.delay, .loss, .damage]
private def rateCategoriesInInternationalTable : List CompensationEvent :=
  [.loss, .damage]

theorem international_compensation_reference_includes_delay_without_a_delay_rate :
    eventsReferredToInternationalTable.contains .delay = true ∧
    rateCategoriesInInternationalTable.contains .delay = false := by
  decide

private def insuredTotalLossNamedInCompensationGrant : Bool := true
private def insuredTotalLossNamedInExclusions : Bool := true

theorem total_loss_of_an_insured_international_parcel_is_in_both_grant_and_exclusion :
    insuredTotalLossNamedInCompensationGrant = true ∧
    insuredTotalLossNamedInExclusions = true := by
  decide

private def fullyLostItemWasDelivered : Bool := false
private def senderWaivedCompensation : Bool := true

private def foreignInsuredAddresseeCanMeetStatedConditions
    (receiverCouldReserveAtDelivery senderWaived : Bool) : Bool :=
  receiverCouldReserveAtDelivery && senderWaived

theorem complete_non_delivery_prevents_the_reservation_named_in_foreign_insured_claim :
    senderWaivedCompensation = true ∧
    foreignInsuredAddresseeCanMeetStatedConditions fullyLostItemWasDelivered
      senderWaivedCompensation = false := by
  decide

private def internationalDamageComplaintHours : Nat := 24
private def exampleHoursBeforeInsuredDamageComplaint : Nat := 12
private def exampleProtestedOnDelivery : Bool := false

theorem a_report_within_twenty_four_hours_need_not_be_a_delivery_time_protest :
    0 < exampleHoursBeforeInsuredDamageComplaint ∧
    exampleHoursBeforeInsuredDamageComplaint ≤ internationalDamageComplaintHours ∧
    exampleProtestedOnDelivery = false := by
  decide

-- Ordinary uninsured domestic loss, measured in rupees.
private def exampleSpeedPostage : Nat := 300
private def exampleActualLoss : Nat := 200
private def statedProductMaximum : Nat := 1000

private def lossQuoteFromProductPage (postage : Nat) : Nat :=
  min (2 * postage) statedProductMaximum

theorem advertised_loss_formula_can_exceed_the_actual_loss_cap :
    lossQuoteFromProductPage exampleSpeedPostage = 600 ∧
    min (lossQuoteFromProductPage exampleSpeedPostage) exampleActualLoss = 200 := by
  decide

private inductive DomesticProduct where
  | speedPost
  | indiaPostParcel
  | parcelLastMile
  | gyanPost
  deriving DecidableEq

private def productImportedForLastMileCompensation : DomesticProduct := .indiaPostParcel
private def survivingRowsInDomesticCompensationTable : List DomesticProduct := [.speedPost]

theorem last_mile_compensation_imports_a_product_absent_from_its_table :
    survivingRowsInDomesticCompensationTable.contains productImportedForLastMileCompensation = false ∧
    survivingRowsInDomesticCompensationTable.contains .speedPost = true := by
  decide

private def productsOfferedInsuranceByScheme : List DomesticProduct := [.gyanPost, .parcelLastMile]
private def productsEligibleInGeneralDomesticInsuranceRegulation : List DomesticProduct := [.speedPost]

theorem gyan_and_last_mile_insurance_offers_extend_beyond_the_general_product_gate :
    productsOfferedInsuranceByScheme.contains .gyanPost = true ∧
    productsOfferedInsuranceByScheme.contains .parcelLastMile = true ∧
    productsEligibleInGeneralDomesticInsuranceRegulation.contains .gyanPost = false ∧
    productsEligibleInGeneralDomesticInsuranceRegulation.contains .parcelLastMile = false := by
  decide

private def committedNextDay : Nat := 1
private def premiumClaimCalendarDays : Nat := 7

theorem premium_claim_deadline_can_precede_the_domestic_non_receipt_opening :
    committedNextDay + premiumClaimCalendarDays = 8 ∧
    committedNextDay + premiumClaimCalendarDays < domesticNonReceiptMinimum := by
  decide

-- Friday booking, Saturday first working day, Sunday excluded at destination.
private def secondCalendarDay : Nat := 2
private def exampleSecondWorkingDay : Nat := 3

theorem second_working_day_can_fall_after_advertised_second_calendar_day :
    secondCalendarDay < exampleSecondWorkingDay := by
  decide

private def postAugustFortyEightRetailTableLabelsLocalBand : Bool := true
private def marchFortyEightCircularPermitsLocalBooking : Bool := false

theorem forty_eight_retail_tariff_names_local_while_booking_instruction_excludes_it :
    postAugustFortyEightRetailTableLabelsLocalBand = true ∧
    marchFortyEightCircularPermitsLocalBooking = false := by
  decide

-- Month and day in MMDD form. The example is 15 August 2026.
private def nextDayServiceExcludedNationalHolidays : List Nat := [126, 815, 1002]
private def exampleNationalHolidayDeliveryDate : Nat := 815
private def publicPagePromisesSevenDays : Bool := true

theorem seven_day_next_day_service_has_a_national_holiday_exception :
    publicPagePromisesSevenDays = true ∧
    nextDayServiceExcludedNationalHolidays.contains exampleNationalHolidayDeliveryDate = true := by
  decide

private def regulationsCitedInValueAddedSchedule : List Nat :=
  [132, 133, 135, 136, 137, 138, 139, 144]
private def regulationsOmittedInOctober2025 : List Nat := [132]

theorem value_added_schedule_still_points_to_omitted_domestic_registration_regulation :
    regulationsCitedInValueAddedSchedule.contains 132 = true ∧
    regulationsOmittedInOctober2025.contains 132 = true := by
  decide

private def accountableRloRetentionDays : Nat := 30
private def immediateDisposalDay : Nat := 0

theorem immediate_disposal_reading_can_precede_accountable_item_retention_end :
    immediateDisposalDay < accountableRloRetentionDays := by
  decide

private def exampleDomesticRedirectionFee : Nat := 6
private def refundedFeeUnderGeneralRequestRule : Nat := 0

theorem general_no_refund_and_failed_request_exception_give_different_fee_amounts :
    refundedFeeUnderGeneralRequestRule = 0 ∧
    refundedFeeUnderGeneralRequestRule < exampleDomesticRedirectionFee := by
  decide

private def tablePrecedingGyanTariff : Nat := 9
private def gyanTariffTableReferencedByRegulation : Nat := 10
private def numberPrintedInGyanTariffCaption : Option Nat := none

theorem gyan_tariff_at_expected_position_has_no_printed_table_number :
    tablePrecedingGyanTariff + 1 = gyanTariffTableReferencedByRegulation ∧
    numberPrintedInGyanTariffCaption ≠ some gyanTariffTableReferencedByRegulation := by
  decide

end Legal.IndiaPostalServiceAndClaims
