/-!
The literals and procedural predicates come from the editions, provisions and case
outcomes identified in the companion audit. Each model is local to those premises.
-/
namespace IndiaStateLegacyArbitration

private def arbitration1940 : Nat × Nat := (10, 1940)
private def arbitration1996 : Nat × Nat := (26, 1996)

private def municipalAwardFundCitation : Nat × Nat := (10, 1940)

theorem municipal_fund_award_clause_still_names_the_old_arbitration_act :
    municipalAwardFundCitation = arbitration1940 ∧ municipalAwardFundCitation ≠ arbitration1996 :=
  by decide

private def municipalEnglishAppealObject : String := "assessment book"
private def municipalGorakhpurAppealObject : String := "assessment list"
private def municipalAmendmentObject : String := "assessment list"

theorem municipal_appeal_edition_uses_a_different_assessment_record_name :
    municipalEnglishAppealObject ≠ municipalAmendmentObject ∧
    municipalGorakhpurAppealObject = municipalAmendmentObject := by decide

private inductive MunicipalCause
  | annualValueObjection
  | taxObjection
  | alterationObjection
  | demandOrBill
  deriving DecidableEq

private def municipalCauseStartsAtDisposal (cause : MunicipalCause) : Bool :=
  cause != .demandOrBill

private def municipalAppealDays : Nat := 15

theorem municipal_appeal_clock_has_different_start_events_for_different_claims :
    municipalAppealDays = 15 ∧ municipalCauseStartsAtDisposal .annualValueObjection = true ∧
    municipalCauseStartsAtDisposal .taxObjection = true ∧
    municipalCauseStartsAtDisposal .alterationObjection = true ∧
    municipalCauseStartsAtDisposal .demandOrBill = false := by decide

private def municipalDepositRequired (taxAppeal annualValueAppeal billPresented : Bool) : Bool :=
  taxAppeal || (annualValueAppeal && billPresented)

theorem an_annual_value_appeal_has_a_separate_bill_condition_for_deposit :
    municipalDepositRequired true false false = true ∧
    municipalDepositRequired false true false = false ∧
    municipalDepositRequired false true true = true := by decide

private def municipalArbitrationRequest
    (appealPending allAgree inWriting decisionGiven : Bool) : Bool :=
  appealPending && allAgree && inWriting && !decisionGiven

theorem municipal_property_appeal_referral_needs_all_parties_writing_and_a_pending_appeal :
    municipalArbitrationRequest true true true false = true ∧
    municipalArbitrationRequest true false true false = false ∧
    municipalArbitrationRequest true true false false = false ∧
    municipalArbitrationRequest false true true false = false ∧
    municipalArbitrationRequest true true true true = false := by decide

private def municipalAppealArbitrationCitation : Nat × Nat := (10, 1940)
private def afconsCivilReferralAct : Nat × Nat := (26, 1996)

theorem the_old_municipal_in_suit_reference_and_the_afcons_route_name_different_acts :
    municipalAppealArbitrationCitation = arbitration1940 ∧
    afconsCivilReferralAct = arbitration1996 ∧
    municipalAppealArbitrationCitation ≠ afconsCivilReferralAct := by decide

private def municipalExpertEligible
    (annualValueAppeal evidenceAlreadyAdduced commissioner securityGiven : Bool) : Bool :=
  annualValueAppeal && !evidenceAlreadyAdduced && (commissioner || securityGiven)

theorem municipal_expert_valuation_depends_on_evidence_stage_and_security :
    municipalExpertEligible true false false true = true ∧
    municipalExpertEligible true false true false = true ∧
    municipalExpertEligible true false false false = false ∧
    municipalExpertEligible true true true true = false := by decide

private def municipalFurtherAppeal
    (annualValue : Nat) (legalGround : Bool) (elapsedMonths : Nat) : Bool :=
  (decide (12000 < annualValue) || legalGround) && decide (elapsedMonths ≤ 1)

theorem the_district_judge_route_has_a_value_or_legal_ground_and_a_time_limit :
    municipalFurtherAppeal 12001 false 1 = true ∧
    municipalFurtherAppeal 12000 false 1 = false ∧
    municipalFurtherAppeal 12000 true 1 = true ∧
    municipalFurtherAppeal 12001 true 2 = false := by decide

private def municipalAppealCostSources : List Nat := [472, 474, 475]
private def municipalAppealCostDecreeModel : Nat := 1887

theorem municipal_appeal_costs_include_arbitration_and_valuation_costs :
    municipalAppealCostSources = [472, 474, 475] ∧ municipalAppealCostDecreeModel = 1887 := by decide

private def municipalExtractedDemolitionRegister : String := "Municipal Commissioner"
private def municipalRenderedDemolitionRegister : String := "Municipal Commissioner's assessment book"
private def municipalGorakhpurDemolitionRegister : String := "Municipal Commissioner's assessment book"

theorem both_rendered_municipal_editions_show_the_register_missing_from_the_extract :
    municipalRenderedDemolitionRegister = municipalGorakhpurDemolitionRegister ∧
    municipalExtractedDemolitionRegister ≠ municipalRenderedDemolitionRegister := by decide

private def municipalDemolitionSecondAppeal (annualValue elapsedMonths : Nat) : Bool :=
  decide (2000 < annualValue) && decide (elapsedMonths ≤ 1)

theorem demolition_second_appeal_has_a_distinct_strict_value_threshold :
    municipalDemolitionSecondAppeal 2000 1 = false ∧
    municipalDemolitionSecondAppeal 2001 1 = true ∧
    municipalDemolitionSecondAppeal 2001 2 = false := by decide

private def municipalExhumationCitation : Nat × Nat := (1898, 176)
private def currentMagistrateInquiry : Nat × Nat := (2023, 196)

theorem the_municipal_exhumation_clause_points_to_the_former_procedure_code :
    municipalExhumationCitation = (1898, 176) ∧ currentMagistrateInquiry = (2023, 196) ∧
    municipalExhumationCitation ≠ currentMagistrateInquiry := by decide

private def municipalDistributionCitation : Nat × Nat := (1898, 17)
private def municipalGeneralCriminalProcedureYear : Nat := 1898
private def bnssNamedRepealYear : Nat := 1973

theorem the_municipal_magistrate_clauses_still_name_the_1898_code :
    municipalDistributionCitation = (1898, 17) ∧ municipalGeneralCriminalProcedureYear = 1898 ∧
    municipalGeneralCriminalProcedureYear ≠ bnssNamedRepealYear := by decide

private def municipalTribunalEvidenceYear : Nat := 1872
private def bsaEvidenceRepealYear : Nat := 1872

theorem the_municipal_tribunal_adopts_the_evidence_act_named_in_the_bsa_repeal :
    municipalTribunalEvidenceYear = bsaEvidenceRepealYear ∧ municipalTribunalEvidenceYear ≠ 2023 := by
  decide

private def recoveryCertificateArbitrationCitation : Nat × Nat := (10, 1940)

theorem the_public_moneys_certificate_clause_retains_the_old_arbitration_act :
    recoveryCertificateArbitrationCitation = arbitration1940 ∧
    recoveryCertificateArbitrationCitation ≠ arbitration1996 := by decide

private def recoveryStatuteCrossReferences : List (Nat × String) :=
  [(1901, "183"), (1950, "287-A")]
private def revenueRepealScheduleYears : List Nat := [1901, 1950]

theorem the_two_payment_protest_cross_references_point_into_the_repeal_schedule :
    recoveryStatuteCrossReferences.map Prod.fst = revenueRepealScheduleYears ∧
    recoveryStatuteCrossReferences = [(1901, "183"), (1950, "287-A")] := by decide

private inductive RecoveryCreditor
  | state
  | corporation
  | governmentCompany
  | bankingCompany

private def expressAgreementArbitrationBar (creditor : RecoveryCreditor) : Bool :=
  match creditor with
  | .state | .corporation => true
  | .governmentCompany | .bankingCompany => false

theorem section_3_4_names_fewer_creditor_classes_than_the_certificate_route :
    expressAgreementArbitrationBar .state = true ∧
    expressAgreementArbitrationBar .corporation = true ∧
    expressAgreementArbitrationBar .governmentCompany = false ∧
    expressAgreementArbitrationBar .bankingCompany = false := by decide

private def recoveryStayOnProtest (claimPaid paymentUnderProtest : Bool) : Bool :=
  claimPaid && paymentUnderProtest

private def recoveryAgreementRoute (claimPaid paymentUnderProtest hasAgreement : Bool) : Bool :=
  recoveryStayOnProtest claimPaid paymentUnderProtest && hasAgreement

theorem payment_under_protest_and_an_arbitration_agreement_have_separate_effects :
    recoveryStayOnProtest true true = true ∧ recoveryAgreementRoute true true false = false ∧
    recoveryAgreementRoute true true true = true ∧ recoveryAgreementRoute true false true = false ∧
    recoveryAgreementRoute false true true = false := by decide

private def recoveryCertificateFinality (certificateSent savedException : Bool) : Bool :=
  certificateSent && !savedException

theorem public_moneys_certificate_finality_is_subject_to_the_stated_exceptions :
    recoveryCertificateFinality true false = true ∧
    recoveryCertificateFinality true true = false ∧
    recoveryCertificateFinality false false = false := by decide

private def separateGuaranteeClaimSaved (inSection3 protectedContract : Bool) : Bool :=
  !inSection3 && protectedContract

theorem the_recovery_savings_distinguish_a_guarantor_outside_section_3 :
    separateGuaranteeClaimSaved false true = true ∧
    separateGuaranteeClaimSaved true true = false ∧
    separateGuaranteeClaimSaved false false = false := by decide

private def pledgedGoodsEarlyRecovery
    (safeguardingOpinion reasonsRecorded governmentDirection : Bool) : Bool :=
  safeguardingOpinion && reasonsRecorded && governmentDirection

theorem early_land_revenue_recovery_of_a_pledge_has_a_reasoned_direction_exception :
    pledgedGoodsEarlyRecovery true true true = true ∧
    pledgedGoodsEarlyRecovery true false true = false ∧
    pledgedGoodsEarlyRecovery true true false = false := by decide

private def furtherRecoveryAfterImmovableSecurity (firstSaleAttempted collectorCertified : Bool) :
    Bool :=
  firstSaleAttempted && collectorCertified

theorem immovable_security_has_a_separate_certification_condition_for_further_process :
    furtherRecoveryAfterImmovableSecurity true true = true ∧
    furtherRecoveryAfterImmovableSecurity true false = false ∧
    furtherRecoveryAfterImmovableSecurity false true = false := by decide

private def revenueRepealReferenceSavings : Nat × Nat × String :=
  (230, 2, "c")

theorem the_revenue_repeal_saves_references_in_other_enactments :
    revenueRepealReferenceSavings = (230, 2, "c") ∧
    revenueRepealReferenceSavings.1 ≠ 231 := by decide

private def revenueCodePriorSuitPayment (amountPaid : Bool) : Bool := amountPaid

theorem ordinary_revenue_code_payment_and_the_special_protest_route_have_different_textual_gates :
    revenueCodePriorSuitPayment true = true ∧ recoveryStayOnProtest true false = false ∧
    recoveryStayOnProtest true true = true := by decide

private def revenuePendingPriorLaw
    (pendingAtCommencement beforeRevenueAuthority pendingCivilNowExclusivelyRevenue : Bool) :
    Bool :=
  pendingAtCommencement && (beforeRevenueAuthority || pendingCivilNowExclusivelyRevenue)

theorem the_revenue_code_saves_two_different_categories_of_pending_cases :
    revenuePendingPriorLaw true true false = true ∧ revenuePendingPriorLaw true false true = true ∧
    revenuePendingPriorLaw true false false = false ∧ revenuePendingPriorLaw false true true = false :=
  by decide

private def uniqueButylePreservedAct : Nat × Nat := (63, 1951)
private def publicMoneysAct : Nat × Nat := (23, 1972)
private def uniqueButyleRdbAct : Nat × Nat := (51, 1993)

theorem unique_butyle_distinguishes_the_saved_financial_corporations_act_from_the_up_act :
    uniqueButylePreservedAct = (63, 1951) ∧ publicMoneysAct ≠ uniqueButylePreservedAct ∧
    uniqueButyleRdbAct = (51, 1993) := by decide

private def agriculturalCreditRegistrarScope
    (bankSocietyParties coveredSocietyMatter recoveryClaim employeeDiscipline : Bool) : Bool :=
  bankSocietyParties && (coveredSocietyMatter || recoveryClaim) && !employeeDiscipline

theorem agricultural_credit_explicitly_routes_a_bank_recovery_claim_to_the_registrar :
    agriculturalCreditRegistrarScope true false true false = true ∧
    agriculturalCreditRegistrarScope true true false true = false ∧
    agriculturalCreditRegistrarScope false true true false = false := by decide

private def registrarMayResumeAfterStay (suitFiledWithinTwoMonths : Bool) : Bool :=
  !suitFiledWithinTwoMonths

theorem the_agricultural_credit_stay_orders_resumption_if_a_suit_is_not_brought_in_two_months :
    registrarMayResumeAfterStay false = true ∧ registrarMayResumeAfterStay true = false := by decide

private def agriculturalCreditAwardOldActExclusion : Nat × Nat := (10, 1940)
private def agriculturalCreditExcludedStages : List String := ["reference", "appeal"]

theorem agricultural_credit_exclusion_covers_reference_and_appeal :
    agriculturalCreditAwardOldActExclusion = arbitration1940 ∧
    agriculturalCreditExcludedStages = ["reference", "appeal"] := by decide

private def agriculturalCreditAppealClock : Nat × String := (30, "communication")
private def agriculturalCreditTribunalAddress : Nat := 96

theorem agricultural_credit_award_appeal_runs_from_communication :
    agriculturalCreditAppealClock = (30, "communication") ∧ agriculturalCreditTribunalAddress = 96 :=
  by decide

private def lateAwardAloneInvalid : Bool := false

theorem expiry_of_the_registrars_award_period_is_insufficient_on_its_own :
    lateAwardAloneInvalid = false := by decide

private def agriculturalCreditDecreeSections : List Nat := [17, 18]
private def agriculturalLimitationProvisions : List Nat := [4, 5, 12]

theorem agricultural_credit_has_its_own_execution_and_limitation_addresses :
    agriculturalCreditDecreeSections = [17, 18] ∧ agriculturalLimitationProvisions = [4, 5, 12] :=
  by decide

private def lenderMayProceedAgainstMembers (committeeStillInactive : Bool) (days : Nat) : Bool :=
  committeeStillInactive && decide (90 < days)

theorem the_financing_bank_steps_in_after_the_committee_response_period :
    lenderMayProceedAgainstMembers true 89 = false ∧ lenderMayProceedAgainstMembers true 91 = true ∧
    lenderMayProceedAgainstMembers false 91 = false := by decide

private def memberRecoveryCap (amountDueToSociety proposedRecovery : Nat) : Bool :=
  decide (proposedRecovery ≤ amountDueToSociety)

private def agriculturalCreditRecourseOrder : List String :=
  ["co-operative society's assets", "members within their debts"]

theorem agricultural_credit_execution_places_society_assets_first_and_caps_member_recovery :
    agriculturalCreditRecourseOrder = ["co-operative society's assets", "members within their debts"] ∧
    memberRecoveryCap 100 100 = true ∧ memberRecoveryCap 100 101 = false := by decide

private def motorRequisitionWrittenOrder
    (permittedPurpose stateOpinion writtenOrder servedAsPrescribed : Bool) : Bool :=
  permittedPurpose && stateOpinion && writtenOrder && servedAsPrescribed

theorem motor_requisition_scope_and_written_service_are_independent_inputs :
    motorRequisitionWrittenOrder true true true true = true ∧
    motorRequisitionWrittenOrder false true true true = false ∧
    motorRequisitionWrittenOrder true true false true = false ∧
    motorRequisitionWrittenOrder true true true false = false := by decide

private def ownerMayRequestMotorReference (aggrieved timely appliedToMagistrate : Bool) : Bool :=
  aggrieved && timely && appliedToMagistrate

theorem motor_compensation_starts_with_the_magistrate_and_has_a_separate_reference :
    ownerMayRequestMotorReference true true true = true ∧
    ownerMayRequestMotorReference true false true = false ∧
    ownerMayRequestMotorReference false true true = false ∧
    ownerMayRequestMotorReference true true false = false := by decide

private def motorApportionmentNeedsArbitrator (immediateHirePurchase agreedShares : Bool) : Bool :=
  immediateHirePurchase && !agreedShares

theorem motor_hire_purchase_apportionment_refers_only_on_default_of_agreement :
    motorApportionmentNeedsArbitrator true false = true ∧
    motorApportionmentNeedsArbitrator true true = false ∧
    motorApportionmentNeedsArbitrator false false = false := by decide

private def motorRulesException (rulesProvide : Bool) : Bool := rulesProvide
private def motorActOtherwiseExcluded : Nat × Nat := (10, 1940)

theorem motor_arbitration_retains_a_rules_exception_to_the_old_act_exclusion :
    motorActOtherwiseExcluded = arbitration1940 ∧
    motorRulesException true = true ∧ motorRulesException false = false := by decide

private def motorStateRepairCharge (accidentDuringRequisition comprehensiveCover : Bool) : Bool :=
  accidentDuringRequisition && !comprehensiveCover

theorem accident_repairs_have_a_specific_comprehensive_insurance_exception :
    motorStateRepairCharge true false = true ∧ motorStateRepairCharge true true = false ∧
    motorStateRepairCharge false false = false := by decide

private def motorEnglishOrderChallengeObject : String := "rules"
private def motorHindiOrderChallengeObject : String := "rules"
private def motorRequisitionScope : String := "Uttar Pradesh"

theorem both_checked_up_motor_editions_use_rule_language_in_the_challenge_clause :
    motorRequisitionScope = "Uttar Pradesh" ∧ motorEnglishOrderChallengeObject = "rules" ∧
    motorEnglishOrderChallengeObject = motorHindiOrderChallengeObject := by decide

private def motorPresumptionEvidenceYear : Nat := 1872

theorem the_motor_order_presumption_still_names_the_repealed_evidence_act :
    motorPresumptionEvidenceYear = bsaEvidenceRepealYear ∧ motorPresumptionEvidenceYear ≠ 2023 :=
  by decide

private def motor1970Substitution : Nat × Nat := (3, 4)
private def motor1970ScheduleOmission : Nat := 4

theorem the_motor_amendment_distinguishes_substitution_from_schedule_omission :
    motor1970Substitution = (3, 4) ∧ motor1970ScheduleOmission = 4 ∧
    motor1970Substitution.1 ≠ motor1970ScheduleOmission := by decide

private def stateVoluntaryReferral
    (existingOrApprehended employerAgrees workersAgree written alreadyReferred4K : Bool) : Bool :=
  existingOrApprehended && employerAgrees && workersAgree && written && !alreadyReferred4K

theorem the_state_industrial_reference_is_written_and_precedes_a_section_4k_reference :
    stateVoluntaryReferral true true true true false = true ∧
    stateVoluntaryReferral true true true true true = false ∧
    stateVoluntaryReferral true true true false false = false ∧
    stateVoluntaryReferral true true false true false = false := by decide

private def stateAgreementRecipients : List String :=
  ["government", "conciliation officer", "labour commissioner"]
private def codeAgreementRecipients : List String := ["government", "conciliation officer"]
private def stateAgreementGazetteDays : Nat := 14

theorem the_older_state_agreement_has_an_extra_recipient_and_express_gazette_clock :
    stateAgreementRecipients.length = 3 ∧ codeAgreementRecipients.length = 2 ∧
    stateAgreementGazetteDays = 14 := by decide

private def stateIndustrialExcludedAct : Nat × Nat := (10, 1940)
private def codeIndustrialExcludedAct : Nat × Nat := (26, 1996)

theorem the_state_and_code_voluntary_arbitration_clauses_exclude_different_acts_by_name :
    stateIndustrialExcludedAct = arbitration1940 ∧ codeIndustrialExcludedAct = arbitration1996 ∧
    stateIndustrialExcludedAct ≠ codeIndustrialExcludedAct := by decide

private def stateOrderProceedingsOldExclusion (underOrderMadeUnderAct : Bool) : Bool :=
  underOrderMadeUnderAct
private def stateSection13ExcludedAct : Nat × Nat := (10, 1940)

theorem state_section_13_uses_the_order_made_under_the_act_as_its_scope :
    stateSection13ExcludedAct = arbitration1940 ∧ stateOrderProceedingsOldExclusion true = true ∧
    stateOrderProceedingsOldExclusion false = false := by decide

private def industrialStateAct1947 : Nat × Nat := (28, 1947)
private def industrialCentralAct1947 : Nat × Nat := (14, 1947)
private def stateSection12CentralPointer : Nat × Nat := (14, 1947)

theorem the_state_acts_section_12_points_to_the_central_act_named_in_the_repeal :
    stateSection12CentralPointer = industrialCentralAct1947 ∧
    stateSection12CentralPointer ≠ industrialStateAct1947 := by decide

private def stateAwardPublicationPeriod : Nat × String := (30, "receipt by the State Government")
private def stateAwardDefaultEnforcementPeriod : Nat × String := (30, "publication")

theorem industrial_award_publication_and_default_enforcement_have_separate_clocks :
    stateAwardPublicationPeriod.1 = stateAwardDefaultEnforcementPeriod.1 ∧
    stateAwardPublicationPeriod.2 ≠ stateAwardDefaultEnforcementPeriod.2 := by decide

private def awardEnforcementOnOrdinaryExpiry
    (publicGroundsDeclaringDelay arbitrationAward taintedAfterInquiry : Bool) : Bool :=
  !publicGroundsDeclaringDelay && !(arbitrationAward && taintedAfterInquiry)

theorem the_state_award_enforcement_provisos_supply_separate_exceptions :
    awardEnforcementOnOrdinaryExpiry false true false = true ∧
    awardEnforcementOnOrdinaryExpiry true false false = false ∧
    awardEnforcementOnOrdinaryExpiry false true true = false ∧
    awardEnforcementOnOrdinaryExpiry false false true = true := by decide

private def standingOrdersCentralId : Nat × Nat := (20, 1946)
private def stateStandingOrdersPointer : Nat × Nat := (20, 1946)

theorem the_state_standing_order_route_points_to_a_second_act_named_in_the_repeal :
    stateStandingOrdersPointer = standingOrdersCentralId ∧
    stateStandingOrdersPointer ≠ industrialCentralAct1947 := by decide

private def stateIndustrialSummaryContempt : Nat × List Nat := (1898, [480, 482])
private def bnssSummaryContempt : Nat × List Nat := (2023, [384, 385])

theorem the_state_labour_court_deeming_provision_keeps_1898_contempt_addresses :
    stateIndustrialSummaryContempt = (1898, [480, 482]) ∧
    bnssSummaryContempt = (2023, [384, 385]) ∧ stateIndustrialSummaryContempt ≠ bnssSummaryContempt :=
  by decide

private def stateIndustrialScheduleReference : Nat × Nat := (1898, 2)
private def bnssOffenceClassification : Nat × Nat := (2023, 1)

theorem the_state_arrest_clause_prints_the_earlier_second_schedule_locator :
    stateIndustrialScheduleReference = (1898, 2) ∧ bnssOffenceClassification = (2023, 1) ∧
    stateIndustrialScheduleReference ≠ bnssOffenceClassification := by decide

private def labourCodeCommencement : Nat := 20251121
private def labourRepealAmendmentPublished : Nat := 20260216
private def labourRepealAmendmentDeemed : Nat := 20251121

theorem the_2026_labour_amendment_reaches_back_to_code_commencement :
    labourRepealAmendmentDeemed = labourCodeCommencement ∧
    labourRepealAmendmentDeemed < labourRepealAmendmentPublished := by decide

private def oldBodiesContinue (successorFunctional : Bool) : Bool := !successorFunctional

theorem the_labour_amendment_transitions_bodies_on_functionality :
    oldBodiesContinue false = true ∧ oldBodiesContinue true = false := by decide

private def state2026IndustrialAgreementForm : Nat := 20
private def state2026IndustrialAgreementComplete
    (signedByParties arbitratorConsentInWriting arbitratorConsentElectronic : Bool) : Bool :=
  signedByParties && (arbitratorConsentInWriting || arbitratorConsentElectronic)

theorem state_rule_40_requires_signatures_and_accepts_either_consent_medium :
    state2026IndustrialAgreementForm = 20 ∧
    state2026IndustrialAgreementComplete true true false = true ∧
    state2026IndustrialAgreementComplete true false true = true ∧
    state2026IndustrialAgreementComplete true false false = false ∧
    state2026IndustrialAgreementComplete false true true = false := by decide

private def federalSection42NoticeVerb : String := "may"
private def stateRule41NoticeVerb : String := "shall"

theorem the_same_majority_notification_trigger_has_different_printed_modal_verbs :
    federalSection42NoticeVerb = "may" ∧ stateRule41NoticeVerb = "shall" ∧
    federalSection42NoticeVerb ≠ stateRule41NoticeVerb := by decide

private def stateForm21PrintedLocator : List String := ["42", "5", "c"]
private def industrialCodeForm21Locator : List String := ["42", "5", "proviso", "i", "c"]

theorem form_21s_margin_omits_two_levels_of_the_authority_locator :
    stateForm21PrintedLocator ≠ industrialCodeForm21Locator ∧
    industrialCodeForm21Locator.length = stateForm21PrintedLocator.length + 2 := by decide

private def rajasthanChargeAllowed (sanction positiveSchemeIncrease : Bool) : Bool :=
  sanction && positiveSchemeIncrease
private def rajasthanBettermentFraction : Nat × Nat := (1, 4)
private def rajasthanPrintedFractionEnglish : String := "one-forth"
private def delhiWithinAreaFraction : Nat × Nat := (1, 3)

theorem rajasthan_betterment_requires_state_sanction_and_uses_a_different_fraction_from_delhi :
    rajasthanChargeAllowed true true = true ∧ rajasthanChargeAllowed false true = false ∧
    rajasthanBettermentFraction = (1, 4) ∧ rajasthanBettermentFraction ≠ delhiWithinAreaFraction ∧
    rajasthanPrintedFractionEnglish ≠ "one-fourth" :=
  by decide

private def rajasthanBettermentNeedsReference (dissents timelyReply : Bool) : Bool :=
  dissents || !timelyReply
private def rajasthanBettermentResponsePeriod : Nat × String := (3, "receipt")

theorem rajasthan_betterment_uses_a_receipt_clock_and_refers_dissent_or_silence :
    rajasthanBettermentResponsePeriod = (3, "receipt") ∧
    rajasthanBettermentNeedsReference true true = true ∧
    rajasthanBettermentNeedsReference false false = true ∧
    rajasthanBettermentNeedsReference false true = false := by decide

private def rajasthanAppointmentSlots : Nat × Nat := (3, 1)

theorem the_rajasthan_betterment_panel_has_three_appointments_and_land_valuation_expertise :
    rajasthanAppointmentSlots = (3, 1) ∧ rajasthanAppointmentSlots.2 < rajasthanAppointmentSlots.1 :=
  by decide

private def rajasthanPanelExclusion : Nat × Nat := (10, 1940)
private def rajasthanStatuteVisualSubsection : Nat := 7

theorem the_rajasthan_betterment_act_retains_the_old_act_exclusion_in_subsection_7 :
    rajasthanPanelExclusion = arbitration1940 ∧ rajasthanStatuteVisualSubsection = 7 := by decide

private def rajasthanArrearsRoute : String := "municipal claims"
private def delhiBettermentArrearsRoute : String := "land revenue"

theorem rajasthan_and_delhi_betterment_arrears_name_different_recovery_routes :
    rajasthanArrearsRoute ≠ delhiBettermentArrearsRoute := by decide

private def improvementTrustMayExerciseAfterNewAuthority (authorityConstituted : Bool) : Bool :=
  !authorityConstituted

theorem the_two_rajasthan_dissolution_clauses_use_local_constitution_as_the_trigger :
    improvementTrustMayExerciseAfterNewAuthority true = false ∧
    improvementTrustMayExerciseAfterNewAuthority false = true := by decide

private def formerTrustAssessmentContinues
    (immediatelyPreceding compatible superseded : Bool) : Bool :=
  immediatelyPreceding && compatible && !superseded

theorem transferred_trust_assessments_have_compatibility_and_supersession_conditions :
    formerTrustAssessmentContinues true true false = true ∧
    formerTrustAssessmentContinues true false false = false ∧
    formerTrustAssessmentContinues true true true = false := by decide

private def developmentTribunalOrderClock : Nat × List String := (30, ["communication"])
private def developmentTribunalThreatClock : Nat × List String := (30, ["communication", "knowledge"])

theorem the_rajasthan_development_tribunals_use_different_notice_and_threat_clock_triggers :
    developmentTribunalOrderClock.1 = developmentTribunalThreatClock.1 ∧
    developmentTribunalOrderClock.2 ≠ developmentTribunalThreatClock.2 := by decide

private def mathuraBylawsTitleYear : Nat := 2025
private def mathuraBylawsFinalResolution : Nat := 20260415
private def mathuraBylawsGazette : Nat := 20261107

theorem the_mathura_assessment_bylaws_use_a_gazette_date_later_than_their_title_year_and_vote :
    mathuraBylawsTitleYear < mathuraBylawsGazette / 10000 ∧
    mathuraBylawsFinalResolution < mathuraBylawsGazette := by decide

private def upGeneralClausesRetargets
    (repealedAndReenacted contraryIntention : Bool) : Bool :=
  repealedAndReenacted && !contraryIntention

theorem the_up_construction_rule_has_both_reenactment_and_intention_conditions :
    upGeneralClausesRetargets true false = true ∧ upGeneralClausesRetargets false false = false ∧
    upGeneralClausesRetargets true true = false := by decide

private def industrialFormXXAwardDeadline
    (agreementPublicationDay : Option Nat) (agreedDays : Nat) : Option Nat :=
  agreementPublicationDay.map (fun day => day + agreedDays)

theorem the_state_form_xx_award_clock_needs_the_agreement_publication_day :
    industrialFormXXAwardDeadline none 30 = none ∧
    industrialFormXXAwardDeadline (some 10) 30 = some 40 := by decide

private def stateFormXXRecipients : List String :=
  ["conciliation officer", "additional or deputy labour commissioner",
    "labour commissioner", "government secretary"]

theorem the_state_form_xx_copy_list_includes_two_more_offices_than_the_code :
    stateFormXXRecipients.length = 4 ∧
    stateFormXXRecipients.length = codeAgreementRecipients.length + 2 := by decide

private def workersMaySignInitialAgreement (authorizedUnionOfficer : Bool)
    (authorizedRepresentatives : Nat) : Bool :=
  authorizedUnionOfficer || decide (authorizedRepresentatives = 5)

private def workersMayPresentCaseWithoutUnion (majorityAuthorized : Bool) : Bool :=
  majorityAuthorized

theorem the_worker_signature_rule_and_no_union_representation_rule_use_different_gates :
    workersMaySignInitialAgreement false 1 = false ∧ workersMaySignInitialAgreement false 5 = true ∧
    workersMaySignInitialAgreement true 0 = true ∧
    workersMayPresentCaseWithoutUnion true = true := by decide

end IndiaStateLegacyArbitration
