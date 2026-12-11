/-
  SAVED-AUTHORITIES-AUDIT.md records the statutory readings and inputs.
  Dates use YYYYMMDD. Calendar boundaries are supplied explicitly.
-/

namespace IndiaSavedAuthorities

def dentalStaffProvisionCommencement : Nat := 20240229
def firstAnniversaryFebruaryReading : Nat := 20250228
def firstAnniversaryMarchReading : Nat := 20250301
def dentalCouncilDissolutionDay : Nat := 20260319
def dentalStaffRuleUsesStatutoryPeriod : Bool := true

theorem the_dental_staff_year_finishes_before_dissolution_on_both_calendar_readings :
    dentalStaffProvisionCommencement < firstAnniversaryFebruaryReading ∧
      firstAnniversaryFebruaryReading < dentalCouncilDissolutionDay ∧
      firstAnniversaryMarchReading < dentalCouncilDissolutionDay ∧
      dentalStaffRuleUsesStatutoryPeriod = true := by
  decide

def dentalRulemakingCommencement : Nat := 20240229
def dentalRulesGazetteDay : Nat := 20240313
def dentalLayingProvisionCommencement : Nat := 20260319

theorem the_first_dental_rules_follow_rulemaking_commencement_and_precede_section55 :
    dentalRulemakingCommencement < dentalRulesGazetteDay ∧
      dentalRulesGazetteDay < dentalLayingProvisionCommencement := by
  decide

def dentalDifficultyProvisionCommencement : Nat := 20260319
def twoYearsFromEarlyDentalPhase : Nat := 20260301
def twoYearsFromDentalDifficultyProvision : Nat := 20280319
def exampleDentalOrderDay : Nat := 20270319

theorem the_dental_difficulty_power_has_a_provision_specific_clock :
    dentalStaffProvisionCommencement < dentalDifficultyProvisionCommencement ∧
      twoYearsFromEarlyDentalPhase < exampleDentalOrderDay ∧
      dentalDifficultyProvisionCommencement ≤ exampleDentalOrderDay ∧
      exampleDentalOrderDay < twoYearsFromDentalDifficultyProvision := by
  decide

def dentalIndividualSavingCommencement : Nat := 20260319
def exampleDentalLicenceIssueDay : Nat := 20250529
def exampleDentalLicenceExpiryDay : Nat := 20270529

def exampleDentalLicenceInForceAt (day : Nat) : Prop :=
  exampleDentalLicenceIssueDay ≤ day ∧ day < exampleDentalLicenceExpiryDay

theorem a_licence_issued_between_the_dental_phases_can_meet_the_later_saving :
    ¬ exampleDentalLicenceInForceAt dentalStaffProvisionCommencement ∧
      exampleDentalLicenceInForceAt dentalIndividualSavingCommencement := by
  unfold exampleDentalLicenceInForceAt
  decide

def haryanaEngineersEarlierOrderDay : Nat := 19860507
def haryanaEngineersCatalogueEffectiveDay : Nat := 19860507
def haryanaEngineersGazetteDay : Nat := 20190419
def haryanaEngineersOperativeWording : String := "with immediate effect"

theorem haryana_engineers_metadata_uses_the_prior_order_day :
    haryanaEngineersCatalogueEffectiveDay = haryanaEngineersEarlierOrderDay ∧
      haryanaEngineersEarlierOrderDay < haryanaEngineersGazetteDay ∧
      haryanaEngineersOperativeWording = "with immediate effect" := by
  decide

inductive ElectricityActors where
  | board | governor
  deriving DecidableEq

def section79Regulator : ElectricityActors := .board
def haryanaNoticeIssuer : ElectricityActors := .governor
def electricitySupplyActRepealYear : Nat := 2003
def haryanaNoticeYear : Nat := 2019

theorem haryana_engineers_notice_names_a_repealed_power_of_a_different_actor :
    section79Regulator ≠ haryanaNoticeIssuer ∧
      electricitySupplyActRepealYear < haryanaNoticeYear := by
  decide

def haryanaElectricityReformIdentifier : Nat × Nat := (10, 1998)
def haryanaScheduledElectricityIdentifier : Nat × Nat := (10, 1998)
def electricitySupplyActIdentifier : Nat × Nat := (54, 1948)
def scheduledElectricityProvisionContinues (consistent : Bool) : Bool := consistent
def exampleScheduledProvisionConsistent : Bool := true

theorem the_scheduled_haryana_act_has_a_distinct_conditional_saving :
    haryanaElectricityReformIdentifier = haryanaScheduledElectricityIdentifier ∧
      haryanaScheduledElectricityIdentifier ≠ electricitySupplyActIdentifier ∧
      scheduledElectricityProvisionContinues exampleScheduledProvisionConsistent = true ∧
      scheduledElectricityProvisionContinues false = false := by
  decide

def originalRuralGuaranteeShortTitle : String := "National Rural Employment Guarantee Act"
def amendedRuralGuaranteeShortTitle : String := "Mahatma Gandhi National Rural Employment Guarantee Act"
def ruralGuaranteeShortTitleDeemedDay : Nat := 20091002
def ruralGuaranteeShortTitleAssentDay : Nat := 20091231

theorem the_rural_guarantee_amendment_backdates_the_change_to_the_short_title :
    originalRuralGuaranteeShortTitle ≠ amendedRuralGuaranteeShortTitle ∧
      ruralGuaranteeShortTitleDeemedDay < ruralGuaranteeShortTitleAssentDay := by
  decide

inductive RuleReferenceRole where
  | operativeSource | identifiesEarlierRule
  deriving DecidableEq

def centralSafetyRulemakingActYear : Nat := 2020
def citedBuildingWorkersActYear : Nat := 1996
def section62RoleInSafetyRules : RuleReferenceRole := .identifiesEarlierRule

theorem the_may_2026_section62_reference_identifies_the_earlier_rules :
    centralSafetyRulemakingActYear ≠ citedBuildingWorkersActYear ∧
      section62RoleInSafetyRules = .identifiesEarlierRule ∧
      section62RoleInSafetyRules ≠ .operativeSource := by
  decide

def planningActShortTitleYear : Nat := 1971
def planningActNumberYear : Nat := 1972
def planningRecitalGroups : List (Nat × Nat) :=
  [(1, 1971), (1, 1971), (1, 1971), (1, 1971), (1, 1971), (4, 1971), (1, 1971)]

theorem the_ten_planning_recitals_use_the_short_title_year_in_the_act_number :
    planningRecitalGroups.length = 7 ∧
      (planningRecitalGroups.map Prod.fst).sum = 10 ∧
      planningRecitalGroups.all (fun group => group.2 == planningActShortTitleYear) = true ∧
      planningActShortTitleYear ≠ planningActNumberYear := by
  decide

def waterActPrintedAuditorAddress : Nat × Nat := (1956, 226)
def earlierCompanyAuditorAddress : Nat × Nat := (1956, 226)
def currentCompanyAuditorAddress : Nat × Nat := (2013, 141)
def earlierCompaniesActRepealed : Bool := true

theorem the_water_act_auditor_reference_uses_the_earlier_companies_act_address :
    waterActPrintedAuditorAddress = earlierCompanyAuditorAddress ∧
      waterActPrintedAuditorAddress ≠ currentCompanyAuditorAddress ∧
      earlierCompaniesActRepealed = true := by
  decide

end IndiaSavedAuthorities
