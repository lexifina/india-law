import Lean

/-!
# Plastic waste and packaging

The audit supplies source premises for the dated rules, schedules and notices.
Calendar years label financial years by their starting year unless specified.
Dates written as eight digits have YYYYMMDD ordering.
-/

namespace IndiaPlasticPackaging

def principalCommencementLabels : List Nat := [1, 1]
def cpcbConsolidationCommencementLabels : List Nat := [1, 2]

theorem the_original_commencement_paragraph_repeats_its_subrule_label :
    principalCommencementLabels = [1, 1] ∧ principalCommencementLabels.eraseDups = [1] ∧
    cpcbConsolidationCommencementLabels = [1, 2] := by decide

def principalPricingRule : Nat := 15
def omittedRulesIn2018 : List Nat := [15]
def laterCertificatePricingParagraph : Nat × Nat := (8, 8)

theorem the_carry_bag_pricing_rule_was_omitted_and_the_certificate_price_has_another_address :
    omittedRulesIn2018.contains principalPricingRule = true ∧ laterCertificatePricingParagraph ≠ (15, 1) := by decide

def multilayeredPhaseoutCondition (recyclable energyRecoverable alternateUse : Bool) : Bool :=
  !recyclable || !energyRecoverable || !alternateUse

theorem the_2018_multilayered_phaseout_text_uses_disjunctive_conditions :
    multilayeredPhaseoutCondition true false true = true ∧
    multilayeredPhaseoutCondition true true false = true ∧
    multilayeredPhaseoutCondition true true true = false := by decide

def ordinaryCarryBagMicrons (date : Nat) : Nat :=
  if 20221231 ≤ date then 120 else if 20210930 ≤ date then 75 else 50

theorem the_ordinary_carry_bag_rule_raises_its_minimum_on_two_dates :
    ordinaryCarryBagMicrons 20210929 = 50 ∧ ordinaryCarryBagMicrons 20210930 = 75 ∧
    ordinaryCarryBagMicrons 20221230 = 75 ∧ ordinaryCarryBagMicrons 20221231 = 120 := by decide

def nonwovenBagMeetsMassRule (gramsPerSquareMetre : Nat) : Bool := decide (60 ≤ gramsPerSquareMetre)
def bannerIncludedInListedBan (microns : Nat) : Bool := decide (microns < 100)

theorem the_nonwoven_bag_and_banner_thresholds_use_different_units_and_endpoints :
    nonwovenBagMeetsMassRule 60 = true ∧ nonwovenBagMeetsMassRule 59 = false ∧
    bannerIncludedInListedBan 100 = false ∧ bannerIncludedInListedBan 99 = true := by decide

def listedSingleUseStart : Nat := 20220701
def singleUseBanApplies (date group : Nat) (certifiedExceptedMaterial : Bool) : Bool :=
  decide (listedSingleUseStart ≤ date) &&
    (decide (group = 1) || (decide (group = 2) && !certifiedExceptedMaterial))

theorem the_listed_single_use_ban_and_material_exception_have_different_scope :
    singleUseBanApplies 20220630 1 false = false ∧ singleUseBanApplies 20220701 1 true = true ∧
    singleUseBanApplies 20220701 2 true = false ∧ singleUseBanApplies 20220701 2 false = true := by decide

def laterProhibitionLeadYears : Nat := 10
def laterProhibitionYear (notificationYear : Nat) : Nat := notificationYear + laterProhibitionLeadYears

theorem the_ten_year_lead_in_is_a_separate_rule_for_later_prohibitions :
    laterProhibitionYear 2026 = 2036 ∧ listedSingleUseStart = 20220701 := by decide

def post2021FoodPackagingPermitted (foodAuthorityStandardsApply materialComplies : Bool) : Bool :=
  foodAuthorityStandardsApply && materialComplies
def recycledPETApprovalGuidanceYear : Nat := 2025

theorem recycled_pet_food_use_is_conditional_on_the_food_packaging_standards :
    recycledPETApprovalGuidanceYear = 2025 ∧ post2021FoodPackagingPermitted true true = true ∧
    post2021FoodPackagingPermitted true false = false ∧ post2021FoodPackagingPermitted false true = false := by decide

def originalLastPlasticRule : Nat := 17
def insertedPlasticCompensationRule : Nat := 18
def citedRetestingCompensationRule : Nat := 18
def citedCertificateBandCompensationRule : Nat := 18
def separatePlasticPenaltyRule : Nat := 19

theorem the_july_2022_rule_supplies_both_compensation_references :
    insertedPlasticCompensationRule = originalLastPlasticRule + 1 ∧
    citedRetestingCompensationRule = insertedPlasticCompensationRule ∧
    citedCertificateBandCompensationRule = insertedPlasticCompensationRule ∧
    separatePlasticPenaltyRule = insertedPlasticCompensationRule + 1 := by decide

def earlierProvisionalCertificateEnd : Nat := 20230630
def earlierProvisionalProductionEnd : Nat := 20230331
def amendedProvisionalCertificateEnd : Nat := 20240630
def amendedProvisionalProductionEnd : Nat := 20240331

theorem the_provisional_certificate_and_production_end_dates_remain_separate_after_extension :
    earlierProvisionalProductionEnd < earlierProvisionalCertificateEnd ∧
    amendedProvisionalProductionEnd < amendedProvisionalCertificateEnd ∧
    amendedProvisionalProductionEnd - earlierProvisionalProductionEnd = 10000 ∧
    amendedProvisionalCertificateEnd - earlierProvisionalCertificateEnd = 10000 := by decide

def centralPIBORegistrationRequired (states territories : Nat) : Bool := decide (2 < states + territories)
def centralScheduleStateWording (states : Nat) : Bool := decide (2 < states)

theorem union_territories_count_in_the_rule_thirteen_registration_boundary :
    centralPIBORegistrationRequired 2 0 = false ∧ centralPIBORegistrationRequired 2 1 = true ∧
    centralScheduleStateWording 2 = false := by decide

inductive Regulator where
  | cpcb | stateBoardOrCommittee
  deriving DecidableEq

def processorRuleRegistration : Regulator := .stateBoardOrCommittee
def processorScheduleSixRegistration : Regulator := .stateBoardOrCommittee
def processorScheduleTwelveRegistration : Regulator := .cpcb

theorem the_processor_registration_clause_and_two_schedule_directions_name_different_boards :
    processorRuleRegistration = processorScheduleSixRegistration ∧
    processorRuleRegistration ≠ processorScheduleTwelveRegistration := by decide

def principalAadhaarIsMandatory : Bool := true
def amendedAadhaarIsMandatory : Bool := false
def representativePANIsMandatory : Bool := true

theorem the_april_2023_rule_makes_aadhaar_optional_while_retaining_pan :
    principalAadhaarIsMandatory = true ∧ amendedAadhaarIsMandatory = false ∧
    representativePANIsMandatory = true := by decide

def april2023RegistrationTermYears : Nat × Nat := (1, 3)
def october2023PIBOOneTimeRegistration : Bool := true
def october2023OmittedRegistrationSubrule : Nat := 9

theorem the_october_registration_amendment_replaces_the_april_fixed_term_structure :
    april2023RegistrationTermYears = (1, 3) ∧ october2023PIBOOneTimeRegistration = true ∧
    october2023OmittedRegistrationSubrule = 9 := by decide

def fy2022ProcessorInitialExtendedDue : Nat := 20230731
def fy2022PIBOInitialExtendedDue : Nat := 20231031
def fy2022LaterAmendmentDate : Nat := 20240314
def fy2022LaterPermissionDate : Nat := 20240331

theorem the_march_2024_return_permission_postdates_both_earlier_filing_dates :
    fy2022ProcessorInitialExtendedDue < fy2022LaterAmendmentDate ∧
    fy2022PIBOInitialExtendedDue < fy2022LaterAmendmentDate ∧
    fy2022LaterAmendmentDate < fy2022LaterPermissionDate := by decide

def lastCrossCategoryFinancialYear : Nat := 2025
def specialCrossCategoryPurchaseApplies (year : Nat) : Bool := decide (year ≤ lastCrossCategoryFinancialYear)

theorem the_temporary_cross_category_certificate_permission_has_a_printed_sunset :
    specialCrossCategoryPurchaseApplies 2025 = true ∧ specialCrossCategoryPurchaseApplies 2026 = false := by decide

def printedMarkingCertificateSubrule : Nat := 4
def actualMarketingCertificateSubrule : Nat := 1
def marketingClauseOld : String := "h"
def marketingClauseCurrent : String := "ha"

theorem the_certificate_number_marking_clauses_use_the_wrong_subrule_address :
    printedMarkingCertificateSubrule ≠ actualMarketingCertificateSubrule ∧
    marketingClauseOld ≠ marketingClauseCurrent := by decide

def digitalMarkingOptionFrom : Nat := 20250701
def markingOptionCanApply (date provision : Nat) (informedBoard : Bool) : Bool :=
  decide (digitalMarkingOptionFrom ≤ date ∧ provision = 1) && informedBoard

theorem the_2025_marking_options_start_in_july_and_are_limited_to_subrule_one :
    markingOptionCanApply 20250630 1 true = false ∧ markingOptionCanApply 20250701 1 true = true ∧
    markingOptionCanApply 20250701 2 true = false ∧ markingOptionCanApply 20250701 1 false = false := by decide

def exportExceptionAddress : Nat := 1
def amendedCollectionAddress : Nat := 1
def amendedScheduleDutyAddress : String := "2A"
def exemptExportLine (qualifyingExport preConsumerWaste : Bool) : Bool :=
  qualifyingExport && !preConsumerWaste

theorem the_export_exceptions_rule_address_survives_the_reordering_of_epr_duties :
    exportExceptionAddress = amendedCollectionAddress ∧ amendedScheduleDutyAddress ≠ "1" ∧
    exemptExportLine true false = true ∧ exemptExportLine true true = false := by decide

def oldBrandOwnerParagraph : String := "4(iii)"
def currentBrandOwnerParagraph : String := "4(c)"
def formulaBrandOwnerAddress : String := "4(c)"
def purchaseReportingBrandOwnerAddress : String := "4(iii)"

theorem the_2026_formula_repair_does_not_update_the_related_purchase_reporting_reference :
    formulaBrandOwnerAddress = currentBrandOwnerParagraph ∧
    purchaseReportingBrandOwnerAddress = oldBrandOwnerParagraph ∧
    purchaseReportingBrandOwnerAddress ≠ currentBrandOwnerParagraph := by decide

def smallerProducerRetainsRegistration : Bool := true
def smallerProducerRetainsRecycledContent : Bool := true
def supplierFulfilsSmallerProducerGeneralEPR : Bool := true

theorem shifting_small_producer_epr_leaves_registration_and_recycled_content_with_the_producer :
    supplierFulfilsSmallerProducerGeneralEPR = true ∧ smallerProducerRetainsRegistration = true ∧
    smallerProducerRetainsRecycledContent = true := by decide

def supplierTargetAfterQualifyingSales (invoiced excludedSales : Nat) : Nat := invoiced - excludedSales

theorem the_small_producer_supplier_target_excludes_specified_downstream_sales :
    supplierTargetAfterQualifyingSales 100 25 = 75 ∧ supplierTargetAfterQualifyingSales 100 0 = 100 := by decide

def packagingCasesAfter2024 : List Nat := [1, 2, 3, 4, 5]
def minimumContentCasesIn2026 : List Nat := [1, 2, 3]
def biodegradableCertificateIssuerIsLocal : Bool := true

theorem category_five_has_its_own_certificate_route_outside_the_three_content_rows :
    packagingCasesAfter2024.contains 5 = true ∧ minimumContentCasesIn2026.contains 5 = false ∧
    biodegradableCertificateIssuerIsLocal = true := by decide

inductive PackagingLabel where
  | industrialComposting | recipientEnvironmentAndTime
  deriving DecidableEq

def mandatoryOtherLabel (isCompostable : Bool) : PackagingLabel :=
  if isCompostable then .industrialComposting else .recipientEnvironmentAndTime

theorem compostable_and_biodegradable_products_use_different_marking_subrules :
    mandatoryOtherLabel true = .industrialComposting ∧
    mandatoryOtherLabel false = .recipientEnvironmentAndTime := by decide

def reuseInitialAddress : String := "ua"
def sellerInsertedAddress : String := "ua"
def amendedAuditorAddress : String := "ua"
def amendedReuseAddress : String := "ub"
def amendedSellerAddress : String := "uc"

theorem the_2026_definition_text_assigns_distinct_labels_after_the_2024_collision :
    reuseInitialAddress = sellerInsertedAddress ∧ amendedAuditorAddress ≠ amendedReuseAddress ∧
    amendedAuditorAddress ≠ amendedSellerAddress ∧ amendedReuseAddress ≠ amendedSellerAddress := by decide

inductive Enforcer where
  | urbanBody | localAuthority | gramPanchayat | districtPanchayat | stateRuralDepartment
  deriving DecidableEq, BEq

def ruralEPRRestrictionEnforcers (withinGram withinDistrict : Bool) : List Enforcer :=
  [.stateRuralDepartment] ++ (if withinGram then [.gramPanchayat] else []) ++
    (if withinDistrict then [.districtPanchayat] else [])

theorem village_and_district_panchayat_enforcement_clauses_can_both_cover_a_location :
    ruralEPRRestrictionEnforcers true true = [.stateRuralDepartment, .gramPanchayat, .districtPanchayat] := by decide

def designatedLocalEnforcer (withinUrban withinOtherAuthority : Bool) : Option Enforcer :=
  if withinUrban then some .urbanBody else if withinOtherAuthority then some .localAuthority else none

theorem the_urban_enforcement_clause_states_a_priority_for_overlap :
    designatedLocalEnforcer true true = some .urbanBody ∧
    designatedLocalEnforcer false true = some .localAuthority := by decide

def ruleTwelveAssistanceAddresses : List String := ["1", "2", "3"]
def addedRuleTwelveEnforcementAddresses : List String := ["3A", "3B", "3C"]

theorem the_assistance_clause_does_not_list_the_new_local_enforcement_addresses :
    addedRuleTwelveEnforcementAddresses.any ruleTwelveAssistanceAddresses.contains = false := by decide

inductive Chair where
  | municipalDepartment | chiefSecretary
  deriving DecidableEq

def originalStateCommitteeChair : Chair := .municipalDepartment
def currentStateCommitteeChair : Chair := .chiefSecretary
def eachQualifyingCommissionerIncluded (population : Nat) : Bool := decide (1000000 ≤ population)

theorem the_2026_committee_changes_the_chair_and_includes_the_million_boundary :
    originalStateCommitteeChair ≠ currentStateCommitteeChair ∧
    eachQualifyingCommissionerIncluded 1000000 = true ∧
    eachQualifyingCommissionerIncluded 999999 = false := by decide

inductive AuditRoute where
  | board | designatedAgency | registeredAuditor
  deriving DecidableEq, BEq

def olderPlasticAuditRoutes : List AuditRoute := [.board, .designatedAgency]
def currentPlasticAuditRoutes : List AuditRoute := [.board, .designatedAgency, .registeredAuditor]

theorem the_2026_rules_add_a_registered_auditor_as_an_optional_route :
    olderPlasticAuditRoutes.contains .registeredAuditor = false ∧
    currentPlasticAuditRoutes.contains .registeredAuditor = true ∧ currentPlasticAuditRoutes.contains .board = true := by decide

def panMasalaReferences : List String := ["4(1)(f)", "4(1)(i)"]
def plasticPanMasalaPackagingPermitted : Bool := false

theorem the_food_packaging_entry_preserves_two_specific_plastics_prohibitions :
    panMasalaReferences = ["4(1)(f)", "4(1)(i)"] ∧ plasticPanMasalaPackagingPermitted = false := by decide

def minimumRecycledContent (percent eligiblePackaging : Nat) : Nat := percent * eligiblePackaging / 100
def categoryOneContentPercent2026 : Nat := 40

theorem the_same_content_rate_yields_different_weights_on_the_three_actor_bases :
    minimumRecycledContent categoryOneContentPercent2026 1000 = 400 ∧
    minimumRecycledContent categoryOneContentPercent2026 800 = 320 ∧
    minimumRecycledContent categoryOneContentPercent2026 500 = 200 := by decide

def categoryThreeContentPercent2026 : Nat := 5

theorem category_three_recycled_content_is_measured_on_the_plastic_layers :
    minimumRecycledContent categoryThreeContentPercent2026 400 = 20 ∧
    minimumRecycledContent categoryThreeContentPercent2026 1000 = 50 := by decide

def fy2025End : Nat := 20260331
def amendmentGazetteHeadingDay : Nat := 20260331
def originalFirstContentRates : List Nat := [30, 10, 5]
def amendedFirstContentRates : List Nat := [30, 10, 5]

theorem the_march_amendment_landed_on_the_last_day_of_its_first_table_year :
    amendmentGazetteHeadingDay = fy2025End ∧ originalFirstContentRates = amendedFirstContentRates := by decide

def draftAvailabilityAsRecited : Nat := 20250603
def draftPrintedGazetteDay : Nat := 20250604
def draftElectronicIdentifierDay : Nat := 20250605

theorem the_draft_availability_recital_precedes_both_printed_publication_markers :
    draftAvailabilityAsRecited < draftPrintedGazetteDay ∧
    draftPrintedGazetteDay < draftElectronicIdentifierDay := by decide

def draftExemptionWithinStatedGrounds (statutory technical : Bool) : Bool := statutory || technical
def amendedContentExemption (statutory documented : Bool) : Bool := statutory && documented

theorem a_technical_problem_alone_no_longer_matches_the_printed_content_exemption :
    draftExemptionWithinStatedGrounds false true = true ∧
    amendedContentExemption false true = false ∧ amendedContentExemption true false = false ∧
    amendedContentExemption true true = true := by decide

def importedPhysicalContentCounted : Bool := false
def importCertificateSatisfies (required purchasedEquivalent : Nat) : Bool :=
  decide (required ≤ purchasedEquivalent)

theorem imported_recycled_material_does_not_count_toward_the_certificate_quantity :
    importedPhysicalContentCounted = false ∧ importCertificateSatisfies 320 320 = true ∧
    importCertificateSatisfies 320 319 = false := by decide

def plasticFoodContentCarryForward (targetYear : Nat) (foodContact : Bool) : Bool :=
  decide (targetYear = 2025) && foodContact
def oneThirdOfExampleShortfall (originalShortfall : Nat) : Nat := originalShortfall / 3

theorem food_contact_shortfall_adds_at_least_a_third_to_each_of_three_years :
    plasticFoodContentCarryForward 2025 true = true ∧ plasticFoodContentCarryForward 2025 false = false ∧
    plasticFoodContentCarryForward 2026 true = false ∧ oneThirdOfExampleShortfall 90 * 3 = 90 := by decide

def rigidReuseCarryForward (targetYear : Nat) (categoryOneRigid : Bool) : Bool :=
  decide (targetYear = 2025) && categoryOneRigid

theorem rigid_reuse_carry_forward_and_food_contact_content_carry_forward_have_distinct_scope :
    rigidReuseCarryForward 2025 true = true ∧ plasticFoodContentCarryForward 2025 false = false ∧
    rigidReuseCarryForward 2026 true = false := by decide

-- Capacity expressed in tenths of a litre or kilogram for the category I table.
def minimumReuseRate2026 (capacityTenths : Nat) (drinkingWater : Bool) : Option Nat :=
  if capacityTenths < 9 then none
  else if capacityTenths < 49 then some 15
  else some (if drinkingWater then 75 else 10)

theorem the_rigid_reuse_table_diverges_at_four_point_nine_for_drinking_water :
    minimumReuseRate2026 8 true = none ∧ minimumReuseRate2026 48 true = some 15 ∧
    minimumReuseRate2026 49 true = some 75 ∧ minimumReuseRate2026 49 false = some 10 := by decide

inductive ReuseSubclause where
  | subtractVirginFromSales | discloseSalesVirginAndRecycled | deductReusedFromCategoryTotal
  deriving DecidableEq

def earlierReuseThree : ReuseSubclause := .subtractVirginFromSales
def laterReuseThree : ReuseSubclause := .discloseSalesVirginAndRecycled
def untouchedReuseFour : ReuseSubclause := .deductReusedFromCategoryTotal

theorem the_2026_reuse_reporting_substitution_does_not_restate_the_old_measurement_formula :
    earlierReuseThree ≠ laterReuseThree ∧ laterReuseThree = .discloseSalesVirginAndRecycled ∧
    untouchedReuseFour ≠ earlierReuseThree := by decide

def actualBrandContentParent : String := "7.4"
def printedBrandContentAmendmentParent : String := "7.4(b)"

theorem the_brand_owner_content_substitution_is_nested_under_the_reuse_clause :
    actualBrandContentParent ≠ printedBrandContentAmendmentParent ∧
    printedBrandContentAmendmentParent = "7.4(b)" := by decide

def contentGuidanceDeadlineMonths : Nat := 6
def obligatedAnnualMonth : Nat := 6

theorem the_ordinary_june_filing_falls_within_the_six_month_guidance_window :
    3 + contentGuidanceDeadlineMonths = 9 ∧ obligatedAnnualMonth < 3 + contentGuidanceDeadlineMonths := by decide

def novemberFoodDraftNoticeDate : Nat := 20261103
def earliestIllustrativeEndOfConsultation : Nat := 20270102
def legalAuditCutoff : Nat := 20261210

theorem the_november_food_packaging_proposal_is_still_within_its_stated_notice_window :
    novemberFoodDraftNoticeDate < legalAuditCutoff ∧ legalAuditCutoff < earliestIllustrativeEndOfConsultation := by decide

inductive PanchayatLevel where
  | village | district
  deriving DecidableEq

def sopNamesFormVPartB : PanchayatLevel := .village
def gazetteFormVPartB : PanchayatLevel := .district

theorem the_characterisation_sop_names_a_different_panchayat_for_form_v_b :
    sopNamesFormVPartB ≠ gazetteFormVPartB ∧ gazetteFormVPartB = .district := by decide

def aprilEnd2026 : Nat := 31 + 28 + 31 + 30
def juneEnd2026 : Nat := aprilEnd2026 + 31 + 30
def ministryPlasticMemoDay : Nat := juneEnd2026 + 31 + 28
def octoberEnd2026 : Nat := juneEnd2026 + 31 + 31 + 30 + 31
def decemberEnd2026 : Nat := octoberEnd2026 + 30 + 31

theorem the_2026_plastic_return_order_follows_both_ordinary_deadlines_and_separates_new_dates :
    ministryPlasticMemoDay - aprilEnd2026 = 120 ∧ ministryPlasticMemoDay - juneEnd2026 = 59 ∧
    octoberEnd2026 - aprilEnd2026 = 184 ∧ decemberEnd2026 - juneEnd2026 = 184 := by decide

def originalPortalOperationsEnded : Nat := 20260628
def commonPortalRegistrationNoticeDate : Nat := 20260827
def scheduleRegistrationEnumeratesSeller : Bool := false
def ruleThirteenRequiresSellerApplication : Bool := true

theorem the_common_portal_seller_notice_has_a_separate_registration_rule_to_read_with_the_schedule :
    originalPortalOperationsEnded < commonPortalRegistrationNoticeDate ∧
    scheduleRegistrationEnumeratesSeller = false ∧ ruleThirteenRequiresSellerApplication = true := by decide

def rawMaterialQuarterlyRuleThirteenRecipients : List Regulator := [.cpcb, .stateBoardOrCommittee]
def rawMaterialQuarterlyRuleSeventeenRecipients : List Regulator := [.stateBoardOrCommittee]

theorem two_raw_material_quarterly_directions_list_different_recipients :
    rawMaterialQuarterlyRuleThirteenRecipients.contains .cpcb = true ∧
    rawMaterialQuarterlyRuleSeventeenRecipients.contains .cpcb = false ∧
    rawMaterialQuarterlyRuleSeventeenRecipients.contains .stateBoardOrCommittee = true := by decide

def scheduleProcessingDays : Nat := 14
def plasticDeemedRegistrationDays : Nat := 30
def plasticDeemedRegistration (complete granted : Bool) (elapsed : Nat) : Bool :=
  complete && !granted && decide (plasticDeemedRegistrationDays ≤ elapsed)

theorem the_plastic_registration_processing_target_and_deeming_threshold_differ :
    scheduleProcessingDays < plasticDeemedRegistrationDays ∧
    plasticDeemedRegistration true false 14 = false ∧ plasticDeemedRegistration true false 30 = true ∧
    plasticDeemedRegistration false false 30 = false := by decide

def urbanFormPartCEnforcementRows : List Nat := [1, 2, 3, 4, 5, 6, 7, 9, 11]

theorem the_urban_enforcement_form_skips_two_subitem_numbers :
    urbanFormPartCEnforcementRows.contains 7 = true ∧
    urbanFormPartCEnforcementRows.contains 8 = false ∧
    urbanFormPartCEnforcementRows.contains 9 = true ∧
    urbanFormPartCEnforcementRows.contains 10 = false ∧
    urbanFormPartCEnforcementRows.contains 11 = true := by decide

def noticeContinuesTransactionRecording (counterpartyRegistered smallBrandOwner processorRelated : Bool) : Bool :=
  counterpartyRegistered || smallBrandOwner || processorRelated
def scheduleGeneralDealingNeedsRegistration : Bool := true

theorem the_plastic_portal_notice_excepted_recording_scenarios_are_distinct_from_the_dealing_rule :
    noticeContinuesTransactionRecording false true false = true ∧
    noticeContinuesTransactionRecording false false true = true ∧
    noticeContinuesTransactionRecording false false false = false ∧
    scheduleGeneralDealingNeedsRegistration = true := by decide

end IndiaPlasticPackaging
