import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaTribunalsReforms

private def statutoryRecommendationDays : Nat := 3
private def ruleRecommendationWorkingDays : Nat := 3

-- The recommendation is made on Friday, day zero. No public holidays are assumed.
private def workingDaysAfterFriday : List Nat := [3, 4, 5]

theorem a_recommendation_can_meet_the_rule_but_miss_the_act :
    (workingDaysAfterFriday.drop (ruleRecommendationWorkingDays - 1)).head? = some 5 ∧
    statutoryRecommendationDays < 5 := by
  exact ⟨rfl, by decide⟩

private inductive Assessment where
  | experts
  | interview
  | orderWriting
  deriving BEq

private def minimumAssessmentMethods : Nat := 2
private def methods : List Assessment := [.experts, .interview, .orderWriting]
private def chairSearchWaivers : List Assessment := [.interview, .orderWriting]

theorem the_two_chair_search_waivers_can_leave_only_one_method :
    methods.filter (fun method => !chairSearchWaivers.contains method) = [.experts] ∧
    (methods.filter (fun method => !chairSearchWaivers.contains method)).length <
      minimumAssessmentMethods := by
  exact ⟨rfl, by decide⟩

private def officerReportDays : Nat := 120
private def commissionForwardingDays : Nat := 180

theorem an_officers_timely_report_can_arrive_after_the_commissions_deadline :
    210 - 90 ≤ officerReportDays ∧ commissionForwardingDays < 210 := by
  decide

private def commissionComplaintReportDays : Nat := 180

private def cannotDischargeFunctions (noticeDay reportDay decisionDay day : Nat) : Bool :=
  decide (noticeDay ≤ day ∧ (day < reportDay ∨ day < decisionDay))

theorem the_commission_member_can_remain_barred_after_a_timely_report :
    180 ≤ commissionComplaintReportDays ∧ 180 < 200 ∧
    cannotDischargeFunctions 2 180 240 200 = true := by
  decide

-- Only calendar-month differences are used for the lead-time example.
private def calendarMonth (year month : Nat) : Nat := year * 12 + month
private def vacancyLeadMonths : Nat := 6
private def actCommencementMonth : Nat := calendarMonth 2026 8
private def staffingRulesMonth : Nat := calendarMonth 2026 9

theorem a_january_vacancy_can_require_initiation_before_the_act :
    calendarMonth 2027 1 - vacancyLeadMonths = calendarMonth 2026 7 ∧
    calendarMonth 2027 1 - vacancyLeadMonths < actCommencementMonth ∧
    actCommencementMonth < staffingRulesMonth := by
  decide

private def legacyAccountancyYears : Nat := 25
private def noticeAccountancyYears : Nat := 10

theorem the_itat_notice_and_saved_rule_can_treat_the_same_experience_differently :
    noticeAccountancyYears ≤ 15 ∧ ¬ (legacyAccountancyYears ≤ 15) := by
  decide

-- Dates below are encoded as YYYYMMDD for comparison.
private def oldActCommencement : Nat := 20210404
private def parentRulesSavingLastDate : Nat := 20211001

theorem a_prior_selection_can_fit_the_judgment_but_miss_the_statutory_saving :
    20210331 < oldActCommencement ∧ oldActCommencement < 20211002 ∧
    ¬ (20211002 ≤ parentRulesSavingLastDate) := by
  decide

private def statutoryEnd (fiveYearEnd ageCapDate : Nat) : Nat :=
  min fiveYearEnd ageCapDate

private def noticeEnd (fiveYearEnd ageCapDate orderDate : Nat) : Nat :=
  min (statutoryEnd fiveYearEnd ageCapDate) orderDate

theorem a_further_order_can_move_the_notice_end_before_the_statutory_end :
    statutoryEnd 20281023 20281231 = 20281023 ∧
    noticeEnd 20281023 20281231 20271231 < statutoryEnd 20281023 20281231 := by
  decide

private inductive IndustrialForum where
  | centralIndustrial
  | stateIndustrial
  | nationalIndustrial
  deriving BEq

private def section44IndustrialTribunals : List IndustrialForum :=
  [.centralIndustrial, .stateIndustrial]

private def firstScheduleIndustrialTribunals : List IndustrialForum :=
  [.centralIndustrial]

theorem a_state_industrial_tribunal_fits_the_referral_but_not_the_schedule :
    section44IndustrialTribunals.contains .stateIndustrial = true ∧
    firstScheduleIndustrialTribunals.contains .stateIndustrial = false := by
  exact ⟨rfl, rfl⟩

private def formerVacancyRuleForums : List IndustrialForum :=
  [.nationalIndustrial, .centralIndustrial, .stateIndustrial]

private def amendedVacancyRuleForums : List IndustrialForum :=
  [.nationalIndustrial, .stateIndustrial]

theorem the_vacancy_continuation_clause_loses_central_industrial_tribunals :
    formerVacancyRuleForums.contains .centralIndustrial = true ∧
    amendedVacancyRuleForums.contains .centralIndustrial = false ∧
    amendedVacancyRuleForums.contains .stateIndustrial = true ∧
    amendedVacancyRuleForums.contains .nationalIndustrial = true := by
  exact ⟨rfl, rfl, rfl, rfl⟩

private def debtRecoveryPresidingOfficerAgeLimit : Nat := 65
private def chairpersonAgeLimit : Nat := 70

theorem the_drt_age_texts_treat_a_sixty_six_year_old_differently :
    ¬ (66 < debtRecoveryPresidingOfficerAgeLimit) ∧ 66 < chairpersonAgeLimit := by
  decide

private inductive Departure where
  | retirement
  | resignation
  deriving BEq

private def departuresNamedInRule38 : List Departure := [.retirement]
private def departuresCoveredByCeasingOffice : List Departure := [.retirement, .resignation]

theorem resignation_fits_the_customs_bar_but_not_the_retirement_wording :
    departuresCoveredByCeasingOffice.contains .resignation = true ∧
    departuresNamedInRule38.contains .resignation = false := by
  exact ⟨rfl, rfl⟩

end Legal.IndiaTribunalsReforms
