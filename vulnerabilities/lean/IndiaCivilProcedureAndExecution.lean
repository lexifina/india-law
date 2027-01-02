/-!
# Civil procedure, service and decree execution

These theorems check consequences of specified facts and dated source premises.
The audit report sets out the assumptions for each named model.
-/

namespace IndiaCivilProcedureAndExecution

private def reformStatus (date : Nat) : Bool × Bool :=
  (decide (20251001 ≤ date), decide (20251220 ≤ date))

theorem the_postal_product_change_and_cpc_substitution_have_separate_dates :
    reformStatus 20250930 = (false, false) ∧
    reformStatus 20251104 = (true, false) ∧
    reformStatus 20251220 = (true, true) := by
  decide

private def postalAttributesSufficient (proofRequired registered proofOfDelivery : Bool) : Bool :=
  registered && (!proofRequired || proofOfDelivery)

theorem the_amended_postal_routes_require_different_service_attributes :
    postalAttributesSufficient false true false = true ∧
    postalAttributesSufficient true true false = false ∧
    postalAttributesSufficient true true true = true ∧
    postalAttributesSufficient true false true = false := by
  decide

private def generalPostalPresumption
    (properAddress prepaid registered contraryIntention rebutted : Bool) : Bool :=
  properAddress && prepaid && registered && !contraryIntention && !rebutted

theorem the_general_postal_presumption_depends_on_the_booking_and_rebuttal_conditions :
    generalPostalPresumption true true true false false = true ∧
    generalPostalPresumption false true true false false = false ∧
    generalPostalPresumption true true true true false = false ∧
    generalPostalPresumption true true true false true = false := by
  decide

private def caveatServiceDuties (lodged applicationFiled caveatorServed : Bool) :
    Bool × Bool × Bool :=
  (lodged, lodged && applicationFiled, lodged && caveatorServed)

theorem serving_the_caveat_and_serving_notice_of_the_application_are_separate_steps :
    caveatServiceDuties true false false = (true, false, false) ∧
    caveatServiceDuties true true false = (true, true, false) ∧
    caveatServiceDuties true true true = (true, true, true) := by
  decide

private def caveatActive (daysFromLodging : Nat) (timelyApplication : Bool) : Bool :=
  decide (daysFromLodging ≤ 90) || timelyApplication

theorem a_timely_application_changes_the_ninety_day_caveat_expiry_result :
    caveatActive 90 false = true ∧ caveatActive 91 false = false ∧
    caveatActive 91 true = true := by
  decide

private def authorisedSummonsRoute (postal postalConditions authorisedAlternative : Bool) : Bool :=
  if postal then postalConditions else authorisedAlternative

theorem approved_nonpostal_summons_routes_have_their_own_authorization_conditions :
    authorisedSummonsRoute true true false = true ∧
    authorisedSummonsRoute true false true = false ∧
    authorisedSummonsRoute false false true = true ∧
    authorisedSummonsRoute false true false = false := by
  decide

private def bypassRule21 (outside courtDirects authorisedMode excludedBefore amended : Bool) :
    Bool :=
  outside && courtDirects && authorisedMode && (amended || !excludedBefore)

theorem the_outside_jurisdiction_shortcut_retains_the_court_direction_condition :
    bypassRule21 true true true true false = false ∧
    bypassRule21 true true true true true = true ∧
    bypassRule21 true false true true true = false := by
  decide

private inductive ReturnRecord where
  | signedReceipt
  | qualifyingRefusal
  | otherReturn

private def mainSummonsDeclaration : ReturnRecord → Bool
  | .signedReceipt => true
  | .qualifyingRefusal => true
  | .otherReturn => false

theorem the_summons_rule_distinguishes_signed_receipt_refusal_and_other_returns :
    mainSummonsDeclaration .signedReceipt = true ∧
    mainSummonsDeclaration .qualifyingRefusal = true ∧
    mainSummonsDeclaration .otherReturn = false := by
  decide

private def absentDeliveryEvidenceRule (issueDay today : Nat) (dulySent evidenceMissing : Bool) :
    Bool :=
  dulySent && evidenceMissing && decide (issueDay + 30 ≤ today)

theorem the_missing_delivery_proof_clock_runs_from_summons_issue :
    absentDeliveryEvidenceRule 3 33 true true = true ∧
    absentDeliveryEvidenceRule 8 33 true true = false ∧
    absentDeliveryEvidenceRule 3 33 false true = false := by
  decide

private def newspaperSubstitutionConditions (courtOrder daily localCirculation : Bool) : Bool :=
  courtOrder && daily && localCirculation

theorem the_newspaper_substituted_service_route_requires_both_authority_and_local_circulation :
    newspaperSubstitutionConditions true true true = true ∧
    newspaperSubstitutionConditions false true true = false ∧
    newspaperSubstitutionConditions true true false = false := by
  decide

private def article123Start (dulyServed substituted : Bool) (decree knowledge : Nat) : Nat :=
  if dulyServed && !substituted then decree else knowledge

theorem substituted_service_can_satisfy_the_service_rule_and_still_use_the_knowledge_date :
    article123Start true true 4 19 = 19 ∧
    article123Start true false 4 19 = 4 ∧
    article123Start false false 4 19 = 19 := by
  decide

private def irregularityOnlyBar (actualHearingNotice enoughTime : Bool) : Bool :=
  actualHearingNotice && enoughTime

theorem the_irregular_service_proviso_requires_both_notice_and_sufficient_time :
    irregularityOnlyBar true true = true ∧ irregularityOnlyBar true false = false ∧
    irregularityOnlyBar false true = false := by
  decide

private inductive ExParteAppealRecord where
  | noDisposedAppeal
  | withdrawn
  | disposedOtherwise

private def rule13BarFromAppeal : ExParteAppealRecord → Bool
  | .noDisposedAppeal => false
  | .withdrawn => false
  | .disposedOtherwise => true

theorem withdrawal_and_other_disposal_have_different_effects_on_the_ex_parte_application :
    rule13BarFromAppeal .withdrawn = false ∧
    rule13BarFromAppeal .disposedOtherwise = true ∧
    rule13BarFromAppeal .noDisposedAppeal = false := by
  decide

private def earlierDelhiPostalLabels : List String := ["Speed Post", "Regd. AD"]
private def amendedCentralPostalLabel : String :=
  "Speed Post with registration and proof of delivery"

theorem the_earlier_delhi_summons_labels_do_not_encode_the_amended_central_postal_attributes :
    earlierDelhiPostalLabels.contains "Regd. AD" = true ∧
    earlierDelhiPostalLabels.contains amendedCentralPostalLabel = false := by
  decide

private def formCommercialActReference : Nat := 6
private def commercialCpcAmendmentSource : Nat := 16
private def commercialCourtJurisdictionSource : Nat := 6

theorem the_delhi_summons_points_to_jurisdiction_instead_of_the_cpc_amendment_provision :
    formCommercialActReference = commercialCourtJurisdictionSource ∧
    formCommercialActReference ≠ commercialCpcAmendmentSource := by
  decide

private def delhiCommercialClocks
    (receipt inspectionApplication inspectionDone : Nat) : Bool × Nat × Nat :=
  let timelyRequest := decide (inspectionApplication ≤ receipt + 7)
  let completeService := if timelyRequest then inspectionDone else receipt
  (timelyRequest, completeService + 30, completeService + 120)

theorem the_delhi_inspection_route_uses_receipt_and_completed_service_for_different_clocks :
    delhiCommercialClocks 10 17 22 = (true, 52, 142) ∧
    delhiCommercialClocks 10 18 22 = (false, 40, 130) := by
  decide

private structure InjunctionPacket where
  reasons : Bool
  dispatchedImmediately : Bool
  application : Bool
  affidavit : Bool
  plaint : Bool
  reliedDocuments : Bool

private def injunctionPacketMeetsTest (packet : InjunctionPacket) : Bool :=
  packet.reasons && packet.dispatchedImmediately && packet.application &&
    packet.affidavit && packet.plaint && packet.reliedDocuments

theorem the_ex_parte_injunction_packet_requires_the_reasons_and_all_named_material :
    injunctionPacketMeetsTest ⟨true, true, true, true, true, true⟩ = true ∧
    injunctionPacketMeetsTest ⟨true, true, true, true, false, true⟩ = false ∧
    injunctionPacketMeetsTest ⟨false, true, true, true, true, true⟩ = false := by
  decide

private def injunctionClocks (daysFromGrant : Nat) : Bool × Bool :=
  (decide (daysFromGrant ≤ 1), decide (daysFromGrant ≤ 30))

theorem the_dispatch_affidavit_and_injunction_disposal_have_different_deadlines :
    injunctionClocks 1 = (true, true) ∧ injunctionClocks 2 = (false, true) ∧
    injunctionClocks 31 = (false, false) := by
  decide

private def mandatoryServerExamination (verifiedReturn : Bool) : Bool :=
  !verifiedReturn

theorem verification_of_the_affixture_return_changes_the_examination_requirement :
    mandatoryServerExamination false = true ∧ mandatoryServerExamination true = false := by
  decide

private inductive PaymentRoute where
  | depositRoute
  | directPayment
  | orderedRoute

private def separatePaymentNoticeRequired : PaymentRoute → Bool
  | .depositRoute => true
  | .directPayment => false
  | .orderedRoute => true

private def paymentNoticeRoute (throughCourt registered proofOfDelivery : Bool) : Bool :=
  throughCourt || (registered && proofOfDelivery)

theorem the_payment_and_the_amended_direct_notice_are_distinct_execution_steps :
    separatePaymentNoticeRequired .depositRoute = true ∧
    separatePaymentNoticeRequired .directPayment = false ∧
    separatePaymentNoticeRequired .orderedRoute = true ∧
    paymentNoticeRoute true false false = true ∧
    paymentNoticeRoute false true false = false := by
  decide

private def interestEnd (route : PaymentRoute) (payment serviceOfNotice : Nat) : Nat :=
  match route with
  | .depositRoute => serviceOfNotice
  | .directPayment => payment
  | .orderedRoute => serviceOfNotice

theorem interest_cessation_depends_on_service_for_the_notified_routes :
    interestEnd .depositRoute 4 9 = 9 ∧ interestEnd .directPayment 4 9 = 4 ∧
    interestEnd .orderedRoute 4 9 = 9 := by
  decide

private def outOfCourtPaymentCheck (recorded : Bool) (payment application : Nat) : Bool × Bool :=
  (recorded, decide (application ≤ payment + 30))

theorem the_payment_record_and_its_recording_deadline_are_independent_inputs :
    outOfCourtPaymentCheck false 4 24 = (false, true) ∧
    outOfCourtPaymentCheck true 4 34 = (true, true) ∧
    outOfCourtPaymentCheck true 4 35 = (true, false) := by
  decide

private def executionCourtAllocation (partyOrRepresentative executionQuestion : Bool) : Bool :=
  partyOrRepresentative && executionQuestion

theorem section47_uses_both_the_participant_and_the_execution_issue :
    executionCourtAllocation true true = true ∧
    executionCourtAllocation false true = false ∧
    executionCourtAllocation true false = false := by
  decide

private def moneyDecreeDetentionConditions
    (opportunity reasonsOnListedGround woman : Bool) : Bool :=
  opportunity && reasonsOnListedGround && !woman

theorem money_decree_detention_requires_its_procedural_and_status_conditions :
    moneyDecreeDetentionConditions true true false = true ∧
    moneyDecreeDetentionConditions false true false = false ∧
    moneyDecreeDetentionConditions true false false = false ∧
    moneyDecreeDetentionConditions true true true = false := by
  decide

private def salaryAmountPermitted (salary amount : Nat) (maintenance : Bool) : Bool :=
  decide (3 * amount ≤ if maintenance then 2 * salary else salary - 1000)

private def finallyExemptForThisDecree (months : Nat) (sameDecree : Bool) : Bool :=
  sameDecree && decide (24 ≤ months)

theorem salary_attachment_limits_depend_on_decree_type_and_repeated_attachment :
    salaryAmountPermitted 4000 2000 false = false ∧
    salaryAmountPermitted 4000 2000 true = true ∧
    finallyExemptForThisDecree 24 true = true ∧
    finallyExemptForThisDecree 24 false = false := by
  decide

private def reciprocatingDecreeRecordComplete
    (certifiedCopy satisfactionCertificate : Bool) : Bool :=
  certifiedCopy && satisfactionCertificate

theorem the_reciprocating_decree_copy_and_satisfaction_certificate_are_separate_records :
    reciprocatingDecreeRecordComplete true false = false ∧
    reciprocatingDecreeRecordComplete false true = false ∧
    reciprocatingDecreeRecordComplete true true = true := by
  decide

private def rule22Notice
    (elapsedYears : Nat) (representative section44A : Bool) : Bool :=
  decide (2 < elapsedYears) || representative || section44A

theorem order21_notice_can_be_required_before_the_two_year_trigger :
    rule22Notice 1 false false = false ∧ rule22Notice 1 true false = true ∧
    rule22Notice 1 false true = true ∧ rule22Notice 3 false false = true := by
  decide

private structure StayRecord where
  appealFiled : Bool
  operativeStay : Bool

private def executionStayed (record : StayRecord) : Bool :=
  record.operativeStay

theorem a_filed_appeal_does_not_supply_a_stay_and_an_actual_order_does :
    executionStayed ⟨true, false⟩ = false ∧ executionStayed ⟨true, true⟩ = true := by
  decide

private def possessionDelivery (boundRefusing entitledOccupant : Bool) : Option Nat :=
  if entitledOccupant then some 36
  else if boundRefusing then some 35
  else none

theorem the_possession_route_depends_on_the_occupants_relation_to_the_decree :
    possessionDelivery true false = some 35 ∧ possessionDelivery false true = some 36 := by
  decide

private def saleAfterInjunctionAttachment
    (monthsAttached : Nat) (nonObedience application : Bool) : Bool :=
  decide (6 ≤ monthsAttached) && nonObedience && application

theorem injunction_attachment_sale_depends_on_duration_disobedience_and_application :
    saleAfterInjunctionAttachment 6 true true = true ∧
    saleAfterInjunctionAttachment 5 true true = false ∧
    saleAfterInjunctionAttachment 6 false true = false ∧
    saleAfterInjunctionAttachment 6 true false = false := by
  decide

private inductive DecreeCategory where
  | mandatoryInjunction
  | ordinary
  | perpetualInjunction

private def executionLimitYears : DecreeCategory → Option Nat
  | .mandatoryInjunction => some 3
  | .ordinary => some 12
  | .perpetualInjunction => none

theorem the_execution_limitation_period_branches_by_the_kind_of_decree :
    executionLimitYears .mandatoryInjunction = some 3 ∧
    executionLimitYears .ordinary = some 12 ∧
    executionLimitYears .perpetualInjunction = none := by
  decide

private def section5CanApply (order21 sufficientCause : Bool) : Bool :=
  !order21 && sufficientCause

theorem section5_excludes_an_order21_application_even_if_cause_is_assumed :
    section5CanApply false true = true ∧ section5CanApply true true = false := by
  decide

private def rule89Conditions (depositSatisfied pendingRule90 withdrawn : Bool) : Bool :=
  depositSatisfied && (!pendingRule90 || withdrawn)

theorem the_sale_deposit_route_requires_the_deposit_and_withdrawal_of_the_competing_application :
    rule89Conditions true false false = true ∧ rule89Conditions true true false = false ∧
    rule89Conditions true true true = true ∧ rule89Conditions false true true = false := by
  decide

private def saleChallengeDepositPath
    (filingDay depositDay : Nat) (fullDeposit clericalShortfall courtCureTimely : Bool) :
    Bool :=
  decide (filingDay ≤ 60) && decide (depositDay ≤ 60) &&
    (fullDeposit || (clericalShortfall && courtCureTimely))

theorem a_timely_sale_application_does_not_replace_the_deposit_and_its_limited_cure :
    saleChallengeDepositPath 44 60 true false false = true ∧
    saleChallengeDepositPath 44 61 true false false = false ∧
    saleChallengeDepositPath 44 60 false true true = true ∧
    saleChallengeDepositPath 44 60 false true false = false := by
  decide

private def rule90Conditions (materialDefect injuryCaused availableBeforeProclamation : Bool) :
    Bool :=
  materialDefect && injuryCaused && !availableBeforeProclamation

theorem the_rule90_model_requires_defect_causal_injury_and_the_preserved_ground :
    rule90Conditions true true false = true ∧ rule90Conditions true false false = false ∧
    rule90Conditions false true false = false ∧ rule90Conditions true true true = false := by
  decide

private def purchaseMoneyTiming (immediate : Bool) (price deposit balanceDay : Nat) :
    Bool × Bool :=
  (immediate && decide (price ≤ 4 * deposit), decide (balanceDay ≤ 15))

theorem the_initial_auction_deposit_does_not_share_the_balance_payment_window :
    purchaseMoneyTiming true 8000 2000 15 = (true, true) ∧
    purchaseMoneyTiming false 8000 2000 15 = (false, true) ∧
    purchaseMoneyTiming true 8000 2000 16 = (true, false) := by
  decide

private def titleVestingDate (absolute : Bool) (saleDay : Nat) : Option Nat :=
  if absolute then some saleDay else none

theorem the_title_relation_back_rule_is_conditional_on_the_sale_becoming_absolute :
    titleVestingDate false 10 = none ∧ titleVestingDate true 10 = some 10 := by
  decide

private def confirmedSaleDateFields (saleDay absoluteDay : Nat) : Nat × Nat :=
  (absoluteDay, saleDay)

theorem sale_certificate_date_and_relation_back_date_can_differ :
    confirmedSaleDateFields 10 30 = (30, 10) := by
  decide

private inductive PossessionApplication where
  | holderFacingResistance
  | coveredDispossessedPerson

private def possessionApplicationRule : PossessionApplication → Nat
  | .holderFacingResistance => 97
  | .coveredDispossessedPerson => 99

theorem obstruction_and_dispossession_select_different_execution_applications :
    possessionApplicationRule .holderFacingResistance = 97 ∧
    possessionApplicationRule .coveredDispossessedPerson = 99 := by
  decide

private def rule102Exception (fromJudgmentDebtor : Bool) (institution transfer : Nat) :
    Bool :=
  fromJudgmentDebtor && decide (institution < transfer)

theorem the_rule102_exception_depends_on_the_transferor_and_timing :
    rule102Exception true 10 12 = true ∧ rule102Exception false 10 12 = false ∧
    rule102Exception true 10 8 = false := by
  decide

private def restitutionRoute (qualifyingChange reliefWithinSection : Bool) : Option String :=
  if qualifyingChange && reliefWithinSection then some "statutory application" else none

theorem restitution_requires_a_qualifying_change_and_has_its_own_application_route :
    restitutionRoute true true = some "statutory application" ∧
    restitutionRoute false true = none := by
  decide

private def rule41Routes (moneyDecree onApplication : Bool) (unsatisfiedDays : Nat) :
    Bool × Bool :=
  (moneyDecree && onApplication, moneyDecree && onApplication && decide (30 ≤ unsatisfiedDays))

theorem the_asset_affidavit_and_oral_examination_have_distinct_statutory_conditions :
    rule41Routes true true 29 = (true, false) ∧ rule41Routes true true 30 = (true, true) ∧
    rule41Routes true false 31 = (false, false) := by
  decide

private def executionTargetMet (elapsedMonths : Nat) (writtenReasons : Bool) : Bool :=
  decide (elapsedMonths ≤ 6) || writtenReasons

theorem the_execution_disposal_target_uses_filing_and_written_reasons :
    executionTargetMet 6 false = true ∧ executionTargetMet 7 false = false ∧
    executionTargetMet 7 true = true := by
  decide

private def assetAffidavitInCode : String × String := ("16A", "E")
private def assetAffidavitInOctoberOrder : String × String := ("16A", "C")
private def assetAffidavitInUttarakhandNotice : String × String := ("16A", "C")

theorem the_execution_affidavit_form_matches_by_number_but_differs_by_appendix :
    assetAffidavitInCode.1 = assetAffidavitInOctoberOrder.1 ∧
    assetAffidavitInCode.2 ≠ assetAffidavitInOctoberOrder.2 ∧
    assetAffidavitInUttarakhandNotice = assetAffidavitInOctoberOrder := by
  decide

private def districtExecutionResponsibilities : String × String :=
  ("District Execution Cell", "Executing Court")

theorem the_cell_plan_does_not_itself_supply_the_executing_courts_order :
    districtExecutionResponsibilities.1 = "District Execution Cell" ∧
    districtExecutionResponsibilities.2 = "Executing Court" ∧
    districtExecutionResponsibilities.1 ≠ districtExecutionResponsibilities.2 := by
  decide

private def meghalayaOpeningDate : Nat := 20251015
private def meghalayaNamedEnclosure : Nat := 20261015
private def signedExecutionDirection : Nat := 20261015

theorem the_meghalaya_opening_date_differs_from_the_district_cell_direction_date :
    meghalayaOpeningDate ≠ signedExecutionDirection ∧
    meghalayaNamedEnclosure = signedExecutionDirection := by
  decide

private def meghalayaPlanOnTime (receipt planDay : Nat) (extension grantedCause : Bool) : Bool :=
  decide (planDay ≤ receipt + 15 + if extension && grantedCause then 15 else 0)

theorem the_meghalaya_plan_clock_starts_at_receipt_and_requires_court_extension :
    meghalayaPlanOnTime 5 20 false false = true ∧
    meghalayaPlanOnTime 5 21 false true = false ∧
    meghalayaPlanOnTime 5 35 true true = true ∧
    meghalayaPlanOnTime 5 36 true true = false := by
  decide

private def commercialWrittenStatementAllowed
    (served filed : Nat) (extensionConditionsMet : Bool) : Bool :=
  decide (filed ≤ served + 30) ||
    (extensionConditionsMet && decide (filed ≤ served + 120))

theorem the_commercial_written_statement_outer_limit_is_measured_from_service :
    commercialWrittenStatementAllowed 20 50 false = true ∧
    commercialWrittenStatementAllowed 20 51 false = false ∧
    commercialWrittenStatementAllowed 20 140 true = true ∧
    commercialWrittenStatementAllowed 20 141 true = false := by
  decide

private def commercialDocumentTreatment (relevant controlled privilege omitted leave : Bool) :
    Bool × Bool :=
  (relevant && controlled && !privilege, !omitted || leave)

theorem commercial_disclosure_and_later_reliance_use_different_conditions :
    commercialDocumentTreatment true true false true false = (true, false) ∧
    commercialDocumentTreatment true true false true true = (true, true) ∧
    commercialDocumentTreatment true true true true false = (false, false) := by
  decide

private def summaryJudgmentWindow (served issuesFramed filedUnderOrder37 : Bool) : Bool :=
  served && !issuesFramed && !filedUnderOrder37

theorem commercial_summary_judgment_has_service_issues_and_original_filing_gates :
    summaryJudgmentWindow true false false = true ∧
    summaryJudgmentWindow false false false = false ∧
    summaryJudgmentWindow true true false = false ∧
    summaryJudgmentWindow true false true = false := by
  decide

private def commercialMediationResponse (institution : Nat) (pending eligibleEarlierReferral : Bool) :
    Option String :=
  if 20220820 ≤ institution then some "rejection"
  else if pending && eligibleEarlierReferral then some "earlier pending referral"
  else none

theorem the_preinstitution_mediation_check_depends_on_the_suit_date_and_status :
    commercialMediationResponse 20220820 true false = some "rejection" ∧
    commercialMediationResponse 20220819 true true = some "earlier pending referral" ∧
    commercialMediationResponse 20220819 false true = none := by
  decide

private structure UrgencyRecord where
  urgentReliefContemplable : Bool
  interimReliefGranted : Bool

private def section12aUrgencyException (record : UrgencyRecord) : Bool :=
  record.urgentReliefContemplable

theorem the_urgent_relief_threshold_and_the_final_interim_result_are_separate_facts :
    section12aUrgencyException ⟨true, false⟩ = true ∧
    section12aUrgencyException ⟨true, true⟩ = true ∧
    section12aUrgencyException ⟨false, false⟩ = false := by
  decide

private def commercialAppealMeetsGates (appealableOrder : Bool) (days : Nat) : Bool :=
  appealableOrder && decide (days ≤ 60)

theorem the_commercial_appeal_has_independent_order_type_and_filing_time_gates :
    commercialAppealMeetsGates true 60 = true ∧
    commercialAppealMeetsGates false 20 = false ∧
    commercialAppealMeetsGates true 61 = false := by
  decide

private def criminalRevisionLocatorInArticle131 : Nat := 1898
private def criminalCodeRepealLinks : List (Nat × Nat) := [(1898, 1973), (1973, 2023)]

theorem the_revision_limitation_entry_retains_the_first_of_two_repealed_codes :
    criminalRevisionLocatorInArticle131 = 1898 ∧
    criminalCodeRepealLinks.contains (criminalRevisionLocatorInArticle131, 1973) = true ∧
    criminalCodeRepealLinks.contains (1973, 2023) = true ∧
    criminalRevisionLocatorInArticle131 ≠ 2023 := by
  decide

end IndiaCivilProcedureAndExecution
