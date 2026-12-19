import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaWildlifePermissionsAndEcoSensitiveZones

private def protectedAreaControl (intentionPublished finalDeclaration : Bool) : Prop :=
  intentionPublished = true ∨ finalDeclaration = true

theorem a_sanctuary_intention_notice_activates_the_section_twenty_nine_screen :
    protectedAreaControl true false ∧ ¬ protectedAreaControl false false := by
  unfold protectedAreaControl
  decide

private def parkSection29Applies (amendmentInForce intentionPublished : Bool) : Prop :=
  amendmentInForce = true ∧ intentionPublished = true

theorem a_national_park_intention_notice_can_trigger_section_twenty_nine_without_final_status :
    parkSection29Applies true true ∧ ¬ parkSection29Applies true false ∧
    ¬ parkSection29Applies false true := by
  unfold parkSection29Applies
  decide

private def stateAlternativeArrangementsDue (parkIntentionPublished rightsFinallySettled : Bool) : Prop :=
  parkIntentionPublished = true ∧ rightsFinallySettled = false

theorem the_proposed_park_safeguard_continues_while_recognised_rights_remain_unsettled :
    stateAlternativeArrangementsDue true false ∧ ¬ stateAlternativeArrangementsDue true true := by
  unfold stateAlternativeArrangementsDue
  decide

private def coveredActivityAuthorised
    (nationalBoardConsulted stateAuthorisation wardenPermit : Bool) : Prop :=
  nationalBoardConsulted = true ∧ stateAuthorisation = true ∧ wardenPermit = true

theorem consultation_and_state_authorisation_do_not_supply_the_wardens_permit :
    coveredActivityAuthorised true true true ∧
    ¬ coveredActivityAuthorised true true false ∧
    ¬ coveredActivityAuthorised false true true := by
  unfold coveredActivityAuthorised
  decide

private def lodgeNeedsPriorBoardApproval (commercial governmentRun : Bool) : Prop :=
  (commercial = true ∧ governmentRun = true) ∨
  (commercial = true ∧ governmentRun = false)

theorem government_and_private_commercial_lodges_both_need_prior_board_approval :
    lodgeNeedsPriorBoardApproval true true ∧ lodgeNeedsPriorBoardApproval true false := by
  unfold lodgeNeedsPriorBoardApproval
  decide

private def tigerBoundaryChangeReady (ntcaRecommendation boardApproval : Bool) : Prop :=
  ntcaRecommendation = true ∧ boardApproval = true

theorem changing_a_tiger_reserve_boundary_requires_both_decisions :
    tigerBoundaryChangeReady true true ∧ ¬ tigerBoundaryChangeReady false true ∧
    ¬ tigerBoundaryChangeReady true false := by
  unfold tigerBoundaryChangeReady
  decide

private def coveredLinkingAreaUseReady (publicInterest authorityAdvice boardApproval : Bool) : Prop :=
  publicInterest = true ∧ authorityAdvice = true ∧ boardApproval = true

theorem public_interest_alone_does_not_clear_a_covered_linking_area_diversion :
    coveredLinkingAreaUseReady true true true ∧ ¬ coveredLinkingAreaUseReady true true false ∧
    ¬ coveredLinkingAreaUseReady true false true := by
  unfold coveredLinkingAreaUseReady
  decide

private def reserveProjectRequiresCommittee (eszListedActivity : Bool) : Prop :=
  eszListedActivity = true

theorem an_independent_esz_trigger_still_applies_in_a_conservation_or_community_reserve :
    reserveProjectRequiresCommittee true ∧ ¬ reserveProjectRequiresCommittee false := by
  unfold reserveProjectRequiresCommittee
  decide

private def requiresFullProtectedAreaProcedure
    (describedAsSurvey coveredBySection29Or35 : Bool) : Prop :=
  coveredBySection29Or35 = true ∧ (describedAsSurvey = true ∨ describedAsSurvey = false)

theorem calling_a_covered_activity_a_survey_does_not_remove_the_full_procedure :
    requiresFullProtectedAreaProcedure true true ∧ requiresFullProtectedAreaProcedure false true ∧
    ¬ requiresFullProtectedAreaProcedure true false := by
  unfold requiresFullProtectedAreaProcedure
  decide

private def needsAccreditedBiodiversityReport (hectares : Nat) : Prop :=
  50 < hectares

theorem exactly_fifty_hectares_is_outside_the_guidance_trigger_for_the_additional_report :
    ¬ needsAccreditedBiodiversityReport 50 ∧ needsAccreditedBiodiversityReport 51 := by
  unfold needsAccreditedBiodiversityReport
  decide

private def linearPassagePlanIsReady (submitted wardenConsulted : Bool) : Prop :=
  submitted = true ∧ wardenConsulted = true

theorem the_linear_project_plan_needs_both_submission_and_warden_consultation :
    linearPassagePlanIsReady true true ∧ ¬ linearPassagePlanIsReady true false ∧
    ¬ linearPassagePlanIsReady false true := by
  unfold linearPassagePlanIsReady
  decide

private def guidanceReferralWhenUnnotified (coveredProject : Bool) (distanceMetres : Nat) : Prop :=
  coveredProject = true ∧ distanceMetres ≤ 10000

theorem referral_guidance_can_apply_beyond_the_courts_general_one_kilometre_default :
    1000 < 3000 ∧ guidanceReferralWhenUnnotified true 3000 ∧
    ¬ guidanceReferralWhenUnnotified false 3000 := by
  unfold guidanceReferralWhenUnnotified
  decide

private def agendaUnderJanuaryDirection (published exceptional chairPermission : Bool) : Prop :=
  published = true ∨ (exceptional = true ∧ chairPermission = true)

theorem an_unpublished_zone_proposal_needs_the_exceptional_agenda_route_in_the_minutes :
    ¬ agendaUnderJanuaryDirection false false false ∧
    ¬ agendaUnderJanuaryDirection false true false ∧
    agendaUnderJanuaryDirection false true true := by
  unfold agendaUnderJanuaryDirection
  decide

private def generalOneKilometreDefault
    (qualifyingPublicationOrProposal sharedOrInterstateBoundary : Bool) : Prop :=
  qualifyingPublicationOrProposal = false ∧ sharedOrInterstateBoundary = false

theorem the_general_default_is_conditional_on_publication_proposal_and_boundary_status :
    generalOneKilometreDefault false false ∧
    ¬ generalOneKilometreDefault true false ∧
    ¬ generalOneKilometreDefault false true := by
  unfold generalOneKilometreDefault
  decide

private def stayOnGivingEffect (daysSinceIssuance : Nat) : Prop :=
  daysSinceIssuance < 30

theorem the_court_keeps_the_final_notice_from_taking_effect_for_the_thirty_day_period :
    stayOnGivingEffect 29 ∧ ¬ stayOnGivingEffect 31 := by
  unfold stayOnGivingEffect
  decide

private def miningBar (insideApplicableEsz : Bool) (distanceMetres : Nat) : Prop :=
  insideApplicableEsz = true ∨ distanceMetres ≤ 1000

theorem the_mining_bar_covers_both_a_wider_notified_zone_and_the_independent_floor :
    miningBar true 1500 ∧ miningBar false 750 ∧ ¬ miningBar false 1500 := by
  unfold miningBar
  decide

private def tigerEszMeetsMinimumCoverage (containsBuffer containsFringe : Bool) : Prop :=
  containsBuffer = true ∧ containsFringe = true

theorem a_tiger_reserve_zone_omitting_its_buffer_or_fringe_misses_the_courts_minimum :
    tigerEszMeetsMinimumCoverage true true ∧ ¬ tigerEszMeetsMinimumCoverage false true ∧
    ¬ tigerEszMeetsMinimumCoverage true false := by
  unfold tigerEszMeetsMinimumCoverage
  decide

private def safariSiteMeetsConditions
    (core buffer nonforest degradedForest corridor : Bool) : Prop :=
  core = false ∧ buffer = true ∧ (nonforest = true ∨ degradedForest = true) ∧ corridor = false

theorem the_safari_site_conditions_exclude_core_and_corridor_even_with_qualifying_land :
    safariSiteMeetsConditions false true true false false ∧
    ¬ safariSiteMeetsConditions true true true false false ∧
    ¬ safariSiteMeetsConditions false true false true true := by
  unfold safariSiteMeetsConditions
  decide

private def safariFacilitiesMeetConditions (rescueCentre enclosureApprovedByCza : Bool) : Prop :=
  rescueCentre = true ∧ enclosureApprovedByCza = true

theorem the_safari_facilities_need_both_the_rescue_centre_and_enclosure_approval :
    safariFacilitiesMeetConditions true true ∧ ¬ safariFacilitiesMeetConditions true false ∧
    ¬ safariFacilitiesMeetConditions false true := by
  unfold safariFacilitiesMeetConditions
  decide

private def newResortMeetsTheseConditions (inBuffer ecoFriendly inIdentifiedCorridor : Bool) : Prop :=
  inBuffer = true ∧ ecoFriendly = true ∧ inIdentifiedCorridor = false

theorem a_new_eco_friendly_buffer_resort_still_fails_the_identified_corridor_condition :
    newResortMeetsTheseConditions true true false ∧ ¬ newResortMeetsTheseConditions true true true := by
  unfold newResortMeetsTheseConditions
  decide

private def chambalEnforcementAccountedFor (prosecution compensationProceeding : Bool) : Prop :=
  prosecution = true ∧ compensationProceeding = true

theorem chambal_prosecution_and_polluter_pays_proceedings_are_separate_requirements :
    chambalEnforcementAccountedFor true true ∧ ¬ chambalEnforcementAccountedFor true false := by
  unfold chambalEnforcementAccountedFor
  decide

-- Source dates below use YYYYMMDD, so the comparison is chronological.
private def amendmentCommencement : Nat := 20230401
private def possessionRulesPublication : Nat := 20240229
private def usesPreAmendmentEvidenceBranch (acquired : Nat) : Prop :=
  acquired < amendmentCommencement

theorem the_possession_rule_uses_the_act_commencement_for_evidence_and_the_rules_for_rollout :
    amendmentCommencement < possessionRulesPublication ∧
    usesPreAmendmentEvidenceBranch 20230331 ∧ ¬ usesPreAmendmentEvidenceBranch 20230401 := by
  unfold usesPreAmendmentEvidenceBranch amendmentCommencement possessionRulesPublication
  decide

private def notification943Delegates (withinJurisdiction : Bool) (sectionNumber : String) : Prop :=
  withinJurisdiction = true ∧ sectionNumber = "49M"

theorem the_wardens_registration_delegation_is_bounded_by_jurisdiction_and_section :
    notification943Delegates true "49M" ∧ ¬ notification943Delegates false "49M" ∧
    ¬ notification943Delegates true "49L" := by
  unfold notification943Delegates
  decide

private def rule3CertificateReportCitation : Nat := 2
private def rule3FeeClause : Nat := 2
private def rule3ReportProducer : Nat := 6
private def formIIReferenceToRule3 : Nat := 6

theorem the_possession_certificate_points_to_the_fee_clause_instead_of_the_form_two_report :
    rule3CertificateReportCitation = rule3FeeClause ∧
    rule3CertificateReportCitation ≠ rule3ReportProducer ∧
    formIIReferenceToRule3 = rule3ReportProducer := by
  decide

private inductive ParentCertificate where
  | possession
  | birth
  deriving DecidableEq

private def parentCertificateNamedInRule4 (certificate : ParentCertificate) : Prop :=
  certificate = .possession

theorem the_birth_rule_omits_parent_certificates_issued_under_its_own_birth_process :
    parentCertificateNamedInRule4 .possession ∧ ¬ parentCertificateNamedInRule4 .birth := by
  unfold parentCertificateNamedInRule4
  decide

private def deathReportRequiredByAct : Bool := true
private def periodForDeathReportsPrescribedInRule6 : Option Nat := none
private def birthReportingDaysInRule4 : Nat := 7

theorem the_death_reporting_duty_has_no_numerical_period_in_rule_six :
    deathReportRequiredByAct = true ∧ periodForDeathReportsPrescribedInRule6 = none ∧
    birthReportingDaysInRule4 = 7 := by
  decide

private def registrationAppealWithinSixtyDays (startDay filedDay : Nat) : Prop :=
  startDay ≤ filedDay ∧ filedDay ≤ startDay + 60

theorem signing_and_communication_can_produce_different_sixty_day_appeal_results :
    ¬ registrationAppealWithinSixtyDays 0 65 ∧ registrationAppealWithinSixtyDays 10 65 := by
  unfold registrationAppealWithinSixtyDays
  decide

private def chapterVBDomesticControls (domesticSchedule scheduleIV : Bool) : Prop :=
  scheduleIV = true ∧ domesticSchedule = false

theorem the_three_cites_domestic_sections_drop_out_for_a_dual_listed_species :
    chapterVBDomesticControls false true ∧ ¬ chapterVBDomesticControls true true := by
  unfold chapterVBDomesticControls
  decide

private def captiveBreedingFileComplete (possessionRegistered breedingLicensed : Bool) : Prop :=
  possessionRegistered = true ∧ breedingLicensed = true

theorem possession_registration_cannot_supply_the_separate_appendix_one_breeding_licence :
    captiveBreedingFileComplete true true ∧ ¬ captiveBreedingFileComplete true false := by
  unfold captiveBreedingFileComplete
  decide

private def introductionFromSeaWithinAct (appendix : Nat) : Prop :=
  appendix = 1 ∨ appendix = 2

private def introductionFromSeaApplicationNamedInRule7 (appendix : Nat) : Prop :=
  appendix = 1

theorem the_introduction_from_sea_application_clause_omits_appendix_two :
    introductionFromSeaWithinAct 1 ∧ introductionFromSeaApplicationNamedInRule7 1 ∧
    introductionFromSeaWithinAct 2 ∧ ¬ introductionFromSeaApplicationNamedInRule7 2 := by
  unfold introductionFromSeaWithinAct introductionFromSeaApplicationNamedInRule7
  decide

private def introductionRequestLimitDays : Nat := 15
private def introductionAdviceLimitDays : Nat := 30
private def introductionDecisionFromFilingLimitDays : Nat := 15

theorem using_the_printed_referral_and_advice_periods_can_push_advice_past_the_decision_deadline :
    introductionDecisionFromFilingLimitDays <
      introductionRequestLimitDays + introductionAdviceLimitDays := by
  decide

private def meetsTwoPreConventionDates (acquiredBeforeAct listedAfterRelevantDate : Bool) : Prop :=
  acquiredBeforeAct = true ∧ listedAfterRelevantDate = true

theorem earlier_acquisition_alone_cannot_establish_the_pre_convention_date_condition :
    meetsTwoPreConventionDates true true ∧ ¬ meetsTwoPreConventionDates true false := by
  unfold meetsTwoPreConventionDates
  decide

private def expressExportClockTrigger (appendix : Nat) (adviceArrived : Bool) : Prop :=
  appendix = 3 ∨ adviceArrived = true

theorem a_prior_study_does_not_supply_either_express_export_clock_trigger_for_appendix_two :
    ¬ expressExportClockTrigger 2 false ∧ expressExportClockTrigger 2 true ∧
    expressExportClockTrigger 3 false := by
  unfold expressExportClockTrigger
  decide

private def breederAppealNamedInAct (refusal cancellation : Bool) : Prop :=
  refusal = true ∨ cancellation = true

private def breederAppealNamedInFormV (refusal cancellation : Bool) : Prop :=
  refusal = true ∨ cancellation = true

private def breederAppealNamedInRule10 (cancellation : Bool) : Prop :=
  cancellation = true

theorem the_breeder_act_grants_a_refusal_appeal_that_the_rule_ten_reference_does_not_name :
    breederAppealNamedInAct true false ∧ ¬ breederAppealNamedInRule10 false ∧
    breederAppealNamedInFormV true false ∧
    breederAppealNamedInAct false true ∧ breederAppealNamedInRule10 true := by
  unfold breederAppealNamedInAct breederAppealNamedInFormV breederAppealNamedInRule10
  decide

end Legal.IndiaWildlifePermissionsAndEcoSensitiveZones
