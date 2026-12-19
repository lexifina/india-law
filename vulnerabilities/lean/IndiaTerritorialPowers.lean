/-
  TERRITORIAL-POWERS-AUTHORITY-AUDIT.md records the statutory readings.
  Dates use YYYYMMDD. The predicates use the stated conditions as inputs.
-/

namespace IndiaTerritorialPowers

def haryana1973ActNumber : Nat × Nat := (24, 1973)
def haryanaCorporationActNumber : Nat × Nat := (16, 1994)
def septemberTaxRecitalNumber : Nat × Nat := (24, 1973)
def novemberTaxRecitalNumber : Nat × Nat := (24, 1973)
def haryana1973ActTitle : String := "Haryana Municipal Act"
def haryanaCorporationActTitle : String := "Haryana Municipal Corporation Act"
def haryanaTaxRecitalTitle : String := "Haryana Municipal Corporation Act"
def haryana1973ExemptionSection : Nat := 84
def haryanaCorporationExemptionSection : Nat := 149
def haryanaTaxRecitalSection : Nat := 84

theorem haryana_tax_notices_give_the_municipal_act_number_with_the_corporation_title :
    septemberTaxRecitalNumber = haryana1973ActNumber ∧
      novemberTaxRecitalNumber = haryana1973ActNumber ∧
      septemberTaxRecitalNumber ≠ haryanaCorporationActNumber ∧
      haryanaTaxRecitalTitle = haryanaCorporationActTitle ∧
      haryanaTaxRecitalTitle ≠ haryana1973ActTitle ∧
      haryanaTaxRecitalSection = haryana1973ExemptionSection ∧
      haryanaTaxRecitalSection ≠ haryanaCorporationExemptionSection := by
  decide

structure IndustrialApplication where
  punitiveActionInitiated : Bool
  submitted : Bool
  forwardedToCourt : Bool
  pendingInCourt : Bool
  finalDecisionDay : Option Nat

def section5AStay (application : IndustrialApplication) (day : Nat) : Prop :=
  application.punitiveActionInitiated = true ∧ application.submitted = true ∧
    application.forwardedToCourt = false ∧ application.pendingInCourt = false ∧
    ∀ decisionDay, application.finalDecisionDay = some decisionDay → day < decisionDay

def undecidedApplication : IndustrialApplication := ⟨true, true, false, false, none⟩

theorem the_industrial_stay_has_no_fixed_endpoint_in_the_undecided_case :
    ∀ daysAfterSubmission, section5AStay undecidedApplication daysAfterSubmission := by
  intro daysAfterSubmission
  refine ⟨rfl, rfl, rfl, rfl, ?_⟩
  intro decisionDay decision
  change (none : Option Nat) = some decisionDay at decision
  cases decision

def forwardedApplication : IndustrialApplication :=
  { undecidedApplication with forwardedToCourt := true }

def courtPendingApplication : IndustrialApplication :=
  { undecidedApplication with pendingInCourt := true }

theorem either_court_condition_excludes_the_modeled_industrial_stay :
    ∀ daysAfterSubmission,
      ¬ section5AStay forwardedApplication daysAfterSubmission ∧
      ¬ section5AStay courtPendingApplication daysAfterSubmission := by
  intro daysAfterSubmission
  exact ⟨fun stayed => Bool.noConfusion stayed.2.2.1,
    fun stayed => Bool.noConfusion stayed.2.2.2.1⟩

def haryanaCatalogueReference : String := "09/06/2026-4CII"
def haryanaPrintedHindiReference : String := "09/06/2025-4CII"
def haryanaPrintedEnglishReference : String := "09/06/2025-4CII"

theorem both_haryana_language_pages_disagree_with_the_catalogue_number :
    haryanaPrintedHindiReference = haryanaPrintedEnglishReference ∧
      haryanaCatalogueReference ≠ haryanaPrintedEnglishReference := by
  decide

def earlierOdishaPlanningActCeases
    (authorityConstituted : Bool) (withinJurisdiction : Bool) : Bool :=
  authorityConstituted && withinJurisdiction

def odishaAuthorityConstituted : Bool := true

theorem odisha_planning_cessation_requires_constitution_and_territorial_scope :
    earlierOdishaPlanningActCeases odishaAuthorityConstituted true = true ∧
      earlierOdishaPlanningActCeases odishaAuthorityConstituted false = false ∧
      earlierOdishaPlanningActCeases false true = false := by
  decide

inductive MarketPower where
  | constituteCommittee | directCommitteeToEstablishMarkets
  deriving DecidableEq

def telanganaSectionFourOne : MarketPower := .constituteCommittee
def telanganaSectionFourThree : MarketPower := .directCommitteeToEstablishMarkets

theorem telangana_constituting_a_committee_and_directing_it_use_distinct_powers :
    telanganaSectionFourOne = .constituteCommittee ∧
      telanganaSectionFourThree = .directCommitteeToEstablishMarkets ∧
      telanganaSectionFourOne ≠ telanganaSectionFourThree := by
  decide

def juneHomoeopathyGazetteDay : Nat := 20210629
def homoeopathySection58CommencementDay : Nat := 20210705
def homoeopathy1973ActRepealDay : Nat := 20210705
def homoeopathyCommencementNotice : Nat := 2693
def homoeopathyRepealNotice : Nat := 2695

theorem june_homoeopathy_schedule_notices_precede_the_separate_july_repeal :
    juneHomoeopathyGazetteDay < homoeopathy1973ActRepealDay ∧
      homoeopathySection58CommencementDay = homoeopathy1973ActRepealDay ∧
      homoeopathyCommencementNotice ≠ homoeopathyRepealNotice := by
  decide

end IndiaTerritorialPowers
