/-!
The comparison uses the printed provisions and the selected case and audit records
as premises. Time, classification, eligibility and legal construction outside
each modeled condition are supplied separately.
-/
namespace IndiaSectorLandAcquisition

private def oldLandAcquisition : Nat × Nat := (1, 1894)
private def newLandAcquisition : Nat × Nat := (30, 2013)

private def fragmentSection18CaptionYear : Nat := 1894
private def fragmentSection18ActNumberYear : Nat × Nat := (1, 1984)

theorem the_fragmentation_public_land_valuation_clause_prints_the_wrong_act_year :
    fragmentSection18CaptionYear = oldLandAcquisition.2 ∧
    fragmentSection18ActNumberYear.1 = oldLandAcquisition.1 ∧
    fragmentSection18ActNumberYear.2 ≠ oldLandAcquisition.2 := by decide

private def fragmentTransferAfterNotice (recipientOwnsContiguous : Bool) : Bool :=
  recipientOwnsContiguous

private def fragmentLeaseAfterNotice (recipientCultivatesContiguous : Bool) : Bool :=
  recipientCultivatesContiguous

theorem a_notified_fragments_transfer_and_lease_use_different_contiguity_tests :
    fragmentTransferAfterNotice false = false ∧ fragmentLeaseAfterNotice true = true ∧
    fragmentTransferAfterNotice true = true ∧ fragmentLeaseAfterNotice false = false := by decide

private def fragmentSecurityException (listedLender loanAdvanced security : Bool) : Bool :=
  listedLender && loanAdvanced && security

theorem the_fragment_transfer_exception_requires_a_listed_loan_and_security :
    fragmentSecurityException true true true = true ∧
    fragmentSecurityException true false true = false ∧
    fragmentSecurityException false true true = false := by decide

private def unallocatableFragmentSharePaidInMoney (wouldCreateFragment : Bool) : Bool :=
  wouldCreateFragment

theorem the_partition_rule_compensates_a_share_that_cannot_be_allocated_without_fragmentation :
    unallocatableFragmentSharePaidInMoney true = true ∧
    unallocatableFragmentSharePaidInMoney false = false := by decide

private def fragmentSelectionByLot (enoughLand agreedWhoGetsLand : Bool) : Bool :=
  !enoughLand && !agreedWhoGetsLand

theorem insufficient_partition_land_and_failed_agreement_trigger_the_lot_fallback :
    fragmentSelectionByLot false false = true ∧ fragmentSelectionByLot true false = false ∧
    fragmentSelectionByLot false true = false := by decide

private def fragmentShareToAuction (eligibleAllottedCoSharerPays : Bool) : Bool :=
  !eligibleAllottedCoSharerPays

theorem the_fragment_partition_auction_is_a_later_nonpayment_fallback :
    fragmentShareToAuction false = true ∧ fragmentShareToAuction true = false := by decide

private def fragmentPublicPurposeExemptions : List String := ["7", "8", "8AA"]

theorem the_fragment_public_purpose_exception_expressly_reaches_partition :
    fragmentPublicPurposeExemptions = ["7", "8", "8AA"] := by decide

private def oldFragment8BApprovalProvisoPresent : Bool := true
private def newFragment8BApprovalProvisoPresent : Bool := false

theorem the_later_fragment_amendment_deletes_the_approved_layout_proviso :
    oldFragment8BApprovalProvisoPresent = true ∧ newFragment8BApprovalProvisoPresent = false :=
  by decide

private def fragmentFormerMaximumPremium : Nat := 25
private def fragment2024FixedPremium : Nat := 5

theorem the_2024_fragment_amendment_changes_a_variable_cap_to_five_per_cent :
    fragmentFormerMaximumPremium = 25 ∧ fragment2024FixedPremium = 5 ∧
    fragment2024FixedPremium < fragmentFormerMaximumPremium := by decide

private def fragmentNewActNumber : Nat × Nat := (54, 2025)
private def fragmentNewActPublished : Nat := 20251231
private def fragmentNewActDeemed : Nat := 20251103

theorem the_2025_fragment_act_is_deemed_to_start_on_the_ordinance_date :
    fragmentNewActNumber = (54, 2025) ∧ fragmentNewActDeemed = 20251103 ∧
    fragmentNewActDeemed < fragmentNewActPublished := by decide

private def fragmentRegularization
    (transactionDate : Nat) (bonaFideNonagricultural qualifyingArea : Bool) : Bool :=
  decide (19651115 ≤ transactionDate ∧ transactionDate ≤ 20241015) &&
  bonaFideNonagricultural && qualifyingArea

theorem the_premium_free_fragment_window_has_two_inclusive_bounds_and_two_scope_conditions :
    fragmentRegularization 19651114 true true = false ∧
    fragmentRegularization 19651115 true true = true ∧
    fragmentRegularization 20241015 true true = true ∧
    fragmentRegularization 20241016 true true = false ∧
    fragmentRegularization 20241015 false true = false ∧
    fragmentRegularization 20241015 true false = false := by decide

private def deemedRegularizationPremiumPercent : Nat := 0

theorem qualifying_deemed_regularization_uses_no_premium :
    fragmentRegularization 20000101 true true = true ∧
    deemedRegularizationPremiumPercent = 0 ∧
    deemedRegularizationPremiumPercent < fragment2024FixedPremium := by decide

private def fragmentStateTransfer (offeredFirst refusedAtValuation paid : Bool) : Bool :=
  offeredFirst && refusedAtValuation && paid

theorem voluntary_state_transfer_of_a_fragment_requires_the_prior_neighbor_offer :
    fragmentStateTransfer true true true = true ∧ fragmentStateTransfer false true true = false ∧
    fragmentStateTransfer true false true = false ∧ fragmentStateTransfer true true false = false :=
  by decide

private def partitionValuationLocator : Nat × Option Nat := (23, none)
private def stateFragmentValuationLocator : Nat × Option Nat := (23, some 1)
private def consolidationDifferenceLocator : Nat × Option Nat := (23, some 1)

theorem fragment_partition_and_other_compensation_use_different_section_23_scopes :
    partitionValuationLocator ≠ stateFragmentValuationLocator ∧
    consolidationDifferenceLocator = stateFragmentValuationLocator := by decide

private def publicWayCompensation (separateRightAdverselyAffected publicHighwayRightAlone : Bool) :
    Bool :=
  separateRightAdverselyAffected && !publicHighwayRightAlone

theorem the_public_way_clause_excludes_compensation_for_the_public_right_alone :
    publicWayCompensation true false = true ∧ publicWayCompensation true true = false ∧
    publicWayCompensation false false = false := by decide

private def villageCutMarketValueNotice : Nat := 15
private def consolidationOtherPublicLandValuation : Nat × Nat := (23, 1)

theorem proportionate_village_cuts_have_a_stated_market_value_date :
    villageCutMarketValueNotice = 15 ∧ consolidationOtherPublicLandValuation = (23, 1) := by
  decide

private def consolidationDraftObjectionDays : Nat × Nat := (30, 30)

theorem an_amended_consolidation_draft_has_its_own_objection_period :
    consolidationDraftObjectionDays = (30, 30) := by decide

private def fragmentApportionmentForum : String := "District Court"
private def fragmentApportionmentLegacySections : List Nat := [33, 53, 54]

theorem fragmentation_apportionment_uses_three_specified_legacy_sections :
    fragmentApportionmentForum = "District Court" ∧
    fragmentApportionmentLegacySections = [33, 53, 54] := by decide

private def midcValidationHeadingYear : Nat := 1967
private def midc2012ValidationBodyYear : Nat := 1976

theorem the_2012_midc_print_uses_inconsistent_validation_cutoff_years :
    midcValidationHeadingYear ≠ midc2012ValidationBodyYear := by decide

private def midcNotifiedChapterApplies (areaCovered dateReached : Bool) : Bool :=
  areaCovered && dateReached

theorem the_industrial_acquisition_chapter_turns_on_area_and_effective_date :
    midcNotifiedChapterApplies true true = true ∧ midcNotifiedChapterApplies false true = false ∧
    midcNotifiedChapterApplies true false = false := by decide

private def midcExampleAreaDate : Nat := 20240821
private def midcExampleOfficerDate : Nat := 20240822
private def midcExampleRenewedNotice : Nat := 20260813

theorem the_published_midc_example_distinguishes_area_application_appointment_and_notice :
    midcExampleAreaDate < midcExampleOfficerDate ∧ midcExampleOfficerDate < midcExampleRenewedNotice :=
  by decide

private def midcLandsShowCausePrerequisites (initialNotice publicNotice : Bool) : Bool :=
  initialNotice && publicNotice

theorem the_midc_compulsory_route_uses_both_individual_and_public_notice_steps :
    midcLandsShowCausePrerequisites true true = true ∧
    midcLandsShowCausePrerequisites true false = false ∧
    midcLandsShowCausePrerequisites false true = false := by decide

private inductive ScheduledConsultation where
  | panchayat
  | samiti
  | parishad
  deriving DecidableEq

private def midcScheduledConsultation (onePanchayat oneBlock : Bool) : ScheduledConsultation :=
  if onePanchayat then .panchayat else if oneBlock then .samiti else .parishad

theorem midc_scheduled_area_consultation_changes_with_local_boundaries :
    midcScheduledConsultation true true = .panchayat ∧
    midcScheduledConsultation false true = .samiti ∧
    midcScheduledConsultation false false = .parishad := by decide

private def midcVests (finalNoticePublished : Bool) : Bool := finalNoticePublished

private def midcWithdrawalMayBeNotified (possessionTaken noLongerNeeded : Bool) : Bool :=
  !possessionTaken && noLongerNeeded

theorem industrial_acquisition_vesting_and_pre_possession_withdrawal_are_separate_events :
    midcVests true = true ∧ midcWithdrawalMayBeNotified false true = true ∧
    midcWithdrawalMayBeNotified true true = false := by decide

private def midcPossessionDemandDays : Nat := 30

private def midcLandCanBeTransferredToCorporation (possessionTaken transferGazette : Bool) : Bool :=
  possessionTaken && transferGazette

theorem the_midc_possession_demand_and_transfer_are_separate_steps :
    midcPossessionDemandDays = 30 ∧
    midcLandCanBeTransferredToCorporation false true = false ∧
    midcLandCanBeTransferredToCorporation true false = false ∧
    midcLandCanBeTransferredToCorporation true true = true := by decide

private def midcCompensationByCollector (amountAgreed : Bool) : Bool := !amountAgreed

theorem the_midc_compensation_route_calls_for_the_collector_where_agreement_fails :
    midcCompensationByCollector true = false ∧ midcCompensationByCollector false = true :=
  by decide

private inductive MidcValuationNotice where
  | service
  | gazette
  deriving DecidableEq

private def midcValuationStart (noticeDate : Nat) : MidcValuationNotice :=
  if noticeDate < 19670608 then .service else .gazette

theorem the_midc_valuation_explanation_uses_a_1967_service_to_publication_cutover :
    midcValuationStart 19670607 = .service ∧ midcValuationStart 19670608 = .gazette :=
  by decide

private def midcValuationImportedSections : List Nat := [23, 24]

theorem the_midc_valuation_section_modifies_two_stated_legacy_addresses :
    midcValuationImportedSections = [23, 24] := by decide

private def midcCourtReferenceDays : Nat := 60
private def midcCourtReferenceWrittenToCollector : Bool := true

theorem the_midc_compensation_reference_has_a_sixty_day_application_to_the_collector :
    midcCourtReferenceDays = 60 ∧ midcCourtReferenceWrittenToCollector = true := by decide

private def midcPaymentsRequireCourtDeposit
    (paymentRefused noPersonCompetent titleDisputed : Bool) : Bool :=
  paymentRefused || noPersonCompetent || titleDisputed

theorem the_midc_payment_section_lists_independent_court_deposit_triggers :
    midcPaymentsRequireCourtDeposit true false false = true ∧
    midcPaymentsRequireCourtDeposit false true false = true ∧
    midcPaymentsRequireCourtDeposit false false true = true ∧
    midcPaymentsRequireCourtDeposit false false false = false := by decide

private def midcFifthScheduleEntry : Nat := 2

private def midcBeneficialNotificationPrerequisites
    (withinWindow bothHousesResolution publishedNotification : Bool) : Bool :=
  withinWindow && bothHousesResolution && publishedNotification

theorem the_maharashtra_fifth_schedule_leaves_a_conditional_beneficial_notification_route :
    midcFifthScheduleEntry = 2 ∧ midcBeneficialNotificationPrerequisites true false true = false ∧
    midcBeneficialNotificationPrerequisites true true false = false ∧
    midcBeneficialNotificationPrerequisites true true true = true := by decide

private def notificationWindowYears : Nat × Nat := (1, 1)
private def original105ANotificationWindowBase : Nat := 2018
private def renewed105ANotificationWindowBaseTitle : Nat := 2020
private def renewed105ANotificationWindowBaseActYear : Nat := 2022

theorem the_105a_amendment_resets_the_reference_act_without_changing_the_one_year_unit :
    original105ANotificationWindowBase ≠ renewed105ANotificationWindowBaseTitle ∧
    renewed105ANotificationWindowBaseTitle ≠ renewed105ANotificationWindowBaseActYear ∧
    notificationWindowYears = (1, 1) := by decide

private def upiadLegacyEnglishIncludes2026Act : Bool := false
private def facilitativeTradeAct : Nat × Nat := (10, 2026)

theorem the_legacy_upiad_consolidation_precedes_the_facilitative_trade_schedule :
    upiadLegacyEnglishIncludes2026Act = false ∧ facilitativeTradeAct = (10, 2026) :=
  by decide

private def upiadTradeScheduleOperative (gazettedDateForRelevantActReached : Bool) : Bool :=
  gazettedDateForRelevantActReached

theorem statewide_publication_of_the_trade_act_is_separate_from_sector_commencement :
    upiadTradeScheduleOperative false = false ∧ upiadTradeScheduleOperative true = true :=
  by decide

private def upiadSection6Routes : List String := ["agreement", "Land Acquisition Act"]
private def upiadSection6Act : Nat × Nat := (1, 1894)

theorem the_upiad_general_acquisition_power_keeps_two_routes_and_an_old_title :
    upiadSection6Routes = ["agreement", "Land Acquisition Act"] ∧
    upiadSection6Act = oldLandAcquisition := by decide

private inductive SpecialInvestmentPosition where
  | inside
  | outside
  | mixed

private def upiadSpecialInvestmentArea (position : SpecialInvestmentPosition) : Bool :=
  match position with
  | .inside | .outside | .mixed => true

theorem the_upiad_special_region_declaration_may_span_the_existing_boundary :
    upiadSpecialInvestmentArea .inside = true ∧ upiadSpecialInvestmentArea .outside = true ∧
    upiadSpecialInvestmentArea .mixed = true := by decide

private def upiadAreaRemovedFromEarlierPlan (previouslyIncluded declaredIndustrialArea : Bool) :
    Bool :=
  previouslyIncluded && declaredIndustrialArea

theorem the_deemed_plan_exclusion_turns_on_declaration_and_prior_inclusion :
    upiadAreaRemovedFromEarlierPlan true true = true ∧
    upiadAreaRemovedFromEarlierPlan true false = false ∧
    upiadAreaRemovedFromEarlierPlan false true = false := by decide

private def upiadAssessmentHasRequiredHearing (opportunityGiven : Bool) : Bool :=
  opportunityGiven

theorem the_upiad_user_charge_assessment_expressly_requires_a_hearing_opportunity :
    upiadAssessmentHasRequiredHearing true = true ∧ upiadAssessmentHasRequiredHearing false = false :=
  by decide

private def upiadNoticeResponseDeadline (noticeDay : Nat) : Nat := noticeDay + 90
private def upiadAppealDeadline (receiptDay : Nat) : Nat := receiptDay + 90

theorem upiad_notice_response_and_appeal_can_have_different_dates_despite_equal_periods :
    upiadNoticeResponseDeadline 0 = 90 ∧ upiadAppealDeadline 10 = 100 ∧
    upiadNoticeResponseDeadline 0 < 95 ∧ 95 ≤ upiadAppealDeadline 10 := by decide

private def upiadOldEntryObstructionFineCap : Nat := 5000
private def upiadAmendedEntryObstructionPenaltyCap : Nat := 25000

theorem the_facilitative_trade_schedule_changes_the_entry_obstruction_maximum :
    upiadOldEntryObstructionFineCap = 5000 ∧
    upiadAmendedEntryObstructionPenaltyCap = 25000 ∧
    upiadOldEntryObstructionFineCap < upiadAmendedEntryObstructionPenaltyCap := by decide

private def upiadAmendedEntryPenaltyOfficer : String := "Chief Executive Officer or authorized officer"

theorem the_facilitative_trade_schedule_identifies_a_specific_penalty_inquiry_officer :
    upiadAmendedEntryPenaltyOfficer = "Chief Executive Officer or authorized officer" := by decide

private def upRevenueApprovalOperatesAsDeclaration
    (notifiedArea specifiedPermission : Bool) : Bool :=
  notifiedArea && specifiedPermission

private def upRevenueEntryDays : Nat := 15

theorem a_qualifying_industrial_permission_can_supply_the_revenue_declaration :
    upRevenueApprovalOperatesAsDeclaration true true = true ∧
    upRevenueApprovalOperatesAsDeclaration true false = false ∧
    upRevenueApprovalOperatesAsDeclaration false true = false ∧
    upRevenueEntryDays = 15 := by decide

private def upRevenueActPublication : Nat := 20260813
private def upRevenueActDeemed : Nat := 20260408

theorem the_new_revenue_declaration_rule_is_given_an_earlier_deemed_date :
    upRevenueActDeemed = 20260408 ∧ upRevenueActDeemed < upRevenueActPublication := by decide

private def upsidaDisagreementYears : List String := ["2017-18", "2018-19", "2019-20"]
private def upsidaNoDetailedActionPlanYears : List String := ["2020-21", "2021-22", "2022-23"]

theorem the_upsida_audit_records_two_different_planning_deficiencies_in_different_years :
    upsidaDisagreementYears.length = 3 ∧ upsidaNoDetailedActionPlanYears.length = 3 ∧
    upsidaDisagreementYears ≠ upsidaNoDetailedActionPlanYears := by decide

private def upsidaNoAcquisitionYears : List String := ["2019-20", "2022-23"]

theorem the_upsida_audit_reports_two_zero_acquisition_years :
    upsidaNoAcquisitionYears = ["2019-20", "2022-23"] := by decide

private def mhRopewayPreliminaryLocator : Nat × Nat := (1894, 4)
private def upRopewayPreliminaryLocator : Nat × Nat := (1894, 4)

theorem both_ropeways_survey_routes_still_point_to_section_4_of_the_1894_act :
    mhRopewayPreliminaryLocator = upRopewayPreliminaryLocator ∧
    upRopewayPreliminaryLocator = (oldLandAcquisition.2, 4) := by decide

private def ropewayRefusalBarsPreliminaryExpense (ultimatelyRefused : Bool) : Bool :=
  ultimatelyRefused

theorem both_ropeway_survey_rules_exclude_recovery_after_ultimate_refusal :
    ropewayRefusalBarsPreliminaryExpense true = true := by decide

private def mhRopewaySanctionAuthority (government empoweredInspector : Bool) : Bool :=
  government || empoweredInspector

private def upRopewaySanctionAuthority (government : Bool) : Bool := government

theorem the_ropeway_opening_orders_have_different_express_authority_routes :
    mhRopewaySanctionAuthority false true = true ∧ upRopewaySanctionAuthority false = false ∧
    upRopewaySanctionAuthority true = true := by decide

private def mhPublicWorksAcquisitionCitation : String := "enactment for the time being in force"
private def mhRopewayDeemingLegacyPart : Nat := 7

theorem the_maharashtra_public_works_clause_uses_two_forms_of_acquisition_reference :
    mhPublicWorksAcquisitionCitation = "enactment for the time being in force" ∧
    mhRopewayDeemingLegacyPart = 7 := by decide

private def mhRopewayCompanyLocator : Nat × Nat := (7, 1913)
private def currentCompanyActLocator : Nat × Nat := (18, 2013)

theorem the_maharashtra_ropeway_deeming_clause_names_the_1913_company_act :
    mhRopewayCompanyLocator = (7, 1913) ∧
    mhRopewayCompanyLocator ≠ currentCompanyActLocator := by decide

private def mhPublicWorksOverObjection
    (hearingOffered writtenPermission compensationOrRentFixed : Bool) : Bool :=
  hearingOffered && writtenPermission && compensationOrRentFixed

theorem the_maharashtra_public_works_objection_route_requires_hearing_order_and_assessment :
    mhPublicWorksOverObjection true true true = true ∧
    mhPublicWorksOverObjection false true true = false ∧
    mhPublicWorksOverObjection true false true = false ∧
    mhPublicWorksOverObjection true true false = false := by decide

private def mhRopewayDamageReferral (amountDisputed recipientDisputed : Bool) : Bool :=
  amountDisputed || recipientDisputed

theorem the_maharashtra_temporary_entry_damage_dispute_covers_amount_or_recipient :
    mhRopewayDamageReferral true false = true ∧ mhRopewayDamageReferral false true = true ∧
    mhRopewayDamageReferral false false = false := by decide

private inductive MhRopewayRevision where
  | state
  | cityCivil
  | district
  deriving DecidableEq

private def mhRopewayRevisionRoute (poleOrRopeAward greaterBombay : Bool) : MhRopewayRevision :=
  if !poleOrRopeAward then .state else if greaterBombay then .cityCivil else .district

theorem the_maharashtra_ropeway_revision_exception_depends_on_the_award_and_location :
    mhRopewayRevisionRoute false true = .state ∧
    mhRopewayRevisionRoute true true = .cityCivil ∧ mhRopewayRevisionRoute true false = .district :=
  by decide

private def mhPrivateRopewayLandApplication (commodityUtility promoterApplied : Bool) : Bool :=
  commodityUtility && promoterApplied

private def mhPrivateRopewayTemporaryLegacyPart : Nat := 6

theorem the_maharashtra_private_ropeway_route_has_a_commodity_gate_and_an_old_temporary_part :
    mhPrivateRopewayLandApplication true true = true ∧
    mhPrivateRopewayLandApplication false true = false ∧
    mhPrivateRopewayLandApplication true false = false ∧
    mhPrivateRopewayTemporaryLegacyPart = 6 := by decide

private def mhPrivateRopewayLandOrderPrerequisites (inquiryHeld agreementExecuted : Bool) :
    Bool :=
  inquiryHeld && agreementExecuted

theorem the_maharashtra_private_ropeway_land_order_follows_inquiry_and_agreement :
    mhPrivateRopewayLandOrderPrerequisites true true = true ∧
    mhPrivateRopewayLandOrderPrerequisites true false = false ∧
    mhPrivateRopewayLandOrderPrerequisites false true = false := by decide

private def mhPrivateRopewayTemporaryYears : Nat := 10
private def central2013TemporaryYears : Nat := 3

theorem the_ropeway_and_2013_act_temporary_occupation_clauses_print_different_caps :
    mhPrivateRopewayTemporaryYears = 10 ∧ central2013TemporaryYears = 3 ∧
    central2013TemporaryYears < mhPrivateRopewayTemporaryYears := by decide

private def upRopewayAcquisitionAvailable
    (promoterApplied stateDecision : Bool) (_promoterIsCompany : Bool) : Bool :=
  promoterApplied && stateDecision

theorem the_up_ropeway_acquisition_clause_covers_promoters_on_either_side_of_company_status :
    upRopewayAcquisitionAvailable true true true = true ∧
    upRopewayAcquisitionAvailable true true false = true ∧
    upRopewayAcquisitionAvailable false true true = false := by decide

private def mhPublicRopewayAcquisitionActor : String := "promoter"
private def upRopewayAcquisitionActor : String := "State on behalf of promoter"

theorem the_maharashtra_and_up_ropeway_acquisition_clauses_identify_different_actors :
    mhPublicRopewayAcquisitionActor ≠ upRopewayAcquisitionActor := by decide

private def upRopewayReliefForum (collectorAward : Bool) : String :=
  if collectorAward then "District Judge" else "State Government"

theorem up_ropeway_awards_and_other_collector_orders_go_to_different_forums :
    upRopewayReliefForum true = "District Judge" ∧
    upRopewayReliefForum false = "State Government" := by decide

private def roadsideControlledBandYards : Nat := 440

private def roadsideBandCanCover (distanceYards : Nat) (nationalHighwayItself : Bool) : Bool :=
  decide (distanceYards ≤ roadsideControlledBandYards) && !nationalHighwayItself

theorem a_national_highway_itself_is_excluded_from_the_roadside_control_band :
    roadsideBandCanCover 0 true = false ∧ roadsideBandCanCover 440 false = true ∧
    roadsideBandCanCover 441 false = false := by decide

private def roadsideProposalMonths : Nat := 3
private def roadsideNonEnglishNewspapers : Nat := 2
private def roadsideObjectionDays : Nat := 30

theorem the_roadside_declaration_distinguishes_publication_and_objection_conditions :
    roadsideProposalMonths = 3 ∧ roadsideNonEnglishNewspapers = 2 ∧ roadsideObjectionDays = 30 :=
  by decide

private def roadsideValidDeclarationContinues (_laterNationalHighway alreadyValid : Bool) : Bool :=
  alreadyValid

theorem a_later_highway_classification_preserves_an_existing_valid_roadside_declaration :
    roadsideValidDeclarationContinues true true = true ∧
    roadsideValidDeclarationContinues true false = false := by decide

private def roadsideAccessAllowed (writtenPermission : Bool) : Bool := writtenPermission
private def roadsideBuildingAllowedByWrittenAccessPermission : Bool := false

theorem written_roadside_access_permission_and_the_building_restriction_are_distinct :
    roadsideAccessAllowed true = true ∧ roadsideAccessAllowed false = false ∧
    roadsideBuildingAllowedByWrittenAccessPermission = false := by decide

private def roadsideDeemedPermission
    (elapsedMonths : Nat) (noticeServed : Bool) (daysAfterNotice : Nat) (order : Bool) : Bool :=
  decide (3 ≤ elapsedMonths) && noticeServed && decide (30 ≤ daysAfterNotice) && !order

theorem roadside_deemed_access_permission_requires_notice_and_a_second_wait :
    roadsideDeemedPermission 3 true 30 false = true ∧
    roadsideDeemedPermission 3 false 30 false = false ∧
    roadsideDeemedPermission 3 true 29 false = false ∧
    roadsideDeemedPermission 3 true 30 true = false := by decide

private inductive RoadsideOutcome where
  | unconditionalGrant
  | conditionalGrant
  | refusal
  deriving DecidableEq

private def roadsideOrderIsAppealable (order : RoadsideOutcome) : Bool :=
  order != .unconditionalGrant

private def roadsideAppealDays : Nat := 30

theorem roadside_appeal_reaches_both_conditions_and_refusal :
    roadsideAppealDays = 30 ∧ roadsideOrderIsAppealable .conditionalGrant = true ∧
    roadsideOrderIsAppealable .refusal = true ∧ roadsideOrderIsAppealable .unconditionalGrant = false :=
  by decide

private def roadsideAccessOrderCoveredByBar (order : RoadsideOutcome) : Bool :=
  order != .unconditionalGrant

private def roadsideAccessCompensationException (order : RoadsideOutcome) (appealUsed : Bool) :
    Bool :=
  (order == .refusal) && appealUsed

theorem a_conditional_roadside_grant_is_appealable_but_outside_the_printed_compensation_exception :
    roadsideOrderIsAppealable .conditionalGrant = true ∧
    roadsideAccessOrderCoveredByBar .conditionalGrant = true ∧
    roadsideAccessCompensationException .conditionalGrant true = false ∧
    roadsideAccessCompensationException .refusal true = true := by decide

private def roadsideBuildingClaimDeadlineMonths : Nat := 12
private def roadsideRefusalClaimDeadlineMonths : Nat := 3

theorem roadside_claims_use_different_periods_for_the_land_restriction_and_refusal_routes :
    roadsideBuildingClaimDeadlineMonths = 12 ∧ roadsideRefusalClaimDeadlineMonths = 3 := by decide

private def roadsideClaimMustBeTransferred
    (sixMonthPeriodExpired declarationPublished : Bool) : Bool :=
  sixMonthPeriodExpired && !declarationPublished

theorem a_roadside_acquisition_missing_its_declaration_time_returns_to_claim_disposal :
    roadsideClaimMustBeTransferred true false = true ∧
    roadsideClaimMustBeTransferred true true = false ∧
    roadsideClaimMustBeTransferred false false = false := by decide

private def roadsideBothCaps (acquisitionValue restrictionLoss proposal : Nat) : Bool :=
  decide (proposal ≤ acquisitionValue ∧ proposal ≤ restrictionLoss)

theorem the_paired_roadside_caps_can_bind_even_when_the_acquisition_value_is_met :
    roadsideBothCaps 800 300 400 = false ∧ roadsideBothCaps 800 300 300 = true ∧
    roadsideBothCaps 250 300 300 = false := by decide

private def roadsideCompensationAvailable
    (provedInjury equivalentRestrictionAlreadyInForce alreadyCompensated : Bool) : Bool :=
  provedInjury && !equivalentRestrictionAlreadyInForce && !alreadyCompensated

theorem the_roadside_claim_exclusions_cover_existing_restriction_and_previous_payment :
    roadsideCompensationAvailable true false false = true ∧
    roadsideCompensationAvailable true true false = false ∧
    roadsideCompensationAvailable true false true = false ∧
    roadsideCompensationAvailable false false false = false := by decide

private def roadsideScheduleValueEvent : Nat × Nat := (3, 2)
private def ordinaryValueEvent : Nat × Nat := (4, 1)

theorem the_roadside_schedule_changes_the_legacy_valuation_notification_event :
    roadsideScheduleValueEvent = (3, 2) ∧ roadsideScheduleValueEvent ≠ ordinaryValueEvent :=
  by decide

private def roadsideContinuingFineFootnoteYear : Nat := 2010
private def roadsideAmendingActNumberAndYear : Nat × Nat := (15, 2000)

theorem the_roadside_fine_footnote_prints_a_different_year_from_the_source_amendment :
    roadsideAmendingActNumberAndYear.1 = 15 ∧
    roadsideContinuingFineFootnoteYear ≠ roadsideAmendingActNumberAndYear.2 := by decide

private def roadsideSavedProcedures : List Nat := [6, 7]
private def roadsideEarlierPermissionSaved (grantedBeforeCommencement savedPendingRoute : Bool) :
    Bool :=
  grantedBeforeCommencement || savedPendingRoute

theorem the_roadside_amendment_saves_pending_access_procedures_and_earlier_permissions :
    roadsideSavedProcedures = [6, 7] ∧
    roadsideEarlierPermissionSaved true false = true ∧
    roadsideEarlierPermissionSaved false true = true ∧
    roadsideEarlierPermissionSaved false false = false := by decide

private def midcInterestedPersonCitation : Nat × Nat := (1894, 3)
private def roadsideInterestedPersonCitation : Nat × Nat × String := (1894, 3, "b")

private def roadsideNoticeInterest (legacyInterested namedPlaceFaithMember : Bool) : Bool :=
  legacyInterested || namedPlaceFaithMember

theorem roadside_notice_interest_adds_a_scope_branch_to_the_shared_legacy_definition :
    midcInterestedPersonCitation = (roadsideInterestedPersonCitation.1, roadsideInterestedPersonCitation.2.1) ∧
    roadsideNoticeInterest false true = true ∧ roadsideNoticeInterest false false = false :=
  by decide

end IndiaSectorLandAcquisition
