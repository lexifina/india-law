/-
  The source readings and assumptions for these comparisons are recorded in
  GAZETTE-RECITAL-COVERAGE-AUDIT.md. Calendar labels use YYYYMMDD.
-/

namespace IndiaAdditionalGazetteRecitals

def landRevenueOmissionDate : Nat := 20230424
def chhattisgarhRulesRepealNotice : Nat := 20230904
def chhattisgarhNoticePowers : List Nat := [258, 98]
def omittedLandRevenueSections : List Nat := [98, 101, 102, 103]

theorem later_land_notice_cites_a_section_omitted_before_publication :
    landRevenueOmissionDate < chhattisgarhRulesRepealNotice ∧
      chhattisgarhNoticePowers.contains 98 = true ∧
      omittedLandRevenueSections.contains 98 = true ∧
      omittedLandRevenueSections.contains 258 = false := by
  decide

def delhiExtractedSection : Nat := 66
def delhiPrintedSection : Nat := 56
def delhiRulesSection : Nat := 56

theorem delhi_notice_matches_the_rulemaking_section_in_the_image :
    delhiPrintedSection = delhiRulesSection ∧ delhiExtractedSection ≠ delhiPrintedSection := by
  decide

def verifiedLocatorSamples : List String := ["Coal 6(6)", "Highways 8A", "Examinations 16", "Delimitation 10A(1)"]
def indexedLocatorSamples : List String := []

theorem four_sampled_locator_flags_have_matching_enacted_addresses :
    verifiedLocatorSamples.length = 4 ∧
      verifiedLocatorSamples.all (fun address => !indexedLocatorSamples.contains address) = true := by
  decide

def julyGstNoticeDate : Nat := 20230731
def gstNewPowersStart : Nat := 20231001
def gstJulyNoticesOperativeDays : List Nat := [20231001, 20231001]

theorem two_july_gst_notices_operate_on_the_new_powers_start_day :
    julyGstNoticeDate < gstNewPowersStart ∧
      gstJulyNoticesOperativeDays = [gstNewPowersStart, gstNewPowersStart] := by
  decide

def dindigulPrintedLocators : List Nat := [74, 74]
def planVariationSubsections : List Nat := [1, 2, 3, 4]

theorem both_dindigul_notices_cite_an_absent_subsection :
    dindigulPrintedLocators = [74, 74] ∧
      dindigulPrintedLocators.all (fun address => !planVariationSubsections.contains address) = true ∧
      planVariationSubsections.contains 4 = true := by
  decide

def insuranceCancellationPrintedIdentifiers : List (Nat × Nat) := [(4, 1999), (3, 1956)]
def insuranceCancellationTrueIdentifiers : List (Nat × Nat) := [(41, 1999), (31, 1956)]

theorem both_cancellation_references_have_the_wrong_act_number :
    insuranceCancellationPrintedIdentifiers.length = insuranceCancellationTrueIdentifiers.length ∧
      (insuranceCancellationPrintedIdentifiers.zip insuranceCancellationTrueIdentifiers).all
        (fun pair => pair.1.1 != pair.2.1 && pair.1.2 == pair.2.2) = true := by
  decide

def insuranceUnappointedAmendmentSection : Nat := 25
def insuranceCommonOfficerAmendmentSection : Nat := 25

def insuranceFebOrderAppoints (sectionNumber : Nat) : Bool :=
  sectionNumber != insuranceUnappointedAmendmentSection

theorem february_insurance_order_excludes_the_common_officer_amendment :
    insuranceFebOrderAppoints insuranceCommonOfficerAmendmentSection = false ∧
      insuranceFebOrderAppoints 24 = true := by
  decide

def insuranceOmittedInvestmentSections : List String := ["27A", "27B", "27C", "27D"]
def licApplicationRetainedLocator : String := "27A"

theorem lic_application_list_retains_an_omitted_insurance_section :
    insuranceOmittedInvestmentSections.contains licApplicationRetainedLocator = true ∧
      insuranceOmittedInvestmentSections.contains "27" = false := by
  decide

def insurance104OperativeLocators : List String := ["27", "27E"]
def insurance104ConsolidatedHeadingLocators : List String := ["27E"]

theorem insurance_heading_loses_a_section_preserved_in_the_operative_text :
    insurance104OperativeLocators.contains "27" = true ∧
      insurance104ConsolidatedHeadingLocators.contains "27" = false ∧
      insurance104ConsolidatedHeadingLocators.contains "27E" = true := by
  decide

def insurancePublicCompanyAmendedClause : Nat := 71
def insurancePublicCompanyConsolidationClause : Nat := 72
def companiesPublicFinancialInstitutionClause : Nat := 72

theorem insurance_consolidation_points_to_the_financial_institution_clause :
    insurancePublicCompanyConsolidationClause = companiesPublicFinancialInstitutionClause ∧
      insurancePublicCompanyAmendedClause ≠ insurancePublicCompanyConsolidationClause := by
  decide

def insuranceMergedAssigneeRows : List Nat := [1, 2, 3, 4, 5]
def insuranceRepositoryPenaltyRow : Nat := 6

theorem repository_penalty_is_outside_the_merged_assignee_cell :
    insuranceMergedAssigneeRows.contains 5 = true ∧
      insuranceMergedAssigneeRows.contains insuranceRepositoryPenaltyRow = false := by
  decide

inductive InsurancePenaltyTarget where
  | insurer
  | intermediary
  | otherPerson
  deriving DecidableEq

def insurance102StatutoryTargets : List InsurancePenaltyTarget := [.insurer, .intermediary]
def insurance102SummaryIncludesOtherPerson : Bool := true

theorem delegation_summary_uses_a_broader_person_class_than_section_102 :
    insurance102SummaryIncludesOtherPerson = true ∧
      insurance102StatutoryTargets.contains .otherPerson = false := by
  decide

def insuranceSuperannuationReferenceStart : Nat := 20260205
def formerIncomeTaxActRepealStart : Nat := 20260401
def taxYearInInsuranceReference : Nat := 1961

theorem insurance_tax_reference_precedes_repeal_of_its_named_act :
    insuranceSuperannuationReferenceStart < formerIncomeTaxActRepealStart ∧
      taxYearInInsuranceReference = 1961 := by
  decide

def insurerPronounChangeAppliesToDirector : Bool := false
def priorDirectorLifePronoun : String := "his"
def consolidatedDirectorLifePronoun : String := "its"

theorem insurance_consolidation_changes_a_pronoun_referring_to_the_director :
    insurerPronounChangeAppliesToDirector = false ∧
      priorDirectorLifePronoun ≠ consolidatedDirectorLifePronoun := by
  decide

def municipalitiesOrdinanceBridgeStart : Nat := 20241030
def municipalAdministratorNoticeDay : Nat := 20250102
def municipalitiesBridgeReenactment : Nat := 20250117

theorem municipal_ordinance_bridges_the_period_before_reenactment :
    municipalitiesOrdinanceBridgeStart < municipalAdministratorNoticeDay ∧
      municipalAdministratorNoticeDay < municipalitiesBridgeReenactment := by
  decide

def balodTermExpiry : Nat := 20250105
def balodFirstMeeting : Nat := 20200106
def balodPrintedAppointment : Nat := 20200106

theorem balod_appointment_column_repeats_a_date_before_term_expiry :
    balodPrintedAppointment = balodFirstMeeting ∧ balodPrintedAppointment < balodTermExpiry := by
  decide

def municipalAreaCitedClause : String := "34-a"
def mayorFormerClause : String := "34-a"
def municipalAreaActualClause : String := "34-b"

theorem municipal_voter_rule_points_to_the_mayor_definition :
    municipalAreaCitedClause = mayorFormerClause ∧ municipalAreaCitedClause ≠ municipalAreaActualClause := by
  decide

inductive PublicationStage where
  | consultation
  | final
  deriving DecidableEq

def chhattisgarhRightsEarlierStage : PublicationStage := .consultation
def chhattisgarhRightsLaterStage : PublicationStage := .final
def rightsLaterTextNamesLegalHeirs : Bool := true
def rightsEarlierTextNamesLegalHeirs : Bool := false

theorem chhattisgarh_final_land_rules_have_a_distinct_stage_and_beneficiary_text :
    chhattisgarhRightsEarlierStage ≠ chhattisgarhRightsLaterStage ∧
      rightsEarlierTextNamesLegalHeirs ≠ rightsLaterTextNamesLegalHeirs := by
  decide

def chhattisgarhLandAmendmentPublication : Nat := 20260428
def chhattisgarhLandSupersedingNotice : Nat := 20260703
def chhattisgarhPriorLandNotice : Nat := 20220914

theorem chhattisgarh_new_land_notice_follows_the_enabling_amendment :
    chhattisgarhPriorLandNotice < chhattisgarhLandAmendmentPublication ∧
      chhattisgarhLandAmendmentPublication < chhattisgarhLandSupersedingNotice := by
  decide

def esi91aTitleMentionsRetrospectiveExemption : Bool := true
def esi91aOperativeTextMentionsRetrospectiveExemption : Bool := false

theorem esi_91a_heading_retains_the_earlier_retrospective_language :
    esi91aTitleMentionsRetrospectiveExemption ≠ esi91aOperativeTextMentionsRetrospectiveExemption := by
  decide

def esiKeralaOrderSignDay : Nat := 20251106
def esiRepealDay : Nat := 20251121
def esiKeralaGazetteDay : Nat := 20251223
def esiKeralaPrintedOfficer : String := "Inspector"
def esiOfficerUnderAmended45 : String := "Social Security Officer"

theorem esi_kerala_exemption_spans_the_repeal_and_uses_the_former_officer_title :
    esiKeralaOrderSignDay < esiRepealDay ∧ esiRepealDay < esiKeralaGazetteDay ∧
      esiKeralaPrintedOfficer ≠ esiOfficerUnderAmended45 := by
  decide

def esiOldStaffRulesPreviousPublicationRequired : Bool := false
def esiCodeDraftPreviousPublicationRequired : Bool := true
def esiNewStaffDocumentStage : PublicationStage := .consultation

theorem esi_staff_draft_uses_the_code_previous_publication_route :
    esiOldStaffRulesPreviousPublicationRequired ≠ esiCodeDraftPreviousPublicationRequired ∧
      esiNewStaffDocumentStage = .consultation := by
  decide

def censusAnswerStatutorySection : Nat × Nat := (8, 2)
def keralaCensusOpeningSection : Nat := 15
def censusInspectionSection : Nat := 15

theorem kerala_census_recital_cites_inspection_instead_of_answer_duty :
    keralaCensusOpeningSection = censusInspectionSection ∧
      keralaCensusOpeningSection ≠ censusAnswerStatutorySection.1 := by
  decide

def censusHindiNotificationNumber : Nat := 4918
def censusEnglishNotificationNumber : Nat := 4729
def highwaysOtherNotificationNumber : Nat := 4729

theorem census_english_notification_number_also_belongs_to_a_highway_notice :
    censusEnglishNotificationNumber = highwaysOtherNotificationNumber ∧
      censusHindiNotificationNumber ≠ censusEnglishNotificationNumber := by
  decide

def rajasthanCensusPrintedAuthority : String := "17"
def rajasthanCensusHousingSurveyAuthority : String := "17A"
def rajasthanEnglishPrintedRules : List String := ["6(a)", "6(d)"]
def rajasthanHindiPrintedRules : List String := ["6A", "6D"]

theorem rajasthan_housing_census_print_uses_a_different_section_and_rule_structure :
    rajasthanCensusPrintedAuthority ≠ rajasthanCensusHousingSurveyAuthority ∧
      rajasthanEnglishPrintedRules ≠ rajasthanHindiPrintedRules := by
  decide

inductive CensusDeclarant where
  | centralGovernment
  | stateGovernment
  deriving DecidableEq

def haryanaPrintedCensusDeclarant : CensusDeclarant := .stateGovernment
def censusSectionThreeDeclarant : CensusDeclarant := .centralGovernment

theorem haryana_recital_names_a_different_declarant_from_section_three :
    haryanaPrintedCensusDeclarant ≠ censusSectionThreeDeclarant := by
  decide

def censusRajasthanAnnexPrintedNumbers : List Nat := [161, 353]
def censusQuestionnaireCentralNumbers : List Nat := [353]

theorem rajasthan_questionnaire_annex_retains_an_extra_notification_number :
    censusRajasthanAnnexPrintedNumbers ≠ censusQuestionnaireCentralNumbers ∧
      censusRajasthanAnnexPrintedNumbers.contains 353 = true := by
  decide

def legacyInsuranceRecitalIdentifiers : List (Nat × Nat) := [(4, 1988), (1, 1938)]
def insuranceActIdentifier : Nat × Nat := (4, 1938)

theorem two_historical_insurance_notices_misstate_the_act_identifier :
    legacyInsuranceRecitalIdentifiers.length = 2 ∧
      legacyInsuranceRecitalIdentifiers.all (fun identifier => identifier != insuranceActIdentifier) = true := by
  decide

inductive DefinitionLocator where
  | clause
  | subsection
  deriving DecidableEq

def ifscaPrintedInsuranceLocator : DefinitionLocator := .subsection
def enactedInsuranceDefinitionLocator : DefinitionLocator := .clause

theorem ifsca_premium_regulation_uses_the_wrong_kind_of_locator :
    ifscaPrintedInsuranceLocator ≠ enactedInsuranceDefinitionLocator := by
  decide

end IndiaAdditionalGazetteRecitals
