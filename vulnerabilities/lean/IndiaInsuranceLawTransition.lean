import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaInsuranceLawTransition

-- Dates are represented as YYYYMMDD. Foreign investment and ownership are percentages.
private def insuranceCapitalAmendmentStarted : Nat := 20260205
private def femaInsuranceAmendmentStarted : Nat := 20260502
private def newInsuranceCeiling : Nat := 100
private def formerFemaCeiling : Nat := 74

theorem the_insurance_ceiling_changed_before_the_fema_ceiling :
    insuranceCapitalAmendmentStarted ≤ 20260301 ∧ 20260301 < femaInsuranceAmendmentStarted ∧
    formerFemaCeiling < 90 ∧ 90 ≤ newInsuranceCeiling := by
  decide

private def revisedInsuranceRulesStarted : Nat := 20251230

private def hasResidentTopOfficer (residentTopOfficers : Nat) : Bool :=
  decide (0 < residentTopOfficers)

private def satisfiesFormerFemaResidency (residentTopOfficers residentDirectors directors
    residentManagers managers : Nat) : Bool :=
  hasResidentTopOfficer residentTopOfficers &&
    decide (directors < 2 * residentDirectors) && decide (managers < 2 * residentManagers)

theorem the_earlier_fema_residency_conditions_outlasted_the_insurance_rule :
    revisedInsuranceRulesStarted ≤ 20260115 ∧ 20260115 < femaInsuranceAmendmentStarted ∧
    hasResidentTopOfficer 1 = true ∧ satisfiesFormerFemaResidency 1 2 5 2 5 = false := by
  decide

-- Net owned funds are measured in crore rupees.
private def statutoryNetOwnedFundsFloor : Nat := 1000
private def reinsurerEligibilityFloor : Nat := 5000
private def reinsurerAffidavitThreshold : Nat := 5000

theorem the_reinsurer_branch_eligibility_floor_remains_above_the_statutory_floor :
    statutoryNetOwnedFundsFloor ≤ 2000 ∧ 2000 < reinsurerEligibilityFloor := by
  decide

theorem the_reinsurer_affidavit_excludes_the_exact_eligibility_floor :
    reinsurerEligibilityFloor ≤ 5000 ∧ ¬ reinsurerAffidavitThreshold < 5000 ∧
    statutoryNetOwnedFundsFloor ≤ 5000 := by
  decide

private def julyRegistrationGazette : Nat := 20260731
private def transferorPriorApprovalThreshold : Nat := 5
private def earlierRegulationTransferorThreshold : Nat := 1

theorem the_act_raised_the_transferor_threshold_before_the_regulation :
    insuranceCapitalAmendmentStarted ≤ 20260401 ∧ 20260401 < julyRegistrationGazette ∧
    earlierRegulationTransferorThreshold < 3 ∧ 3 ≤ transferorPriorApprovalThreshold := by
  decide

private def earlierSubsequentTransferPercent : Nat := 1

theorem the_earlier_subsequent_transfer_clause_compares_the_capital_with_itself
    (capital : Nat) (positive : 0 < capital) :
    capital * earlierSubsequentTransferPercent < capital * 100 := by
  apply Nat.mul_lt_mul_of_pos_left _ positive
  decide

private def originalManagementRestrictionAnniversary : Nat := 19510601
private def amendedManagementRestrictionAnniversary : Nat := 20270205

theorem the_replaced_management_restriction_starts_a_new_one_year_period :
    originalManagementRestrictionAnniversary < 20261209 ∧
    insuranceCapitalAmendmentStarted < 20261209 ∧
    20261209 < amendedManagementRestrictionAnniversary := by
  decide

private inductive InvestmentCertificateReference where
  | formerSection27A5
  | provisoToSection272
  deriving DecidableEq

private def returnInventoryReference : InvestmentCertificateReference := .formerSection27A5
private def amendedFormSixReference : InvestmentCertificateReference := .provisoToSection272

theorem the_return_inventory_retains_the_form_six_reference_amended_in_july :
    returnInventoryReference ≠ amendedFormSixReference := by
  decide

private def inquiryRuleAmended : Nat := 20261130

private inductive PenaltyAddress where
  | formerSection42D8
  | formerSection42D9
  | section105BA
  deriving DecidableEq

private def formerInquiryAddresses : List PenaltyAddress := [.formerSection42D8, .formerSection42D9]
private def amendedInquiryAddresses : List PenaltyAddress := [.section105BA]

theorem the_adjudication_rules_retained_the_former_penalty_addresses_until_november :
    insuranceCapitalAmendmentStarted ≤ 20261001 ∧ 20261001 < inquiryRuleAmended ∧
    formerInquiryAddresses.contains .section105BA = false ∧
    amendedInquiryAddresses.contains .section105BA = true := by
  decide

private def evidenceReplacementStarted : Nat := 20240701
private def earlierEvidenceReference : Nat := 1872
private def successorEvidenceReference : Nat := 2023

theorem the_inquiry_rule_named_the_repealed_evidence_act_until_its_correction :
    evidenceReplacementStarted < 20261001 ∧ 20261001 < inquiryRuleAmended ∧
    earlierEvidenceReference ≠ successorEvidenceReference := by
  decide

private def publicServiceCentreSuspensionSchedule : Nat := 6
private def publicServiceCentreAnnualFeeSchedule : Nat := 8

theorem the_public_service_centre_suspension_points_away_from_the_fee_schedule :
    publicServiceCentreSuspensionSchedule ≠ publicServiceCentreAnnualFeeSchedule := by
  decide

private def corporateAgentReplacementDeadline : Nat := 20270131
private def corporateAgentLateWindowEnd : Nat := 20270331

theorem a_timely_corporate_agent_application_can_receive_a_certificate_in_the_late_fee_window :
    20270129 < corporateAgentReplacementDeadline ∧
    corporateAgentReplacementDeadline ≤ 20270215 ∧
    20270215 ≤ corporateAgentLateWindowEnd := by
  decide

private def ifscCircularCommenced : Nat := 20261112
private def hypotheticalLegacyExpiry : Nat := 20261215

private def continuesUnderAmendedAct (feePaid suspended cancelled : Bool) : Bool :=
  feePaid && !suspended && !cancelled

private def legacyReplacementDue (day : Nat) : Bool :=
  decide (ifscCircularCommenced ≤ day ∧ hypotheticalLegacyExpiry ≤ day)

theorem a_legacy_ifsc_certificate_can_require_an_application_at_the_previous_expiry :
    legacyReplacementDue hypotheticalLegacyExpiry = true ∧
    continuesUnderAmendedAct true false false = true := by
  exact ⟨rfl, rfl⟩

private def circularComplaintResolutionDays : Nat := 14
private def portalComplaintResolutionDays : Nat := 15

theorem the_portal_faq_gives_the_insurer_an_extra_day_to_resolve_the_complaint :
    circularComplaintResolutionDays < 15 ∧ 15 ≤ portalComplaintResolutionDays := by
  decide

private def portalNoReplyWaitDays : Nat := 15
private def calendarMonthAfterJuneFirst : Nat := 20260701

theorem the_portal_referral_date_can_precede_the_ombudsman_no_reply_gate :
    portalNoReplyWaitDays < 19 ∧ 20260620 < calendarMonthAfterJuneFirst := by
  decide

private def anniversaryOfDispatchMonthExpiry : Nat := 20270701
private def anniversaryOfReceiptMonthExpiry : Nat := 20270715

theorem the_ombudsman_eligibility_and_limitation_rules_use_different_postal_events :
    anniversaryOfDispatchMonthExpiry < 20270707 ∧ 20270707 < anniversaryOfReceiptMonthExpiry := by
  decide

private def anniversaryOfRejectingOrderDate : Nat := 20270605
private def anniversaryOfReceivingRejection : Nat := 20270612

theorem the_council_checklist_can_start_limitation_before_the_order_is_received :
    anniversaryOfRejectingOrderDate < 20270608 ∧ 20270608 < anniversaryOfReceivingRejection := by
  decide

-- Loss, payment and award limits are measured in lakh rupees.
private def ombudsmanAwardCeiling : Nat := 50

theorem the_council_faqs_loss_ceiling_and_award_ceiling_classify_the_same_claim_differently :
    ombudsmanAwardCeiling < 55 ∧ 55 - 10 ≤ ombudsmanAwardCeiling := by
  decide

private inductive AwardFeature where
  | compliancePeriod
  | interest
  | bindingEffect
  | dedicatedAppeal
  deriving DecidableEq

private def awardRuleFeatures : List AwardFeature := [.compliancePeriod, .interest, .bindingEffect]
private def circularAppealFeature : AwardFeature := .dedicatedAppeal
private def draftAdditionalFeature : AwardFeature := .dedicatedAppeal

theorem the_policyholder_circular_refers_to_an_appeal_which_the_award_rule_does_not_supply :
    awardRuleFeatures.contains circularAppealFeature = false ∧
    circularAppealFeature = draftAdditionalFeature := by
  decide

end Legal.IndiaInsuranceLawTransition
