/-!
Models for STATE-GAZETTE-AUTHORITY-AUDIT.md.
Source review supplies the dates, wording, section addresses and measured figures.
The models check the stated comparisons and boundary examples.
-/
namespace IndiaStateGazetteAuthorities

-- H01. The three dates and the Act's stated saving of ordinance action.
def haryanaOrdinancePublication : Nat := 20251112
def haryanaActAssent : Nat := 20260128
def haryanaActPublication : Nat := 20260205
def haryanaActDeemedStart : Nat := 20251112

theorem haryana_act_aligns_its_stated_start_with_the_ordinance_publication :
    haryanaActDeemedStart = haryanaOrdinancePublication ∧
    haryanaActDeemedStart < haryanaActAssent ∧ haryanaActAssent < haryanaActPublication := by
  decide

-- H02. Literal scope of section 1(5), with establishment coverage otherwise held fixed.
def generalHaryanaSections (workers : Nat) : Bool := decide (20 ≤ workers)
def haryanaIntimationSection (workers : Nat) : Bool := decide (workers < 20)

theorem haryana_threshold_places_small_employers_in_the_intimation_only_branch :
    haryanaIntimationSection 19 = true ∧ generalHaryanaSections 19 = false ∧
    haryanaIntimationSection 20 = false ∧ generalHaryanaSections 20 = true := by
  decide

-- H03. The notice names both modes of compliance while its power is a general section.
def mayNoticeRegistrationTargets : List String := ["13", "13A"]
def exemptionSectionApplies (workers : Nat) : Bool := generalHaryanaSections workers

theorem the_may_notice_names_a_small_shop_duty_and_cites_a_general_section :
    mayNoticeRegistrationTargets.contains "13A" = true ∧ haryanaIntimationSection 19 = true ∧
    exemptionSectionApplies 19 = false ∧ exemptionSectionApplies 20 = true := by
  decide

-- H04. The certificate and information number are distinct statutory outputs.
inductive HaryanaFiling where
  | onlineRegistrationCertificate
  | basicInformationNumber
  deriving DecidableEq

def haryanaFiling (workers : Nat) : HaryanaFiling :=
  if generalHaryanaSections workers then .onlineRegistrationCertificate else .basicInformationNumber

def registrationApplicationMonths : Nat := 1
def businessIntimationMonths : Nat := 1

theorem the_two_haryana_filings_share_a_deadline_and_have_different_outputs :
    registrationApplicationMonths = businessIntimationMonths ∧ haryanaFiling 19 ≠ haryanaFiling 20 := by
  decide

-- H05. The illustrated calendar uses elapsed days after each separate event.
def detailsChangeDays : Nat := 7
def establishmentClosureDays : Nat := 30

theorem change_reporting_and_closure_reporting_use_different_deadlines :
    detailsChangeDays < establishmentClosureDays ∧
    10 > detailsChangeDays ∧ 10 ≤ establishmentClosureDays := by
  decide

-- H06. Compare the figures changed by the Act, apart from applicable exemptions.
def formerDailyWorkHours : Nat := 9
def amendedDailyWorkHours : Nat := 10
def formerQuarterlyOvertime : Nat := 50
def amendedQuarterlyOvertime : Nat := 156
def formerHoursBeforeRest : Nat := 5
def amendedHoursBeforeRest : Nat := 6

theorem the_haryana_amendment_raises_three_separate_work_time_figures :
    formerDailyWorkHours < amendedDailyWorkHours ∧ formerQuarterlyOvertime < amendedQuarterlyOvertime ∧
    formerHoursBeforeRest < amendedHoursBeforeRest := by
  decide

-- H07. The spread-over model includes rest time and assumes just the printed exemptions.
def marchExemptedSections : List Nat := [9, 10]
def principalSpreadOverHours : Nat := 10
def marchNoticeSpreadOverHours : Nat := 12

theorem the_march_notice_allows_a_longer_spread_over_and_does_not_name_section_eight :
    !(marchExemptedSections.contains 8) = true ∧ !(marchExemptedSections.contains 11) = true ∧
    principalSpreadOverHours < 11 ∧ 11 ≤ marchNoticeSpreadOverHours := by
  decide

-- H08. The conduct-specific provision and residual provision have separate triggers.
def falseRecordPenaltyApplies (intentFalseEntry wilfulOmission : Bool) : Bool :=
  intentFalseEntry || wilfulOmission

def residualPenaltyApplies (contravention hasSpecificPenalty : Bool) : Bool :=
  contravention && !hasSpecificPenalty

theorem the_specific_false_record_penalty_precedes_the_residual_route_in_the_model :
    falseRecordPenaltyApplies true false = true ∧ falseRecordPenaltyApplies false true = true ∧
    residualPenaltyApplies true true = false ∧ residualPenaltyApplies true false = true := by
  decide

-- TN01. The statute gives one identified subsection its own deemed date.
def urbanRulesStart : Nat := 20230413
def retrospectivePowerDeemedDate : Nat := 20230413
def urbanAmendmentAssent : Nat := 20240705

theorem the_tamil_nadu_act_aligns_its_stated_rulemaking_date_with_the_2023_rules :
    urbanRulesStart = retrospectivePowerDeemedDate ∧ retrospectivePowerDeemedDate < urbanAmendmentAssent := by
  decide

-- TN02. These describe the printed deadline basis, without construing the third year.
inductive LicenceExpiry where
  | yearsFromIssue (years : Nat)
  | marchEndOfThirdYear
  deriving DecidableEq

def originalLicenceExpiry : LicenceExpiry := .yearsFromIssue 3
def licenceExpiry2025 : LicenceExpiry := .marchEndOfThirdYear
def licenceExpiry2026 : LicenceExpiry := .yearsFromIssue 10

theorem three_versions_of_rule_290_use_distinct_expiry_terms :
    originalLicenceExpiry ≠ licenceExpiry2025 ∧ licenceExpiry2025 ≠ licenceExpiry2026 ∧
    originalLicenceExpiry ≠ licenceExpiry2026 := by
  decide

-- TN03. The September notice requires current registration for the same trade and premises.
def localLicenceExemption (registered samePremises sameTrade : Bool) : Bool :=
  registered && samePremises && sameTrade

theorem the_municipal_licence_exemption_requires_both_scope_matches :
    localLicenceExemption true true true = true ∧ localLicenceExemption true false true = false ∧
    localLicenceExemption true true false = false ∧ localLicenceExemption false true true = false := by
  decide

-- TN04. If validly applied for, a qualifying state registration can be deemed granted.
def tamilNaduRegistrationThreshold : Nat := 10
def inspectorPeriodHours : Nat := 24

def registrationDeemed (workers hours : Nat) (validApplication issued : Bool) : Bool :=
  decide (tamilNaduRegistrationThreshold ≤ workers) && validApplication &&
  !issued && decide (inspectorPeriodHours ≤ hours)

theorem the_deemed_state_registration_rule_uses_a_worker_threshold_and_a_clock :
    registrationDeemed 9 25 true false = false ∧ registrationDeemed 10 23 true false = false ∧
    registrationDeemed 10 25 true false = true := by
  decide

-- TN05. The 2025 proviso adds an express route for trades outside the listed schedules.
def listedTradeRoute (listed : Bool) : Bool := listed
def licenceRouteAfter2025 (listed outsideScheduleProvisoApplies : Bool) : Bool :=
  listed || outsideScheduleProvisoApplies

theorem the_2025_rule_extension_covers_a_qualifying_unlisted_trade :
    listedTradeRoute false = false ∧ licenceRouteAfter2025 false true = true ∧
    licenceRouteAfter2025 true false = true := by
  decide

-- TN06. Distinguish the published validity period and the text on collection.
def retainedCollectionOptionsYears : List Nat := [1, 2, 3]
def newLicenceValidityYears : Nat := 10

theorem the_retained_fee_collection_choices_are_shorter_than_the_new_licence_term :
    retainedCollectionOptionsYears.all (fun years => decide (years < newLicenceValidityYears)) = true ∧
    retainedCollectionOptionsYears.contains 3 = true ∧
    retainedCollectionOptionsYears.contains newLicenceValidityYears = false := by
  decide

-- TN07. The principal provision and the notified act have different textual objects.
def municipalVestingSubsection : Nat := 1
def controlWithdrawalSubsection : Nat := 2
def avadiNoticeSubsection : Nat := 2

theorem the_avadi_notice_cites_the_control_withdrawal_subsection :
    avadiNoticeSubsection = controlWithdrawalSubsection ∧
    avadiNoticeSubsection ≠ municipalVestingSubsection := by
  decide

-- PB01. The two source batches were read from Gazette PDFs.
def electricityDutyFinalSection : Nat := 16
def electricityDutyExemptionSection : Nat := 12
def printedPunjabOrdinalLocators : List String :=
  ["23rd", "23rd", "23rd", "23rd", "23rd", "23rd", "23rd", "23rd", "23rd", "23rd", "23rd", "23rd", "23rd"]

theorem all_thirteen_notices_print_a_locator_beyond_the_acts_sections :
    printedPunjabOrdinalLocators.length = 13 ∧ printedPunjabOrdinalLocators.all (· == "23rd") = true ∧
    electricityDutyExemptionSection ≤ electricityDutyFinalSection ∧ electricityDutyFinalSection < 23 := by
  decide

-- PB02. Stated period start, date at signoff, date at notice heading, and Gazette date.
def punjabPeriodAndNoticeDates : List (Nat × Nat × Nat × Nat) := [
  (20230823, 20260604, 20260608, 20260731), (20230823, 20260604, 20260608, 20260731),
  (20230828, 20260615, 20260713, 20260807), (20230831, 20260615, 20260713, 20260807),
  (20230829, 20260615, 20260713, 20260807), (20251018, 20260812, 20260817, 20261023),
  (20251205, 20260812, 20260817, 20261023), (20241115, 20260812, 20260817, 20261023),
  (20250405, 20260812, 20260817, 20261023), (20251229, 20260812, 20260817, 20261023),
  (20250103, 20260814, 20260821, 20261023), (20231120, 20260814, 20260818, 20261023),
  (20260129, 20260812, 20260817, 20261023)
]

theorem each_of_the_thirteen_notices_lists_a_period_beginning_before_its_date :
    punjabPeriodAndNoticeDates.length = 13 ∧
    punjabPeriodAndNoticeDates.all
      (fun (start, signoff, noticeDate, published) => decide (start < signoff ∧ signoff < noticeDate ∧ noticeDate < published)) = true := by
  decide

-- PB03. The notices can also stop earlier if the permitted incentive is exhausted.
def punjabDeclaredYears : List Nat := [10, 10, 10, 10, 10, 7, 10, 7, 7, 10, 10, 7, 10]

def modeledExemptionEnd (nominalEnd exhaustionDay : Nat) : Nat :=
  min nominalEnd exhaustionDay

theorem the_notices_use_two_nominal_terms_with_an_earlier_exhaustion_condition :
    (punjabDeclaredYears.filter (· == 7)).length = 4 ∧
    (punjabDeclaredYears.filter (· == 10)).length = 9 ∧ modeledExemptionEnd 10 6 = 6 := by
  decide

end IndiaStateGazetteAuthorities
