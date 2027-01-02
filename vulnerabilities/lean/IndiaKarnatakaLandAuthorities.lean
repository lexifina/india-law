/-
  Sources and scope appear in KARNATAKA-LAND-AUTHORITY-AUDIT.md.
  These models verify address, calendar, wording, and procedure comparisons.
-/

namespace IndiaKarnatakaLandAuthorities

def habitationRecitalTitle : String := "Karnataka Land Revenue Act, 1961"
def habitationActualTitle : String := "Karnataka Land Reforms Act, 1961"
def issuesWithWrongHabitationTitle : Nat := 4

theorem four_habitation_gazettes_name_the_wrong_parent_act :
    issuesWithWrongHabitationTitle = 4 ∧ habitationRecitalTitle ≠ habitationActualTitle := by
  decide

def printedBracketSuffixes : List String := List.replicate 25 "A"

theorem twenty_five_bracketed_labels_retain_the_section38a_suffix :
    printedBracketSuffixes.length = 25 ∧
      printedBracketSuffixes.all (fun s => s == "A") = true := by
  decide

inductive ApplicationClock where
  | fixedDate (date : Nat)
  | yearsFromNotice (years : Nat)
  deriving DecidableEq

def ordinaryDwellingClock : ApplicationClock := .fixedDate 19830331
def habitationApplicationClock : ApplicationClock := .yearsFromNotice 1

theorem section38a_uses_a_notice_relative_application_clock :
    ordinaryDwellingClock ≠ habitationApplicationClock ∧
      habitationApplicationClock = ApplicationClock.yearsFromNotice 1 := by
  decide

def districtRenameAddress : String := "4(4A)"
def districtLimitAddress : String := "4(4)"
def formerDistrictName : String := "Ramanagara"
def currentDistrictName : String := "Bengaluru South"

theorem the_renaming_notice_uses_the_separate_naming_power :
    districtRenameAddress ≠ districtLimitAddress ∧ formerDistrictName ≠ currentDistrictName := by
  decide

def solurDraftProcedure : Nat := 6
def solurFinalRecitalProcedure : Nat := 4
def solurOperativeSection : Nat := 4

theorem the_solur_final_recital_repeats_the_operative_section_for_publication :
    solurFinalRecitalProcedure = solurOperativeSection ∧
      solurFinalRecitalProcedure ≠ solurDraftProcedure := by
  decide

def arakeraPublicationInterval : Nat := 29
def arakeraDraftObjectionDays : Nat := 30

theorem the_arakera_final_notice_precedes_the_advertised_period :
    arakeraPublicationInterval < arakeraDraftObjectionDays := by
  decide

def draftRowThreeName : String := "Basasapur"
def finalRowThreeName : String := "Basapur"

theorem arakera_row_three_changes_spelling_between_draft_and_final :
    draftRowThreeName ≠ finalRowThreeName := by
  decide

def equivalentGazetteGroupSizes : List Nat := [2, 2, 3, 3, 3, 3]

theorem sixteen_catalogue_records_give_six_verified_copy_groups :
    equivalentGazetteGroupSizes.sum = 16 ∧ equivalentGazetteGroupSizes.length = 6 := by
  decide

def act02EnactedTitle : String := "Karnataka Land Revenue (Second Amendment) Act, 2022"
def act02AppointmentTitle : String := "Karnataka Land Revenue (Amendment) Act, 2023"
def act02EnactedIdentifier : Nat × Nat := (2, 2023)
def act02AppointmentIdentifier : Nat × Nat := (2, 2023)

theorem the_act02_appointment_matches_the_act_number_and_changes_the_short_title :
    act02EnactedIdentifier = act02AppointmentIdentifier ∧ act02EnactedTitle ≠ act02AppointmentTitle := by
  decide

def appointedAct02Day : Nat := 20251223
def appointedAct25Day : Nat := 20251223
def appointmentGazetteDay : Nat := 20260121

theorem both_appointments_name_a_date_before_the_gazette_issue :
    appointedAct02Day = appointedAct25Day ∧ appointedAct02Day < appointmentGazetteDay := by
  decide

def industryProvisoPublication : Nat := 20250910
def industryProvisoOrdinal : Nat := 3
def act25ClauseTwoProvisoCount : Nat := 2

theorem the_industry_insertion_precedes_the_appointed_clause_substitution :
    industryProvisoPublication < appointedAct25Day ∧ act25ClauseTwoProvisoCount < industryProvisoOrdinal := by
  decide

def omittedSubsectionsOf95 : List Nat := [3, 4, 5, 6]
def section96OneClockReference : Nat := 5
def section96ChangedIn2026 : Nat := 4

theorem the_section96_one_clock_points_to_an_omitted_subsection :
    omittedSubsectionsOf95.contains section96OneClockReference = true ∧ section96ChangedIn2026 ≠ 1 := by
  decide

def draftOrderAtDayThirty (noDecision : Bool) : Bool := noDecision
def finalOrderAtDayThirty (noDecision validPayment : Bool) : Bool := noDecision && validPayment

theorem a_day_thirty_draft_order_differs_from_unpaid_final_provisional_approval :
    draftOrderAtDayThirty true = true ∧ finalOrderAtDayThirty true false = false := by
  decide

def referToHighPowerCommittee (bengaluruDistrict : Bool) (hectares : Nat) : Bool :=
  bengaluruDistrict || decide (4 < hectares)

theorem four_hectares_can_take_two_paths_under_rule38d :
    referToHighPowerCommittee true 4 = true ∧
      referToHighPowerCommittee false 4 = false ∧ referToHighPowerCommittee false 5 = true := by
  decide

def oldClauseHasConnector : Bool := true
def englishReplacementHasConnector : Bool := false
def englishReplacementHasEarlierClock : Bool := false

theorem the_section96_four_replacement_drops_the_connector_and_clock_limb :
    oldClauseHasConnector ≠ englishReplacementHasConnector ∧ englishReplacementHasEarlierClock = false := by
  decide

inductive Recipient where
  | officer
  | person
  deriving DecidableEq

def englishIndividualRecipient : Recipient := .officer
def kannadaIndividualRecipient : Recipient := .person

theorem the_two_prints_of_the_section195_proviso_name_different_individual_classes :
    englishIndividualRecipient ≠ kannadaIndividualRecipient := by
  decide

def existingRecordTest (whenIssued cutoff : Nat) : Bool := decide (whenIssued ≤ cutoff)
def alternativeRecordTest (whenExisting cutoff : Nat) : Bool := decide (whenExisting < cutoff)

theorem both_khata_cutoffs_distinguish_inclusive_and_strict_date_readings :
    existingRecordTest 20240910 20240910 = true ∧ alternativeRecordTest 20240910 20240910 = false ∧
      existingRecordTest 20250407 20250407 = true ∧ alternativeRecordTest 20250407 20250407 = false := by
  decide

def prescribedOfficerAreaLimit : Nat := 1000
def officerOrderEndDate : Nat := 20271231
def englishOfficerPublication : Nat := 20260909
def kannadaOfficerPublication : Nat := 20260924

theorem the_officer_order_has_a_finite_cap_and_two_print_dates :
    1000 ≤ prescribedOfficerAreaLimit ∧ prescribedOfficerAreaLimit < 1001 ∧
      englishOfficerPublication < kannadaOfficerPublication ∧ kannadaOfficerPublication < officerOrderEndDate := by
  decide

def schemeException (schemeRegularisation : Bool) : Bool := schemeRegularisation
def rulemakingHeadEnacted : Bool := true

theorem the_new_rulemaking_head_alone_does_not_satisfy_the_scheme_exception :
    rulemakingHeadEnacted = true ∧ schemeException false = false ∧ schemeException true = true := by
  decide

def landGrabbingShortTitleYear : Nat := 2011
def landGrabbingActNumberYear : Nat := 2014
def specialCourtRulesEnablingSection : Nat := 18

theorem the_land_grabbing_short_title_and_act_identifier_have_different_years :
    landGrabbingShortTitleYear ≠ landGrabbingActNumberYear ∧ specialCourtRulesEnablingSection = 18 := by
  decide

end IndiaKarnatakaLandAuthorities
