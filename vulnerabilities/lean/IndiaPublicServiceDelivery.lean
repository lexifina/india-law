import Lean

/-!
# Public service delivery in Punjab, Haryana and Chandigarh

The models compare source-read addresses, categories, dates and clocks.
Timing examples supply the facts about filing, notification, holidays,
decisions and delivery. The audit records the assumptions of each check.
-/

namespace IndiaPublicServiceDelivery

def punjabActServiceStart (completeReceiptDay : Nat) : Nat := completeReceiptDay
def punjabPlanningServiceStart (completeReceiptDay : Nat) (noticeExpiry : Option Nat) : Nat :=
  noticeExpiry.getD completeReceiptDay

theorem a_planning_notice_period_can_move_the_clock_beyond_complete_receipt :
    punjabActServiceStart 1 = 1 ∧ punjabPlanningServiceStart 1 (some 10) = 10 ∧
      punjabPlanningServiceStart 1 none = 1 := by decide

def punjabSewaExtraDays : Nat := 2
def punjabPlanningServiceLimit (baseDays : Nat) (viaSewa : Bool) : Nat :=
  if viaSewa then baseDays + punjabSewaExtraDays else baseDays
def punjabAdditionalSewaResponsibility (viaSewa : Bool) : Bool := viaSewa

theorem punjab_sewa_channel_changes_deadline_and_named_responsibility :
    punjabPlanningServiceLimit 21 true = 23 ∧ punjabPlanningServiceLimit 21 false = 21 ∧
      punjabAdditionalSewaResponsibility true = true ∧
      punjabAdditionalSewaResponsibility false = false := by decide

inductive TownPlanner where
  | district | seniorCircle
  deriving DecidableEq, BEq

-- Project area is represented in hundredths of an acre.
def punjabResidualPlanningRows : List (Nat × Nat × TownPlanner) :=
  [(9, 200, .district), (10, 200, .seniorCircle),
    (15, 200, .district), (16, 200, .seniorCircle),
    (20, 200, .district), (21, 200, .seniorCircle)]
def applicableResidualPlanningRows (acresHundredths : Nat) : List (Nat × TownPlanner) :=
  (punjabResidualPlanningRows.filter (fun row => acresHundredths ≤ row.2.1)).map
    (fun row => (row.1, row.2.2))
def firstMatchingResidualPlanningRows (acresHundredths : Nat) : List (Nat × TownPlanner) :=
  let applicable := applicableResidualPlanningRows acresHundredths
  let serviceRows := [(9, 10), (15, 16), (20, 21)]
  serviceRows.filterMap (fun pair => applicable.find? (fun row => row.1 == pair.1 || row.1 == pair.2))

theorem three_punjab_standalone_services_have_overlapping_two_acre_rows :
    applicableResidualPlanningRows 150 = [(9, .district), (10, .seniorCircle),
      (15, .district), (16, .seniorCircle), (20, .district), (21, .seniorCircle)] ∧
      firstMatchingResidualPlanningRows 150 = [(9, .district), (15, .district), (20, .district)] ∧
      applicableResidualPlanningRows 201 = [] := by decide

def punjabPlanningNamedPolicyYear : Nat := 2022
def punjabSubsequentIndustryPolicyYear : Nat := 2026
def punjabPlanningPublicationYear : Nat := 2026

theorem punjab_planning_entries_continue_to_name_2022_after_the_2026_policy_publication :
    punjabPlanningNamedPolicyYear < punjabSubsequentIndustryPolicyYear ∧
      punjabPlanningPublicationYear = punjabSubsequentIndustryPolicyYear := by decide

def punjabAnimalSupersededNotices : List Nat := [162, 356]
def punjabAnimalPostMortemHours : Nat := 24
def punjabAnimalReportDays : Nat := 3

theorem the_punjab_animal_notice_replaces_two_instruments_and_separates_examination_from_report :
    punjabAnimalSupersededNotices = [162, 356] ∧
      punjabAnimalPostMortemHours = 24 ∧ punjabAnimalReportDays = 3 := by decide

def punjabEmergencyExtension (qualifyingPeriod notified : Bool) : Bool := qualifyingPeriod && notified

theorem a_punjab_emergency_period_and_a_notified_extension_are_separate_conditions :
    punjabEmergencyExtension true false = false ∧ punjabEmergencyExtension false true = false ∧
      punjabEmergencyExtension true true = true := by decide

def punjabElectronicListDays : Nat := 180
def punjabElectronicDeliveryYears : Nat := 3
def punjabElectronicExtensionYears : Nat := 2
def punjabElectronicOuterYears (validFullExtension : Bool) : Nat :=
  if validFullExtension then punjabElectronicDeliveryYears + punjabElectronicExtensionYears
  else punjabElectronicDeliveryYears

theorem the_punjab_electronic_list_and_delivery_duties_state_different_windows :
    punjabElectronicListDays = 180 ∧ punjabElectronicOuterYears false = 3 ∧
      punjabElectronicOuterYears true = 5 := by decide

def punjabElectronicListChangeAllowed (omission governmentApproval : Bool) : Bool :=
  !omission || governmentApproval

theorem omission_from_the_punjab_electronic_list_has_an_additional_approval_gate :
    punjabElectronicListChangeAllowed true false = false ∧
      punjabElectronicListChangeAllowed true true = true ∧
      punjabElectronicListChangeAllowed false false = true := by decide

def punjabAppealWindow (days : Nat) (exceptional sufficient : Bool) : Bool :=
  decide (days ≤ 30) || (decide (days ≤ 90) && exceptional && sufficient)
def punjabRevisionWindow (days : Nat) (reasonableCause : Bool) : Bool :=
  decide (days ≤ 60) || reasonableCause

theorem the_punjab_appeal_and_revision_condonation_clauses_have_different_outer_limits :
    punjabAppealWindow 90 true true = true ∧ punjabAppealWindow 91 true true = false ∧
      punjabRevisionWindow 91 true = true ∧ punjabRevisionWindow 61 false = false := by decide

inductive ServiceActor where
  | eligiblePerson | designatedOfficer | otherServiceOfficer | firstAuthority | secondAuthority | superintendent
  deriving DecidableEq, BEq

def punjabNamedRevisionApplicants : List ServiceActor := [.eligiblePerson, .designatedOfficer]
def punjabCommissionPenaltyActors : List ServiceActor := [.designatedOfficer, .otherServiceOfficer]

theorem a_punjab_penalised_service_official_need_not_be_in_the_express_revision_list :
    punjabCommissionPenaltyActors.contains .otherServiceOfficer = true ∧
      punjabNamedRevisionApplicants.contains .otherServiceOfficer = false := by decide

def punjabFailurePenaltyMandatory : Bool := true
def punjabDelayPenaltyMandatory : Bool := false
def punjabFailurePenaltyRange : Nat × Nat := (500, 5000)

theorem punjab_failure_and_delay_penalties_have_different_formulations :
    punjabFailurePenaltyMandatory ≠ punjabDelayPenaltyMandatory ∧
      punjabFailurePenaltyRange = (500, 5000) := by decide

def punjabCommissionCompensationFits (penalty compensation : Nat) : Bool := decide (compensation ≤ penalty)
def haryanaCommissionCompensationFits (compensation : Nat) : Bool := decide (compensation ≤ 5000)

theorem the_two_commission_compensation_provisions_state_different_caps :
    punjabCommissionCompensationFits 1000 2000 = false ∧
      haryanaCommissionCompensationFits 2000 = true ∧ haryanaCommissionCompensationFits 5001 = false := by decide

def punjabGovernmentResponseSection : Nat := 16
def punjabProcedureRecommendationSection : Nat := 15
def haryanaGovernmentResponseLocators : List Char := ['d', 'e', 'f']

theorem the_punjab_recommendation_followup_citation_does_not_select_the_procedure_section :
    punjabGovernmentResponseSection ≠ punjabProcedureRecommendationSection ∧
      haryanaGovernmentResponseLocators.contains 'e' = true := by decide

def punjabChiefPayReference : Nat × Nat := (16, 5)
def rtiChangedStatePayProvision : Nat × Nat := (16, 5)
def punjabChiefTermYears : Nat := 5
def rtiStateChiefRuleTermYears : Nat := 3

theorem punjab_chief_pay_reference_and_own_term_use_separate_provisions :
    punjabChiefPayReference = rtiChangedStatePayProvision ∧
      punjabChiefTermYears ≠ rtiStateChiefRuleTermYears := by decide

def punjabInterimCommissionPower (commissionConstituted entrustmentNotified : Bool) : Bool :=
  !commissionConstituted && entrustmentNotified

theorem preconstitution_punjab_commission_powers_require_notified_entrustment :
    punjabInterimCommissionPower false false = false ∧
      punjabInterimCommissionPower false true = true ∧
      punjabInterimCommissionPower true true = false := by decide

def punjabWasteServiceRemovalDay : Nat := 31 + 28 + 31 + 1
def punjabWasteServiceGazetteDay : Nat := 31 + 28 + 31 + 30 + 22
def centralConstructionWasteTransitionDay : Nat := 31 + 28 + 31 + 1

theorem the_punjab_waste_service_notice_names_an_earlier_day_matching_the_central_transition :
    punjabWasteServiceGazetteDay - punjabWasteServiceRemovalDay = 51 ∧
      punjabWasteServiceRemovalDay = centralConstructionWasteTransitionDay := by decide

def haryanaReceiptClock (initialReceipt : Nat) (lastMissingDocument : Option Nat) : Nat :=
  lastMissingDocument.getD initialReceipt

theorem curing_an_incomplete_haryana_application_starts_a_distinct_clock :
    haryanaReceiptClock 1 none = 1 ∧ haryanaReceiptClock 1 (some 8) = 8 := by decide

def haryanaPresumedConsent (throughGovernmentPortal : Bool) : Bool := throughGovernmentPortal
def haryanaAutomaticFiling (throughGovernmentPortal statutoryLimitBreached : Bool) : Bool :=
  haryanaPresumedConsent throughGovernmentPortal && statutoryLimitBreached

theorem haryana_online_filing_rule_combines_portal_submission_with_a_breach :
    haryanaAutomaticFiling true true = true ∧ haryanaAutomaticFiling true false = false ∧
      haryanaAutomaticFiling false true = false := by decide

def haryanaAASServiceCoverage (notified onboarded : Bool) : Bool := notified && onboarded

theorem a_notified_service_can_fall_outside_the_haryana_portal_guides_coverage :
    haryanaAASServiceCoverage true true = true ∧ haryanaAASServiceCoverage true false = false ∧
      haryanaAASServiceCoverage false true = false := by decide

def haryanaFirstActDays : Nat := 30
def haryanaFirstGuideWorkingDays : Nat := 30
def haryanaSecondActDays : Nat := 60
def haryanaSecondGuideWorkingDays : Nat := 30

theorem the_haryana_first_stage_can_reach_its_act_period_before_its_guide_period :
    haryanaFirstActDays ≤ 31 ∧ 22 < haryanaFirstGuideWorkingDays := by decide

theorem the_haryana_second_stage_can_reach_its_guide_period_before_its_act_period :
    haryanaSecondGuideWorkingDays ≤ 30 ∧ 42 < haryanaSecondActDays := by decide

inductive AppealDisposition where
  | rejected | acceptedOrderUnfulfilled | undecided
  deriving DecidableEq, BEq

def haryanaSecondActTriggers : List AppealDisposition := [.rejected, .acceptedOrderUnfulfilled]
def haryanaFirstGuideEscalates (disposition : AppealDisposition) (workingDays : Nat) : Bool :=
  decide (disposition = .undecided ∧ haryanaFirstGuideWorkingDays ≤ workingDays)

theorem first_stage_silence_triggers_the_haryana_guide_route_but_is_absent_from_the_express_second_appeal_list :
    haryanaSecondActTriggers.contains .undecided = false ∧
      haryanaFirstGuideEscalates .undecided 30 = true := by decide

def haryanaOrdinaryRevision (secondAuthorityOrder : Bool) : Bool := secondAuthorityOrder
def haryanaSecondGuideEscalates (workingDays : Nat) (decided : Bool) : Bool :=
  decide (haryanaSecondGuideWorkingDays ≤ workingDays) && !decided

theorem second_stage_silence_triggers_the_haryana_guide_without_the_order_named_in_section_ten :
    haryanaOrdinaryRevision false = false ∧ haryanaSecondGuideEscalates 30 false = true ∧
      haryanaOrdinaryRevision true = true := by decide

def haryanaRuleNinePriorProceeding (beganDay applicationDay : Nat) (stillPending : Bool) : Bool :=
  decide (beganDay < applicationDay) && stillPending

theorem the_haryana_rule_nine_proviso_uses_a_prior_pending_proceeding :
    haryanaRuleNinePriorProceeding 2 5 true = true ∧
      haryanaRuleNinePriorProceeding 6 5 true = false ∧
      haryanaRuleNinePriorProceeding 2 5 false = false := by decide

def haryanaRuleNineReservedSection : Nat := 17
def haryanaCommissionRevisionPowerAddress : Nat × Char := (17, 'a')
def haryanaCommissionPenaltyPowerAddress : Nat × Char := (17, 'h')

theorem the_section_named_in_the_haryana_proviso_contains_both_revision_and_penalty_powers :
    haryanaCommissionRevisionPowerAddress.1 = haryanaRuleNineReservedSection ∧
      haryanaCommissionPenaltyPowerAddress.1 = haryanaRuleNineReservedSection ∧
      haryanaCommissionRevisionPowerAddress ≠ haryanaCommissionPenaltyPowerAddress := by decide

def haryanaRuleNineDelayCase (undecided pastStipulated unreasonable : Bool) : Bool :=
  undecided && pastStipulated && unreasonable

theorem the_haryana_rule_nine_delay_clause_states_an_unreasonableness_condition :
    haryanaRuleNineDelayCase true true false = false ∧
      haryanaRuleNineDelayCase true true true = true ∧
      haryanaRuleNineDelayCase false true true = false := by decide

def haryanaSecondPenaltyCeiling : Nat := 5000
def haryanaCommissionPenaltyCeiling : Nat := 20000

theorem a_haryana_commission_penalty_can_fall_outside_the_second_authoritys_range :
    haryanaSecondPenaltyCeiling < 8000 ∧ 8000 ≤ haryanaCommissionPenaltyCeiling := by decide

def haryanaDailyDelayCeiling : Nat := 250
def haryanaDelayPenaltyMaximum (delayDays : Nat) : Nat :=
  min (haryanaDailyDelayCeiling * delayDays) haryanaSecondPenaltyCeiling

theorem the_haryana_second_authority_daily_penalty_also_has_a_case_cap :
    haryanaDelayPenaltyMaximum 19 = 4750 ∧ haryanaDelayPenaltyMaximum 20 = 5000 ∧
      haryanaDelayPenaltyMaximum 30 = 5000 := by decide

def haryanaRegulationTenPower : Nat × Char := (17, 'd')

theorem the_haryana_regulation_ten_notice_addresses_a_different_commission_power_from_a_fine :
    haryanaRegulationTenPower = (17, 'd') ∧ haryanaRegulationTenPower ≠ haryanaCommissionPenaltyPowerAddress := by decide

-- Elapsed days counted from 1 December, with 31 days in that December.
def recordedGurugramRepairDay : Nat := 8
def gurugramPortalClosureDay : Nat := 31 + 20

theorem the_gurugram_order_records_repair_and_portal_closure_on_different_days :
    gurugramPortalClosureDay - recordedGurugramRepairDay = 43 ∧
      recordedGurugramRepairDay < gurugramPortalClosureDay := by decide

def gurugramNotifiedAppealActor : ServiceActor := .firstAuthority
def gurugramActualAppealActor : ServiceActor := .superintendent

theorem the_gurugram_order_identifies_a_different_actual_and_notified_appeal_actor :
    gurugramActualAppealActor ≠ gurugramNotifiedAppealActor := by decide

inductive MunicipalOffice where
  | assistantEngineer | executiveEngineer | seniorSanitaryInspector | jointCommissioner
  deriving DecidableEq

def haryanaLocalTableWaterRoles : MunicipalOffice × MunicipalOffice := (.assistantEngineer, .executiveEngineer)
def gurugramInterimNoticeRoles : MunicipalOffice × MunicipalOffice := (.seniorSanitaryInspector, .jointCommissioner)

theorem the_2022_water_row_and_the_gurugram_interim_order_name_different_roles :
    haryanaLocalTableWaterRoles.1 ≠ gurugramInterimNoticeRoles.1 ∧
      haryanaLocalTableWaterRoles.2 ≠ gurugramInterimNoticeRoles.2 := by decide

def haryanaPriorCommissionPayReference : Nat × Nat := (16, 5)
def haryanaAmendedCommissionPaySubtractsPension : Bool := true
def haryanaAmendedPensionAdjustedPay (admissible previousPension : Nat) : Nat := admissible - previousPension

theorem haryana_2019_replaced_the_rti_pay_cross_reference_with_an_express_pension_adjustment :
    haryanaPriorCommissionPayReference = (16, 5) ∧ haryanaAmendedCommissionPaySubtractsPension = true ∧
      haryanaAmendedPensionAdjustedPay 100 20 = 80 := by decide

def haryanaNovemberRemovedRows : List Nat := [4, 5, 17, 18, 22, 29, 30, 33, 34]
def haryanaOctoberRemovedRows : List Nat := [19, 20, 21, 23, 24, 25, 26, 27, 28, 31, 32]
def haryanaEarlierRemovedRows : List Nat := [1]
def haryanaReviewedLocalRows : List Nat := (List.range 47).map (· + 1)
def haryanaSelectedRemovedRows : List Nat :=
  haryanaEarlierRemovedRows ++ haryanaOctoberRemovedRows ++ haryanaNovemberRemovedRows

theorem the_nine_haryana_november_removals_differ_from_the_eleven_earlier_ones :
    haryanaNovemberRemovedRows.length = 9 ∧ haryanaOctoberRemovedRows.length = 11 ∧
      (haryanaNovemberRemovedRows.filter haryanaOctoberRemovedRows.contains).isEmpty = true := by decide

theorem the_reviewed_haryana_notification_chain_leaves_twenty_six_numbered_rows :
    (haryanaReviewedLocalRows.filter (fun row => !haryanaSelectedRemovedRows.contains row)).length = 26 ∧
      haryanaSelectedRemovedRows.contains 47 = false := by decide

def haryanaSecondAuthorityCompensationCeiling : Nat := 1000
def haryanaRuleSixCompensationPayment (penalty : Nat) : Nat :=
  min (penalty / 2) haryanaSecondAuthorityCompensationCeiling

theorem the_haryana_second_appeal_payment_rule_limits_compensation_to_half_the_penalty :
    haryanaRuleSixCompensationPayment 0 = 0 ∧ haryanaRuleSixCompensationPayment 500 = 250 ∧
      haryanaRuleSixCompensationPayment 4000 = 1000 := by decide

def chandigarhExtendedPunjabActYear : Nat := 2011
def chandigarhExtensionNotificationYear : Nat := 2017
def punjabRepealingActYear : Nat := 2018
def chandigarhRuleAmendmentUnderlyingActYear : Nat := 2011

theorem the_chandigarh_rules_continue_to_name_the_earlier_extended_punjab_act :
    chandigarhExtensionNotificationYear < punjabRepealingActYear ∧
      chandigarhRuleAmendmentUnderlyingActYear = chandigarhExtendedPunjabActYear := by decide

inductive ChandigarhFilingChannel where
  | personal | email | registeredPost | eSampark | administrationPortal
  deriving DecidableEq, BEq

def chandigarhRuleFiveChannels : List ChandigarhFilingChannel :=
  [.personal, .email, .registeredPost, .eSampark, .administrationPortal]
def chandigarhAutomatedChannel (channel : ChandigarhFilingChannel) : Bool :=
  decide (channel = .administrationPortal)

theorem chandigarh_automatic_consent_and_mobile_condition_attach_to_the_portal_channel :
    chandigarhRuleFiveChannels.contains .email = true ∧
      chandigarhRuleFiveChannels.contains .eSampark = true ∧
      chandigarhAutomatedChannel .email = false ∧ chandigarhAutomatedChannel .eSampark = false ∧
      chandigarhAutomatedChannel .administrationPortal = true := by decide

def chandigarhOriginalClock (receipt : Nat) (completion : Option Nat) : Nat := completion.getD receipt
def chandigarhAmendedClock (receipt : Nat) (completion : Option Nat) : Nat := completion.getD receipt
def chandigarhOriginalAllowsPiecemealObjections : Bool := false
def chandigarhAmendedAllowsPiecemealObjections : Bool := false

theorem the_chandigarh_rule_five_replacement_keeps_the_cure_and_single_objection_conditions :
    chandigarhOriginalClock 1 (some 5) = 5 ∧ chandigarhAmendedClock 1 (some 5) = 5 ∧
      chandigarhOriginalAllowsPiecemealObjections = false ∧
      chandigarhAmendedAllowsPiecemealObjections = false := by decide

def chandigarh2025RuleOperative (appointedDay : Option Nat) (day : Nat) : Bool :=
  appointedDay.any (fun appointed => appointed ≤ day)

theorem the_chandigarh_amendment_has_a_separate_appointed_commencement_condition :
    chandigarh2025RuleOperative none 2 = false ∧
      chandigarh2025RuleOperative (some 10) 2 = false ∧
      chandigarh2025RuleOperative (some 10) 10 = true := by decide

def chandigarhSecondAppealFilingDays : Nat := 30
def haryanaSecondAppealFilingDays : Nat := 60
def chandigarhRevisionFilingDays : Nat := 60
def haryanaRevisionFilingDays : Nat := 90

theorem the_chandigarh_and_haryana_second_appeal_and_revision_periods_differ :
    chandigarhSecondAppealFilingDays < 45 ∧ 45 ≤ haryanaSecondAppealFilingDays ∧
      chandigarhRevisionFilingDays < 75 ∧ 75 ≤ haryanaRevisionFilingDays := by decide

def chandigarhCounterExtraDays : Nat := 2
def chandigarhServiceCalendarLimit (baseWorkingDays publicHolidays : Nat) (counter : Bool) : Nat :=
  baseWorkingDays + publicHolidays + (if counter then chandigarhCounterExtraDays else 0)

theorem chandigarh_service_clock_adds_holidays_and_the_counter_allowance :
    chandigarhServiceCalendarLimit 10 2 false = 12 ∧
      chandigarhServiceCalendarLimit 10 2 true = 14 := by decide

inductive LayingBody where
  | stateLegislature | parliament
  deriving DecidableEq

def punjabRulesLayingBody : LayingBody := .stateLegislature
def chandigarhRulesLayingBody : LayingBody := .parliament
def chandigarhCommissionReportBody : LayingBody := .parliament

theorem the_chandigarh_extension_localises_both_laying_duties_to_parliament :
    chandigarhRulesLayingBody ≠ punjabRulesLayingBody ∧
      chandigarhCommissionReportBody = chandigarhRulesLayingBody := by decide

inductive NominationMember where
  | punjabOppositionLeader | centralGovernment
  deriving DecidableEq

def punjabOldCommissionRecommendationMember : NominationMember := .punjabOppositionLeader
def chandigarhCommissionRecommendationMember : NominationMember := .centralGovernment

theorem the_chandigarh_extension_replaces_a_punjab_nomination_committee_member :
    chandigarhCommissionRecommendationMember ≠ punjabOldCommissionRecommendationMember := by decide

end IndiaPublicServiceDelivery
