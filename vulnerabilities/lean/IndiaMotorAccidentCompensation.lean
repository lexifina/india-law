/-!
# Motor accident compensation and cashless treatment

These theorems check consequences of facts transcribed from the cited instruments.
Example dates, case inputs and the interpretations used each have a stated scope
in MOTOR-ACCIDENT-COMPENSATION-AUDIT.md.
-/

namespace IndiaMotorAccidentCompensation

private def claimsRewriteInForce (date : Nat) : Bool :=
  decide (20220401 ≤ date)

theorem the_claims_substitution_begins_at_the_notified_2022_date :
    claimsRewriteInForce 20190809 = false ∧
    claimsRewriteInForce 20220331 = false ∧
    claimsRewriteInForce 20220401 = true := by
  decide

private def incorporatedProvisionSurvives (applied repealed saved : Bool) : Bool :=
  applied && (!repealed || saved)

theorem repeal_of_the_spent_amending_act_preserves_the_incorporated_change :
    incorporatedProvisionSurvives true true true = true ∧
    incorporatedProvisionSurvives true true false = false ∧
    incorporatedProvisionSurvives false true true = false := by
  decide

private def chapterXReservationIsStale (date : Nat) : Bool :=
  claimsRewriteInForce date && decide (date < 20260815)

theorem the_chapter_x_reservation_survives_only_between_omission_and_repair :
    chapterXReservationIsStale 20220331 = false ∧
    chapterXReservationIsStale 20220401 = true ∧
    chapterXReservationIsStale 20260814 = true ∧
    chapterXReservationIsStale 20260815 = false := by
  decide

private def electionCrossReference : Nat × Nat := (1923, 8)
private def socialSecurityRepeal : Nat × Nat := (1923, 8)
private def electionReferenceReviewDate : Nat := 20260815
private def employeeCompensationRepealDate : Nat := 20251121

theorem the_election_text_names_the_repealed_1923_enactment :
    electionCrossReference = socialSecurityRepeal ∧
    employeeCompensationRepealDate < electionReferenceReviewDate := by
  decide

private def compensationLayingReferences : List String := ["161(3)", "163A(4)", "164"]
private def substitutedCompensationSections : List String :=
  ["159", "160", "161", "162", "163", "164", "164A", "164B", "164C", "164D"]

theorem the_laying_list_still_contains_the_removed_163a_target :
    compensationLayingReferences.contains "163A(4)" = true ∧
    substitutedCompensationSections.contains "163A" = false ∧
    substitutedCompensationSections.contains "163" = true := by
  decide

private def oldSolatiumAuthority : Nat × Nat := (163, 1)
private def oldSchemeLocatorInFundDiscontinuance : Nat × Nat := (161, 3)
private def successorHitAndRunAuthority : Nat × Nat := (161, 3)

theorem the_old_solatium_locator_differs_from_the_fund_transition_reference :
    oldSolatiumAuthority ≠ oldSchemeLocatorInFundDiscontinuance ∧
    oldSchemeLocatorInFundDiscontinuance = successorHitAndRunAuthority := by
  decide

private def useSubstitutedInsuranceTerms (savedPolicy : Bool) : Bool :=
  !savedPolicy

theorem a_policy_covered_by_section147_uses_its_saved_terms :
    useSubstitutedInsuranceTerms true = false ∧
    useSubstitutedInsuranceTerms false = true := by
  decide

private def transferApplicationDays (newText : Bool) : Nat :=
  if newText then 30 else 14

private def transferRecord (newText : Bool) (transferDay applicationDay : Nat) :
    Nat × Bool :=
  (transferDay, decide (applicationDay ≤ transferDay + transferApplicationDays newText))

theorem the_application_window_changed_while_deemed_transfer_starts_at_the_vehicle_transfer :
    transferRecord false 7 27 = (7, false) ∧
    transferRecord true 7 27 = (7, true) := by
  decide

private def settlementSection : Nat := 149
private def awardSatisfactionSection : Nat := 150
private def amendedImpleaderReference : Nat := 150

theorem the_award_defence_reference_tracks_section150_after_renumbering :
    amendedImpleaderReference = awardSatisfactionSection ∧
    amendedImpleaderReference ≠ settlementSection := by
  decide

private def pendingClaimLapses (section164Payment acceptedUnderSection149 : Bool) : Bool :=
  section164Payment && acceptedUnderSection149

theorem a_qualifying_no_fault_acceptance_lapses_the_claim_petition :
    pendingClaimLapses true false = false ∧
    pendingClaimLapses true true = true ∧
    pendingClaimLapses false true = false := by
  decide

private def hitAndRunFundRefund (priorCompensation laterPayment : Nat)
    (qualifyingExGratia : Bool) : Nat :=
  if qualifyingExGratia then 0 else min priorCompensation laterPayment

private def noFaultBalance (fixedAmount laterPayment : Nat) (qualifyingExGratia : Bool) : Nat :=
  if qualifyingExGratia then fixedAmount else fixedAmount - laterPayment

theorem qualifying_ex_gratia_amounts_are_excluded_from_both_specified_transactions :
    hitAndRunFundRefund 50000 20000 true = 0 ∧
    hitAndRunFundRefund 50000 20000 false = 20000 ∧
    noFaultBalance 250000 20000 true = 250000 ∧
    noFaultBalance 250000 20000 false = 230000 := by
  decide

private def schemeContraventionRemedy (date : Nat) : Bool × Nat × Nat :=
  if date < 20260815 then (true, 25000, 500000) else (false, 100000, 500000)

theorem the_scheme_contravention_remedy_changes_at_the_august_commencement :
    schemeContraventionRemedy 20260814 = (true, 25000, 500000) ∧
    schemeContraventionRemedy 20260815 = (false, 100000, 500000) := by
  decide

private def ayitiDismissalBar (orderApplies coveredForum section166Ground : Bool) : Bool :=
  orderApplies && coveredForum && section166Ground

theorem the_ayiti_interim_order_blocks_the_specified_dismissal_ground_during_pendency :
    ayitiDismissalBar true true true = true ∧
    ayitiDismissalBar true true false = false ∧
    ayitiDismissalBar false true true = false := by
  decide

private def satisfiesAmendedFilingTime (month : Nat) (sufficientCause : Bool) : Bool :=
  decide (month ≤ 6) || (sufficientCause && decide (month ≤ 6 + 12))

theorem the_new_limitation_proviso_adds_twelve_months_if_sufficient_cause_is_found :
    satisfiesAmendedFilingTime 6 false = true ∧
    satisfiesAmendedFilingTime 17 false = false ∧
    satisfiesAmendedFilingTime 17 true = true ∧
    satisfiesAmendedFilingTime 18 true = true ∧
    satisfiesAmendedFilingTime 19 true = false := by
  decide

private def disposalReasonsRequirementMet (monthsFromReceipt : Nat) (recorded : Bool) : Bool :=
  decide (monthsFromReceipt ≤ 12) || recorded

theorem missing_the_section168_disposal_target_requires_written_reasons :
    disposalReasonsRequirementMet 12 false = true ∧
    disposalReasonsRequirementMet 13 false = false ∧
    disposalReasonsRequirementMet 13 true = true := by
  decide

private def appealMeetsAmountFloor (disputed : Nat) : Bool :=
  decide (100000 ≤ disputed)

private def payerAppealDeposit (award : Nat) : Nat :=
  min 25000 (award / 2)

theorem the_appeal_floor_and_payer_deposit_use_different_amounts :
    appealMeetsAmountFloor 99999 = false ∧
    appealMeetsAmountFloor 100000 = true ∧
    payerAppealDeposit 40000 = 20000 ∧
    payerAppealDeposit 140000 = 25000 := by
  decide

private def reporterWithin48Hours (start report : Nat) : Bool :=
  decide (report ≤ start + 48)

theorem the_far_form_clock_can_run_later_than_the_annexure_clock :
    reporterWithin48Hours 0 50 = false ∧
    reporterWithin48Hours 9 50 = true := by
  decide

private def withinThreeCalendarMonths (m1 m2 m3 dayOffset : Nat) : Bool :=
  decide (dayOffset ≤ m1 + m2 + m3)

private def withinDarDays (dayOffset : Nat) : Bool :=
  decide (dayOffset ≤ 90)

theorem the_statutory_calendar_period_and_rule_day_period_can_diverge :
    withinThreeCalendarMonths 28 31 30 90 = false ∧ withinDarDays 90 = true ∧
    withinThreeCalendarMonths 31 30 31 91 = true ∧ withinDarDays 91 = false := by
  decide

private def victimInformationForm : String := "VI"
private def minorVictimInformationForm : String := "VI-A"
private def officerDetailedReportForm : String := "VII"

theorem form_vii_is_the_officers_detailed_report_and_form_vi_is_victim_information :
    (victimInformationForm, minorVictimInformationForm, officerDetailedReportForm) =
      ("VI", "VI-A", "VII") ∧
    [victimInformationForm, minorVictimInformationForm].contains officerDetailedReportForm =
      false := by
  decide

private def applicationForCompensation (claimantFiled section159Forwarded : Bool) : Bool :=
  claimantFiled || section159Forwarded

theorem the_forwarded_report_can_supply_an_application_independently_of_a_claimant_filing :
    applicationForCompensation false true = true ∧
    applicationForCompensation true false = true ∧
    applicationForCompensation false false = false := by
  decide

private def delhiRule9Locator : String := "158(6)"
private def delhiFormLocator : String := "158(6)"
private def currentAccidentReportLocator : String := "159"

theorem the_delhi_rule_and_form_retain_the_prior_section158_locator :
    delhiRule9Locator = delhiFormLocator ∧
    delhiRule9Locator ≠ currentAccidentReportLocator ∧
    delhiFormLocator ≠ currentAccidentReportLocator := by
  decide

private structure VenueFacts where
  accidentInVenue : Bool
  claimantResides : Bool
  claimantDoesBusiness : Bool
  defendantResides : Bool
  insurerOffice : Bool

private def section166Venue (facts : VenueFacts) : Bool :=
  facts.accidentInVenue || facts.claimantResides ||
    facts.claimantDoesBusiness || facts.defendantResides

theorem an_insurer_office_alone_does_not_supply_a_proven_venue_connection :
    section166Venue ⟨false, false, false, false, true⟩ = false ∧
    section166Venue ⟨false, true, false, false, true⟩ = true := by
  decide

private def qualifiesAsHitAndRun (identified reasonableEfforts : Bool) : Bool :=
  !identified && reasonableEfforts

private def hitAndRunFixedAmount (diedOfInjuries : Bool) : Nat :=
  if diedOfInjuries then 200000 else 50000

theorem unknown_identity_after_reasonable_efforts_is_a_separate_hit_and_run_condition :
    qualifiesAsHitAndRun false true = true ∧
    qualifiesAsHitAndRun false false = false ∧
    qualifiesAsHitAndRun true true = false ∧
    hitAndRunFixedAmount true = 200000 ∧
    hitAndRunFixedAmount false = 50000 := by
  decide

private def solatiumFilingLimits : Option (Nat × Nat) := some (6, 12)
private def successorSchemeFilingLimits : Option (Nat × Nat) := none
private def january2024OrderExtendsLegacyDeadline : Bool := false

theorem the_old_solatium_time_limits_and_the_successor_scheme_have_distinct_text :
    solatiumFilingLimits = some (6, 12) ∧
    successorSchemeFilingLimits = none ∧
    january2024OrderExtendsLegacyDeadline = false := by
  decide

private def transportCommissioner : String := "Transport Commissioner"
private def paragraph22Recipients : List String :=
  ["Enquiry Officer", "Claimant", "Tribunal", transportCommissioner, "District Committee"]
private def formIIIRecipientsEnglish : List String :=
  ["Claimant", "Enquiry Officer", "Tribunal", "District Committee"]
private def formIIIRecipientsHindi : List String :=
  ["Claimant", "Enquiry Officer", "Tribunal", "District Committee"]

private def unlistedRecipients (form : List String) : List String :=
  paragraph22Recipients.filter (fun recipient => !form.contains recipient)

theorem the_amended_sanction_form_omits_the_transport_commissioner_in_both_languages :
    unlistedRecipients formIIIRecipientsEnglish = [transportCommissioner] ∧
    unlistedRecipients formIIIRecipientsHindi = [transportCommissioner] := by
  decide

private def draftEdarForms : List String := ["II", "III"]
private def finalEdarForms : List String := ["II", "III"]
private def draftFormIAndIIItems : Nat × Nat := (16, 16)
private def finalFormIAndIIItems : Nat × Nat := (14, 15)

theorem the_edar_victim_identifier_is_specified_on_the_later_forms :
    draftEdarForms = finalEdarForms ∧
    finalEdarForms.contains "I" = false ∧
    finalEdarForms.contains "II" = true ∧ finalEdarForms.contains "III" = true ∧
    draftFormIAndIIItems.1 = draftFormIAndIIItems.2 ∧
    finalFormIAndIIItems.1 ≠ finalFormIAndIIItems.2 := by
  decide

private def preAmendmentStandingCommitteeLabels : List Char := ['a', 'b', 'c', 'd']
private def afterClauseDOmitted : List Char :=
  preAmendmentStandingCommitteeLabels.filter (· != 'd')

theorem the_sequential_amendment_removes_its_own_insertion_anchor :
    preAmendmentStandingCommitteeLabels.contains 'd' = true ∧
    afterClauseDOmitted.contains 'd' = false := by
  decide

private def grievousHurtPayment (laterUnrelatedDeath : Bool) : String × Nat :=
  (if laterUnrelatedDeath then "representatives" else "injured person",
    hitAndRunFixedAmount false)

theorem an_unrelated_later_death_changes_the_payee_without_changing_the_injury_category :
    grievousHurtPayment true = ("representatives", 50000) ∧
    grievousHurtPayment false = ("injured person", 50000) := by
  decide

private def hitAndRunTimetable (application report sanction : Nat)
    (daysInEnquiryMonth payment : Nat) (extensionReasons : Bool) : Nat × Nat × Bool :=
  (application + daysInEnquiryMonth, report + 15,
    decide (payment ≤ sanction + 15 + if extensionReasons then 30 else 0))

theorem the_three_hit_and_run_clocks_use_their_own_receipt_events :
    hitAndRunTimetable 3 23 34 30 48 false = (33, 38, true) ∧
    hitAndRunTimetable 3 23 34 30 55 false = (33, 38, false) ∧
    hitAndRunTimetable 3 23 34 30 55 true = (33, 38, true) := by
  decide

private def disbursementReportTarget : Nat × Option Nat × Nat := (13, none, 3)
private def amendedDistrictStatistics : Nat × Option Nat × Nat := (13, some 1, 1)

theorem the_disbursement_reference_and_replacement_statistics_use_different_periods :
    disbursementReportTarget = (13, none, 3) ∧
    amendedDistrictStatistics = (13, some 1, 1) ∧
    disbursementReportTarget ≠ amendedDistrictStatistics := by
  decide

private def finalFundRulePublication : Nat := 20260109
private def fundDefinitionLabel : String := "Account"
private def fundRule3Label (date : Nat) : String :=
  if date < finalFundRulePublication then "Amount" else "Account"

theorem the_account_label_is_aligned_on_final_publication_not_the_draft_date :
    fundRule3Label 20250529 ≠ fundDefinitionLabel ∧
    fundRule3Label 20260108 ≠ fundDefinitionLabel ∧
    fundRule3Label 20260109 = fundDefinitionLabel := by
  decide

private def evidencedInterimFundRoute (accountAuthorised schemePublished : Bool) : Bool :=
  accountAuthorised && schemePublished

theorem the_fund_rule_and_scheme_publication_are_independent_conditions :
    evidencedInterimFundRoute true false = false ∧
    evidencedInterimFundRoute false true = false ∧
    evidencedInterimFundRoute true true = true := by
  decide

private def reimbursementsAfterIdentification (identified award : Bool) :
    Option String × Option String :=
  (if identified then some "uninsured or hit-and-run treatment" else none,
   if identified && award then some "hit-and-run compensation" else none)

theorem cashless_reimbursement_and_hit_and_run_refund_follow_different_triggers_and_accounts :
    reimbursementsAfterIdentification true false =
      (some "uninsured or hit-and-run treatment", none) ∧
    reimbursementsAfterIdentification true true =
      (some "uninsured or hit-and-run treatment", some "hit-and-run compensation") := by
  decide

private def prescribedHitAndRunSanction (formerOffsetClause : Bool)
    (fixedGrant hospitalCost : Nat) : Nat :=
  if formerOffsetClause then fixedGrant - hospitalCost else fixedGrant

private def payableInsuranceClaim (insuranceClaim fundTreatment : Nat) : Nat :=
  insuranceClaim - fundTreatment

theorem the_removed_hit_and_run_offset_is_distinct_from_the_remaining_insurance_deduction :
    prescribedHitAndRunSanction true 50000 60000 = 0 ∧
    prescribedHitAndRunSanction false 50000 60000 = 50000 ∧
    payableInsuranceClaim 300000 60000 = 240000 := by
  decide

private def cashlessTiming (admissionHour treatmentDay : Nat) : Bool × Bool :=
  (decide (admissionHour ≤ 24), decide (treatmentDay < 7))

theorem the_twenty_four_hour_admission_gate_is_independent_of_the_seven_day_window :
    cashlessTiming 20 2 = (true, true) ∧
    cashlessTiming 30 2 = (false, true) := by
  decide

private def cashlessGazetteStatus (date : Nat) : Bool × Bool :=
  (decide (20250505 ≤ date), decide (20260223 ≤ date))

theorem the_scheme_can_be_in_force_before_its_pm_rahat_title_takes_effect :
    cashlessGazetteStatus 20250504 = (false, false) ∧
    cashlessGazetteStatus 20260213 = (true, false) ∧
    cashlessGazetteStatus 20260223 = (true, true) := by
  decide

private def hospitalRoute (designated registered stabilisation : Bool) : Bool :=
  designated || (registered && stabilisation)

theorem a_non_designated_registered_hospital_has_the_stabilisation_route :
    hospitalRoute false true true = true ∧
    hospitalRoute false true false = false ∧
    hospitalRoute false false true = false ∧
    hospitalRoute true true false = true := by
  decide

private structure Arrival where
  eligible : Bool
  designated : Bool
  preAuthorised : Bool

private def mustBeginTreatment (arrival : Arrival) : Bool :=
  arrival.eligible && arrival.designated

theorem awaiting_pre_authorisation_does_not_block_the_immediate_treatment_duty :
    mustBeginTreatment ⟨true, true, false⟩ = true ∧
    mustBeginTreatment ⟨true, true, true⟩ = true := by
  decide

private def policeTransferAvailable (hours transfersSoFar : Nat) : Bool :=
  decide (hours ≤ 3) && decide (transfersSoFar = 0)

theorem a_timely_first_police_transfer_does_not_allow_a_second_transfer :
    policeTransferAvailable 2 0 = true ∧
    policeTransferAvailable 4 0 = false ∧
    policeTransferAvailable 2 1 = false := by
  decide

private def policeResponseTimeExpired (hours : Nat) (lifeThreatening : Bool) : Bool :=
  decide ((if lifeThreatening then 48 else 24) ≤ hours)

theorem a_flat_twenty_four_hour_timeout_excludes_a_flagged_case_too_early :
    policeResponseTimeExpired 36 false = true ∧
    policeResponseTimeExpired 36 true = false ∧
    policeResponseTimeExpired 49 true = true := by
  decide

private inductive DischargeBeforeResponse where
  | voluntaryDeparture
  | policeTimeout

private def stabilisationPayer : DischargeBeforeResponse → String
  | .voluntaryDeparture => "victim"
  | .policeTimeout => "scheme"

theorem voluntary_departure_and_police_timeout_charge_different_payers_for_stabilisation :
    stabilisationPayer .voluntaryDeparture = "victim" ∧
    stabilisationPayer .policeTimeout = "scheme" := by
  decide

private def additionalCashlessPayment (priorCost requested day : Nat) : Nat :=
  if day < 7 then min requested (150000 - priorCost) else 0

theorem a_hospital_transfer_preserves_the_remaining_amount_and_accident_date_window :
    additionalCashlessPayment 120000 40000 5 = 30000 ∧
    additionalCashlessPayment 120000 40000 8 = 0 := by
  decide

private structure HospitalClaim where
  accidentState : Nat
  treatingState : Nat

private def cashlessAgency (claim : HospitalClaim) : Nat :=
  claim.treatingState

theorem the_interstate_hospital_payment_claim_goes_to_the_treating_states_agency :
    cashlessAgency ⟨1, 2⟩ = 2 ∧ cashlessAgency ⟨1, 2⟩ ≠ 1 := by
  decide

private def octoberOrderCircumstances : Bool × Bool × Bool × Bool :=
  (true, true, true, false)

theorem the_october_interim_relief_order_requires_publication_and_leaves_uninsured_coverage_open :
    let (reportedCirculation, orderedPublication, soughtCoverageInstructions, settledCoverage) :=
      octoberOrderCircumstances
    reportedCirculation = true ∧ orderedPublication = true ∧
      soughtCoverageInstructions = true ∧ settledCoverage = false := by
  decide

private def interimInsurerSchedule (upload response : Nat) (accepted : Bool) :
    Nat × Option Nat × Bool :=
  (upload + 30, if accepted then some (response + 30) else none,
   accepted && decide (upload + 30 < response))

theorem interim_response_and_payment_have_separate_starts_and_late_acceptance_can_trigger_interest :
    interimInsurerSchedule 75 103 true = (105, some 133, false) ∧
    interimInsurerSchedule 75 109 true = (105, some 139, true) ∧
    interimInsurerSchedule 75 109 false = (105, none, false) := by
  decide

private inductive InterimOutcome where
  | settlement
  | section164Payment
  | finalAward
  | adverseOrder

private def pendingInterimLapse : InterimOutcome → Bool
  | .settlement | .section164Payment => true
  | .finalAward | .adverseOrder => false

private def interimAmountDue (outcome : InterimOutcome) (paid total : Nat) : Option Nat :=
  match outcome with
  | .settlement | .finalAward => some (total - paid)
  | .section164Payment => none
  | .adverseOrder => some paid

theorem the_interim_scheme_uses_different_outcomes_for_pending_and_paid_claims :
    pendingInterimLapse .settlement = true ∧ pendingInterimLapse .section164Payment = true ∧
    interimAmountDue .settlement 20000 160000 = some 140000 ∧
    interimAmountDue .finalAward 20000 160000 = some 140000 ∧
    interimAmountDue .adverseOrder 20000 0 = some 20000 := by
  decide

end IndiaMotorAccidentCompensation
