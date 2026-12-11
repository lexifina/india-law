import LegalProofs.History

/-!
# Immigration and Foreigners Act transition

The accompanying report supplies the sources for the transcribed eligibility
lists, procedural clocks, reporting scope and commencement dates.
-/

set_option autoImplicit false

namespace Legal.IndiaImmigrationRecodification2025

private def compoundableSections : List Nat := [21, 23, 24]
private def abetmentUnderlyingSections : List Nat := [21, 22, 23]
private def sectionsNamedInCap : List Nat := [21, 23]
private def noticeOriginalOffenceRows : List Nat := [21, 23]

theorem abetment_inclusion_does_not_supply_the_document_fraud_amount :
    compoundableSections.contains 24 = true ∧
      abetmentUnderlyingSections.contains 22 = true ∧
      sectionsNamedInCap.contains 22 = false ∧
      noticeOriginalOffenceRows.contains 22 = false := by
  decide

private inductive ProsecutionStage where
  | beforeInstitution
  | institutedBeforeTrial
  | duringTrial
  deriving DecidableEq

private def expressCompoundingStage (stage : ProsecutionStage) : Bool :=
  [.beforeInstitution, .duringTrial].contains stage

private def subsectionFourWindow (stage : ProsecutionStage) : Bool :=
  [.beforeInstitution, .institutedBeforeTrial].contains stage

private def subsectionFiveWindow (stage : ProsecutionStage) : Bool :=
  [.institutedBeforeTrial, .duringTrial].contains stage

theorem pretrial_compounding_stage_is_omitted_and_has_overlapping_consequences :
    expressCompoundingStage .institutedBeforeTrial = false ∧
      subsectionFourWindow .institutedBeforeTrial = true ∧
      subsectionFiveWindow .institutedBeforeTrial = true := by
  decide

private inductive AppealRecipient where
  | centralGovernment
  | bureauCommissioner
  deriving DecidableEq

private def sectionFourteenAppealRecipient : AppealRecipient := .centralGovernment
private def originalLodgingAppealRuleRecipient : AppealRecipient := .centralGovernment
private def amendedLodgingAppealRuleRecipient : AppealRecipient := .bureauCommissioner

theorem premises_appeal_rule_changes_the_express_recipient :
    originalLodgingAppealRuleRecipient = sectionFourteenAppealRecipient ∧
      amendedLodgingAppealRuleRecipient ≠ sectionFourteenAppealRecipient := by
  decide

private def ordinaryBorrowedReportDeadline (arrivalHour : Nat) : Nat :=
  arrivalHour + 14 * 24

private def studentFormDeadline (admissionHour : Nat) : Nat :=
  admissionHour + 24

theorem institution_can_admit_after_the_borrowed_reporting_deadline :
    ordinaryBorrowedReportDeadline 0 < 20 * 24 ∧
      20 * 24 < studentFormDeadline (20 * 24) := by
  decide

private def originalShortVisaRegistrationWindow (daysSinceArrival : Nat) : Bool :=
  decide (180 < daysSinceArrival ∧ daysSinceArrival ≤ 180 + 14)

private def amendedShortVisaRegistrationWindow (daysSinceArrival : Nat) : Bool :=
  decide (daysSinceArrival < 180)

theorem registration_window_can_be_open_when_the_new_rule_sets_an_earlier_limit :
    originalShortVisaRegistrationWindow 182 = true ∧
      amendedShortVisaRegistrationWindow 182 = false := by
  decide

private def sectionTenCoverage (isForeigner indoorTreatment accommodatedAttendant : Bool) : Bool :=
  isForeigner && (indoorTreatment || accommodatedAttendant)

private def ruleEighteenArrivalCoverage (isForeigner : Bool) : Bool :=
  isForeigner

theorem medical_arrival_rule_has_broader_printed_scope_than_section_ten :
    ruleEighteenArrivalCoverage true = true ∧
      sectionTenCoverage true false false = false := by
  decide

private def foreignerAct1946 : History := [(20250901, false), (20250831, true)]
private def tribunalOrder1964 : History := [(20250901, false), (20250831, true)]
private def assumedVisitDate : Date := 20251112
private def accommodationReportingApplies (nonCommercialResidence specificDirection : Bool) : Bool :=
  !nonCommercialResidence || specificDirection

theorem later_private_visit_falls_outside_the_saved_old_act_and_the_reporting_duty :
    foreignerAct1946.at assumedVisitDate = false ∧
      accommodationReportingApplies true false = false ∧
      accommodationReportingApplies true true = true := by
  decide

private def citizenshipDetectionActYear : Nat := 1946
private def citizenshipDetectionOrderYear : Nat := 1964
private def successorTribunalOrderYear : Nat := 2025
private def auditDate : Date := 20261209

theorem citizenship_detection_definition_retains_both_superseded_addresses :
    citizenshipDetectionActYear = 1946 ∧
      citizenshipDetectionOrderYear ≠ successorTribunalOrderYear ∧
      foreignerAct1946.at auditDate = false ∧ tribunalOrder1964.at auditDate = false := by
  decide

end Legal.IndiaImmigrationRecodification2025

#print axioms Legal.IndiaImmigrationRecodification2025.abetment_inclusion_does_not_supply_the_document_fraud_amount
#print axioms Legal.IndiaImmigrationRecodification2025.pretrial_compounding_stage_is_omitted_and_has_overlapping_consequences
#print axioms Legal.IndiaImmigrationRecodification2025.premises_appeal_rule_changes_the_express_recipient
#print axioms Legal.IndiaImmigrationRecodification2025.institution_can_admit_after_the_borrowed_reporting_deadline
#print axioms Legal.IndiaImmigrationRecodification2025.registration_window_can_be_open_when_the_new_rule_sets_an_earlier_limit
#print axioms Legal.IndiaImmigrationRecodification2025.medical_arrival_rule_has_broader_printed_scope_than_section_ten
#print axioms Legal.IndiaImmigrationRecodification2025.later_private_visit_falls_outside_the_saved_old_act_and_the_reporting_duty
#print axioms Legal.IndiaImmigrationRecodification2025.citizenship_detection_definition_retains_both_superseded_addresses
