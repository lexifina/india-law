/-!
Models for ESI-REGULATIONS-ROLLOUT-AUDIT.md.
The dates, labels, terms and instrument status are read from the sources.
Theorems check the stated comparisons and conditional examples.
-/
namespace IndiaESIRegulationRollout

-- ESI01. Use day-of-year labels in the 2026 Gregorian calendar.
def draftMastheadDay : Nat := 203
def draftElectronicIdentifierDay : Nat := 210
def minimumConsultationDays : Nat := 45

theorem the_two_draft_date_indicators_produce_different_consultation_bounds :
    draftMastheadDay + minimumConsultationDays = 248 ∧
    draftElectronicIdentifierDay + minimumConsultationDays = 255 ∧
    draftMastheadDay < draftElectronicIdentifierDay := by
  decide

-- ESI02. The final regulation, the wage notice and the exemption notice name different targets.
inductive PriorInstrument where
  | generalRegulations
  | centralRule (number : Nat)
  deriving DecidableEq

def finalRegulationsSupersede : PriorInstrument := .generalRegulations
def wageNoticeSupersedes : PriorInstrument := .centralRule 50
def exemptionNoticeReferences : PriorInstrument := .centralRule 52
def savedEarlierAct (withinSaving : Bool) : Bool := withinSaving

theorem the_esi_instruments_have_three_distinct_transition_addresses :
    finalRegulationsSupersede ≠ wageNoticeSupersedes ∧
    wageNoticeSupersedes ≠ exemptionNoticeReferences ∧
    finalRegulationsSupersede ≠ exemptionNoticeReferences ∧
    savedEarlierAct true = true := by
  decide

-- ESI03. The average daily wage is a separate input from monthly wages.
def ordinaryMonthlyMemberCeiling : Nat := 21000
def disabilityMonthlyMemberCeiling : Nat := 25000
def oldRule52DailyAmount : Nat := 176

def withinMemberCeiling (monthlyWage : Nat) (qualifyingDisability : Bool) : Bool :=
  decide (monthlyWage ≤ if qualifyingDisability then disabilityMonthlyMemberCeiling
                       else ordinaryMonthlyMemberCeiling)

def withinEmployeeContributionExemption (averageDailyWage : Nat) : Bool :=
  decide (averageDailyWage ≤ oldRule52DailyAmount)

theorem monthly_membership_and_daily_contribution_exemption_use_distinct_tests :
    withinMemberCeiling 22000 false = false ∧ withinMemberCeiling 22000 true = true ∧
    withinEmployeeContributionExemption 176 = true ∧ withinEmployeeContributionExemption 177 = false := by
  decide

-- ESI04. This is the visible sequence in both language editions.
def englishInjurySubregulations : List Nat := [1, 2, 3, 4, 6]
def hindiInjurySubregulations : List Nat := [1, 2, 3, 4, 6]

theorem both_editions_of_the_injury_claim_provision_skip_five :
    englishInjurySubregulations = hindiInjurySubregulations ∧
    !englishInjurySubregulations.contains 5 = true ∧ englishInjurySubregulations.contains 6 = true := by
  decide

-- ESI05. The optional order date concerns administration under 29A and 29B.
def automaticClaimRouteAvailable (day : Nat) (directorOrderDate : Option Nat) : Bool :=
  directorOrderDate.any (fun start => decide (start ≤ day))

theorem the_deemed_claim_route_begins_at_the_modeled_director_order_date :
    automaticClaimRouteAvailable 0 none = false ∧
    automaticClaimRouteAvailable 4 (some 5) = false ∧
    automaticClaimRouteAvailable 5 (some 5) = true := by
  decide

-- ESI06. Model the employer's automatic filing input and the fallback independently.
def eligibleForDeemedPayment (digitalCertificate return8B bankReady : Bool) : Bool :=
  digitalCertificate && return8B && bankReady

def fallbackMayProceed (otherwiseEligible appropriateClaim : Bool) : Bool :=
  otherwiseEligible && appropriateClaim

theorem the_form_8b_condition_gates_deemed_payment_and_the_claim_route_survives :
    eligibleForDeemedPayment true true true = true ∧ eligibleForDeemedPayment true false true = false ∧
    fallbackMayProceed true true = true ∧ fallbackMayProceed true false = false := by
  decide

-- ESI07. Compare the printed general wording with the section 41 list.
inductive Benefit where
  | sickness
  | maternity
  | temporaryDisablement
  | permanentDisablement
  deriving DecidableEq

def specifiedConcurrentBenefits : List Benefit :=
  [.sickness, .maternity, .temporaryDisablement]

def withinSection41Choice (left right : Benefit) : Bool :=
  left != right && specifiedConcurrentBenefits.contains left && specifiedConcurrentBenefits.contains right

def withinLiteralRegulationChoice (left right : Benefit) : Bool := left != right

theorem regulation_29c_prints_a_broader_description_than_the_section_41_list :
    withinSection41Choice .sickness .temporaryDisablement = true ∧
    withinSection41Choice .sickness .permanentDisablement = false ∧
    withinLiteralRegulationChoice .sickness .permanentDisablement = true := by
  decide

-- ESI08. Compare only the printed age tests. All other eligibility inputs are held fixed.
def esiAgeText (ageInMonths : Nat) : Bool := decide (ageInMonths ≤ 3)
def earlierChapterSixAgeText (ageInMonths : Nat) : Bool := decide (ageInMonths < 3)
def chapterSixAsReadByCourt (_ageInMonths : Nat) : Bool := true

theorem the_esi_age_text_remains_after_the_ruling_on_the_parallel_chapter :
    esiAgeText 3 = true ∧ earlierChapterSixAgeText 3 = false ∧
    esiAgeText 4 = false ∧ chapterSixAsReadByCourt 4 = true := by
  decide

-- ESI09. The transcribed Snellen fractions all have numerator six.
def englishExtendedSicknessDenominator : Nat := 60
def hindiExtendedSicknessDenominator : Nat := 6
def englishDischargeListDenominator : Nat := 6
def hindiDischargeListDenominator : Nat := 6

theorem the_english_and_hindi_extended_sickness_tables_print_different_thresholds :
    englishExtendedSicknessDenominator ≠ hindiExtendedSicknessDenominator ∧
    englishDischargeListDenominator = hindiDischargeListDenominator ∧
    hindiExtendedSicknessDenominator = hindiDischargeListDenominator := by
  decide

-- ESI10. These are calendar-month labels and the separate digital validity period.
def draftDisablementCertificateMonth : Nat := 1
def finalDisablementCertificateMonth : Nat := 4
def finalDependantsCertificateMonth : Nat := 1
def digitalDisablementValidityMonths : Nat := 12

theorem the_final_life_certificate_months_diverge_by_benefit :
    draftDisablementCertificateMonth = finalDependantsCertificateMonth ∧
    finalDisablementCertificateMonth ≠ finalDependantsCertificateMonth ∧
    digitalDisablementValidityMonths = 12 := by
  decide

-- ESI11. Conditionally model the ordinary appeal window and express condonation.
def appealDays : Nat := 90
def ordinaryCourtYears : Nat := 3

def medicalAppealTimeTest (elapsedDays : Nat) (delayExcused : Bool) : Bool :=
  decide (elapsedDays ≤ appealDays) || delayExcused

theorem medical_appeals_have_their_own_ordinary_period_and_condonation :
    medicalAppealTimeTest 90 false = true ∧ medicalAppealTimeTest 91 false = false ∧
    medicalAppealTimeTest 91 true = true ∧ ordinaryCourtYears = 3 := by
  decide

-- ESI12. Simplified whole-year comparisons under regulation 119.
def firstProceedingYears : Nat := 5
def regulationCourtYears : Nat := 3
def totalRecoveryYears : Nat := 8
def declaredAmountYears : Nat := 5

def courtRecoveryTimeTest (yearsAfterFirstClaim yearsAfterPeriod : Nat) : Bool :=
  decide (yearsAfterFirstClaim ≤ regulationCourtYears) &&
  decide (yearsAfterPeriod ≤ totalRecoveryYears)

theorem the_esi_recovery_proviso_combines_two_distinct_limits :
    firstProceedingYears + regulationCourtYears = totalRecoveryYears ∧
    courtRecoveryTimeTest 2 8 = true ∧ courtRecoveryTimeTest 2 9 = false ∧
    declaredAmountYears < totalRecoveryYears := by
  decide

-- ESI13. Use a bounded example where the overlap is in the same pay period.
def adjustmentAmount (benefitReceived : Bool) (benefit : Nat) : Nat :=
  if benefitReceived then benefit else 0

theorem the_final_leave_pay_formula_waits_for_receipt_and_restores_a_reversed_adjustment :
    adjustmentAmount false 20 = 0 ∧
    100 - adjustmentAmount true 20 = 80 ∧
    (100 - adjustmentAmount true 20) + (20 - 15) = 85 ∧ 85 + 15 = 100 := by
  decide

-- ESI14. The form heading and the printed internal subjects identify the two addresses.
def draftAccidentBookReference : Nat := 66
def finalAccidentBookReference : Nat := 53
def commutationRegulation : Nat := 66
def accidentBookRegulation : Nat := 53

theorem the_final_accident_book_form_points_to_the_accident_book_rule :
    draftAccidentBookReference = commutationRegulation ∧
    finalAccidentBookReference = accidentBookRegulation ∧
    draftAccidentBookReference ≠ finalAccidentBookReference := by
  decide

-- ESI15. Model a dishonest false submission under the identified Code clause.
def draftClaimFormFine : Nat := 2000
def finalClaimFormFine : Nat := 50000
def section133FalseSubmissionFine : Nat := 50000
def dishonestFalseSubmission (falseStatement dishonest : Bool) : Bool :=
  falseStatement && dishonest

theorem the_form_updates_the_fine_and_the_code_has_a_dishonesty_condition :
    draftClaimFormFine < finalClaimFormFine ∧
    finalClaimFormFine = section133FalseSubmissionFine ∧
    dishonestFalseSubmission true false = false ∧ dishonestFalseSubmission true true = true := by
  decide

-- ESI16. The ordinary re-nomination clock does not extend the old nomination.
def daysForFreshNomination : Nat := 90
def oldNominationValid (newFamily : Bool) : Bool := !newFamily

theorem the_previous_nomination_ends_during_the_fresh_filing_window :
    oldNominationValid true = false ∧ 30 < daysForFreshNomination ∧
    oldNominationValid false = true := by
  decide

-- ESI17. These are the three express safeguards in the final provision.
def relaxationProcedure (inPublicInterest writtenReason submittedForRatification : Bool) : Bool :=
  inPublicInterest && writtenReason && submittedForRatification

theorem relaxation_adds_reasons_public_interest_and_ratification_submission :
    relaxationProcedure true true true = true ∧
    relaxationProcedure true false true = false ∧
    relaxationProcedure true true false = false ∧ relaxationProcedure false true true = false := by
  decide

-- ESI18. The comparison tracks the opening words separately from the provisos.
def draftMainAccidentClauseNamesRecipients : Bool := true
def finalMainAccidentClauseNamesRecipients : Bool := false
def finalAccidentProvisosNameRecipients : Bool := true

theorem accident_report_recipients_move_out_of_the_opening_clause :
    draftMainAccidentClauseNamesRecipients = true ∧ finalMainAccidentClauseNamesRecipients = false ∧
    finalAccidentProvisosNameRecipients = true := by
  decide

end IndiaESIRegulationRollout
