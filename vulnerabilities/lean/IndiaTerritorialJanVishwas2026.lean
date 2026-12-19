/-!
The source review supplies the published dates, amendment instructions and
provision labels. The examples compare the consequences of those inputs.
-/

namespace IndiaTerritorialJanVishwas2026

inductive RangeBase where
  | minimum
  | maximum
  deriving DecidableEq

def ladakhRangeBase : RangeBase := .maximum
def siblingRangeBase : RangeBase := .minimum

def rangeIncrease (mode : RangeBase) (minimum maximum : Nat) : Nat :=
  match mode with
  | .minimum => minimum / 10
  | .maximum => maximum / 10

theorem ladakh_uses_the_maximum_for_a_range_where_its_siblings_use_the_minimum :
    ladakhRangeBase ≠ siblingRangeBase ∧
      rangeIncrease ladakhRangeBase 5000 25000 = 2500 ∧
      rangeIncrease siblingRangeBase 5000 25000 = 500 := by decide

def amendmentCommenced (appointments : List (Nat × Nat)) (item queryDay : Nat) : Bool :=
  appointments.any fun (appointedItem, firstDay) =>
    appointedItem == item && decide (firstDay ≤ queryDay)

def exampleAppointments : List (Nat × Nat) := [(1, 10), (2, 20)]

theorem publication_and_one_scheduled_appointment_do_not_start_every_amendment :
    amendmentCommenced [] 1 10 = false ∧
      amendmentCommenced exampleAppointments 1 15 = true ∧
      amendmentCommenced exampleAppointments 2 15 = false ∧
      amendmentCommenced exampleAppointments 2 20 = true := by decide

def wholeRepealsByTerritory : List Nat := [5, 2, 0, 3]
def savingsProtectEarlierMatter (includedEarlierMatter : Bool) : Bool := includedEarlierMatter

theorem the_four_schedules_order_ten_whole_repeals_subject_to_savings :
    wholeRepealsByTerritory.sum = 10 ∧
      savingsProtectEarlierMatter true = true ∧ savingsProtectEarlierMatter false = false := by decide

def municipalAppealExistingClauses : List Char := ['a', 'b', 'c']
def municipalAppealPrintedPredecessor : Char := 'c'
def municipalAppealExtractedPredecessor : Char := 'F'
def municipalPenaltyAppealClause : Char := 'd'

theorem municipal_penalty_appeal_follows_the_printed_clause_c :
    municipalAppealExistingClauses.contains municipalAppealPrintedPredecessor = true ∧
      municipalAppealExistingClauses.contains municipalAppealExtractedPredecessor = false ∧
      municipalPenaltyAppealClause = 'd' := by decide

inductive CriminalCode where
  | substantive
  | procedural
  deriving DecidableEq

def municipalSecurityNamedCode : CriminalCode := .substantive
def securityForGoodBehaviourCode : CriminalCode := .procedural

theorem the_municipal_security_clause_names_the_other_criminal_code :
    municipalSecurityNamedCode = .substantive ∧
      municipalSecurityNamedCode ≠ securityForGoodBehaviourCode := by decide

def municipalOldNuisanceExceptions : List Nat := [82, 83, 84]
def correspondingBnsExceptions : List Nat := [20, 21, 22]
def municipalPrintedBnsExceptions : List Nat := [20, 21]

theorem the_nuisance_substitution_leaves_section_twenty_two_out_of_its_list :
    municipalOldNuisanceExceptions.length = correspondingBnsExceptions.length ∧
      correspondingBnsExceptions.filter (fun address => !municipalPrintedBnsExceptions.contains address) = [22] :=
  by decide

def municipalPenaltyAppealSection : Nat := 244
def formerMunicipalSuspensionSection : Nat := 245
def municipalSuspensionProvisionRemains : Bool := false

theorem municipal_appeal_route_and_old_express_suspension_have_different_destinations :
    municipalPenaltyAppealSection ≠ formerMunicipalSuspensionSection ∧
      municipalSuspensionProvisionRemains = false := by decide

def oldGamblingForfeitureTrigger (conviction : Bool) : Bool := conviction
def newGamblingForfeitureTrigger (specifiedContravention : Bool) : Bool := specifiedContravention

theorem the_gambling_forfeiture_section_changes_its_stated_trigger :
    oldGamblingForfeitureTrigger false = false ∧
      newGamblingForfeitureTrigger true = true ∧ newGamblingForfeitureTrigger false = false := by decide

inductive ReturnWord where
  | severally
  | severely
  deriving DecidableEq

def gamblingOriginalReturnWord : ReturnWord := .severally
def gamblingAmendedReturnWord : ReturnWord := .severely

theorem the_amended_gambling_return_clause_changes_severally_to_severely :
    gamblingOriginalReturnWord = .severally ∧ gamblingAmendedReturnWord = .severely ∧
      gamblingOriginalReturnWord ≠ gamblingAmendedReturnWord := by decide

def previouslyOmittedRevenueSection : Nat := 120
def newlyOmittedRevenueSection : Nat := 120
def monsoonOmissionYear : Nat := 1969
def janVishwasOmissionYear : Nat := 2026

theorem the_lakshadweep_land_revenue_omission_repeats_the_1969_address :
    previouslyOmittedRevenueSection = newlyOmittedRevenueSection ∧
      monsoonOmissionYear < janVishwasOmissionYear := by decide

def lakshadweepWholeRepealIds : List (Nat × Nat) := [(1964, 8), (1969, 5), (1973, 2)]
def monsoonLimitationId : Nat × Nat := (1969, 1)

theorem the_repeal_list_keeps_the_monsoon_limitation_regulation_outside_it :
    lakshadweepWholeRepealIds.contains monsoonLimitationId = false ∧
      lakshadweepWholeRepealIds.contains (1969, 5) = true := by decide

def revenueOmittedCoordinate : Nat × Nat × Nat := (1965, 6, 120)
def cooperativesConductCoordinate : Nat × Nat × Nat := (2022, 4, 120)

theorem the_land_revenue_omission_and_cooperative_conduct_are_different_provisions :
    revenueOmittedCoordinate.2.2 = cooperativesConductCoordinate.2.2 ∧
      revenueOmittedCoordinate ≠ cooperativesConductCoordinate := by decide

def lakshadweepRetainedCriminalClauses : List Char := ['c', 'g', 'h', 'r', 'w']
def lakshadweepCivilJurisdictionClauses : List Char :=
  ['a', 'b', 'd', 'e', 'f', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 's', 't', 'u', 'v', 'x']
def lakshadweepPenaltyClauses : List Char :=
  ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l',
   'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x']

theorem lakshadweep_cooperative_registrar_list_matches_the_civil_clauses :
    lakshadweepPenaltyClauses.filter (fun label => !lakshadweepRetainedCriminalClauses.contains label) =
      lakshadweepCivilJurisdictionClauses := by decide

def lakshadweepDefacementAdjudicator : Nat := 11
def lakshadweepDefacementAppealTarget : Nat := 11
def lakshadweepDefacementBurdenSection : Nat := 6

theorem lakshadweep_defacement_amends_the_burden_and_points_appeals_to_the_new_adjudicator :
    lakshadweepDefacementBurdenSection = 6 ∧
      lakshadweepDefacementAppealTarget = lakshadweepDefacementAdjudicator := by decide

def dadraCooperativeNewAdjudicator : Nat := 130
def dadraCooperativeAppealList : List (Nat × Option Char) :=
  [(87, none), (96, none), (99, none), (130, some 'A')]
def dadraCooperativeAppealMonths : Nat := 2

theorem dadra_cooperative_tribunal_list_includes_the_inserted_adjudicator :
    dadraCooperativeAppealList.contains (dadraCooperativeNewAdjudicator, some 'A') = true ∧
      dadraCooperativeAppealMonths = 2 := by decide

def adaptedShopsCivilPenaltySubstitutions : List Nat := [29, 32]
def adaptedShopsSeriousAccidentSection : Nat := 30
def adaptedShopsAdjudicationAddress : Nat × Char := (32, 'A')
def adaptedShopsAppealTarget : Nat × Char := (32, 'A')

theorem dadra_shops_changes_civil_procedure_beside_the_retained_accident_section :
    adaptedShopsCivilPenaltySubstitutions.contains adaptedShopsSeriousAccidentSection = false ∧
      adaptedShopsAdjudicationAddress = adaptedShopsAppealTarget := by decide

end IndiaTerritorialJanVishwas2026
