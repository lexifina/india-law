import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaCompetitionProcedure

private def phaseOnePeriod : Nat := 30
private def oldStandstillPeriod : Nat := 210
private def amendedStandstillPeriod : Nat := 150

private def literalStandstillEnds (elapsed : Nat) (section31Order : Bool) : Bool :=
  decide (amendedStandstillPeriod ≤ elapsed) || section31Order

private def phaseOneDeemedApproval (elapsed : Nat) (opinionFormed : Bool) : Bool :=
  decide (phaseOnePeriod ≤ elapsed) && !opinionFormed

theorem phase_one_deeming_is_absent_from_the_literal_standstill_triggers :
    phaseOneDeemedApproval 35 false = true ∧ literalStandstillEnds 35 false = false := by
  exact ⟨rfl, rfl⟩

theorem the_general_faq_gives_the_former_standstill_and_final_review_period :
    amendedStandstillPeriod ≤ 160 ∧ 160 < oldStandstillPeriod := by
  decide

private def workingDaysInFiveCompleteWeeks : Nat := 5 * 5

theorem the_general_faq_counts_working_days_for_phase_one :
    workingDaysInFiveCompleteWeeks ≤ phaseOnePeriod ∧ phaseOnePeriod < 5 * 7 := by
  decide

private def oldShowCauseReplyPeriod : Nat := 30
private def amendedShowCauseReplyPeriod : Nat := 15

theorem the_general_faq_gives_the_former_show_cause_response_period :
    amendedShowCauseReplyPeriod < 20 ∧ 20 ≤ oldShowCauseReplyPeriod := by
  decide

private inductive FilingForm where
  | formI
  | formII
  | formIII
  | formIV
  deriving DecidableEq

private def faqPublicationForm : FilingForm := .formIV
private def gazettedPublicationForm : FilingForm := .formIII
private def faqWorkingDaysForPublication : Nat := 10
private def gazettedDaysForPublication : Nat := 7
private def faqWorkingDaysForPublicObjections : Nat := 15
private def statutoryDaysForPublicObjections : Nat := 10

theorem the_general_faq_gives_the_former_publication_form_and_deadline :
    faqPublicationForm ≠ gazettedPublicationForm ∧
    7 ≤ faqWorkingDaysForPublication ∧ gazettedDaysForPublication < 9 ∧
    10 ≤ faqWorkingDaysForPublicObjections ∧ statutoryDaysForPublicObjections < 12 := by
  decide

private inductive SummaryLocation where
  | column (form : FilingForm) (number : Nat)
  | attachment (form : FilingForm) (part item : Nat)
  deriving DecidableEq

private def formThreeSource : SummaryLocation := .column .formII 1
private def formOneSummary : SummaryLocation := .attachment .formI 8 6
private def formTwoSummary : SummaryLocation := .attachment .formII 7 6

theorem the_publication_form_points_away_from_both_summary_attachments :
    formThreeSource ≠ formOneSummary ∧ formThreeSource ≠ formTwoSummary := by
  decide

private def daysToReportChangeAfterAcknowledgement : Nat := 10

theorem a_change_after_the_acknowledgement_window_cannot_be_reported_in_time
    (reportWorkingDay : Nat) (changeHasOccurred : 11 ≤ reportWorkingDay) :
    ¬ reportWorkingDay ≤ daysToReportChangeAfterAcknowledgement := by
  intro reportedInTime
  have noElevenAtMostDeadline : ¬ 11 ≤ daysToReportChangeAfterAcknowledgement := by decide
  exact noElevenAtMostDeadline (Nat.le_trans changeHasOccurred reportedInTime)

private inductive Security where
  | statutoryShare
  | convertibleOutsideSharesDefinition
  deriving DecidableEq

private def firstAcquisitionDay (acquisitions : List (Nat × Security)) : Option Nat :=
  acquisitions.head?.map Prod.fst

private def firstShareAcquisitionDay (acquisitions : List (Nat × Security)) : Option Nat :=
  (acquisitions.find? fun purchase => purchase.2 == .statutoryShare).map Prod.fst

private def convertibleOnlyPurchases : List (Nat × Security) :=
  [(2, .convertibleOutsideSharesDefinition), (5, .convertibleOutsideSharesDefinition)]

theorem the_share_based_clock_has_no_trigger_for_convertible_only_purchases :
    firstAcquisitionDay convertibleOnlyPurchases = some 2 ∧
    firstShareAcquisitionDay convertibleOnlyPurchases = none := by
  exact ⟨rfl, rfl⟩

-- Amounts in this example are in crore rupees. Other filing exemptions are held absent.
private def assetMinimum : Nat := 450
private def turnoverMinimum : Nat := 1250
private def transactionValueThreshold : Nat := 2000
private def meetsSmallTargetThreshold (assets turnover : Nat) : Bool :=
  decide (assets ≤ assetMinimum ∨ turnover ≤ turnoverMinimum)

private def meetsDealValueRoute (consideration : Nat) (substantialIndianOperations : Bool) : Bool :=
  decide (transactionValueThreshold < consideration) && substantialIndianOperations

theorem the_small_target_amounts_can_coexist_with_a_notifiable_deal_value :
    meetsSmallTargetThreshold 300 100 = true ∧ meetsDealValueRoute 2100 true = true := by
  exact ⟨rfl, rfl⟩

-- The amounts are in lakh rupees, ordered by Form I and Form II.
private def generalFaqNoticeFees : Nat × Nat := (20, 65)
private def gazettedNoticeFees : Nat × Nat := (30, 90)

theorem the_general_faq_understates_both_notice_fees :
    gazettedNoticeFees.1 - generalFaqNoticeFees.1 = 10 ∧
    gazettedNoticeFees.2 - generalFaqNoticeFees.2 = 25 := by
  exact ⟨rfl, rfl⟩

private def acceptsLengthUnderPublishedNotes (words : Nat) : Bool := decide (1000 ≤ words)
private def acceptsLengthUnderCurrentRule (words : Nat) : Bool := decide (words ≤ 1000)

theorem the_filing_notes_and_the_rule_apply_opposite_summary_limits :
    acceptsLengthUnderPublishedNotes 900 = false ∧ acceptsLengthUnderCurrentRule 900 = true ∧
    acceptsLengthUnderPublishedNotes 1100 = true ∧ acceptsLengthUnderCurrentRule 1100 = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

private def faqWithdrawalWindowMonths : Nat := 3
private def gazettedWithdrawalWindowDays : Nat := 45

theorem the_general_faq_gives_a_longer_refiling_credit_after_withdrawal :
    gazettedWithdrawalWindowDays < 60 ∧ 60 < faqWithdrawalWindowMonths * 28 := by
  decide

private def introductoryNotesFilingPeriod : Nat := 30

theorem the_introductory_notes_give_a_deadline_before_the_statutory_filing_limit :
    introductoryNotesFilingPeriod < 40 ∧ 40 < 80 := by
  decide

private def filingPageConfidentialityReference : Nat := 30
private def currentConfidentialityReference : Nat := 7
private def currentAgencyCooperationReference : Nat := 30

theorem the_filing_page_points_to_interagency_cooperation_for_confidentiality :
    filingPageConfidentialityReference = currentAgencyCooperationReference ∧
    filingPageConfidentialityReference ≠ currentConfidentialityReference := by
  decide

private def settlementPrintedReferenceYear : Nat := 2009
private def currentGeneralRegulationsYear : Nat := 2024
private def amendedCommitmentReferenceYear : Nat := 2024
private def settlementPrintedConfidentialityInspectionAndFeeRefs : List Nat := [35, 37, 50]
private def successorConfidentialityInspectionAndFeeRefs : List Nat := [36, 38, 51]

theorem settlement_regulations_keep_the_edition_retired_from_commitments :
    settlementPrintedReferenceYear ≠ currentGeneralRegulationsYear ∧
    amendedCommitmentReferenceYear = currentGeneralRegulationsYear ∧
    settlementPrintedConfidentialityInspectionAndFeeRefs.map (· + 1) =
      successorConfidentialityInspectionAndFeeRefs := by
  decide

private def amendedCommitmentFilingPeriod : Nat := 60
private def commitmentCureWorkingDays : Nat := 10

theorem a_timely_commitment_application_can_be_refiled_after_the_ordinary_limit :
    58 ≤ amendedCommitmentFilingPeriod ∧ amendedCommitmentFilingPeriod < 62 ∧
    62 - 59 ≤ commitmentCureWorkingDays := by
  decide

private def amendedCommitmentReviewWorkingDays : Nat := 180

theorem the_commitment_resumption_dates_diverge_when_response_time_is_excluded :
    amendedCommitmentReviewWorkingDays < 185 ∧
    185 - 15 ≤ amendedCommitmentReviewWorkingDays := by
  decide

-- Calendar dates are ordered using YYYYMMDD. The witness is away from either cutoff day.
private def ruralBankEarlierFiveYearAnniversary : Nat := 20220810
private def ruralBankLaterPublication : Nat := 20230719
private def ruralBankLaterFiveYearAnniversary : Nat := 20280719

theorem the_general_faq_cites_the_expired_rural_bank_exemption :
    ruralBankEarlierFiveYearAnniversary < 20261209 ∧
    ruralBankLaterPublication ≤ 20261209 ∧ 20261209 < ruralBankLaterFiveYearAnniversary := by
  decide

-- A financial year is represented by its starting calendar year.
private def financialYear (calendarYear month : Nat) : Nat :=
  if month < 4 then calendarYear - 1 else calendarYear

private def priorFinancialYear (calendarYear month : Nat) : Nat :=
  financialYear calendarYear month - 1

theorem the_filing_year_and_transaction_trigger_can_select_different_turnover_years :
    priorFinancialYear 2025 3 = 2023 ∧ priorFinancialYear 2025 7 = 2024 := by
  exact ⟨rfl, rfl⟩

end Legal.IndiaCompetitionProcedure
