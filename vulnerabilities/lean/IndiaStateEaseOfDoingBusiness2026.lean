import LegalProofs.History

/-!
# The 2026 Bihar and Chhattisgarh Ease of Doing Business Acts

The Gazette facts and interpretations used below are documented in
`STATE-EASE-OF-DOING-BUSINESS-2026-AUDIT.md`. The examples with elapsed time, an
application or an approval test the stated readings of the provisions.
-/

set_option autoImplicit false

namespace Legal.IndiaStateEaseOfDoingBusiness2026

private inductive BiharProvisionSubject where
  | appealProcedure
  | inspections
  deriving DecidableEq

private def biharProvisionSubjects : List ((Nat × Option Nat) × BiharProvisionSubject) :=
  [((20, some 17), .appealProcedure), ((28, none), .inspections)]

private def biharInspectionReference : Nat × Option Nat := (20, some 17)
private def biharInspectionNotificationReference : Nat × Option Nat := (28, none)

theorem bihar_inspection_exception_points_to_appeal_procedure :
    biharProvisionSubjects.lookup biharInspectionReference = some .appealProcedure ∧
      biharProvisionSubjects.lookup biharInspectionNotificationReference = some .inspections := by
  decide

private inductive MSMEDSubject where
  | enterpriseDefinition
  | sizeClassification
  deriving DecidableEq

private def msmedSubjects : List ((Nat × Option Char) × MSMEDSubject) :=
  [((2, some 'e'), .enterpriseDefinition), ((7, none), .sizeClassification)]

private def biharMSMEDReference : Nat × Option Char := (2, some 'e')

theorem bihar_msme_reference_resolves_to_the_general_enterprise_definition :
    msmedSubjects.lookup biharMSMEDReference = some .enterpriseDefinition ∧
      msmedSubjects.lookup (7, none) = some .sizeClassification := by
  decide

private def biharForeignGraduateTitlesActYear : Nat := 2021
private def biharForeignGraduateConditionsActYear : Nat := 2021
private def nationalMedicalCommissionActYear : Nat := 2019

theorem bihar_foreign_graduate_clause_cites_a_different_nmc_act_year :
    biharForeignGraduateTitlesActYear ≠ nationalMedicalCommissionActYear ∧
      biharForeignGraduateConditionsActYear ≠ nationalMedicalCommissionActYear := by
  decide

private def biharEODBCommenced : Date := 20260916
private def biharLandConversionActId : Nat × Nat := (2010, 11)
private def biharShopsActId : Nat × Nat := (2025, 9)

-- Each entry pairs a repealed principal Act's (year, number) with the
-- publication and commencement date of its separate August repeal Act.
private def biharEarlierRepeals : List ((Nat × Nat) × Date) :=
  [((2010, 11), 20260803), ((2025, 9), 20260803)]

private def biharScheduleVIActIds : List (Nat × Nat) :=
  [(2016, 19), biharLandConversionActId, biharShopsActId]

theorem bihar_schedule_vi_repeats_two_earlier_repeals :
    biharScheduleVIActIds.contains biharLandConversionActId = true ∧
      biharScheduleVIActIds.contains biharShopsActId = true ∧
      (biharEarlierRepeals.lookup biharLandConversionActId).any (· < biharEODBCommenced) = true ∧
      (biharEarlierRepeals.lookup biharShopsActId).any (· < biharEODBCommenced) = true := by
  decide

private def msmedAmendmentSection5Subsections : List Nat := []
private def biharPortalCitedSubsection : Nat := 2
private def msmedAmendmentSection5Replacement : Nat := 8
private def msmedStatePlatformProvision : Nat × Nat := (8, 2)
private def msmedPlatformAmendmentCommenced : Date := 20261015
private def biharMSMEPolicyPublished : Date := 20261029

theorem bihar_msme_portal_policy_points_to_a_missing_amendment_subsection :
    !msmedAmendmentSection5Subsections.contains biharPortalCitedSubsection = true ∧
      msmedStatePlatformProvision = (msmedAmendmentSection5Replacement, biharPortalCitedSubsection) ∧
      msmedPlatformAmendmentCommenced < biharMSMEPolicyPublished := by
  decide

private def biharMicroCIPAWorkingDays : Nat := 5

private def cipaReceiptClockExpired (workingDaysElapsed : Nat) : Bool :=
  decide (biharMicroCIPAWorkingDays ≤ workingDaysElapsed)

private def cipaCompleteDeclarationClockExpired
    (workingDaysElapsed : Nat) (declarationComplete : Bool) : Bool :=
  declarationComplete && cipaReceiptClockExpired workingDaysElapsed

theorem bihar_cipa_clock_readings_differ_for_an_incomplete_declaration :
    cipaReceiptClockExpired 5 = true ∧
      cipaCompleteDeclarationClockExpired 5 false = false ∧
      cipaCompleteDeclarationClockExpired 5 true = true := by
  decide

private def biharSecretariatGeneralDays : Nat := 30

private def eitherApprovalClockExpired (elapsed sectorLimit : Nat) : Bool :=
  decide (biharSecretariatGeneralDays < elapsed ∨ sectorLimit < elapsed)

private def sectorApprovalClockExpired (elapsed sectorLimit : Nat) : Bool :=
  decide (sectorLimit < elapsed)

theorem bihar_either_deadline_reading_can_expire_before_the_sector_deadline :
    eitherApprovalClockExpired 31 45 = true ∧
      sectorApprovalClockExpired 31 45 = false ∧
      sectorApprovalClockExpired 46 45 = true := by
  decide

private def scheduleThreeOtherUse (otherUse : Bool) (heightMetres areaSquareMetres : Nat) : Bool :=
  otherUse && decide (heightMetres ≤ 15 ∧ areaSquareMetres ≤ 5000)

private def scheduleFourOtherUseLowerHeight : Option Nat := none

private def scheduleFourOtherUse (otherUse : Bool) (heightMetres : Nat) : Bool :=
  otherUse && !(scheduleFourOtherUseLowerHeight.any (heightMetres ≤ ·))

private def section16FireNocRequired (scheduleFourApplies statutoryException : Bool) : Bool :=
  scheduleFourApplies && !statutoryException

theorem bihar_other_building_use_falls_under_both_fire_safety_schedules :
    scheduleThreeOtherUse true 12 1000 = true ∧
      section16FireNocRequired (scheduleFourOtherUse true 12) false = true ∧
      section16FireNocRequired (scheduleFourOtherUse true 12) true = false := by
  decide

private inductive ClinicalCredential where
  | registeredMedicalPractitioner
  | indianMedicinePractitioner
  | alliedHealthProfessional
  | registeredNurse
  deriving DecidableEq

private def section24OpeningCredentials : List ClinicalCredential :=
  [.registeredMedicalPractitioner, .indianMedicinePractitioner, .alliedHealthProfessional]

private def section24ConditionFCredential : ClinicalCredential := .registeredNurse

theorem bihar_nursing_condition_names_a_credential_missing_from_the_opening_grant :
    section24ConditionFCredential = .registeredNurse ∧
      section24OpeningCredentials.contains section24ConditionFCredential = false := by
  decide

private inductive ServiceRisk where
  | low
  | medium
  | high
  deriving DecidableEq

private def section14TimeBoundClause
    (complete expressOrder : Bool) (elapsed stipulatedDays : Nat) : Bool :=
  complete && !expressOrder && decide (stipulatedDays ≤ elapsed)

private def section14Applicability
    (risk : Option ServiceRisk) (deemedUnderSection12 deemedUnderSection13 : Bool) : Bool :=
  decide (risk = some .high) || deemedUnderSection12 || deemedUnderSection13

theorem chhattisgarh_unclassified_service_separates_the_two_deemed_approval_clauses :
    section14TimeBoundClause true false 20 20 = true ∧
      section14Applicability none false false = false ∧
      section14Applicability (some .high) false false = true ∧
      section14Applicability (some .low) true false = true := by
  decide

private inductive ApprovalDuration where
  | lifetime
  | fixedDays (days : Nat)
  deriving DecidableEq

private def section15OrdinaryDuration (risk : ServiceRisk) (notifiedDays : Nat) : ApprovalDuration :=
  match risk with
  | .low | .medium => .lifetime
  | .high => .fixedDays notifiedDays

private def section15TransitionReadBroadly
    (inForceAtCommencement serviceListed transitionPeriodExpired : Bool) : Option ApprovalDuration :=
  if inForceAtCommencement && serviceListed && transitionPeriodExpired then some .lifetime else none

theorem chhattisgarh_broad_transition_reading_conflicts_with_finite_high_risk_validity
    (notifiedDays : Nat) :
    section15TransitionReadBroadly true true true ≠
      some (section15OrdinaryDuration .high notifiedDays) := by
  change some ApprovalDuration.lifetime ≠ some (ApprovalDuration.fixedDays notifiedDays)
  intro equalDuration
  cases equalDuration

private inductive ChhattisgarhScheduleAuthority where
  | societyActCommerceAndIndustries
  deriving DecidableEq

-- The Hindi cells visibly span items 39–41. The English shared cells
-- begin on the next page, where only service items 40–41 are printed.
private def chhattisgarhEnglishAuthority : List (Nat × ChhattisgarhScheduleAuthority) :=
  [(40, .societyActCommerceAndIndustries), (41, .societyActCommerceAndIndustries)]

private def chhattisgarhHindiAuthority : List (Nat × ChhattisgarhScheduleAuthority) :=
  (39, .societyActCommerceAndIndustries) :: chhattisgarhEnglishAuthority

theorem chhattisgarh_society_registration_authority_is_explicit_only_in_the_hindi_row :
    chhattisgarhEnglishAuthority.lookup 39 = none ∧
      chhattisgarhHindiAuthority.lookup 39 = some .societyActCommerceAndIndustries ∧
      chhattisgarhEnglishAuthority.lookup 40 = some .societyActCommerceAndIndustries := by
  decide

#print axioms bihar_inspection_exception_points_to_appeal_procedure
#print axioms bihar_msme_reference_resolves_to_the_general_enterprise_definition
#print axioms bihar_foreign_graduate_clause_cites_a_different_nmc_act_year
#print axioms bihar_schedule_vi_repeats_two_earlier_repeals
#print axioms bihar_msme_portal_policy_points_to_a_missing_amendment_subsection
#print axioms bihar_cipa_clock_readings_differ_for_an_incomplete_declaration
#print axioms bihar_either_deadline_reading_can_expire_before_the_sector_deadline
#print axioms bihar_other_building_use_falls_under_both_fire_safety_schedules
#print axioms bihar_nursing_condition_names_a_credential_missing_from_the_opening_grant
#print axioms chhattisgarh_unclassified_service_separates_the_two_deemed_approval_clauses
#print axioms chhattisgarh_broad_transition_reading_conflicts_with_finite_high_risk_validity
#print axioms chhattisgarh_society_registration_authority_is_explicit_only_in_the_hindi_row

end Legal.IndiaStateEaseOfDoingBusiness2026
