/-!
The models in this audit take the published wording and the stated case facts
as inputs. The scope and sources of those premises are recorded in the report.
-/

namespace IndiaEvidenceLimitation

structure ActNumber where
  number : Nat
  year : Nat
  deriving DecidableEq

def bnssBooksMargin : ActNumber := ⟨13, 1891⟩
def bankersBooks1891 : ActNumber := ⟨18, 1891⟩

theorem the_bnss_margin_prints_a_different_number_for_the_1891_banking_act :
    bnssBooksMargin.year = bankersBooks1891.year ∧
      bnssBooksMargin.number ≠ bankersBooks1891.number := by decide

def bnssSoleProductionComplied
    (onlyProductionRequired causedProduction attended : Bool) : Bool :=
  causedProduction && (onlyProductionRequired || attended)

theorem a_person_required_only_to_produce_can_comply_without_attending :
    bnssSoleProductionComplied true true false = true ∧
      bnssSoleProductionComplied false true false = false ∧
      bnssSoleProductionComplied true false true = false := by decide

def bankingRecordsReferenceCarriesForward (compatibleWithNewAct : Bool) : Bool :=
  compatibleWithNewAct
def bnss94AppliesToThing (postalAuthorityCustody : Bool) : Bool := !postalAuthorityCustody

theorem the_banking_evidence_reference_bridge_and_the_postal_exception_have_separate_conditions :
    bankingRecordsReferenceCarriesForward true = true ∧
      bankingRecordsReferenceCarriesForward false = false ∧ bnss94AppliesToThing true = false :=
  by decide

def recoveryEntryCountsAsFilingDocument (entryDulyCertified : Bool) : Bool := entryDulyCertified
def recoverySpecialProofApplies (tribunalOrAppellateTribunal : Bool) : Bool := tribunalOrAppellateTribunal

theorem the_debt_recovery_filing_rule_and_tribunal_proof_rule_have_different_predicates :
    recoveryEntryCountsAsFilingDocument true = true ∧ recoveryEntryCountsAsFilingDocument false = false ∧
      recoverySpecialProofApplies true = true ∧ recoverySpecialProofApplies false = false := by decide

def recoveryJudicialProceedingOldPenalSections : List Nat := [193, 228, 196]
def recoveryOldProcedureComplaintSection : Nat := 195

theorem the_debt_tribunal_deeming_rules_name_separate_penal_and_procedural_addresses :
    recoveryJudicialProceedingOldPenalSections.contains 193 = true ∧
      recoveryJudicialProceedingOldPenalSections.contains 228 = true ∧
      recoveryJudicialProceedingOldPenalSections.contains 196 = true ∧
      recoveryOldProcedureComplaintSection = 195 := by decide

def corruptionBookInspection
    (empowered necessary coveredAccounts superintendent specialAuthorisation : Bool) : Bool :=
  empowered && necessary && coveredAccounts && (superintendent || specialAuthorisation)

theorem the_corruption_book_inspection_power_has_account_scope_and_rank_gates :
    corruptionBookInspection true true true false true = true ∧
      corruptionBookInspection true true true false false = false ∧
      corruptionBookInspection true true false true true = false := by decide

def bankerEvidenceInvestigativeOrder
    (coveredInquiry superintendent designatedOfficer : Bool) : Bool :=
  coveredInquiry && (superintendent || designatedOfficer)

theorem the_banking_evidence_act_has_a_distinct_investigation_order_rule :
    bankerEvidenceInvestigativeOrder true true false = true ∧
      bankerEvidenceInvestigativeOrder true false true = true ∧
      bankerEvidenceInvestigativeOrder false true true = false := by decide

def bankingEvidenceInstitutionCovered (statutoryDeeming notifiedExtension : Bool) : Bool :=
  statutoryDeeming || notifiedExtension

theorem a_legislative_deeming_clause_can_supply_banking_evidence_coverage_independently :
    bankingEvidenceInstitutionCovered true false = true ∧
      bankingEvidenceInstitutionCovered false true = true ∧
      bankingEvidenceInstitutionCovered false false = false := by decide

inductive DeemingScope where
  | bankingEvidence | generalBankLicensing
  deriving DecidableEq

def financialCorporationDeemingScope : DeemingScope := .bankingEvidence
def transferredCompanyDeemingScope : DeemingScope := .bankingEvidence

theorem the_finance_corporation_and_transfer_company_deeming_clauses_name_the_evidence_scope :
    financialCorporationDeemingScope = transferredCompanyDeemingScope ∧
      transferredCompanyDeemingScope ≠ .generalBankLicensing := by decide

def oldBankersBooksPrintedDate : Nat := 18901001
def originalBankersBooksAssentDate : Nat := 18911001

theorem the_older_bankers_books_printing_gives_a_different_year_for_assent :
    oldBankersBooksPrintedDate ≠ originalBankersBooksAssentDate := by decide

def nonpartyBankSpecialCause (doubt interrupted disobeyedOrder : Bool) : Bool :=
  doubt || interrupted || disobeyedOrder

theorem the_new_banking_evidence_act_specifies_three_special_cause_routes :
    nonpartyBankSpecialCause true false false = true ∧
      nonpartyBankSpecialCause false true false = true ∧
      nonpartyBankSpecialCause false false true = true ∧
      nonpartyBankSpecialCause false false false = false := by decide

def bankerEvidenceNoticeTimely (courtDirectsOtherwise : Bool) (clearDays bankHolidays : Nat) : Bool :=
  courtDirectsOtherwise || decide (3 ≤ clearDays - bankHolidays)

theorem the_default_banking_evidence_service_clock_excludes_bank_holidays :
    bankerEvidenceNoticeTimely false 4 1 = true ∧
      bankerEvidenceNoticeTimely false 3 1 = false ∧
      bankerEvidenceNoticeTimely true 3 1 = true := by decide

def bankerEvidenceOrderNeedsFurtherHearing
    (beforeExpiry offeredOriginals gaveNoticeToShowCause : Bool) : Bool :=
  beforeExpiry && (offeredOriginals || gaveNoticeToShowCause)

theorem a_timely_offer_or_show_cause_notice_triggers_a_hearing_before_further_enforcement :
    bankerEvidenceOrderNeedsFurtherHearing true true false = true ∧
      bankerEvidenceOrderNeedsFurtherHearing true false true = true ∧
      bankerEvidenceOrderNeedsFurtherHearing false true true = false := by decide

def bankRecordCostsCanBeAwardedAgainstBank (fault improperDelay causedExpense : Bool) : Bool :=
  (fault || improperDelay) && causedExpense

theorem costs_against_the_bank_can_follow_either_fault_or_improper_delay_causing_expense :
    bankRecordCostsCanBeAwardedAgainstBank true false true = true ∧
      bankRecordCostsCanBeAwardedAgainstBank false true true = true ∧
      bankRecordCostsCanBeAwardedAgainstBank true true false = false := by decide

def priorBankCertificateSaved (previousOperation underFormerAct : Bool) : Bool :=
  previousOperation && underFormerAct

theorem the_2026_repeal_preserves_the_previous_operation_of_covered_bank_certificates :
    priorBankCertificateSaved true true = true ∧
      priorBankCertificateSaved false true = false ∧ priorBankCertificateSaved true false = false := by
  decide

inductive ProofWeight where
  | primaFacie | unavailable
  deriving DecidableEq

def bankerBookEntryProofWeight (certifiedCopy otherwiseAdmissible : Bool) : ProofWeight :=
  if certifiedCopy && otherwiseAdmissible then .primaFacie else .unavailable

theorem a_certified_bank_entry_has_the_stated_prima_facie_role_subject_to_the_other_conditions :
    bankerBookEntryProofWeight true true = .primaFacie ∧
      bankerBookEntryProofWeight false true = .unavailable ∧
      bankerBookEntryProofWeight true false = .unavailable := by decide

def limitationReplacementAct : ActNumber := ⟨36, 1963⟩
def limitationFormerAct : ActNumber := ⟨9, 1908⟩
def limitationReplacementStart : Nat := 19640101

theorem the_new_limitation_act_has_a_separate_commencement_from_the_repealed_act_year :
    limitationFormerAct = ⟨9, 1908⟩ ∧ limitationReplacementAct = ⟨36, 1963⟩ ∧
      limitationReplacementStart = 19640101 := by decide

def specialLimitationUsesSection3 (localPeriodDiffers : Bool) : Bool := localPeriodDiffers
def generalLimitationAdjustmentApplies
    (localPeriodDiffers forumIsCourt expresslyExcluded separatelyImported : Bool) : Bool :=
  !expresslyExcluded && (separatelyImported || (localPeriodDiffers && forumIsCourt))

theorem special_periods_and_general_adjustments_have_distinct_application_conditions :
    specialLimitationUsesSection3 true = true ∧
      generalLimitationAdjustmentApplies true true false false = true ∧
      generalLimitationAdjustmentApplies true false false false = false ∧
      generalLimitationAdjustmentApplies true true true false = false ∧
      generalLimitationAdjustmentApplies false false false true = true := by decide

def expressOuterAppealCapAdmits (ordinaryDays addedDays elapsedDays : Nat) : Bool :=
  decide (elapsedDays ≤ ordinaryDays + addedDays)

theorem an_express_outer_appeal_limit_excludes_the_first_day_beyond_its_extension :
    expressOuterAppealCapAdmits 60 60 120 = true ∧
      expressOuterAppealCapAdmits 60 60 121 = false := by decide

def limitation31BlocksRevival (alreadyExpired : Bool) : Bool := alreadyExpired
def limitation31LeavesPendingUnaffected (institutedBeforeAndPending : Bool) : Bool :=
  institutedBeforeAndPending

theorem the_repeal_saving_distinguishes_expired_periods_and_pending_proceedings :
    limitation31BlocksRevival true = true ∧ limitation31LeavesPendingUnaffected true = true :=
  by decide

def modernSection5PermitsCondonation
    (appealOrApplication executionApplicationUnderOrderXXI sufficientCause : Bool) : Bool :=
  appealOrApplication && !executionApplicationUnderOrderXXI && sufficientCause

theorem the_modern_condonation_clause_excepts_order_xxi_and_requires_sufficient_cause :
    modernSection5PermitsCondonation true false true = true ∧
      modernSection5PermitsCondonation true true true = false ∧
      modernSection5PermitsCondonation true false false = false := by decide

def transitionalSuitYears (oldYearsRemaining priorYears newTotalYears : Nat) : Nat :=
  if 7 < oldYearsRemaining ∧ priorYears + 7 < newTotalYears then
    newTotalYears - priorYears
  else min 7 oldYearsRemaining

theorem the_shorter_suit_transition_can_follow_the_new_total_period_under_the_proviso :
    transitionalSuitYears 16 4 15 = 11 ∧ transitionalSuitYears 16 4 10 = 7 ∧
      transitionalSuitYears 5 4 8 = 5 := by decide

def transitionalAppealOrApplicationDays (oldDaysRemaining : Nat) : Nat :=
  min 90 oldDaysRemaining

theorem the_shorter_appeal_or_application_transition_uses_the_earlier_expiry :
    transitionalAppealOrApplicationDays 60 = 60 ∧ transitionalAppealOrApplicationDays 120 = 90 := by
  decide

def amended1908SpecialLawDefaultSections : List Nat := [4, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 22]
def modernSection29AdjustmentDefault (provision : Nat) : Bool :=
  decide (4 ≤ provision ∧ provision ≤ 21)

theorem section_five_is_treated_differently_in_the_two_default_special_law_lists :
    amended1908SpecialLawDefaultSections.contains 5 = false ∧
      modernSection29AdjustmentDefault 5 = true ∧ modernSection29AdjustmentDefault 22 = false :=
  by decide

def oldSection5CanReachAnApplication
    (review leaveToAppeal separatelyMadeApplicable : Bool) : Bool :=
  review || leaveToAppeal || separatelyMadeApplicable

theorem the_original_1908_condonation_text_names_review_leave_and_other_imported_applications :
    oldSection5CanReachAnApplication true false false = true ∧
      oldSection5CanReachAnApplication false true false = true ∧
      oldSection5CanReachAnApplication false false true = true ∧
      oldSection5CanReachAnApplication false false false = false := by decide

def coherentRepeatAppealSections : List Nat := [4, 5, 12, 14]
def rajasthanGeneralClosureRuleApplies (limitationActApplies : Bool) : Bool :=
  !limitationActApplies

theorem the_shared_four_section_formula_and_rajasthan_general_closure_rule_have_separate_scopes :
    coherentRepeatAppealSections.contains 4 = true ∧
      coherentRepeatAppealSections.contains 5 = true ∧
      coherentRepeatAppealSections.contains 12 = true ∧
      coherentRepeatAppealSections.contains 14 = true ∧
      rajasthanGeneralClosureRuleApplies true = false := by decide

def timeForCopyExcluded (requiredType requisiteTime : Bool) : Bool :=
  requiredType && requisiteTime
def timeInFormerProceedingExcluded
    (dueDiligence goodFaith sameRelief jurisdictionOrSimilarDefect : Bool) : Bool :=
  dueDiligence && goodFaith && sameRelief && jurisdictionOrSimilarDefect

theorem obtaining_a_copy_and_proceeding_in_a_defective_forum_use_different_exclusions :
    timeForCopyExcluded true true = true ∧ timeForCopyExcluded false true = false ∧
      timeInFormerProceedingExcluded true true true false = false ∧
      timeInFormerProceedingExcluded true true true true = true := by decide

def ajmerDeathLocatorAsPrinted : Nat := 17
def modernDeathBeforeAccrualLocator : Nat := 16
def modernFraudOrMistakeLocator : Nat := 17
def ajmerTenancyRepealYear : Nat := 1958

theorem the_ajmer_death_before_accrual_locator_and_modern_fraud_locator_reuse_the_same_number :
    ajmerDeathLocatorAsPrinted = modernFraudOrMistakeLocator ∧
      ajmerDeathLocatorAsPrinted ≠ modernDeathBeforeAccrualLocator ∧
      ajmerTenancyRepealYear < limitationReplacementAct.year := by decide

def ajmerFormerProceedingsImportedSubsection : Nat := 2
def ajmerDeathImportedSubsections : List Nat := [1, 2]

theorem the_ajmer_cross_reference_specifies_subsections_for_the_two_adjustments :
    ajmerFormerProceedingsImportedSubsection = 2 ∧
      ajmerDeathImportedSubsections.contains 1 = true ∧
      ajmerDeathImportedSubsections.contains 2 = true ∧
      ajmerDeathImportedSubsections.contains 3 = false := by decide

def formerEasementYears (governmentProperty : Bool) : Nat :=
  if governmentProperty then 60 else 20

def modernEasementYears (governmentProperty : Bool) : Nat :=
  if governmentProperty then 30 else 20

theorem the_two_limitation_acts_set_different_prescriptive_periods_for_government_property :
    formerEasementYears true = 60 ∧ modernEasementYears true = 30 ∧
      formerEasementYears false = modernEasementYears false := by decide

def rajasthanCompensableWaterRight (lostRight recognizedUnderNamedSources : Bool) : Bool :=
  lostRight && recognizedUnderNamedSources

def rajasthanPrescriptionBarApplies (waterOfIrrigationWork : Bool) : Bool :=
  waterOfIrrigationWork

theorem the_rajasthan_water_compensation_and_irrigation_work_rules_address_distinct_rights :
    rajasthanCompensableWaterRight true true = true ∧
      rajasthanCompensableWaterRight true false = false ∧
      rajasthanPrescriptionBarApplies true = true := by decide

def maharashtraRevenueAppealBaseDays : Nat := 60
def maharashtraTenancySpecialAppealMonths (isSelectedOrderAppeal : Bool) : Option Nat :=
  if isSelectedOrderAppeal then some 6 else none

theorem the_maharashtra_tenancy_rule_lists_a_sixty_day_clock_and_a_separate_six_month_saving :
    maharashtraRevenueAppealBaseDays = 60 ∧
      maharashtraTenancySpecialAppealMonths true = some 6 ∧
      maharashtraTenancySpecialAppealMonths false = none := by decide

def maharashtraPersonalInamsLimitationNumber : Nat := 4

theorem the_personal_inams_limitation_citation_prints_a_different_1908_act_number :
    maharashtraPersonalInamsLimitationNumber ≠ limitationFormerAct.number := by decide

def manipurCatalogueLimitationNumber : Nat := 5
def manipurPublishedLimitationNumber : Nat := 9
def manipurRevisionalBaseDays : Nat := 90

theorem the_manipur_catalogue_disagrees_with_the_published_limitation_number :
    manipurCatalogueLimitationNumber ≠ manipurPublishedLimitationNumber ∧
      manipurPublishedLimitationNumber = limitationFormerAct.number ∧
      manipurRevisionalBaseDays = 90 := by decide

def mergedStatesTransitionYears (localYearsRemaining : Nat) : Nat :=
  min 2 localYearsRemaining

theorem the_merged_states_shorter_limitation_saving_uses_the_first_of_two_expiries :
    mergedStatesTransitionYears 1 = 1 ∧ mergedStatesTransitionYears 8 = 2 := by decide

def highwaysReferenceWeeksFromCommunication : Nat := 6
def highwaysAdjustmentProvisions : List Nat := [5, 12, 14]

theorem maharashtra_highway_references_use_six_weeks_and_three_named_adjustments :
    highwaysReferenceWeeksFromCommunication = 6 ∧
      highwaysAdjustmentProvisions.contains 5 = true ∧
      highwaysAdjustmentProvisions.contains 12 = true ∧
      highwaysAdjustmentProvisions.contains 14 = true ∧
      highwaysAdjustmentProvisions.contains 4 = false := by decide

def debtReliefAppealStart (amendmentStart orderDate : Nat) : Nat := max amendmentStart orderDate
def debtReliefAppealDays : Nat := 60

theorem the_maharashtra_debt_relief_appeal_uses_the_later_start_in_the_stated_transition :
    debtReliefAppealStart 10 5 = 10 ∧ debtReliefAppealStart 10 15 = 15 ∧ debtReliefAppealDays = 60 :=
  by decide

def trustAssigneeTimeBarDisplaced
    (valuableConsideration registeredTrust immovableProperty recoveryOrAccount : Bool) : Bool :=
  valuableConsideration && registeredTrust && immovableProperty && recoveryOrAccount

theorem the_public_trust_assignee_rule_has_four_scope_conditions :
    trustAssigneeTimeBarDisplaced true true true true = true ∧
      trustAssigneeTimeBarDisplaced true true false true = false ∧
      trustAssigneeTimeBarDisplaced true false true true = false := by decide

def landRequisitionCopySubsection : Nat := 1
def landRequisitionAdjustmentSections : List Nat := [4, 5, 12]

theorem land_requisition_compensation_imports_only_subsection_one_of_section_twelve :
    landRequisitionCopySubsection = 1 ∧ landRequisitionAdjustmentSections.contains 12 = true ∧
      landRequisitionAdjustmentSections.contains 14 = false := by decide

def coOperativeClaimStart (deathOrCessationDay : Option Nat) : Option Nat :=
  deathOrCessationDay

theorem the_meghalaya_member_claim_has_a_death_or_cessation_start :
    coOperativeClaimStart (some 20) = some 20 ∧ coOperativeClaimStart none = none := by decide

def publicDemandsExcludedProvisions : List Nat := [6, 7, 8, 9]

theorem the_rajasthan_public_demands_law_expressly_excludes_the_four_disability_sections :
    publicDemandsExcludedProvisions.contains 6 = true ∧ publicDemandsExcludedProvisions.contains 7 = true ∧
      publicDemandsExcludedProvisions.contains 8 = true ∧ publicDemandsExcludedProvisions.contains 9 = true ∧
      publicDemandsExcludedProvisions.contains 5 = false := by decide

def wardsOrdinaryNoticeMonths : Nat := 6
def wardsForeignClaimantStartsOnReturn (absentAtNotice noticeReturn : Bool) : Bool :=
  absentAtNotice && noticeReturn

theorem the_court_of_wards_notice_period_has_a_distinct_return_to_india_rule :
    wardsOrdinaryNoticeMonths = 6 ∧ wardsForeignClaimantStartsOnReturn true true = true ∧
      wardsForeignClaimantStartsOnReturn false true = false := by decide

def wardsExecutionExclusionStart (publishedNotice decree : Nat) : Nat :=
  max publishedNotice decree

theorem a_later_decree_changes_the_start_of_the_court_of_wards_execution_exclusion :
    wardsExecutionExclusionStart 20 15 = 20 ∧ wardsExecutionExclusionStart 20 25 = 25 := by decide

def reliefExcludedDays (proceedingBarredByNotification : Bool) (notifiedDays : Nat) : Nat :=
  if proceedingBarredByNotification then notifiedDays else 0

theorem the_rajasthan_relief_undertaking_excludes_time_only_for_a_barred_proceeding :
    reliefExcludedDays true 40 = 40 ∧ reliefExcludedDays false 40 = 0 := by decide

def rajasthanElectricityBoardYears : Nat := 6
def upElectricityBoardYears : Nat := 6
def earlierBoardDuesPeriod (preConstitutionTransferredDues : Bool) : Option Nat :=
  if preConstitutionTransferredDues then some 149 else none

theorem the_two_electricity_recovery_laws_have_a_six_year_base_and_an_article_149_exception :
    rajasthanElectricityBoardYears = upElectricityBoardYears ∧
      upElectricityBoardYears = 6 ∧ earlierBoardDuesPeriod true = some 149 ∧
      earlierBoardDuesPeriod false = none := by decide

def upSlumLimitationSections : List Nat := [5, 12]
def upRequisitionLimitationSections : List Nat := [4, 5, 12]
def upMunicipalLimitationSections : List Nat := [5, 12, 14]

theorem three_uttar_pradesh_statutes_select_different_limitation_adjustments :
    upSlumLimitationSections.contains 4 = false ∧
      upRequisitionLimitationSections.contains 4 = true ∧
      upRequisitionLimitationSections.contains 14 = false ∧
      upMunicipalLimitationSections.contains 14 = true := by decide

def upMunicipalDefaultDays (anotherPeriodPrescribed : Bool) : Option Nat :=
  if anotherPeriodPrescribed then none else some 30

theorem the_uttar_pradesh_municipal_thirty_day_rule_is_a_default :
    upMunicipalDefaultDays false = some 30 ∧ upMunicipalDefaultDays true = none := by decide

def encumberedEstatesExcludedDays (collectorOrder specialJudgeDetermination : Nat) : Nat :=
  specialJudgeDetermination - collectorOrder

theorem the_encumbered_estates_debt_exclusion_uses_the_collector_and_special_judge_events :
    encumberedEstatesExcludedDays 20 65 = 45 ∧
      encumberedEstatesExcludedDays 20 20 = 0 := by decide

def soldierSetAsideClockStart (served : Bool) (decreeDay knowledgeDay : Nat) : Nat :=
  if served then decreeDay else knowledgeDay
def soldierSetAsideBaseDays : Nat := 90
def soldierExcludableTime (coveredService diedWhileServing : Bool)
    (serviceDays pendingIntimationDays : Nat) : Nat :=
  if coveredService then
    serviceDays + (if diedWhileServing then pendingIntimationDays else 0)
  else 0

theorem the_soldier_set_aside_and_service_exclusions_use_separate_start_and_service_facts :
    soldierSetAsideClockStart true 10 40 = 10 ∧ soldierSetAsideClockStart false 10 40 = 40 ∧
      soldierSetAsideBaseDays = 90 ∧ soldierExcludableTime true true 30 12 = 42 := by decide

def armsAppealAdmission (underGovernmentDirection timely sufficientCause : Bool) : Bool :=
  !underGovernmentDirection && (timely || sufficientCause)

theorem the_arms_appeal_timeliness_exception_is_separate_from_the_order_class_bar :
    armsAppealAdmission false false true = true ∧ armsAppealAdmission false false false = false ∧
      armsAppealAdmission true true true = false := by decide

def oldSmallCauseSection : Nat := 36
def actRepealingOldSmallCauseSection : ActNumber := ⟨9, 1908⟩

theorem the_small_cause_limitation_reference_describes_an_earlier_repeal :
    oldSmallCauseSection = 36 ∧ actRepealingOldSmallCauseSection = limitationFormerAct := by decide

end IndiaEvidenceLimitation
