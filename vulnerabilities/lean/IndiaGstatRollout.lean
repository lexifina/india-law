import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaGstatRollout

private def principalStaffRulesArticle : Nat := 309
private def staffAmendmentArticle : Nat := 390
private def parliamentaryReportArticle : Nat := 390
private def omittedArticles : List Nat := [390]

theorem the_staff_amendment_and_laying_record_name_an_omitted_article :
    staffAmendmentArticle = parliamentaryReportArticle ∧
    staffAmendmentArticle ≠ principalStaffRulesArticle ∧
    omittedArticles.contains staffAmendmentArticle = true := by
  exact ⟨rfl, by decide, rfl⟩

-- Dates are encoded in YYYYMMDD order. The filing example tests only the displayed range.
private def homepageFilingOrderNumber : Option Nat := none
private def homepageAppealRangeEnd : Nat := 20220131
private def staggeredOrderRevocationDate : Nat := 20251218
private def observationDate : Nat := 20261209

theorem the_portal_names_a_blank_order_and_retains_the_earlier_filing_range :
    homepageFilingOrderNumber = none ∧
    homepageAppealRangeEnd < 20261005 ∧
    staggeredOrderRevocationDate < observationDate := by
  decide

private def taxpayerCutoff : Nat := 20260501
private def displayedJulyDeadline : Nat := 20260731
private def illustrativeCommunication : Nat := 20260705

theorem an_ordinary_taxpayer_window_can_extend_past_the_portal_banner :
    taxpayerCutoff ≤ illustrativeCommunication ∧
    illustrativeCommunication + 300 = 20261005 ∧
    displayedJulyDeadline < 20261005 := by
  decide

private def printedScrutinyMemoDate : Nat := 20250310
private def scrutinyMemoSignatureDate : Nat := 20260310
private def scrutinyMemoDateInExtension : Nat := 20260310
private def originalProcedureRulesDate : Nat := 20250424

theorem the_extended_scrutiny_memo_has_two_different_printed_dates :
    printedScrutinyMemoDate < originalProcedureRulesDate ∧
    printedScrutinyMemoDate ≠ scrutinyMemoDateInExtension ∧
    scrutinyMemoSignatureDate = scrutinyMemoDateInExtension := by
  decide

private def statutorySingleMemberAmountLimit : Nat := 5000000
private def mayOrderSingleMemberAmountLimit : Nat := 5000000

theorem fifty_lakh_meets_the_statute_but_misses_the_may_order_description :
    5000000 ≤ statutorySingleMemberAmountLimit ∧
    ¬ (5000000 < mayOrderSingleMemberAmountLimit) := by
  decide

private def principalBenchClassesMet : List Bool := [false, true, false]

theorem the_principal_bench_list_changes_scope_when_read_conjunctively :
    principalBenchClassesMet.any id = true ∧ principalBenchClassesMet.all id = false := by
  exact ⟨rfl, rfl⟩

private def copiesCitationSubrule : Nat := 21
private def appealRuleSubrules : List Nat := [1, 2, 3]
private def documentsRule : Nat := 21

theorem the_copies_instruction_points_to_an_absent_subrule :
    appealRuleSubrules.contains copiesCitationSubrule = false ∧
    copiesCitationSubrule = documentsRule := by
  exact ⟨rfl, rfl⟩

private inductive CopyType where
  | attestedOnly
  | certified
  deriving BEq

private def commissionerApplicationCopy : CopyType := .attestedOnly
private def finalAcknowledgementCopy : CopyType := .certified

theorem an_attested_only_copy_meets_one_limb_of_the_documents_rule :
    ([commissionerApplicationCopy] : List CopyType).contains .attestedOnly = true ∧
    ([finalAcknowledgementCopy] : List CopyType).contains .attestedOnly = false := by
  exact ⟨rfl, rfl⟩

private def rule20Signed (party representative : Bool) : Bool := party || representative
private def rule22Signed (party representative : Bool) : Bool := party && representative

theorem a_representative_signature_satisfies_rule20_without_satisfying_rule22 :
    rule20Signed false true = true ∧ rule22Signed false true = false := by
  exact ⟨rfl, rfl⟩

private def authorityFieldCrossReference : Nat := 9
private def communicationDateItem : Nat := 9
private def earlierOrderItem : Nat := 10

theorem the_authority_field_cites_the_date_instead_of_the_earlier_order :
    authorityFieldCrossReference = communicationDateItem ∧
    authorityFieldCrossReference ≠ earlierOrderItem := by
  decide

-- The illustrative tax has a positive disputed portion and no amount in both classes.
private structure TaxPortion where
  amount : Nat
  admitted : Bool
  disputed : Bool

private def exampleTax : List TaxPortion :=
  [⟨10000, true, false⟩, ⟨90000, false, true⟩]

private def statutoryTaxBase : Nat :=
  ((exampleTax.filter TaxPortion.disputed).map TaxPortion.amount).sum

private def literalCaptionTaxBase : Nat :=
  ((exampleTax.filter (fun tax => tax.disputed && tax.admitted)).map TaxPortion.amount).sum

private def tenPercent (amount : Nat) : Nat := amount / 10

theorem requiring_the_deposit_base_to_be_disputed_and_admitted_changes_it :
    tenPercent statutoryTaxBase = 9000 ∧ tenPercent literalCaptionTaxBase < tenPercent statutoryTaxBase := by
  decide

private def rectificationRuleMonths : Nat := 1
private def rectificationStatuteMonths : Nat := 3

theorem a_rectification_request_can_be_after_the_rule_window_but_within_the_act :
    rectificationRuleMonths < 2 ∧ 2 ≤ rectificationStatuteMonths := by
  decide

private def certifiedCopiesFeeRuleReference : Option Nat := none
private def copyFeePerPage : Nat := 5

theorem the_nonparty_copy_fee_lists_an_amount_without_a_rule_number :
    certifiedCopiesFeeRuleReference = none ∧ copyFeePerPage = 5 := by
  decide

private def suratSummaryCitation : Nat × Nat := (113, 1)
private def gazettedTribunalSummaryCitation : Nat × Nat := (113, 2)
private def firstAppealSummaryCitation : Nat × Nat := (113, 1)

theorem an_issued_tribunal_summary_cites_the_first_appeal_rule :
    suratSummaryCitation = firstAppealSummaryCitation ∧
    suratSummaryCitation ≠ gazettedTribunalSummaryCitation := by
  decide

end Legal.IndiaGstatRollout
