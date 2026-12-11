import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaGovernmentSavingsClaims

-- Comparison dates use YYYYMMDD. The comparison keeps the former tariff before each date.
private def gazetteFeeAbolition : Nat := 20250402
private def manualFeeAbolition : Nat := 20250403

private def formerNominationFeeBefore (effective date : Nat) : Nat :=
  if date < effective then 50 else 0

theorem gazette_and_manual_differ_on_april_two_nomination_fee :
    formerNominationFeeBefore gazetteFeeAbolition 20250402 = 0 ∧
    formerNominationFeeBefore manualFeeAbolition 20250402 = 50 := by
  decide

private inductive Designator where
  | guardian
  | selfOperatingMinor
  deriving DecidableEq

private def statutoryDesignatorsForMinor : List Designator := [.guardian]
private def manualDesignatorsForMinor : List Designator := [.guardian, .selfOperatingMinor]

theorem self_operating_minor_is_named_by_manual_as_a_designator :
    manualDesignatorsForMinor.contains .selfOperatingMinor = true ∧
    statutoryDesignatorsForMinor.contains .selfOperatingMinor = false := by
  decide

-- Abstract time points for a still-open account after its term ends.
private def openingDay : Nat := 0
private def maturityDay : Nat := 365
private def changeApplicationDay : Nat := 370

theorem manual_after_opening_window_extends_past_rule_maturity_cutoff :
    openingDay < changeApplicationDay ∧ ¬ changeApplicationDay < maturityDay := by
  decide

private def statuteRequiresNamedReceiverForMinorNominee : Bool := false
private def ruleRequiresNamedReceiverForMinorNominee : Bool := true
private def rulePaymentHasGuardianFallback : Bool := true

theorem rule_requires_minor_receiver_appointment_but_payment_has_a_fallback :
    statuteRequiresNamedReceiverForMinorNominee = false ∧
    ruleRequiresNamedReceiverForMinorNominee = true ∧
    rulePaymentHasGuardianFallback = true := by
  decide

private inductive NominationFormEffect where
  | replacePrevious
  | recordFirst
  | cancelOnly
  deriving DecidableEq

private def formTenEffects : List NominationFormEffect := [.replacePrevious, .recordFirst]

theorem nomination_form_has_no_cancellation_only_effect_box :
    formTenEffects.contains .replacePrevious = true ∧
    formTenEffects.contains .cancelOnly = false := by
  decide

private def generalRulesNoPanForm : Nat := 60
private def postalOrderNoPanDeclaration : Nat := 97
private def postalOrderReportingForm : Nat := 98

theorem no_pan_declaration_keeps_the_old_number_in_the_savings_rules :
    generalRulesNoPanForm ≠ postalOrderNoPanDeclaration ∧
    postalOrderNoPanDeclaration ≠ postalOrderReportingForm := by
  decide

private inductive HeirshipEvidence where
  | successionCertificate
  | probate
  | lettersOfAdministration
  | tahsildarCertificate
  deriving DecidableEq

private def ruleEvidenceForUndisputedAboveLimit : List HeirshipEvidence :=
  [.successionCertificate, .probate, .lettersOfAdministration, .tahsildarCertificate]

private def formElevenEvidenceField : List HeirshipEvidence :=
  [.successionCertificate, .probate, .lettersOfAdministration]

theorem above_limit_rule_has_a_heir_certificate_absent_from_form_eleven :
    ruleEvidenceForUndisputedAboveLimit.contains .tahsildarCertificate = true ∧
    formElevenEvidenceField.contains .tahsildarCertificate = false := by
  decide

private def exampleNoNominationClaim : Nat := 500000
private def ordinaryProofFreeLimit : Nat := 500000
private def formPermitsStrikingCourtEvidence (validNomination : Bool) : Bool :=
  validNomination

theorem no_nomination_claim_can_fit_discretionary_route_but_fail_form_strike_note :
    exampleNoNominationClaim ≤ ordinaryProofFreeLimit ∧
    formPermitsStrikingCourtEvidence false = false := by
  decide

-- Witnesses distinct from the claimant. The example uses a signature.
private def routineWitnessesOnSignedGazetteClaim : Nat := 0
private def routineWitnessesOnPublicPostalClaim : Nat := 2

theorem signed_postal_claim_form_requires_two_witness_records :
    routineWitnessesOnSignedGazetteClaim < routineWitnessesOnPublicPostalClaim ∧
    routineWitnessesOnPublicPostalClaim = 2 := by
  decide

private def exampleDepositorLeftValidWill : Bool := true
private def formsRequiringIntestacy : List Nat := [13, 14]

theorem affidavit_and_disclaimer_both_require_intestacy_in_the_will_example :
    exampleDepositorLeftValidWill = true ∧
    formsRequiringIntestacy.contains 13 = true ∧
    formsRequiringIntestacy.contains 14 = true := by
  decide

private def consentToCollectionRetainsShare : Bool := true
private def formFourteenRetainsDisclaimersShare : Bool := false

theorem inability_to_attend_does_not_make_collection_authority_a_disclaimer :
    consentToCollectionRetainsShare = true ∧
    formFourteenRetainsDisclaimersShare = false := by
  decide

private inductive Recipient where
  | registeredNominee
  | probateHolder
  | lastNomineesHeir
  deriving DecidableEq

-- The witness has a live nominee, probate produced before sanction, and no restraining order.
private def recipientWhenNominationInForceUnderSectionFourA : Recipient := .registeredNominee
private def recipientOnEarlierProbateUnderPostalNoteFour : Recipient := .probateHolder

theorem earlier_probate_and_valid_nomination_select_different_recipients_in_the_texts :
    recipientWhenNominationInForceUnderSectionFourA ≠ recipientOnEarlierProbateUnderPostalNoteFour := by
  decide

-- The form was made with the depositor alive. The recording delay was due to the postal office.
private def validNominationSignedDay : Nat := 1
private def depositorDeathDay : Nat := 2
private def approvedNominationEntryDay : Nat := 3
private def manualPermitsPosthumousEntry : Bool := true

theorem later_postal_registration_can_follow_the_death_it_must_precede :
    validNominationSignedDay < depositorDeathDay ∧
    depositorDeathDay < approvedNominationEntryDay ∧
    manualPermitsPosthumousEntry = true := by
  decide

private def chapterNineteenRuleNumbers : List Nat := [172, 173, 174]
private def printedDelegationTableRule : Nat := 4
private def actualDelegationTableRule : Nat := 172
private def aboveLimitCitesNoteBelowLegalEvidenceProcedure : Bool := true
private def aboveLimitEvidenceListIsInBodyOfProcedure : Bool := true

theorem references_to_claim_evidence_and_sanction_table_miss_their_locations :
    chapterNineteenRuleNumbers.contains printedDelegationTableRule = false ∧
    chapterNineteenRuleNumbers.contains actualDelegationTableRule = true ∧
    aboveLimitCitesNoteBelowLegalEvidenceProcedure = true ∧
    aboveLimitEvidenceListIsInBodyOfProcedure = true := by
  decide

private inductive NomineeCapacity where
  | owner
  | trustee

private def lastNomineeRecipientInManual (_capacity : NomineeCapacity) : Recipient :=
  .lastNomineesHeir

theorem last_nominee_payment_instruction_does_not_distinguish_owner_and_trustee :
    lastNomineeRecipientInManual .owner = .lastNomineesHeir ∧
    lastNomineeRecipientInManual .trustee = .lastNomineesHeir := by
  decide

private def evidenceLawCommencement : Nat := 20240701
private def manualCorrectedThrough : Nat := 20260331
private def manualEvidenceSections : Nat × Nat := (107, 108)
private def currentEvidenceSections : Nat × Nat := (110, 111)

theorem missing_person_rule_cites_older_sections_after_evidence_law_replacement :
    evidenceLawCommencement ≤ manualCorrectedThrough ∧
    manualEvidenceSections ≠ currentEvidenceSections := by
  decide

private def missingCaseChecklist (fir policeReport courtProof indemnity : Bool) : Bool :=
  fir && (policeReport || courtProof) && indemnity
private def courtFindingCondition (courtProof : Bool) : Bool := courtProof

theorem police_only_missing_record_satisfies_checklist_but_fails_court_condition :
    missingCaseChecklist true true false true = true ∧
    courtFindingCondition false = false := by
  decide

private def mainlandChinaInManualConventionList : Bool := true
private def indiaObjectedToMainlandChinaAccession : Bool := true
private def kosovoInManualConventionList : Bool := true
private def conventionInForceBetweenIndiaAndKosovo : Bool := false

theorem postal_convention_list_includes_two_origins_without_the_claimed_treaty_relation :
    mainlandChinaInManualConventionList = true ∧
    indiaObjectedToMainlandChinaAccession = true ∧
    kosovoInManualConventionList = true ∧
    conventionInForceBetweenIndiaAndKosovo = false := by
  decide

private def individualNomineesExamplePercentage : Nat := 25
private def publicFormClaimsPercentageOfBalance : Nat := 100

theorem individual_nominees_share_can_be_less_than_whole_balance_on_public_form :
    0 < individualNomineesExamplePercentage ∧
    individualNomineesExamplePercentage < publicFormClaimsPercentageOfBalance := by
  decide

private def exampleEligibleBalanceAtDeath : Nat := 490000
private def exampleSubsequentAccruedInterest : Nat := 20000

theorem threshold_test_can_change_when_interest_after_death_is_included :
    exampleEligibleBalanceAtDeath ≤ ordinaryProofFreeLimit ∧
    ordinaryProofFreeLimit < exampleEligibleBalanceAtDeath + exampleSubsequentAccruedInterest := by
  decide

-- The surviving spouse meets the additional retirement and timing conditions in this witness.
private def exampleRetiredSpouseAge : Nat := 56
private def retiredEntrantMinimumAge : Nat := 55
private def agePrintedInPostalContinuationTable : Nat := 60

theorem retirement_eligible_spouse_can_be_younger_than_postal_continuation_table_age :
    retiredEntrantMinimumAge ≤ exampleRetiredSpouseAge ∧
    exampleRetiredSpouseAge < agePrintedInPostalContinuationTable := by
  decide

-- Days measured from the date of death.
private def exampleSukanyaClosureDay : Nat := 10
private def exampleSukanyaPaymentDay : Nat := 15

theorem sukanya_closure_endpoint_can_differ_from_preceding_payment_day :
    exampleSukanyaClosureDay < exampleSukanyaPaymentDay ∧
    exampleSukanyaClosureDay ≠ exampleSukanyaPaymentDay - 1 := by
  decide

private def falseEvidenceClauseCitedBySavingsAct : Nat := 193
private def reenactedFalseEvidenceClause : Nat := 229
private def penalCodeReplacementEffective : Nat := 20240701

theorem savings_oath_provision_retains_pre_replacement_penal_code_citation :
    penalCodeReplacementEffective ≤ 20261209 ∧
    falseEvidenceClauseCitedBySavingsAct ≠ reenactedFalseEvidenceClause := by
  decide

end Legal.IndiaGovernmentSavingsClaims
