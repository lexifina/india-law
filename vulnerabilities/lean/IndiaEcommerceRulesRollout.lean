import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaEcommerceRulesRollout

private def originalPreambleSubsection : Nat := 1
private def subsectionContainingEcommerceRulemakingClause : Nat := 2

theorem the_original_english_preamble_names_the_wrong_enabling_subsection :
    originalPreambleSubsection ≠ subsectionContainingEcommerceRulemakingClause := by
  decide

private def originalCorporateStatusLabel : String := "a"
private def originalNodalAppointmentLabel : String := "a"

theorem the_original_corporate_and_nodal_officer_requirements_share_one_label :
    originalCorporateStatusLabel = originalNodalAppointmentLabel := by
  rfl

private inductive BranchClass where
  | inIndiaUnderAnOverseasOwner
  | overseasUnderAnIndianOwner
  deriving DecidableEq

private def femaClauseThree : BranchClass := .inIndiaUnderAnOverseasOwner
private def femaClauseFour : BranchClass := .overseasUnderAnIndianOwner
private def originalEnglishBranch : BranchClass := .overseasUnderAnIndianOwner
private def amendedEnglishBranch : BranchClass := .overseasUnderAnIndianOwner
private def amendedHindiBranch : BranchClass := .inIndiaUnderAnOverseasOwner

theorem the_replacement_hindi_branch_description_does_not_match_its_fema_reference :
    originalEnglishBranch ≠ femaClauseThree ∧
    amendedEnglishBranch = femaClauseFour ∧
    amendedHindiBranch ≠ femaClauseFour ∧ amendedHindiBranch = femaClauseThree := by
  decide

private inductive RankedItem where
  | good
  | service
  | seller
  deriving DecidableEq

private def definedRankingSubjects : List RankedItem := [.good, .service, .seller]
private def expressRankingDisclosureSubjects : List RankedItem := [.good, .seller]

theorem the_ranking_definition_covers_services_which_the_disclosure_clause_does_not_name :
    definedRankingSubjects.contains .service = true ∧
    expressRankingDisclosureSubjects.contains .service = false := by
  exact ⟨rfl, rfl⟩

private def grievanceAcknowledgementHours : Nat := 48
private def exampleShortestCalendarMonthHours : Nat := 28 * 24

theorem the_complaint_copy_may_fall_between_the_two_express_grievance_deadlines :
    24 ≤ grievanceAcknowledgementHours ∧ grievanceAcknowledgementHours < 72 ∧
    72 < exampleShortestCalendarMonthHours := by
  decide

-- Dates use YYYYMMDD.
private def ecommerceAmendmentCommencement : Nat := 20270101
private def currentPortalCallsConvergenceVoluntary : Bool := true
private def amendedRuleRequiresConvergence : Bool := true

theorem the_portals_voluntary_description_differs_from_the_future_convergence_duty :
    20261209 < ecommerceAmendmentCommencement ∧
    ecommerceAmendmentCommencement ≤ 20270115 ∧
    (currentPortalCallsConvergenceVoluntary && amendedRuleRequiresConvergence) = true := by
  decide

-- Each pair is the number of days before the announcement and the price in rupees.
private def examplePriceHistory : List (Nat × Nat) := [(30, 120), (12, 80), (2, 100)]

private def precedingWindowMinimum (history : List (Nat × Nat)) : Option Nat :=
  ((history.filter fun offer => decide (0 < offer.1 ∧ offer.1 ≤ 30)).map Prod.snd).min?

private def thirtiethDayPrice (history : List (Nat × Nat)) : Option Nat :=
  (history.find? fun offer => offer.1 == 30).map Prod.snd

theorem the_thirtieth_day_price_and_the_thirty_day_minimum_can_differ :
    thirtiethDayPrice examplePriceHistory = some 120 ∧
    precedingWindowMinimum examplePriceHistory = some 80 := by
  exact ⟨rfl, rfl⟩

private def firstOfferHistory : List (Nat × Nat) := []

theorem a_first_offer_has_no_price_in_the_preceding_window :
    precedingWindowMinimum firstOfferHistory = none := by
  rfl

private def sellersOfferHistory : List (Nat × Nat) := [(27, 120), (9, 100)]
private def otherSellersOfferHistory : List (Nat × Nat) := [(10, 80)]

theorem the_announcing_sellers_minimum_can_differ_from_the_platform_minimum :
    precedingWindowMinimum sellersOfferHistory = some 100 ∧
    precedingWindowMinimum (sellersOfferHistory ++ otherSellersOfferHistory) = some 80 := by
  exact ⟨rfl, rfl⟩

private def commonBrandUseAllowed (consentCoversBothClauses consumerConsented : Bool) : Bool :=
  consentCoversBothClauses && consumerConsented

theorem the_scope_of_the_consent_exception_changes_the_common_brand_result :
    commonBrandUseAllowed true true = true ∧ commonBrandUseAllowed false true = false := by
  exact ⟨rfl, rfl⟩

private inductive InvoiceParty where
  | seller
  | marketplace
  deriving DecidableEq

private def issuerOfExampleTaxInvoice : InvoiceParty := .seller
private def issuerNamedByEqualFontRule : InvoiceParty := .marketplace

theorem the_seller_invoice_can_have_a_different_issuer_from_the_equal_font_rule :
    issuerOfExampleTaxInvoice ≠ issuerNamedByEqualFontRule := by
  decide

private inductive DeclarationStatus where
  | encouraged
  | required
  deriving DecidableEq

private def declarationStatusInSignedAdvisory : DeclarationStatus := .encouraged
private def declarationStatusInDepartmentSummary : DeclarationStatus := .required

theorem the_department_summary_treats_an_encouraged_declaration_as_required :
    declarationStatusInSignedAdvisory ≠ declarationStatusInDepartmentSummary := by
  decide

private def exampleCalendarYearAuditDeadline : Nat := 20271231
private def exampleFirstOperatingYearAuditDeadline : Nat := 20280915

theorem the_first_audit_date_can_depend_on_the_unstated_annual_cycle :
    20270915 < exampleCalendarYearAuditDeadline ∧
    exampleCalendarYearAuditDeadline < 20280115 ∧
    20280115 < exampleFirstOperatingYearAuditDeadline := by
  decide

private def februaryFilterInsertionCommencement : Nat := 20260701
private def aprilFilterReplacementCommencement : Nat := 20270701

theorem the_original_filter_rule_begins_before_its_future_dated_replacement :
    februaryFilterInsertionCommencement ≤ 20261209 ∧
    20261209 < aprilFilterReplacementCommencement := by
  decide

private def originalMarketplaceSellerOriginDuty : Nat := 20200723

theorem the_sellers_origin_statement_and_the_later_filter_have_different_start_dates :
    originalMarketplaceSellerOriginDuty < 20260520 ∧
    ecommerceAmendmentCommencement < aprilFilterReplacementCommencement := by
  decide

private inductive CountryDeclaration where
  | origin
  | manufacture
  | assembly
  deriving DecidableEq

private def metrologyDeclarationAlternatives : List CountryDeclaration := [.origin, .manufacture, .assembly]
private def expressEcommerceListingDeclaration : List CountryDeclaration := [.origin]

theorem the_online_origin_duty_and_packaging_alternatives_name_different_facts :
    metrologyDeclarationAlternatives.contains .assembly = true ∧
    expressEcommerceListingDeclaration.contains .assembly = false := by
  exact ⟨rfl, rfl⟩

private def priorYearPlannedPackCount : Nat := 120
private def priorYearActualPackCount : Nat := 100

theorem projected_and_actual_prior_year_pack_counts_can_differ :
    priorYearPlannedPackCount ≠ priorYearActualPackCount := by
  decide

private inductive LabellingSite where
  | certifiedOperatorsBondedWarehouse
  | approvedImporterPremises
  | ordinaryCustomsBondedWarehouse
  deriving DecidableEq

private def siteNamedInAddedExplanation : List LabellingSite := [.certifiedOperatorsBondedWarehouse]
private def otherSitesNamedInOctoberGuidance : List LabellingSite :=
  [.approvedImporterPremises, .ordinaryCustomsBondedWarehouse]

theorem the_october_advisory_names_sites_the_added_explanation_does_not_expressly_name :
    (otherSitesNamedInOctoberGuidance.map siteNamedInAddedExplanation.contains) = [false, false] := by
  rfl

private def earlierFoodLabelComplianceDate : Nat := 20220701
private def laterCompendiumBaseCommencement : Nat := 20270701

theorem the_revised_food_compendium_dates_the_base_regulations_after_existing_compliance :
    earlierFoodLabelComplianceDate < 20261204 ∧ 20261204 < laterCompendiumBaseCommencement := by
  decide

private inductive FoodLabelPart where
  | bestBefore
  | useBy
  deriving DecidableEq

private def foodDatePartsExemptBeforeSale : List FoodLabelPart := [.bestBefore, .useBy]
private def datePartsListedInEcommerceSummary : List FoodLabelPart := [.bestBefore, .useBy]

theorem the_ecommerce_summary_lists_food_dates_covered_by_the_before_sale_exception :
    datePartsListedInEcommerceSummary.map foodDatePartsExemptBeforeSale.contains = [true, true] := by
  rfl

private inductive SellerIdentifier where
  | taxRegistration
  | smallBusinessRegistration
  | aadhaar
  deriving DecidableEq

private def identifiersUnderBroadReading : List SellerIdentifier :=
  [.taxRegistration, .smallBusinessRegistration, .aadhaar]

private def aadhaarDisplayPermitted (prescribedPurpose : Bool) : Bool := prescribedPurpose

theorem a_broad_seller_identifier_reading_reaches_numbers_subject_to_a_publication_restriction :
    identifiersUnderBroadReading.contains .aadhaar = true ∧ aadhaarDisplayPermitted false = false := by
  exact ⟨rfl, rfl⟩

end Legal.IndiaEcommerceRulesRollout
