/-!
Checks of transcribed arbitration provisions, judgments and published guidance.
Calendar units, procedural events and source editions remain distinct. The models
encode the cited conditions and leave their application to individual facts open.
-/

namespace IndiaArbitrationAndAwards

private def territorialConciliationParts : Nat × Nat := (2, 3)
private def centralConciliationPart : Nat := 3

theorem early_territorial_conciliation_cites_the_foreign_awards_part :
    territorialConciliationParts.1 ≠ centralConciliationPart ∧
    territorialConciliationParts.2 = centralConciliationPart := by decide

private def mediationClauseLabels : List String := ["a", "b", "c", "d", "e", "f", "g", "h"]
private def jkEarlySettlementTargets : List String := ["iii", "iv", "v"]
private def jkLateSettlementTargets : List String := ["iii", "iv", "v"]
private def ladakhSettlementTargets : List String := ["c", "d", "e"]
private def combinedEditionTargets : List String := ["iii", "iv", "v"]

theorem jk_early_settlement_locator_has_no_printed_target :
    jkEarlySettlementTargets.all (fun label => !mediationClauseLabels.contains label) = true := by
  decide

theorem jk_late_settlement_locator_has_no_printed_target :
    jkLateSettlementTargets.all (fun label => !mediationClauseLabels.contains label) = true := by
  decide

theorem ladakh_gazette_and_combined_edition_have_different_settlement_locators :
    ladakhSettlementTargets.all mediationClauseLabels.contains = true ∧
    ladakhSettlementTargets ≠ combinedEditionTargets := by decide

private def centralPatentIllegality : String × Nat × Bool := ("34(2A)", 2015, false)
private def adaptedPatentIllegality : String × Nat × Bool := ("34(2A)", 2020, true)

theorem territory_insertions_reuse_the_existing_patent_illegality_label :
    adaptedPatentIllegality.1 = centralPatentIllegality.1 ∧
    centralPatentIllegality.2.1 < adaptedPatentIllegality.2.1 ∧
    centralPatentIllegality.2.2 ≠ adaptedPatentIllegality.2.2 := by decide

private def awardClock (territorial : Bool) : String × Nat :=
  if territorial then ("written appointment notice to all arbitrators", 12)
  else ("completion of pleadings", 12)

theorem twelve_month_award_clocks_can_begin_at_different_events :
    (awardClock true).2 = (awardClock false).2 ∧
    (awardClock true).1 ≠ (awardClock false).1 := by decide

private def awardPeriodStatedAsRequired (territorial international : Bool) : Bool :=
  territorial || !international

theorem the_general_international_endeavour_is_absent_from_the_adapted_wording :
    awardPeriodStatedAsRequired false true = false ∧
    awardPeriodStatedAsRequired true true = true ∧
    awardPeriodStatedAsRequired false false = true := by decide

private def centralExtensionProvisos : List Nat := [1, 2, 3]
private def omittedTerritorialProvisos : List Nat := [2, 3]
private def territorialExtensionProvisos : List Nat :=
  centralExtensionProvisos.filter (fun number => !omittedTerritorialProvisos.contains number)

theorem adapted_extension_text_omits_the_pending_application_proviso :
    centralExtensionProvisos.contains 2 = true ∧
    territorialExtensionProvisos.contains 2 = false := by decide

theorem adapted_extension_text_omits_the_fee_hearing_proviso :
    centralExtensionProvisos.contains 3 = true ∧
    territorialExtensionProvisos.contains 3 = false ∧
    territorialExtensionProvisos.contains 1 = true := by decide

private def challengePeriods (territorial : Bool) : Nat × Nat :=
  if territorial then (6, 60) else (3, 30)

theorem the_territorial_award_challenge_changes_both_time_periods :
    challengePeriods false = (3, 30) ∧ challengePeriods true = (6, 60) := by decide

private def referralCourtProvision (principalSection : Nat) (consent : Bool) : Option String :=
  if !consent then none
  else if [9, 11].contains principalSection then some "8A"
  else if [34, 37].contains principalSection then some "8B"
  else none

theorem local_consent_referrals_have_two_separate_petition_routes :
    referralCourtProvision 9 true = some "8A" ∧ referralCourtProvision 11 true = some "8A" ∧
    referralCourtProvision 34 true = some "8B" ∧ referralCourtProvision 37 true = some "8B" ∧
    referralCourtProvision 34 false = none ∧ referralCourtProvision 36 true = none := by decide

private def settlementEffect (afterAward : Bool) : String × Nat :=
  if afterAward then ("modified arbitral award", 36) else ("same status as an arbitral award", 36)

theorem local_settlement_routes_share_enforcement_without_the_same_description :
    (settlementEffect true).2 = (settlementEffect false).2 ∧
    (settlementEffect true).1 ≠ (settlementEffect false).1 := by decide

private def section43Subsections (bihar : Bool) : List Nat :=
  if bihar then [1, 2, 4] else [1, 2, 3, 4]

theorem bihar_text_omits_the_contractual_hardship_extension_subsection :
    (section43Subsections true).contains 3 = false ∧
    (section43Subsections false).contains 3 = true ∧
    ([1, 2, 4] : List Nat).all (section43Subsections true).contains = true := by decide

private def oldArbitrationAct : Nat × Nat := (10, 1940)
private def assamUniversityArbitrationCitation : Nat × Nat := (2, 1940)

theorem assam_university_prints_the_old_acts_year_with_a_different_act_number :
    assamUniversityArbitrationCitation.2 = oldArbitrationAct.2 ∧
    assamUniversityArbitrationCitation.1 ≠ oldArbitrationAct.1 := by decide

private def nagalandUniversityArbitrationCitation : Nat × Nat := (2, 1940)

theorem nagaland_university_margin_gives_the_old_act_a_different_number :
    nagalandUniversityArbitrationCitation.2 = oldArbitrationAct.2 ∧
    nagalandUniversityArbitrationCitation.1 ≠ oldArbitrationAct.1 := by decide

private def legacyArbitrationRule (commencedBefore partiesAgreedOtherwise : Bool) : Bool :=
  commencedBefore && !partiesAgreedOtherwise

theorem the_repealed_arbitration_regime_survives_only_on_the_modelled_savings_route :
    legacyArbitrationRule true false = true ∧
    legacyArbitrationRule true true = false ∧
    legacyArbitrationRule false false = false := by decide

private def article119 (filingAward : Bool) : String × Nat :=
  if filingAward then ("service of notice of making", 30)
  else ("service of notice of filing", 30)

theorem article_119_uses_different_notices_for_equal_thirty_day_periods :
    (article119 true).2 = (article119 false).2 ∧
    (article119 true).1 ≠ (article119 false).1 := by decide

private def maharashtraFeeSuitException : Nat × Nat := (10, 1940)
private def presentArbitrationAct : Nat × Nat := (26, 1996)

theorem maharashtra_declaration_fee_exception_still_names_the_1940_act :
    maharashtraFeeSuitException = oldArbitrationAct ∧
    maharashtraFeeSuitException ≠ presentArbitrationAct := by decide

private def maharashtraScheduleTwoApplication : (Nat × Nat) × Nat × Nat :=
  ((10, 1940), 20, 50)

theorem maharashtra_schedule_two_fee_locator_targets_1940_section_20 :
    maharashtraScheduleTwoApplication = (oldArbitrationAct, 20, 50) ∧
    maharashtraScheduleTwoApplication.1 ≠ presentArbitrationAct := by decide

private def maharashtraAwardFeeFraction (special1996Entry : Bool) : Nat × Nat :=
  if special1996Entry then (1, 2) else (1, 1)

theorem maharashtra_set_aside_schedule_has_a_distinct_1996_award_fee :
    maharashtraAwardFeeFraction true = (1, 2) ∧
    maharashtraAwardFeeFraction false = (1, 1) := by decide

private def maharashtraRepealSaving (pendingAtCommencement existingInstrument : Bool) : Bool :=
  pendingAtCommencement || existingInstrument

theorem the_maharashtra_industrial_repeal_saves_proceedings_and_existing_awards :
    maharashtraRepealSaving true false = true ∧
    maharashtraRepealSaving false true = true ∧
    maharashtraRepealSaving false false = false := by decide

private def securitiesArbitrationTransfer
    (pendingBeforeAmendment under1940 section9AMatter isAppeal : Bool) : Bool :=
  pendingBeforeAmendment && under1940 && section9AMatter && !isAppeal

theorem securities_special_court_transfer_requires_the_saved_case_conditions :
    securitiesArbitrationTransfer true true true false = true ∧
    securitiesArbitrationTransfer false true true false = false ∧
    securitiesArbitrationTransfer true false true false = false ∧
    securitiesArbitrationTransfer true true false false = false ∧
    securitiesArbitrationTransfer true true true true = false := by decide

private def securitiesAppeal (interlocutory : Bool) (days : Nat) (sufficientCause : Bool) : Bool :=
  !interlocutory && (decide (days ≤ 30) || sufficientCause)

theorem securities_special_court_appeal_separates_order_type_and_condonation :
    securitiesAppeal false 30 false = true ∧ securitiesAppeal false 31 false = false ∧
    securitiesAppeal false 31 true = true ∧ securitiesAppeal true 30 true = false := by decide

private def commencement2019 : List Nat := [1, 4, 5, 6, 7, 8, 9, 11, 12, 13, 15]
private def commencement2023 : List Nat := [10]

theorem the_two_commencement_notices_do_not_appoint_the_section_11_rewrite :
    commencement2019.contains 10 = false ∧ commencement2023.contains 10 = true ∧
    (commencement2019 ++ commencement2023).contains 3 = false := by decide

private def eligibilityWaiver (afterDispute expressInWriting : Bool) : Bool :=
  afterDispute && expressInWriting

theorem a_disqualification_waiver_requires_post_dispute_express_writing :
    eligibilityWaiver true true = true ∧ eligibilityWaiver false true = false ∧
    eligibilityWaiver true false = false := by decide

private def newCoreProspectivity (members : Nat) (afterJudgment : Bool) : Bool :=
  decide (members = 3) && afterJudgment

theorem core_prospectivity_is_conditioned_on_appointments_to_three_member_tribunals :
    newCoreProspectivity 3 true = true ∧ newCoreProspectivity 3 false = false ∧
    newCoreProspectivity 1 true = false := by decide

private def panelEqualityGate (panelExists forcedToChooseFromIt : Bool) : Bool :=
  !(panelExists && forcedToChooseFromIt)

theorem curating_a_panel_and_requiring_the_other_party_to_use_it_are_distinct :
    panelEqualityGate true false = true ∧ panelEqualityGate true true = false := by decide

private def severedAgreement (agreementExists invalidAppointment negativeCovenant : Bool) :
    Bool × Bool × Bool :=
  (agreementExists, !invalidAppointment, !(invalidAppointment && negativeCovenant))

theorem the_recorded_severance_preserves_the_agreement_with_both_restrictions_removed :
    severedAgreement true true true = (true, false, false) ∧
    severedAgreement true false true = (true, true, true) := by decide

private def appointmentRule (substitute : Bool) : String :=
  if substitute then "rules applicable to the replaced arbitrator"
  else "original appointment"

theorem replacement_refers_to_the_rule_that_governed_the_original_appointment :
    appointmentRule true = "rules applicable to the replaced arbitrator" ∧
    appointmentRule true ≠ appointmentRule false := by decide

private def defaultBiasChallengePeriod : String × Nat :=
  ("awareness of constitution or specified circumstances", 15)

private def failedBiasChallenge (challengeRejected : Bool) : Option Nat :=
  if challengeRejected then some 34 else none

theorem the_ordinary_challenge_clock_and_later_award_challenge_are_separate :
    defaultBiasChallengePeriod = ("awareness of constitution or specified circumstances", 15) ∧
    failedBiasChallenge true = some 34 ∧ failedBiasChallenge false = none := by decide

private def preArbitrationInterimLimit (furtherTime : Option Nat) : Nat :=
  furtherTime.getD 90

theorem the_pre_arbitration_clock_allows_court_determined_further_time :
    preArbitrationInterimLimit none = 90 ∧ preArbitrationInterimLimit (some 105) = 105 := by
  decide

private def courtInterimRoute (constituted remedyEfficacious : Bool) : Bool :=
  !constituted || !remedyEfficacious

theorem constitution_of_the_tribunal_changes_the_interim_court_gate :
    courtInterimRoute false true = true ∧ courtInterimRoute true true = false ∧
    courtInterimRoute true false = true := by decide

private def statutoryCommencement (agreed alternativeTriggered received : Bool) : Bool :=
  if agreed then alternativeTriggered else received

theorem statutory_commencement_uses_receipt_when_no_alternative_is_agreed :
    statutoryCommencement false true false = false ∧
    statutoryCommencement false false true = true ∧
    statutoryCommencement true true false = true := by decide

private def pleadingAndAwardClocks : (String × Nat) × (String × Nat) :=
  (("written appointment notice", 6), ("completion of pleadings", 12))

theorem the_pleading_clock_and_general_award_clock_use_distinct_events :
    pleadingAndAwardClocks.1.1 ≠ pleadingAndAwardClocks.2.1 ∧
    pleadingAndAwardClocks.1.2 = 6 ∧ pleadingAndAwardClocks.2.2 = 12 := by decide

private def consentExtensionAllowed (consent : Bool) (months : Nat) : Bool :=
  consent && decide (months ≤ 6)

theorem agreement_alone_cannot_extend_the_award_period_beyond_six_months :
    consentExtensionAllowed true 6 = true ∧ consentExtensionAllowed true 7 = false ∧
    consentExtensionAllowed false 6 = false := by decide

private def courtExtensionMayBeGranted (partyApplied sufficientCause : Bool) : Bool :=
  partyApplied && sufficientCause

theorem a_late_court_extension_application_still_needs_sufficient_cause :
    courtExtensionMayBeGranted true true = true ∧
    courtExtensionMayBeGranted true false = false ∧
    courtExtensionMayBeGranted false true = false := by decide

private def generalFeeReductionLimit (attributable : Bool) (months : Nat) : Nat :=
  if attributable then months * 5 else 0

theorem the_arbitrator_fee_limit_depends_on_attributable_months :
    generalFeeReductionLimit true 3 = 15 ∧ generalFeeReductionLimit false 3 = 0 := by decide

private def extensionDisposalTarget : String × Nat × Bool :=
  ("service of notice on the opposite party", 60, false)

theorem the_extension_disposal_target_is_a_service_based_sixty_day_endeavour :
    extensionDisposalTarget = ("service of notice on the opposite party", 60, false) := by decide

private def fastTrack (writtenAgreement atOrBeforeAppointment : Bool) : Option (String × Nat) :=
  if writtenAgreement && atOrBeforeAppointment then some ("entering the reference", 6) else none

theorem fast_track_has_a_written_election_and_its_own_award_clock :
    fastTrack true true = some ("entering the reference", 6) ∧
    fastTrack false true = none ∧ fastTrack true false = none := by decide

private def section34Event (section33Request : Bool) : String :=
  if section33Request then "disposal of section 33 request" else "receipt of award"

theorem an_applicable_section_33_request_changes_the_section_34_start_event :
    section34Event true = "disposal of section 33 request" ∧
    section34Event false = "receipt of award" ∧ section34Event true ≠ section34Event false := by decide

private def interpretationMayBeRequested (agreement : Bool) : Bool := agreement
private def section33Dates : Nat × Nat × Nat := (30, 30, 60)

theorem interpretation_by_agreement_and_additional_award_clocks_are_distinct :
    interpretationMayBeRequested false = false ∧ interpretationMayBeRequested true = true ∧
    section33Dates = (30, 30, 60) := by decide

private def challengeCanBeEntertained (withinBase sufficientCause : Bool) (daysAfter : Nat) : Bool :=
  withinBase || (sufficientCause && decide (daysAfter ≤ (challengePeriods false).2))

theorem sufficient_cause_does_not_displace_the_general_thirty_day_grace_limit :
    challengeCanBeEntertained true false 0 = true ∧
    challengeCanBeEntertained false true 30 = true ∧
    challengeCanBeEntertained false true 31 = false ∧
    challengeCanBeEntertained false false 1 = false := by decide

private def courtClosureRule (prescribedPeriod courtClosed : Bool) : Bool :=
  prescribedPeriod && courtClosed

theorem the_limitation_act_closure_rule_reaches_the_base_period_only :
    courtClosureRule true true = true ∧ courtClosureRule false true = false ∧
    courtClosureRule true false = false := by decide

private def generalClausesHolidayRoute (limitationActApplies : Bool) : Bool :=
  !limitationActApplies

theorem the_general_clauses_holiday_rule_excludes_limitation_act_proceedings :
    generalClausesHolidayRoute true = false ∧ generalClausesHolidayRoute false = true := by decide

private def partialAnnulmentAvailable (groundEstablished separable : Bool) : Bool :=
  groundEstablished && separable

theorem setting_aside_part_of_an_award_requires_a_separable_affected_part :
    partialAnnulmentAvailable true true = true ∧
    partialAnnulmentAvailable true false = false ∧
    partialAnnulmentAvailable false true = false := by decide

private def summarySeveranceLocator : Nat × String := (32, "2(a)(iv)")
private def majoritySeveranceLocator : Nat × String := (34, "2(a)(iv)")
private def termination32aSublabels : List String := []

theorem the_courts_public_summary_cites_an_absent_locator_in_section_32 :
    summarySeveranceLocator.2 = majoritySeveranceLocator.2 ∧
    summarySeveranceLocator.1 ≠ majoritySeveranceLocator.1 ∧
    termination32aSublabels.contains "iv" = false := by decide

private def correctAwardError (manifest meritsReview : Bool) : Bool :=
  manifest && !meritsReview

theorem a_manifest_correction_has_a_different_gate_from_merits_review :
    correctAwardError true false = true ∧ correctAwardError true true = false ∧
    correctAwardError false false = false := by decide

private def limitedInterestAdjustment (postAward justified : Bool) : Bool :=
  postAward && justified

theorem the_recorded_interest_modification_power_is_for_justified_post_award_interest :
    limitedInterestAdjustment true true = true ∧ limitedInterestAdjustment false true = false ∧
    limitedInterestAdjustment true false = false := by decide

private def constitutionalModification (supremeCourt restraintSatisfied : Bool) : Bool :=
  supremeCourt && restraintSatisfied

theorem article_142_modification_uses_a_separate_constitutional_power :
    constitutionalModification true true = true ∧ constitutionalModification false true = false ∧
    constitutionalModification true false = false := by decide

private def section34Adjournment (pending requested appropriate : Bool) : Bool :=
  pending && requested && appropriate

theorem section_34_4_requires_a_pending_challenge_and_a_partys_request :
    section34Adjournment true true true = true ∧ section34Adjournment true false true = false ∧
    section34Adjournment false true true = false ∧ section34Adjournment true true false = false := by
  decide

private def domesticAwardEnforceable (challengePeriodExpired _challengeFiled stayOrdered : Bool) :
    Bool :=
  challengePeriodExpired && !stayOrdered

theorem a_domestic_award_challenge_is_not_an_automatic_stay :
    domesticAwardEnforceable true true false = true ∧
    domesticAwardEnforceable true true true = false ∧
    domesticAwardEnforceable false false false = false := by decide

private def unconditionalFraudStay (application primaFacieFraudOrCorruption : Bool) : Bool :=
  application && primaFacieFraudOrCorruption

theorem unconditional_fraud_stay_requires_a_prima_facie_finding_on_application :
    unconditionalFraudStay true true = true ∧ unconditionalFraudStay true false = false ∧
    unconditionalFraudStay false true = false := by decide

private def ordinaryAppeal37 (orderListed secondAppeal : Bool) : Bool :=
  orderListed && !secondAppeal

theorem an_ordinary_section_37_appeal_needs_a_listed_order_and_is_not_second :
    ordinaryAppeal37 true false = true ∧ ordinaryAppeal37 false false = false ∧
    ordinaryAppeal37 true true = false := by decide

private def appealRegime (commercialCourtsRoute : Bool) : String × Option Nat :=
  if commercialCourtsRoute then ("Commercial Courts Act section 13", some 60)
  else ("Limitation Act articles 116 and 117", none)

theorem the_commercial_sixty_day_rule_does_not_supply_every_arbitration_appeal_deadline :
    appealRegime true = ("Commercial Courts Act section 13", some 60) ∧
    (appealRegime false).1 = "Limitation Act articles 116 and 117" := by decide

private def foreignAwardOrdinaryAppeal (order : String) : Bool :=
  ["refusal to refer", "refusal to enforce"].contains order

theorem a_new_york_convention_enforcement_order_has_a_directional_appeal_gate :
    foreignAwardOrdinaryAppeal "refusal to enforce" = true ∧
    foreignAwardOrdinaryAppeal "order to enforce" = false ∧
    foreignAwardOrdinaryAppeal "refusal to refer" = true := by decide

private def foreignAwardDeemedDecree (courtSatisfied : Bool) : Bool := courtSatisfied

theorem a_foreign_award_becomes_a_deemed_decree_after_the_enforcement_decision :
    foreignAwardDeemedDecree false = false ∧ foreignAwardDeemedDecree true = true := by decide

private def lateAwardState (extensionGranted : Bool) : String :=
  if extensionGranted then "assess given the extension order" else "unenforceable"

theorem a_rendered_late_award_can_leave_an_extension_application_open_while_unenforceable :
    courtExtensionMayBeGranted true true = true ∧ lateAwardState false = "unenforceable" ∧
    lateAwardState true ≠ lateAwardState false := by decide

private def extensionForum (international _appointedUnderSection11 : Bool) : String :=
  if international then "section 2(1)(e)(ii) High Court" else "section 2(1)(e)(i) court"

theorem appointment_under_section_11_does_not_select_the_section_29a_forum :
    extensionForum false true = extensionForum false false ∧
    extensionForum false true = "section 2(1)(e)(i) court" ∧
    extensionForum true true = "section 2(1)(e)(ii) High Court" := by decide

private def section42Anchor (partOne courtApplication section11 : Bool) : Bool :=
  partOne && courtApplication && !section11

theorem a_section_11_appointment_application_does_not_create_the_section_42_anchor :
    section42Anchor true true false = true ∧ section42Anchor true true true = false ∧
    section42Anchor true false false = false := by decide

private def amendedChallengeApplies (filingDate : Nat) : Bool :=
  decide (20151023 ≤ filingDate)

theorem the_recorded_2015_transition_turns_on_the_challenge_filing_date :
    amendedChallengeApplies 20151022 = false ∧ amendedChallengeApplies 20151023 = true := by
  decide

private def priorNoticeOnlyDismissal (noticeServed judiciallyMandatory : Bool) : Bool :=
  !noticeServed && judiciallyMandatory

theorem the_supreme_court_does_not_treat_missing_prior_notice_as_a_standalone_bar :
    priorNoticeOnlyDismissal false false = false ∧
    priorNoticeOnlyDismissal false true = true ∧
    priorNoticeOnlyDismissal true true = false := by decide

private def reportedAmendmentLocator : Nat × Nat := (13, 6)
private def actualDisposalLocator : Nat × Nat := (34, 6)

theorem the_reported_disposal_locator_points_to_the_wrong_statutory_section :
    reportedAmendmentLocator.2 = actualDisposalLocator.2 ∧
    reportedAmendmentLocator.1 ≠ actualDisposalLocator.1 := by decide

private def dispositionTargetStart (courtIssuedNoticeAfterLimitation : Bool) : String :=
  if courtIssuedNoticeAfterLimitation then "filing of section 34 application"
  else "service on opposite party"

theorem the_recorded_disposal_endeavour_uses_filing_when_the_courts_notice_is_late :
    dispositionTargetStart true = "filing of section 34 application" ∧
    dispositionTargetStart false = "service on opposite party" := by decide

end IndiaArbitrationAndAwards
