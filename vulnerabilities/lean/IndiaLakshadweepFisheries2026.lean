import Lean

/-!
# Lakshadweep Marine Fisheries Regulation and Rules, 2026

The inputs are statutory addresses, the words printed in Gazette No. 53,
and the dates recorded in the fisheries audit. The models make the
comparison explicit and leave construction of the provisions open.
-/

namespace IndiaLakshadweepFisheries2026

def rulesPublication : Nat := 20261001

def rulesEffective (appointed : Option Nat) (day : Nat) : Bool :=
  decide (rulesPublication ≤ day) &&
    match appointed with
    | none => false
    | some commencement => decide (commencement ≤ day)

theorem publication_of_rules_is_independent_of_parent_commencement :
    rulesEffective none rulesPublication = false ∧
      rulesEffective (some 20261005) rulesPublication = false ∧
      rulesEffective (some 20261005) 20261005 = true ∧
      rulesEffective (some 20260930) rulesPublication = true := by decide

inductive Office where
  | authorised | adjudicating | appellate
  deriving DecidableEq, BEq

def adjudicationPrintedTarget : Nat := 17
def rule11PenaltyTarget : Nat := 15
def section17Office : Office := .appellate
def section15Office : Office := .adjudicating

theorem adjudication_order_points_to_appellate_review :
    adjudicationPrintedTarget = 17 ∧ rule11PenaltyTarget = 15 ∧
      adjudicationPrintedTarget ≠ rule11PenaltyTarget ∧
      section17Office ≠ section15Office := by decide

def ruleDisposalStart (seizureDay _ : Nat) : Nat := seizureDay
def parentNoApplicationStart (_ noticeDay : Nat) : Nat := noticeDay

theorem disposal_period_starts_earlier_when_notice_follows_seizure
    (seizureDay noticeDay period : Nat) (laterNotice : seizureDay < noticeDay) :
    ruleDisposalStart seizureDay noticeDay + period <
      parentNoApplicationStart seizureDay noticeDay + period :=
  Nat.add_lt_add_right laterNotice period

inductive MovementRecipient where
  | grantingOfficer | destinationPortAuthority | destinationAuthorisedOfficer
  deriving DecidableEq, BEq

def parentMovementRecipients : List MovementRecipient :=
  [.grantingOfficer, .destinationPortAuthority]

def ruleMovementRecipients : List MovementRecipient :=
  [.grantingOfficer, .destinationAuthorisedOfficer]

theorem port_movement_rule_names_a_different_destination_recipient :
    parentMovementRecipients.contains .destinationPortAuthority = true ∧
      ruleMovementRecipients.contains .destinationPortAuthority = false ∧
      ruleMovementRecipients.contains .destinationAuthorisedOfficer = true := by decide

def reportByDay (gear : Bool) (elapsed : Nat) (recordedCause : Bool) : Bool :=
  decide (elapsed ≤ 7) || (!gear && recordedCause)

def releaseForMissingNotice (issueDay : Option Nat) (elapsed : Nat) : Bool :=
  decide (14 ≤ elapsed) &&
    match issueDay with
    | none => true
    | some day => decide (14 < day)

theorem vessel_and_gear_reports_have_different_extensions :
    reportByDay false 8 true = true ∧ reportByDay true 8 true = false ∧
      releaseForMissingNotice none 13 = false ∧
      releaseForMissingNotice none 14 = true ∧
      releaseForMissingNotice (some 14) 14 = false := by decide

inductive FormSubject where
  | vesselApplication | vesselLicence | refusal | movement | voyage
  | contraventionReport | gearDestruction | licenceAppeal | platformApplication
  deriving DecidableEq, BEq

def printedFormSubjects : List FormSubject :=
  [.vesselApplication, .vesselLicence, .refusal, .movement,
   .voyage, .contraventionReport, .gearDestruction]

def licenceAppealTarget : Nat := 11
def penaltyAppealTarget : Nat := 16

theorem listed_forms_do_not_include_the_section_eleven_appeal :
    licenceAppealTarget ≠ penaltyAppealTarget ∧
      printedFormSubjects.contains .refusal = true ∧
      printedFormSubjects.contains .licenceAppeal = false := by decide

def applicationsRequiringPrescribedParticulars : List Nat := [3, 8]
def offshoreApplicationSubsection : Nat := 8

theorem offshore_application_has_no_matching_printed_form :
    applicationsRequiringPrescribedParticulars.contains offshoreApplicationSubsection = true ∧
      printedFormSubjects.contains .vesselApplication = true ∧
      printedFormSubjects.contains .platformApplication = false := by decide

inductive RuleSubject where
  | reportTiming | reportForm | inquiry | abandonment | destruction | detentionSite | bond
  deriving DecidableEq, BEq

def seizureProcedureRules : List RuleSubject :=
  [.reportTiming, .reportForm, .inquiry, .abandonment, .destruction]

theorem listed_seizure_rules_leave_out_detention_and_interim_bond_procedures :
    seizureProcedureRules.contains .abandonment = true ∧
      seizureProcedureRules.contains .detentionSite = false ∧
      seizureProcedureRules.contains .bond = false := by decide

inductive VesselRole where
  | owner | master
  deriving DecidableEq, BEq

def statutoryVoyageRoles : List VesselRole := [.owner]
def ruleVoyageRoles : List VesselRole := [.owner, .master]

theorem voyage_report_rule_also_names_the_master :
    statutoryVoyageRoles.contains .master = false ∧
      ruleVoyageRoles.contains .master = true := by decide

def originalRegulationPublication : Nat := 20260220
def shippingRepealDay : Nat := 20260315
def printedMerchantShippingActYear : Nat := 1958
def successorMerchantShippingActYear : Nat := 2025

theorem republished_fisheries_text_retains_old_shipping_registration_reference :
    originalRegulationPublication < shippingRepealDay ∧
      shippingRepealDay < rulesPublication ∧
      printedMerchantShippingActYear ≠ successorMerchantShippingActYear := by decide

inductive IdentityField where
  | aadhaar | viableAlternative
  deriving DecidableEq, BEq

def statutoryIdentityOptions : List IdentityField := [.aadhaar, .viableAlternative]
def formIVIdentityFields : List IdentityField := [.aadhaar]

theorem movement_form_does_not_list_the_statutory_identity_alternative :
    statutoryIdentityOptions.contains .viableAlternative = true ∧
      formIVIdentityFields.contains .aadhaar = true ∧
      formIVIdentityFields.contains .viableAlternative = false := by decide

def shortMotorisedRow (motorised : Bool) (length : Nat) : Option (Nat × Nat) :=
  if motorised && decide (length ≤ 10) then some (500, 2500) else none

def recreationalRow (recreational : Bool) : Option (Nat × Nat) :=
  if recreational then some (5000, 20000) else none

theorem short_motorised_recreational_craft_can_match_both_fee_rows :
    shortMotorisedRow true 9 = some (500, 2500) ∧
      recreationalRow true = some (5000, 20000) ∧
      shortMotorisedRow true 9 ≠ recreationalRow true := by decide

def rulesEnactingReference : Nat := 24
def rulesExplanatoryReference : Nat := 23
def recoveryOfDuesSection : Nat := 23

theorem explanatory_note_points_to_recovery_instead_of_rulemaking :
    rulesExplanatoryReference = recoveryOfDuesSection ∧
      rulesExplanatoryReference ≠ rulesEnactingReference := by decide

def noticesAppointmentSection : Nat := 3
def statutoryAppointmentSections : List (Office × Nat) :=
  [(.authorised, 3), (.adjudicating, 13), (.appellate, 16)]

theorem three_appointments_have_two_distinct_specific_statutory_references :
    statutoryAppointmentSections.contains (.authorised, noticesAppointmentSection) = true ∧
      statutoryAppointmentSections.contains (.adjudicating, 13) = true ∧
      statutoryAppointmentSections.contains (.appellate, 16) = true ∧
      statutoryAppointmentSections.contains (.adjudicating, noticesAppointmentSection) = false ∧
      statutoryAppointmentSections.contains (.appellate, noticesAppointmentSection) = false := by decide

def formRuleLinks : List (Nat × Nat) :=
  [(1, 4), (2, 5), (3, 5), (4, 6), (5, 7), (6, 10), (7, 13)]

def ruleFormLinks : List (Nat × Nat) :=
  [(4, 1), (5, 2), (5, 3), (6, 4), (7, 5), (10, 6), (13, 7)]

def gazetteNoticeNumbers : List Nat := [1, 2, 3, 4, 5, 6, 7, 8]

theorem all_seven_fisheries_forms_reciprocate_the_printed_rule_links :
    formRuleLinks.map (fun (form, rule) => (rule, form)) = ruleFormLinks ∧
      formRuleLinks.length = 7 ∧
      gazetteNoticeNumbers.length = 8 := by decide

def statutoryFishSale (storageUnavailable considersNecessary : Bool) : Bool :=
  storageUnavailable && considersNecessary

def ruleFishDisposal (perishable retentionRisksValue : Bool) : Bool :=
  perishable || retentionRisksValue

theorem rule_disposal_condition_is_broader_than_literal_parent_condition :
    statutoryFishSale false true = false ∧ ruleFishDisposal true false = true := by decide

end IndiaLakshadweepFisheries2026
