import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaLandAcquisitionAndRehabilitation

-- The absent claimant receives the claims notice before the Collector makes the award.
private def claimsNoticeDay : Nat := 0
private def collectorAwardDay : Nat := 100
private def awardNoticeDay : Nat := 110
private def sixWeekPeriod : Nat := 42

theorem claims_notice_clock_can_expire_before_an_award_exists :
    claimsNoticeDay + sixWeekPeriod < collectorAwardDay ∧
    collectorAwardDay < awardNoticeDay + sixWeekPeriod := by
  decide

-- Months on an illustrative timeline. The award predates possession.
private def assessmentNotificationMonth : Nat := 0
private def preliminaryNotificationMonth : Nat := 3
private def collectorAwardMonth : Nat := 12

theorem collector_and_authority_additional_amounts_can_use_different_periods :
    collectorAwardMonth - assessmentNotificationMonth = 12 ∧
    collectorAwardMonth - preliminaryNotificationMonth = 9 := by
  decide

private def assessmentNotificationInExemptCase : Option Nat := none
private def preliminaryNotificationInExemptCase : Option Nat := some 3

theorem lawful_assessment_exemption_can_leave_the_collector_clock_without_its_trigger :
    assessmentNotificationInExemptCase = none ∧ preliminaryNotificationInExemptCase ≠ none := by
  decide

private inductive Purchaser where
  | privateCompany
  | government
  | governmentCompany
  | governmentAssistedSociety
  deriving DecidableEq

-- Membership concerns the express wording, not all possible extensions of “includes”.
private def expresslySpecifiedUnderCentralText : List Purchaser := [.privateCompany]
private def expresslySpecifiedInHaryanaAndAssam : List Purchaser :=
  [.government, .governmentCompany, .governmentAssistedSociety]

theorem central_private_purchase_trigger_excludes_an_expressly_specified_private_company :
    expresslySpecifiedUnderCentralText.contains .privateCompany = true ∧
    expresslySpecifiedInHaryanaAndAssam.contains .privateCompany = false := by
  decide

private def socialCosts : Nat := 100
private def potentialBenefits : Nat := 100

theorem equal_costs_and_benefits_satisfy_neither_strict_expert_group_comparison :
    ¬ potentialBenefits < socialCosts ∧ ¬ socialCosts < potentialBenefits := by
  decide

private def gramSabhaFormAllowsRefusal : Bool := true
private def refusingResolutionAffirmativelyConsents : Bool := false

theorem gram_sabha_refusal_fits_the_form_but_lacks_affirmative_consent :
    gramSabhaFormAllowsRefusal = true ∧ refusingResolutionAffirmativelyConsents = false := by
  decide

private def markYesToAgreement : Bool := true
private def markYesToDisagreement : Bool := true

theorem two_yes_answers_on_the_consent_form_do_not_express_an_exclusive_choice :
    markYesToAgreement = true ∧ markYesToDisagreement = true ∧
    (markYesToAgreement != markYesToDisagreement) = false := by
  decide

private def draftIsReadyAtPriorDisclosureDate : Bool := false
private def draftWasSuppliedForConsentMeeting : Bool := false

private def conditionalDraftDisclosure (draftReady supplied : Bool) : Bool :=
  !draftReady || supplied

theorem consent_meeting_can_meet_the_conditional_rule_without_receiving_a_draft :
    conditionalDraftDisclosure draftIsReadyAtPriorDisclosureDate
      draftWasSuppliedForConsentMeeting = true ∧ draftWasSuppliedForConsentMeeting = false := by
  decide

private def knownUnusedSitesAtReport : Nat := 1

theorem reusing_an_identified_unused_site_cannot_be_reported_as_zero_unused_sites :
    0 < knownUnusedSitesAtReport ∧ ¬ knownUnusedSitesAtReport = 0 := by
  decide

-- Square metres. The example loss of 8,000 m² is below the schedule's 2.5-acre ceiling.
private def printedDevelopmentPlanCeiling : Nat := 4000
private def eligibleScheduledFamilyAreaLost : Nat := 8000

theorem development_plan_form_cap_is_below_the_example_statutory_land_entitlement :
    printedDevelopmentPlanCeiling < eligibleScheduledFamilyAreaLost := by
  decide

private inductive ReturnHearingParty where
  | requiringBody
  | originalOwner
  deriving DecidableEq

private def expresslyNotifiedForReturnDecision : List ReturnHearingParty := [.requiringBody]

theorem return_rule_names_the_requiring_body_but_not_the_owner_for_notice :
    expresslyNotifiedForReturnDecision.contains .requiringBody = true ∧
    expresslyNotifiedForReturnDecision.contains .originalOwner = false := by
  decide

-- Day 0 is publication of the section 21 notice. Advance tender is assumed.
private def urgencyNoticeMinimumDays : Nat := 30
private def exampleUrgentPossessionDay : Nat := 31
private def exampleClaimsAppearanceDay : Nat := 90

theorem urgent_possession_can_precede_the_appearance_date_in_the_claims_notice :
    urgencyNoticeMinimumDays < exampleUrgentPossessionDay ∧
    exampleUrgentPossessionDay < exampleClaimsAppearanceDay := by
  decide

private def legacyPossessionMissing : Bool := true
private def legacyPaymentMissing : Bool := false

theorem one_missing_legacy_condition_separates_printed_or_from_indore_and :
    (legacyPossessionMissing || legacyPaymentMissing) = true ∧
    (legacyPossessionMissing && legacyPaymentMissing) = false := by
  decide

private def yearsFromAwardToAcquirerMutation : Nat := 2
private def maharashtraMutationWindowYears : Nat := 3
private def independentPossessionEventShown : Bool := false

theorem timely_maharashtra_mutation_can_trigger_deemed_possession_without_separate_event :
    yearsFromAwardToAcquirerMutation ≤ maharashtraMutationWindowYears ∧
    independentPossessionEventShown = false := by
  decide

-- Nominal rupees for one assumed displaced family eligible for all three items.
private def exampleSection27Compensation : Nat := 200000
private def maharashtraLumpSumPercent : Nat := 50
private def centralMonthlySubsistence : Nat := 3000
private def centralTransportAllowance : Nat := 50000
private def centralResettlementAllowance : Nat := 50000

theorem maharashtra_half_compensation_formula_can_be_below_three_nominal_items :
    exampleSection27Compensation * maharashtraLumpSumPercent / 100 = 100000 ∧
    exampleSection27Compensation * maharashtraLumpSumPercent / 100 <
      12 * centralMonthlySubsistence + centralTransportAllowance + centralResettlementAllowance := by
  decide

-- YYYYMMDD. The witness lies well away from either disputed anniversary day.
private def originalMaharashtraWindowAnniversary : Nat := 20190426
private def exampleDateBetweenMaharashtraWindows : Nat := 20200101
private def commencementOfMaharashtraReset : Nat := 20220120
private def resetMaharashtraWindowAnniversary : Nat := 20230120

theorem maharashtra_fifth_schedule_notice_window_was_reset_after_original_anniversary :
    originalMaharashtraWindowAnniversary < exampleDateBetweenMaharashtraWindows ∧
    exampleDateBetweenMaharashtraWindows < commencementOfMaharashtraReset ∧
    commencementOfMaharashtraReset < resetMaharashtraWindowAnniversary := by
  decide

private def interestedPersonsInNegotiatedAward : Nat := 2
private def interestedPersonsWhoAppeared : Nat := 1
private def interestedPersonsWhoSigned : Nat := 1

theorem agreement_of_all_appearers_can_leave_one_interested_person_outside_it :
    interestedPersonsWhoSigned = interestedPersonsWhoAppeared ∧
    interestedPersonsWhoSigned < interestedPersonsInNegotiatedAward := by
  decide

private inductive AssamAffectedFamily where
  | agreeingLandowner
  | otherAffectedFamily
  deriving DecidableEq

private def lumpSumRecipientsInAssamVoluntaryRoute : List AssamAffectedFamily :=
  [.otherAffectedFamily]
private def familiesExpresslyNamedInAssamNonDisadvantageProviso : List AssamAffectedFamily :=
  [.agreeingLandowner]

theorem assam_voluntary_route_names_different_groups_for_payment_and_safeguard :
    lumpSumRecipientsInAssamVoluntaryRoute.contains .otherAffectedFamily = true ∧
    familiesExpresslyNamedInAssamNonDisadvantageProviso.contains .otherAffectedFamily = false := by
  decide

private def newCriminalProcedureStarts : Nat := 20240701
private def assamAmendmentPublished : Nat := 20250517
private def assamPrintedSanctionSection : Nat := 197
private def replacementPublicServantSanctionSection : Nat := 218
private def replacementDeemedSanctionDays : Nat := 120

theorem assam_post_replacement_act_uses_earlier_sanction_section :
    newCriminalProcedureStarts < assamAmendmentPublished ∧
    assamPrintedSanctionSection ≠ replacementPublicServantSanctionSection ∧
    replacementDeemedSanctionDays = 120 := by
  decide

private def haryanaDeemedSection24And101ADate : Nat := 20140101
private def indiaCodeAnnotationForHaryanaAct : Nat := 20180509

theorem haryana_retroactive_commencement_differs_from_india_code_annotation :
    haryanaDeemedSection24And101ADate < indiaCodeAnnotationForHaryanaAct := by
  decide

private def highCourtOrdinaryAppealDays : Nat := 60
private def furtherDaysNamedInSection74 : Nat := 60
private def exampleHighCourtAppealDay : Nat := 130
private def sectionFiveAvailableUnderGlobalMill : Bool := true

theorem the_two_printed_appeal_periods_do_not_exhaust_condonation_after_global_mill :
    highCourtOrdinaryAppealDays + furtherDaysNamedInSection74 < exampleHighCourtAppealDay ∧
    sectionFiveAvailableUnderGlobalMill = true := by
  decide

private def exampleGazetteNoticeDay : Nat := 0
private def exampleLaterLocalPublicationDay : Nat := 14
private def objectionsAllowedDays : Nat := 60
private def exampleObjectionFilingDay : Nat := 65

theorem form_gazette_date_and_later_local_notice_can_give_different_objection_results :
    exampleGazetteNoticeDay + objectionsAllowedDays < exampleObjectionFilingDay ∧
    exampleObjectionFilingDay ≤ exampleLaterLocalPublicationDay + objectionsAllowedDays := by
  decide

end Legal.IndiaLandAcquisitionAndRehabilitation
