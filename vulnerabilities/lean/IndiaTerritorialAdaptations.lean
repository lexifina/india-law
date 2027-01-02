/-!
The Gazette and the cited consolidations supply the section numbers, dates and wording.
The examples keep the stated jurisdiction and the applicability of the named rule fixed.
-/

namespace IndiaTerritorialAdaptations

def youthfulOffenderPrintedLocator : Nat := 562
def disqualificationExceptionPrintedLocator : Nat := 562
def crpc1973LastSection : Nat := 484
def crpc1973AdmonitionSection : Nat := 360
def bnssAdmonitionSection : Nat := 401

theorem both_panchayat_probation_locators_exceed_the_named_codes_last_section :
    youthfulOffenderPrintedLocator = disqualificationExceptionPrintedLocator ∧
      youthfulOffenderPrintedLocator > crpc1973LastSection ∧
      crpc1973AdmonitionSection ≤ crpc1973LastSection ∧
      crpc1973AdmonitionSection ≠ bnssAdmonitionSection := by decide

def societyRefusalTarget : Nat × Option Char := (3, some 'A')
def societyCorrectiveDirectionTarget : Nat × Option Char := (3, some 'A')
def ladakhSocietySectionsAtRegistration : List (Nat × Option Char) :=
  [(1, none), (1, some 'A'), (2, none), (3, none), (4, none),
   (4, some 'A'), (4, some 'B'), (4, some 'C')]

theorem both_ladakh_name_powers_refer_to_an_unlisted_3a :
    societyRefusalTarget = societyCorrectiveDirectionTarget ∧
      !ladakhSocietySectionsAtRegistration.contains societyRefusalTarget = true ∧
      ladakhSocietySectionsAtRegistration.contains (3, none) = true := by decide

def salesActEnglishIdentifier : Nat × Nat := (11, 1996)
def salesActHindiIdentifier : Nat × Nat := (11, 1976)
def salesActEnactedIdentifier : Nat × Nat := (11, 1976)
def salesActLadakhIdentifier : Nat × Nat := (11, 1976)

theorem english_jammu_kashmir_sales_identifier_differs_from_the_enacted_act :
    salesActEnglishIdentifier ≠ salesActEnactedIdentifier ∧
      salesActHindiIdentifier = salesActEnactedIdentifier ∧
      salesActLadakhIdentifier = salesActEnactedIdentifier := by decide

inductive ProceedingWord where
  | prosecution
  | persecution
  deriving DecidableEq

def jkContractPrintedWord : ProceedingWord := .persecution
def ladakhContractPrintedWord : ProceedingWord := .persecution
def jkContractHindiMeaning : ProceedingWord := .prosecution

theorem both_contract_labour_orders_print_the_different_english_word :
    jkContractPrintedWord = ladakhContractPrintedWord ∧
      jkContractPrintedWord ≠ jkContractHindiMeaning ∧
      jkContractHindiMeaning = .prosecution := by decide

def contractCompoundingOccurrenceAllowed (sameNatureOccurrence : Nat) : Bool :=
  decide (sameNatureOccurrence ≤ 3)

def oshRepeatBar (repeatWithinThreeYears earlierCompounded earlierConvicted : Bool) : Bool :=
  repeatWithinThreeYears && (earlierCompounded || earlierConvicted)

theorem an_earlier_compounding_can_bar_the_second_osh_offence :
    contractCompoundingOccurrenceAllowed 2 = true ∧
      contractCompoundingOccurrenceAllowed 4 = false ∧
      oshRepeatBar true true false = true ∧ oshRepeatBar false true false = false := by decide

def oshCommencement : Nat := 20251121
def adaptOrdersFinished : Nat := 20201026

def compatiblePriorActionContinues
    (earlierAction corresponding compatible superseded : Bool) : Bool :=
  earlierAction && corresponding && compatible && !superseded

theorem osh_repeal_follows_the_adaptations_and_saves_qualified_actions :
    adaptOrdersFinished < oshCommencement ∧
      compatiblePriorActionContinues true true true false = true ∧
      compatiblePriorActionContinues true true false false = false ∧
      compatiblePriorActionContinues false true true false = false := by decide

def leapYear2020Length : Nat := 366
def daysFromJanFirstToLadakhOrder : Nat := 296
def daysFromJkOrderToClockStart : Nat := 26

theorem ladakh_pharmacy_window_had_seventy_days_to_its_anniversary_at_publication :
    leapYear2020Length - daysFromJanFirstToLadakhOrder = 70 ∧
      daysFromJanFirstToLadakhOrder > 0 ∧ daysFromJkOrderToClockStart = 26 := by decide

def under2020PharmacyClause (previouslyRegistered prescribedQualification : Bool) : Bool :=
  previouslyRegistered && prescribedQualification

def under2023PharmacyClause (previouslyRegistered prescribedQualification : Bool) : Bool :=
  previouslyRegistered || prescribedQualification

theorem qualification_without_registration_passes_only_the_new_gate :
    under2020PharmacyClause false true = false ∧
      under2023PharmacyClause false true = true ∧
      under2023PharmacyClause false false = false := by decide

def pharmacyLabel2020 : Nat × Char := (32, 'C')
def pharmacyLabel2023 : Nat × Char := (32, 'C')
def jkPharmacyOriginalAnniversary : Nat := 20211031
def ladakhPharmacyOriginalAnniversary : Nat := 20210101
def pharmacyAmendmentAssent : Nat := 20230815

theorem parliament_reuses_the_pharmacy_label_after_both_older_anniversaries :
    pharmacyLabel2020 = pharmacyLabel2023 ∧
      ladakhPharmacyOriginalAnniversary < pharmacyAmendmentAssent ∧
      jkPharmacyOriginalAnniversary < pharmacyAmendmentAssent := by decide

inductive Territory where
  | jammuAndKashmir
  | ladakh
  | other
  deriving DecidableEq

def censusOmittingTerritories : List Territory := [.jammuAndKashmir, .ladakh]
def censusConstructionClauseIncluded (baseText : Bool) (place : Territory) : Bool :=
  baseText && !censusOmittingTerritories.contains place

theorem census_base_text_does_not_restore_the_two_omitted_territorial_clauses :
    censusConstructionClauseIncluded true .jammuAndKashmir = false ∧
      censusConstructionClauseIncluded true .ladakh = false ∧
      censusConstructionClauseIncluded true .other = true := by decide

def metroOriginalGcaIdentifier : Nat × Nat := (10, 1987)
def metroCorrectedGcaIdentifier : Nat × Nat := (10, 1897)

theorem metro_corrigendum_restores_the_general_clauses_act_year :
    metroOriginalGcaIdentifier = (10, 1987) ∧ metroCorrectedGcaIdentifier = (10, 1897) ∧
      metroOriginalGcaIdentifier ≠ metroCorrectedGcaIdentifier := by decide

def municipalOriginalCouncilOmissionAddress : Nat := 8
def municipalCorrectedCouncilOmissionAddress : Nat := 5
def municipalConsolidationOmissionAddress : Nat := 5

theorem municipal_corrigendum_points_to_the_consolidated_subsection :
    municipalOriginalCouncilOmissionAddress ≠ municipalConsolidationOmissionAddress ∧
      municipalCorrectedCouncilOmissionAddress = municipalConsolidationOmissionAddress := by decide

def panchayatOriginalAgeAmendmentSection : Nat := 62
def panchayatCorrectedAgeAmendmentSection : Nat := 61
def panchayatYouthfulDischargeSection : Nat := 61
def panchayatFineRecoverySection : Nat := 62

theorem panchayat_age_corrigendum_moves_the_locator_from_recovery_to_discharge :
    panchayatOriginalAgeAmendmentSection = panchayatFineRecoverySection ∧
      panchayatCorrectedAgeAmendmentSection = panchayatYouthfulDischargeSection ∧
      panchayatOriginalAgeAmendmentSection ≠ panchayatCorrectedAgeAmendmentSection := by decide

def formerSocietiesTemplateDay : Nat := 20101031
def reissuedSocietiesTemplateDay : Nat := 20191031
def reorganisationAppointedDay : Nat := 20191031

theorem reissued_societies_template_uses_the_appointed_day :
    formerSocietiesTemplateDay ≠ reorganisationAppointedDay ∧
      reissuedSocietiesTemplateDay = reorganisationAppointedDay := by decide

def originalSocietiesTemplateActYear : Nat := 2020
def reissuedSocietiesTemplateActYear : Nat := 2020
def reorganisationActYear : Nat := 2019

theorem both_societies_templates_keep_the_wrong_reorganisation_act_year :
    originalSocietiesTemplateActYear = reissuedSocietiesTemplateActYear ∧
      reissuedSocietiesTemplateActYear ≠ reorganisationActYear := by decide

def societiesCircularApplicationDay : Nat := 20251231

def correspondingRegistrationContinues (coveredLegacyRegistration validlySuperseded : Bool) : Bool :=
  coveredLegacyRegistration && !validlySuperseded

theorem the_deeming_rule_tests_supersession_and_the_circular_specifies_a_separate_date :
    societiesCircularApplicationDay = 20251231 ∧
      correspondingRegistrationContinues true false = true ∧
      correspondingRegistrationContinues true true = false := by decide

def pharmacyCouncilPrintedActNumber : Nat := 31
def pharmacyAmendmentGazetteIssueNumber : Nat := 31
def pharmacyAmendmentActNumber : Nat := 29

theorem pharmacy_council_notice_uses_the_gazette_issue_number_as_the_act_number :
    pharmacyCouncilPrintedActNumber = pharmacyAmendmentGazetteIssueNumber ∧
      pharmacyCouncilPrintedActNumber ≠ pharmacyAmendmentActNumber := by decide

def tenancyAmendmentContractIdentifier : Nat × Nat := (9, 1882)
def ladakhCooperativeContractIdentifier : Nat × Nat := (21, 1860)
def enactedContractIdentifier : Nat × Nat := (9, 1872)
def enactedSocietiesIdentifier : Nat × Nat := (21, 1860)

theorem tenancy_and_cooperative_amendments_print_two_wrong_contract_identifiers :
    tenancyAmendmentContractIdentifier ≠ enactedContractIdentifier ∧
      ladakhCooperativeContractIdentifier ≠ enactedContractIdentifier ∧
      ladakhCooperativeContractIdentifier = enactedSocietiesIdentifier := by decide

end IndiaTerritorialAdaptations
