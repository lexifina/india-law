import LegalProofs.History

/-!
# Mediation and MSMED rollout

The companion audit supplies the source locations and qualifications for the
transcribed dates, cross-references and procedural categories. Dates used only
for ordering have the format YYYYMMDD.
-/

set_option autoImplicit false

namespace Legal.IndiaMediationRollout

private def auditDate : Nat := 20261209
private def mediationSectionsCommenced : List Nat :=
  [1, 3, 26, 31, 32, 33, 34, 35, 36, 37, 38, 45, 46, 47, 50, 51, 52, 53, 54, 56, 57]
private def definitionsCrossReferences : List Nat := [4, 40, 19, 30, 5]

theorem commenced_definitions_point_to_five_uncommenced_provisions :
    mediationSectionsCommenced.contains 3 = true ∧
      definitionsCrossReferences.length = 5 ∧
      definitionsCrossReferences.all (fun number => !mediationSectionsCommenced.contains number) = true := by
  decide

private def section57OldRules (
    regulationMade caseStarted : Nat) (pendingAtEffectiveDate : Bool) : Bool :=
  decide (caseStarted < regulationMade) || pendingAtEffectiveDate

private def section57NewRules (regulationEffective caseStarted : Nat) : Bool :=
  decide (regulationEffective ≤ caseStarted)

theorem court_annexed_transition_text_can_leave_a_gap_between_two_dates :
    ∃ regulationMade regulationEffective caseStarted caseEnded : Nat,
      regulationMade < caseStarted ∧ caseStarted < caseEnded ∧ caseEnded < regulationEffective ∧
        section57OldRules regulationMade caseStarted false = false ∧
        section57NewRules regulationEffective caseStarted = false := by
  exact ⟨10, 30, 12, 20, by decide⟩

private def evidenceActRepeal : Nat := 20240701
private def mediationEvidenceReference : Nat := 1872
private def successorEvidenceYear : Nat := 2023

theorem dormant_mediation_procedure_retains_the_repealed_evidence_act :
    mediationSectionsCommenced.contains 15 = false ∧ evidenceActRepeal < auditDate ∧
      mediationEvidenceReference ≠ successorEvidenceYear := by
  decide

private inductive LabourEnactment where
  | industrialDisputesAct
  | cineWorkersAct
  | industrialRelationsCode
  | occupationalSafetyCode
  deriving DecidableEq

private def labourItemsInSecondSchedule : List LabourEnactment :=
  [.industrialDisputesAct, .cineWorkersAct, .industrialRelationsCode]
private def labourCodesEffective : Nat := 20251121

theorem second_schedule_retains_two_retired_labour_acts :
    labourCodesEffective < auditDate ∧ mediationSectionsCommenced.contains 55 = false ∧
      labourItemsInSecondSchedule.contains .industrialDisputesAct = true ∧
      labourItemsInSecondSchedule.contains .cineWorkersAct = true ∧
      labourItemsInSecondSchedule.contains .industrialRelationsCode = true ∧
      labourItemsInSecondSchedule.contains .occupationalSafetyCode = false := by
  decide

private def msmedOctoberSections : List Nat := [2, 3, 4, 5, 6, 7, 11, 13, 14, 15, 16, 17]
private def msmedAppointment (number : Nat) : Option Nat :=
  if msmedOctoberSections.contains number then some 20261015
  else if number = 12 then some 20261215
  else none

private def biharPublication : Nat := 20261029

private inductive PreArbitrationProcedure where
  | conciliation
  | mediation
  deriving DecidableEq

private def operativeMsmedProcedure : PreArbitrationProcedure := .conciliation
private def biharPreArbitrationProcedure : PreArbitrationProcedure := .mediation

theorem bihar_switches_procedure_before_the_central_substitution :
    biharPublication ≤ auditDate ∧ mediationSectionsCommenced.contains 62 = false ∧
      msmedAppointment 8 = none ∧ biharPreArbitrationProcedure ≠ operativeMsmedProcedure := by
  decide

private def msmedDeadline (referenceDay : Nat) : Nat := referenceDay + 90
private def biharMediationDeadline (firstAppearance : Nat) : Nat := firstAppearance + 90

theorem bihar_mediation_deadline_can_outlast_the_statutory_reference_deadline :
    ∃ referenceDay firstAppearance : Nat,
      referenceDay < firstAppearance ∧ msmedDeadline referenceDay < biharMediationDeadline firstAppearance := by
  exact ⟨0, 15, by decide⟩

private def biharInstituteReportDeadline (instituteReference : Nat) : Nat := instituteReference + 15

theorem default_institute_report_can_fall_before_a_timely_settlement :
    ∃ instituteReference firstAppearance settlementDay : Nat,
      instituteReference ≤ firstAppearance ∧ firstAppearance ≤ settlementDay ∧
        biharInstituteReportDeadline instituteReference < settlementDay ∧
        settlementDay ≤ biharMediationDeadline firstAppearance := by
  exact ⟨0, 10, 20, by decide⟩

private def msmedCompositionSection : Nat := 12

theorem bihar_applies_council_composition_before_its_appointed_date :
    msmedAppointment msmedCompositionSection = some 20261215 ∧
      biharPublication ≤ auditDate ∧ auditDate < 20261215 := by
  decide

private def msmedArrearsRecoverySection : Nat := 9
private def biharRecoveryUsesSection18A : Bool := true

theorem bihar_uses_section_18a_before_the_recovery_amendment_commences :
    biharRecoveryUsesSection18A = true ∧ msmedAppointment msmedArrearsRecoverySection = none := by
  decide

private inductive VenueRule where
  | noSupplierAddressClause
  | supplierRegisteredAddress
  deriving DecidableEq

private def operativeSection19Venue : VenueRule := .noSupplierAddressClause
private def biharRule11Venue : VenueRule := .supplierRegisteredAddress

theorem bihar_uses_the_future_setting_aside_venue :
    msmedAppointment 10 = none ∧ biharRule11Venue ≠ operativeSection19Venue := by
  decide

private inductive Council where
  | erstwhile
  | district
  deriving DecidableEq

private def rule1NewFilingScope : List Council := [.erstwhile]
private def rule6NewFilingRoutes : List Council := [.erstwhile, .district]

theorem bihar_new_district_filing_route_exceeds_the_literal_application_clause :
    rule6NewFilingRoutes.contains .district = true ∧ rule1NewFilingScope.contains .district = false := by
  decide

private def supersededCouncilRulebook : Nat := 2007
private def rule16CitedPower : Nat × Nat := (2007, 12)

theorem bihar_amendment_power_cites_a_superseded_rulebook :
    rule16CitedPower.1 = supersededCouncilRulebook ∧ rule16CitedPower.2 = 12 ∧
      biharPublication ≤ auditDate := by
  decide

private inductive FeeSubject where
  | processing
  | arbitratorRemuneration
  deriving DecidableEq

private def biharRule14Instrument : String := "Arbitration and Consultation Act 1996"
private def modelFeeActTitle : String := "Arbitration and Conciliation Act 1996"
private def biharFeeSubject : FeeSubject := .processing
private def fourthScheduleFeeSubject : FeeSubject := .arbitratorRemuneration

theorem bihar_processing_fee_uses_an_inexact_arbitrator_fee_reference :
    biharRule14Instrument ≠ modelFeeActTitle ∧ biharFeeSubject ≠ fourthScheduleFeeSubject := by
  decide

end Legal.IndiaMediationRollout
