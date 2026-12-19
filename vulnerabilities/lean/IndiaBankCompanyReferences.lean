/-!
The banking audit models the statutory and regulatory words, the expressly
stated dates, and the example facts cited in the accompanying report.
-/

namespace IndiaBankCompanyReferences

structure Address where
  actYear : Nat
  provision : Nat
  deriving DecidableEq

inductive Actor where
  | highCourt | companyLawBoard | tribunal | reserveBank | centralGovernment | registrar
  deriving DecidableEq

def bankShareholdingRelative : Address := ⟨1956, 6⟩
def directionsShareholdingRelative : Address := ⟨2013, 2⟩
def directionsRelativeClause : Nat := 77

theorem the_statute_and_directions_name_different_definitions_for_shareholding_relatives :
    bankShareholdingRelative = ⟨1956, 6⟩ ∧ directionsShareholdingRelative = ⟨2013, 2⟩ ∧
      directionsRelativeClause = 77 ∧ bankShareholdingRelative ≠ directionsShareholdingRelative :=
  by decide

def grandfatherInScheduleIA : Bool := true
def grandfatherInRule4 : Bool := false
def priorShareholdingApproval
    (includeGrandfather : Bool) (ownBasisPoints grandfatherBasisPoints : Nat) : Bool :=
  decide (500 ≤ ownBasisPoints + if includeGrandfather then grandfatherBasisPoints else 0)

theorem the_two_list_readings_can_diverge_at_the_five_percent_approval_trigger :
    priorShareholdingApproval grandfatherInScheduleIA 450 60 = true ∧
      priorShareholdingApproval grandfatherInRule4 450 60 = false := by decide

def nbfcAuditStatuteReport : Address := ⟨1956, 227⟩
def nbfcAuditDirectionsReport : Address := ⟨2013, 143⟩
def nbfcDirectionsAlsoRequireBoardReport : Bool := true

theorem the_nbfc_auditor_directions_use_the_new_report_locator_and_a_separate_board_report :
    nbfcAuditStatuteReport ≠ nbfcAuditDirectionsReport ∧
      nbfcAuditDirectionsReport = ⟨2013, 143⟩ ∧ nbfcDirectionsAlsoRequireBoardReport = true := by decide

def nbfcAccountingStandardAct : Address := ⟨2013, 133⟩
def nbfcAccountingOlderCommittee : Nat × String := (1956, "210A")
def nbfcAccountingOlderSubsection : Nat := 1

theorem the_nbfc_group_definition_contains_both_the_current_standard_and_former_committee_locators :
    nbfcAccountingStandardAct = ⟨2013, 133⟩ ∧ nbfcAccountingOlderCommittee = (1956, "210A") ∧
      nbfcAccountingOlderSubsection = 1 ∧
      nbfcAccountingStandardAct.actYear ≠ nbfcAccountingOlderCommittee.1 :=
  ⟨rfl, rfl, rfl, by decide⟩

def rbiDepositOrderNamedActor : Actor := .companyLawBoard
def rbiDepositPenaltyNamedActor : Actor := .companyLawBoard
def currentCompanyTribunal : Actor := .tribunal

theorem the_nbfc_repayment_and_penalty_texts_still_name_the_former_board :
    rbiDepositOrderNamedActor = rbiDepositPenaltyNamedActor ∧
      rbiDepositOrderNamedActor = .companyLawBoard ∧
      rbiDepositPenaltyNamedActor ≠ currentCompanyTribunal := by decide

inductive Function where
  | inabilityToPay | pendingTransfer
  deriving DecidableEq

def company434Function1956 : Function := .inabilityToPay
def company434Function2013 : Function := .pendingTransfer

theorem the_bank_winding_up_reference_to_section_434_has_two_different_subjects_across_acts :
    company434Function1956 = .inabilityToPay ∧ company434Function2013 = .pendingTransfer ∧
      company434Function1956 ≠ company434Function2013 := by decide

def bankWindingUpCopySubsection : Nat := 1
def rbiPetitionEnablingSubsections : List Nat := [2, 3]

theorem the_bank_winding_up_copy_rule_identifies_the_courts_subsection :
    bankWindingUpCopySubsection = 1 ∧
      rbiPetitionEnablingSubsections.contains bankWindingUpCopySubsection = false := by decide

def certifiedBankNonpayment
    (rbiLocation lawfulDemand refused writtenCertificate : Bool) (workingDays : Nat) : Bool :=
  lawfulDemand && refused && writtenCertificate &&
    decide (workingDays ≤ if rbiLocation then 2 else 5)

theorem the_special_bank_deeming_rule_uses_two_places_and_a_written_certificate :
    certifiedBankNonpayment true true true true 3 = false ∧
      certifiedBankNonpayment false true true true 3 = true ∧
      certifiedBankNonpayment false true true false 3 = false := by decide

def bankStatuteCorporateDefinitionAct : Nat := 1956
def companiesActAppliesToBank (inconsistentWithBankingAct : Bool) : Bool :=
  !inconsistentWithBankingAct

theorem the_banking_definition_keeps_its_old_locator_alongside_the_current_consistency_rule :
    bankStatuteCorporateDefinitionAct = 1956 ∧
      companiesActAppliesToBank false = true ∧ companiesActAppliesToBank true = false := by decide

def bankNonprofitRegistration : Address := ⟨1956, 25⟩
def currentCharitableRegistration : Address := ⟨2013, 8⟩
def bankNonprofitNameException (mutualProtection registeredInNamedClass : Bool) : Bool :=
  mutualProtection && registeredInNamedClass

theorem the_bank_name_exception_and_board_exemptions_share_the_legacy_nonprofit_locator :
    bankNonprofitRegistration ≠ currentCharitableRegistration ∧
      bankNonprofitNameException true true = true ∧ bankNonprofitNameException true false = false ∧
      bankNonprofitNameException false true = false := by decide

def directorTenureYears (cooperativeBank : Bool) : Nat :=
  if cooperativeBank then 10 else 8

theorem the_2025_board_tenure_extension_distinguishes_cooperative_banks :
    directorTenureYears true = 10 ∧ directorTenureYears false = 8 := by decide

def minimumBankCapitalCorporateLocator : Address := ⟨1956, 149⟩
def shareCommissionCapPerThousand : Nat := 25
def permittedBankShareCommission (commissionPerThousand : Nat) : Bool :=
  decide (commissionPerThousand ≤ shareCommissionCapPerThousand)

theorem bank_specific_capital_and_share_commission_rules_keep_separate_conditions :
    minimumBankCapitalCorporateLocator = ⟨1956, 149⟩ ∧
      permittedBankShareCommission 25 = true ∧ permittedBankShareCommission 26 = false := by decide

def bankDividendMainRuleSatisfied
    (capitalisedExpensesWrittenOff statutoryException : Bool) : Bool :=
  capitalisedExpensesWrittenOff || statutoryException

theorem the_dividend_rule_has_a_writeoff_condition_and_listed_exceptions :
    bankDividendMainRuleSatisfied false false = false ∧ bankDividendMainRuleSatisfied true false = true ∧
      bankDividendMainRuleSatisfied false true = true := by decide

def ownShareSecurityBar (securedByOwnShares : Bool) : Bool := securedByOwnShares
def bankRelatedDebtRemissionPermitted (coveredDebt priorRbiApproval : Bool) : Bool :=
  !coveredDebt || priorRbiApproval

theorem the_own_share_security_bar_and_related_debt_remission_guard_are_separate :
    ownShareSecurityBar true = true ∧
      bankRelatedDebtRemissionPermitted true false = false ∧
      bankRelatedDebtRemissionPermitted true true = true := by decide

def bankFinancialStatementCorporateSchedule : Nat := 6
def bankRegistrarCopyLegacyAddress : Address := ⟨1956, 220⟩
def bankCurrentFinancialStatementFilingAddress : Address := ⟨2013, 137⟩

theorem the_bank_accounts_form_and_registrar_copy_clauses_point_to_distinct_corporate_sources :
    bankFinancialStatementCorporateSchedule = 6 ∧
      bankRegistrarCopyLegacyAddress = ⟨1956, 220⟩ ∧
      bankRegistrarCopyLegacyAddress ≠ bankCurrentFinancialStatementFilingAddress := by decide

def bankInspectionRequired (centralGovernmentDirection : Bool) : Bool :=
  centralGovernmentDirection

def associateInformationCovered (associateEnterprise necessaryOrExpedient : Bool) : Bool :=
  associateEnterprise && necessaryOrExpedient

theorem inspection_on_government_direction_and_associate_information_have_separate_triggers :
    bankInspectionRequired true = true ∧ bankInspectionRequired false = false ∧
      associateInformationCovered true true = true ∧ associateInformationCovered false true = false := by
  decide

def bankSpecialAuditReportRecipient : Actor := .reserveBank
def bankAuditorDutiesLegacyAddress : Address := ⟨1956, 227⟩
def bankOrdinaryAuditorApproval (rbiApprovalInAdvance : Bool) : Bool := rbiApprovalInAdvance

theorem bank_special_audit_reporting_and_regular_auditor_appointment_use_separate_rbi_roles :
    bankSpecialAuditReportRecipient = .reserveBank ∧ bankAuditorDutiesLegacyAddress = ⟨1956, 227⟩ ∧
      bankOrdinaryAuditorApproval true = true ∧ bankOrdinaryAuditorApproval false = false := by decide

def approvedBankGovernanceChange (coveredChange priorRbiApproval : Bool) : Bool :=
  !coveredChange || priorRbiApproval

def bankPartIIAOverrideCovers
    (underSection36AA underSection36AB : Bool) : Bool :=
  underSection36AA || underSection36AB

theorem bank_governance_approval_and_part_iia_overrides_cover_distinct_routes :
    approvedBankGovernanceChange true false = false ∧
      approvedBankGovernanceChange true true = true ∧
      bankPartIIAOverrideCovers false true = true ∧ bankPartIIAOverrideCovers false false = false := by
  decide

def bankSupersessionInitialMonths : Nat := 6
def bankSupersessionMaximumMonths : Nat := 12
def bankBoardVacatesOnSupersession (orderMade : Bool) : Bool := orderMade

theorem a_bank_supersession_order_vacates_board_offices_with_two_duration_limits :
    bankSupersessionInitialMonths = 6 ∧ bankSupersessionMaximumMonths = 12 ∧
      bankBoardVacatesOnSupersession true = true := by decide

def bankLiquidatorCorporateRulesApply (appointedUnderBankAct consistent : Bool) : Bool :=
  appointedUnderBankAct && consistent

theorem corporate_liquidator_rules_apply_to_the_special_appointment_when_consistent :
    bankLiquidatorCorporateRulesApply true true = true ∧
      bankLiquidatorCorporateRulesApply true false = false ∧
      bankLiquidatorCorporateRulesApply false true = false := by decide

def bankWindingUpStayPassesPaymentTest (fullDepositPaymentsAsDue : Bool) : Bool :=
  fullDepositPaymentsAsDue

def meetingsCanBeDispensedWith (objectJustifiesDelayAndExpense : Bool) : Bool :=
  !objectJustifiesDelayAndExpense

theorem the_stay_and_meeting_dispensation_require_different_findings :
    bankWindingUpStayPassesPaymentTest false = false ∧
      meetingsCanBeDispensedWith false = true ∧ meetingsCanBeDispensedWith true = false := by
  decide

def bankPreliminaryReportMonths : Nat := 2
def bankClaimNoticeDays : Nat := 15

theorem a_liquidator_has_separate_periods_for_the_preliminary_report_and_creditor_notice :
    bankPreliminaryReportMonths = 2 ∧ bankClaimNoticeDays = 15 := by decide

def bookedBankClaimPresumedProved (bookedCredit reasonableDoubtShown : Bool) : Bool :=
  bookedCredit && !reasonableDoubtShown

theorem a_booked_bank_deposit_claim_is_presumed_proved_subject_to_liquidator_doubt :
    bookedBankClaimPresumedProved true false = true ∧ bookedBankClaimPresumedProved true true = false ∧
      bookedBankClaimPresumedProved false false = false := by decide

def statutoryEarlyDepositPaymentCap : Nat := 250
def bankDepositPriorityAmount (balance : Nat) : Nat := min balance statutoryEarlyDepositPaymentCap

theorem the_early_bank_liquidation_payment_uses_the_lesser_of_the_credit_and_its_cap :
    bankDepositPriorityAmount 200 = 200 ∧ bankDepositPriorityAmount 500 = 250 := by decide

def volunteerBankWindUpPassesCertificate (rbiCertifiesCanPayInFull : Bool) : Bool :=
  rbiCertifiesCanPayInFull

theorem voluntary_bank_winding_up_has_a_specific_rbi_certificate_requirement :
    volunteerBankWindUpPassesCertificate true = true ∧
      volunteerBankWindUpPassesCertificate false = false := by decide

def bankAmalgamationApproval
    (votesFor voters valueFor representedValue : Nat) (rbiSanctions : Bool) : Bool :=
  decide (voters < 2 * votesFor ∧ 2 * representedValue ≤ 3 * valueFor) && rbiSanctions

theorem a_bank_amalgamation_scheme_needs_both_shareholder_majorities_and_rbi_sanction :
    bankAmalgamationApproval 6 10 66 99 true = true ∧
      bankAmalgamationApproval 5 10 70 100 true = false ∧
      bankAmalgamationApproval 6 10 60 100 true = false ∧
      bankAmalgamationApproval 6 10 70 100 false = false := by decide

def bankCompromiseRbiCertificationPasses (workable protectsDepositors inWriting : Bool) : Bool :=
  workable && protectsDepositors && inWriting
def specialBankClaimForum : Actor := .highCourt

theorem bank_compromise_sanction_and_special_claims_use_the_stated_conditions_and_forum :
    bankCompromiseRbiCertificationPasses true true true = true ∧
      bankCompromiseRbiCertificationPasses true false true = false ∧
      bankCompromiseRbiCertificationPasses true true false = false ∧ specialBankClaimForum = .highCourt :=
  by decide

def bankCallBeforeFinalList
    (windingUpOrdered necessaryOrExpedient listedByLiquidator liabilityDisputed : Bool) : Bool :=
  windingUpOrdered && necessaryOrExpedient && listedByLiquidator && !liabilityDisputed

theorem the_bank_contributory_call_can_precede_final_settlement_of_the_list :
    bankCallBeforeFinalList true true true false = true ∧
      bankCallBeforeFinalList true true true true = false ∧
      bankCallBeforeFinalList true true false false = false := by decide

def bankDamagesLegacyAddress : Address := ⟨1956, 543⟩
def modernCompanyMisfeasanceAddress : Address := ⟨2013, 340⟩

theorem the_bank_misfeasance_procedure_keeps_its_older_company_act_address :
    bankDamagesLegacyAddress = ⟨1956, 543⟩ ∧
      modernCompanyMisfeasanceAddress = ⟨2013, 340⟩ ∧
      bankDamagesLegacyAddress ≠ modernCompanyMisfeasanceAddress := by decide

def bankSummaryOffenceCompaniesYear : Nat := 1956
def bankSummaryTrialAuthority : Actor := .highCourt
def bankSummaryRecordProcedureAddress : Address := ⟨1973, 263⟩

theorem the_banking_summary_trial_uses_two_different_legacy_statutory_addresses :
    bankSummaryOffenceCompaniesYear = 1956 ∧ bankSummaryTrialAuthority = .highCourt ∧
      bankSummaryRecordProcedureAddress = ⟨1973, 263⟩ := by decide

def bankPublicExaminationTrigger (applicationPending schemeSanctioned : Bool) : Bool :=
  applicationPending || schemeSanctioned
def bankArrangementDamagesTrigger (schemeSanctioned : Bool) : Bool := schemeSanctioned

theorem pending_and_sanctioned_bank_arrangements_have_different_examination_and_damages_triggers :
    bankPublicExaminationTrigger true false = true ∧
      bankArrangementDamagesTrigger false = false ∧ bankArrangementDamagesTrigger true = true :=
  by decide

def bankArrangementTransitionYear : Nat := 1953
def actNamedInBankArrangementTransition : Address := ⟨1956, 391⟩

theorem the_bank_arrangement_transition_names_an_act_later_than_the_required_cutoff :
    bankArrangementTransitionYear < actNamedInBankArrangementTransition.actYear ∧
      ¬ ∃ sanctionYear, actNamedInBankArrangementTransition.actYear ≤ sanctionYear ∧
        sanctionYear ≤ bankArrangementTransitionYear := by
  constructor
  · decide
  · intro ⟨sanctionYear, fromAct, byCutoff⟩
    have impossible : ¬ actNamedInBankArrangementTransition.actYear ≤ bankArrangementTransitionYear := by
      decide
    exact impossible (Nat.le_trans fromAct byCutoff)

def latestBankDirectorClaimDeadline
    (contractClaimOrArrearsOfCalls : Bool) (accrualYear liquidatorFirstYear : Nat) :
    Option Nat :=
  if contractClaimOrArrearsOfCalls then none else some (max (accrualYear + 12) (liquidatorFirstYear + 5))

theorem the_banking_director_claim_rule_uses_two_clocks_and_a_separate_category_without_a_period :
    latestBankDirectorClaimDeadline true 2010 2020 = none ∧
      latestBankDirectorClaimDeadline false 2010 2020 = some 2025 ∧
      latestBankDirectorClaimDeadline false 2017 2020 = some 2029 := by decide

def bankNameRbiCertificateGate (rbiNoObjection : Bool) : Bool := rbiNoObjection
def bankObjectsRbiCertificateGate (rbiNoObjection : Bool) : Bool := rbiNoObjection
def bankNameLegacyCompanyAddress : Address := ⟨1956, 21⟩

theorem a_banks_name_change_and_objects_alteration_both_have_rbi_certificate_gates :
    bankNameRbiCertificateGate false = false ∧ bankObjectsRbiCertificateGate false = false ∧
      bankNameRbiCertificateGate true = true ∧ bankObjectsRbiCertificateGate true = true ∧
      bankNameLegacyCompanyAddress = ⟨1956, 21⟩ := by decide

def readCooperativeRegistrationLaw (partIIIorIIIA : Bool) : Bool :=
  !partIIIorIIIA

theorem the_cooperative_bank_translation_of_company_law_has_a_two_part_exception :
    readCooperativeRegistrationLaw false = true ∧ readCooperativeRegistrationLaw true = false := by
  decide

def bankBooksLegacyTitleYear : Nat := 1891
def bankBooksCurrentTitleYear : Nat := 2026
def bankBooksReferenceCarriesForward (otherInstrument consistentWithNewAct : Bool) : Bool :=
  otherInstrument && consistentWithNewAct

theorem the_legacy_cooperative_books_reference_has_an_express_compatibility_bridge :
    bankBooksLegacyTitleYear ≠ bankBooksCurrentTitleYear ∧
      bankBooksReferenceCarriesForward true true = true ∧
      bankBooksReferenceCarriesForward true false = false := by decide

def bankBooksEffectiveDay : Nat := 20261001
def bankBooksProceedingSaved (underRepealedAct : Bool) (_filedDay : Nat) : Bool :=
  underRepealedAct

theorem the_bank_books_proceeding_saving_expressly_includes_each_date_cohort :
    bankBooksProceedingSaved true 20260930 = true ∧
      bankBooksProceedingSaved true bankBooksEffectiveDay = true ∧
      bankBooksProceedingSaved true 20261002 = true ∧
      bankBooksProceedingSaved false 20261002 = false := by decide

def bankBooksCopyHasCertification (digital firstSchedule secondSchedule : Bool) : Bool :=
  if digital then secondSchedule else firstSchedule

theorem physical_and_electronic_bank_books_copies_use_their_own_certificates :
    bankBooksCopyHasCertification false true false = true ∧
      bankBooksCopyHasCertification true true false = false ∧
      bankBooksCopyHasCertification true false true = true := by decide

def rbiScheduledBankCompanyDefinition : Address := ⟨1956, 3⟩
def rbiNbfcCompanyDefinition : Address := ⟨1956, 3⟩
def rbiNbfcGroupDefinitionYear : Nat := 1956

theorem the_rbi_schedule_and_nbfc_company_definitions_keep_their_old_act_addresses :
    rbiScheduledBankCompanyDefinition = rbiNbfcCompanyDefinition ∧
      rbiNbfcCompanyDefinition = ⟨1956, 3⟩ ∧ rbiNbfcGroupDefinitionYear = 1956 := by decide

def fspRulesMinimumCrore : Nat := 500
def qualifiesForNotifiedNbfcProcess (nbfc regulatorIsApplicant : Bool) (assetCrore : Nat) : Bool :=
  nbfc && regulatorIsApplicant && decide (fspRulesMinimumCrore ≤ assetCrore)

theorem the_notified_nbfc_insolvency_group_has_a_threshold_and_regulator_application :
    qualifiesForNotifiedNbfcProcess true true 500 = true ∧
      qualifiesForNotifiedNbfcProcess true true 499 = false ∧
      qualifiesForNotifiedNbfcProcess true false 500 = false ∧
      qualifiesForNotifiedNbfcProcess false true 500 = false := by decide

def reserveBankLiquidationRequiresGovernmentOrder (governmentOrder : Bool) : Bool :=
  governmentOrder

theorem the_reserve_bank_has_a_separate_statutory_liquidation_order_path :
    reserveBankLiquidationRequiresGovernmentOrder true = true ∧
      reserveBankLiquidationRequiresGovernmentOrder false = false := by decide

def sbiPrivateCompanyDefinitionYear : Nat := 1956
def sbiPublicShareholdingAloneExceedsInterestException (basisPoints : Nat) : Bool :=
  decide (200 < basisPoints)

theorem state_bank_governance_keeps_the_old_definition_and_an_exact_two_percent_boundary :
    sbiPrivateCompanyDefinitionYear = 1956 ∧
      sbiPublicShareholdingAloneExceedsInterestException 200 = false ∧
      sbiPublicShareholdingAloneExceedsInterestException 201 = true := by decide

def bankArrangementAppointmentHasOverride (qualifyingArrangement : Bool) : Bool :=
  qualifyingArrangement

theorem the_director_appointment_override_depends_on_a_qualifying_arrangement :
    bankArrangementAppointmentHasOverride true = true ∧
      bankArrangementAppointmentHasOverride false = false := by decide

def bankUnclaimedFundLegacy : Nat × String := (1956, "205C")
def bankUnclaimedFundCurrent : Address := ⟨2013, 125⟩
def bankUnclaimedFundBaseYears : Nat := 7

theorem the_2025_bank_fund_change_replaces_the_corporate_locator_and_extends_unclaimed_categories :
    bankUnclaimedFundLegacy = (1956, "205C") ∧ bankUnclaimedFundCurrent = ⟨2013, 125⟩ ∧
      bankUnclaimedFundBaseYears = 7 :=
  ⟨rfl, by decide⟩

def sbiCurrentAuditorQualification : Address := ⟨2013, 141⟩
def enrolledBankAuditorPriorRbiApproval (appointedByBank priorRbiApproval : Bool) : Bool :=
  appointedByBank && priorRbiApproval

theorem the_state_bank_audit_clause_uses_the_current_company_act_and_prior_rbi_approval :
    sbiCurrentAuditorQualification = ⟨2013, 141⟩ ∧
      enrolledBankAuditorPriorRbiApproval true true = true ∧
      enrolledBankAuditorPriorRbiApproval true false = false := by decide

def newBankAuditPrintedAddresses : List Nat := [141, 226]
def newBankAuditEnactedSubstitute : Nat := 141

theorem the_printed_nationalised_bank_audit_clause_retains_a_superseded_second_locator :
    newBankAuditPrintedAddresses.contains newBankAuditEnactedSubstitute = true ∧
      newBankAuditPrintedAddresses.contains 226 = true ∧ newBankAuditEnactedSubstitute ≠ 226 :=
  by decide

def creditGuaranteeFundHistoryYear : Nat := 1956
def depositInsuranceAuditOldQualification : Address := ⟨1956, 226⟩
def depositInsuranceCompaniesActExclusionYear : Nat := 1956

theorem the_deposit_insurance_act_uses_old_company_law_for_three_distinct_purposes :
    creditGuaranteeFundHistoryYear = 1956 ∧ depositInsuranceAuditOldQualification = ⟨1956, 226⟩ ∧
      depositInsuranceCompaniesActExclusionYear = 1956 := by decide

def undertakingsForeignCompanyOldDefinition : Address := ⟨1956, 591⟩
def undertakingsForeignCompanyModernDefinition : Address := ⟨2013, 2⟩
def undertakingsForeignCompanyModernClause : Nat := 42

theorem the_bank_undertakings_foreign_company_exclusion_names_the_old_definition_address :
    undertakingsForeignCompanyOldDefinition ≠ undertakingsForeignCompanyModernDefinition ∧
      undertakingsForeignCompanyOldDefinition = ⟨1956, 591⟩ ∧ undertakingsForeignCompanyModernClause = 42 :=
  by decide

end IndiaBankCompanyReferences
