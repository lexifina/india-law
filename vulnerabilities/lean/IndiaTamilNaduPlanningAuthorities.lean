/-
  TAMIL-NADU-PLANNING-AUTHORITY-AUDIT.md records the source readings and assumptions.
  Dates are Gregorian calendar labels encoded as YYYYMMDD, for comparisons only.
-/

namespace IndiaTamilNaduPlanningAuthorities

def gazettedPlanReferences : List Nat := [26, 28, 30]
def cagPlanReferences : List Nat := [36, 28, 30]

theorem cag_changes_the_first_reference_for_plan_modifications :
    gazettedPlanReferences = [26, 28, 30] ∧ cagPlanReferences = [36, 28, 30] ∧
      gazettedPlanReferences ≠ cagPlanReferences := by
  decide

def panchayatsYearInPlanningAct : Nat := 1958
def repealedPanchayatsTitleYear : Nat := 1958
def successorPanchayatsTitleYear : Nat := 1994

theorem section_35_names_the_repealed_panchayats_act :
    panchayatsYearInPlanningAct = repealedPanchayatsTitleYear ∧
      panchayatsYearInPlanningAct ≠ successorPanchayatsTitleYear := by
  decide

def octoberCommencement : Nat := 20251028
def octoberGazetteDate : Nat := 20251029
def commencementLocator : String × Nat := ("1", 2)
def portalLocator : String × Nat := ("47-A", 1)

theorem october_gazette_names_an_earlier_start_and_a_separate_portal_power :
    octoberCommencement < octoberGazetteDate ∧
      commencementLocator = ("1", 2) ∧ portalLocator = ("47-A", 1) ∧
      commencementLocator ≠ portalLocator := by
  decide

def fullTimePostsDescribedInBill : Nat := 2
def fullTimePostsRequiredByAmendingText : Nat := 0

theorem bill_describes_two_full_time_posts_where_amending_text_requires_none :
    fullTimePostsDescribedInBill = 2 ∧ fullTimePostsRequiredByAmendingText = 0 ∧
      fullTimePostsRequiredByAmendingText < fullTimePostsDescribedInBill := by
  decide

def savedLocalPermission (authorityEstablished previouslyGranted superseded : Bool) : Bool :=
  authorityEstablished && previouslyGranted && !superseded

theorem section_112a_saves_an_existing_permission_until_supersession :
    savedLocalPermission false true false = false ∧
      savedLocalPermission true true false = true ∧
      savedLocalPermission true true true = false := by
  decide

inductive ConcurrenceProcedure where
  | districtCollector
  | directorWithThreeNoObjections
  deriving DecidableEq

def wetLandProcedure (day : Nat) : ConcurrenceProcedure :=
  if day < 20261105 then .districtCollector else .directorWithThreeNoObjections

theorem wet_land_concurrence_changes_on_the_appointed_day :
    wetLandProcedure 20261104 = .districtCollector ∧
      wetLandProcedure 20261105 = .directorWithThreeNoObjections := by
  decide

def dryLandAutomaticNoObjectionDays (day : Nat) : Option Nat :=
  if 20260803 ≤ day then none
  else if 20251105 ≤ day then some 21
  else some 30

theorem dry_land_rule_shortens_then_removes_the_automatic_clock :
    dryLandAutomaticNoObjectionDays 20250328 = some 30 ∧
      dryLandAutomaticNoObjectionDays 20251105 = some 21 ∧
      dryLandAutomaticNoObjectionDays 20260803 = none := by
  decide

inductive BuildingRuleChoice where
  | oldRules
  | applicantChoice
  | newRules
  deriving DecidableEq

def finalBuildingRule (receivedFromNotification demandSentBeforeNotification : Bool) :
    BuildingRuleChoice :=
  if receivedFromNotification then .newRules
  else if demandSentBeforeNotification then .oldRules
  else .applicantChoice

theorem final_building_transition_gives_pending_applicants_different_options :
    finalBuildingRule false true = .oldRules ∧
      finalBuildingRule false false = .applicantChoice ∧
      finalBuildingRule true false = .newRules := by
  decide

def industrialHeightInRuleCentimetres : Nat := 1830
def industrialHeightInAnnexEligibility : Option Nat := none

theorem industrial_height_appears_in_the_definition_and_is_absent_from_annex_eligibility :
    industrialHeightInRuleCentimetres = 1830 ∧ industrialHeightInAnnexEligibility = none := by
  decide

def channelBufferMetres (widthCm : Nat) : Option Nat :=
  if widthCm < 100 then some 1
  else if 100 < widthCm then some 3
  else none

theorem one_metre_is_missing_from_the_channel_buffer_table :
    channelBufferMetres 99 = some 1 ∧ channelBufferMetres 100 = none ∧
      channelBufferMetres 101 = some 3 := by
  decide

def originalRegularisationBoundary : Nat := 19990228
def compilationRegularisationBoundary : Nat := 20020331
def courtDirectionBoundary : Nat := 19990228

theorem printed_113a_date_differs_from_the_courts_original_scheme_date :
    originalRegularisationBoundary = courtDirectionBoundary ∧
      courtDirectionBoundary < compilationRegularisationBoundary := by
  decide

def meets113cConstructionDate (day : Nat) : Bool :=
  decide (day ≤ 20070701)

theorem section_113c_includes_its_own_construction_cutoff :
    meets113cConstructionDate 20070630 = true ∧
      meets113cConstructionDate 20070701 = true ∧
      meets113cConstructionDate 20070702 = false ∧
      originalRegularisationBoundary < 20070701 := by
  decide

def principalActNumber : Nat × Nat := (35, 1972)
def gazettedRecitalActNumbers : List (Nat × Nat) := [(35, 1971), (35, 1971), (35, 1971)]

theorem three_gazette_recitals_put_the_short_title_year_in_the_act_number :
    gazettedRecitalActNumbers.length = 3 ∧
      gazettedRecitalActNumbers.all (fun citation =>
        citation.1 == principalActNumber.1 && citation.2 != principalActNumber.2) = true := by
  decide

end IndiaTamilNaduPlanningAuthorities
