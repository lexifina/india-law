/-!
These models take the cited texts and dates in the company-law audit as inputs.
Each theorem checks a consequence of those inputs. A claim about the present
effect of an incorporation or savings provision requires its stated predicates.
-/

namespace IndiaLegacyCompanies

inductive Authority where
  | highCourt | tribunal | centralGovernment | securitiesAppellateTribunal | stateGovernment
  deriving DecidableEq

structure Address where
  year : Nat
  provision : Nat
  deriving DecidableEq

/- Insurance Act 1938, sections 6A, 6B, 17, 31A, 58, 106 and 117. -/

def restorationCourt : Authority := .highCourt
def companyInvestigationOrderMaker : Authority := .tribunal
def companyInspectorAppointer : Authority := .centralGovernment

theorem the_insurance_restoration_reference_names_a_different_kind_of_forum :
    restorationCourt = .highCourt ∧ companyInvestigationOrderMaker = .tribunal ∧
      restorationCourt ≠ companyInvestigationOrderMaker := by decide

def formerRestorationAddress : Address := ⟨1913, 237⟩
def restorationAddressAfter2015 : Address := ⟨2013, 237⟩
def restorationAddressAfter2025 : Address := ⟨2013, 213⟩

theorem the_insurance_act_title_changed_before_the_section_number :
    restorationAddressAfter2015.year ≠ formerRestorationAddress.year ∧
      restorationAddressAfter2015.provision = formerRestorationAddress.provision ∧
      restorationAddressAfter2025.year = restorationAddressAfter2015.year ∧
      restorationAddressAfter2025.provision ≠ restorationAddressAfter2015.provision := by decide

inductive Subject where
  | delinquentDirectorProsecution | investigation | publicInterestAmalgamation
  deriving DecidableEq

def numbered237In1913 : Subject := .delinquentDirectorProsecution
def numbered237In1956 : Subject := .investigation
def numbered237In2013 : Subject := .publicInterestAmalgamation
def numbered213In2013 : Subject := .investigation

theorem the_same_company_section_number_names_different_powers_in_three_acts :
    numbered237In1913 ≠ numbered237In1956 ∧ numbered237In1956 ≠ numbered237In2013 ∧
      numbered237In1913 ≠ numbered237In2013 ∧ numbered237In1956 = numbered213In2013 := by decide

def insuranceAct40Notice (amendingSection : Nat) : Option Nat :=
  if amendingSection == 25 then none else some 20260205

theorem the_insurance_cross_reference_amendment_is_in_the_commenced_cohort :
    insuranceAct40Notice 64 = some 20260205 ∧ insuranceAct40Notice 25 = none := by decide

def memberApplicationEvidence (hasCapital : Bool) (members votingTenths memberFifths : Nat) : Bool :=
  if hasCapital then decide (100 ≤ members ∨ 1 ≤ votingTenths) else decide (1 ≤ memberFifths)

def companyInvestigationOrder (qualifyingGround reasonableHearing : Bool) : Option Authority :=
  if qualifyingGround && reasonableHearing then some companyInvestigationOrderMaker else none

theorem a_company_investigation_distinguishes_applicant_thresholds_and_the_appointing_authority :
    memberApplicationEvidence true 99 0 0 = false ∧
      memberApplicationEvidence true 99 1 0 = true ∧
      memberApplicationEvidence false 99 0 1 = true ∧
      companyInvestigationOrder true false = none ∧
      companyInvestigationOrder true true = some .tribunal ∧
      companyInspectorAppointer = .centralGovernment := by decide

def beneficialVoteOverride (declared companyHoldsForListedPurpose : Bool) : Bool :=
  declared && companyHoldsForListedPurpose

def beneficialVoteOverrideAct : Nat := 2013

theorem the_beneficial_voting_override_preserves_its_declaration_and_holding_conditions :
    beneficialVoteOverrideAct = 2013 ∧ beneficialVoteOverride true true = true ∧
      beneficialVoteOverride false true = false ∧ beneficialVoteOverride true false = false := by decide

def capitalSchemeExaminable (placedBeforeShareholders sentWithOpinion diminishesLiability : Bool) : Bool :=
  placedBeforeShareholders && sentWithOpinion && !diminishesLiability

def capitalSchemeAppeal : Authority := .securitiesAppellateTribunal
def capitalSchemeAppealDays : Nat := 90

theorem the_insurance_capital_scheme_has_three_safeguards_and_a_named_appeal :
    capitalSchemeExaminable true true false = true ∧ capitalSchemeExaminable true false false = false ∧
      capitalSchemeExaminable true true true = false ∧ capitalSchemeAppeal = .securitiesAppellateTribunal ∧
      capitalSchemeAppealDays = 90 := by decide

def section17OmissionDate : Option Nat := some 20141226

theorem the_old_insurance_company_law_exemption_has_an_omission_date :
    section17OmissionDate = some 20141226 := by decide

structure ActLabel where
  number : Nat
  year : Nat
  deriving DecidableEq

def companyAct2013Label : ActLabel := ⟨18, 2013⟩
def companyActLabelPrintedInInsurance31A2 : ActLabel := ⟨8, 2013⟩

theorem the_manager_successor_clause_prints_the_wrong_company_act_number :
    companyActLabelPrintedInInsurance31A2.year = companyAct2013Label.year ∧
      companyActLabelPrintedInInsurance31A2.number ≠ companyAct2013Label.number := by decide

def managementRestrictionAttaches (yearExpired companyOrFirmManagement coveredRemuneration : Bool) : Bool :=
  yearExpired && (companyOrFirmManagement || coveredRemuneration)

theorem the_new_insurer_management_rule_waits_for_the_stated_year_to_expire :
    managementRestrictionAttaches false true true = false ∧
      managementRestrictionAttaches true true false = true ∧
      managementRestrictionAttaches true false true = true := by decide

def partialWindingUpCompanyAct : Nat := 2013
def partialWindingUpConfirmation : Authority := .tribunal
def partialWindingUpMustProtectPolicyRights (allocatesAssets setsFutureRights setsWindingUpMode : Bool) :
    Bool :=
  allocatesAssets && setsFutureRights && setsWindingUpMode

theorem partial_insurance_winding_up_uses_a_tribunal_and_specifies_future_policy_rights :
    partialWindingUpConfirmation = .tribunal ∧ partialWindingUpCompanyAct = 2013 ∧
      partialWindingUpMustProtectPolicyRights true true true = true ∧
      partialWindingUpMustProtectPolicyRights true false true = false := by decide

def insuranceObjectsOrderAddress : Address := ⟨2013, 4⟩
def insuranceObjectsAncillaryAddresses : List Nat := [7, 17]
def companyObjectsAlterationAddress : Address := ⟨2013, 13⟩

theorem the_insurance_memorandum_cross_reference_misses_the_company_alteration_section :
    insuranceObjectsOrderAddress.year = companyObjectsAlterationAddress.year ∧
      insuranceObjectsOrderAddress.provision ≠ companyObjectsAlterationAddress.provision ∧
      insuranceObjectsAncillaryAddresses.contains 7 = true ∧
      insuranceObjectsAncillaryAddresses.contains 17 = true ∧
      insuranceObjectsAncillaryAddresses.contains companyObjectsAlterationAddress.provision = false := by
  decide

def residualInsuranceCompanyDuty (insurerIsCompany specialRule : Bool) : Bool :=
  insurerIsCompany && !specialRule

def residualInsuranceCompanyAct : Nat := 2013

theorem the_current_insurance_saving_applies_to_an_insurer_that_is_a_company :
    residualInsuranceCompanyAct = 2013 ∧ residualInsuranceCompanyDuty true false = true ∧
      residualInsuranceCompanyDuty false false = false ∧ residualInsuranceCompanyDuty true true = false :=
  by decide

def textualAmendmentSurvives (operative contraryIntent : Bool) : Bool :=
  operative && !contraryIntent

theorem repealing_the_textual_amender_can_leave_the_operative_insurance_substitution_in_place :
    textualAmendmentSurvives true false = true ∧ textualAmendmentSurvives true true = false ∧
      textualAmendmentSurvives false false = false := by decide

/- Repeal, savings and construction in the 1956 and 2013 Companies Acts. -/

def companiesRepealSchedule : Nat := 12
def oldCompanyActScheduledForRepeal : ActLabel := ⟨7, 1913⟩

theorem the_1956_repeal_schedule_names_act_seven_of_1913 :
    companiesRepealSchedule = 12 ∧ oldCompanyActScheduledForRepeal = ⟨7, 1913⟩ := by decide

def savedOldProsecution (institution courtOrder : Bool) (origin : Address) : Bool :=
  (institution || courtOrder) && decide (origin = ⟨1913, 237⟩)

theorem the_1956_saving_covers_instituted_or_ordered_prosecutions_under_the_1913_section :
    savedOldProsecution true false ⟨1913, 237⟩ = true ∧
      savedOldProsecution false true ⟨1913, 237⟩ = true ∧
      savedOldProsecution false false ⟨1913, 237⟩ = false ∧
      savedOldProsecution true false ⟨1956, 237⟩ = false := by decide

inductive Resolution where
  | extraordinary | special
  deriving DecidableEq

def resolutionLabelAt1956Commencement (existingLawOrInstrument : Bool) : Resolution :=
  if existingLawOrInstrument then .special else .extraordinary

theorem the_1956_savings_convert_an_extraordinary_resolution_in_an_existing_law_or_instrument :
    resolutionLabelAt1956Commencement true = .special ∧
      resolutionLabelAt1956Commencement false = .extraordinary := by decide

def namedFormerCompaniesActs : List Nat := [1866, 1882, 1913, 1956]
def oldRegistrationYearsExcludedIn366 : List Nat := [1882, 1913, 1956]

theorem the_2013_definition_expressly_includes_the_four_older_company_acts :
    namedFormerCompaniesActs.contains 1866 = true ∧ namedFormerCompaniesActs.contains 1882 = true ∧
      namedFormerCompaniesActs.contains 1913 = true ∧ namedFormerCompaniesActs.contains 1956 = true := by
  decide

theorem the_2013_registration_proviso_expressly_excludes_three_older_cohorts :
    oldRegistrationYearsExcludedIn366.contains 1882 = true ∧
      oldRegistrationYearsExcludedIn366.contains 1913 = true ∧
      oldRegistrationYearsExcludedIn366.contains 1956 = true ∧
      oldRegistrationYearsExcludedIn366.contains 1866 = false := by decide

inductive RepealSubject where
  | centralCompanies1956 | sikkimRegistration1961

def coveredBy2019CompaniesRepealNotice : RepealSubject → Option Nat
  | .centralCompanies1956 => some 20190130
  | .sikkimRegistration1961 => none

theorem the_2019_repeal_notice_starts_the_central_repeal_and_excepts_sikkim :
    coveredBy2019CompaniesRepealNotice .centralCompanies1956 = some 20190130 ∧
      coveredBy2019CompaniesRepealNotice .sikkimRegistration1961 = none := by decide

def sikkimCommitteePublication : Nat := 20240710
def sikkimReportedDissolution : Nat := 20250813
def sikkimDissolutionPublication : Nat := 20260617

theorem the_sikkim_review_and_reported_dissolution_postdate_the_central_repeal_notice :
    20190130 < sikkimCommitteePublication ∧ sikkimCommitteePublication < sikkimReportedDissolution ∧
      sikkimReportedDissolution < sikkimDissolutionPublication := by decide

def producerNewChapterDate : Nat := 20210211
def producerOldProvisoOmittedDate : Nat := 20210211

theorem the_producer_company_chapter_and_old_proviso_transition_share_a_start_date :
    producerNewChapterDate = producerOldProvisoOmittedDate ∧ 20190130 < producerNewChapterDate := by
  decide

def deemUnderNewLaw (consistent : Bool) : Bool := consistent
def continueOldInstrument (consistent inForceAtCommencement : Bool) : Bool :=
  consistent && inForceAtCommencement

theorem the_company_savings_distinguish_deeming_from_continuation_of_an_instrument :
    deemUnderNewLaw true = true ∧ continueOldInstrument true true = true ∧
      continueOldInstrument true false = false ∧ continueOldInstrument false true = false := by decide

inductive SavingsRoute where
  | formerCourt | correspondingNewProvision | originalAdministrativeAuthority
  deriving DecidableEq

def savedPendingProsecution : SavingsRoute := .formerCourt
def savedOrderedInvestigation : SavingsRoute := .correspondingNewProvision
def savedUnresolvedFiling : SavingsRoute := .originalAdministrativeAuthority

theorem pending_company_prosecutions_investigations_and_filings_have_distinct_savings_routes :
    savedPendingProsecution ≠ savedOrderedInvestigation ∧ savedUnresolvedFiling ≠ savedPendingProsecution ∧
      savedUnresolvedFiling ≠ savedOrderedInvestigation := by decide

def section8UpdatesCitation (repealedAndReenacted incorporation contraryIntention : Bool) : Bool :=
  repealedAndReenacted && !incorporation && !contraryIntention

theorem the_reenactment_model_requires_the_corresponding_provision_and_respects_context :
    section8UpdatesCitation true false false = true ∧ section8UpdatesCitation false false false = false ∧
      section8UpdatesCitation true true false = false ∧ section8UpdatesCitation true false true = false :=
  by decide

/- Industrial management and control. -/

def industrialDefaultDefinitionAct : Nat := 1956
def industrialTakeoverCompaniesAct : Nat := 1913

theorem the_industrial_definition_and_takeover_provisions_name_different_company_acts :
    industrialDefaultDefinitionAct = 1956 ∧ industrialTakeoverCompaniesAct = 1913 ∧
      industrialDefaultDefinitionAct ≠ industrialTakeoverCompaniesAct := by decide

def ordinaryManagingAgencyAppointmentCutoffApplies (day : Nat) : Bool :=
  decide (19700403 ≤ day)

def industrialManagingAgentRemovalPassesConsent (appointedWithTakeover priorConsent : Bool) : Bool :=
  appointedWithTakeover && priorConsent

theorem the_industrial_managing_agent_clause_retains_consent_after_the_general_appointment_cutoff :
    ordinaryManagingAgencyAppointmentCutoffApplies 19700402 = false ∧
      ordinaryManagingAgencyAppointmentCutoffApplies 19700403 = true ∧
      industrialManagingAgentRemovalPassesConsent true true = true ∧
      industrialManagingAgentRemovalPassesConsent true false = false := by decide

def exercisesIndustrialDirectorPowers (authorizedUnder18A undertakingIsCompany : Bool) : Bool :=
  authorizedUnder18A && undertakingIsCompany

theorem the_industrial_director_power_clause_requires_authorisation_and_company_status :
    exercisesIndustrialDirectorPowers true true = true ∧
      exercisesIndustrialDirectorPowers false true = false ∧
      exercisesIndustrialDirectorPowers true false = false := by decide

inductive TakeoverAction where
  | privateDirectorNomination | giveEffectToResolution | windingUpOrReceiver

def permittedDuringIndustrialTakeover (resolutionApproval proceedingConsent : Bool) :
    TakeoverAction → Bool
  | .privateDirectorNomination => false
  | .giveEffectToResolution => resolutionApproval
  | .windingUpOrReceiver => proceedingConsent

theorem an_industrial_takeover_applies_distinct_rules_to_nominations_resolutions_and_proceedings :
    permittedDuringIndustrialTakeover true true .privateDirectorNomination = false ∧
      permittedDuringIndustrialTakeover true false .giveEffectToResolution = true ∧
      permittedDuringIndustrialTakeover false true .giveEffectToResolution = false ∧
      permittedDuringIndustrialTakeover true false .windingUpOrReceiver = false ∧
      permittedDuringIndustrialTakeover false true .windingUpOrReceiver = true := by decide

def carriedThroughIndustrialTakeover
    (appliedBefore statutoryRestriction notifiedRestriction : Bool) : Bool :=
  appliedBefore && !statutoryRestriction && !notifiedRestriction

theorem the_industrial_continuation_clause_uses_preorder_application_and_allows_restrictions :
    carriedThroughIndustrialTakeover true false false = true ∧
      carriedThroughIndustrialTakeover false false false = false ∧
      carriedThroughIndustrialTakeover true true false = false ∧
      carriedThroughIndustrialTakeover true false true = false := by decide

def linkedProvisionsIn18AA5 : List String := ["18B", "18C", "18D", "18E"]

theorem the_industrial_urgent_takeover_links_sections_18b_through_18e :
    linkedProvisionsIn18AA5 = ["18B", "18C", "18D", "18E"] ∧
      linkedProvisionsIn18AA5.contains "18F" = false :=
  ⟨rfl, by decide⟩

/- Donations to national funds and distinct general company-law routes. -/

def donationsActPrintedAddress : Address := ⟨1913, 81⟩
def laterCompanyResolutionAddress : Address := ⟨2013, 114⟩

theorem the_national_funds_act_uses_the_older_company_resolution_address :
    donationsActPrintedAddress = ⟨1913, 81⟩ ∧
      donationsActPrintedAddress ≠ laterCompanyResolutionAddress := by decide

def extraordinaryVoteAsEnacted1913 (votesFor entitledPresent : Nat) : Bool :=
  decide (3 * entitledPresent ≤ 4 * votesFor)

def specialVote2013 (votesFor votesAgainst : Nat) : Bool :=
  decide (3 * votesAgainst ≤ votesFor)

theorem the_original_and_later_resolution_formulas_can_diverge_when_members_abstain :
    extraordinaryVoteAsEnacted1913 60 100 = false ∧ specialVote2013 60 20 = true := by decide

def generalMeetingThreshold181 (aggregate netProfitAverage : Nat) : Bool :=
  decide (5 * netProfitAverage < 100 * aggregate)

def canContributeToDefenceFund (isBoard exercisesListedPowers : Bool) : Bool :=
  isBoard || exercisesListedPowers

theorem the_current_charitable_threshold_and_the_national_defence_board_route_are_distinct :
    generalMeetingThreshold181 5 100 = false ∧ generalMeetingThreshold181 6 100 = true ∧
      canContributeToDefenceFund true false = true ∧ canContributeToDefenceFund false true = true ∧
      canContributeToDefenceFund false false = false := by decide

/- State statutes and other historical company identities. -/

def meghalayaCooperativeReadAcross1912 : Nat := 1912
def meghalayaCooperativeExclusion1913 : Nat := 1913
def excludedByMeghalaya116 (registeredCooperative : Bool) : Bool := registeredCooperative

theorem the_meghalaya_cooperative_exclusion_has_a_different_address_and_scope_from_its_read_across :
    meghalayaCooperativeReadAcross1912 ≠ meghalayaCooperativeExclusion1913 ∧
      excludedByMeghalaya116 true = true ∧ excludedByMeghalaya116 false = false := by decide

def telanganaNonTradingCompany (priorOrStateRegistration nonTrading confinedToState : Bool) : Bool :=
  priorOrStateRegistration && nonTrading && confinedToState

theorem the_telangana_non_trading_company_definition_requires_state_confined_objects :
    telanganaNonTradingCompany true true true = true ∧ telanganaNonTradingCompany true true false = false ∧
      telanganaNonTradingCompany true false true = false := by decide

def telanganaCompanyActInBody : Nat := 1956
def telanganaCompanyActInNote : Nat := 2013
def telanganaRecipientOfCentralPowers : Authority := .stateGovernment

theorem the_telangana_company_body_and_repeal_note_give_different_central_acts :
    telanganaCompanyActInBody = 1956 ∧ telanganaCompanyActInNote = 2013 ∧
      telanganaCompanyActInBody ≠ telanganaCompanyActInNote ∧
      telanganaRecipientOfCentralPowers = .stateGovernment := by decide

def telanganaActDeemedStart : Nat := 19560401
def telanganaActAssent : Nat := 19620205
def telanganaOlderLocalRepeals : List Nat := [1913, 1320]

theorem the_telangana_narrow_repeal_has_two_targets_and_a_deemed_start_before_assent :
    telanganaActDeemedStart < telanganaActAssent ∧
      telanganaOlderLocalRepeals = [1913, 1320] := by decide

def upRefugeeLoansCompanyDefinitionYear : Nat := 1913
def rehabilitatedBusinessType (individual company associationOrBody : Bool) : Bool :=
  individual || company || associationOrBody

theorem the_up_refugee_loan_company_reference_is_legacy_with_other_business_forms_in_the_text :
    upRefugeeLoansCompanyDefinitionYear = 1913 ∧ rehabilitatedBusinessType false true false = true ∧
      rehabilitatedBusinessType false false true = true ∧
      rehabilitatedBusinessType false false false = false := by decide

def upRopewayCompanyPromoterAct : Nat := 1913
def upRopewayRailCompanyAct : Nat := 1890
def upRopewayPromoterScope
    (publicAuthority oldCompany railwayCompany holderOfOrder antecedentRightsDevolved : Bool) : Bool :=
  publicAuthority || oldCompany || railwayCompany || holderOfOrder || antecedentRightsDevolved

theorem the_up_ropeway_promoter_definition_uses_two_legacy_acts_and_a_separate_order_route :
    upRopewayCompanyPromoterAct = 1913 ∧ upRopewayRailCompanyAct = 1890 ∧
      upRopewayPromoterScope false false false true false = true ∧
      upRopewayPromoterScope false false false false true = true ∧
      upRopewayPromoterScope false false false false false = false := by decide

def richardsonOldIncorporationAct : Nat := 1913
def richardsonNewIncorporationAct : Nat := 1956

theorem the_richardson_transfer_act_distinguishes_the_old_and_new_company_incorporations :
    richardsonOldIncorporationAct = 1913 ∧ richardsonNewIncorporationAct = 1956 ∧
      richardsonOldIncorporationAct ≠ richardsonNewIncorporationAct := by decide

def accountantsPrintedOldAmendment : Address := ⟨1913, 144⟩
def accountantsOldAmendmentRepealYear : Nat := 1952

theorem the_chartered_accountants_citation_survives_in_the_description_of_a_repealed_section :
    accountantsPrintedOldAmendment = ⟨1913, 144⟩ ∧ accountantsOldAmendmentRepealYear = 1952 :=
  by decide

def engineersInstitutionRegistration : Nat := 1920
def engineersInstitutionRoyalCharter : Nat := 1935
def engineersInstitutionNominees : Nat := 2

theorem the_architects_act_identifies_the_engineers_institution_by_two_historical_events :
    engineersInstitutionRegistration < engineersInstitutionRoyalCharter ∧
      engineersInstitutionNominees = 2 := by decide

def oldIciciCitationInCooperativeCorporation : Nat := 1913
def oldIciciCitationInFidelityAct : Nat := 1913
def oldIciciMergerAsReported : Nat := 2002

theorem two_sector_definitions_share_the_older_icici_incorporation_description :
    oldIciciCitationInCooperativeCorporation = oldIciciCitationInFidelityAct ∧
      oldIciciCitationInFidelityAct = 1913 ∧ oldIciciCitationInFidelityAct < oldIciciMergerAsReported :=
  by decide

def enemyPropertyActAsPrintedBarsSuit
    (companyAssetsCovered targetCovered consentInWriting : Bool) (companyActYear : Nat) :
    Bool :=
  companyAssetsCovered && targetCovered && companyActYear == 1956 && !consentInWriting

theorem the_enemy_property_proceeding_bar_uses_a_written_consent_gate_for_the_named_company_act :
    enemyPropertyActAsPrintedBarsSuit true true false 1956 = true ∧
      enemyPropertyActAsPrintedBarsSuit true true true 1956 = false ∧
      enemyPropertyActAsPrintedBarsSuit false true false 1956 = false ∧
      enemyPropertyActAsPrintedBarsSuit true false false 1956 = false ∧
      enemyPropertyActAsPrintedBarsSuit true true false 2013 = false := by decide

end IndiaLegacyCompanies
