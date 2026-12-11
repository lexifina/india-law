/-
  Source readings and assumptions appear in SECURITIES-AUTHORITY-AUDIT.md.
  Theorems check citation, timing, and procedure models rather than legal outcomes.
-/

namespace IndiaSecuritiesAuthorities

def historicalExtractedYears : List Nat := [1932, 1932, 1992]
def historicalImageYears : List Nat := [1952, 1952, 1952]

theorem the_three_forward_contracts_images_correct_extracted_years :
    historicalExtractedYears.length = 3 ∧ historicalImageYears.length = 3 ∧
      (historicalExtractedYears.zip historicalImageYears).all (fun pair => pair.1 != pair.2) = true := by
  decide

def forwardActIdentifier : Nat × Nat := (74, 1952)
def august1957PrintedIdentifier : Nat × Nat := (74, 1954)

theorem the_august1957_notice_prints_the_wrong_act_number_year :
    forwardActIdentifier.1 = august1957PrintedIdentifier.1 ∧
      forwardActIdentifier.2 ≠ august1957PrintedIdentifier.2 := by
  decide

def historicBylawSection : Nat := 12
def historicNoticeRecordsWrittenRequest : Bool := true

theorem the_historical_bylaw_notice_records_the_request_condition :
    historicBylawSection = 12 ∧ historicNoticeRecordsWrittenRequest = true := by
  decide

def futureContractsSection : Nat := 17
def existingContractsRateSection : Nat := 16

theorem the_historical_notice_uses_two_different_contract_powers :
    futureContractsSection ≠ existingContractsRateSection ∧ existingContractsRateSection = 16 := by
  decide

def exchangeRecognitionDay : Nat := 20150928
def forwardContractsRepealDay : Nat := 20150929

theorem the_exchange_transition_precedes_forward_contracts_repeal :
    exchangeRecognitionDay < forwardContractsRepealDay := by
  decide

def earlierContinuationEnd (statutoryEnd notifiedEnd : Nat) : Nat :=
  min statutoryEnd notifiedEnd

theorem legacy_exchange_instruments_use_the_earlier_continuation_end :
    earlierContinuationEnd 365 200 = 200 ∧ earlierContinuationEnd 365 400 = 365 := by
  decide

inductive RuleMaker where
  | centralGovernment
  | board
  deriving DecidableEq

def annualReportRuleMaker : RuleMaker := .centralGovernment
def statutoryRegulationMaker : RuleMaker := .board

theorem the_annual_report_and_regulation_grants_name_different_makers :
    annualReportRuleMaker ≠ statutoryRegulationMaker := by
  decide

def specialCourtDesignationAddresses : List String := ["26A", "26A", "22C"]
def specialCourtDeemedStart : Nat := 20130718
def specialCourtAmendmentPublication : Nat := 20140825

theorem special_court_designation_uses_three_locators_and_an_earlier_deemed_date :
    specialCourtDesignationAddresses = ["26A", "26A", "22C"] ∧
      specialCourtDeemedStart < specialCourtAmendmentPublication := by
  decide

def sebiAppealLeadIn : Nat := 2
def sebiAppealSubsectionTwoOperative : Bool := false
def distinctSettlementAppealBar : String := "15JB(4)"

theorem the_old_appeal_lead_in_and_the_live_settlement_bar_are_distinct :
    sebiAppealLeadIn = 2 ∧ sebiAppealSubsectionTwoOperative = false ∧
      distinctSettlementAppealBar ≠ "15T(2)" := by
  decide

def powersPassToIfsca (insideCentre permittedActivity : Bool) : Bool :=
  insideCentre && permittedActivity

theorem the_ifsc_allocation_requires_the_centre_and_a_permitted_activity :
    powersPassToIfsca true true = true ∧ powersPassToIfsca false true = false ∧
      powersPassToIfsca true false = false := by
  decide

def ifscaGeneralAndRegulationStart : Nat := 20200821
def ifscaTransferAndAmendmentsStart : Nat := 20201001

theorem the_general_ifsca_grants_precede_the_transfer_and_amendment_start :
    ifscaGeneralAndRegulationStart < ifscaTransferAndAmendmentsStart := by
  decide

def ifscUnitLetterReady (committeeApproved administratorIssues : Bool) : Bool :=
  committeeApproved && administratorIssues

theorem the_ifsc_unit_letter_is_a_separate_step_after_committee_approval :
    ifscUnitLetterReady false true = false ∧ ifscUnitLetterReady true false = false ∧
      ifscUnitLetterReady true true = true := by
  decide

def cmiPrincipalYear : Nat := 2025
def cmiJanuaryRecitalPrincipalYear : Nat := 2026
def cmiSecondAmendmentPrincipalYear : Nat := 2025

theorem the_january_cmi_recital_misdates_the_principal_instrument :
    cmiPrincipalYear ≠ cmiJanuaryRecitalPrincipalYear ∧ cmiPrincipalYear = cmiSecondAmendmentPrincipalYear := by
  decide

def cmiEnglishAuthorityAddresses : List String := ["28C", "23G"]
def cmiHindiAuthorityAddresses : List String := ["28C", "23G"]

theorem the_verified_cmi_authority_addresses_agree_between_languages :
    cmiEnglishAuthorityAddresses = cmiHindiAuthorityAddresses := by
  decide

def permitSharedPrincipalOfficer : Bool := true
def distributionHeadSatisfied (hasDistribution separateHead : Bool) : Bool :=
  !hasDistribution || separateHead

theorem shared_principal_officer_permission_leaves_the_distribution_head_requirement :
    permitSharedPrincipalOfficer = true ∧ distributionHeadSatisfied true false = false ∧
      distributionHeadSatisfied true true = true := by
  decide

def abuseEnglishClosingLabels : List Nat := [15, 15]
def abuseHindiClosingLabels : List Nat := [14, 15]

theorem the_english_market_abuse_print_repeats_15 :
    abuseEnglishClosingLabels = [15, 15] ∧ abuseEnglishClosingLabels ≠ abuseHindiClosingLabels := by
  decide

def abuseEnglishRecitalLabels : String × String := ("I and (g)", "(a) to I")
def abuseHindiRecitalLabels : String × String := ("(e) and (g)", "(a) to (e)")

theorem both_english_market_abuse_recital_locators_differ_from_hindi :
    abuseEnglishRecitalLabels.1 ≠ abuseHindiRecitalLabels.1 ∧
      abuseEnglishRecitalLabels.2 ≠ abuseHindiRecitalLabels.2 := by
  decide

def ifscDisappliedRegulationYears : List Nat := [2015, 2003]
def priorMarketActionSaved : Bool := true

theorem the_ifsc_savings_clause_names_two_regulations_and_preserves_earlier_actions :
    ifscDisappliedRegulationYears.length = 2 ∧ priorMarketActionSaved = true := by
  decide

def settlementMastheadToOperativeDays : Nat := 31
def settlementIdDateToOperativeDays : Nat := 30
def settlementSpecifiedDayAfter : Nat := 31

theorem the_recorded_settlement_commencement_matches_the_masthead_interval :
    settlementMastheadToOperativeDays = settlementSpecifiedDayAfter ∧
      settlementIdDateToOperativeDays ≠ settlementSpecifiedDayAfter := by
  decide

inductive PendingStage where
  | panelApproved
  | recommendationOnly
  | noRecommendation

inductive SettlementRoute where
  | oldApprovedTerms
  | choiceWithinDays (days : Nat)
  | freshInternalCommittee
  deriving DecidableEq

def pendingSettlementRoute : PendingStage → SettlementRoute
  | .panelApproved => .oldApprovedTerms
  | .recommendationOnly => .choiceWithinDays 30
  | .noRecommendation => .freshInternalCommittee

theorem regulation44_assigns_three_routes_to_the_three_pending_stages :
    pendingSettlementRoute .panelApproved = SettlementRoute.oldApprovedTerms ∧
      pendingSettlementRoute .recommendationOnly = SettlementRoute.choiceWithinDays 30 ∧
      pendingSettlementRoute .noRecommendation = SettlementRoute.freshInternalCommittee := by
  decide

def printedSettlementTableLocator : String := "15I(3)"
def extractedSettlementTableLocator : String := "15(3)"
def boardAdjudicationReviewLocator : String := "15I(3)"

theorem the_settlement_table_image_preserves_the_board_review_locator :
    printedSettlementTableLocator = boardAdjudicationReviewLocator ∧
      extractedSettlementTableLocator ≠ printedSettlementTableLocator := by
  decide

end IndiaSecuritiesAuthorities
