import LegalProofs.History

/-!
# Uttarakhand's Jan Vishwas Act and labour rules

The Gazette addresses, assumptions and scope of each comparison are in
`UTTARAKHAND-2026-AUDIT.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaUttarakhand2026Audit

private structure FineRange where
  minimum : Option Nat
  maximum : Nat

private def reservationOffenceFine : FineRange := ⟨none, 40000⟩
private def organicAgricultureFine : FineRange := ⟨some 50000, 500000⟩

private def janVishwasIncrease (fine : FineRange) : Option Nat :=
  fine.minimum.map (fun minimum => minimum * 10 / 100)

theorem uttarakhand_jan_vishwas_increase_has_no_minimum_for_a_capped_fine :
    reservationOffenceFine.maximum = 40000 ∧
      janVishwasIncrease reservationOffenceFine = none ∧
      janVishwasIncrease organicAgricultureFine = some 5000 := by
  decide

private def riverValleyProvisoConjunctive (clauseA clauseB : Bool) : Bool :=
  clauseA && clauseB

private def riverValleyProvisoDistributive (clauseA clauseB : Bool) : Bool :=
  clauseA || clauseB

theorem uttarakhand_river_valley_joint_and_individual_readings_differ :
    riverValleyProvisoConjunctive true false = false ∧
      riverValleyProvisoDistributive true false = true ∧
      riverValleyProvisoConjunctive false true = false ∧
      riverValleyProvisoDistributive false true = true ∧
      riverValleyProvisoConjunctive true true = true := by
  decide

private def organicAgricultureOriginal : (Nat × Nat) × String :=
  ((2020, 8), "The Uttarakhand Organic Agriculture Act, 2019")

private def organicAgricultureScheduleEntry : (Nat × Nat) × String :=
  ((2020, 8), "The Uttarakhand Organic Agriculture Department Act, 2019")

theorem uttarakhand_organic_agriculture_amendment_changes_the_printed_title :
    organicAgricultureScheduleEntry.1 = organicAgricultureOriginal.1 ∧
      organicAgricultureScheduleEntry.2 ≠ organicAgricultureOriginal.2 := by
  decide

private inductive WageCodeSubject where
  | shortWorkingDay | inspectorJurisdiction | unionAdvisoryBoard | stateAdvisoryBoard | boardTerms
  deriving DecidableEq

private def wageCodeSubjects : List ((Nat × Option Nat) × WageCodeSubject) :=
  [((10, none), .shortWorkingDay), ((51, some 1), .inspectorJurisdiction),
   ((42, some 1), .unionAdvisoryBoard), ((42, some 4), .stateAdvisoryBoard),
   ((42, some 11), .boardTerms)]

private def wageNoticeInspectorReference : Nat × Option Nat := (10, some 1)

theorem uttarakhand_wage_notice_points_to_an_absent_inspector_address :
    wageCodeSubjects.lookup wageNoticeInspectorReference = none ∧
      wageCodeSubjects.lookup (wageNoticeInspectorReference.1, none) = some .shortWorkingDay ∧
      wageCodeSubjects.lookup (51, some 1) = some .inspectorJurisdiction := by
  decide

private def quorumCondition (total present employers employees : Nat) : Prop :=
  total ≤ 3 * present ∧ 0 < employers ∧ 0 < employees

private def englishRule25BarsBusiness (hasQuorum : Prop) : Prop := hasQuorum
private def hindiRule25BarsBusiness (hasQuorum : Prop) : Prop := ¬ hasQuorum

theorem uttarakhand_wage_board_quorum_has_opposite_language_tests
    (total present employers employees : Nat)
    (representedQuorum : quorumCondition total present employers employees) :
    englishRule25BarsBusiness (quorumCondition total present employers employees) ∧
      ¬ hindiRule25BarsBusiness (quorumCondition total present employers employees) := by
  exact ⟨representedQuorum, fun hindiBars => hindiBars representedQuorum⟩

private def wageBoardTermReference : Nat × Option Nat := (42, some 1)

theorem uttarakhand_wage_board_term_points_to_the_central_board :
    wageCodeSubjects.lookup wageBoardTermReference = some .unionAdvisoryBoard ∧
      wageCodeSubjects.lookup (42, some 4) = some .stateAdvisoryBoard ∧
      wageCodeSubjects.lookup (42, some 11) = some .boardTerms := by
  decide

private def nominationFamily (hasSpouse hasEligibleDependentParent : Bool) : Bool :=
  hasSpouse || hasEligibleDependentParent

private def rule40NominationAvailable (hasFamily hasSpouse : Bool) : Bool :=
  !hasFamily || hasSpouse

theorem uttarakhand_wage_nomination_excludes_a_parent_only_family :
    nominationFamily false true = true ∧
      rule40NominationAvailable (nominationFamily false true) false = false := by
  decide

private def wageAppealCodeDays : Nat := 90

private def codeWageAppealWithinTime (appealDay : Nat) : Prop :=
  appealDay ≤ wageAppealCodeDays

private def rule44EmployerDepositCondition (paidDeposit claim : Nat) : Prop :=
  claim ≤ paidDeposit

theorem uttarakhand_employer_appeal_requires_a_deposit_beyond_the_code_clock
    (appealDay paidDeposit claim : Nat)
    (timely : appealDay ≤ 90) (lessThanClaim : paidDeposit < claim) :
    codeWageAppealWithinTime appealDay ∧ ¬ rule44EmployerDepositCondition paidDeposit claim := by
  exact ⟨timely, Nat.not_le_of_lt lessThanClaim⟩

private def wageCodeRecordsApply (agricultureOrDomestic : Bool) (workers : Nat) : Prop :=
  ¬ (agricultureOrDomestic = true ∧ workers ≤ 5)

private def printedWageRecordRulesApply (codeAppliesGenerally : Bool) : Prop :=
  codeAppliesGenerally = true

theorem uttarakhand_wage_record_rules_do_not_repeat_the_small_employer_exception
    (workers : Nat) (smallEmployer : workers ≤ 5) :
    printedWageRecordRulesApply true ∧ ¬ wageCodeRecordsApply true workers := by
  exact ⟨rfl, fun codeApplies => codeApplies ⟨rfl, smallEmployer⟩⟩

private inductive TradeUnionSubject where
  | financialStatement | unionRules | certificate | register | definitions | annualReturn
  deriving DecidableEq

private def registrationApplicationSchedules : List (Nat × TradeUnionSubject) :=
  [(2, .unionRules), (3, .financialStatement)]

private def circulatedRegistrationStatementSchedule : Nat := 2
private def tradeUnionCertificateRuleInBody : Nat × Nat := (11, 2025)
private def tradeUnionCertificateIssuingRule : Nat × Nat := (13, 2026)
private def tradeUnionRegisterCaption : (Nat × Nat) × Nat := ((9, 2), 14)
private def tradeUnionRegisterAuthority : (Nat × Nat) × Nat := ((9, 3), 13)

theorem uttarakhand_union_registration_paperwork_has_stale_addresses :
    registrationApplicationSchedules.lookup circulatedRegistrationStatementSchedule =
      some .unionRules ∧
    registrationApplicationSchedules.lookup 3 = some .financialStatement ∧
    tradeUnionCertificateRuleInBody ≠ tradeUnionCertificateIssuingRule ∧
    tradeUnionRegisterCaption.1 ≠ tradeUnionRegisterAuthority.1 ∧
    tradeUnionRegisterCaption.2 ≠ tradeUnionRegisterAuthority.2 := by
  decide

private def tradeUnionReturnCaptionRule : Nat × Nat := (2, 1)

private def tradeUnionRuleSubjects : List ((Nat × Nat) × TradeUnionSubject) :=
  [((2, 1), .definitions), ((27, 1), .annualReturn)]

theorem uttarakhand_trade_union_return_points_to_definitions :
    tradeUnionRuleSubjects.lookup tradeUnionReturnCaptionRule = some .definitions ∧
      tradeUnionRuleSubjects.lookup (27, 1) = some .annualReturn := by
  decide

private inductive IndustrialCodeSubject where
  | standingOrdersModification | disciplinaryProceedings | failureReport | complaint
  deriving DecidableEq

private def industrialCodeSubjects : List (Nat × IndustrialCodeSubject) :=
  [(35, .standingOrdersModification), (38, .disciplinaryProceedings),
   (53, .failureReport), (91, .complaint)]

private def modificationFormCaption : Nat × Nat := (35, 2)
private def modificationFormBody : Nat := 38

theorem uttarakhand_standing_order_modification_form_cites_disciplinary_proceedings :
    industrialCodeSubjects.lookup modificationFormCaption.1 = some .standingOrdersModification ∧
      industrialCodeSubjects.lookup modificationFormBody = some .disciplinaryProceedings := by
  decide

private def arbitrationFormAwardDeadline
    (centralAgreementPublication _stateMajorityNotice : Option Nat) (agreedDays : Nat) : Option Nat :=
  centralAgreementPublication.map (· + agreedDays)

theorem uttarakhand_arbitration_form_clock_requires_central_agreement_publication
    (stateNotificationDay centralPublicationDay agreedDays : Nat) :
    arbitrationFormAwardDeadline none (some stateNotificationDay) agreedDays = none ∧
      arbitrationFormAwardDeadline (some centralPublicationDay) (some stateNotificationDay) agreedDays =
        some (centralPublicationDay + agreedDays) := by
  exact ⟨rfl, rfl⟩

private def conciliationCodeDeadline (receiptDay : Nat) : Nat := receiptDay + 90
private def conciliationRuleDeadline (reportDay : Nat) : Nat := reportDay + 30
private def conciliationRuleFilingSubrule : Nat := 2
private def conciliationRuleReportReference : Nat := 2
private def conciliationCodeFailureReport : Nat × Nat := (53, 4)

theorem uttarakhand_tribunal_rule_shortens_filing_and_refers_back_to_itself
    (reportDay receiptDay : Nat) (receivedOnOrAfterReport : reportDay ≤ receiptDay) :
    conciliationRuleReportReference = conciliationRuleFilingSubrule ∧
      conciliationRuleReportReference ≠ conciliationCodeFailureReport.2 ∧
      industrialCodeSubjects.lookup conciliationCodeFailureReport.1 = some .failureReport ∧
      ∃ filingDay, receiptDay ≤ filingDay ∧
        filingDay ≤ conciliationCodeDeadline receiptDay ∧
        conciliationRuleDeadline reportDay < filingDay := by
  refine ⟨by decide, by decide, by decide, conciliationCodeDeadline receiptDay, ?_, Nat.le_refl _, ?_⟩
  · exact Nat.le_add_right _ _
  · exact Nat.lt_of_le_of_lt (Nat.add_le_add_right receivedOnOrAfterReport 30)
      (Nat.add_lt_add_left (by decide : 30 < 90) receiptDay)

private inductive AwardParticipant where
  | party | properlySummonedNonparty | otherwiseInvolved

private def section57Binds : AwardParticipant → Bool
  | .party | .properlySummonedNonparty => true
  | .otherwiseInvolved => false

private def rule44AwardList : AwardParticipant → Bool
  | .party => true
  | .properlySummonedNonparty | .otherwiseInvolved => false

theorem uttarakhand_award_list_omits_properly_summoned_nonparties :
    section57Binds .properlySummonedNonparty = true ∧
      rule44AwardList .properlySummonedNonparty = false := by
  decide

private def section62StrikeReportDays : Nat := 5
private def rule45StrikeReportDays : Nat := 15

theorem uttarakhand_strike_report_rule_gives_ten_more_days_than_the_code
    (noticeDay : Nat) :
    noticeDay + section62StrikeReportDays < noticeDay + rule45StrikeReportDays ∧
      rule45StrikeReportDays - section62StrikeReportDays = 10 := by
  exact ⟨Nat.add_lt_add_left (by decide) noticeDay, by decide⟩

private def strikeFormWorkerSignatureSlots : Nat := 5

theorem uttarakhand_strike_form_five_signatures_can_fall_short_of_one_third :
    3 * strikeFormWorkerSignatureSlots < 18 ∧ 3 * 6 = 18 := by
  decide

private def lockoutFormRuleReference : Nat := 45
private def lockoutIssuanceRule : Nat := 46
private def lockoutFormBodySubsection : Nat := 6
private def lockoutNoticeSubsection : Nat := 2

theorem uttarakhand_lockout_form_points_to_strike_and_reporting_provisions :
    lockoutFormRuleReference = 45 ∧ lockoutFormRuleReference ≠ lockoutIssuanceRule ∧
      lockoutFormBodySubsection = 6 ∧ lockoutFormBodySubsection ≠ lockoutNoticeSubsection := by
  decide

private def complaintFormBodyRule : Nat := 91
private def complaintFormAssignmentRule : Nat := 60
private def industrialRelationLastRule : Nat := 64

theorem uttarakhand_complaint_form_calls_code_section_ninety_one_a_rule :
    industrialRelationLastRule < complaintFormBodyRule ∧
      complaintFormAssignmentRule ≤ industrialRelationLastRule ∧
      industrialCodeSubjects.lookup complaintFormBodyRule = some .complaint := by
  decide

end Legal.IndiaUttarakhand2026Audit

#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_jan_vishwas_increase_has_no_minimum_for_a_capped_fine
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_river_valley_joint_and_individual_readings_differ
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_organic_agriculture_amendment_changes_the_printed_title
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_wage_notice_points_to_an_absent_inspector_address
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_wage_board_quorum_has_opposite_language_tests
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_wage_board_term_points_to_the_central_board
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_wage_nomination_excludes_a_parent_only_family
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_employer_appeal_requires_a_deposit_beyond_the_code_clock
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_wage_record_rules_do_not_repeat_the_small_employer_exception
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_union_registration_paperwork_has_stale_addresses
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_trade_union_return_points_to_definitions
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_standing_order_modification_form_cites_disciplinary_proceedings
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_arbitration_form_clock_requires_central_agreement_publication
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_tribunal_rule_shortens_filing_and_refers_back_to_itself
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_award_list_omits_properly_summoned_nonparties
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_strike_report_rule_gives_ten_more_days_than_the_code
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_strike_form_five_signatures_can_fall_short_of_one_third
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_lockout_form_points_to_strike_and_reporting_provisions
#print axioms Legal.IndiaUttarakhand2026Audit.uttarakhand_complaint_form_calls_code_section_ninety_one_a_rule
