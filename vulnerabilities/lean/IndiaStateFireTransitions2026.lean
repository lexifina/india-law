import Lean

/-!
# Fire legislation transitions in four jurisdictions

The modeled dates, roles, labels and cross-references come from the cited
publication text. These checks leave legal effect, counting rules and facts
about an individual application to the relevant authorities.
-/

namespace IndiaStateFireTransitions2026

def day2026 (month day : Nat) : Nat :=
  (([31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31] : List Nat).take (month - 1)).sum + day

def delhiDeferralEffectiveFrom : Nat := day2026 8 24
def delhiDeferralIssue : Nat := day2026 10 16
def delhiDeferralEnd : Nat := 365 + day2026 5 20

theorem delhi_deferral_names_an_earlier_start_than_its_gazette :
    delhiDeferralIssue - delhiDeferralEffectiveFrom = 53 ∧
      delhiDeferralEffectiveFrom < delhiDeferralIssue := by decide

theorem delhi_deferral_endpoints_count_270_days_inclusively :
    delhiDeferralEnd - delhiDeferralEffectiveFrom = 269 ∧
      delhiDeferralEnd - delhiDeferralEffectiveFrom + 1 = 270 ∧
      day2026 5 26 + 90 = day2026 8 24 ∧
      day2026 5 27 + 90 = day2026 8 25 := by decide

inductive CommencementTrigger where
  | appointedDay | linkedByeLaws | gazettePublication
  deriving DecidableEq

def delhiActTrigger : CommencementTrigger := .appointedDay
def delhiAugustRulesTrigger : CommencementTrigger := .linkedByeLaws

theorem delhi_act_and_august_rules_have_distinct_commencement_triggers :
    delhiActTrigger ≠ delhiAugustRulesTrigger ∧
      delhiAugustRulesTrigger ≠ .gazettePublication := by decide

def bisEstablished2026 : Nat := day2026 4 30
def bisWithdrew2016 : Nat := day2026 4 30
def delhiMayRulesIssue : Nat := day2026 5 26

theorem bis_replaced_its_2016_edition_before_delhis_may_rules :
    bisEstablished2026 = bisWithdrew2016 ∧ bisWithdrew2016 < delhiMayRulesIssue := by decide

def delhiAugustItems : List Nat := [1, 2, 3, 4, 5, 6, 7, 6]
def delhiMayFormJSchedule : Nat := 1
def delhiAugustFormJTargetSchedule : Nat := 7

theorem delhi_august_form_amendment_repeats_its_number_and_names_the_wrong_schedule :
    (delhiAugustItems.filter (· == 6)).length = 2 ∧
      delhiAugustFormJTargetSchedule ≠ delhiMayFormJSchedule := by decide

def delhiOldRenewalRuleForm : Char := 'I'
def delhiOldRenewalPrintedForm : Char := 'J'
def delhiOldAnnualRuleForm : Char := 'J'
def delhiOldAnnualPrintedForm : Char := 'K'

theorem delhis_2010_renewal_and_annual_rules_point_to_other_forms :
    delhiOldRenewalRuleForm ≠ delhiOldRenewalPrintedForm ∧
      delhiOldAnnualRuleForm ≠ delhiOldAnnualPrintedForm ∧
      delhiOldAnnualRuleForm = delhiOldRenewalPrintedForm := by decide

def delhiDelayedRules : List Nat := [34, 35, 36, 37, 38]
def delhiDelayedSchedules : List Nat := [1, 7]

theorem delhi_auditor_definition_and_issuance_package_are_in_different_phases :
    delhiDelayedRules.contains 2 = false ∧
      delhiDelayedRules.contains 35 = true ∧
      delhiDelayedSchedules.contains 1 = true ∧
      delhiDelayedSchedules.contains 7 = true := by decide

def chandigarhDelayedRules : List Nat := [12, 13, 14, 15]
def chandigarhRuleActive (rule daysSinceIssue : Nat) : Bool :=
  !(chandigarhDelayedRules.contains rule) || decide (90 ≤ daysSinceIssue)

theorem chandigarh_certificate_and_agency_rules_have_different_start_phases :
    chandigarhRuleActive 7 0 = true ∧ chandigarhRuleActive 8 0 = true ∧
      chandigarhRuleActive 12 89 = false ∧ chandigarhRuleActive 12 90 = true ∧
      chandigarhRuleActive 15 0 = false := by decide

def chandigarhExtensionIssue : Nat := day2026 5 6
def chandigarhRulesIssue : Nat := day2026 11 16
def chandigarhAnnualCertificationMonth : Nat := 7

theorem chandigarh_first_july_under_the_extended_act_precedes_the_rules_issue :
    chandigarhExtensionIssue < day2026 chandigarhAnnualCertificationMonth 1 ∧
      day2026 chandigarhAnnualCertificationMonth 31 < chandigarhRulesIssue := by decide

inductive ChandigarhCertificate where
  | agencyCompliance | fireSafety
  deriving DecidableEq

def annualFormF : ChandigarhCertificate := .agencyCompliance
def statutoryFormE : ChandigarhCertificate := .fireSafety

theorem chandigarh_agency_compliance_certificate_differs_from_the_statutory_certificate :
    annualFormF ≠ statutoryFormE := by decide

def chandigarhLegacyExpiry (originalExpiry : Nat) : Nat := originalExpiry
def chandigarhNewCertificateYears : Nat := 5

theorem chandigarh_savings_preserve_the_legacy_expiry_date :
    chandigarhLegacyExpiry 3 = 3 ∧ chandigarhLegacyExpiry 3 ≠ chandigarhNewCertificateYears := by decide

inductive PendingProcedure where
  | filingDate | newIfPracticable
  deriving DecidableEq

def delhiPendingProcedure : PendingProcedure := .filingDate
def chandigarhPendingProcedure : PendingProcedure := .newIfPracticable

theorem the_delhi_and_chandigarh_pending_application_rules_use_different_defaults :
    delhiPendingProcedure ≠ chandigarhPendingProcedure := by decide

def haryanaRenewalTarget : Nat × Nat := (18, 2)
def chandigarhRenewalTarget : Nat × Nat := (18, 1)
def substitutedChandigarhLiabilitySubsection : Nat := 1

theorem chandigarh_renewal_tracks_the_relocated_building_classification :
    chandigarhRenewalTarget.1 = haryanaRenewalTarget.1 ∧
      chandigarhRenewalTarget.2 = substitutedChandigarhLiabilitySubsection ∧
      chandigarhRenewalTarget ≠ haryanaRenewalTarget := by decide

def mpAppointedDay : Nat := day2026 9 3
def mpRulesIssue : Nat := day2026 10 12
def mpAppointmentIssue : Nat := day2026 10 21

theorem madhya_pradesh_rules_were_published_between_the_appointed_day_and_appointment_issue :
    mpRulesIssue - mpAppointedDay = 39 ∧
      mpAppointmentIssue - mpAppointedDay = 48 ∧
      mpAppointedDay < mpRulesIssue ∧ mpRulesIssue < mpAppointmentIssue := by decide

def completedBefore (completion cutoff : Nat) : Bool := decide (completion < cutoff)

theorem madhya_pradesh_existing_building_definition_uses_the_rules_date :
    completedBefore (day2026 9 20) mpRulesIssue = true ∧
      completedBefore (day2026 9 20) mpAppointedDay = false := by decide

def mpAgencyApplicationSubrule : Nat := 2
def mpAgencyIssuanceSubrule : Nat := 4
def mpAgencyValidityTarget : Nat := 2

theorem madhya_pradesh_licence_validity_points_to_application_rather_than_issuance :
    mpAgencyValidityTarget = mpAgencyApplicationSubrule ∧
      mpAgencyValidityTarget ≠ mpAgencyIssuanceSubrule := by decide

def mpJurisdictionExpressTarget : Nat := 19
def mpGeneralOffencesSection : Nat := 18
def mpDerelictionSection : Nat := 19

theorem madhya_pradesh_jurisdiction_clause_names_the_dereliction_section :
    mpJurisdictionExpressTarget = mpDerelictionSection ∧
      mpJurisdictionExpressTarget ≠ mpGeneralOffencesSection := by decide

def mpOrdinaryFilingEnd (orderDay : Nat) : Nat := orderDay + 30
def mpOrdinaryDisposalEnd (received : Nat) : Nat := received + 30
def mpExtendedDisposalEnd (filed : Nat) : Nat := filed + 60

theorem madhya_pradesh_filing_and_disposal_clocks_measure_different_events :
    mpOrdinaryFilingEnd 1 = 31 ∧ mpOrdinaryDisposalEnd 12 = 42 ∧
      mpExtendedDisposalEnd 10 = 70 := by decide

def mpRenewalOperational (current expiry : Nat) (pending : Bool) : Bool :=
  decide (current < expiry) || pending

theorem madhya_pradesh_pending_renewal_continues_the_certificate_past_expiry :
    mpRenewalOperational 101 100 true = true ∧
      mpRenewalOperational 101 100 false = false := by decide

def assamImmediateCommencement : Bool := true
def assamAmendmentSchedule : List Nat := [1, 2, 3, 4, 5, 6]

theorem assam_fire_amendment_is_one_entry_in_the_immediate_2026_schedule :
    assamImmediateCommencement = true ∧ assamAmendmentSchedule.length = 6 ∧
      assamAmendmentSchedule.contains 4 = true := by decide

inductive BuildingStandards where
  | nbc2016 | nbcsRevised
  deriving DecidableEq

def assamAmendedDefinition : BuildingStandards := .nbcsRevised
def assamScheduleClassification : BuildingStandards := .nbc2016

theorem assam_retains_2016_citations_in_its_risk_schedule :
    assamScheduleClassification ≠ assamAmendedDefinition := by decide

def assamSectionThirtyOneTarget : Nat × Nat := (20, 2)
def assamNotificationPower : Nat × Nat := (20, 2)

theorem assam_section_thirty_one_uses_the_amended_section_twenty_route :
    assamSectionThirtyOneTarget = assamNotificationPower := by decide

def assamOriginalSiteInspection (required : Bool) : Bool := required
def assamAmendedSiteInspection (required : Bool) : Bool := required

theorem assam_both_versions_qualify_preconstruction_site_inspection :
    assamOriginalSiteInspection true = assamAmendedSiteInspection true ∧
      assamOriginalSiteInspection false = assamAmendedSiteInspection false ∧
      assamAmendedSiteInspection false = false := by decide

def assamNewLandRestriction : Nat × Nat := (5, 10)
def assamLandPenaltyTarget : Nat × Nat := (5, 9)

theorem assam_land_penalty_cites_the_subsection_before_the_new_restriction :
    assamLandPenaltyTarget.1 = assamNewLandRestriction.1 ∧
      assamLandPenaltyTarget.2 + 1 = assamNewLandRestriction.2 := by decide

end IndiaStateFireTransitions2026
