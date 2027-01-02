/-
  Source readings and scope for these models appear in TRAI-AUTHORITY-AUDIT.md.
  The models check printed addresses, dates, and consequences of the stated readings.
-/

namespace IndiaTraiAuthorities

def originalInterconnectionLabels : List String := ["11(1)(c)", "11(1)(d)"]
def amendedInterconnectionLabels : List String := ["11(1)(b)(iii)", "11(1)(b)(iv)"]

theorem the_interconnection_clauses_have_different_addresses_after_2000 :
    originalInterconnectionLabels.length = amendedInterconnectionLabels.length ∧
      originalInterconnectionLabels.all (fun label => !amendedInterconnectionLabels.contains label) = true := by
  decide

def amendmentSection11Subsections : List Nat := []
def principalSection11Subsections : List Nat := [1, 2, 3, 4]
def principalSection11Amendment : Nat := 9
def printedAmendmentSubsections : List Nat := [1, 1, 1, 1, 2]

theorem five_instruments_name_subsections_absent_from_amending_section11 :
    printedAmendmentSubsections.length = 5 ∧
      printedAmendmentSubsections.all (fun n => !amendmentSection11Subsections.contains n &&
        principalSection11Subsections.contains n) = true ∧ principalSection11Amendment ≠ 11 := by
  decide

def quadrantOpeningCitation : Nat × Nat := (24, 1997)
def quadrantOperativeCitation : Nat × Nat := (24, 1994)

theorem the_quadrant_direction_gives_two_different_act_years :
    quadrantOpeningCitation.1 = quadrantOperativeCitation.1 ∧
      quadrantOpeningCitation.2 ≠ quadrantOperativeCitation.2 := by
  decide

def enactedTraiTitle : String := "Telecom Regulatory Authority of India Act"
def interconnection2004Title : String := "Telecommunication Authority of India Act"
def interconnection2005Title : String := "Telecommunication Regulatory Authority of India Act"

theorem the_broadcast_interconnection_recitals_use_two_variant_titles :
    interconnection2004Title ≠ enactedTraiTitle ∧ interconnection2005Title ≠ enactedTraiTitle ∧
      interconnection2004Title ≠ interconnection2005Title := by
  decide

def tariffCopy13Title : String := "Telecom Regu India Act"
def tariffCopy14Title : String := "Telecom Regu India Act"

theorem both_tariff_copies_have_the_same_shortened_title_text :
    tariffCopy13Title = tariffCopy14Title ∧ tariffCopy13Title ≠ enactedTraiTitle := by
  decide

def broadcastingContextAndDirection : Nat × Nat := (2, 13)
def networkLayingAndDirection : Nat × Nat := (37, 13)

theorem the_background_citations_differ_from_the_operative_directions :
    broadcastingContextAndDirection.1 ≠ broadcastingContextAndDirection.2 ∧
      networkLayingAndDirection.1 ≠ networkLayingAndDirection.2 ∧
      broadcastingContextAndDirection.2 = networkLayingAndDirection.2 := by
  decide

inductive Subject where
  | recommendation
  | providerDuty
  | tariffRate
  deriving DecidableEq

def directDirectionSubject : Subject := .providerDuty
def tariffOrderSubject : Subject := .tariffRate

theorem the_direct_direction_and_tariff_order_are_distinct_grants :
    directDirectionSubject ≠ Subject.recommendation ∧
      directDirectionSubject ≠ tariffOrderSubject ∧ tariffOrderSubject = Subject.tariffRate := by
  decide

inductive Forum where
  | tribunalAppeal
  | highCourtPetition
  deriving DecidableEq

def regulationValidityForum : Forum := .highCourtPetition
def directionAppealForum : Forum := .tribunalAppeal

theorem regulation_validity_and_direction_appeal_use_different_forums :
    regulationValidityForum ≠ directionAppealForum := by
  decide

def currentSection15Subsections : List Nat := []
def formerApplicationMonths : Nat := 6
def currentAppealDays : Nat := 30

theorem the_old_filing_address_is_missing_and_the_new_appeal_has_its_own_period :
    currentSection15Subsections.contains 1 = false ∧
      formerApplicationMonths = 6 ∧ currentAppealDays = 30 := by
  decide

def formerSection7ExpressInquiry : Bool := true
def currentSection7ExpressInquiry : Bool := false
def currentSection7ExpressHearing : Bool := true

theorem the_retained_inquiry_reference_and_current_hearing_text_differ :
    formerSection7ExpressInquiry ≠ currentSection7ExpressInquiry ∧ currentSection7ExpressHearing = true := by
  decide

inductive Body where
  | authority
  | tribunal
  deriving DecidableEq

def delegationExceptionsDisputeOwner : Body := .authority
def chapterIVDisputeOwner : Body := .tribunal
def regulationMakingDelegable : Bool := false

theorem the_delegation_exception_retains_the_old_dispute_function :
    delegationExceptionsDisputeOwner ≠ chapterIVDisputeOwner ∧ regulationMakingDelegable = false := by
  decide

def namedTribunalExceptions : List (Nat × Nat) := [(54, 1969), (68, 1986)]
def successorStatutes : List (Nat × Nat) := [(12, 2003), (35, 2019)]
def competitionRepealDay : Nat := 20090901
def consumerRepealDay : Nat := 20200720

theorem the_tribunal_exceptions_keep_two_repealed_act_addresses :
    namedTribunalExceptions.all (fun act => !successorStatutes.contains act) = true ∧
      competitionRepealDay < 20261210 ∧ consumerRepealDay < 20261210 := by
  decide

def currentRecommendation : Nat × Bool := (15, false)
def enactedRecommendation : Nat × Bool := (30, true)
def appointedAmendmentClauses : List String := ["b"]

theorem the_enacted_reconsideration_change_has_no_appointment_in_the_register :
    currentRecommendation.1 < enactedRecommendation.1 ∧
      currentRecommendation.2 ≠ enactedRecommendation.2 ∧
      appointedAmendmentClauses.contains "b" = true ∧ appointedAmendmentClauses.contains "c" = false := by
  decide

def section14Clauses : List String := ["a", "b", "c"]
def section14aLabels : List String := ["i", "ii", "iii", "A", "B", "C"]
def insertionAnchor : String := "c"

theorem the_insertion_anchor_exists_at_section14_level_but_not_within_14a :
    section14Clauses.contains insertionAnchor = true ∧ section14aLabels.contains insertionAnchor = false := by
  decide

def tribunalPenalAddresses : List Nat := [193, 228, 196]
def currentPenalAddresses : List Nat := [229, 267, 233]
def tribunalProcedureAddress : Nat × Nat := (195, 26)
def currentProcedureAddress : Nat × Nat := (215, 28)
def tribunalRecordsAddresses : List Nat := [123, 124]
def currentRecordsAddresses : List Nat := [129, 130]

theorem tribunal_procedure_retains_addresses_from_three_predecessor_codes :
    tribunalPenalAddresses ≠ currentPenalAddresses ∧ tribunalProcedureAddress ≠ currentProcedureAddress ∧
      tribunalRecordsAddresses ≠ currentRecordsAddresses := by
  decide

def nidhiDraftRecitalYear : Nat := 2024
def nidhiOperativeRecitalYear : Nat := 2024
def nidhiDefinitionYear : Nat := 2023

theorem both_nidhi_recitals_differ_from_the_definition_year :
    nidhiDraftRecitalYear = nidhiOperativeRecitalYear ∧ nidhiOperativeRecitalYear ≠ nidhiDefinitionYear := by
  decide

def statutoryNidhiCredit (priorLicence statutoryAuthorisation : Bool) : Bool :=
  priorLicence || statutoryAuthorisation

def originalNidhiOrderLastDay : Nat := 20250425
def resumedNidhiOrderPublication : Nat := 20250703

theorem the_nidhi_statutory_gap_and_the_intervening_period_are_distinct :
    statutoryNidhiCredit false false = false ∧
      originalNidhiOrderLastDay < 20250501 ∧ 20250501 < resumedNidhiOrderPublication := by
  decide

def standardsNoticesUsingSingular : List Nat := [269577, 269578, 271859, 272167, 272324, 272738, 272739]
def notifiedTitle : String := "Telecommunication Act"
def enactedTelecomTitle : String := "Telecommunications Act"

theorem seven_standards_recitals_use_the_singular_title :
    standardsNoticesUsingSingular.length = 7 ∧ notifiedTitle ≠ enactedTelecomTitle := by
  decide

def firstTelecomAppointment : Nat := 20240626
def examplesUsingOlderPowers : List Nat := [20240917, 20241104]
def legacyRepealAppointment : Option Nat := none

theorem both_legacy_notices_follow_the_first_appointment_without_a_repeal_appointment :
    examplesUsingOlderPowers.all (fun day => firstTelecomAppointment < day) = true ∧
      legacyRepealAppointment = none := by
  decide

end IndiaTraiAuthorities
