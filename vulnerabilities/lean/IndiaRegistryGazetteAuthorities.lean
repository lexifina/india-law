/-
  INDIA-CODE-GAZETTE-AUTHORITY-AUDIT.md records the source readings used below.
  Calendar dates use YYYYMMDD. The comparisons verify the stated models.
-/

namespace IndiaRegistryGazetteAuthorities

def registrationInsertedCondition : String := "34-C"
def registrationStruckDownCondition : String := "34-C"
def registrationTamilNaduAssentDay : Nat := 20260109
def registrationDugarsOrderDay : Nat := 20260623

theorem tamil_nadu_registration_judgment_targets_the_inserted_section :
    registrationInsertedCondition = registrationStruckDownCondition ∧
      registrationTamilNaduAssentDay < registrationDugarsOrderDay := by
  decide

def centralRegistrationFeeSectionNumbered : Bool := false
def keralaRegistrationRemissionSubsection : Nat := 2
def keralaRegistrationNoticeSubsection : Nat := 2

theorem kerala_registration_remission_uses_a_state_inserted_subsection :
    centralRegistrationFeeSectionNumbered = false ∧
      keralaRegistrationNoticeSubsection = keralaRegistrationRemissionSubsection := by
  decide

def centralRegistrationOfficeSubsections : List Nat := [1, 2]
def upRegistrationOfficeSubsections : List Nat := [1, 2, 3]
def upOfficeNoticeSubsection : Nat := 3

theorem up_registrar_office_notice_matches_a_state_only_subsection :
    centralRegistrationOfficeSubsections.contains upOfficeNoticeSubsection = false ∧
      upRegistrationOfficeSubsections.contains upOfficeNoticeSubsection = true := by
  decide

def telanganaMarketAreaDeclarationSection : Nat := 3
def telanganaMarketCommitteeCompositionSection : Nat := 5
def mancherialCommitteeNoticeSection : Nat := 5

theorem telangana_market_committee_and_area_declaration_have_separate_locators :
    mancherialCommitteeNoticeSection = telanganaMarketCommitteeCompositionSection ∧
      mancherialCommitteeNoticeSection ≠ telanganaMarketAreaDeclarationSection := by
  decide

def telanganaPrintedMarketTitleYears : List Nat := [1996, 1996]
def telanganaMarketActYear : Nat := 1966

theorem two_telangana_market_recitals_print_a_different_short_title_year :
    telanganaPrintedMarketTitleYears.length = 2 ∧
      telanganaPrintedMarketTitleYears.all (fun year => year != telanganaMarketActYear) = true := by
  decide

def adoptionCertificatePrintedSection : Nat := 38
def juvenileJusticeAmendingActLastSection : Nat := 29
def juvenileJusticePrincipalAdoptionSection : Nat := 38

theorem adoption_certificate_assigns_a_principal_section_to_the_amendment :
    adoptionCertificatePrintedSection = juvenileJusticePrincipalAdoptionSection ∧
      juvenileJusticeAmendingActLastSection < adoptionCertificatePrintedSection := by
  decide

def disabilityCentralRulesSection : Nat := 100
def disabilityStateRulesSection : Nat := 101
def assamDisabilityDraftRulesSection : Nat := 100
def assamDisabilityFinalRulesSection : Nat := 101

theorem assam_disability_final_rules_use_the_state_route_after_the_draft :
    assamDisabilityDraftRulesSection = disabilityCentralRulesSection ∧
      assamDisabilityFinalRulesSection = disabilityStateRulesSection ∧
      assamDisabilityFinalRulesSection ≠ assamDisabilityDraftRulesSection := by
  decide

def disabilityStateResearchRulesPrintedLocator : Nat × Nat := (5, 2)
def disabilityResearchCommitteeLocator : Nat × Nat := (6, 2)

theorem disability_state_research_rules_entry_points_to_the_wrong_section :
    disabilityStateResearchRulesPrintedLocator.1 ≠ disabilityResearchCommitteeLocator.1 ∧
      disabilityStateResearchRulesPrintedLocator.2 = disabilityResearchCommitteeLocator.2 := by
  decide

def juvenileFundRulesPrintedClause : String := "iv"
def juvenileFundRulesSpecificClause : String := "lv"

theorem tamil_nadu_juvenile_fund_recitals_use_the_training_clause :
    juvenileFundRulesPrintedClause ≠ juvenileFundRulesSpecificClause := by
  decide

def delhiJjbAppointmentPrintedSection : Nat := 3
def juvenileBoardCompositionSection : Nat := 4
def delhiJjbSnapshotYear : Nat := 2012
def delhiJjbGazetteYear : Nat := 2016

theorem delhi_juvenile_board_notice_differs_on_address_and_snapshot_year :
    delhiJjbAppointmentPrintedSection ≠ juvenileBoardCompositionSection ∧
      delhiJjbSnapshotYear ≠ delhiJjbGazetteYear := by
  decide

def maharashtraMunicipalPublicationSubsections : List Nat := []
def mhNominatedCouncillorPrintedSubsection : Nat := 1

theorem municipal_nominated_councillor_notices_add_a_subsection_to_section_20 :
    maharashtraMunicipalPublicationSubsections.contains mhNominatedCouncillorPrintedSubsection = false := by
  decide

def mhMunicipalVicePresidentPublication : String := "51A(4)"
def mhNagarVicePresidentPublication : String := "341B-2(4)"
def mhNagarVicePresidentPrintedPublication : String := "51A(4)"

theorem nagar_vice_president_notice_uses_the_municipal_council_address :
    mhNagarVicePresidentPrintedPublication = mhMunicipalVicePresidentPublication ∧
      mhNagarVicePresidentPrintedPublication ≠ mhNagarVicePresidentPublication := by
  decide

def mhNashikPrintedElectionClause : String := "51(1)(a)"
def mhCouncilElectionActualSubsection : String := "51(1)"
def mhDirectPresidentActualSection : String := "51A-1A"

theorem nashik_direct_president_recitals_add_a_letter_to_the_councillor_route :
    mhNashikPrintedElectionClause ≠ mhCouncilElectionActualSubsection ∧
      mhNashikPrintedElectionClause ≠ mhDirectPresidentActualSection := by
  decide

def mhRuralConversionSection : String := "341A"
def mhPrintedRuralAdministratorLocator : String := "340(2)(e)(i)"

theorem rural_administrator_recital_uses_the_smaller_urban_area_address :
    mhPrintedRuralAdministratorLocator ≠ mhRuralConversionSection := by
  decide

def goaExtractEvidenceRegisterLocator : Nat × Nat := (8, 3)
def goaActualRegisterLocator : Nat × Nat := (8, 4)

theorem goa_certified_extract_rule_points_to_the_appeal_subsection :
    goaExtractEvidenceRegisterLocator.1 = goaActualRegisterLocator.1 ∧
      goaExtractEvidenceRegisterLocator.2 ≠ goaActualRegisterLocator.2 := by
  decide

def goaPublishedHousingOrderReference : Nat := 19
def goaUnservedPurposeDeregistrationSection : Nat := 20
def goaJanuaryReproductionSignatureDay : Nat := 20231213
def goaMarchReproductionSignatureDay : Nat := 20231211

theorem goa_republished_housing_order_records_a_distinct_power_and_signature_day :
    goaPublishedHousingOrderReference ≠ goaUnservedPurposeDeregistrationSection ∧
      goaJanuaryReproductionSignatureDay ≠ goaMarchReproductionSignatureDay := by
  decide

def goaAssigneeRecitalSubsection : Nat := 3
def goaAssigneeAppointmentSubsection : Nat := 2
def goaAssigneeDutiesSubsection : Nat := 3

theorem goa_assignee_recitals_name_the_duties_subsection_as_appointment_power :
    goaAssigneeRecitalSubsection = goaAssigneeDutiesSubsection ∧
      goaAssigneeRecitalSubsection ≠ goaAssigneeAppointmentSubsection := by
  decide

def goaPrintedRecoveryAmendmentNumber : Nat × Nat := (36, 2021)
def goaActualRecoveryAmendmentNumber : Nat × Nat := (34, 2021)

theorem goa_recovery_officer_order_pairs_the_amendment_year_with_the_wrong_number :
    goaPrintedRecoveryAmendmentNumber.2 = goaActualRecoveryAmendmentNumber.2 ∧
      goaPrintedRecoveryAmendmentNumber.1 ≠ goaActualRecoveryAmendmentNumber.1 := by
  decide

def goa2026AmendmentDeemedDay : Nat := 20260706
def goa2026AmendmentRepealedOrdinance : Nat := 6
def goa2026OrdinanceActionsSaved : Bool := true

theorem goa_2026_amendment_names_both_a_deemed_start_and_ordinance_savings :
    goa2026AmendmentDeemedDay = 20260706 ∧ goa2026AmendmentRepealedOrdinance = 6 ∧
      goa2026OrdinanceActionsSaved = true := by
  decide

def seaCustomsEnactmentYear : Nat := 1878
def pondicherryCustomsPrintedTitleYear : Nat := 1873
def pondicherryCustomsPrintedActYear : Nat := 1878

theorem pondicherry_customs_recital_gives_a_different_title_year :
    pondicherryCustomsPrintedTitleYear ≠ seaCustomsEnactmentYear ∧
      pondicherryCustomsPrintedActYear = seaCustomsEnactmentYear := by
  decide

def paraffinWaxPrintedExemptionSection : Nat := 28
def generalSeaCustomsExemptionSection : Nat := 23

theorem paraffin_wax_notice_names_the_ship_stores_section :
    paraffinWaxPrintedExemptionSection ≠ generalSeaCustomsExemptionSection := by
  decide

def seaCustomsDrawbackAllowanceAddress : String := "43B(1)"
def seaCustoms421PrintedAllowanceAddress : String := "48B(1)"

theorem sea_customs_421_drawback_notice_misstates_the_section_number :
    seaCustoms421PrintedAllowanceAddress ≠ seaCustomsDrawbackAllowanceAddress := by
  decide

def seaCustoms422PrintedRulesSubsection : Nat := 1
def seaCustoms422PrintedPublicationSubsection : Nat := 3
def seaCustomsDrawbackRulesSubsection : Nat := 3

theorem sea_customs_422_names_different_subsections_for_rules_and_publication :
    seaCustoms422PrintedPublicationSubsection = seaCustomsDrawbackRulesSubsection ∧
      seaCustoms422PrintedRulesSubsection ≠ seaCustomsDrawbackRulesSubsection := by
  decide

def seaCustoms607PrintedOpeningAddress : String := "48B(3)"
def seaCustoms607PrintedLaterAddress : String := "43B(3)"

theorem sea_customs_607_gives_different_section_numbers_in_one_recital :
    seaCustoms607PrintedOpeningAddress ≠ seaCustoms607PrintedLaterAddress := by
  decide

def seaCustoms4081PrintedSubsection : Nat := 3
def seaCustoms4081ExtractedSubsection : Nat := 5

theorem sea_customs_4081_image_matches_the_drawback_rulemaking_subsection :
    seaCustoms4081PrintedSubsection = seaCustomsDrawbackRulesSubsection ∧
      seaCustoms4081PrintedSubsection ≠ seaCustoms4081ExtractedSubsection := by
  decide

def seaCustomsRepealDay : Nat := 19630201
def seaCustomsActHadDrawbackInsertion : Bool := true
def seaCustomsInsertionSurvivesAmendingActRepeal : Bool := true

theorem sea_customs_repeal_date_is_distinct_from_retention_of_earlier_inserted_text :
    seaCustomsRepealDay = 19630201 ∧ seaCustomsActHadDrawbackInsertion = true ∧
      seaCustomsInsertionSurvivesAmendingActRepeal = true := by
  decide

def finance147NewSubsection : Nat := 3
def finance147NewTextIncludesExemptions : Bool := true
def lokSabhaAdopted2026ScheduleResolution : Bool := true

theorem finance_147_replacement_retains_exemptions_and_lok_sabha_records_approval :
    finance147NewSubsection = 3 ∧ finance147NewTextIncludesExemptions = true ∧
      lokSabhaAdopted2026ScheduleResolution = true := by
  decide

def goaPrintedIpcSubstitutionTarget : Nat := 46
def goaExistingIpcCrossReference : Nat := 45

theorem goa_substitution_instruction_names_a_different_ipc_act_number :
    goaPrintedIpcSubstitutionTarget ≠ goaExistingIpcCrossReference := by
  decide

end IndiaRegistryGazetteAuthorities
