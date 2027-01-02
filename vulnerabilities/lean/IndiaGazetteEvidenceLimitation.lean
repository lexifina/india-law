/-!
The audit takes the published words and the stated dates as premises.
The examples test the indicated consequence of those premises.
-/

namespace IndiaGazetteEvidenceLimitation

structure ActNumber where
  number : Nat
  year : Nat
  deriving DecidableEq

inductive ReferenceKind where
  | rule | subrule | noticeAuthorisation | discretionToRefrain
  deriving DecidableEq

def setAsideLimitationAct : ActNumber := ⟨9, 1908⟩
def excludedServiceTimeLimitationAct : ActNumber := ⟨36, 1963⟩

theorem adjacent_maritime_rules_name_different_limitation_acts :
    setAsideLimitationAct = ⟨9, 1908⟩ ∧ excludedServiceTimeLimitationAct = ⟨36, 1963⟩ ∧
      setAsideLimitationAct ≠ excludedServiceTimeLimitationAct := by decide

def maritime32TimeoutLabelKind : ReferenceKind := .discretionToRefrain
def maritime32IssuedNoticeKind : ReferenceKind := .noticeAuthorisation
def maritime32TimeoutClauses : List Char := ['a', 'b']
def maritime32IssuedNoticeSubrules : List Nat := [1, 2]

theorem the_maritime_timeout_uses_labels_from_the_discretion_to_refrain :
    maritime32TimeoutClauses = ['a', 'b'] ∧ maritime32IssuedNoticeSubrules = [1, 2] ∧
      maritime32TimeoutLabelKind = .discretionToRefrain ∧
      maritime32TimeoutLabelKind ≠ maritime32IssuedNoticeKind := by decide

def maritime35PrintedLevel : ReferenceKind := .subrule
def levelOfMaritime32And33 : ReferenceKind := .rule

theorem the_two_maritime_certificate_targets_are_rules_in_the_published_numbering :
    maritime35PrintedLevel = .subrule ∧ levelOfMaritime32And33 = .rule ∧
      maritime35PrintedLevel ≠ levelOfMaritime32And33 := by decide

def servingSeafarerTime (agreementDay finalDischargeDay day : Nat) : Bool :=
  decide (agreementDay ≤ day ∧ day ≤ finalDischargeDay + 30)

theorem the_parent_shipping_act_extends_serving_status_thirty_days_after_final_discharge :
    servingSeafarerTime 10 50 9 = false ∧ servingSeafarerTime 10 50 10 = true ∧
      servingSeafarerTime 10 50 80 = true ∧ servingSeafarerTime 10 50 81 = false := by decide

def maritimeFilingStatementRequired (coveredFiling believesAdversePartyServing : Bool) : Bool :=
  coveredFiling && believesAdversePartyServing

theorem the_seafarer_statement_in_a_filing_depends_on_the_specified_belief :
    maritimeFilingStatementRequired true true = true ∧
      maritimeFilingStatementRequired true false = false ∧
      maritimeFilingStatementRequired false true = false := by decide

inductive SuspensionRoute where
  | required | discretionary | noRoute
  deriving DecidableEq

def maritimeNoticeRoute
    (partyTrigger exceptionApplies materialNonpartyTrigger : Bool) : SuspensionRoute :=
  if partyTrigger then
    if exceptionApplies then .discretionary else .required
  else
    if materialNonpartyTrigger then .discretionary else .noRoute

theorem the_maritime_notice_rule_separates_party_duty_and_nonparty_discretion :
    maritimeNoticeRoute true false false = .required ∧
      maritimeNoticeRoute true true false = .discretionary ∧
      maritimeNoticeRoute false false true = .discretionary ∧
      maritimeNoticeRoute false false false = .noRoute := by decide

def maritimeResponseMonths : Nat := 2
def maritimeMayContinueAfterResponse
    (negativeCertificate receivedNoServingCertificate elapsedFullPeriod : Bool) : Bool :=
  negativeCertificate || (receivedNoServingCertificate && elapsedFullPeriod)

theorem the_maritime_response_rule_has_a_negative_certificate_or_full_timeout_branch :
    maritimeResponseMonths = 2 ∧
      maritimeMayContinueAfterResponse true false false = true ∧
      maritimeMayContinueAfterResponse false true false = false ∧
      maritimeMayContinueAfterResponse false true true = true := by decide

def maritimeSetAsideBaseDays : Nat := 60
def maritimeSetAsideStart (noticeDulyServed : Bool) (firstCessation knowledgeDay : Nat) : Nat :=
  if noticeDulyServed then firstCessation else max firstCessation knowledgeDay

theorem the_maritime_set_aside_period_uses_knowledge_in_the_later_of_test_when_service_failed :
    maritimeSetAsideBaseDays = 60 ∧ maritimeSetAsideStart true 100 130 = 100 ∧
      maritimeSetAsideStart false 100 130 = 130 ∧ maritimeSetAsideStart false 100 70 = 100 :=
  by decide

def maritimeSetAsideConditions (opportunityToBeHeard interestsOfJustice : Bool) : Bool :=
  opportunityToBeHeard && interestsOfJustice

def maritimeDamagesCondition (failedRule31Statement : Bool) : Bool :=
  failedRule31Statement

theorem the_maritime_set_aside_requirements_and_damages_trigger_are_separate :
    maritimeSetAsideConditions false true = false ∧
      maritimeSetAsideConditions true true = true ∧
      maritimeDamagesCondition false = false ∧ maritimeDamagesCondition true = true := by decide

def maritimeMaySetAsideAsToOtherParties (cannotSetAsideAgainstSeafarerOnly : Bool) : Bool :=
  cannotSetAsideAgainstSeafarerOnly
def maritimeMustRelist (decreeOrOrderSetAside : Bool) : Bool := decreeOrOrderSetAside

theorem setting_aside_beyond_the_seafarer_and_fixing_a_fresh_day_use_separate_conditions :
    maritimeMaySetAsideAsToOtherParties false = false ∧
      maritimeMaySetAsideAsToOtherParties true = true ∧ maritimeMustRelist true = true := by decide

def maritimeExcludedDuration
    (servingDays firstIntimationDelay : Nat) (diedWhileServing : Bool) : Nat :=
  servingDays + if diedWhileServing then firstIntimationDelay else 0

theorem the_maritime_exclusion_adds_the_first_intimation_interval_in_the_death_case :
    maritimeExcludedDuration 18 7 true = 25 ∧ maritimeExcludedDuration 18 7 false = 18 :=
  by decide

def maritimeExclusionAvailable (preemption notifiedAreaAndCircumstances : Bool) : Bool :=
  !preemption || notifiedAreaAndCircumstances

theorem the_maritime_preemption_exception_depends_on_a_covering_notification :
    maritimeExclusionAvailable false false = true ∧
      maritimeExclusionAvailable true false = false ∧ maritimeExclusionAvailable true true = true :=
  by decide

def maritimeCertificateConclusiveOn (statusAtRelevantTime : Bool) : Bool :=
  statusAtRelevantTime
def maritimeGrievanceYears : Nat := 3

theorem the_maritime_status_certificate_and_onshore_grievance_clock_address_distinct_questions :
    maritimeCertificateConclusiveOn true = true ∧
      maritimeCertificateConclusiveOn false = false ∧ maritimeGrievanceYears = 3 := by decide

def merchantShippingLitigationParent : Nat := 94
def merchantShippingRulePower : Nat := 113

theorem the_shipping_act_distinguishes_the_litigation_right_and_rule_making_provisions :
    merchantShippingLitigationParent = 94 ∧ merchantShippingRulePower = 113 ∧
      merchantShippingLitigationParent ≠ merchantShippingRulePower := by decide

def karnatakaDeemingBooksAct : ActNumber := ⟨13, 1891⟩
def enactedBankersBooksAct : ActNumber := ⟨18, 1891⟩

theorem the_karnataka_summons_proviso_names_a_different_number_for_the_1891_act :
    karnatakaDeemingBooksAct = ⟨13, 1891⟩ ∧ enactedBankersBooksAct = ⟨18, 1891⟩ ∧
      karnatakaDeemingBooksAct.number ≠ enactedBankersBooksAct.number := by decide

inductive ElectronicDefinition where
  | form | record
  deriving DecidableEq

def itDefinitionSubject : Char → Option ElectronicDefinition
  | 'r' => some .form
  | 't' => some .record
  | _ => none

def karnatakaPrintedITClause : Char := 'r'
def karnatakaStatedDefinitionSubject : ElectronicDefinition := .record
def karnatakaITRecognitionProvision : Nat := 4

theorem the_karnataka_electronic_record_explanation_points_to_electronic_form :
    itDefinitionSubject karnatakaPrintedITClause = some .form ∧
      itDefinitionSubject 't' = some karnatakaStatedDefinitionSubject ∧
      itDefinitionSubject karnatakaPrintedITClause ≠ some karnatakaStatedDefinitionSubject ∧
      karnatakaITRecognitionProvision = 4 := by decide

def karnatakaOlderEvidenceProvisionList : List Nat := [5, 6, 7]
def modernEvidenceCorrespondingProvisions : List Nat := [8, 9, 10]
def modernEvidenceOfficerSubstitutionProvision : Nat := 11

theorem the_karnataka_deeming_proviso_uses_older_evidence_addresses :
    karnatakaOlderEvidenceProvisionList = [5, 6, 7] ∧
      modernEvidenceCorrespondingProvisions = [8, 9, 10] ∧
      modernEvidenceOfficerSubstitutionProvision = 11 := by decide

def karnatakaDocumentSummons
    (specialCourtOrCompetentAuthority necessaryOrDesirable underAct : Bool) : Bool :=
  specialCourtOrCompetentAuthority && necessaryOrDesirable && underAct

theorem the_depositor_law_summons_has_actor_necessity_and_proceeding_gates :
    karnatakaDocumentSummons true true true = true ∧
      karnatakaDocumentSummons false true true = false ∧
      karnatakaDocumentSummons true false true = false ∧
      karnatakaDocumentSummons true true false = false := by decide

def karnatakaProtectedPrivilegeSections : List Nat := [129, 130]
def karnatakaPostalOrTelegraphException (postal telegraph : Bool) : Bool := postal || telegraph

theorem the_karnataka_production_power_retains_two_privileges_and_a_custody_exception :
    karnatakaProtectedPrivilegeSections = [129, 130] ∧
      karnatakaPostalOrTelegraphException true false = true ∧
      karnatakaPostalOrTelegraphException false true = true := by decide

def karnatakaEffectiveClaimPublication
    (qualifyingCirculation onlineClaimOption offlineClaimOption : Bool) : Bool :=
  qualifyingCirculation && onlineClaimOption && offlineClaimOption

theorem the_karnataka_claim_publication_definition_requires_both_submission_options :
    karnatakaEffectiveClaimPublication true true true = true ∧
      karnatakaEffectiveClaimPublication true true false = false ∧
      karnatakaEffectiveClaimPublication true false true = false := by decide

def karnatakaContingentClaimsAdmitted (unfundedExposure assessed : Bool) : Bool :=
  unfundedExposure && assessed
def karnatakaExpiredContingentClaimReduced (expired noLongerPayable : Bool) : Bool :=
  expired || noLongerPayable

theorem karnataka_contingent_claims_use_an_assessment_gate_and_a_later_reduction_trigger :
    karnatakaContingentClaimsAdmitted true false = false ∧ karnatakaContingentClaimsAdmitted true true = true ∧
      karnatakaExpiredContingentClaimReduced false true = true ∧
      karnatakaExpiredContingentClaimReduced true false = true := by decide

def karnatakaPeriodicClaimMaximumMonths : Nat := 1

theorem the_karnataka_periodic_payment_clause_keeps_the_one_month_cutoff :
    karnatakaPeriodicClaimMaximumMonths = 1 := by decide

def karnatakaFormerOfficerWithinTenure (firstDay lastDay eventDay : Nat) : Bool :=
  decide (firstDay ≤ eventDay ∧ eventDay ≤ lastDay)

theorem the_karnataka_former_officer_clause_limits_the_modeled_liability_to_tenure :
    karnatakaFormerOfficerWithinTenure 10 20 19 = true ∧
      karnatakaFormerOfficerWithinTenure 10 20 21 = false := by decide

def karnatakaPoliceReportOldSection : Nat := 173
def karnatakaPoliceReportReplacementSection : Nat := 193

theorem the_same_karnataka_amendment_explicitly_updated_the_police_report_address :
    karnatakaPoliceReportOldSection = 173 ∧ karnatakaPoliceReportReplacementSection = 193 ∧
      karnatakaPoliceReportOldSection ≠ karnatakaPoliceReportReplacementSection := by decide

def bankersBooksRepealCommencement : Nat := 20261001
def cirpConsolidationDate : Nat := 20261030
def cirp2APrintedEvidenceAct : ActNumber := ⟨18, 1891⟩

theorem the_october_cirp_consolidation_retains_the_older_act_after_its_repeal_date :
    bankersBooksRepealCommencement < cirpConsolidationDate ∧
      cirp2APrintedEvidenceAct = ⟨18, 1891⟩ := by decide

def cirp2ATypeOfDefaultEvidence
    (certifiedBankEntry adjudicatedNonPayment appealPeriodExpired : Bool) : Bool :=
  certifiedBankEntry || (adjudicatedNonPayment && appealPeriodExpired)

theorem regulation_2a_has_a_certified_record_route_and_a_separate_order_route :
    cirp2ATypeOfDefaultEvidence true false false = true ∧
      cirp2ATypeOfDefaultEvidence false true false = false ∧
      cirp2ATypeOfDefaultEvidence false true true = true := by decide

inductive BankRecordDefinitionLocator where
  | section2Clause3 | section2Subsection1ClauseB
  deriving DecidableEq

def printedBankRecordDefinition : BankRecordDefinitionLocator := .section2Clause3
def successorBankRecordDefinition : BankRecordDefinitionLocator := .section2Subsection1ClauseB

theorem the_bank_record_definition_has_a_different_locator_in_the_replacement_act :
    printedBankRecordDefinition ≠ successorBankRecordDefinition := by decide

def qualifyingInformationUtilityRecordSuffices
    (owedToFinancialInstitution recordedWithIU recordFurnished : Bool) : Bool :=
  owedToFinancialInstitution && recordedWithIU && recordFurnished

theorem the_code_sufficiency_rule_has_its_own_information_utility_predicates :
    qualifyingInformationUtilityRecordSuffices true true true = true ∧
      qualifyingInformationUtilityRecordSuffices false true true = false ∧
      qualifyingInformationUtilityRecordSuffices true false true = false := by decide

inductive CirpProceduralStage where
  | commencementApplication | proofOfClaim
  deriving DecidableEq

def cirp2AStage : CirpProceduralStage := .commencementApplication
def cirp8Stage : CirpProceduralStage := .proofOfClaim

theorem the_cirp_default_evidence_and_financial_claim_regulations_address_distinct_stages :
    cirp2AStage = .commencementApplication ∧ cirp8Stage = .proofOfClaim ∧ cirp2AStage ≠ cirp8Stage :=
  by decide

def cirpClassClaimUsesRegulation8A (creditorInClass : Bool) : Bool := creditorInClass
def cirpOrdinaryFinancialClaimUsesRegulation8 (creditorInClass : Bool) : Bool := !creditorInClass

theorem the_cirp_rules_separate_the_financial_creditor_class_claim_route :
    cirpClassClaimUsesRegulation8A true = true ∧
      cirpOrdinaryFinancialClaimUsesRegulation8 true = false ∧
      cirpOrdinaryFinancialClaimUsesRegulation8 false = true := by decide

def cirpInsertionOfRegulation2A : Nat := 20201113
def cirpRetainedEvidenceReferenceIn2026 : ActNumber := ⟨18, 1891⟩

theorem the_cirp_post_repeal_edition_retains_the_original_insertion_reference :
    cirpInsertionOfRegulation2A < bankersBooksRepealCommencement ∧
      cirpRetainedEvidenceReferenceIn2026 = enactedBankersBooksAct := by decide

def securitiesBillDepositoryClause : Nat := 63
def existingDepositoriesEvidenceSection : Nat := 15
def securitiesBillBooksLocator : ActNumber := ⟨18, 1891⟩

theorem the_securities_bill_repeats_the_earlier_depository_evidence_act_reference :
    securitiesBillDepositoryClause = 63 ∧ existingDepositoriesEvidenceSection = 15 ∧
      securitiesBillBooksLocator = enactedBankersBooksAct := by decide

def securitiesBillIntroductionDay : Nat := 20251218
def securitiesBillCommitteeReportMonth : Nat := 202607

theorem the_securities_bill_introduction_precedes_the_later_committee_report :
    securitiesBillIntroductionDay / 100 < securitiesBillCommitteeReportMonth := by decide

def merchantBill1958ResponseLocatorKind : ReferenceKind := .noticeAuthorisation

theorem the_1958_maritime_bill_used_notice_subsections_for_the_timeout :
    merchantBill1958ResponseLocatorKind = .noticeAuthorisation ∧
      merchantBill1958ResponseLocatorKind ≠ maritime32TimeoutLabelKind := by decide

def banking1953SchemeSanctionActYear : Nat := 1913
def bankingLaterSchemeSanctionActYear : Nat := 1956
def originalBankingSchemeCutoff : Nat := 1953

theorem the_1913_banking_scheme_locator_precedes_the_original_1953_cutoff :
    banking1953SchemeSanctionActYear ≤ originalBankingSchemeCutoff ∧
      originalBankingSchemeCutoff < bankingLaterSchemeSanctionActYear := by decide

def corpusRoadTransportAmendingActNumber : Nat := 28
def adjacentWakfActNumber : Nat := 29

theorem the_wakf_clause_is_in_the_next_act_in_the_same_gazette_file :
    corpusRoadTransportAmendingActNumber = 28 ∧ adjacentWakfActNumber = 29 ∧
      corpusRoadTransportAmendingActNumber ≠ adjacentWakfActNumber := by decide

def originalWakfLossWindow (lossOrAdversePossessionDay : Nat) : Bool :=
  decide (19470814 < lossOrAdversePossessionDay ∧ lossOrAdversePossessionDay < 19540507)

def originalWakfExtendedDeadline : Nat := 19670815

theorem the_original_wakf_extension_has_two_open_boundaries_and_a_stated_final_day :
    originalWakfLossWindow 19470814 = false ∧ originalWakfLossWindow 19470815 = true ∧
      originalWakfLossWindow 19540507 = false ∧ originalWakfExtendedDeadline = 19670815 := by decide

def laterActRepealsWakfExtensionWhole : Bool := true
def wakfExtensionWholeRepealYear : Nat := 2016

theorem the_later_repeal_schedule_lists_the_whole_1959_wakf_extension_act :
    laterActRepealsWakfExtensionWhole = true ∧ wakfExtensionWholeRepealYear > 1959 := by decide

def adaptationOmittedLimitationSection : Nat := 30
def adaptationRenamedCourtArticle : Nat := 162

theorem the_adaptation_order_distinguishes_an_omitted_section_and_a_schedule_article :
    adaptationOmittedLimitationSection = 30 ∧ adaptationRenamedCourtArticle = 162 := by decide

def previousHistoricalScheduleOrdinal : Nat := 3
def correctedHistoricalScheduleOrdinal : Nat := 2

theorem the_historical_correction_replaces_the_third_schedule_reference_with_the_second :
    previousHistoricalScheduleOrdinal = 3 ∧ correctedHistoricalScheduleOrdinal = 2 ∧
      previousHistoricalScheduleOrdinal ≠ correctedHistoricalScheduleOrdinal := by decide

def historicalEvacueeAmountPayable
    (coveredSumDueBeforeOrAfterVesting _recoveryTimeBarred : Bool) : Bool :=
  coveredSumDueBeforeOrAfterVesting

theorem the_evacuated_property_amount_rule_preserves_covered_sums_despite_the_time_bar :
    historicalEvacueeAmountPayable true true = true ∧
      historicalEvacueeAmountPayable true false = true ∧
      historicalEvacueeAmountPayable false true = false := by decide

def ajmerPanchayatGeneralCodesApply (expresslyProvided : Bool) : Bool := expresslyProvided

theorem the_ajmer_panchayat_rule_applies_the_named_codes_only_through_its_local_exception :
    ajmerPanchayatGeneralCodesApply false = false ∧ ajmerPanchayatGeneralCodesApply true = true :=
  by decide

def ajmerTaxCopyTimeSection : Nat := 12
def earlierTaxTextCopyTimeSection : Nat := 12

theorem the_two_historical_tax_appeal_texts_name_the_old_copy_time_section :
    ajmerTaxCopyTimeSection = 12 ∧ earlierTaxTextCopyTimeSection = ajmerTaxCopyTimeSection := by
  decide

def smallCauseReviewDepositOrSecurityAccepted (paidAmount approvedSecurity : Bool) : Bool :=
  paidAmount || approvedSecurity

theorem the_small_cause_bill_proviso_allows_payment_or_preapproved_security :
    smallCauseReviewDepositOrSecurityAccepted true false = true ∧
      smallCauseReviewDepositOrSecurityAccepted false true = true ∧
      smallCauseReviewDepositOrSecurityAccepted false false = false := by decide

def wealthTaxBillLateReferenceLimitationSection : Nat := 5

theorem the_historical_wealth_tax_bill_names_section_five_for_a_high_court_application :
    wealthTaxBillLateReferenceLimitationSection = 5 := by decide

def armsBillComputationAct : ActNumber := ⟨9, 1908⟩
def armsEnactedComputationAct : ActNumber := ⟨9, 1908⟩

theorem the_arms_bill_and_enacted_appeal_computation_name_the_same_older_act :
    armsBillComputationAct = armsEnactedComputationAct ∧ armsEnactedComputationAct.number = 9 :=
  by decide

def nabfidBillBankingEvidenceSection : Nat := 41
def nabfidActBankingEvidenceSection : Nat := 41

theorem the_infrastructure_bank_deeming_reference_survives_from_the_bill_to_the_act :
    nabfidBillBankingEvidenceSection = nabfidActBankingEvidenceSection ∧
      nabfidActBankingEvidenceSection = 41 := by decide

def bnssFirstBillBankerMargin : ActNumber := ⟨13, 1891⟩
def bnssSecondBillBankerMargin : ActNumber := ⟨13, 1891⟩

theorem the_two_archived_bnss_bills_share_the_former_act_number_error :
    bnssFirstBillBankerMargin = bnssSecondBillBankerMargin ∧
      bnssSecondBillBankerMargin ≠ enactedBankersBooksAct := by decide

def bankersBooksRepealBillOldAct : ActNumber := ⟨18, 1891⟩
def bankersBooksRepealActOldAct : ActNumber := ⟨18, 1891⟩
def bankersBooksRepealSection : Nat := 16

theorem the_book_evidence_repeal_clause_keeps_the_old_act_number_from_bill_to_act :
    bankersBooksRepealBillOldAct = bankersBooksRepealActOldAct ∧
      bankersBooksRepealActOldAct = enactedBankersBooksAct ∧ bankersBooksRepealSection = 16 :=
  by decide

def stateBankSubsidiaryBillEvidenceAct : ActNumber := ⟨18, 1891⟩
def stateBankSubsidiaryBillBankDefinitionSection : Nat := 2

theorem the_subsidiary_bank_bill_addresses_the_old_evidence_acts_definition_section :
    stateBankSubsidiaryBillEvidenceAct = enactedBankersBooksAct ∧
      stateBankSubsidiaryBillBankDefinitionSection = 2 := by decide

end IndiaGazetteEvidenceLimitation
