import LegalProofs.History

/-!
# Digital personal data protection rollout

The audit supplies the published inputs and qualifications for these models.
Calendar dates compared for ordering have the format YYYYMMDD.
-/

set_option autoImplicit false

namespace Legal.IndiaDataProtectionRollout

private def gazetteIssueDate : Nat := 20251113
private def electronicCopyDate : Nat := 20251114
private def launchReleaseStartDate : Nat := 20261113

private def oneYearLater (day : Nat) : Nat := day + 10000

theorem gazette_dates_yield_distinct_registration_anniversaries :
    oneYearLater gazetteIssueDate = launchReleaseStartDate ∧
      oneYearLater electronicCopyDate ≠ launchReleaseStartDate := by
  decide

private def boardSeats : Nat := 5
private def appointeesIdentifiedInPublicRecord : Nat := 0
private def registrationIntakeOpened : Bool := true

theorem intake_can_open_without_enough_identified_appointees_for_a_meeting :
    registrationIntakeOpened = true ∧
      3 * appointeesIdentifiedInPublicRecord < boardSeats := by
  decide

private inductive Phase where
  | publication
  | oneYear
  | eighteenMonths
  deriving DecidableEq, Ord

private def consentManagerInquiryPhase : Phase := .oneYear
private def boardInquiryProcedurePhase : Phase := .eighteenMonths
private def boardPenaltyPhase : Phase := .eighteenMonths

theorem consent_manager_inquiry_opens_before_its_procedure_and_penalty :
    compare consentManagerInquiryPhase boardInquiryProcedurePhase = .lt ∧
      compare consentManagerInquiryPhase boardPenaltyPhase = .lt := by
  decide

private def registrationOrderPhase : Phase := .oneYear
private def tribunalJurisdictionAmendmentPhase : Phase := .publication
private def appealRightPhase : Phase := .eighteenMonths
private def appealProcedurePhase : Phase := .eighteenMonths

theorem rule4_orders_can_precede_the_ordinary_tribunal_appeal :
    compare tribunalJurisdictionAmendmentPhase registrationOrderPhase = .lt ∧
      compare registrationOrderPhase appealRightPhase = .lt ∧
      compare registrationOrderPhase appealProcedurePhase = .lt := by
  decide

private inductive BoardMember where
  | senior
  | junior
  deriving DecidableEq

private def statutoryActingChair : BoardMember := .senior
private def membersPresentAtMeeting : List BoardMember := [.senior, .junior]

theorem meeting_choice_can_differ_from_the_statutory_acting_chair :
    ∃ chosen : BoardMember,
      membersPresentAtMeeting.contains chosen = true ∧ chosen ≠ statutoryActingChair := by
  exact ⟨.junior, by decide⟩

private def firstInquiryPeriodMonths : Nat := 6
private def monthsPerExtension : Nat := 3
private def monthsAllowedWithExtensions (extensions : Nat) : Nat :=
  firstInquiryPeriodMonths + monthsPerExtension * extensions

theorem per_extension_limit_does_not_supply_a_total_inquiry_limit :
    ∀ ceiling : Nat, ∃ extensions : Nat, ceiling < monthsAllowedWithExtensions extensions := by
  intro ceiling
  refine ⟨ceiling, ?_⟩
  have scaled : ceiling ≤ monthsPerExtension * ceiling := by
    simpa only [Nat.one_mul] using Nat.mul_le_mul_right ceiling (by decide : 1 ≤ monthsPerExtension)
  exact Nat.lt_of_le_of_lt scaled (Nat.lt_add_of_pos_left (by decide : 0 < firstInquiryPeriodMonths))

private def citedPublicServantAddress : Nat × Nat := (1860, 21)
private def successorPublicServantAddress : Nat × Nat × Nat := (2023, 2, 28)
private def penalCodeRepealDate : Nat := 20240701

theorem board_public_servant_deeming_provision_cites_the_repealed_code :
    penalCodeRepealDate < gazetteIssueDate ∧
      citedPublicServantAddress.1 ≠ successorPublicServantAddress.1 ∧
      citedPublicServantAddress.2 ≠ successorPublicServantAddress.2.1 := by
  decide

private def publishedGrievanceObject : Option String := none
private def grievanceDaysInRule14 : Nat := 90

theorem rule14_grievance_sentence_gives_a_period_without_a_publication_object :
    publishedGrievanceObject = none ∧ 0 < grievanceDaysInRule14 := by
  decide

private inductive ProcessingBasis where
  | expressConsent
  | voluntaryProvisionUnderSection7a

private def actRightsCover : ProcessingBasis → Bool
  | .expressConsent => true
  | .voluntaryProvisionUnderSection7a => true

private def rule14FormalConsentReading : ProcessingBasis → Bool
  | .expressConsent => true
  | .voluntaryProvisionUnderSection7a => false

theorem a_formal_consent_reading_of_rule14_is_narrower_than_the_act :
    actRightsCover .voluntaryProvisionUnderSection7a = true ∧
      rule14FormalConsentReading .voluntaryProvisionUnderSection7a = false := by
  decide

private def actErases (purposeStillServed consentWithdrawn otherLawRequiresRetention : Bool) : Bool :=
  (!purposeStillServed || consentWithdrawn) && !otherLawRequiresRetention

private def literalRule8Erases (oneYearElapsed furtherRetentionRequired : Bool) : Bool :=
  oneYearElapsed && !furtherRetentionRequired

theorem rule8_one_year_erasure_text_can_reach_data_for_a_continuing_purpose :
    actErases true false false = false ∧ literalRule8Erases true false = true := by
  decide

private def formerRtiClauseJ
    (personal relatesToPublicActivity unwarrantedInvasion largerPublicInterest : Bool) : Bool :=
  personal && (!relatesToPublicActivity || unwarrantedInvasion) && !largerPublicInterest

private def currentRtiClauseJ (personal : Bool) : Bool := personal
private def rtiAmendmentPhase : Phase := .publication
private def dpdpAccessRightPhase : Phase := .eighteenMonths

theorem broader_rti_clause_begins_before_the_data_access_right :
    formerRtiClauseJ true true false false = false ∧ currentRtiClauseJ true = true ∧
      compare rtiAmendmentPhase dpdpAccessRightPhase = .lt := by
  decide

private def biharAadhaarNotificationDate : Nat := 20260209
private def earliestOrdinaryDataFiduciaryDutyDate : Nat := 20270513

theorem bihar_privacy_recital_predates_the_data_fiduciary_duties :
    gazetteIssueDate < biharAadhaarNotificationDate ∧
      biharAadhaarNotificationDate < earliestOrdinaryDataFiduciaryDutyDate := by
  decide

end Legal.IndiaDataProtectionRollout
