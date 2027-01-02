/-!
Models for STATE-GST-AUTHORITY-AUDIT.md.
The report records the source facts and the scope of each comparison.
-/
namespace IndiaStateGstAuthorities

-- SG01–03. Compare the printed Act numbers with the principal Acts.
def haryanaRecitalActNumber : Nat := 12
def haryanaPrincipalActNumber : Nat := 19
def rajasthanRecitalActNumber : Nat := 12
def rajasthanPrincipalActNumber : Nat := 9
def jharkhandJuneRecitalNumbers : List Nat := [11, 11]
def jharkhandPrincipalActNumber : Nat := 12

theorem the_haryana_registration_notice_misstates_the_act_number :
    haryanaRecitalActNumber ≠ haryanaPrincipalActNumber := by
  decide

theorem the_rajasthan_exemption_notice_misstates_the_act_number :
    rajasthanRecitalActNumber ≠ rajasthanPrincipalActNumber := by
  decide

theorem both_jharkhand_june_recitals_give_the_same_different_act_number :
    jharkhandJuneRecitalNumbers = [11, 11] ∧
    jharkhandJuneRecitalNumbers.all (· != jharkhandPrincipalActNumber) = true := by
  decide

-- SG04. The notice predates the separately identified track-and-trace provision.
def upExtensionGazetteDay : Nat := 20200807
def upTrackAndTraceInsertionYear : Nat := 2025
def upExtensionPrintedAddress : String := "148A"
def upTimeLimitPowerAddress : String := "168A"

theorem the_up_extension_notice_names_the_later_track_and_trace_address :
    upExtensionGazetteDay < upTrackAndTraceInsertionYear * 10000 + 101 ∧
    upExtensionPrintedAddress ≠ upTimeLimitPowerAddress := by
  decide

-- SG05. OCR joined wording from a neighboring column to the Act title.
def goaExtractedActWords : List String := ["To", "the", "Goa", "Goods", "and", "Services", "Tax", "Act"]
def goaPrintedActWords : List String := ["the", "Goa", "Goods", "and", "Services", "Tax", "Act"]

theorem the_goa_circular_image_resolves_the_neighboring_column_words :
    goaExtractedActWords ≠ goaPrintedActWords ∧ goaExtractedActWords.drop 1 = goaPrintedActWords := by
  decide

-- SG06–07. Distinguish heading date, deemed start and payment clocks.
def delhiWaiverHeadingDay : Nat := 20251201
def waiverDeemedStart : Nat := 20241101
def ordinaryPaymentDeadline : Nat := 20250331
def redeterminationMonths : Nat := 6

def redeterminationPaymentMonth (orderMonth : Nat) : Nat := orderMonth + redeterminationMonths

theorem the_delhi_waiver_notice_postdates_its_printed_ordinary_deadline :
    waiverDeemedStart < ordinaryPaymentDeadline ∧ ordinaryPaymentDeadline < delhiWaiverHeadingDay := by
  decide

theorem redetermination_uses_a_separate_payment_clock :
    ordinaryPaymentDeadline = 20250331 ∧
    redeterminationPaymentMonth 1 = 7 ∧ redeterminationPaymentMonth 3 = 9 := by
  decide

-- SG08. A later amendment restores the number of the annual-return subsection.
def delhi2021AnnualReturnSubsections : List Nat := []
def delhiLaterAnnualReturnSubsections : List Nat := [1, 2]

theorem delhi_restored_the_subsection_number_in_the_annual_return_notice :
    delhi2021AnnualReturnSubsections.contains 1 = false ∧
    delhiLaterAnnualReturnSubsections.contains 1 = true := by
  decide

-- SG09. The two downloaded Gazette links return the same bytes, represented by the digest.
def karnatakaFirstReturnCopy : String := "46c20044f59324ea4dd07b6907024d048224756c93b669bd5e0599d96a2084e8"
def karnatakaSecondReturnCopy : String := "46c20044f59324ea4dd07b6907024d048224756c93b669bd5e0599d96a2084e8"
def annualReturnExemptionCeiling : Nat := 20000000

theorem the_karnataka_return_exemption_copies_agree_and_include_the_ceiling :
    karnatakaFirstReturnCopy = karnatakaSecondReturnCopy ∧
    20000000 ≤ annualReturnExemptionCeiling ∧ ¬ (20000001 ≤ annualReturnExemptionCeiling) := by
  decide

-- SG10. Compare the catalogue's subject label with the operative Gazette name.
def upSharingCatalogueSystem : String := "Accounts Compiler"
def upSharingGazetteSystem : String := "Account Aggregator"

theorem the_up_sharing_catalogue_and_gazette_use_different_system_names :
    upSharingCatalogueSystem ≠ upSharingGazetteSystem := by
  decide

-- SG11. The Jharkhand rulebook displays its series year and distinct dates.
def jharkhandRulesSeriesYear : Nat := 2025
def jharkhandRulesEffectiveDay : Nat := 20260201
def jharkhandRulesGazetteDay : Nat := 20260402

theorem the_jharkhand_rules_use_a_2025_series_with_a_2026_deemed_start :
    jharkhandRulesSeriesYear * 10000 + 1231 < jharkhandRulesEffectiveDay ∧
    jharkhandRulesEffectiveDay < jharkhandRulesGazetteDay := by
  decide

-- SG12. October and December use the same short title for two instruments.
def firstKarnatakaRuleTitle : String := "Second Amendment Rules, 2026"
def secondKarnatakaRuleTitle : String := "Second Amendment Rules, 2026"
def firstKarnatakaGeneralStart : Nat := 20261101
def secondKarnatakaGeneralStart : Nat := 20261201
def secondKarnatakaGazetteDay : Nat := 20261205

theorem the_two_karnataka_second_amendments_have_different_starts :
    firstKarnatakaRuleTitle = secondKarnatakaRuleTitle ∧
    firstKarnatakaGeneralStart < secondKarnatakaGeneralStart ∧
    secondKarnatakaGeneralStart < secondKarnatakaGazetteDay := by
  decide

-- SG13–14. Model only the named automatic and officer referral routes.
def octoberAutoCancellation (timely paid belowThreshold finalReturn : Bool) : Bool :=
  timely && paid && (belowThreshold || finalReturn)
def decemberAutoCancellation (timely paid : Bool) : Bool := timely && paid
def decemberOfficerReferral (furnished paid : Bool) : Bool := !furnished || !paid

theorem the_december_cancellation_rule_removes_two_october_alternatives :
    octoberAutoCancellation true true false false = false ∧
    decemberAutoCancellation true true = true := by
  decide

theorem the_two_december_routing_clauses_leave_the_late_paid_example_unassigned :
    decemberAutoCancellation false true = false ∧ decemberOfficerReferral true true = false := by
  decide

-- SG15. Read the rule's retained cross-reference and the statute addresses independently.
def rule20EarlierDateCitation : Nat := 3
def section29RetrospectiveCancellation : Nat := 2
def section29ContinuingLiability : Nat := 3

theorem the_earlier_date_rule_points_to_the_continuing_liability_subsection :
    rule20EarlierDateCitation = section29ContinuingLiability ∧
    rule20EarlierDateCitation ≠ section29RetrospectiveCancellation := by
  decide

-- SG16. The illustrative issuance and receipt events use the same day count.
def cancellationDateReplyDays : Nat := 30

theorem receipt_and_issuance_can_give_different_reply_days_under_rule20 :
    10 + cancellationDateReplyDays = 40 ∧
    14 + cancellationDateReplyDays = 44 ∧ 40 < 42 ∧ 42 ≤ 44 := by
  decide

-- SG17. These are the lettered lists in the October substitution and December insertion.
def printedOctoberRule21Grounds : List String := ["a", "b", "c", "d", "e"]
def addedRule21Grounds : List String := ["f", "g"]

theorem the_corrigendum_adds_two_rule21_grounds_to_the_october_text :
    addedRule21Grounds.all (fun ground => !printedOctoberRule21Grounds.contains ground) = true ∧
    (printedOctoberRule21Grounds ++ addedRule21Grounds).length = 7 := by
  decide

-- SG18. The form originally used a different unit from the substantive rule.
inductive DayUnit where | calendar | working
  deriving DecidableEq

def printedCancellationFormUnit : DayUnit := .calendar
def correctedCancellationFormUnit : DayUnit := .working
def cancellationRuleUnit : DayUnit := .working

theorem the_corrected_cancellation_form_uses_the_rules_working_day_unit :
    printedCancellationFormUnit ≠ cancellationRuleUnit ∧
    correctedCancellationFormUnit = cancellationRuleUnit := by
  decide

-- SG19. The new provisos distinguish the orders by function and form.
inductive RefundOrder where | sanction | payment
  deriving DecidableEq

def requiresRevalidation (kind : RefundOrder) (disbursedInIssueYear : Bool) : Bool :=
  kind == .payment && !disbursedInIssueYear

theorem refund_sanction_and_payment_use_different_revalidation_rules :
    requiresRevalidation .sanction false = false ∧ requiresRevalidation .payment false = true ∧
    requiresRevalidation .payment true = false := by
  decide

-- SG20. The year on the Gazette page has three digits.
def explanationPrintedYear : Nat := 202
def neighboringCapitalGoodsYear : Nat := 2027

theorem the_refund_explanation_prints_a_truncated_commencement_year :
    explanationPrintedYear < 1000 ∧ 1000 ≤ neighboringCapitalGoodsYear := by
  decide

-- SG21. The form starts earlier than the rule amendment on attributed capital goods.
def amendedRefundFormStart : Nat := 20261201
def capitalGoodsFormulaStart : Nat := 20270401
def correctedDeclarationExcludesAllCapitalGoods : Bool := false

theorem the_corrected_refund_form_and_capital_goods_formula_have_separate_dates :
    amendedRefundFormStart < capitalGoodsFormulaStart ∧
    correctedDeclarationExcludesAllCapitalGoods = false := by
  decide

-- SG22. Assume ten days have elapsed and check the presence of each response.
def deemedRefundAcknowledgement (acknowledgement deficiency : Bool) : Bool :=
  !acknowledgement && !deficiency

theorem the_refund_default_requires_absence_of_both_forms :
    deemedRefundAcknowledgement false false = true ∧
    deemedRefundAcknowledgement true false = false ∧
    deemedRefundAcknowledgement false true = false := by
  decide

end IndiaStateGstAuthorities
