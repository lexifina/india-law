/-!
# Succession, wills and probate

These theorems check the consequences of sourced text, stated legal conditions
and illustrative facts. The assumptions for each theorem are described in
SUCCESSION-AND-PROBATE-AUDIT.md.
-/

namespace IndiaSuccessionAndProbate

private def printedExemptionTargets : List Nat := [212, 213, 215]
private def enactedExemptionTargets : List Nat :=
  printedExemptionTargets.filter (· != 213)

theorem the_printed_exemption_list_retains_the_deleted_section213_target :
    printedExemptionTargets.contains 213 = true ∧
    enactedExemptionTargets.contains 213 = false ∧
    enactedExemptionTargets.contains 212 = true := by
  decide

private def certificateRestriction (amended letters212 probate213 indianChristian : Bool) :
    Bool :=
  (letters212 || (!amended && probate213)) && !indianChristian

private def enactedSecondScheduleAuthority : Nat := 3
private def printedClause370bOmissionAuthority : Nat := 2

theorem the_certificate_gate_after_2025_uses_section212_and_its_surviving_exception :
    certificateRestriction false false true false = true ∧
    certificateRestriction true false true false = false ∧
    certificateRestriction true true false false = true ∧
    certificateRestriction true true false true = false ∧
    enactedSecondScheduleAuthority ≠ printedClause370bOmissionAuthority := by
  decide

private def formerProbateBarApplies (date : Nat) (coveredClass : Bool) : Bool :=
  decide (date < 20251220) && coveredClass

theorem the_former_probate_bar_depends_on_the_legal_version_and_will_class :
    formerProbateBarApplies 20251219 true = true ∧
    formerProbateBarApplies 20251219 false = false ∧
    formerProbateBarApplies 20251220 true = false := by
  decide

private def successionTerritoryRecord : Bool × Bool := (false, true)

theorem the_succession_definition_still_differs_from_the_whole_act_extension :
    successionTerritoryRecord.1 = false ∧ successionTerritoryRecord.2 = true ∧
    successionTerritoryRecord.1 ≠ successionTerritoryRecord.2 := by
  decide

private def omissionGazetteAct : Nat × Nat := (2025, 37)
private def omissionQuotedAct : Nat × Nat := (2025, 39)
private def principalSuccessionAct : Nat × Nat := (1925, 39)

theorem the_reproduced_omission_citation_has_the_wrong_amending_act_number :
    omissionQuotedAct ≠ omissionGazetteAct ∧
    omissionQuotedAct.2 = principalSuccessionAct.2 ∧
    omissionQuotedAct.1 ≠ principalSuccessionAct.1 := by
  decide

private def chopraDisposition : Bool × Bool := (true, false)

theorem the_chopra_revision_leaves_further_proceedings_and_title_distinct :
    chopraDisposition.1 = true ∧ chopraDisposition.2 = false := by
  decide

private inductive RecoveryStage where
  | filing
  | decree
  | execution

private def debtRecoveryDocumentCondition (stage : RecoveryStage) (coveredDebt listedDoc : Bool) :
    Bool :=
  match stage with
  | .filing => true
  | .decree | .execution => !coveredDebt || listedDoc

theorem the_debt_recovery_document_gate_applies_at_decree_and_execution :
    debtRecoveryDocumentCondition .filing true false = true ∧
    debtRecoveryDocumentCondition .decree true false = false ∧
    debtRecoveryDocumentCondition .execution true false = false ∧
    debtRecoveryDocumentCondition .execution true true = true ∧
    debtRecoveryDocumentCondition .decree false false = true := by
  decide

private def printedCertificates : Nat × List Nat := (1913, [31, 32])
private def successorCertificates : Nat × List Nat := (1963, [29, 30])

private def resolvedCertificateReference (reenacted contraryIntention : Bool) :
    Nat × List Nat :=
  if reenacted && !contraryIntention then successorCertificates else printedCertificates

theorem the_certificate_reference_requires_a_successor_mapping_when_section8_applies :
    printedCertificates ≠ successorCertificates ∧
    resolvedCertificateReference true false = successorCertificates ∧
    resolvedCertificateReference true true = printedCertificates := by
  decide

private def commissionAct : Nat × Nat := (1913, 3)
private def savingAct : Nat × Nat := (1913, 3)
private def repealedAdministratorGeneralAct : Nat × Nat := (1913, 3)

theorem both_older_administrator_general_references_point_to_the_repealed_act :
    commissionAct = repealedAdministratorGeneralAct ∧
    savingAct = repealedAdministratorGeneralAct := by
  decide

private def partIIChoice (applies immovable : Bool) : Option String :=
  if applies then some (if immovable then "property location" else "domicile at death")
  else none

theorem the_part_ii_gate_precedes_the_property_specific_choice_of_law :
    partIIChoice false true = none ∧
    partIIChoice true true = some "property location" ∧
    partIIChoice true false = some "domicile at death" := by
  decide

private def marriageRevokes (section57 qualifyingAppointment : Bool) : Bool :=
  !section57 && !qualifyingAppointment

theorem marriage_has_a_different_revocation_effect_when_section57_applies :
    marriageRevokes false false = true ∧
    marriageRevokes true false = false ∧
    marriageRevokes false true = false := by
  decide

private structure Attestation where
  sawOrAcknowledged : Bool
  signedInTestatorPresence : Bool

private def meetsWitnessConditions (witness : Attestation) : Bool :=
  witness.sawOrAcknowledged && witness.signedInTestatorPresence

private def executionWitnessCondition (attestations : List Attestation) : Bool :=
  decide (2 ≤ (attestations.filter meetsWitnessConditions).length)

theorem separate_attestations_can_meet_the_unprivileged_will_rule :
    executionWitnessCondition [⟨true, true⟩, ⟨true, true⟩] = true ∧
    executionWitnessCondition [⟨true, true⟩, ⟨true, false⟩] = false ∧
    executionWitnessCondition [⟨true, true⟩] = false := by
  decide

private def registeredDocumentShortcut (isWill registered executionDenied : Bool) : Bool :=
  !isWill && registered && !executionDenied

theorem registering_a_will_does_not_activate_the_registered_document_evidence_shortcut :
    registeredDocumentShortcut true true false = false ∧
    registeredDocumentShortcut false true false = true ∧
    registeredDocumentShortcut false true true = false := by
  decide

private inductive WitnessStatus where
  | unavailable
  | deniesExecution
  | forgetsExecution

private def evidenceRoute : WitnessStatus → Nat
  | .unavailable => 68
  | .deniesExecution | .forgetsExecution => 70

theorem an_unavailable_attesting_witness_and_an_adverse_witness_have_distinct_evidence_routes :
    evidenceRoute .unavailable = 68 ∧
    evidenceRoute .deniesExecution = 70 ∧
    evidenceRoute .forgetsExecution = 70 := by
  decide

private structure EvidenceRecord where
  willDate : Nat
  pendingImmediatelyBeforeCommencement : Bool

private def usingOldEvidenceAct (record : EvidenceRecord) : Bool :=
  record.pendingImmediatelyBeforeCommencement

theorem the_evidence_saving_uses_pendency_at_commencement :
    usingOldEvidenceAct ⟨20230517, true⟩ = true ∧
    usingOldEvidenceAct ⟨20230517, false⟩ = false := by
  decide

private def oralPrivilegedWillContinues (initiallyQualified monthExpired aliveAtExpiry : Bool) :
    Bool :=
  initiallyQualified && !(monthExpired && aliveAtExpiry)

theorem a_privileged_oral_will_has_a_distinct_post_service_expiry :
    oralPrivilegedWillContinues true false true = true ∧
    oralPrivilegedWillContinues true true true = false ∧
    oralPrivilegedWillContinues true true false = true := by
  decide

private def revokedByDestruction (destroyed intent authorisedPresence : Bool) : Bool :=
  destroyed && intent && authorisedPresence

private def effectiveVisibleAlteration (executedAsRequired : Bool) : Bool :=
  executedAsRequired

theorem intentional_revocation_and_an_unattested_visible_alteration_use_distinct_tests :
    revokedByDestruction true true true = true ∧
    revokedByDestruction true false true = false ∧
    effectiveVisibleAlteration false = false ∧
    effectiveVisibleAlteration true = true := by
  decide

private def probateJudgmentEffect (competent final absolute : Bool) : Bool :=
  competent && final && absolute

theorem a_final_competent_probate_order_and_a_procedural_order_have_different_effects :
    probateJudgmentEffect true true true = true ∧
    probateJudgmentEffect true false true = false ∧
    probateJudgmentEffect true true false = false := by
  decide

private def unknownHeirProcedure (statement nativePublication likelyPublication : Bool) : Bool :=
  statement || nativePublication || likelyPublication

theorem unknown_heir_whereabouts_can_be_addressed_by_the_notice_alternatives :
    unknownHeirProcedure true false false = true ∧
    unknownHeirProcedure false true false = true ∧
    unknownHeirProcedure false false true = true ∧
    unknownHeirProcedure false false false = false := by
  decide

private def coveredLeaseMeetsLeaveCondition (years : Nat) (courtLeave : Bool) : Bool :=
  decide (years ≤ 5) || courtLeave

theorem a_covered_administrator_needs_leave_for_the_specified_long_lease :
    coveredLeaseMeetsLeaveCondition 5 false = true ∧
    coveredLeaseMeetsLeaveCondition 6 false = false ∧
    coveredLeaseMeetsLeaveCondition 6 true = true := by
  decide

private def possibleTestamentaryGrant (executorExists residuaryEligible : Bool) : Option String :=
  if executorExists then some "probate"
  else if residuaryEligible then some "letters with will annexed"
  else none

theorem a_residuary_legatee_without_an_executor_can_have_a_different_grant :
    possibleTestamentaryGrant true false = some "probate" ∧
    possibleTestamentaryGrant false true = some "letters with will annexed" := by
  decide

private def lettersEffects (grantIssued intermediateDamage : Bool) : Bool × Bool :=
  (grantIssued, grantIssued && !intermediateDamage)

theorem administration_relation_back_does_not_validate_an_act_damaging_the_estate :
    lettersEffects true false = (true, true) ∧
    lettersEffects true true = (true, false) := by
  decide

private def hasJustCauseForGrantRevocation (grantIssued defective concealment : Bool) : Bool :=
  grantIssued && (defective || concealment)

theorem an_existing_grant_can_be_subject_to_revocation_for_a_listed_ground :
    hasJustCauseForGrantRevocation true false false = false ∧
    hasJustCauseForGrantRevocation true true false = true ∧
    hasJustCauseForGrantRevocation true false true = true := by
  decide

private def authenticatedWillRoute (provedOutside deposited authenticated : Bool) : Bool :=
  provedOutside && deposited && authenticated

theorem the_outside_state_will_route_requires_proof_deposit_and_authentication :
    authenticatedWillRoute true true true = true ∧
    authenticatedWillRoute true true false = false ∧
    authenticatedWillRoute true false true = false := by
  decide

private def localCourtMayReceive (outsideNamedTowns coveredClass inSection57 stateAuthorised : Bool) :
    Bool :=
  !(outsideNamedTowns && coveredClass) || inSection57 || stateAuthorised

theorem the_local_probate_authorisation_gate_depends_on_section57_and_case_class :
    localCourtMayReceive true true false false = false ∧
    localCourtMayReceive true true true false = true ∧
    localCourtMayReceive true true false true = true ∧
    localCourtMayReceive true false false false = true := by
  decide

private def administrationTimeliness (months : Nat) (inventoryExtra accountExtra : Nat) :
    Bool × Bool :=
  (decide (months ≤ 6 + inventoryExtra), decide (months ≤ 12 + accountExtra))

theorem inventory_and_account_have_different_deadlines_from_the_grant :
    administrationTimeliness 9 0 0 = (false, true) ∧
    administrationTimeliness 9 3 0 = (true, true) ∧
    administrationTimeliness 13 0 0 = (false, false) := by
  decide

private def probateSuitRoles (contentious : Bool) : Option (String × String) :=
  if contentious then some ("applicant as plaintiff", "opponent as defendant") else none

theorem the_contentious_probate_rule_assigns_suit_roles_only_when_contention_exists :
    probateSuitRoles true = some ("applicant as plaintiff", "opponent as defendant") ∧
    probateSuitRoles false = none := by
  decide

private def certificateForum (ordinaryResidence estateLocation : Option Nat) : Option Nat :=
  match ordinaryResidence with
  | some place => some place
  | none => estateLocation

theorem the_property_based_certificate_forum_is_a_fallback_for_no_fixed_residence :
    certificateForum (some 1) (some 2) = some 1 ∧
    certificateForum none (some 2) = some 2 := by
  decide

private def summaryTitleOutcome (primaFacieBest : Bool) : Bool × Bool :=
  (primaFacieBest, true)

theorem prima_facie_certificate_entitlement_can_coexist_with_later_title_litigation :
    summaryTitleOutcome true = (true, true) ∧
    summaryTitleOutcome false = (false, true) := by
  decide

private def certificateProtectsPayment (listed : List Nat) (debt : Nat) (goodFaith : Bool) : Bool :=
  listed.contains debt && goodFaith

theorem good_faith_certificate_protection_requires_the_debt_to_be_listed :
    certificateProtectsPayment [5] 5 true = true ∧
    certificateProtectsPayment [5] 6 true = false ∧
    certificateProtectsPayment [5, 6] 6 true = true ∧
    certificateProtectsPayment [5, 6] 6 false = false := by
  decide

private def laterEstateGrantEffects (grantCoversCertificate pendingDebtCase applied : Bool) :
    Bool × Bool :=
  (grantCoversCertificate, grantCoversCertificate && pendingDebtCase && applied)

theorem the_later_grant_supersedes_the_certificate_and_substitution_requires_an_application :
    laterEstateGrantEffects true true false = (true, false) ∧
    laterEstateGrantEffects true true true = (true, true) ∧
    laterEstateGrantEffects true false true = (true, false) := by
  decide

private def firstCertificateAppeal (investedInferiorCourt : Bool) : String :=
  if investedInferiorCourt then "District Judge" else "High Court"

theorem the_first_certificate_appeal_follows_the_issuing_court_route :
    firstCertificateAppeal false = "High Court" ∧
    firstCertificateAppeal true = "District Judge" := by
  decide

private def hinduSuccessionActApplies (scheduledTribe notified : Bool) : Bool :=
  !scheduledTribe || notified

private def canInheritOnEitherBasis (scheduledTribe notified otherEntitlement : Bool) : Bool :=
  hinduSuccessionActApplies scheduledTribe notified || otherEntitlement

theorem the_scheduled_tribe_application_gate_is_separate_from_other_succession_law :
    hinduSuccessionActApplies true false = false ∧
    hinduSuccessionActApplies true true = true ∧
    hinduSuccessionActApplies false false = true ∧
    canInheritOnEitherBasis true false true = true ∧
    canInheritOnEitherBasis true false false = false := by
  decide

private structure CoparcenaryFacts where
  coveredDaughter : Bool
  claimedAfterCommencement : Bool
  fatherAlive : Bool

private def amendedDaughterRule (facts : CoparcenaryFacts) : Bool :=
  facts.coveredDaughter && facts.claimedAfterCommencement

theorem the_daughter_coparcenary_rule_does_not_require_the_father_to_be_alive_in_2005 :
    amendedDaughterRule ⟨true, true, false⟩ = true ∧
    amendedDaughterRule ⟨true, true, true⟩ = true ∧
    amendedDaughterRule ⟨true, false, true⟩ = false := by
  decide

private def protectsOldPartition (date : Nat) (registeredDeed courtDecree exceptionProved : Bool) :
    Bool :=
  decide (date < 20041220) && (registeredDeed || courtDecree || exceptionProved)

theorem the_saved_partition_requires_the_date_and_the_appropriate_evidence :
    protectsOldPartition 20041219 true false false = true ∧
    protectsOldPartition 20041220 true false false = false ∧
    protectsOldPartition 20041219 false false false = false ∧
    protectsOldPartition 20041219 false false true = true := by
  decide

private def independentClassIShare (earlierClassIShare newRuleShare savedPartition : Bool) :
    Bool :=
  earlierClassIShare || (newRuleShare && !savedPartition)

theorem a_saved_partition_does_not_erase_an_independent_accrued_class_i_share :
    independentClassIShare true true true = true ∧
    independentClassIShare false true true = false ∧
    independentClassIShare false true false = true := by
  decide

private def classIUnits (widows survivingChildren branches : Nat) (motherAlive : Bool) : Nat :=
  (if widows > 0 then 1 else 0) + survivingChildren + branches + (if motherAlive then 1 else 0)

theorem class_i_unit_shares_group_widows_and_predeceased_child_branches :
    classIUnits 2 1 1 true = 4 ∧
    classIUnits 2 1 1 true ≠ 2 + 1 + 3 + 1 ∧
    classIUnits 0 1 1 true = 3 := by
  decide

private structure Section14Record where
  referredForReconciliation : Bool
  declaresResolvedClassification : Bool

private def tejBhanOrder : Section14Record := ⟨true, false⟩

theorem a_section14_reference_does_not_itself_resolve_the_restricted_estate_case :
    tejBhanOrder.referredForReconciliation = true ∧
    tejBhanOrder.declaresResolvedClassification = false := by
  decide

private def femaleDefaultOrder (first husbandHeirs parents : Bool) : Option Nat :=
  if first then some 1
  else if husbandHeirs then some 2
  else if parents then some 3
  else none

theorem the_default_female_intestacy_order_tests_entries_before_counting_heirs :
    femaleDefaultOrder false true true = some 2 ∧
    femaleDefaultOrder false false true = some 3 ∧
    femaleDefaultOrder true true true = some 1 := by
  decide

private inductive AssetSource where
  | parents
  | husbandOrFatherInLaw
  | own
  | predeceasedSon

private def femaleAssetRoute (source : AssetSource) (descendants kerala : Bool) : String :=
  match source with
  | .parents => if descendants then "default" else "father's heirs"
  | .husbandOrFatherInLaw => if descendants then "default" else "husband's heirs"
  | .own => "default"
  | .predeceasedSon => if kerala then "son's heirs" else "default"

theorem the_inherited_source_and_descendant_facts_select_the_section15_route :
    femaleAssetRoute .parents false false = "father's heirs" ∧
    femaleAssetRoute .parents true false = "default" ∧
    femaleAssetRoute .husbandOrFatherInLaw false false = "husband's heirs" ∧
    femaleAssetRoute .own false false = "default" := by
  decide

theorem the_kerala_rule_routes_property_inherited_from_a_predeceased_son_to_his_heirs :
    femaleAssetRoute .predeceasedSon false false = "default" ∧
    femaleAssetRoute .predeceasedSon false true = "son's heirs" ∧
    femaleAssetRoute .predeceasedSon true true = "son's heirs" := by
  decide

private def consideredAliveAtReference (death reference : Nat) : Bool :=
  decide (reference < death)

theorem the_section16_fiction_selects_heirs_at_the_womans_death_sequence :
    consideredAliveAtReference 20 10 = true ∧
    consideredAliveAtReference 20 (30 + 1) = false ∧
    consideredAliveAtReference 32 (30 + 1) = true := by
  decide

private inductive Section15Disposition where
  | questionLeftOpen
  | disposedOnSettlement
  | dismissedAfterDeath
  | decisionOnValidity

private def decidesSection15Validity : Section15Disposition → Bool
  | .questionLeftOpen => false
  | .disposedOnSettlement => false
  | .dismissedAfterDeath => false
  | .decisionOnValidity => true

theorem these_section15_dispositions_do_not_record_a_constitutional_merits_ruling :
    decidesSection15Validity .questionLeftOpen = false ∧
    decidesSection15Validity .disposedOnSettlement = false ∧
    decidesSection15Validity .dismissedAfterDeath = false ∧
    decidesSection15Validity .decisionOnValidity = true := by
  decide

private def coHeirMode (expressBranchRule : Bool) : String × String :=
  (if expressBranchRule then "statutory branches" else "per capita", "tenants-in-common")

theorem co_heir_receipt_and_a_branch_override_are_distinct_distribution_facts :
    coHeirMode false = ("per capita", "tenants-in-common") ∧
    coHeirMode true = ("statutory branches", "tenants-in-common") := by
  decide

private def heirTreatedAsSurviving (actuallySurvived disqualified : Bool) : Bool :=
  actuallySurvived && !disqualified

theorem the_disqualification_model_applies_the_deemed_predecease :
    heirTreatedAsSurviving true true = false ∧
    heirTreatedAsSurviving true false = true ∧
    heirTreatedAsSurviving false false = false := by
  decide

private def descendantDisqualifiedByConversion (bornAfterConversion hinduAtOpening : Bool) :
    Bool :=
  bornAfterConversion && !hinduAtOpening

theorem post_conversion_descendant_disqualification_has_a_status_exception :
    descendantDisqualifiedByConversion true false = true ∧
    descendantDisqualifiedByConversion true true = false ∧
    descendantDisqualifiedByConversion false false = false := by
  decide

private def inUteroVestingDate (inWomb bornAlive : Bool) (dateOfDeath : Nat) : Option Nat :=
  if inWomb && bornAlive then some dateOfDeath else none

theorem a_child_in_the_womb_inherits_from_the_death_date_if_born_alive :
    inUteroVestingDate true true 20260504 = some 20260504 ∧
    inUteroVestingDate true false 20260504 = none ∧
    inUteroVestingDate false true 20260504 = none := by
  decide

private structure GoanEstate where
  goanDomicile : Bool
  governedByGoanLaw : Bool
  propertyInIndia : Bool
  propertyInGoa : Bool

private def coutinhoCaseCovered (facts : GoanEstate) : Bool :=
  facts.goanDomicile && facts.governedByGoanLaw && facts.propertyInIndia

theorem the_coutinho_succession_model_keeps_domicile_separate_from_asset_location :
    coutinhoCaseCovered ⟨true, true, true, true⟩ = true ∧
    coutinhoCaseCovered ⟨true, true, true, false⟩ = true ∧
    coutinhoCaseCovered ⟨false, true, true, true⟩ = false := by
  decide

private def goaPriorityAmendmentApplies (casePending rightsCrystallised : Bool) (date : Nat) :
    Bool :=
  casePending && !rightsCrystallised && decide (20161221 ≤ date)

theorem goa_spouse_priority_in_a_pending_case_respects_crystallised_rights :
    goaPriorityAmendmentApplies true false 20161221 = true ∧
    goaPriorityAmendmentApplies true true 20161221 = false ∧
    goaPriorityAmendmentApplies true false 20161220 = false := by
  decide

private def goaNotarialRoute (successionOpened mandatoryInventory complies : Bool) : Bool :=
  successionOpened && !mandatoryInventory && complies

theorem the_goa_notarial_heirship_route_depends_on_the_absence_of_mandatory_inventory :
    goaNotarialRoute true true true = false ∧
    goaNotarialRoute true false true = true ∧
    goaNotarialRoute true false false = false := by
  decide

private def goaCopyTimely (elapsedDays : Nat) (receivedSuitNotice : Bool) : Bool :=
  decide (elapsedDays ≤ 30) && !receivedSuitNotice

private def goaExtraNewspapersRequired (estateValue : Nat) : Bool :=
  decide (1000000 < estateValue)

private def goaSubsequentChallenge (withinLimitation : Bool) : Bool :=
  withinLimitation

theorem the_goa_copy_deadline_and_the_deed_challenge_period_are_independent :
    goaCopyTimely 30 false = true ∧
    goaCopyTimely 30 true = false ∧
    goaCopyTimely 31 false = false ∧
    goaExtraNewspapersRequired 1000000 = false ∧
    goaExtraNewspapersRequired 1000001 = true ∧
    goaSubsequentChallenge true = true := by
  decide

private def uttarakhandCoverage (resident withinTerritorialScope scheduledTribe protectedCustom : Bool)
    (date : Nat) : Bool :=
  (resident || withinTerritorialScope) && !scheduledTribe && !protectedCustom && decide (20250127 ≤ date)

theorem uttarakhand_code_coverage_tests_residency_and_protected_status_separately :
    uttarakhandCoverage true false false false 20250127 = true ∧
    uttarakhandCoverage true true true false 20250127 = false ∧
    uttarakhandCoverage true true false true 20250127 = false ∧
    uttarakhandCoverage true true false false 20250126 = false := by
  decide

private def uttarakhandSuccessionCancellationAuthority : String := "Registrar General"

private def successionCancellationMeetsHearingCondition (heardApplicant : Bool) : Bool :=
  heardApplicant

private def recognisedOrdinanceAction (correspondingProvision : Bool) : Bool :=
  correspondingProvision

theorem the_uttarakhand_succession_cancellation_authority_is_separate_from_registration :
    uttarakhandSuccessionCancellationAuthority = "Registrar General" ∧
    successionCancellationMeetsHearingCondition false = false ∧
    successionCancellationMeetsHearingCondition true = true ∧
    recognisedOrdinanceAction true = true ∧
    recognisedOrdinanceAction false = false := by
  decide

private def onlineTestamentaryRule (changingOrDeclaring testator authorised : Bool) : Bool :=
  if changingOrDeclaring then testator else testator || authorised

theorem the_original_uttarakhand_online_rule_distinguishes_registration_from_revocation :
    onlineTestamentaryRule false false true = true ∧
    onlineTestamentaryRule true false true = false ∧
    onlineTestamentaryRule true true false = true := by
  decide

private def replaceOccurrence (oldAmount newAmount : Nat) (amounts : List Nat) : List Nat :=
  amounts.map fun amount => if amount == oldAmount then newAmount else amount

private def certificateLimitsAfterAmendment : List Nat :=
  replaceOccurrence 200000 1000000 (replaceOccurrence 50000 200000 [50000, 50000])

private def certificateLimitsInReprint : List Nat := [1000000, 50000]

theorem the_certificate_reprint_keeps_a_superseded_amount_in_its_second_threshold :
    certificateLimitsAfterAmendment = [1000000, 1000000] ∧
    certificateLimitsAfterAmendment ≠ certificateLimitsInReprint ∧
    50000 < 200000 ∧ 200000 ≤ 1000000 := by
  decide

private def uttarakhandSchedule2ThirdEntry (amended : Bool) : String :=
  if amended then "Spouse" else "Widow"

theorem the_uttarakhand_schedule_replaced_widow_with_spouse :
    uttarakhandSchedule2ThirdEntry false = "Widow" ∧
    uttarakhandSchedule2ThirdEntry true = "Spouse" ∧
    uttarakhandSchedule2ThirdEntry true ≠ uttarakhandSchedule2ThirdEntry false := by
  decide

end IndiaSuccessionAndProbate
