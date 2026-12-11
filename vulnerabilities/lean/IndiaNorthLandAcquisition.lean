/-!
These checks formalize the stated source transcriptions and local procedural
conditions. Choice of governing law, the case record and judicial findings remain
premises wherever a theorem uses them.
-/
namespace IndiaNorthLandAcquisition

private def landAcquisition1894 : Nat × Nat := (1, 1894)
private def acquisition2013 : Nat × Nat := (30, 2013)
private def municipal1959 : Nat × Nat := (2, 1959)

private def municipalAgreementFailureAuthority : String := "State Government"
private def municipalAgreementFailureOldAct : Nat × Nat := (1, 1894)

theorem general_municipal_compulsory_route_after_failed_agreement_names_old_act_or_other_law :
    municipalAgreementFailureAuthority = "State Government" ∧
    municipalAgreementFailureOldAct = landAcquisition1894 ∧
    municipalAgreementFailureOldAct ≠ acquisition2013 := by decide

private def municipalImprovementRoutes : List String := ["agreement", "statutory acquisition"]
private def municipalImprovementOldAct : Nat × Nat := (1, 1894)

theorem the_improvement_scheme_has_two_distinct_acquisition_routes :
    municipalImprovementRoutes = ["agreement", "statutory acquisition"] ∧
    municipalImprovementOldAct = landAcquisition1894 := by decide

private def municipalityMustRepublish
    (boundaryChanged newLand governmentDeemedInsignificant : Bool) : Bool :=
  boundaryChanged || newLand || !governmentDeemedInsignificant

theorem changing_boundaries_or_adding_land_independently_requires_republication :
    municipalityMustRepublish true false true = true ∧
    municipalityMustRepublish false true true = true ∧
    municipalityMustRepublish false false true = false ∧
    municipalityMustRepublish false false false = true := by decide

private def municipalAlterationSeparatelyProcessed
    (landAdded acquisitionByAgreement stateAlreadySanctioned : Bool) : Bool :=
  landAdded && !acquisitionByAgreement && !stateAlreadySanctioned

theorem adding_unsanctioned_land_without_agreement_uses_the_separate_scheme_procedure :
    municipalAlterationSeparatelyProcessed true false false = true ∧
    municipalAlterationSeparatelyProcessed true true false = false ∧
    municipalAlterationSeparatelyProcessed true false true = false := by decide

private def municipalAcquisitionDeadlineApplies (deferredStreet cityExpansion : Bool) : Bool :=
  !deferredStreet && !cityExpansion

private def municipalOrdinaryAwardClock : Nat × Nat := (5, 363)

theorem the_ordinary_municipal_award_clock_excludes_two_named_scheme_types :
    municipalOrdinaryAwardClock = (5, 363) ∧
    municipalAcquisitionDeadlineApplies false false = true ∧
    municipalAcquisitionDeadlineApplies true false = false ∧
    municipalAcquisitionDeadlineApplies false true = false := by decide

private def municipalSpecialSchemeCaps : Nat × Nat := (20, 20)

theorem the_deferred_street_and_city_expansion_scheme_caps_are_twenty_years :
    municipalSpecialSchemeCaps = (20, 20) ∧ municipalSpecialSchemeCaps.1 > municipalOrdinaryAwardClock.1 :=
  by decide

private def deferredStreetOwnerNotice (schemeYears noticeYear : Nat) (notified : Bool) : Bool :=
  notified && decide (noticeYear ≤ schemeYears + 3)

theorem an_owner_notice_can_follow_the_deferred_street_execution_window :
    deferredStreetOwnerNotice 20 23 true = true ∧
    deferredStreetOwnerNotice 20 24 true = false ∧
    deferredStreetOwnerNotice 20 19 false = false := by decide

private def deferredStreetOwnerNoticeMonths : Nat := 6
private def deferredStreetFailureTribunal : Nat := 372

theorem a_deferred_street_owner_notice_starts_a_separate_six_month_acquisition_period :
    deferredStreetOwnerNoticeMonths = 6 ∧ deferredStreetFailureTribunal = 372 := by decide

private def municipalLegacyFromPriorActs : Nat × Nat × Nat := (42, 60, 19731231)
private def municipalLegacyFromPriorSection363 : Nat × Nat := (363, 10)

theorem the_two_municipal_grandfathering_branches_use_different_clocks :
    municipalLegacyFromPriorActs = (42, 60, 19731231) ∧
    municipalLegacyFromPriorSection363 = (363, 10) ∧
    municipalLegacyFromPriorSection363.2 ≠ municipalOrdinaryAwardClock.1 := by decide

private def municipalPrintedExtension : String := "by the year"
private def gorakhpurPrintedExtension : String := "by one year"

theorem municipal_copies_differ_on_the_extension_duration_words :
    municipalPrintedExtension ≠ gorakhpurPrintedExtension := by decide

private def abandonmentReleasesChapterLiability (approvedAbandonment awardAlreadyMade : Bool) :
    Bool :=
  approvedAbandonment && !awardAlreadyMade

theorem abandonment_removes_the_stated_liabilities_where_the_award_stage_was_unreached :
    abandonmentReleasesChapterLiability true false = true ∧
    abandonmentReleasesChapterLiability true true = false ∧
    abandonmentReleasesChapterLiability false false = false := by decide

private def municipalTrialForumSize : Nat := 1
private def retainedMunicipalAssessorProviso : Bool := true

theorem the_municipal_single_member_section_retains_an_assessor_qualification_proviso :
    municipalTrialForumSize = 1 ∧ retainedMunicipalAssessorProviso = true := by decide

private def municipalOldPanel : Nat := 3
private def municipalSuccessorOfficer : String := "Presiding Officer"

theorem the_municipal_transition_keeps_the_pending_case_with_the_new_single_member :
    municipalOldPanel = 3 ∧ municipalTrialForumSize = 1 ∧
    municipalSuccessorOfficer = "Presiding Officer" := by decide

private def municipalHighCourtRefusalRole : String := "Chairman"

theorem the_high_court_special_leave_proviso_uses_the_older_role_name :
    municipalHighCourtRefusalRole ≠ municipalSuccessorOfficer := by decide

private def municipalClaimSecurityLimit : Nat := 7000
private def municipalAppealRequiresOrderedSum (moneyLiablePaid : Bool) : Bool := moneyLiablePaid

theorem the_initial_security_cap_and_appeal_deposit_use_different_rules :
    municipalClaimSecurityLimit = 7000 ∧ municipalAppealRequiresOrderedSum false = false ∧
    municipalAppealRequiresOrderedSum true = true := by decide

private def municipalHighCourtRoute (certificateGranted specialLeave refusal : Bool) : Bool :=
  certificateGranted || (specialLeave && refusal)

theorem municipal_special_leave_has_a_refusal_prerequisite :
    municipalHighCourtRoute true false false = true ∧
    municipalHighCourtRoute false true false = false ∧
    municipalHighCourtRoute false true true = true := by decide

private def municipalHighCourtClocks : List (Nat × String) :=
  [(30, "decision"), (60, "grant"), (60, "refusal")]

theorem the_municipal_appeal_clocks_do_not_share_one_start_event :
    municipalHighCourtClocks = [(30, "decision"), (60, "grant"), (60, "refusal")] ∧
    municipalHighCourtClocks.map Prod.snd = ["decision", "grant", "refusal"] := by decide

private def municipalAppealImportedLimitationSections : List Nat := [5, 12]

theorem the_municipal_appeal_clause_expressly_adopts_two_limitation_sections :
    municipalAppealImportedLimitationSections = [5, 12] := by decide

private def municipalAcquisitionSchedule : Nat := 2
private def municipalDeemedAwardAct : Nat × Nat := (1, 1894)

theorem the_municipal_tribunal_award_and_second_schedule_refer_to_the_1894_act :
    municipalAcquisitionSchedule = 2 ∧ municipalDeemedAwardAct = landAcquisition1894 := by decide

private def municipalSchedulePreliminarySource : Nat := 357

private def municipalScheduleMaySubstitute (priorNoticeOrDeclarationInForce : Bool) : Bool :=
  !priorNoticeOrDeclarationInForce

theorem substitution_of_the_municipal_preliminary_notice_preserves_existing_in_force_instruments :
    municipalSchedulePreliminarySource = 357 ∧
    municipalScheduleMaySubstitute true = false ∧ municipalScheduleMaySubstitute false = true :=
  by decide

private def deferredStreetValuationNotice : Nat × Nat := (348, 3)
private def deferredStreetDeclarationNotice : Nat × Nat := (348, 4)
private def otherMunicipalDeclarationNotification : Nat := 363

theorem the_deferred_street_valuation_notice_and_declaration_notice_have_distinct_locators :
    deferredStreetValuationNotice.1 = deferredStreetDeclarationNotice.1 ∧
    deferredStreetValuationNotice.2 ≠ deferredStreetDeclarationNotice.2 ∧
    otherMunicipalDeclarationNotification = 363 := by decide

private def municipalScheduleProjectionActYear : Nat := 1958
private def municipalScheduleProjectionLocators : List (Nat × Nat) := [(348, 1), (350, 4)]

theorem a_municipal_valuation_clause_misdates_its_own_act :
    municipalScheduleProjectionActYear ≠ municipal1959.2 ∧
    municipalScheduleProjectionLocators = [(348, 1), (350, 4)] := by decide

private def municipalScheduleAddedSection23Subsection : Nat := 2
private def solatiumSection23Subsection : Nat := 2

theorem verbatim_insertion_of_the_municipal_valuation_subsection_reuses_the_solatium_label :
    [solatiumSection23Subsection, municipalScheduleAddedSection23Subsection] = [2, 2] := by decide

private def municipalScheduleUrgencyAdditions : List Nat := [4, 5, 6]
private def legacyUrgencyDispensationSubsection : Nat := 4

theorem the_added_municipal_urgency_labels_include_the_existing_subsection_4_number :
    municipalScheduleUrgencyAdditions = [4, 5, 6] ∧ legacyUrgencyDispensationSubsection = 4 :=
  by decide

private def municipalReasonableCostsAvailable (entitledToCompensation hasSolatium : Bool) : Bool :=
  entitledToCompensation && !hasSolatium

theorem the_municipal_costs_addition_has_a_separate_solatium_condition :
    municipalReasonableCostsAvailable true false = true ∧
    municipalReasonableCostsAvailable true true = false ∧
    municipalReasonableCostsAvailable false false = false := by decide

private def municipalRecentImprovementIncluded
    (withinTwoYears goodFaith acquisitionContemplated : Bool) : Bool :=
  !withinTwoYears || (goodFaith && !acquisitionContemplated)

theorem recent_owner_improvements_need_good_faith_and_no_acquisition_contemplation :
    municipalRecentImprovementIncluded true true false = true ∧
    municipalRecentImprovementIncluded true true true = false ∧
    municipalRecentImprovementIncluded true false false = false := by decide

private def municipalScheduleChargeStage (costsPaid chargeDelivered : Bool) : Bool :=
  costsPaid && chargeDelivered

theorem the_corporation_vesting_route_turns_on_cost_payment_and_delivery :
    municipalScheduleChargeStage true true = true ∧ municipalScheduleChargeStage true false = false ∧
    municipalScheduleChargeStage false true = false := by decide

private def municipalValidationWindow (preliminaryDate : Nat) : Bool :=
  decide (19840924 ≤ preliminaryDate ∧ preliminaryDate < 19890111)

theorem the_up_validation_amendment_has_an_inclusive_start_and_exclusive_end :
    municipalValidationWindow 19840923 = false ∧ municipalValidationWindow 19840924 = true ∧
    municipalValidationWindow 19890110 = true ∧ municipalValidationWindow 19890111 = false :=
  by decide

private def validationPublicationYear : Nat := 1991
private def validationDeemedStart : Nat := 19840924

private def upSameDayDeclarationAllowed (preliminaryDate : Nat) (hearingDispensedUnder17 : Bool) :
    Bool :=
  municipalValidationWindow preliminaryDate && hearingDispensedUnder17

theorem the_up_same_day_declaration_clause_uses_a_deemed_date_and_an_urgency_direction :
    validationDeemedStart / 10000 < validationPublicationYear ∧
    upSameDayDeclarationAllowed 19840924 true = true ∧
    upSameDayDeclarationAllowed 19840924 false = false := by decide

private def housingPublicNoticeConditions (weeks newspaperCount : Nat) (oneHindi : Bool) : Bool :=
  decide (3 ≤ weeks ∧ 2 ≤ newspaperCount) && oneHindi

theorem the_housing_scheme_public_notice_uses_multiple_publications_and_a_hindi_newspaper :
    housingPublicNoticeConditions 3 2 true = true ∧ housingPublicNoticeConditions 2 2 true = false ∧
    housingPublicNoticeConditions 3 2 false = false := by decide

private def housingIndividualNoticeClock : Nat × String := (6, "first publication")
private def housingLocalObjectionDays : Nat := 60
private def housingIndividualObjectionDays : Nat := 30

theorem the_housing_individual_notice_and_objection_periods_start_at_different_events :
    housingIndividualNoticeClock = (6, "first publication") ∧
    housingLocalObjectionDays = 60 ∧ housingIndividualObjectionDays = 30 := by decide

private inductive HousingSchemeStart
  | firstNotification
  | thirtyDayExpiry
  | appellateNotification
  deriving DecidableEq

private def housingSchemeStart (stateSanction boardAppeal : Bool) : HousingSchemeStart :=
  if stateSanction then .firstNotification
  else if boardAppeal then .appellateNotification
  else .thirtyDayExpiry

theorem housing_scheme_effective_date_depends_on_sanction_and_appeal :
    housingSchemeStart true false = .firstNotification ∧
    housingSchemeStart false false = .thirtyDayExpiry ∧
    housingSchemeStart false true = .appellateNotification := by decide

private def housingOwnerDemandSatisfied (acquiredByAgreement proceedingsInstituted : Bool) : Bool :=
  acquiredByAgreement || proceedingsInstituted

theorem a_housing_deferred_street_owner_demand_can_be_met_by_instituting_proceedings :
    housingOwnerDemandSatisfied false true = true ∧
    housingOwnerDemandSatisfied false false = false := by decide

private inductive HousingAdvanceNotice
  | fifteenDays
  | sixMonths
  deriving DecidableEq

private def housingAdvanceNotice (priorOwnerDemand : Bool) : HousingAdvanceNotice :=
  if priorOwnerDemand then .fifteenDays else .sixMonths

theorem the_housing_board_uses_different_advance_notices_depending_on_owner_demand :
    housingAdvanceNotice true = .fifteenDays ∧ housingAdvanceNotice false = .sixMonths := by decide

private def housingBettermentRecordedAsBar : Bool := false
private def housingCompulsorySource : Nat × Nat := (1, 1894)

theorem the_housing_legacy_acquisition_clause_does_not_treat_betterment_levy_as_a_bar :
    housingCompulsorySource = landAcquisition1894 ∧ housingBettermentRecordedAsBar = false := by
  decide

private def housingScheduleInitialActs : List Nat := [28, 31]
private def housingScheduleDeclarationActs : List Nat := [23, 32]

theorem housing_schedule_notice_substitution_uses_different_local_addresses :
    housingScheduleInitialActs = [28, 31] ∧ housingScheduleDeclarationActs = [23, 32] ∧
    housingScheduleInitialActs ≠ housingScheduleDeclarationActs := by decide

private def housingExpeditedPossessionDays : Nat := 15
private def housingScheduleOmitsOldUrgencySubsection : Nat := 4

theorem the_housing_urgency_schedule_has_a_fifteen_day_route_and_an_express_omission :
    housingExpeditedPossessionDays = 15 ∧ housingScheduleOmitsOldUrgencySubsection = 4 := by decide

private def chandraEffectiveNotice (parcelInPublicNotice individualNotice : Bool) : Bool :=
  parcelInPublicNotice || individualNotice

theorem the_chandra_shekhar_record_had_neither_public_parcel_notice_nor_individual_notice :
    chandraEffectiveNotice false false = false ∧ chandraEffectiveNotice true false = true :=
  by decide

private def chandraCompensationRegime : Nat × Nat := (2013, 24)
private def chandraGovernmentAssessmentDispensed : Bool := true

theorem the_chandra_shekhar_directions_use_section_24_while_dispensing_with_the_assessment :
    chandraCompensationRegime = (2013, 24) ∧ chandraGovernmentAssessmentDispensed = true :=
  by decide

private def chandraDirectedWeeks : Nat × Nat × Nat := (6, 4, 4)
private def chandraAwardKeptInDeposit : Bool := true

theorem the_chandra_shekhar_directions_separate_notice_objections_and_title_release :
    chandraDirectedWeeks = (6, 4, 4) ∧ chandraAwardKeptInDeposit = true := by decide

private def tejumalAppliedAmendmentYear : Nat := 1984
private def tejumalDeductionPercent : Nat := 25
private def tejumalSolatiumPercent : Nat := 30

theorem the_tejumal_case_uses_the_amended_compensation_regime_and_a_case_specific_deduction :
    tejumalAppliedAmendmentYear = 1984 ∧ tejumalDeductionPercent = 25 ∧ tejumalSolatiumPercent = 30 :=
  by decide

private def rajasthanAmendingShortTitleYear : Nat := 1990
private def rajasthanAmendingActNumberAndYear : Nat × Nat := (5, 1995)
private def rajasthanAmendingDeemedSubstitution : Nat := 19870801

theorem the_rajasthan_amendments_short_title_year_numbering_year_and_deemed_date_differ :
    rajasthanAmendingShortTitleYear ≠ rajasthanAmendingActNumberAndYear.2 ∧
    rajasthanAmendingDeemedSubstitution / 10000 < rajasthanAmendingActNumberAndYear.2 := by decide

private def rajasthanOldTransitionCondition : String := "pending at commencement"
private def rajasthanReplacementTransitionCondition : String := "pending during stated interval"
private def rajasthanReplacementInterval : Nat × Nat := (19840924, 19870731)

theorem the_compilation_uses_a_different_pending_matters_formula_from_the_substitution :
    rajasthanOldTransitionCondition ≠ rajasthanReplacementTransitionCondition ∧
    rajasthanReplacementInterval = (19840924, 19870731) := by decide

private def rajasthanOldValuationLocator : Nat × Nat × String := (53, 6, "b")
private def rajasthanNewValuationLocator : Nat × Nat := (52, 2)

theorem the_replacement_changes_the_notice_used_for_historic_market_value :
    rajasthanOldValuationLocator.1 ≠ rajasthanNewValuationLocator.1 ∧
    rajasthanOldValuationLocator.2.1 ≠ rajasthanNewValuationLocator.2 := by decide

private def rajasthanEarlierActPreserved (underPriorText beforeNewDate inconsistentOnly : Bool) :
    Bool :=
  underPriorText && beforeNewDate && inconsistentOnly

theorem the_rajasthan_transition_protects_prior_steps_on_a_specified_ground :
    rajasthanEarlierActPreserved true true true = true ∧
    rajasthanEarlierActPreserved false true true = false ∧
    rajasthanEarlierActPreserved true false true = false ∧
    rajasthanEarlierActPreserved true true false = false := by decide

private def rajasthanCreditAgainstAmount (award priorLawPayment : Nat) : Nat :=
  award - priorLawPayment

theorem the_rajasthan_transition_adjusts_prior_money_against_the_later_amount :
    rajasthanCreditAgainstAmount 120 30 = 90 ∧ rajasthanCreditAgainstAmount 120 0 = 120 :=
  by decide

private def rajasthanConvertedPreliminary : Nat × Nat := (52, 4)
private def rajasthanConvertedDeclaration : Nat × Nat := (52, 6)
private def rajasthanConvertedNextClockYears : Nat × Nat := (1, 2)

theorem the_rajasthan_transition_assigns_two_successor_instruments_and_two_deadlines :
    rajasthanConvertedPreliminary.2 = 4 ∧ rajasthanConvertedDeclaration.2 = 6 ∧
    rajasthanConvertedNextClockYears = (1, 2) := by decide

private def rajasthanPriorVestingShield
    (vestedOrPossessedBeforeChange tenderAndPaymentTimely : Bool) : Bool :=
  vestedOrPossessedBeforeChange && tenderAndPaymentTimely

theorem the_rajasthan_nonpayment_shield_is_conditional_on_six_month_tender_and_payment :
    rajasthanPriorVestingShield true true = true ∧
    rajasthanPriorVestingShield true false = false ∧
    rajasthanPriorVestingShield false true = false := by decide

private def rajasthanGazettePendingAppealSubsection : Nat := 6
private def rajasthanCourtFreeholdSubsection : Nat := 6

theorem the_pending_appeal_and_freehold_passages_use_the_same_subsection_number_in_two_sources :
    [rajasthanGazettePendingAppealSubsection, rajasthanCourtFreeholdSubsection] = [6, 6] :=
  by decide

private def rajasthanAmendingValidationLocator : Nat := 3

theorem validation_is_a_separate_enacting_clause_after_the_substitution :
    rajasthanAmendingValidationLocator = 3 ∧ rajasthanAmendingValidationLocator ≠ 2 := by decide

private def rajasthanOrdinaryTrustTransfer
    (acquired possessionTaken compensationInterestCostsPaid : Bool) : Bool :=
  acquired && possessionTaken && compensationInterestCostsPaid

theorem ordinary_rajasthan_trust_transfer_requires_possession_and_the_stated_sums :
    rajasthanOrdinaryTrustTransfer true true true = true ∧
    rajasthanOrdinaryTrustTransfer true true false = false ∧
    rajasthanOrdinaryTrustTransfer true false true = false := by decide

private def rajasthanTrustNoRecoveryPermitted (urgentImprovement qualifyingFreeAllotment : Bool) :
    Bool :=
  urgentImprovement || qualifyingFreeAllotment

theorem the_rajasthan_trust_transfer_has_two_independent_no_recovery_routes :
    rajasthanTrustNoRecoveryPermitted true false = true ∧
    rajasthanTrustNoRecoveryPermitted false true = true ∧
    rajasthanTrustNoRecoveryPermitted false false = false := by decide

private def rajasthanFormerTransferSubsection : Nat := 7
private def rajasthanRenumberedTransferSubsection : Nat := 2

theorem the_rajasthan_1987_amendment_renumbered_the_land_transfer_subsection :
    rajasthanFormerTransferSubsection ≠ rajasthanRenumberedTransferSubsection ∧
    rajasthanFormerTransferSubsection = 7 ∧ rajasthanRenumberedTransferSubsection = 2 := by decide

private def rajasthanEarlierCompensationHeading : Nat := 53
private def rajasthanEarlierCompensationOmitted : Bool := true

theorem the_rajasthan_compilation_prints_the_earlier_compensation_section_as_omitted_text :
    rajasthanEarlierCompensationHeading = 53 ∧ rajasthanEarlierCompensationOmitted = true :=
  by decide

private def nangliIndividualService : Bool := false
private def nangliConspicuousPosting : Bool := false

theorem the_nangli_kota_decision_records_two_missing_notice_steps :
    nangliIndividualService = false ∧ nangliConspicuousPosting = false := by decide

private def nangliDepositDate : Nat := 19971231
private def nangliSixMonthBoundary : Nat := 19880201

theorem the_nangli_kota_deposit_was_later_than_the_six_month_point :
    nangliSixMonthBoundary < nangliDepositDate := by decide

private def nangliAppealDismissed : Bool := true
private def nangliDecisionTreatsProceduralGroundAsMaterial : Bool := true

theorem the_nangli_kota_outcome_combines_the_payment_and_procedure_findings :
    nangliSixMonthBoundary < nangliDepositDate ∧
    nangliDecisionTreatsProceduralGroundAsMaterial = true ∧ nangliAppealDismissed = true :=
  by decide

private def legacyEffectiveAgeMonths (elapsed interimStayMonths : Nat) : Nat :=
  elapsed - interimStayMonths

theorem exclusion_of_an_interim_order_can_change_the_effective_award_age :
    legacyEffectiveAgeMonths 72 18 = 54 ∧ 54 < 60 ∧ 60 ≤ 72 := by decide

private def legacyTenderBarsNonpaymentClaim (tendered refused : Bool) : Bool :=
  tendered && refused

theorem indore_uses_tender_and_refusal_in_the_nonpayment_analysis :
    legacyTenderBarsNonpaymentClaim true true = true ∧
    legacyTenderBarsNonpaymentClaim false true = false := by decide

private def delhiMetroPossession : Bool := true
private def delhiMetroPayment : Bool := false

theorem the_2023_delhi_metro_application_keeps_the_acquisition_with_prior_possession :
    (!delhiMetroPossession && !delhiMetroPayment) = false := by decide

private def delhiMetroDirectedAwardAct : Nat × Nat := (1, 1894)
private def upHousingDirectedCompensationYear : Nat := 2013

theorem the_delhi_metro_and_up_housing_decisions_use_different_compensation_regimes :
    delhiMetroDirectedAwardAct = landAcquisition1894 ∧
    delhiMetroDirectedAwardAct.2 ≠ upHousingDirectedCompensationYear := by decide

private def rajasthanOrdinaryAcquisitionPointer : Nat × Nat := (1, 1894)

theorem rajasthans_ordinary_trust_acquisition_power_still_prints_the_old_central_act :
    rajasthanOrdinaryAcquisitionPointer = landAcquisition1894 ∧
    rajasthanOrdinaryAcquisitionPointer ≠ acquisition2013 := by decide

end IndiaNorthLandAcquisition
