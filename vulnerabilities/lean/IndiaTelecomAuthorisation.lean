import LegalProofs.History

/-!
# Telecommunications authorisation and migration

The audit report records the legal texts and scope of each model. Dates used for
ordering have the format YYYYMMDD. The commencement function records appointments
found in the four notices reviewed through 9 December 2026.
-/

set_option autoImplicit false

namespace Legal.IndiaTelecomAuthorisation

private inductive Provision where
  | rightOfWayDisputes
  | certification
  | offences
  | authorisation
  | identifierAllotment
  | identifierPermission
  | breachOrders
  | adjudicatingOfficers
  | committeeAppeals
  | tribunalAppeals
  | tribunalJurisdictionAmendment
  | traiDefinitionAmendment
  | lenderSecurityInterest
  deriving DecidableEq

private def appointedDate : Provision → Option Nat
  | .rightOfWayDisputes | .certification | .offences => some 20240626
  | .authorisation => some 20260623
  | .identifierAllotment | .identifierPermission => none
  | .breachOrders | .adjudicatingOfficers | .committeeAppeals => none
  | .tribunalAppeals | .tribunalJurisdictionAmendment => none
  | .traiDefinitionAmendment => none
  | .lenderSecurityInterest => none

private def appointedBefore (provision : Provision) (date : Nat) : Prop :=
  ∃ appointment, appointedDate provision = some appointment ∧ appointment < date

private def networkRulesNotification : Nat := 20260720
private def radioRulesNotification : Nat := 20260708

theorem network_and_radio_duties_precede_their_final_rulebooks :
    appointedBefore .authorisation networkRulesNotification ∧
      appointedBefore .authorisation radioRulesNotification := by
  exact ⟨⟨20260623, by decide⟩, ⟨20260623, by decide⟩⟩

theorem section42_precedes_the_authorisation_and_identifier_appointments :
    appointedDate .offences = some 20240626 ∧
      appointedDate .authorisation = some 20260623 ∧ 20240626 < (20260623 : Nat) ∧
      appointedDate .identifierAllotment = none ∧ appointedDate .identifierPermission = none := by
  decide

private def breachRulebookDates : List Nat := [20260623, 20260623, 20260624, 20260708, 20260722]
private def chapterVIIIPath : List Provision :=
  [.breachOrders, .adjudicatingOfficers, .committeeAppeals, .tribunalAppeals,
    .tribunalJurisdictionAmendment]

theorem published_breach_rules_refer_to_unappointed_chapter_viii_steps :
    breachRulebookDates.length = 5 ∧
      breachRulebookDates.all (· ≤ 20261209) = true ∧
      (chapterVIIIPath.map appointedDate).all Option.isNone = true := by
  decide

private def section32Subclauses : List (Nat × Char) := [(1, 'a'), (1, 'b'), (3, 'a'), (3, 'b'),
  (3, 'c'), (3, 'd'), (3, 'e'), (3, 'f'), (3, 'g'), (3, 'h')]
private def networkRecommendationCitation : Nat × Char := (2, 'b')
private def recommendationClause : Nat × Char := (1, 'b')

theorem network_breach_rule_cites_an_absent_recommendation_clause :
    section32Subclauses.contains networkRecommendationCitation = false ∧
      section32Subclauses.contains recommendationClause = true := by
  decide

private inductive ServiceAuthority where
  | telegraphLicence
  | telecomAuthorisation
  deriving DecidableEq

private def existingTraiLicensee (source : ServiceAuthority) : Bool :=
  source == .telegraphLicence

private def substitutedTraiLicensee (source : ServiceAuthority) : Bool :=
  source == .telecomAuthorisation

theorem a_fresh_authorisation_falls_between_the_trai_definition_texts :
    appointedDate .authorisation = some 20260623 ∧ appointedDate .traiDefinitionAmendment = none ∧
      existingTraiLicensee .telecomAuthorisation = false ∧
      substitutedTraiLicensee .telecomAuthorisation = true := by
  decide

private def principalLenderException : Provision := .lenderSecurityInterest
private def networkLenderException : Provision := .lenderSecurityInterest

theorem the_lender_exception_cites_an_unappointed_power :
    appointedDate principalLenderException = none ∧
      appointedDate networkLenderException = none ∧
      appointedBefore .authorisation networkRulesNotification := by
  exact ⟨by decide, by decide, ⟨20260623, by decide⟩⟩

private def section3Appointments : List Nat := [1, 6, 7]
private def section4Appointments : List Nat := []

theorem radio_rule10_names_exemption_and_assignment_routes_without_appointments :
    section3Appointments.contains 6 = true ∧
      ([3, 4] : List Nat).all (fun subunit => !section3Appointments.contains subunit) = true ∧
      ([4, 6, 7, 8, 9] : List Nat).all (fun subunit => !section4Appointments.contains subunit) = true := by
  decide

private def migrationNotificationDate : Nat := 20260623
private def migrationPortalOpening : Nat := 20260625
private def ordinaryLeadMonths : Nat := 12
private def exampleExpiryDate : Nat := 20270623

private def qualifiesForMigrationGrace (remainingMonths : Nat) : Bool :=
  decide (remainingMonths < ordinaryLeadMonths)

theorem the_twelve_month_migration_case_misses_the_grace_window :
    exampleExpiryDate - 10000 = migrationNotificationDate ∧
      qualifiesForMigrationGrace ordinaryLeadMonths = false ∧
      qualifiesForMigrationGrace (ordinaryLeadMonths - 1) = true ∧
      migrationNotificationDate < migrationPortalOpening := by
  decide

private inductive Decision where
  | approved
  | rejected
  deriving DecidableEq

private def approvalOpeningCondition (decision : Decision) (expiry decisionDate : Nat) : Bool :=
  (decision == .approved) && decide (expiry < decisionDate)

theorem post_expiry_rejection_fails_the_rule5_approval_condition :
    ∀ expiry decisionDate, expiry < decisionDate →
      approvalOpeningCondition .approved expiry decisionDate = true ∧
      approvalOpeningCondition .rejected expiry decisionDate = false := by
  intro expiry decisionDate later
  have expired : decide (expiry < decisionDate) = true := decide_eq_true later
  unfold approvalOpeningCondition
  rw [expired]
  exact ⟨rfl, rfl⟩

private def transitionLimitYears : Nat := 5

private def statutoryEnd (statedExpiry : Option Nat) (appointedYear : Nat) : Nat :=
  statedExpiry.getD (appointedYear + transitionLimitYears)

private def writtenRule5Start (statedExpiryDay : Option Nat) : Option Nat :=
  statedExpiryDay.map (· + 1)

theorem an_indefinite_licence_has_a_statutory_end_without_a_rule5_start :
    statutoryEnd none 2026 = 2031 ∧ writtenRule5Start none = none := by
  decide

private def section46RegistrationActs : List (Nat × Nat) := [(44, 1958), (22, 1934)]
private def replacementRegistrationActs : List (Nat × Nat) := [(24, 2025), (16, 2024)]
private def shippingRepeal : Nat := 20260315
private def aircraftRepeal : Nat := 20250101

theorem section46_keeps_both_legacy_registration_act_addresses :
    appointedBefore .certification aircraftRepeal ∧
      aircraftRepeal < shippingRepeal ∧ shippingRepeal ≤ 20261209 ∧
      replacementRegistrationActs.all (fun act => !section46RegistrationActs.contains act) = true := by
  refine ⟨⟨20240626, by decide⟩, ?_⟩
  decide

private def formerPenalReferences : List (Nat × Nat) := [(1860, 416), (1860, 193), (1860, 228)]
private def correspondingBnsSections : List (Nat × Nat) := [(2023, 319), (2023, 229), (2023, 267)]
private def ipcRepeal : Nat := 20240701

theorem the_telecom_act_retains_three_penal_code_addresses_after_repeal :
    appointedBefore .offences ipcRepeal ∧ ipcRepeal ≤ 20261209 ∧
      correspondingBnsSections.all (fun reference => !formerPenalReferences.contains reference) = true := by
  refine ⟨⟨20240626, by decide⟩, ?_⟩
  decide

private def tribunalAppealDays : Nat := 30

theorem section39_can_use_another_persons_receipt_for_the_appeal_clock :
    ∃ entityReceipt appellantReceipt filing : Nat,
      entityReceipt < appellantReceipt ∧ appellantReceipt ≤ filing ∧
      entityReceipt + tribunalAppealDays < filing ∧ filing ≤ appellantReceipt + tribunalAppealDays := by
  exact ⟨0, 15, 35, by decide⟩

private inductive DisputeAuthority where
  | districtJudge
  | districtMagistrate
  deriving DecidableEq

private def section16Reference : DisputeAuthority := .districtJudge

private def section18Allocation (listedCompensationDispute : Bool) : DisputeAuthority :=
  if listedCompensationDispute then .districtJudge else .districtMagistrate

theorem a_non_compensation_relocation_dispute_can_point_to_two_authorities :
    appointedDate .rightOfWayDisputes = some 20240626 ∧
      section16Reference ≠ section18Allocation false := by
  decide

private def newFinancialDisincentivePhase : Nat := 30
private def inspectionAmendmentPhase : Nat := 60
private def quarterlyReportAmendmentPhase : Nat := 60
private def regulatoryReviewPhase : Nat := 90

theorem new_trai_financial_disincentives_precede_the_referenced_amendments :
    newFinancialDisincentivePhase < inspectionAmendmentPhase ∧
      newFinancialDisincentivePhase < quarterlyReportAmendmentPhase ∧
      newFinancialDisincentivePhase < regulatoryReviewPhase := by
  decide

private def subscriberExceptionDays : List Nat := [60, 90]

theorem fixed_publication_deadlines_can_precede_the_subscriber_trigger :
    ∃ thresholdMonthEnd : Nat,
      subscriberExceptionDays.all (· < thresholdMonthEnd) = true ∧
      subscriberExceptionDays.all (fun window => decide (thresholdMonthEnd < thresholdMonthEnd + window)) = true := by
  exact ⟨120, by decide⟩

end Legal.IndiaTelecomAuthorisation
