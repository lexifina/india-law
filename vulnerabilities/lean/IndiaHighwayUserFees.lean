import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaHighwayUserFees

private inductive VehicleClass where
  | car
  | jeep
  | van
  | otherChargeableMechanicalVehicle
  deriving BEq

private def carJeepVan : List VehicleClass := [.car, .jeep, .van]

private def nationalAnnualRuleEligible (nonCommercial validTag : Bool) : Bool :=
  nonCommercial && validTag

private def nationalAnnualFaqEligible (vehicle : VehicleClass) : Bool :=
  carJeepVan.contains vehicle

theorem the_annual_faq_excludes_a_vehicle_class_described_by_the_rule :
    nationalAnnualRuleEligible true true = true ∧
    nationalAnnualFaqEligible .otherChargeableMechanicalVehicle = false := by
  exact ⟨rfl, rfl⟩

private def annualRuleAcceptsPlaza (isNationalHighwayPlaza : Bool) : Bool :=
  isNationalHighwayPlaza

private def annualTermsAcceptPlaza (isNationalHighwayPlaza nhaiOperated : Bool) : Bool :=
  isNationalHighwayPlaza && nhaiOperated

theorem the_annual_terms_have_a_narrower_plaza_operator_scope :
    annualRuleAcceptsPlaza true = true ∧ annualTermsAcceptPlaza true false = false := by
  exact ⟨rfl, rfl⟩

private inductive Rule9Label where
  | threeB
  | threeC
  | threeD
  deriving DecidableEq

private def feeRevisionCrossReference : Rule9Label := .threeB
private def nationalAnnualPassAfterRenumbering : Rule9Label := .threeC
private def commercialLocalPassAfterRenumbering : Rule9Label := .threeB

theorem the_renumbered_annual_price_clause_still_targets_the_old_label :
    feeRevisionCrossReference = commercialLocalPassAfterRenumbering ∧
    feeRevisionCrossReference ≠ nationalAnnualPassAfterRenumbering := by
  decide

private def localPassRadiusKm : Nat := 20
private def currentResidenceDistanceKm : Nat := 12
private def aadhaarRecordDistanceKm : Nat := 28

theorem a_local_resident_can_miss_the_online_address_condition :
    currentResidenceDistanceKm ≤ localPassRadiusKm ∧
    localPassRadiusKm < aadhaarRecordDistanceKm := by
  decide

private def localRuleEligible (nonCommercial validTag nearbyResidence : Bool) : Bool :=
  nonCommercial && validTag && nearbyResidence

private def localOnlineAcceptsClass (vehicle : VehicleClass) : Bool :=
  carJeepVan.contains vehicle

theorem the_local_pass_screen_excludes_a_vehicle_the_local_rule_describes :
    localRuleEligible true true true = true ∧
    localOnlineAcceptsClass .otherChargeableMechanicalVehicle = false := by
  exact ⟨rfl, rfl⟩

private def annualPurchasePageAcceptsTag (tagValid : Bool) (walletBalance : Nat) : Bool :=
  tagValid && decide (0 < walletBalance)

theorem the_annual_purchase_screen_adds_a_wallet_balance_condition :
    nationalAnnualRuleEligible true true = true ∧
    annualPurchasePageAcceptsTag true 0 = false := by
  exact ⟨rfl, rfl⟩

private def upiCharge (baseFee : Nat) : Nat := baseFee * 5 / 4
private def januaryPlazaCharge (baseFee : Nat) : Nat := baseFee * 2

theorem the_plaza_notice_and_the_upi_rule_give_different_amounts :
    januaryPlazaCharge 100 = 200 ∧ upiCharge 100 = 125 ∧
    januaryPlazaCharge 100 ≠ upiCharge 100 := by
  decide

-- Dates are ordered using YYYYMMDD.
private def digitalPaymentStart : Nat := 20260410
private def includedInInitialDigitalRollout (jurisdictionDeferred : Bool) : Bool :=
  !jurisdictionDeferred

theorem the_digital_launch_notice_lists_a_territorial_deferral :
    digitalPaymentStart ≤ 20260411 ∧ includedInInitialDigitalRollout true = false := by
  decide

private def reducedEnoticeCharge (baseFee : Nat) : Nat := baseFee

theorem the_upi_and_reduced_notice_schedules_give_different_amounts :
    upiCharge 100 ≠ reducedEnoticeCharge 100 := by
  decide

private def recoveryStartStatedByMinistry : Nat := 20260317
private def recoveryElectronicGazetteDate : Nat := 20260318

theorem the_recovery_start_announcement_precedes_the_electronic_gazette_date :
    recoveryStartStatedByMinistry < recoveryElectronicGazetteDate := by
  decide

private def representationWindowHours : Nat := 72
private def serviceAfterIssuanceHours : Nat := 60

theorem service_delay_can_leave_only_twelve_hours_to_file_a_representation :
    representationWindowHours - serviceAfterIssuanceHours = 12 := by
  decide

private def earlyPaymentWindowHours : Nat := 72
private def authorityDecisionWindowHours : Nat := 5 * 24
private def exampleReceiptHour : Nat := 24
private def exampleDecisionHour : Nat := 120

theorem an_on_time_representation_decision_can_follow_the_reduced_payment_deadline :
    exampleDecisionHour - exampleReceiptHour ≤ authorityDecisionWindowHours ∧
    earlyPaymentWindowHours < exampleDecisionHour := by
  decide

private def authorityDecisionWindowDays : Nat := 5
private def exampleDisposalDay : Nat := 4
private def exampleCommunicationDay : Nat := 7

theorem timely_disposal_and_late_communication_have_different_deadline_results :
    exampleDisposalDay ≤ authorityDecisionWindowDays ∧
    authorityDecisionWindowDays < exampleCommunicationDay := by
  decide

private def motorVehicleServiceTextBlocks (feeUnpaid : Bool) : Bool :=
  feeUnpaid

private def canPostUnpaidFee (feeUnpaid : Bool) (daysAfterIssue : Nat)
    (representationPending : Bool) : Bool :=
  feeUnpaid && decide (15 < daysAfterIssue) && !representationPending

theorem a_pending_representation_can_block_posting_while_the_service_text_names_unpaid_fees :
    motorVehicleServiceTextBlocks true = true ∧ canPostUnpaidFee true 16 true = false := by
  exact ⟨rfl, rfl⟩

private def novemberNoticeOverloadSubrule : String := "1A"
private def newOverloadFeeSubrule : String := "3"
private def replacedRule10Subrules : List String := ["1", "2", "3", "4", "5"]

theorem the_november_toll_notice_points_to_the_displaced_overload_subrule :
    replacedRule10Subrules.contains novemberNoticeOverloadSubrule = false ∧
    replacedRule10Subrules.contains newOverloadFeeSubrule = true := by
  exact ⟨rfl, rfl⟩

private def rule10CalculationCrossReference : String := "3"
private def digitalPaymentModeSubrule : String := "3"
private def upiFeeRateSubrule : String := "3A"

theorem the_overload_rate_reference_names_the_payment_mode_paragraph :
    rule10CalculationCrossReference = digitalPaymentModeSubrule ∧
    rule10CalculationCrossReference ≠ upiFeeRateSubrule := by
  decide

private inductive PaymentMethod where
  | fastag
  | upi
  deriving BEq

private def overloadMethodsInGazette : List PaymentMethod := [.fastag, .upi]
private def overloadMethodsInMinistryRelease : List PaymentMethod := [.fastag]

theorem the_overload_summary_omits_a_gazetted_payment_method :
    overloadMethodsInGazette.contains .upi = true ∧
    overloadMethodsInMinistryRelease.contains .upi = false := by
  exact ⟨rfl, rfl⟩

private inductive GazetteSeries where
  | statutoryOrder
  | generalStatutoryRule
  deriving DecidableEq

private def firstGnssLocator : GazetteSeries × Nat := (.statutoryOrder, 3856)
private def secondGnssLocator : GazetteSeries × Nat := (.generalStatutoryRule, 556)

theorem the_same_gnss_amendment_has_two_published_locators :
    firstGnssLocator ≠ secondGnssLocator := by
  decide

private def passTermsAcceptVenue (courtInDelhi : Bool) : Bool :=
  courtInDelhi

private def consumerResidenceVenue (complainantResidesHere : Bool) : Bool :=
  complainantResidesHere

theorem the_pass_terms_and_consumer_statute_allow_different_places :
    passTermsAcceptVenue false = false ∧ consumerResidenceVenue true = true := by
  exact ⟨rfl, rfl⟩

private inductive NoticeRole where
  | registeredOwner
  | nonOwnerDriver
  deriving BEq

private def representationFilers : List NoticeRole := [.registeredOwner, .nonOwnerDriver]
private def expressDecisionRecipients : List NoticeRole := [.registeredOwner]

theorem a_driver_applicant_is_outside_the_express_decision_recipient :
    representationFilers.contains .nonOwnerDriver = true ∧
    expressDecisionRecipients.contains .nonOwnerDriver = false := by
  exact ⟨rfl, rfl⟩

end Legal.IndiaHighwayUserFees
