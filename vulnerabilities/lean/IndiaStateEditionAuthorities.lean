/-
  STATE-EDITION-AUTHORITY-AUDIT.md records the Gazette and court readings.
  Dates use YYYYMMDD. The models compare the stated readings and conditions.
-/

namespace IndiaStateEditionAuthorities

inductive Territory where
  | delhi | chandigarh
  deriving DecidableEq

def esmaDelhiExtensionDay : Nat := 19930730
def esmaDelhiEarlyNoticeDay : Nat := 20230102
def esmaDelhiExtensionSections : List String := ["3", "4A"]

theorem delhi_extension_already_contains_the_section_used_in_2023 :
    esmaDelhiExtensionDay < esmaDelhiEarlyNoticeDay ∧
      esmaDelhiExtensionSections.contains "4A" = true := by
  decide

def esmaDecember2024ExtensionTerritory : Territory := .chandigarh
def esmaSeptember2026OrderTerritory : Territory := .delhi
def esmaSeptember2026CitedExtensionDay : Nat := 19930730

theorem chandigarh_extension_and_september_delhi_notice_have_distinct_territories :
    esmaDecember2024ExtensionTerritory ≠ esmaSeptember2026OrderTerritory ∧
      esmaSeptember2026CitedExtensionDay = esmaDelhiExtensionDay := by
  decide

def esmaEarlierEndDay : Nat := 20260923
def esmaRenewalStartDay : Nat := 20260924
def esmaRenewalPublicationDay : Nat := 20260907
def esmaRenewalMonths : Nat := 6
def esmaMaximumExtensionMonths : Nat := 6

theorem delhi_renewal_follows_the_prior_end_and_uses_the_stated_month_limit :
    esmaRenewalStartDay = esmaEarlierEndDay + 1 ∧
      esmaRenewalPublicationDay < esmaRenewalStartDay ∧
      esmaRenewalMonths = esmaMaximumExtensionMonths := by
  decide

def karnatakaZoningRegulationsSection : String := "13-E"
def karnatakaGeneralPlanningRulesSection : String := "74"
def karnatakaZoningMinimumPublicationMonths : Nat := 1

theorem karnataka_zoning_amendment_has_its_own_prior_publication_clause :
    karnatakaZoningRegulationsSection ≠ karnatakaGeneralPlanningRulesSection ∧
      karnatakaZoningMinimumPublicationMonths = 1 := by
  decide

def premiumFarHighCourtDecisionDay : Nat := 20260615
def premiumFarSupremeCourtInterimDay : Nat := 20260922
def premiumFarChallengesDismissedInHighCourt : Bool := true
def premiumFarInterimRegularizationAllowed : Bool := false
def premiumFarInterimUseSubjectToOutcome : Bool := true

theorem later_premium_far_order_adds_interim_restrictions_after_the_dismissal :
    premiumFarHighCourtDecisionDay < premiumFarSupremeCourtInterimDay ∧
      premiumFarChallengesDismissedInHighCourt = true ∧
      premiumFarInterimRegularizationAllowed = false ∧
      premiumFarInterimUseSubjectToOutcome = true := by
  decide

def essentialSuppliesMetadataYear : Nat := 1061
def essentialSuppliesBodyExtractYear : Nat := 1961
def essentialSuppliesGazetteImageYear : Nat := 1951

theorem two_extracted_dates_disagree_with_the_1951_gazette_image :
    essentialSuppliesMetadataYear ≠ essentialSuppliesGazetteImageYear ∧
      essentialSuppliesBodyExtractYear ≠ essentialSuppliesGazetteImageYear := by
  decide

inductive TransferMode where
  | sale | lease | exchange
  deriving BEq

def haryanaEarlierNamedTransfers : List TransferMode := [.sale, .lease]
def haryanaAmendedNamedTransfers : List TransferMode := [.sale, .lease, .exchange]

theorem haryana_registration_amendment_adds_exchange_to_the_named_transfers :
    haryanaEarlierNamedTransfers.contains .exchange = false ∧
      haryanaAmendedNamedTransfers.contains .exchange = true := by
  decide

def haryanaExchangeOrdinanceDay : Nat := 20260130
def haryanaExchangeActDeemedDay : Nat := 20260130
def haryanaExchangeActPublicationDay : Nat := 20260710
def haryanaExchangeOrdinanceActionsSaved : Bool := true

theorem haryana_exchange_act_backdates_commencement_and_preserves_ordinance_actions :
    haryanaExchangeActDeemedDay = haryanaExchangeOrdinanceDay ∧
      haryanaExchangeActDeemedDay < haryanaExchangeActPublicationDay ∧
      haryanaExchangeOrdinanceActionsSaved = true := by
  decide

def maharashtraCanalNoticeAddress : String := "2(4)"
def maharashtraCanalDefinitionAddress : String := "2(4)"
def maharashtraCanalAppointmentAddress : String := "8(1)"

theorem maharashtra_canal_order_cites_the_definition_address :
    maharashtraCanalNoticeAddress = maharashtraCanalDefinitionAddress ∧
      maharashtraCanalNoticeAddress ≠ maharashtraCanalAppointmentAddress := by
  decide

inductive ConversionProcedure where
  | deemedPermission | appeal | penalty
  deriving DecidableEq

def goaRulemakingCrossReferenceSubject : ConversionProcedure := .deemedPermission
def goaReferencedConversionSubsectionSubject : ConversionProcedure := .appeal
def goaSeparateConversionPenaltySubject : ConversionProcedure := .penalty

theorem goa_rules_clause_retains_a_subject_replaced_in_section_32 :
    goaRulemakingCrossReferenceSubject ≠ goaReferencedConversionSubsectionSubject ∧
      goaReferencedConversionSubsectionSubject ≠ goaSeparateConversionPenaltySubject := by
  decide

def goaConversionDeadlineEditorialAmendment : Nat := 2
def goaConversionDeadlineGazetteAmendment : Nat := 9
def goaEarlierConversionDecisionDays : Nat := 60
def goaNewConversionDecisionDays : Nat := 45

theorem goa_conversion_deadline_edition_names_a_different_act_from_the_gazette :
    goaConversionDeadlineEditorialAmendment ≠ goaConversionDeadlineGazetteAmendment ∧
      goaNewConversionDecisionDays < goaEarlierConversionDecisionDays := by
  decide

def goaCompiledSection32IntroductoryClauses : Nat := 2
def goaEnactedReplacementIntroductoryClauses : Nat := 1

theorem goa_compilation_retains_an_extra_introductory_clause_after_substitution :
    goaCompiledSection32IntroductoryClauses = goaEnactedReplacementIntroductoryClauses + 1 := by
  decide

def karnatakaFireProvisionNumberedSubsections : List Nat := []
def karnatakaBuildingByeLawCitedSubsection : Nat := 1
def karnatakaFireProvisionContainsCommissionerNotice : Bool := true

theorem karnataka_building_bye_law_cites_a_number_absent_from_the_fire_provision :
    karnatakaFireProvisionNumberedSubsections.contains karnatakaBuildingByeLawCitedSubsection = false ∧
      karnatakaFireProvisionContainsCommissionerNotice = true := by
  decide

def karnatakaMayDraftPrintedTitleYear : Nat := 1966
def karnatakaMayDraftPrintedActNumberYear : Nat := 1964
def karnatakaMunicipalitiesTitleYear : Nat := 1964

theorem karnataka_may_draft_prints_different_title_and_parenthetical_years :
    karnatakaMayDraftPrintedTitleYear ≠ karnatakaMunicipalitiesTitleYear ∧
      karnatakaMayDraftPrintedActNumberYear = karnatakaMunicipalitiesTitleYear := by
  decide

def formerImportControlSection : Nat := 3
def formerImportControlEnactmentYear : Nat := 1947
def replacementTradeActYear : Nat := 1992
def replacementTradeRepealNamesFormerAct : Bool := true

theorem foreign_trade_repeal_names_the_act_containing_the_historical_control_power :
    formerImportControlSection = 3 ∧ formerImportControlEnactmentYear < replacementTradeActYear ∧
      replacementTradeRepealNamesFormerAct = true := by
  decide

def tiruchirappalliAdoptingActYear : Nat := 1994
def coimbatoreAdoptedActYear : Nat := 1981
def tiruchirappalliApplyEarlierActSection : Nat := 8
def tiruchirappalliAdoptsEarlierActWithExceptions : Bool := true

theorem tiruchirappalli_act_applies_the_earlier_coimbatore_provisions_conditionally :
    coimbatoreAdoptedActYear < tiruchirappalliAdoptingActYear ∧
      tiruchirappalliApplyEarlierActSection = 8 ∧
      tiruchirappalliAdoptsEarlierActWithExceptions = true := by
  decide

end IndiaStateEditionAuthorities
