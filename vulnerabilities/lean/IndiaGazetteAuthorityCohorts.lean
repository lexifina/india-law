/-
  GAZETTE-AUTHORITY-COHORTS-AUDIT.md records the source readings and assumptions.
  Dates are Gregorian calendar labels encoded as YYYYMMDD. Section pairs use
  the containing section and subsection, with zero for a whole section.
-/

namespace IndiaGazetteAuthorityCohorts

def portActYear : Nat := 1963
def goaPrintedPortActYear : Nat := 1964
def portPublicationSubsections : List String := ["1", "2"]
def goaPrintedSubsection : String := "J"

theorem goa_berth_notice_uses_the_wrong_year_and_subsection :
    goaPrintedPortActYear ≠ portActYear ∧
      portPublicationSubsections.contains goaPrintedSubsection = false := by
  decide

inductive PortAdjudicator where
  | tariffAuthority
  | adjudicatoryBoard
  deriving DecidableEq

def majorPortRepealDay : Nat := 20211103
def newPortBoardDay : Nat := 20250813

def portAdjudicator (day : Nat) : PortAdjudicator :=
  if day < newPortBoardDay then .tariffAuthority else .adjudicatoryBoard

theorem tariff_authority_handover_is_later_than_repeal :
    majorPortRepealDay < newPortBoardDay ∧
      portAdjudicator majorPortRepealDay = .tariffAuthority ∧
      portAdjudicator newPortBoardDay = .adjudicatoryBoard := by
  decide

def portGuidelineSaved (inForce consistent : Bool) : Bool :=
  inForce && consistent

def portBoardSetsTariffs : Bool := false

theorem historical_port_guidelines_need_both_savings_conditions :
    portGuidelineSaved true true = true ∧
      portGuidelineSaved false true = false ∧ portGuidelineSaved true false = false ∧
      portBoardSetsTariffs = false := by
  decide

def centralExciseNumber : Nat := 1
def englishDrawbackRecitalNumber : Nat := 11

theorem drawback_gazette_prints_a_different_excise_act_number :
    englishDrawbackRecitalNumber ≠ centralExciseNumber := by
  decide

def exciseSettlementCutoff : Nat := 20250401

def applicationEligibleForInterimBoard (filed : Nat) (admittedAndUndecided : Bool) : Bool :=
  decide (filed < exciseSettlementCutoff) && admittedAndUndecided

theorem interim_excise_board_route_requires_a_pre_cutoff_pending_application :
    applicationEligibleForInterimBoard 20250331 true = true ∧
      applicationEligibleForInterimBoard 20250401 true = false ∧
      applicationEligibleForInterimBoard 20250331 false = false := by
  decide

def pensionOlderAdjudicationPowers : List (Nat × Nat) := [(28, 0)]
def pensionUpdatedAdjudicationPowers : List (Nat × Nat) := [(16, 7), (28, 0)]
def pensionUpdatedRegulationPowers : List (Nat × Nat) := [(16, 7), (28, 0)]

theorem pension_later_act_text_and_regulations_both_add_section_16_7 :
    pensionUpdatedAdjudicationPowers = pensionUpdatedRegulationPowers ∧
      pensionOlderAdjudicationPowers.contains (16, 7) = false ∧
      pensionUpdatedAdjudicationPowers.contains (16, 7) = true ∧
      pensionUpdatedAdjudicationPowers.contains (28, 0) = true := by
  decide

inductive StampGovernment where
  | central
  | state
  deriving DecidableEq

def stampRemissionGovernment (coveredByCentralLimb : Bool) : StampGovernment :=
  if coveredByCentralLimb then .central else .state

theorem stamp_remission_depends_on_the_statutory_allocation :
    stampRemissionGovernment true = .central ∧
      stampRemissionGovernment false = .state := by
  decide

def nursingTransitionSubsectionsCommenced : List Nat := [5]
def nursingEnactmentAnniversary : Nat := 20240812
def laterCouncilNotice : Nat := 20260717

theorem nursing_compensation_clock_and_repeal_have_separate_triggers :
    nursingTransitionSubsectionsCommenced.contains 5 = true ∧
      nursingTransitionSubsectionsCommenced.contains 1 = false ∧
      nursingEnactmentAnniversary < laterCouncilNotice := by
  decide

def nursingNamedConsultationGroups : List String := ["dental professionals", "resident dentists"]

theorem nursing_rule_explicitly_names_dental_consultation_groups :
    nursingNamedConsultationGroups = ["dental professionals", "resident dentists"] := by
  decide

def nursingLeaveSubruleLabels : List Nat := [1, 1, 2]

theorem nursing_leave_rule_repeats_subrule_one :
    nursingLeaveSubruleLabels = [1, 1, 2] ∧ nursingLeaveSubruleLabels ≠ [1, 2, 3] := by
  decide

inductive NursingOrderDisposition where
  | withdrawal
  | registrationLimitedToState
  deriving DecidableEq

def punjabNursingOrder : NursingOrderDisposition := .withdrawal
def jharkhandNursingOrder : NursingOrderDisposition := .registrationLimitedToState
def stateInstitutionDisposition : NursingOrderDisposition := .registrationLimitedToState

theorem nursing_state_recognition_limitation_differs_from_printed_withdrawal :
    jharkhandNursingOrder = stateInstitutionDisposition ∧
      punjabNursingOrder ≠ stateInstitutionDisposition := by
  decide

def nursingBusinessRegulationsAsPublished : Nat × String := (1945, "13(1)")
def nursingBusinessGoverningAct : Nat × String := (1947, "8(2)(a)")
def nursingActNumber : Nat := 48
def correctedNursingRegulationsActNumber : Nat := 47

theorem nursing_business_regulations_use_the_wrong_act_year_and_election_locator :
    nursingBusinessRegulationsAsPublished.1 ≠ nursingBusinessGoverningAct.1 ∧
      nursingBusinessRegulationsAsPublished.2 ≠ nursingBusinessGoverningAct.2 ∧
      correctedNursingRegulationsActNumber ≠ nursingActNumber := by
  decide

def karnatakaServicesShortTitleYear : Nat := 1978
def karnatakaServicesActNumber : Nat × Nat := (14, 1990)
def karnatakaGazetteRecitalNumber : Nat × Nat := (14, 1980)

theorem karnataka_recitals_mismatch_the_enactment_year :
    karnatakaServicesShortTitleYear = 1978 ∧
      karnatakaServicesActNumber.1 = karnatakaGazetteRecitalNumber.1 ∧
      karnatakaServicesActNumber.2 ≠ karnatakaGazetteRecitalNumber.2 := by
  decide

def karnatakaEarlierObjectionDays : Nat := 30

def karnatakaAmendedObjectionDays (onlyNumberOrNatureOfPosts : Bool) : Option Nat :=
  if onlyNumberOrNatureOfPosts then none else some 15

theorem karnataka_rulemaking_reduces_the_default_period_and_has_a_narrow_exception :
    karnatakaEarlierObjectionDays = 30 ∧ karnatakaAmendedObjectionDays false = some 15 ∧
      karnatakaAmendedObjectionDays true = none := by
  decide

def services1971ExtractedActNumber : Nat := 81
def services1971GazetteActNumber : Nat := 61
def services1995EnglishSubsection : String := "i"
def services1995HindiSubsection : String := "1"

theorem all_india_services_notice_errors_differ_between_ocr_and_bilingual_print :
    services1971ExtractedActNumber ≠ services1971GazetteActNumber ∧
      services1971GazetteActNumber = 61 ∧ services1995EnglishSubsection ≠ services1995HindiSubsection ∧
      services1995HindiSubsection = "1" := by
  decide

def mineralsFactorsRule : Nat := 5
def mineralsPrintedFactorsLocator : Nat := 6
def mineralsSummaryDisposalRule : Nat := 6

theorem mining_penalty_rule_points_at_summary_disposal_for_the_factors :
    mineralsPrintedFactorsLocator = mineralsSummaryDisposalRule ∧
      mineralsPrintedFactorsLocator ≠ mineralsFactorsRule := by
  decide

def mineralTrustPrincipalActYear : Nat := 1957
def mineralTrustPrintedActYear : Nat := 2025
def mineralTrustReplacementRate : Nat := 3

theorem mineral_trust_accounting_text_uses_the_new_rate_and_the_wrong_parent :
    mineralTrustReplacementRate = 3 ∧ mineralTrustPrintedActYear ≠ mineralTrustPrincipalActYear := by
  decide

def mineralsReservationSubsectionHasClauseA : Bool := false
def sailOpeningCitesClauseA : Bool := true
def sailOperativeCitation : String := "17A(1A)"

theorem steel_reservation_opening_adds_a_clause_absent_from_the_subsection :
    sailOpeningCitesClauseA = true ∧ mineralsReservationSubsectionHasClauseA = false ∧
      sailOperativeCitation = "17A(1A)" := by
  decide

def forestReservationSubsections : List String := ["1", "2"]
def jamunaliaHistoricSubsection : String := "f"
def jamunaliaLaterSubsection : String := "f"

theorem odisha_forest_recital_carries_forward_an_unknown_subsection :
    jamunaliaHistoricSubsection = jamunaliaLaterSubsection ∧
      forestReservationSubsections.contains jamunaliaLaterSubsection = false := by
  decide

inductive NoticeStage where
  | draft
  | final
  deriving DecidableEq

def manikondaHeadingMentionsDraft : Bool := true
def manikondaOperativeStage : NoticeStage := .final

theorem manikonda_confirmation_makes_the_variation_despite_the_draft_label :
    manikondaHeadingMentionsDraft = true ∧ manikondaOperativeStage = .final := by
  decide

def punjabServiceRulesRecital : Nat × Nat := (38, 1)
def punjabServiceConditionsPower : Nat × Nat := (38, 2)

theorem punjab_recruitment_gazette_cites_the_constitution_of_services_limb :
    punjabServiceRulesRecital.1 = punjabServiceConditionsPower.1 ∧
      punjabServiceRulesRecital.2 ≠ punjabServiceConditionsPower.2 := by
  decide

def punjabConsultationDocument : NoticeStage := .draft
def punjabMetadataOperativeFromPublication : Bool := true

theorem punjab_consultation_draft_differs_from_its_snapshot_commencement_label :
    punjabConsultationDocument = .draft ∧ punjabMetadataOperativeFromPublication = true := by
  decide

def haryanaEnglishLocators : List String := ["200(viii)", "200(e)"]
def haryanaHindiLocator : String := "200(e)(viii)"

theorem haryana_english_recital_prints_a_disjunction_for_a_nested_locator :
    haryanaEnglishLocators.length = 2 ∧
      haryanaEnglishLocators.contains haryanaHindiLocator = false := by
  decide

def miningActYearInOcr : Nat := 1937
def miningActYearInGazette : Nat := 1957
def miningTitleInOcr : String := "Mines find Minerals"
def miningTitleInGazette : String := "Mines and Minerals"

theorem mining_commencement_images_correct_the_extracted_title_and_year :
    miningActYearInOcr ≠ miningActYearInGazette ∧ miningActYearInGazette = 1957 ∧
      miningTitleInOcr ≠ miningTitleInGazette := by
  decide

def exciseCommitteeLocatorInOcr : String := "113"
def exciseCommitteeLocatorInGazette : String := "1B"
def exciseCommitteeLocatorInAct : String := "1B"

theorem excise_committee_notice_image_matches_the_act_and_differs_from_ocr :
    exciseCommitteeLocatorInGazette = exciseCommitteeLocatorInAct ∧
      exciseCommitteeLocatorInGazette ≠ exciseCommitteeLocatorInOcr := by
  decide

end IndiaGazetteAuthorityCohorts
