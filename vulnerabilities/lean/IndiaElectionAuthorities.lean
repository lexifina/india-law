/-
  The source readings and assumptions are in ELECTION-AUTHORITY-AUDIT.md.
  The theorems check addresses, dates, and consequences of the modeled readings.
-/

namespace IndiaElectionAuthorities

def textLayerYears : List Nat := [1961, 1961, 1961, 1960]
def imageYears : List Nat := [1951, 1951, 1951, 1950]

theorem four_gazette_images_correct_the_extracted_years :
    textLayerYears.length = 4 ∧ imageYears.length = 4 ∧
      (textLayerYears.zip imageYears).all (fun pair => pair.1 != pair.2) = true := by
  decide

def assamPrintedAct : Nat × Nat := (42, 1951)
def february1971PrintedAct : Nat × Nat := (43, 1051)
def principal1951Act : Nat × Nat := (43, 1951)

theorem two_historical_recitals_give_wrong_act_identifiers :
    assamPrintedAct ≠ principal1951Act ∧ february1971PrintedAct ≠ principal1951Act := by
  decide

def spacedSuffixes : List String := ["B", "B", "B"] ++ List.replicate 13 "C"

theorem the_spaced_labels_resolve_to_sections_13b_and_13c :
    spacedSuffixes.length = 16 ∧
      spacedSuffixes.all (fun suffix => suffix == "B" || suffix == "C") = true := by
  decide

def goaRecordSeptember : Nat := 20230926
def goaFirstCopyPrintedDay : Nat := 20231026
def goaSecondCopyPrintedDay : Nat := 20231026

theorem the_september_goa_record_and_the_two_october_copies_differ :
    goaRecordSeptember ≠ goaFirstCopyPrintedDay ∧
      goaFirstCopyPrintedDay = goaSecondCopyPrintedDay := by
  decide

def earlyRollOfficerSection : String := "22(1)"
def currentRollOfficerSection : String := "13B(1)"
def firstRollsSection : String := "22A(1)"
def currentCorrectionLabels : List String := ["22"]

theorem current_roll_correction_does_not_supply_the_early_appointment_addresses :
    earlyRollOfficerSection ≠ currentRollOfficerSection ∧
      currentCorrectionLabels.contains earlyRollOfficerSection = false ∧
      currentCorrectionLabels.contains firstRollsSection = false := by
  decide

def quotedGovernorCouncilAddress : String := "18(1)(b)"
def oldCouncilSections : List String := ["18(1)(b)"]
def currentCouncilCallUpSections : List String := ["12", "15A", "16"]

theorem the_tribunals_quoted_council_notice_uses_a_historic_address :
    oldCouncilSections.contains quotedGovernorCouncilAddress = true ∧
      currentCouncilCallUpSections.contains quotedGovernorCouncilAddress = false := by
  decide

def earlierReturningOfficerSection : Nat := 20
def currentReturningOfficerSection : Nat := 21
def canScrutiniseAsAssistant (returningOfficerUnavoidablyPrevented : Bool) : Bool :=
  returningOfficerUnavoidablyPrevented

theorem designation_moved_and_assistant_scrutiny_has_a_separate_condition :
    earlierReturningOfficerSection ≠ currentReturningOfficerSection ∧
      canScrutiniseAsAssistant false = false ∧ canScrutiniseAsAssistant true = true := by
  decide

def originalExtensionSubsections : List Nat := [1, 2]
def replacementExtensionSubsections : List Nat := []

theorem the_earlier_two_step_extension_uses_addresses_absent_from_the_replacement :
    originalExtensionSubsections.contains 1 = true ∧ originalExtensionSubsections.contains 2 = true ∧
      replacementExtensionSubsections.contains 1 = false ∧ replacementExtensionSubsections.contains 2 = false := by
  decide

def populationCorrectionCutoff : Nat := 19560101
def delimitationOrderDay : Nat := 19560414

theorem the_delimitation_order_date_can_follow_the_census_correction_cutoff :
    19551201 < populationCorrectionCutoff ∧ populationCorrectionCutoff < delimitationOrderDay := by
  decide

def gazettedForm6bRule : String := "26A"
def prescribingForm6bRule : String := "26B"
def separatelyPublishedForm6bRule : String := "26B"

theorem the_gazetted_form6b_reference_differs_from_its_prescribing_rule :
    gazettedForm6bRule ≠ prescribingForm6bRule ∧
      separatelyPublishedForm6bRule = prescribingForm6bRule := by
  decide

def qualifyingDatesSubrule : String := "1A"
def rule26Subrules : List String := ["1", "1A", "2", "3"]
def rule26aSubrules : List String := []

theorem the_unqualified_subrule_in_26a_resolves_under_rule26 :
    rule26Subrules.contains qualifyingDatesSubrule = true ∧
      rule26aSubrules.contains qualifyingDatesSubrule = false := by
  decide

def qualifyingMonths : List Nat := [1, 4, 7, 10]
def rollChangesFrozen (day nominationLastDay completionDay : Nat) : Bool :=
  decide (nominationLastDay < day ∧ day < completionDay)

theorem a_quarterly_qualifying_date_can_fall_inside_a_roll_freeze :
    qualifyingMonths.contains 4 = true ∧ rollChangesFrozen 401 328 405 = true := by
  decide

def statutoryAlternative (sufficientCause : Bool) : Bool := sufficientCause
def formAlternative (hasAadhaar : Bool) : Bool := !hasAadhaar
def originalIntimationDeadline : Nat := 20230401
def extendedIntimationDeadline : Nat := 20240331

theorem the_form_alternative_can_be_narrower_than_sufficient_cause :
    statutoryAlternative true = true ∧ formAlternative true = false ∧
      originalIntimationDeadline < extendedIntimationDeadline := by
  decide

def priorRollContinues (revisionComplete : Bool) : Bool := !revisionComplete
def draftOmissionIsFinalDeletion : Bool := false

theorem draft_omission_alone_does_not_end_the_prior_roll_in_the_model :
    priorRollContinues false = true ∧ draftOmissionIsFinalDeletion = false := by
  decide

def originalOtherPaperInspection (otherElectionPaper : Bool) : Bool := otherElectionPaper
def amendedOtherPaperInspection (otherElectionPaper specified : Bool) : Bool :=
  otherElectionPaper && specified

theorem the_amended_inspection_clause_adds_a_specification_condition :
    originalOtherPaperInspection true = true ∧ amendedOtherPaperInspection true false = false := by
  decide

def electionAmendingActRepealed : Bool := true
def textualAmendmentContinues (alreadyIncorporated savingsApplicable : Bool) : Bool :=
  alreadyIncorporated && savingsApplicable

theorem the_spent_amending_act_can_be_repealed_while_its_change_continues :
    electionAmendingActRepealed = true ∧ textualAmendmentContinues true true = true := by
  decide

def printedOffenceAddresses : List String := ["171E", "171F"]
def correspondingOffenceAddresses : List String := ["173", "174"]

theorem the_two_offence_numbers_change_when_using_the_successor_code :
    printedOffenceAddresses.length = correspondingOffenceAddresses.length ∧
      printedOffenceAddresses.all (fun n => !correspondingOffenceAddresses.contains n) = true := by
  decide

inductive EvidenceRegime where
  | former
  | successor
  deriving DecidableEq

def electionTrialEvidence (pendingBeforeCommencement : Bool) : EvidenceRegime :=
  if pendingBeforeCommencement then .former else .successor

theorem the_evidence_saving_distinguishes_pending_and_new_election_petitions :
    electionTrialEvidence true = EvidenceRegime.former ∧
      electionTrialEvidence false = EvidenceRegime.successor := by
  decide

def commissionersActAssent : Nat := 20231228
def commissionersActAppointment : Nat := 20240102

theorem the_election_commissioners_act_appointment_follows_assent :
    commissionersActAssent < commissionersActAppointment := by
  decide

def section21NoticeSubsections : List Nat := List.replicate 6 1
def section21Subsections : List Nat := []
def invertedActIds : List (Nat × Nat) := List.replicate 3 (1951, 43)

theorem six_returning_officer_notices_cite_a_subsection_missing_from_section21 :
    section21NoticeSubsections.length = 6 ∧
      section21NoticeSubsections.all (fun n => !section21Subsections.contains n) = true ∧
      invertedActIds.length = 3 ∧ invertedActIds.all (fun id => id ≠ (43, 1951)) = true := by
  decide

end IndiaElectionAuthorities
