/-
  RECODIFICATION-AUTHORITY-AUDIT.md records the source readings.
  Dates use YYYYMMDD. The predicates model the stated conditions and examples.
-/

namespace IndiaRecodificationAuthorities

def courtsActEarlierTitle : String := "Punjab Courts Act"
def courtsActHaryanaTitle : String := "Haryana Courts Act"
def courtsActEarlierNumber : Nat × Nat := (6, 1918)
def courtsActHaryanaNumber : Nat × Nat := (6, 1918)
def haryanaShortTitleDeemedDay : Nat := 19661101
def haryanaShortTitlePublicationDay : Nat := 20210405

theorem haryana_courts_short_title_changes_without_renumbering :
    courtsActEarlierTitle ≠ courtsActHaryanaTitle ∧
      courtsActEarlierNumber = courtsActHaryanaNumber ∧
      haryanaShortTitleDeemedDay < haryanaShortTitlePublicationDay := by
  decide

def formerSuccessionActs : List (Nat × Nat) := [(10, 1865), (5, 1881)]
def currentSuccessionAct : Nat × Nat := (39, 1925)
def substitutedHaryanaSuccessionActs : List (Nat × Nat) := [(39, 1925)]
def chandigarhSuccessionDecisionDay : Nat := 20250520
def haryanaSuccessionAmendmentDay : Nat := 20260921

theorem haryana_amendment_updates_the_acts_referenced_in_the_old_probate_clause :
    formerSuccessionActs.contains currentSuccessionAct = false ∧
      substitutedHaryanaSuccessionActs = [currentSuccessionAct] ∧
      chandigarhSuccessionDecisionDay < haryanaSuccessionAmendmentDay := by
  decide

inductive ProbateAuthority where
  | districtJudge | districtDelegate
  deriving DecidableEq

def authorityNamedInEarlierOrder : ProbateAuthority := .districtDelegate
def authorityNamedInHaryanaAmendment : ProbateAuthority := .districtJudge

def canDisposeOfContestedExample : ProbateAuthority → Bool
  | .districtJudge => true
  | .districtDelegate => false

theorem the_judge_and_delegate_phrases_select_different_cases_on_a_literal_reading :
    authorityNamedInEarlierOrder ≠ authorityNamedInHaryanaAmendment ∧
      canDisposeOfContestedExample authorityNamedInEarlierOrder = false ∧
      canDisposeOfContestedExample authorityNamedInHaryanaAmendment = true := by
  decide

def haryanaCourtsAmendmentAssentDay : Nat := 20260917
def haryanaHindiTranslationApprovalDay : Nat := 20260930
def haryanaHindiTranslationPublicationDay : Nat := 20261008

theorem the_hindi_courts_amendment_publication_follows_the_english_gazette :
    haryanaCourtsAmendmentAssentDay < haryanaSuccessionAmendmentDay ∧
      haryanaSuccessionAmendmentDay < haryanaHindiTranslationApprovalDay ∧
      haryanaHindiTranslationApprovalDay < haryanaHindiTranslationPublicationDay := by
  decide

def railwaysAmendmentAct : Nat × Nat := (11, 2008)
def railwaysParentAct : Nat × Nat := (24, 1989)
def railwaysAmendmentEffectiveDay : Nat := 20080131
def railwaysAmendmentRepealed : Bool := true
def railwaysParentProjectClause : String := "2(37A)"
def railwaysClauseInLaterConsolidation : String := "2(37A)"

theorem the_repealed_railways_amendment_and_the_surviving_parent_locator_are_distinct :
    railwaysAmendmentAct ≠ railwaysParentAct ∧
      railwaysAmendmentEffectiveDay = 20080131 ∧
      railwaysAmendmentRepealed = true ∧
      railwaysClauseInLaterConsolidation = railwaysParentProjectClause := by
  decide

def mayProjectNoticeAct : Nat × Nat := (11, 2008)
def octoberProjectNoticeAct : Nat × Nat := (24, 1989)

theorem the_may_and_october_railway_notices_name_different_enactments :
    mayProjectNoticeAct = railwaysAmendmentAct ∧
      octoberProjectNoticeAct = railwaysParentAct ∧
      mayProjectNoticeAct ≠ octoberProjectNoticeAct := by
  decide

def oldMagistrateDesignationSection : String := "11(3)"
def newMagistrateDesignationSection : String := "9(3)"
def biharRosterSections : List String := ["11(3)", "9(3)"]
def usesSavedCriminalProcedure (pendingAtCommencement : Bool) : Bool :=
  pendingAtCommencement
def earlierProceedingWasPending : Bool := true

theorem the_bihar_recital_lists_both_codes_while_saving_depends_on_pendency :
    biharRosterSections.contains oldMagistrateDesignationSection = true ∧
      biharRosterSections.contains newMagistrateDesignationSection = true ∧
      usesSavedCriminalProcedure earlierProceedingWasPending = true ∧
      usesSavedCriminalProcedure false = false := by
  decide

def tollsActNumber : Nat × Nat := (8, 1851)
def tamilTollsNoticeActNumber : Nat × Nat := (8, 1851)
def generalTollsLocator : String := "2"
def tamilTollsLocator : String := "2(2)"
def tamilTollsAmendmentHasNumberedSubsection : Bool := true

theorem the_tamil_tolls_subsection_belongs_to_the_state_edition_of_the_same_act :
    tollsActNumber = tamilTollsNoticeActNumber ∧
      generalTollsLocator ≠ tamilTollsLocator ∧
      tamilTollsAmendmentHasNumberedSubsection = true := by
  decide

end IndiaRecodificationAuthorities
