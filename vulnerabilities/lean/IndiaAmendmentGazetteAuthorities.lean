/-
  AMENDMENT-GAZETTE-AUTHORITY-AUDIT.md records the editions and transcriptions.
  Dates use YYYYMMDD. These are comparisons within the stated models.
-/

namespace IndiaAmendmentGazetteAuthorities

def karnatakaCivilServicesPrintedYears : List Nat := [1980, 1980, 1980, 1980, 1980]
def karnatakaCivilServicesEnactmentYear : Nat := 1990

theorem five_karnataka_recitals_give_a_different_enactment_year :
    karnatakaCivilServicesPrintedYears.length = 5 ∧
      karnatakaCivilServicesPrintedYears.contains karnatakaCivilServicesEnactmentYear = false := by
  decide

def cooperativeRulesDraftAvailableDay : Nat := 20240112
def cooperativeRulesRecitalFinalDay : Nat := 20240112
def cooperativeRulesFinalHeaderDay : Nat := 20240202

theorem cooperative_rules_recital_and_header_give_different_final_dates :
    cooperativeRulesRecitalFinalDay = cooperativeRulesDraftAvailableDay ∧
      cooperativeRulesRecitalFinalDay < cooperativeRulesFinalHeaderDay := by
  decide

def reorganisationAppointedDay : Nat := 20140602
def reorganisationTwoYearAnniversary : Nat := 20160602
def agriculturalAdaptationOrderDay : Nat := 20160601
def agriculturalAdaptationGazetteDay : Nat := 20160603
def agriculturalAdaptationDeemedDay : Nat := 20140602

theorem agricultural_adaptation_order_and_publication_straddle_the_anniversary :
    reorganisationTwoYearAnniversary = reorganisationAppointedDay + 20000 ∧
      agriculturalAdaptationOrderDay < reorganisationTwoYearAnniversary ∧
      reorganisationTwoYearAnniversary < agriculturalAdaptationGazetteDay ∧
      agriculturalAdaptationDeemedDay = reorganisationAppointedDay := by
  decide

def goaZonePrintedPreposition : String := "if"
def goaZoneOrdinaryPreposition : String := "of"
def goaZoneStatutoryCommentDays : Nat := 30

theorem goa_zone_proviso_prints_a_different_word_in_the_exception :
    goaZonePrintedPreposition ≠ goaZoneOrdinaryPreposition ∧ goaZoneStatutoryCommentDays = 30 := by
  decide

def goaZoneAmendmentPublicationDay : Nat := 20240222
def goaOmissionOfSection16BDeemedDay : Nat := 20181003
def goaRetrospectiveAmendmentSections : List Nat := [2]
def goaInsertSection39AAmendmentSection : Nat := 3

theorem goa_change_of_zone_insertion_is_outside_the_backdated_amendment_clause :
    goaOmissionOfSection16BDeemedDay < goaZoneAmendmentPublicationDay ∧
      goaRetrospectiveAmendmentSections.contains 2 = true ∧
      goaRetrospectiveAmendmentSections.contains goaInsertSection39AAmendmentSection = false := by
  decide

def goaZoneProposalSubrule : Nat := 2
def goaZoneGovernmentDecisionSubrule : Nat := 4
def goaZoneFinalAlterationSubrule : Nat := 5
def goaOctoberNoticeSubrule : Nat := 5

theorem goa_october_notice_names_the_final_alteration_subrule :
    goaZoneProposalSubrule < goaZoneGovernmentDecisionSubrule ∧
      goaZoneGovernmentDecisionSubrule < goaZoneFinalAlterationSubrule ∧
      goaOctoberNoticeSubrule = goaZoneFinalAlterationSubrule := by
  decide

def haryanaPlanningOrdinanceDay : Nat := 20251113
def haryanaPlanningActAssentDay : Nat := 20260115
def haryanaPlanningActPublicationDay : Nat := 20260302
def haryanaPlanningActDeemedDay : Nat := 20251113
def haryanaPlanningOrdinanceActionsSaved : Bool := true

theorem haryana_planning_act_deems_the_ordinance_date_and_saves_its_actions :
    haryanaPlanningActDeemedDay = haryanaPlanningOrdinanceDay ∧
      haryanaPlanningActDeemedDay < haryanaPlanningActAssentDay ∧
      haryanaPlanningActAssentDay < haryanaPlanningActPublicationDay ∧
      haryanaPlanningOrdinanceActionsSaved = true := by
  decide

def haryanaPlanningSelfCertificationPlanSubsection : Nat := 7
def haryanaPlanningDraftPlanPublicationSubsection : Nat := 4
def haryanaPlanningFinalPlanPublicationSubsection : Nat := 7
def haryanaPlanningSelfCertificationRequiresIndustrialPurpose : Bool := true

theorem haryana_self_certification_points_to_the_published_final_plan :
    haryanaPlanningSelfCertificationPlanSubsection = haryanaPlanningFinalPlanPublicationSubsection ∧
      haryanaPlanningSelfCertificationPlanSubsection ≠ haryanaPlanningDraftPlanPublicationSubsection ∧
      haryanaPlanningSelfCertificationRequiresIndustrialPurpose = true := by
  decide

def financeIfscOriginalTitleWord : String := "Zone"
def financeIfscCorrigendumTitleWord : String := "Zones"

theorem finance_ifsc_definition_corrigendum_changes_the_title_word :
    financeIfscOriginalTitleWord ≠ financeIfscCorrigendumTitleWord ∧
      financeIfscCorrigendumTitleWord = "Zones" := by
  decide

def financeDirectorOriginalQualification : String := "who-time"
def financeDirectorCorrigendumQualification : String := "whole-time"

theorem finance_director_corrigendum_changes_the_time_qualification :
    financeDirectorOriginalQualification ≠ financeDirectorCorrigendumQualification ∧
      financeDirectorCorrigendumQualification = "whole-time" := by
  decide

def financeCommencementOriginalWord : String := "be"
def financeCommencementCorrectedWord : String := "by"
def financeCommencementSection : Nat := 151

theorem finance_commencement_corrigendum_repairs_the_notice_formula :
    financeCommencementSection = 151 ∧
      financeCommencementOriginalWord ≠ financeCommencementCorrectedWord ∧
      financeCommencementCorrectedWord = "by" := by
  decide

def financeAuditOriginalWords : String := "there port"
def financeAuditCorrectedWords : String := "the report"
def financeAuditCorrigendumDay : Nat := 20210415
def financeFirstCorrigendaDay : Nat := 20210406

theorem finance_audit_report_wording_changes_in_the_second_gazette :
    financeFirstCorrigendaDay < financeAuditCorrigendumDay ∧
      financeAuditOriginalWords ≠ financeAuditCorrectedWords ∧
      financeAuditCorrectedWords = "the report" := by
  decide

def odishaConfiscationOrderSection : Nat := 15
def odishaConfiscationAppealSection : Nat := 17
def odishaConfiscationReturnSection : Nat := 19
def odishaAcquittalIsAReturnGround : Bool := true

theorem odisha_confiscation_chapter_has_a_distinct_return_provision :
    odishaConfiscationOrderSection < odishaConfiscationAppealSection ∧
      odishaConfiscationAppealSection < odishaConfiscationReturnSection ∧
      odishaAcquittalIsAReturnGround = true := by
  decide

def tamilRepealedMunicipalActYears : List Nat := [1919, 1920, 1971, 1981]
def tamilInstrumentSavedUnderRepealClause (consistent superseded : Bool) : Bool :=
  consistent && !superseded

theorem tamil_municipal_repeal_and_instrument_savings_have_separate_conditions :
    tamilRepealedMunicipalActYears.contains 1920 = true ∧
      tamilRepealedMunicipalActYears.contains 1981 = true ∧
      tamilInstrumentSavedUnderRepealClause true false = true ∧
      tamilInstrumentSavedUnderRepealClause false false = false ∧
      tamilInstrumentSavedUnderRepealClause true true = false := by
  decide

def tamilMarketProposalSection : Nat := 3
def tamilMarketFinalAreaSection : Nat := 4
def tamilMarketSpecificMarketAreaSection : Nat := 6
def tamilMarketAlterationSection : Nat := 9

theorem tamil_marketing_act_separates_proposal_declaration_and_alteration :
    tamilMarketProposalSection < tamilMarketFinalAreaSection ∧
      tamilMarketFinalAreaSection < tamilMarketSpecificMarketAreaSection ∧
      tamilMarketSpecificMarketAreaSection < tamilMarketAlterationSection := by
  decide

def telanganaRepealedMunicipalActYears : List Nat := [1965, 1994]
def telanganaMunicipalRepealAddress : Nat := 299
def telanganaMunicipalRepealIncludesSavings : Bool := true

theorem telangana_municipal_replacement_names_both_repealed_acts_and_savings :
    telanganaRepealedMunicipalActYears = [1965, 1994] ∧
      telanganaMunicipalRepealAddress = 299 ∧ telanganaMunicipalRepealIncludesSavings = true := by
  decide

def odishaDescriptionSavingSection : Nat := 20
def odishaDescriptionSavingApplies (identifiable : Bool) : Bool := identifiable

theorem odisha_description_saving_depends_on_identifiability :
    odishaDescriptionSavingSection = 20 ∧
      odishaDescriptionSavingApplies true = true ∧ odishaDescriptionSavingApplies false = false := by
  decide

end IndiaAmendmentGazetteAuthorities
