import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaWaqfImplementation

-- The modeled dates all have days that exist in the resulting calendar month.
private def calendarAnniversary (year month day monthsLater : Nat) : Nat :=
  let monthIndex := month - 1 + monthsLater
  (year + monthIndex / 12) * 10000 + (monthIndex % 12 + 1) * 100 + day

private def statutoryLegacyFilingAnniversary : Nat := calendarAnniversary 2025 4 8 6
private def portalLegacyFilingAnniversary : Nat := calendarAnniversary 2025 6 6 6

theorem the_legacy_filing_clocks_disagree_for_a_november_upload :
    statutoryLegacyFilingAnniversary < 20251101 ∧ 20251101 < portalLegacyFilingAnniversary := by
  decide

private def earliestExampleCreation : Nat := 20250409
private def newRegistrationModuleLaunch : Nat := 20250704
private def exampleRegistrationAnniversary : Nat := calendarAnniversary 2025 4 9 3

theorem the_new_registration_module_launched_near_the_first_deadline :
    earliestExampleCreation < newRegistrationModuleLaunch ∧
    newRegistrationModuleLaunch < exampleRegistrationAnniversary ∧
    exampleRegistrationAnniversary - newRegistrationModuleLaunch = 5 := by
  decide

private def section3BDescribesWaqf (existedBefore registeredBefore : Bool) : Bool :=
  existedBefore && registeredBefore

private def rule6DescribesWaqf (existedOnOrBefore : Bool) : Bool :=
  existedOnOrBefore

theorem the_legacy_filing_rule_describes_some_unregistered_waqfs :
    rule6DescribesWaqf true = true ∧ section3BDescribesWaqf true false = false := by
  exact ⟨rfl, rfl⟩

private inductive Officer where
  | jointSecretary
  | surveyCommissioner
  | collector
  deriving DecidableEq

private def namedGrievanceDecider : Option Officer := none
private def decisionImplementationRefersTo : Option Officer := some .jointSecretary

theorem the_grievance_decision_citation_has_no_named_decider :
    namedGrievanceDecider = none ∧ decisionImplementationRefersTo = some .jointSecretary := by
  exact ⟨rfl, rfl⟩

private inductive FormField where
  | area
  | propertyPhotograph
  | successionToMutawalli
  | waqfDeed
  deriving BEq

private def rule10PropertyFields : List FormField := [.area, .propertyPhotograph]
private def form4PropertyFields : List FormField := [.area]
private def rule11RegisterFields : List FormField := [.waqfDeed, .successionToMutawalli]
private def form5RegisterFields : List FormField := [.waqfDeed]

theorem form_four_omits_the_required_property_photograph :
    rule10PropertyFields.contains .propertyPhotograph = true ∧
    form4PropertyFields.contains .propertyPhotograph = false := by
  exact ⟨rfl, rfl⟩

theorem form_five_omits_the_express_succession_field :
    rule11RegisterFields.contains .successionToMutawalli = true ∧
    form5RegisterFields.contains .successionToMutawalli = false := by
  exact ⟨rfl, rfl⟩

private def annualAccountsOctoberDay : Nat := 1
private def accountsAllowedByAct (day : Nat) : Prop := day < annualAccountsOctoberDay
private def accountsAllowedByRule (day : Nat) : Prop := day ≤ annualAccountsOctoberDay

theorem the_accounts_rule_accepts_the_day_the_act_excludes :
    accountsAllowedByRule 1 ∧ ¬ accountsAllowedByAct 1 := by
  unfold accountsAllowedByRule accountsAllowedByAct annualAccountsOctoberDay
  decide

private def section47AnnualAudit (netIncome : Nat) (selectedForAudit : Bool) : Bool :=
  decide (100000 < netIncome) || selectedForAudit

private def newWaqfRuleRequestsAuditedStatement : Bool := true

theorem a_new_low_income_waqf_can_be_outside_the_statutory_audit_sample :
    newWaqfRuleRequestsAuditedStatement = true ∧ section47AnnualAudit 50000 false = false := by
  exact ⟨rfl, rfl⟩

private def boardAuditOrderSubsection : Nat := 1
private def tribunalAuditReviewSubsection : Nat := 2
private def auditNoticeCrossReference : Nat := 2

theorem the_audit_notice_cites_review_instead_of_the_board_order :
    auditNoticeCrossReference = tribunalAuditReviewSubsection ∧
    auditNoticeCrossReference ≠ boardAuditOrderSubsection := by
  decide

private structure AccountsPenalty where
  appliesToMissingAccounts : Bool
  maximumFine : Nat
  maximumImprisonmentMonths : Nat
  expressReasonableCause : Bool

private def section61OrdinaryPenalty : AccountsPenalty :=
  ⟨true, 50000, 0, true⟩
private def section61SpecificPenalty : AccountsPenalty :=
  ⟨true, 100000, 6, false⟩

theorem a_section46_omission_matches_two_penalty_clauses :
    section61OrdinaryPenalty.appliesToMissingAccounts = true ∧
    section61SpecificPenalty.appliesToMissingAccounts = true ∧
    section61OrdinaryPenalty.maximumFine < section61SpecificPenalty.maximumFine ∧
    section61OrdinaryPenalty.maximumImprisonmentMonths <
      section61SpecificPenalty.maximumImprisonmentMonths ∧
    section61OrdinaryPenalty.expressReasonableCause ≠ section61SpecificPenalty.expressReasonableCause := by
  decide

private def omittedSurveySubsections : List Nat := [2, 3, 6]
private def copiedSecondSurveyProvisoFormerParent : Nat := 6
private def copiedSecondSurveyProvisoReportCitation : Nat := 3

theorem the_printed_second_survey_proviso_points_to_an_omitted_report :
    omittedSurveySubsections.contains copiedSecondSurveyProvisoFormerParent = true ∧
    omittedSurveySubsections.contains copiedSecondSurveyProvisoReportCitation = true := by
  exact ⟨rfl, rfl⟩

private def committeeAppealDaysInGazette : Nat := 90
private def committeeAppealDaysInRetainedProviso : Nat := 60

theorem the_retained_committee_proviso_changes_a_day75_appeal :
    committeeAppealDaysInRetainedProviso < 75 ∧ 75 ≤ committeeAppealDaysInGazette := by
  decide

private inductive HighCourtRoute where
  | appeal
  | statutoryRevision
  deriving BEq

private def gazettedHighCourtRoutes : List HighCourtRoute := [.appeal]
private def printedHighCourtRoutes : List HighCourtRoute := [.appeal, .statutoryRevision]

theorem the_consolidation_displays_the_displaced_statutory_revision_route :
    gazettedHighCourtRoutes.contains .statutoryRevision = false ∧
    printedHighCourtRoutes.contains .statutoryRevision = true := by
  exact ⟨rfl, rfl⟩

private def omittedBoardElectionSubsection : Nat := 8
private def maharashtraChairElectionCitation : Nat := 8
private def uttarakhandChairElectionCitation : Nat := 8

theorem the_state_chair_rules_cite_the_omitted_election_subsection :
    maharashtraChairElectionCitation = omittedBoardElectionSubsection ∧
    uttarakhandChairElectionCitation = omittedBoardElectionSubsection := by
  exact ⟨rfl, rfl⟩

private def stateSurveyOfficer : Officer := .surveyCommissioner
private def transferredSurveyOfficer : Officer := .collector
private def stateSurveyReportSubsection : Nat := 3
private def transferredSurveyReportSubsection : Nat := 1

theorem the_state_survey_reports_name_the_former_address_and_officer :
    stateSurveyOfficer ≠ transferredSurveyOfficer ∧
    stateSurveyReportSubsection ≠ transferredSurveyReportSubsection ∧
    omittedSurveySubsections.contains stateSurveyReportSubsection = true := by
  decide

private def omittedDeterminationSection : Nat := 40
private def maharashtraEnquiryCitation : Nat := 40
private def maharashtraAppealCitation : Nat := 40
private def uttarakhandAppealCitation : Nat := 40

theorem the_state_enquiry_and_appeal_rules_require_omitted_section40 :
    maharashtraEnquiryCitation = omittedDeterminationSection ∧
    maharashtraAppealCitation = omittedDeterminationSection ∧
    uttarakhandAppealCitation = omittedDeterminationSection := by
  exact ⟨rfl, rfl, rfl⟩

private def printedStateContributionPercent : Nat := 7
private def amendedContributionPercent : Nat := 5
private def centralContributionRupeeCap : Nat := 10000000

theorem the_printed_state_rates_exceed_the_amended_statutory_ceiling :
    min (100000 * amendedContributionPercent / 100) centralContributionRupeeCap = 5000 ∧
    100000 * printedStateContributionPercent / 100 = 7000 ∧ 5000 < 7000 := by
  decide

private def amendedChairRankAndAge (hasServedAsDistrictJudge : Bool) (age : Nat) : Bool :=
  hasServedAsDistrictJudge && decide (age < 65)

private def stateChairServingCondition (servingJudicialOfficer : Bool) : Bool :=
  servingJudicialOfficer

theorem a_former_district_judge_meets_the_new_rank_condition :
    amendedChairRankAndAge true 62 = true ∧ stateChairServingCondition false = false := by
  exact ⟨rfl, rfl⟩

private inductive AuditConduct where
  | failedToProduceRecords
  | concealedWaqfThroughNonRegistration
  | submittedKnowinglyFalseInformation
  deriving BEq

private def offencesListedInSection61Two : List AuditConduct :=
  [.concealedWaqfThroughNonRegistration, .submittedKnowinglyFalseInformation]
private def auditNoticeRulesYear : Nat := 2021
private def publishedMaharashtraRulesYear : Nat := 2022

theorem the_audit_notice_cites_a_different_offence_and_rule_year :
    offencesListedInSection61Two.contains .failedToProduceRecords = false ∧
    auditNoticeRulesYear ≠ publishedMaharashtraRulesYear := by
  decide

private def stateCommitteeRemovalRuleCitation : Nat × Nat := (62, 6)
private def stateCommitteeRemovalFormCitation : Nat × Nat := (67, 6)
private def section62Subsections : List Nat := []

theorem the_uttarakhand_removal_rule_points_to_a_nonexistent_subsection :
    stateCommitteeRemovalRuleCitation ≠ stateCommitteeRemovalFormCitation ∧
    stateCommitteeRemovalRuleCitation.1 = 62 ∧
    section62Subsections.contains stateCommitteeRemovalRuleCitation.2 = false := by
  decide

private def maharashtraNoConfidenceCitation : String := "20A"
private def omittedNoConfidenceSection : String := "20A"

theorem the_no_confidence_rule_points_to_omitted_section20A :
    maharashtraNoConfidenceCitation = omittedNoConfidenceSection := by
  rfl

private def deputySecretaryRankLevel : Nat := 25
private def jointSecretaryRankLevel : Nat := 27
private def stateChiefExecutiveMinimumLevel : Nat := deputySecretaryRankLevel
private def amendedChiefExecutiveMinimumLevel : Nat := jointSecretaryRankLevel

theorem the_state_ceo_minimum_rank_is_below_the_amended_act :
    stateChiefExecutiveMinimumLevel ≤ deputySecretaryRankLevel ∧
    deputySecretaryRankLevel < amendedChiefExecutiveMinimumLevel := by
  decide

end Legal.IndiaWaqfImplementation
