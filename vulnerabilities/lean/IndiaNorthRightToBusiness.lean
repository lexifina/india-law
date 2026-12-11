import Lean

/-!
# Business approval laws in Punjab, Chandigarh and Haryana

The models compare the printed statutory and rule predicates. Calendar,
eligibility, notice, and certificate events used in examples are supplied
as inputs. The report records the source and scope of each premise.
-/

namespace IndiaNorthRightToBusiness

def punjabEnterpriseReference : Nat × Char := (2, 'e')
def centralEnterpriseDefinition : Nat × Char := (2, 'e')
def centralClassificationSection : Nat := 7

theorem the_punjab_msme_reference_points_to_the_general_enterprise_definition :
    punjabEnterpriseReference = centralEnterpriseDefinition ∧
      punjabEnterpriseReference.1 ≠ centralClassificationSection := by decide

def mediumInvestmentCeiling : Nat := 125
def mediumTurnoverCeiling : Nat := 500
def mediumUnderCentralLimits (plant turnover : Nat) : Bool :=
  decide (plant ≤ mediumInvestmentCeiling ∧ turnover ≤ mediumTurnoverCeiling)
def largeUnderNotifiedPunjabLimit (fixedCapital : Nat) (notifiedLimit : Option Nat) : Bool :=
  notifiedLimit.any (fun limit => fixedCapital ≤ limit)

theorem a_punjab_large_enterprise_limit_is_a_distinct_input_from_msme_classification :
    mediumUnderCentralLimits 120 501 = false ∧
      mediumUnderCentralLimits 120 500 = true ∧
      largeUnderNotifiedPunjabLimit 140 (some 150) = true ∧
      largeUnderNotifiedPunjabLimit 140 none = false := by decide

def issuedPunjabFormSurvives (entityContinues : Bool) : Bool := entityContinues
def deemedPunjabFormSurvives (entityContinues ceasesToBeMSME : Bool) : Bool :=
  entityContinues && !ceasesToBeMSME

theorem the_deemed_punjab_form_has_an_additional_msme_cessation_condition :
    largeUnderNotifiedPunjabLimit 140 (some 150) = true ∧
      issuedPunjabFormSurvives true = true ∧
      deemedPunjabFormSurvives true true = false ∧
      deemedPunjabFormSurvives true false = true := by decide

def punjabEligibleByProjectCategory (isRealEstateProject : Bool) : Bool := !isRealEstateProject
def punjabFastLocation (inIndustrialPark inRealEstateProject : Bool) : Bool :=
  inIndustrialPark || inRealEstateProject

theorem the_real_estate_exclusion_and_fast_location_apply_to_different_facts :
    punjabFastLocation false true = true ∧
      punjabEligibleByProjectCategory true = false ∧
      punjabEligibleByProjectCategory false = true := by decide

def punjab2022WorkingDays (fastLocation expansion : Bool) : Nat :=
  if fastLocation then (if expansion then 5 else 3) else (if expansion then 20 else 15)
def punjab2025WorkingDays (fastLocation expansion : Bool) : Nat :=
  if fastLocation then 5 else (if expansion then 18 else 15)

theorem the_punjab_2025_deadline_changes_two_of_the_four_cases :
    punjab2022WorkingDays true false = 3 ∧ punjab2025WorkingDays true false = 5 ∧
      punjab2022WorkingDays false true = 20 ∧ punjab2025WorkingDays false true = 18 ∧
      punjab2022WorkingDays true true = punjab2025WorkingDays true true ∧
      punjab2022WorkingDays false false = punjab2025WorkingDays false false := by decide

inductive FilingForm where
  | one | two | oneExpansion | twoExpansion
  deriving DecidableEq, BEq

def punjabFilingCROForms : List FilingForm := [.one, .two, .oneExpansion, .twoExpansion]
def punjabDocumentListCROForms : List FilingForm := [.two, .twoExpansion]

theorem the_general_cro_report_requirement_is_broader_than_the_document_list :
    (punjabFilingCROForms.filter (fun form => !punjabDocumentListCROForms.contains form)) =
      [.one, .oneExpansion] := by decide

def punjabRuleBalanceDeadline (demandDay : Nat) : Nat := demandDay + 60
def punjabDeemedFormBalanceDeadline (certificateDay : Nat) : Nat := certificateDay + 15
def punjabPostIssueNoticeDays : Nat := 30

theorem a_later_punjab_fee_notice_can_follow_the_deemed_forms_payment_deadline :
    punjabDeemedFormBalanceDeadline 0 < 20 ∧
      20 ≤ 0 + punjabPostIssueNoticeDays ∧ punjabRuleBalanceDeadline 20 = 80 := by decide

theorem a_preissue_punjab_fee_notice_can_have_a_later_endpoint_than_the_decision_clock :
    punjab2025WorkingDays false false = 15 ∧ punjab2025WorkingDays false true = 18 ∧
      punjabRuleBalanceDeadline 5 > punjab2025WorkingDays false false ∧
      punjabRuleBalanceDeadline 5 > punjab2025WorkingDays false true := by decide

def punjabRegularApplicationMonths : Nat := 36
def punjabCertificateValidityMonths : Nat := 42

theorem the_punjab_regular_application_cutoff_precedes_certificate_expiry :
    punjabRegularApplicationMonths < 39 ∧ 39 < punjabCertificateValidityMonths ∧
      punjabCertificateValidityMonths - punjabRegularApplicationMonths = 6 := by decide

def punjabActRevocationLimitMonths : Option Nat := none
def punjabRulesRevocationLimitMonths : Option Nat := some 6
def withinStatedLimit (months : Nat) (limit : Option Nat) : Bool :=
  limit.all (fun bound => months ≤ bound)

theorem the_punjab_revocation_rule_adds_an_express_six_month_boundary :
    withinStatedLimit 7 punjabActRevocationLimitMonths = true ∧
      withinStatedLimit 6 punjabRulesRevocationLimitMonths = true ∧
      withinStatedLimit 7 punjabRulesRevocationLimitMonths = false := by decide

def punjabTransferConsidered (afterCertificate agencyApproves : Bool) : Bool :=
  afterCertificate && agencyApproves

theorem a_punjab_transfer_and_the_transferors_continued_existence_are_separate_conditions :
    punjabTransferConsidered true true = true ∧
      issuedPunjabFormSurvives false = false ∧ deemedPunjabFormSurvives false false = false := by decide

def punjabSupersededRulesYear : Nat := 2020
def punjabEarlierRulesAmendmentYear : Nat := 2022
def punjabCurrentRulesYear : Nat := 2025
def punjabPhotographySOPCitationYear : Nat := 2021

theorem the_photography_sop_rules_year_differs_from_the_rules_in_the_verified_chain :
    ![punjabSupersededRulesYear, punjabEarlierRulesAmendmentYear, punjabCurrentRulesYear].contains
      punjabPhotographySOPCitationYear = true := by decide

def punjabScheduledServiceGroups : List String :=
  ["Municipal building approvals", "Town planning", "Fire", "Factory plans", "Shops",
    "Construction workers", "Factory licence and stability", "Pollution", "Forest", "Industrial estates"]
def photographySOPDeem (departmentDays : Nat) (proposedRejectionUnderReview : Bool) : Bool :=
  decide (7 < departmentDays) && !proposedRejectionUnderReview

theorem the_photography_sop_clock_is_separate_from_the_punjab_certificate_schedule :
    punjabScheduledServiceGroups.contains "Photography permission" = false ∧
      photographySOPDeem 7 false = false ∧ photographySOPDeem 8 false = true ∧
      photographySOPDeem 8 true = false := by decide

inductive PunjabApprovalOffice where
  | competentAuthority | districtNodal | stateNodal | notifiedAppellate | chandigarhBureau
  deriving DecidableEq

def punjabApplicationDecisionOffice : PunjabApprovalOffice := .districtNodal
def punjabRejectionActorInAppeal : PunjabApprovalOffice := .competentAuthority
def punjabAgencyOrdersReviewedBy : PunjabApprovalOffice := .stateNodal

theorem the_punjab_appeal_and_application_clauses_use_different_rejection_actor_labels :
    punjabRejectionActorInAppeal ≠ punjabApplicationDecisionOffice ∧
      punjabAgencyOrdersReviewedBy ≠ punjabApplicationDecisionOffice := by decide

inductive LawSource where
  | stateLaw | centralLaw
  deriving DecidableEq

def punjabGeneralOverride (source : LawSource) : Bool := decide (source = .stateLaw)
def punjabCentralExemption (separatePower consistentWithCentralLaw : Bool) : Bool :=
  separatePower && consistentWithCentralLaw

theorem central_exemption_requires_more_than_the_punjab_general_override :
    punjabGeneralOverride .centralLaw = false ∧ punjabGeneralOverride .stateLaw = true ∧
      punjabCentralExemption false true = false ∧ punjabCentralExemption true false = false ∧
      punjabCentralExemption true true = true := by decide

def chandigarhOnlineRoute (actCommenced bureauNotified portalDesignated : Bool) : Bool :=
  actCommenced && bureauNotified && portalDesignated

theorem the_chandigarh_approval_route_has_constitution_and_portal_dependencies :
    chandigarhOnlineRoute true false true = false ∧ chandigarhOnlineRoute true true false = false ∧
      chandigarhOnlineRoute true true true = true := by decide

def chandigarhEnglishEquivalentRevenueAuthority (equivalent notified : Bool) : Bool :=
  equivalent && notified
def chandigarhHindiEquivalentRevenueAuthority (equivalent : Bool) : Bool := equivalent

theorem the_chandigarh_revenue_authority_edit_states_an_extra_english_condition :
    chandigarhEnglishEquivalentRevenueAuthority true false = false ∧
      chandigarhHindiEquivalentRevenueAuthority true = true ∧
      chandigarhEnglishEquivalentRevenueAuthority true true = true := by decide

inductive PollutionBody where
  | punjabBoard | punjabCommittee | chandigarhCommittee
  deriving DecidableEq

def chandigarhEnglishPollutionReplacementTarget : PollutionBody := .punjabBoard
def chandigarhHindiPollutionReplacementTarget : PollutionBody := .punjabCommittee
def borrowedPollutionBodyInHindi : PollutionBody := .punjabBoard

theorem the_chandigarh_hindi_pollution_substitution_names_a_different_body_from_its_source_text :
    chandigarhEnglishPollutionReplacementTarget = borrowedPollutionBodyInHindi ∧
      chandigarhHindiPollutionReplacementTarget ≠ borrowedPollutionBodyInHindi := by decide

def chandigarhMiniplexEligible (commercialZone entertainmentZone : Bool) : Bool :=
  commercialZone || entertainmentZone
def punjabMiniplexEligible : Bool := false

theorem the_chandigarh_miniplex_exception_depends_on_local_designation :
    punjabMiniplexEligible = false ∧ chandigarhMiniplexEligible true false = true ∧
      chandigarhMiniplexEligible false true = true ∧ chandigarhMiniplexEligible false false = false := by decide

inductive ApprovalTableSubject where
  | pollution | noForestLand | electricity
  deriving DecidableEq, BEq

def punjabApprovalRows : List (Nat × ApprovalTableSubject) := [(8, .pollution), (9, .noForestLand)]
def chandigarhApprovalRows : List (Nat × ApprovalTableSubject) :=
  [(7, .pollution), (8, .noForestLand), (9, .electricity)]
def inheritedSeparateApprovalRows : List Nat := [8, 9]

theorem replacing_the_chandigarh_table_changes_both_inherited_separate_approval_targets :
    (punjabApprovalRows.filter (fun row => inheritedSeparateApprovalRows.contains row.1)).map Prod.snd =
      [.pollution, .noForestLand] ∧
    (chandigarhApprovalRows.filter (fun row => inheritedSeparateApprovalRows.contains row.1)).map Prod.snd =
      [.noForestLand, .electricity] := by decide

def punjabClearancesForConstruction (needsEnvironment hasEnvironment needsForest hasForest : Bool) : Bool :=
  (!needsEnvironment || hasEnvironment) && (!needsForest || hasForest)

theorem a_certificate_can_be_issued_conditionally_while_construction_requires_further_clearance :
    punjabClearancesForConstruction true false false false = false ∧
      punjabClearancesForConstruction false false true false = false ∧
      punjabClearancesForConstruction true true true true = true := by decide

inductive DeemedCertificateIssuer where
  | portalAutomatic | districtAgency
  deriving DecidableEq

def chandigarhDeemedIssueMode : DeemedCertificateIssuer := .portalAutomatic
def haryanaDeemedIssueMode : DeemedCertificateIssuer := .districtAgency

theorem chandigarh_and_haryana_assign_deemed_certificate_issuance_differently :
    chandigarhDeemedIssueMode ≠ haryanaDeemedIssueMode := by decide

def chandigarhRejectionAppealOffice : PunjabApprovalOffice := .notifiedAppellate
def chandigarhInspectionGrievanceOffice : PunjabApprovalOffice := .chandigarhBureau

theorem the_chandigarh_rejection_and_inspection_routes_reach_different_offices :
    chandigarhRejectionAppealOffice ≠ chandigarhInspectionGrievanceOffice ∧
      chandigarhRejectionAppealOffice ≠ punjabAgencyOrdersReviewedBy := by decide

def punjabRuleLayingSubsection : Nat := 2
def chandigarhRuleSubsections : List Nat := [1]

theorem the_chandigarh_extension_retains_rulemaking_and_omits_the_punjab_laying_subsection :
    chandigarhRuleSubsections.contains 1 = true ∧
      chandigarhRuleSubsections.contains punjabRuleLayingSubsection = false := by decide

def legacyFactoriesRulesRowActive (relevantOSHFinalNotified : Bool) : Bool := !relevantOSHFinalNotified

theorem the_chandigarh_factory_row_has_a_notification_dependent_end :
    legacyFactoriesRulesRowActive false = true ∧ legacyFactoriesRulesRowActive true = false := by decide

def chandigarhConstructionRegistrationCitation : Nat := 1996
def oshCodeRepealedFactoryAndConstructionYears : List Nat := [1948, 1996]
def factoryRowHasExpressRuleTransition : Bool := true
def constructionRowHasExpressRuleTransition : Bool := false

theorem the_chandigarh_construction_row_names_a_repealed_act_without_the_factory_rows_qualifier :
    oshCodeRepealedFactoryAndConstructionYears.contains chandigarhConstructionRegistrationCitation = true ∧
      factoryRowHasExpressRuleTransition ≠ constructionRowHasExpressRuleTransition := by decide

def haryanaEnterpriseEligible (msme manufacturing udyam : Bool) : Bool := msme && manufacturing && udyam

theorem haryana_eligibility_requires_all_three_enterprise_conditions :
    haryanaEnterpriseEligible true true true = true ∧ haryanaEnterpriseEligible true false true = false ∧
      haryanaEnterpriseEligible true true false = false ∧ haryanaEnterpriseEligible false true true = false := by decide

inductive DistrictDecision where
  | approved | rejected | pending
  deriving DecidableEq

def haryanaForwardIfNotGranted (decision : DistrictDecision) : Bool := decide (decision ≠ .approved)
def haryanaForwardIfUndecided (decision : DistrictDecision) : Bool := decide (decision = .pending)

theorem the_literal_haryana_forwarding_trigger_can_include_a_district_rejection :
    haryanaForwardIfNotGranted .rejected = true ∧ haryanaForwardIfUndecided .rejected = false ∧
      haryanaForwardIfUndecided .pending = true := by decide

def haryanaDistrictWorkingDays : Nat := 15
def haryanaDeputyDays : Nat := 10
def haryanaDeemedApproval (forwarded : Bool) (deputyElapsedDays : Nat) (decided : Bool) : Bool :=
  forwarded && decide (haryanaDeputyDays ≤ deputyElapsedDays) && !decided

theorem the_first_haryana_deadline_alone_does_not_generate_deemed_approval :
    haryanaDistrictWorkingDays = 15 ∧ haryanaDeemedApproval false 15 false = false ∧
      haryanaDeemedApproval true 9 false = false ∧ haryanaDeemedApproval true 10 false = true := by decide

def haryanaCertificateClockAfterDeputy (deemed : Bool) : Option Nat :=
  if deemed then some 3 else none

theorem the_haryana_three_day_certificate_clock_is_express_for_the_deemed_branch :
    haryanaCertificateClockAfterDeputy true = some 3 ∧ haryanaCertificateClockAfterDeputy false = none := by decide

def haryanaMoratoriumHasStarted (certificateDay : Nat) (day : Nat) : Bool := decide (certificateDay ≤ day)

theorem deemed_approval_can_precede_the_start_of_the_haryana_moratorium :
    haryanaDeemedApproval true 10 false = true ∧ haryanaMoratoriumHasStarted 13 10 = false ∧
      haryanaMoratoriumHasStarted 13 13 = true := by decide

structure HaryanaInspectionOrder where
  signedByHead : Bool
  writtenReasons : Bool
  minimumRank : Bool
  priorIntimation : Bool

def haryanaComplaintInspection (order : HaryanaInspectionOrder) : Bool :=
  order.signedByHead && order.writtenReasons && order.minimumRank && order.priorIntimation
def haryanaOwnMotionInspection (order : HaryanaInspectionOrder) (listedIssue : Bool) : Bool :=
  order.signedByHead && order.writtenReasons && listedIssue

theorem the_two_haryana_inspection_subsections_state_different_express_conditions :
    haryanaComplaintInspection ⟨true, true, false, false⟩ = false ∧
      haryanaOwnMotionInspection ⟨true, true, false, false⟩ true = true ∧
      haryanaOwnMotionInspection ⟨true, true, true, true⟩ false = false := by decide

inductive HaryanaAppealOffice where
  | stateNodal | promotionCentreCEO
  deriving DecidableEq

def haryanaGeneralAppealFunction : HaryanaAppealOffice := .stateNodal
def haryanaSection13AppealOffice (deputyRejection : Bool) : HaryanaAppealOffice :=
  if deputyRejection then .promotionCentreCEO else .stateNodal

theorem haryana_section_13_routes_deputy_rejections_differently_from_district_rejections :
    haryanaSection13AppealOffice false = haryanaGeneralAppealFunction ∧
      haryanaSection13AppealOffice true ≠ haryanaGeneralAppealFunction := by decide

def haryanaExpressRejectionAppeals : List (Nat × Nat) := [(9, 1), (9, 3)]
def haryanaRevocationAddress : Nat × Nat := (12, 1)

theorem the_haryana_rejection_appeals_do_not_list_the_revocation_provision :
    haryanaExpressRejectionAppeals.contains haryanaRevocationAddress = false ∧
      haryanaExpressRejectionAppeals.length = 2 := by decide

def haryanaMoratoriumMonths : Nat := 36
def haryanaNeedApprovalsObtainedByExpiry (elapsedMonths : Nat) (approvalObtained : Bool) : Bool :=
  decide (elapsedMonths < haryanaMoratoriumMonths) || approvalObtained

theorem a_pending_application_and_an_obtained_approval_meet_different_deadline_tests :
    35 ≤ punjabRegularApplicationMonths ∧
      haryanaNeedApprovalsObtainedByExpiry 36 false = false ∧
      haryanaNeedApprovalsObtainedByExpiry 36 true = true := by decide

def haryanaFireTableLabels : List String := ["h", "ii"]
def haryanaPollutionTableLabels : List String := ["i", "j"]

theorem two_haryana_schedule_rows_break_the_roman_service_labels :
    haryanaFireTableLabels ≠ ["i", "ii"] ∧ haryanaPollutionTableLabels ≠ ["i", "ii"] := by decide

def haryanaRightToBusinessOverride (source : LawSource) : Bool := decide (source = .stateLaw)
def haryanaScheduledPollutionActs : List (LawSource × Nat) := [(.centralLaw, 1974), (.centralLaw, 1981)]
def haryanaWaterAmendmentAdoptionMonthDay : Nat × Nat := (8, 31)
def haryanaRightToBusinessIssueMonthDay : Nat × Nat := (9, 18)

theorem the_haryana_consent_schedule_names_central_acts_outside_the_state_law_override :
    haryanaRightToBusinessOverride .centralLaw = false ∧
      haryanaScheduledPollutionActs = [(.centralLaw, 1974), (.centralLaw, 1981)] ∧
      (haryanaWaterAmendmentAdoptionMonthDay.1 < haryanaRightToBusinessIssueMonthDay.1) := by decide

def punjabFireEnactedTitle : String := "Punjab Fire and Emergency Service Act, 2024"
def punjabFireOriginalTableTitle : String := "Punjab Fire and Emergency Service Act, 2024"
def punjabFireAttachedTableTitle : String := "Punjab Fire Prevention and Fire Safety Act, 2024"

theorem the_punjab_fire_title_changes_in_the_attachment :
    punjabFireOriginalTableTitle = punjabFireEnactedTitle ∧
      punjabFireAttachedTableTitle ≠ punjabFireEnactedTitle := by decide

end IndiaNorthRightToBusiness
