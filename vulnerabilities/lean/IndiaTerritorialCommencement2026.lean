import Lean

/-!
# Territorial commencement and delegated procedure in 2026

Dates, offices, form labels and formula terms are transcribed from the audit sources.
The theorems compare those inputs and use examples where competing readings matter.
-/

namespace IndiaTerritorialCommencement2026

def ordinal2026 (month day : Nat) : Nat :=
  (([31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31] : List Nat).take (month - 1)).sum + day

def exciseRepublicationSignature : Nat := ordinal2026 8 11
def exciseRepublicationIssue : Nat := ordinal2026 8 14
def exciseRepublicationWebsite : Nat := ordinal2026 8 15
def exciseAppointedDay : Nat := ordinal2026 8 11
def exciseAppointmentSignature : Nat := ordinal2026 11 30
def exciseAppointmentIssue : Nat := ordinal2026 12 1
def exciseRulesIssue : Nat := ordinal2026 12 1

theorem excise_appointed_date_precedes_both_the_republication_and_appointment_issues :
    exciseAppointedDay = exciseRepublicationSignature ∧
      exciseRepublicationIssue - exciseAppointedDay = 3 ∧
      exciseRepublicationIssue < exciseRepublicationWebsite ∧
      exciseAppointedDay < exciseAppointmentSignature ∧
      exciseAppointmentIssue - exciseAppointedDay = 112 := by decide

def pendingAtStart (lodged : Nat) (stillPending : Bool) (start : Nat) : Bool :=
  decide (lodged < start) && stillPending

theorem a_september_proceeding_can_fall_between_the_two_excise_savings_boundaries :
    pendingAtStart (ordinal2026 9 1) true exciseAppointedDay = false ∧
      pendingAtStart (ordinal2026 9 1) true exciseRulesIssue = true ∧
      pendingAtStart (ordinal2026 9 1) false exciseRulesIssue = false := by decide

inductive ExciseOffice where
  | districtExciseOfficer | assistantCommissioner | commissioner
  deriving DecidableEq

def principalDutyOffices : ExciseOffice × ExciseOffice :=
  (.districtExciseOfficer, .districtExciseOfficer)

def ruleDutyOffices : ExciseOffice × ExciseOffice :=
  (.assistantCommissioner, .commissioner)

theorem duty_notice_and_determination_are_assigned_to_different_printed_offices :
    principalDutyOffices.1 ≠ ruleDutyOffices.1 ∧
      principalDutyOffices.2 ≠ ruleDutyOffices.2 := by decide

inductive ExciseForm where
  | exciseSeries (number : Nat)
  | recoveryCertificate | compoundingApplication | compoundingCertificate
  | appeal | annualReport | securityAgreement | materialsPermit
  | dutyShowCause | adjudicationShowCause
  deriving DecidableEq, BEq

def publishedExciseForms : List ExciseForm :=
  (List.range 19).map (fun n => .exciseSeries (n + 1)) ++
    [.recoveryCertificate, .compoundingApplication, .compoundingCertificate,
     .appeal, .annualReport, .securityAgreement, .materialsPermit]

theorem neither_show_cause_form_is_in_the_printed_excise_inventory :
    publishedExciseForms.length = 26 ∧
      publishedExciseForms.contains .dutyShowCause = false ∧
      publishedExciseForms.contains .adjudicationShowCause = false := by decide

def statutoryCompoundingOffice : ExciseOffice := .districtExciseOfficer
def ruleCompoundingOffice : ExciseOffice := .assistantCommissioner

theorem excise_compounding_rule_names_a_different_office :
    statutoryCompoundingOffice ≠ ruleCompoundingOffice := by decide

def printedDisposalReference : Nat := 101
def lastExciseRule : Nat := 97

theorem the_compounding_disposal_reference_exceeds_the_last_excise_rule :
    lastExciseRule < printedDisposalReference := by decide

def appealIndexRule : Nat := 90
def appealCaptionRule : Nat := 90
def operativeAppealRule : Nat := 92
def transportFormIndexRecoveryRule : Nat := 80
def operativeRecoveryForm : ExciseForm := .recoveryCertificate

theorem two_excise_form_index_entries_point_to_the_wrong_rules :
    appealIndexRule ≠ operativeAppealRule ∧
      appealCaptionRule = appealIndexRule ∧
      transportFormIndexRecoveryRule = 80 ∧
      operativeRecoveryForm ≠ .exciseSeries 7 := by decide

inductive ScheduleSubject where
  | priceFormula | appealFee | extendedHoursFee
  deriving DecidableEq, BEq

def scheduleOneSubjects : List ScheduleSubject := [.priceFormula]

theorem the_excise_price_schedule_lists_neither_cited_fee :
    scheduleOneSubjects.contains .priceFormula = true ∧
      scheduleOneSubjects.contains .appealFee = false ∧
      scheduleOneSubjects.contains .extendedHoursFee = false := by decide

def wholesaleLandedCost (price freight : Nat) : Nat := price + freight
def printedWholesaleCostBeforeMargin (_landedCost duty handling : Nat) : Nat := duty + handling

theorem the_printed_wholesale_subtotal_excludes_landed_cost :
    wholesaleLandedCost 80 20 = 100 ∧
      printedWholesaleCostBeforeMargin 100 30 5 = 35 ∧
      printedWholesaleCostBeforeMargin 200 30 5 = 35 ∧
      wholesaleLandedCost 80 20 + printedWholesaleCostBeforeMargin 100 30 5 = 135 := by decide

def referralDays (maximumImprisonmentYears : Nat) : Nat :=
  if maximumImprisonmentYears > 3 then 30 else 60

def ordinaryCourt (maximumImprisonmentYears : Nat) (specialCourtExists : Bool) : Bool :=
  decide (maximumImprisonmentYears ≤ 3) || !specialCourtExists

theorem the_excise_referral_deadline_and_special_court_fallback_are_separate :
    referralDays 3 = 60 ∧ referralDays 4 = 30 ∧
      ordinaryCourt 4 false = true ∧ ordinaryCourt 4 true = false := by decide

def dadraFireAppointedDay : Nat := ordinal2026 7 7
def dadraFireNoticeSignature : Nat := ordinal2026 7 13
def dadraFireNoticeIssue : Nat := ordinal2026 7 17

theorem dadra_fire_appointment_precedes_signature_and_gazette :
    dadraFireAppointedDay < dadraFireNoticeSignature ∧
      dadraFireNoticeSignature < dadraFireNoticeIssue ∧
      dadraFireNoticeIssue - dadraFireAppointedDay = 10 := by decide

def dadraFireSavings (earlier : Bool) (consistent : Bool) (counterpart : Bool) : Bool :=
  earlier && consistent && counterpart

theorem dadra_savings_require_consistency_and_a_corresponding_provision :
    dadraFireSavings true true true = true ∧
      dadraFireSavings true false true = false ∧
      dadraFireSavings true true false = false := by decide

def lakFireParentAppointment : Nat := ordinal2026 5 27
def lakFireRulesIssue : Nat := ordinal2026 9 3
def lakFireRuleFiveTrigger : Nat := lakFireParentAppointment

theorem lakshadweep_fire_rule_five_points_to_the_earlier_parent_start :
    lakFireRuleFiveTrigger = lakFireParentAppointment ∧
      lakFireRulesIssue - lakFireRuleFiveTrigger = 99 := by decide

inductive FireOffice where
  | nominatedAuthority | stationFireOfficer | chiefFireOfficer
  deriving DecidableEq

def enrolmentStatutoryIssuer : FireOffice := .nominatedAuthority
def enrolmentRuleVerifier : FireOffice := .stationFireOfficer
def enrolmentRuleIssuer : FireOffice := .chiefFireOfficer

theorem fire_rules_move_issuance_from_the_nominated_authority_to_the_chief :
    enrolmentStatutoryIssuer ≠ enrolmentRuleIssuer ∧
      enrolmentRuleVerifier ≠ enrolmentRuleIssuer := by decide

def enrolmentForm : Char := 'J'
def firstFireAppealForm : Char := 'K'
def secondFireAppealRuleForm : Char := 'J'
def fireAppealTemplate : Char := 'K'

theorem the_second_fire_appeal_rule_selects_the_enrolment_certificate :
    secondFireAppealRuleForm = enrolmentForm ∧
      secondFireAppealRuleForm ≠ fireAppealTemplate ∧
      firstFireAppealForm = fireAppealTemplate := by decide

def fireTaxRuleHeadings : List Char := ['a', 'b', 'c']
def fireTaxNumericTargets : List Char := ['1', '2']

theorem the_fire_tax_transfer_rule_uses_missing_numeric_labels :
    fireTaxNumericTargets.all (fun label => !(fireTaxRuleHeadings.contains label)) = true := by decide

inductive RateInstrument where
  | rule | notification
  deriving DecidableEq

def fireTaxRateUnderRegulation : RateInstrument := .rule
def fireTaxRateUnderRule : RateInstrument := .notification

theorem fire_tax_rule_selects_a_notification_for_the_prescribed_rate :
    fireTaxRateUnderRegulation ≠ fireTaxRateUnderRule := by decide

inductive AppealClock where
  | orderDate | receipt
  deriving DecidableEq

def andamanFireAppealClock : AppealClock := .receipt
def dadraFireAppealClock : AppealClock := .orderDate
def lakFireAppealClock : AppealClock := .orderDate

def lastOrdinaryAppealDay (clock : AppealClock) (order received : Nat) : Nat :=
  (if clock = .receipt then received else order) + 30

theorem the_andaman_appeal_uses_receipt_instead_of_the_order_date :
    lastOrdinaryAppealDay andamanFireAppealClock 1 6 = 36 ∧
      lastOrdinaryAppealDay dadraFireAppealClock 1 6 = 31 ∧
      lastOrdinaryAppealDay lakFireAppealClock 1 6 = 31 := by decide

inductive PublishedDocument where
  | consultationDraft | gazettedRules | appointment
  deriving DecidableEq, BEq

def andamanOctoberRules : PublishedDocument := .consultationDraft

theorem the_andaman_october_listing_is_a_consultation_draft :
    andamanOctoberRules ≠ .gazettedRules ∧ andamanOctoberRules ≠ .appointment := by decide

def planningAppointedDay : Nat := ordinal2026 7 29
def planningAppointmentIssue : Nat := ordinal2026 7 29

theorem the_planning_appointment_uses_the_gazette_masthead_day :
    planningAppointedDay = planningAppointmentIssue := by decide

def fireTrainingSectionClauses : List Char := ['a', 'b', 'c', 'd']
def fireTrainingRulePrintedTarget : Char := '3'
def fireTrainingProcedureClause : Char := 'c'

theorem the_training_rule_names_a_missing_numbered_subsection :
    fireTrainingSectionClauses.contains fireTrainingRulePrintedTarget = false ∧
      fireTrainingSectionClauses.contains fireTrainingProcedureClause = true := by decide

def fireInventoryCaption : Nat × Nat := (9, 5)
def fireInventoryRule : Nat × Nat := (10, 5)
def temporaryRemovalRoute : Nat := 10

theorem the_fire_inventory_caption_uses_the_indirect_removal_link :
    fireInventoryCaption ≠ fireInventoryRule ∧
      temporaryRemovalRoute = fireInventoryRule.1 := by decide

end IndiaTerritorialCommencement2026
