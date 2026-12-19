/-!
Source comparisons and procedural models for selected State works-contract regimes.
Dates identify publication or procedural events. Month and year examples are elapsed
units supplied to the model. The cited legal readings and source transcriptions
are the premises for the checks.
-/

namespace IndiaStateWorksContractArbitration

private def biharEnglishPreambleTarget : Option Nat × Nat × String := (none, 3, "b")
private def biharOperativeTarget : Option Nat × Nat × String := (some 4, 3, "b")

theorem bihar_amendment_preamble_drops_the_parent_section :
    biharEnglishPreambleTarget.1 ≠ biharOperativeTarget.1 ∧
    biharEnglishPreambleTarget.2 = biharOperativeTarget.2 := by decide

private def biharAmendmentHeadingHasTribunal : Bool := true
private def biharAmendmentShortTitleHasTribunal : Bool := false

theorem the_authorized_english_heading_and_short_title_differ :
    biharAmendmentHeadingHasTribunal ≠ biharAmendmentShortTitleHasTribunal := by decide

private def biharAmendmentAssent : Nat := 20200807
private def biharAmendmentPublication : Nat := 20200810

private def biharAmendmentInForce (date : Nat) : Bool :=
  decide (biharAmendmentPublication ≤ date)

theorem bihar_2020_amendment_commences_at_publication :
    biharAmendmentInForce biharAmendmentAssent = false ∧
    biharAmendmentInForce biharAmendmentPublication = true := by decide

private def biharMemberTermStillRunning (elapsedYears age : Nat) : Bool :=
  decide (elapsedYears < 3) && decide (age < 70)

theorem bihar_member_tenure_stops_at_the_earlier_limit :
    biharMemberTermStillRunning 2 69 = true ∧
    biharMemberTermStillRunning 2 70 = false ∧
    biharMemberTermStillRunning 3 69 = false := by decide

private def biharRemovalGate (specifiedGround opportunityToBeHeard : Bool) : Bool :=
  specifiedGround && opportunityToBeHeard

theorem a_listed_reason_and_hearing_are_separate_bihar_removal_conditions :
    biharRemovalGate true true = true ∧ biharRemovalGate true false = false ∧
    biharRemovalGate false true = false := by decide

private def biharSection22Route (coveredWorksDispute arbitrationClause : Bool) : Bool :=
  coveredWorksDispute && !arbitrationClause

theorem bihar_section_22_uses_absence_of_an_agreement_clause :
    biharSection22Route true false = true ∧ biharSection22Route true true = false ∧
    biharSection22Route false false = false := by decide

private def biharFederalConflictRule (federalApplies actualConflict : Bool) : Bool :=
  federalApplies && actualConflict

theorem bihar_section_8_limits_federal_priority_to_operative_conflict :
    biharFederalConflictRule true true = true ∧
    biharFederalConflictRule true false = false ∧
    biharFederalConflictRule false true = false := by decide

private def biharReferenceRule : Nat × Nat × String := (9, 1, "dispute arises")

private def biharReferenceRuleSelected (coveredBySpecialRule : Bool) : Nat × Nat × String :=
  if coveredBySpecialRule then biharReferenceRule else (137, 3, "right to apply accrues")

theorem the_special_bihar_reference_period_displaces_the_residual_period_in_rama_kant :
    biharReferenceRuleSelected true = (9, 1, "dispute arises") ∧
    biharReferenceRuleSelected false = (137, 3, "right to apply accrues") := by decide

private def biharMayAdmitLateReference (withinYear causeAccepted : Bool) : Bool :=
  withinYear || causeAccepted

theorem lateness_and_sufficient_cause_are_distinct_in_the_bihar_reference_route :
    biharMayAdmitLateReference false true = true ∧
    biharMayAdmitLateReference false false = false ∧
    biharMayAdmitLateReference true false = true := by decide

private def biharQuotedExtensionReferenceDeadline : Nat × Nat := (8, 1)
private def biharActualReferenceDeadline : Nat × Nat := (9, 1)

theorem the_supreme_court_reproduction_points_to_a_different_bihar_reference_deadline :
    biharQuotedExtensionReferenceDeadline.1 ≠ biharActualReferenceDeadline.1 ∧
    biharQuotedExtensionReferenceDeadline.2 = biharActualReferenceDeadline.2 := by decide

private def biharQuotedExtensionRevision : Nat × Nat := (12, 1)
private def biharActualRevision : Nat × Nat := (13, 1)

theorem the_supreme_court_reproduction_names_the_adjacent_section_for_bihar_revision :
    biharQuotedExtensionRevision.1 + 1 = biharActualRevision.1 ∧
    biharQuotedExtensionRevision.2 = biharActualRevision.2 := by decide

private def biharAwardTarget : String × Nat := ("admission of reference", 4)

theorem bihar_award_endeavour_runs_from_admission_for_four_months :
    biharAwardTarget.1 ≠ "receipt of reference" ∧ biharAwardTarget.2 = 4 := by decide

private def biharAwardDeemedDecree (awardMade relevantOrderDisplacesIt : Bool) : Bool :=
  awardMade && !relevantOrderDisplacesIt

theorem bihar_interim_awards_use_the_decree_rule_subject_to_review_or_revision :
    biharAwardDeemedDecree true false = true ∧ biharAwardDeemedDecree true true = false ∧
    biharAwardDeemedDecree false false = false := by decide

private def biharRevisionClock : String × Nat := ("award made or reviewed", 3)

theorem the_three_month_bihar_revision_period_uses_the_award_event :
    biharRevisionClock.1 ≠ biharReferenceRule.2.2 ∧ biharRevisionClock.2 = 3 := by decide

private def dayanandReference (conflictingViews submittedForReference : Bool) : String :=
  if conflictingViews && submittedForReference then "request for larger bench" else "other"

theorem the_dayanand_order_records_a_larger_bench_referral_request :
    dayanandReference true true = "request for larger bench" ∧
    dayanandReference true false ≠ "request for larger bench" := by decide

private def biharTenderClause25 : String := "Bihar Public Works Contracts Disputes Arbitration Tribunal Act 2008"

theorem the_bihar_building_corporation_clause_expressly_names_the_state_tribunal_law :
    biharTenderClause25 ≠ "Arbitration and Conciliation Act 1996" ∧
    biharTenderClause25 = "Bihar Public Works Contracts Disputes Arbitration Tribunal Act 2008" := by decide

private def oldArbitrationAct : Nat × Nat := (10, 1940)
private def ordinaryArbitrationAct : Nat × Nat := (26, 1996)
private def mpArbitrationDefinition : List (Nat × Nat) := [oldArbitrationAct, ordinaryArbitrationAct]
private def mpCivilCourtBarNamedAct : Nat × Nat := (10, 1940)

theorem the_mp_definition_added_the_1996_act_while_section_20_kept_the_older_title :
    mpArbitrationDefinition.contains ordinaryArbitrationAct = true ∧
    mpCivilCourtBarNamedAct = oldArbitrationAct ∧ mpCivilCourtBarNamedAct ≠ ordinaryArbitrationAct := by decide

private def mpDisputeValueGate (moneyAscertainable : Bool) (rupees : Nat) : Bool :=
  moneyAscertainable && decide (50000 ≤ rupees)

theorem mp_dispute_definition_requires_ascertainable_money_and_fifty_thousand_rupees :
    mpDisputeValueGate true 49999 = false ∧ mpDisputeValueGate true 50000 = true ∧
    mpDisputeValueGate false 50000 = false := by decide

private def mpQualifyingConcession (coveredParties _stateSupport : Bool) : Bool :=
  coveredParties

theorem mp_concession_wording_leaves_state_support_out_of_the_covered_party_gate :
    mpQualifyingConcession true false = true ∧ mpQualifyingConcession true true = true ∧
    mpQualifyingConcession false true = false := by decide

private def mpUtilityCategories : List String := ["electric lines", "water supply", "sewerage/drainage"]

theorem the_published_mp_text_adds_three_specific_utility_categories :
    (["electric lines", "water supply", "sewerage/drainage"] : List String).all
      mpUtilityCategories.contains = true ∧ mpUtilityCategories.contains "all property leases" = false := by decide

private def mpStatutoryReference (coveredWorksDispute _hasArbitrationClause : Bool) : Bool :=
  coveredWorksDispute

theorem a_private_clause_does_not_displace_the_mp_statutory_reference_gate :
    mpStatutoryReference true false = true ∧ mpStatutoryReference true true = true ∧
    mpStatutoryReference false true = false := by decide

private def mpOmittedClaimMayBeReferred (sameContract laterArising satisfiesConditions : Bool) : Bool :=
  sameContract && laterArising && satisfiesConditions

theorem mp_later_arising_disputes_have_a_separate_route_from_omitted_earlier_claims :
    mpOmittedClaimMayBeReferred true true true = true ∧
    mpOmittedClaimMayBeReferred true false true = false ∧
    mpOmittedClaimMayBeReferred false true true = false := by decide

private def mpDecisionReference (referredToFinalAuthority : Bool) (monthsSinceCommunication : Nat) : Bool :=
  referredToFinalAuthority && decide (monthsSinceCommunication ≤ 12)

theorem mp_final_authority_decision_uses_communication_for_the_one_year_window :
    mpDecisionReference true 12 = true ∧ mpDecisionReference true 13 = false ∧
    mpDecisionReference false 12 = false := by decide

private def mpSilenceReference (authorityFailedToDecide : Bool) (elapsedMonths : Nat) : Bool :=
  authorityFailedToDecide && decide (6 ≤ elapsedMonths ∧ elapsedMonths ≤ 18)

theorem mp_silence_route_uses_six_months_then_the_separate_one_year_window :
    mpSilenceReference true 5 = false ∧ mpSilenceReference true 6 = true ∧
    mpSilenceReference true 18 = true ∧ mpSilenceReference true 19 = false ∧
    mpSilenceReference false 12 = false := by decide

private def mpSubsection7B2AOuterYears (stateGovernmentFiling : Bool) : Nat :=
  if stateGovernmentFiling then 30 else 3

theorem the_mp_three_year_outer_period_has_a_distinct_state_government_proviso :
    mpSubsection7B2AOuterYears true = 30 ∧ mpSubsection7B2AOuterYears false = 3 := by decide

private def mpAwardTarget : String × Nat := ("service of reference notice", 4)

theorem mp_and_bihar_print_equal_award_targets_with_different_starts :
    mpAwardTarget.2 = biharAwardTarget.2 ∧ mpAwardTarget.1 ≠ biharAwardTarget.1 := by decide

private def mpReasonsProvisoPrinted : Bool := true
private def mpMatchingFootnoteSaysOmitted : Bool := true

theorem the_mp_reprint_has_a_live_reasons_proviso_with_an_omission_note :
    (mpReasonsProvisoPrinted, mpMatchingFootnoteSaysOmitted) = (true, true) := by decide

private def mpExpressInjunctionBar (beforeAward : Bool) : Bool :=
  beforeAward

theorem mp_inherent_powers_have_an_express_pre_award_injunction_exception :
    mpExpressInjunctionBar true = true ∧ mpExpressInjunctionBar false = false := by decide

private def mpCorrectionRoute (clericalOrArithmeticalOrSlip meritsReview : Bool) : Bool :=
  clericalOrArithmeticalOrSlip && !meritsReview

theorem the_mp_correction_power_and_merits_review_have_different_gates :
    mpCorrectionRoute true false = true ∧ mpCorrectionRoute true true = false ∧
    mpCorrectionRoute false false = false := by decide

private def mpRevisionGate (ownMotion : Bool) (months : Nat) (sufficientCause : Bool) : Bool :=
  ownMotion || decide (months ≤ 3) || sufficientCause

theorem mp_revision_distinguishes_own_motion_and_late_party_applications :
    mpRevisionGate true 5 false = true ∧ mpRevisionGate false 3 false = true ∧
    mpRevisionGate false 4 false = false ∧ mpRevisionGate false 4 true = true := by decide

private def mpCivilCourtBar (eligibleDispute indigentFiling : Bool) : Bool :=
  eligibleDispute && !indigentFiling

theorem the_mp_civil_court_bar_has_an_indigent_person_exception :
    mpCivilCourtBar true false = true ∧ mpCivilCourtBar true true = false ∧
    mpCivilCourtBar false false = false := by decide

private def mpExistingArbitrationSaved (pendingAtTransition relatingToArbitration : Bool) : Bool :=
  pendingAtTransition && relatingToArbitration

theorem the_mp_pending_arbitration_saving_depends_on_transition_status :
    mpExistingArbitrationSaved true true = true ∧ mpExistingArbitrationSaved false true = false ∧
    mpExistingArbitrationSaved true false = false := by decide

private def mpPrintedEvidenceAct : Nat × Nat := (1, 1872)
private def currentEvidenceAct : Nat × Nat := (47, 2023)
private def mpDocumentProductionSections : List Nat := [123, 124]

theorem mp_document_production_preserves_two_old_evidence_act_locators :
    mpPrintedEvidenceAct ≠ currentEvidenceAct ∧
    mpDocumentProductionSections = [123, 124] := by decide

private def mpCriminalProcedureCitation : (Nat × Nat) × List Nat :=
  ((2, 1974), [340, 342, 344, 345, 346, 348, 349, 350])
private def newCriminalProcedureAct : Nat × Nat := (46, 2023)

theorem mp_tribunal_powers_still_point_to_eight_provisions_in_the_earlier_code :
    mpCriminalProcedureCitation.1 ≠ newCriminalProcedureAct ∧
    mpCriminalProcedureCitation.2.length = 8 := by decide

private def mpEarlyStatuteObjection (ongoing defenceFiled : Bool) : Bool :=
  ongoing && !defenceFiled

theorem gayatri_projects_uses_the_defence_filing_stage_for_the_ongoing_route :
    mpEarlyStatuteObjection true false = true ∧ mpEarlyStatuteObjection true true = false ∧
    mpEarlyStatuteObjection false false = false := by decide

private def mpSoleGroundBar (statuteApplied objectionAtRelevantStage : Bool) : Bool :=
  statuteApplied && !objectionAtRelevantStage

theorem gayatri_projects_distinguishes_applicability_from_a_preserved_objection :
    mpSoleGroundBar true false = true ∧ mpSoleGroundBar true true = false := by decide

private def mpFederalAwardRoutes : List Nat × String := ([34, 37], "MP Act execution")

theorem gayatri_projects_records_distinct_challenge_and_execution_regimes :
    mpFederalAwardRoutes.1 = [34, 37] ∧ mpFederalAwardRoutes.2 = "MP Act execution" := by decide

private def mpFreshReferenceBar (withdrawn permissionGranted sameSubjectMatter : Bool) : Bool :=
  withdrawn && !permissionGranted && sameSubjectMatter

theorem umri_applies_the_fresh_reference_bar_to_the_same_claim_after_unpermitted_withdrawal :
    mpFreshReferenceBar true false true = true ∧ mpFreshReferenceBar true true true = false ∧
    mpFreshReferenceBar true false false = false := by decide

private def umriCaseDirections : (String × Nat) × (String × Nat) :=
  (("receipt of judgment", 2), ("filing of restoration application", 2))

theorem umri_restoration_filing_and_consideration_use_distinct_two_week_starts :
    umriCaseDirections.1.2 = umriCaseDirections.2.2 ∧
    umriCaseDirections.1.1 ≠ umriCaseDirections.2.1 := by decide

private def gujaratArbitrationDefinition : Nat × Nat := (10, 1940)

theorem gujarat_section_21_cross_refers_to_a_definition_still_naming_the_old_act :
    gujaratArbitrationDefinition = oldArbitrationAct ∧
    gujaratArbitrationDefinition ≠ ordinaryArbitrationAct := by decide

private def gujaratLocalAuthorityClause : Nat := 3
private def gpcQuotedLocalAuthorityClause : Nat := 2
private def gujaratCorporationClause : Nat := 2

theorem gpc_quote_assigns_the_local_authority_text_to_the_adjacent_corporation_clause :
    gpcQuotedLocalAuthorityClause = gujaratCorporationClause ∧
    gpcQuotedLocalAuthorityClause ≠ gujaratLocalAuthorityClause := by decide

private def gpcNarrativeLocalDefinitionSection : Nat := 2
private def gpcQuotedLocalDefinitionSection : Nat := 3
private def gpcPrintedGeneralClausesYear : Nat := 1894
private def actualBombayGeneralClausesYear : Nat := 1904

theorem gpc_local_authority_citations_disagree_on_locator_and_act_year :
    gpcNarrativeLocalDefinitionSection ≠ gpcQuotedLocalDefinitionSection ∧
    gpcPrintedGeneralClausesYear ≠ actualBombayGeneralClausesYear := by decide

private def firstMunicipalNotification : Nat := 20241216
private def corporationNotification : Nat := 20250514
private def secondNotificationStatedFrom : Nat := 20241216

theorem the_second_gujarat_notification_names_an_earlier_stated_effective_date :
    secondNotificationStatedFrom = firstMunicipalNotification ∧
    secondNotificationStatedFrom < corporationNotification := by decide

private def municipalCorporationCoveredInGPC (date : Nat) : Bool :=
  decide (corporationNotification ≤ date)

theorem the_gpc_court_uses_the_may_cutoff_for_a_municipal_corporation :
    municipalCorporationCoveredInGPC firstMunicipalNotification = false ∧
    municipalCorporationCoveredInGPC corporationNotification = true := by decide

private def vapiOpeningNotificationDate : Nat := 20261216
private def vapiJudgmentDate : Nat := 20261204

theorem the_opening_date_in_vapi_postdates_the_judgment_and_the_amending_notice :
    corporationNotification < vapiJudgmentDate ∧ vapiJudgmentDate < vapiOpeningNotificationDate ∧
    vapiOpeningNotificationDate ≠ firstMunicipalNotification := by decide

private def vapiReferencePermissionParty : String := "respondent"
private def vapiCondonationConditionParty : String := "petitioner"

theorem vapi_names_different_parties_in_the_reference_and_condonation_directions :
    vapiReferencePermissionParty ≠ vapiCondonationConditionParty := by decide

private def vapiReferenceClock : String × Nat := ("upload of judgment", 6)

theorem the_vapi_six_week_order_uses_upload_as_the_start :
    vapiReferenceClock.1 ≠ "pronouncement of judgment" ∧ vapiReferenceClock.2 = 6 := by decide

private def gujaratStatutoryReference (coveredWorksDispute _arbitrationClause : Bool) : Bool :=
  coveredWorksDispute

theorem the_gujarat_reference_gate_for_covered_contracts_is_independent_of_a_clause :
    gujaratStatutoryReference true true = true ∧ gujaratStatutoryReference true false = true ∧
    gujaratStatutoryReference false true = false := by decide

private def gujaratReferenceClock : String × Nat := ("dispute arises", 1)

theorem the_gujarat_reference_clock_begins_at_the_dispute :
    gujaratReferenceClock.1 ≠ "final authority decision communicated" ∧
    gujaratReferenceClock.2 = 1 := by decide

private def gujaratAwardTarget : String × Nat := ("admission of reference", 4)

theorem gujarat_shares_the_admission_target_with_bihar_and_uses_a_different_event_from_mp :
    gujaratAwardTarget = biharAwardTarget ∧ gujaratAwardTarget.1 ≠ mpAwardTarget.1 := by decide

private def gujaratReviewMayVary (permittedReviewGround interestedPartyHeard : Bool) : Bool :=
  permittedReviewGround && interestedPartyHeard

theorem gujarat_review_requires_a_ground_and_procedural_protection_for_variation :
    gujaratReviewMayVary true true = true ∧ gujaratReviewMayVary true false = false ∧
    gujaratReviewMayVary false true = false := by decide

private def gujaratReviewAndRevisionClocks : (String × Nat) × (String × Nat) :=
  (("date of award or interim award, days", 90), ("date made or reviewed, months", 3))

theorem the_gujarat_ninety_day_review_and_three_month_revision_are_distinct :
    gujaratReviewAndRevisionClocks.1.2 = 90 ∧ gujaratReviewAndRevisionClocks.2.2 = 3 ∧
    gujaratReviewAndRevisionClocks.1.1 ≠ gujaratReviewAndRevisionClocks.2.1 := by decide

private def gujaratSection16Enacted : List (Nat × Nat) := [(8, 1), (11, 2), (12, 1)]
private def gujaratSection16Reprint : List (Nat × Nat) := [(8, 7), (11, 2), (12, 7)]

private def gujaratLimitationSubsections : List (Nat × List Nat) :=
  [(8, [1, 2, 3, 4, 5, 6]), (11, [1, 2]), (12, [1, 2])]

private def gujaratLimitationSubsectionExists (locator : Nat × Nat) : Bool :=
  gujaratLimitationSubsections.any (fun (sectionNumber, subsections) =>
    decide (locator.1 = sectionNumber) && subsections.contains locator.2)

theorem two_section_16_reprint_locators_differ_from_the_enacted_limitation_locators :
    gujaratSection16Enacted.all gujaratLimitationSubsectionExists = true ∧
    gujaratSection16Reprint.filter (fun locator => !gujaratLimitationSubsectionExists locator) =
      [(8, 7), (12, 7)] ∧ gujaratSection16Reprint.contains (11, 2) = true := by decide

private def gujaratSection17Enacted : List (Nat × Nat) := [(11, 1), (8, 1), (12, 1)]
private def gujaratSection17Reprint : List (Nat × Nat) := [(11, 7), (8, 7), (12, 7)]

theorem three_section_17_reprint_locators_substitute_nonexistent_sevenths :
    gujaratSection17Reprint.map Prod.fst = gujaratSection17Enacted.map Prod.fst ∧
    gujaratSection17Enacted.all gujaratLimitationSubsectionExists = true ∧
    gujaratSection17Reprint.all (fun locator => !gujaratLimitationSubsectionExists locator) = true := by decide

private def gujaratRevisionForum : String := "High Court"
private def gujaratSection17NamedCondonationForum : String := "Tribunal"

theorem gujarat_section_17_names_the_tribunal_while_section_12_vests_revision_in_the_high_court :
    gujaratSection17NamedCondonationForum ≠ gujaratRevisionForum := by decide

private def gujaratSection13InjunctionBar (civilCourt coveredTribunalAction : Bool) : Bool :=
  civilCourt && coveredTribunalAction

theorem gujarat_section_13_expressly_bars_injunctions_by_the_civil_court :
    gujaratSection13InjunctionBar true true = true ∧
    gujaratSection13InjunctionBar false true = false := by decide

private def gujaratSection21Transfer (covered pendingInListedForum : Bool) : Bool :=
  covered && pendingInListedForum

theorem gujarat_section_21_transfers_pending_arbitration_in_the_covered_class :
    gujaratSection21Transfer true true = true ∧ gujaratSection21Transfer true false = false ∧
    gujaratSection21Transfer false true = false := by decide

private def bhavenExceptionalIntervention (remediless clearBadFaith : Bool) : Bool :=
  remediless || clearBadFaith

theorem bhaven_records_an_exceptional_gate_for_interlocutory_constitutional_review :
    bhavenExceptionalIntervention true false = true ∧ bhavenExceptionalIntervention false true = true ∧
    bhavenExceptionalIntervention false false = false := by decide

private def gujaratSection14OldNew : List Nat × List Nat := ([193, 219, 228], [229, 257, 267])
private def gujaratSection15OldNew : String × String := ("IPC 21", "BNS 2(28)")

theorem the_july_2024_gujarat_ordinance_supplies_separate_replacements_for_both_provisions :
    gujaratSection14OldNew.1 ≠ gujaratSection14OldNew.2 ∧
    gujaratSection14OldNew.1.length = gujaratSection14OldNew.2.length ∧
    gujaratSection15OldNew.1 ≠ gujaratSection15OldNew.2 := by decide

private def cgEnglishInsertion : String × String := ("transformers", "or such other words")
private def cgPrincipalLocatorAsQuoted : String × String := ("transformer", "or such other works")

theorem both_chhattisgarh_english_insertion_targets_differ_from_the_quoted_principal_text :
    cgEnglishInsertion.1 ≠ cgPrincipalLocatorAsQuoted.1 ∧
    cgEnglishInsertion.2 ≠ cgPrincipalLocatorAsQuoted.2 := by decide

private def cgAmendment2019Commencement : Nat := 20190705

private def cgCategoriesPublished (date : Nat) : Bool :=
  decide (cgAmendment2019Commencement ≤ date)

theorem the_chhattisgarh_expansion_begins_on_publication_in_the_model :
    cgCategoriesPublished 20190704 = false ∧ cgCategoriesPublished 20190705 = true := by decide

private def cgNamedAmendedCategory : String := "pipe supply and pipeline laying work"
private def cgContestedContractDescription : String := "optical fibre network"

theorem the_chhattisgarh_amendment_term_and_contested_contract_description_are_distinct :
    cgNamedAmendedCategory ≠ cgContestedContractDescription := by decide

private def cgTataReferralStage (primaFacieAgreement disputedClassification : Bool) : Option String :=
  if !primaFacieAgreement then none
  else if disputedClassification then some "classification left to arbitrator"
  else some "appointment issue"

theorem tata_projects_leaves_disputed_works_classification_to_the_appointed_arbitrator :
    cgTataReferralStage true true = some "classification left to arbitrator" ∧
    cgTataReferralStage false true = none := by decide

private def cgTataContractPanelMembers : Nat := 3
private def cgTataOrderedPanelMembers : Nat := 1

theorem the_tata_projects_order_distinguishes_the_contract_panel_from_its_actual_appointment :
    cgTataContractPanelMembers ≠ cgTataOrderedPanelMembers ∧
    cgTataOrderedPanelMembers = 1 := by decide

private def ramaKantIntroductoryActYear : Nat := 2018
private def ramaKantAppliedActYear : Nat := 2008

theorem the_rama_kant_statutory_excerpt_is_introduced_with_a_different_year :
    ramaKantIntroductoryActYear ≠ ramaKantAppliedActYear := by decide

private def biharWorksRouteWhenCovered (stipulatesCentralAct : Bool) : String :=
  if stipulatesCentralAct then "Central Act" else "Bihar Act"

theorem brahmaputra_treats_the_express_central_act_clause_as_a_distinct_route :
    biharWorksRouteWhenCovered true = "Central Act" ∧
    biharWorksRouteWhenCovered false = "Bihar Act" := by decide

private def biharOldTenureAtPleasure : Bool := true

theorem the_pre_amendment_at_pleasure_clause_differs_from_bihars_later_removal_conditions :
    biharOldTenureAtPleasure = true ∧
    biharRemovalGate false true = false ∧
    biharRemovalGate true false = false := by decide

end IndiaStateWorksContractArbitration
