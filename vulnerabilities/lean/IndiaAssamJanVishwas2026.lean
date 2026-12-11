import Lean

/-!
# Assam Jan Vishwas amendments of 2026

The models compare source-read dates, quantities, offices and references.
Predicates and example dates are inputs to the comparisons, not decisions
about a particular application, liability or commencement.
-/

namespace IndiaAssamJanVishwas2026

def schoolDefinitionPrintedTarget : Nat := 14
def schoolDefinitionLocation : Nat := 15
def minorityCommissionDefinitionLocation : Nat := 14

theorem school_definition_reference_points_to_the_minority_commission :
    schoolDefinitionPrintedTarget = minorityCommissionDefinitionLocation ∧
      schoolDefinitionPrintedTarget ≠ schoolDefinitionLocation := by decide

inductive SchoolOffice where
  | director | deputyCommissioner | appropriateGovernmentAuthority
  deriving DecidableEq

def schoolRecommendationOffice : SchoolOffice := .deputyCommissioner
def schoolFeeOffice : SchoolOffice := .appropriateGovernmentAuthority
def schoolAppealNamedOffice : SchoolOffice := .director

theorem school_appeal_text_names_an_office_different_from_both_amended_admission_roles :
    schoolAppealNamedOffice ≠ schoolRecommendationOffice ∧
      schoolAppealNamedOffice ≠ schoolFeeOffice := by decide

def schoolPriorUpperMinimum : Nat × Nat × Nat := (5, 3, 2)
def schoolRevisedUpperMinimum : Nat × Nat × Nat := (3, 1, 1)
def schoolPriorLowerMinimum : Nat × Nat := (2, 1)
def schoolRevisedLowerMinimum : Nat × Nat := (2, 1)

theorem the_school_amendment_changes_the_upper_tier_and_retains_the_lower_minima :
    schoolPriorUpperMinimum = (5, 3, 2) ∧
      schoolRevisedUpperMinimum = (3, 1, 1) ∧
      schoolPriorUpperMinimum ≠ schoolRevisedUpperMinimum ∧
      schoolPriorLowerMinimum = schoolRevisedLowerMinimum := by decide

inductive SchoolTitleHolder where
  | institution | trust | society | organisation
  deriving DecidableEq

def schoolOldClearTitle (holder : SchoolTitleHolder) : Bool :=
  decide (holder = .institution)

def schoolNewClearTitle (holder : SchoolTitleHolder) : Bool :=
  decide (holder = .institution ∨ holder = .trust ∨ holder = .society ∨ holder = .organisation)

theorem the_school_amendment_names_additional_clear_title_holders :
    schoolOldClearTitle .trust = false ∧ schoolNewClearTitle .trust = true ∧
      schoolOldClearTitle .society = false ∧ schoolNewClearTitle .society = true ∧
      schoolNewClearTitle .organisation = true := by decide

def school2018Saving (permission recognition landCompliance : Bool) : Bool :=
  permission && recognition && landCompliance

def school2026Saving (permission recognition : Bool) : Bool :=
  permission && recognition

theorem the_school_savings_clauses_state_different_land_qualifications :
    school2018Saving true true false = false ∧ school2026Saving true true = true ∧
      school2026Saving true false = false := by decide

def schoolLandConditionSection : Nat × Nat := (10, 1)
def schoolSharingNewSection : Nat × Char := (11, 'A')
def schoolOwnerTestRetained : Bool := true

theorem school_facility_sharing_and_the_land_condition_have_separate_addresses :
    schoolSharingNewSection.1 ≠ schoolLandConditionSection.1 ∧
      schoolOwnerTestRetained = true := by decide

def universityOldLandAcreHundredths : Nat × Nat := (2000, 1000)
def universityLetterLandAcreHundredths : Nat × Nat := (1000, 727)
def universityEstablishmentLandAcreHundredths : Nat × Nat := (1000, 727)

theorem the_university_land_minima_change_in_both_stages :
    universityLetterLandAcreHundredths = universityEstablishmentLandAcreHundredths ∧
      universityLetterLandAcreHundredths ≠ universityOldLandAcreHundredths := by decide

def olderTenAcreBighaHundredths : Nat := 3025
def revisedTenAcreBighaHundredths : Nat := 3000

theorem ten_acres_has_two_different_printed_bigha_equivalences :
    olderTenAcreBighaHundredths - revisedTenAcreBighaHundredths = 25 := by decide

def oldUniversityBuiltUpSqM : Nat := 10000
def revisedUniversityBuiltUpSqM : Nat := 8000
def universityLetterStageMonths : Nat := 24

theorem the_university_building_area_changes_with_the_letter_stage_period_retained :
    oldUniversityBuiltUpSqM - revisedUniversityBuiltUpSqM = 2000 ∧
      universityLetterStageMonths = 24 := by decide

def day2025 (month day : Nat) : Nat :=
  (([31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31] : List Nat).take (month - 1)).sum + day

def courseRestrictionNamedDay : Nat := day2025 4 1
def courseRestrictionGazetteDay : Nat := day2025 6 20

theorem university_course_restriction_names_a_day_80_days_before_its_gazette :
    courseRestrictionGazetteDay - courseRestrictionNamedDay = 80 ∧
      courseRestrictionNamedDay < courseRestrictionGazetteDay := by decide

def regionalAreaDeclared (areaNotice : Bool) : Bool := areaNotice
def regionalAuthorityConstituted (areaNotice authorityNotice : Bool) : Bool :=
  areaNotice && authorityNotice

theorem declaring_a_regional_area_does_not_supply_the_constituting_notice :
    regionalAreaDeclared true = true ∧ regionalAuthorityConstituted true false = false ∧
      regionalAuthorityConstituted true true = true := by decide

inductive RelevantPlan where
  | master | regional | other
  deriving DecidableEq, BEq

def oldLandRestrictionPlans : List RelevantPlan := [.master, .other]
def newLandRestrictionPlans : List RelevantPlan := [.regional, .other]

theorem the_planning_restriction_names_the_regional_plan_and_retains_the_other_plan_branch :
    oldLandRestrictionPlans.contains .master = true ∧
      newLandRestrictionPlans.contains .regional = true ∧
      newLandRestrictionPlans.contains .other = true := by decide

inductive PlanDecisionOffice where
  | government | authority
  deriving DecidableEq

def masterPlanFinalAdoption : PlanDecisionOffice := .government
def regionalPlanFinalPreparation : PlanDecisionOffice := .authority
def regionalDisputeDecision : PlanDecisionOffice := .government

theorem the_regional_final_preparation_and_dispute_stages_name_different_offices :
    regionalPlanFinalPreparation ≠ masterPlanFinalAdoption ∧
      regionalPlanFinalPreparation ≠ regionalDisputeDecision := by decide

def planExtensionRecorded (expired replacementNotified extensionNotice : Bool) : Bool :=
  expired && !replacementNotified && extensionNotice

theorem expiry_without_a_replacement_does_not_supply_the_extension_notification :
    planExtensionRecorded true false false = false ∧
      planExtensionRecorded true false true = true ∧
      planExtensionRecorded true true true = false := by decide

def masterPlanStatuteCitedId : Nat × Nat := (1959, 9)
def masterPlanStatutePrintedId : Nat × Nat := (1960, 2)
def masterPlanTitleYear : Nat := 1959

theorem land_act_master_plan_reference_uses_a_different_act_identifier :
    masterPlanStatuteCitedId ≠ masterPlanStatutePrintedId ∧
      masterPlanStatuteCitedId.1 = masterPlanTitleYear := by decide

def land2024InstructionTarget : Nat := 8
def land2024ReplacementHeading : Nat := 2

theorem the_2024_reclassification_substitution_prints_two_different_subsection_numbers :
    land2024InstructionTarget ≠ land2024ReplacementHeading := by decide

def landSectionFourUnderWholeSectionReading (fallsUnderV : Bool) : Bool :=
  !fallsUnderV

def landNewSectionFourPaymentRoute (fallsUnderV : Bool) : Bool :=
  fallsUnderV

theorem the_whole_section_exclusion_reaches_the_class_named_in_the_new_payment_route :
    landSectionFourUnderWholeSectionReading true = false ∧
      landNewSectionFourPaymentRoute true = true := by decide

def landEffectDay (paid filed : Option Nat) : Option Nat :=
  if paid.isSome && filed.isSome then paid else none

theorem reclassification_effect_uses_payment_date_after_both_actions_are_supplied :
    landEffectDay (some 7) (some 11) = some 7 ∧
      landEffectDay (some 7) none = none ∧
      landEffectDay none (some 11) = none := ⟨rfl, rfl, rfl⟩

def landTransitionPendingSection : Nat := 4
def landOldApplicationSection : Nat := 5
def landPendingPremiumDays : Nat := 60

theorem the_land_transition_refers_to_a_different_section_from_the_old_application_clause :
    landTransitionPendingSection ≠ landOldApplicationSection ∧
      landPendingPremiumDays = 60 := by decide

def landOwnerInitialYears : Nat := 3
def landTransfereeInitialYears : Nat := 5
def landAmendedProvisoInitialYears : Nat := 5
def landAmendedOuterYears : Nat := 7

theorem the_ninth_line_replacement_can_leave_the_earlier_owner_period_in_place :
    landOwnerInitialYears ≠ landTransfereeInitialYears ∧
      landAmendedProvisoInitialYears = landTransfereeInitialYears ∧
      landAmendedOuterYears - landAmendedProvisoInitialYears = 2 := by decide

def landSanctionPrintedPeriods : List Nat := [3, 5]

theorem the_reclassification_sanction_still_lists_the_former_outer_period :
    landSanctionPrintedPeriods.contains 5 = true ∧
      landSanctionPrintedPeriods.contains landAmendedOuterYears = false := by decide

def landFalseDeclarationEarlierStatute : Option Nat := none
def landFalseDeclarationNamedCriminalAct : Nat × Nat := (2023, 45)

theorem the_false_declaration_clause_leaves_one_prosecution_reference_unfilled :
    landFalseDeclarationEarlierStatute = none ∧
      landFalseDeclarationNamedCriminalAct = (2023, 45) := by decide

def oldCinemaSectionFourAppeal : Bool := false
def newCinemaSectionFourAppeal : Bool := true
def oldCinemaSectionFourReview : Bool := true
def newCinemaSectionFourReview : Bool := false

theorem the_cinema_amendment_switches_section_four_from_special_review_to_general_appeal :
    oldCinemaSectionFourAppeal = false ∧ newCinemaSectionFourAppeal = true ∧
      oldCinemaSectionFourReview = true ∧ newCinemaSectionFourReview = false := by decide

def cinemaLicenceAppealEnd (orderDay copyDays : Nat) : Nat := orderDay + 30 + copyDays
def cinemaPenaltyAppealEnd (received : Nat) : Nat := received + 30

theorem the_cinema_appeals_share_a_nominal_period_but_use_different_clocks :
    cinemaLicenceAppealEnd 1 2 = 33 ∧
      cinemaPenaltyAppealEnd 6 = 36 ∧ cinemaLicenceAppealEnd 1 2 ≠ cinemaPenaltyAppealEnd 6 := by decide

def cinemaAdjudicationSubsection : Nat := 1
def cinemaAppealSubsection : Nat := 2
def cinemaRecoverySubsections : List Nat := [1, 2]

theorem the_retained_cinema_recovery_clause_names_the_appeal_subsection :
    cinemaRecoverySubsections.contains cinemaAdjudicationSubsection = true ∧
      cinemaRecoverySubsections.contains cinemaAppealSubsection = true ∧
      cinemaAppealSubsection ≠ cinemaAdjudicationSubsection := by decide

end IndiaAssamJanVishwas2026
