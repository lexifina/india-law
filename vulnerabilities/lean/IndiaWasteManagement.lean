import Lean

/-!
# Solid waste and construction waste rules

The inputs transcribe selected provisions, schedules, forms and court records.
Dates use YYYYMMDD ordering unless a definition explicitly uses months.
The audit identifies the source and the assumptions of each model.
-/

namespace IndiaWasteManagement

def draftConstructionStart : Nat := 20250401
def wasteRulesStart : Nat := 20260401
def constructionFirstTargetYear : Nat × Nat := (20250401, 20260331)
def constructionRecyclingPercent : List Nat := [25, 50, 75, 100]

theorem the_first_construction_recycling_target_year_ended_before_commencement :
    draftConstructionStart = constructionFirstTargetYear.1 ∧
    constructionFirstTargetYear.2 < wasteRulesStart ∧
    constructionRecyclingPercent.head? = some 25 := by decide

def priorFinancialYear (firstYear : Nat) : Nat := firstYear - 1
def firstOperativeRecyclingPercent : Option Nat := (constructionRecyclingPercent.drop 1).head?

theorem the_first_current_year_recycling_target_uses_precommencement_waste :
    priorFinancialYear 2026 = 2025 ∧ firstOperativeRecyclingPercent = some 50 := by decide

def firstScheduleCaptionRule : Nat × Nat := (4, 2)
def producerRecyclingDutyRule : Nat × Nat := (4, 1)

theorem the_construction_recycling_schedule_caption_points_to_registration :
    firstScheduleCaptionRule = (4, 2) ∧
    firstScheduleCaptionRule ≠ producerRecyclingDutyRule := by decide

def oldConstructionPlanRequired (dayTonnes monthProjectTonnes : Nat) : Bool :=
  decide (20 ≤ dayTonnes ∨ 300 ≤ monthProjectTonnes)
def constructionProducer (buildingProject : Bool) (builtUpArea : Nat) : Bool :=
  buildingProject && decide (20000 ≤ builtUpArea)

theorem construction_producer_coverage_uses_area_where_the_old_plan_used_tonnage :
    oldConstructionPlanRequired 25 100 = true ∧ constructionProducer true 19999 = false ∧
    oldConstructionPlanRequired 19 299 = false ∧ constructionProducer true 20000 = true := by decide

def meetsMaterialTarget (percent recycled denominator : Nat) : Bool :=
  decide (percent * denominator ≤ 100 * recycled)
def virginMaterial (total recycled : Nat) : Nat := total - recycled

theorem the_two_printed_construction_denominators_can_change_the_outcome :
    meetsMaterialTarget 25 20 (virginMaterial 100 20) = true ∧
    meetsMaterialTarget 25 20 100 = false := by decide

def constructionUtilisation : List Nat := [5, 10, 15, 20, 25]
def roadUtilisation : List Nat := [5, 5, 10, 10, 15]
def utilisationTarget (schedule : List Nat) (relevantYear : Nat) : Option Nat :=
  if relevantYear < 2026 then none else (schedule.drop (min (relevantYear - 2026) 4)).head?

theorem buildings_and_roads_select_target_years_using_different_events :
    utilisationTarget constructionUtilisation 2027 = some 10 ∧
    utilisationTarget constructionUtilisation 2028 = some 15 ∧
    utilisationTarget roadUtilisation 2028 = some 10 ∧
    utilisationTarget roadUtilisation 2027 = some 5 := by decide

def constructionDenominations : List Nat := [100, 200, 500, 1000]
-- The factors are expressed in tenths. Both Gazette examples yield whole tonnes.
def eligibleExampleTonnes (weightTenths : Nat) : Nat := 100 * 8 * weightTenths / 100
def exactCertificateAmount (tonnes : Nat) : Bool := tonnes % 100 == 0

theorem the_gazette_examples_do_not_fit_exact_whole_certificate_denominations :
    eligibleExampleTonnes 12 = 96 ∧ eligibleExampleTonnes 10 = 80 ∧
    exactCertificateAmount (eligibleExampleTonnes 12) = false ∧
    exactCertificateAmount (eligibleExampleTonnes 10) = false ∧
    constructionDenominations.all exactCertificateAmount = true := by decide

def purchaseCapHundredths (current past : Nat) : Nat := 105 * current + 100 * past
def canPurchaseOneCertificate (current past : Nat) : Bool :=
  constructionDenominations.any (fun tonnes => decide (100 * tonnes ≤ purchaseCapHundredths current past))

theorem a_ninety_tonne_liability_can_be_smaller_than_any_permitted_purchase :
    purchaseCapHundredths 90 0 = 9450 ∧ canPurchaseOneCertificate 90 0 = false ∧
    canPurchaseOneCertificate 100 0 = true := by decide

def recognisedRecycling (producer recycler store : Nat) : Nat :=
  min producer (min recycler store)

theorem the_lowest_cross_verified_recycling_amount_controls :
    recognisedRecycling 110 95 100 = 95 ∧
    recognisedRecycling 110 95 0 = 0 := by decide

def monthNumber (year month : Nat) : Nat := year * 12 + month
def constructionPortalLeadMonths : Nat := 6
def solidWastePortalMonths : Nat := 6

theorem the_two_portal_deadlines_run_from_different_starting_events :
    monthNumber 2025 4 + constructionPortalLeadMonths = monthNumber 2025 10 ∧
    monthNumber 2025 10 < monthNumber 2026 4 ∧
    monthNumber 2026 4 + solidWastePortalMonths = monthNumber 2026 10 := by decide

def constructionNotificationDay : Nat := 2
def constructionGazetteHeadingDay : Nat := 4

theorem both_printed_construction_publication_dates_put_the_facility_anniversary_in_april :
    20260400 + constructionNotificationDay = 20260402 ∧
    20260400 + constructionGazetteHeadingDay = 20260404 ∧
    wasteRulesStart < 20260400 + constructionNotificationDay := by decide

def constructionLocalAnnualMonthDay : Nat := 430
def constructionEntityDataMonthDay : Nat := 515
def constructionOperatorReturnMonthDay : Nat := 530

theorem construction_local_reports_can_fall_due_before_the_entity_data_and_return :
    constructionLocalAnnualMonthDay < constructionEntityDataMonthDay ∧
    constructionEntityDataMonthDay < constructionOperatorReturnMonthDay := by decide

def constructionHalfYearEnd : Nat := 20260331
def constructionFirstAprilFiling : Nat := 20260415

theorem the_first_april_construction_filing_refers_to_a_precommencement_half_year :
    constructionHalfYearEnd < wasteRulesStart ∧ wasteRulesStart < constructionFirstAprilFiling := by decide

def constructionStorageDayLimit (spaceConstraint priorApproval : Bool) : Option Nat :=
  if spaceConstraint then some (if priorApproval then 180 else 120) else none

theorem the_fixed_storage_clock_is_expressly_tied_to_space_constraints :
    constructionStorageDayLimit true false = some 120 ∧
    constructionStorageDayLimit true true = some 180 ∧
    constructionStorageDayLimit false true = none := by decide

def firstConstructionAppealDeposit : Nat := 0
def secondConstructionAppealDeposit (compensationDecision : Bool) : Option Nat :=
  if compensationDecision then some 20 else none
def constructionAppealDays : Nat := 30
def constructionDisposalDays : Nat := 60

theorem construction_compensation_has_a_distinct_second_appeal_gate :
    firstConstructionAppealDeposit = 0 ∧ secondConstructionAppealDeposit true = some 20 ∧
    secondConstructionAppealDeposit false = none ∧ constructionAppealDays < constructionDisposalDays := by decide

def constructionRefundPercent (cureYear : Nat) (overgeneratedOnFalseInformation : Bool) : Nat :=
  if overgeneratedOnFalseInformation then 0 else (([0, 85, 60, 30].drop cureYear).head?).getD 0

theorem construction_compensation_refunds_decline_and_the_false_information_bar_controls :
    ([1, 2, 3, 4].map (fun year => constructionRefundPercent year false)) = [85, 60, 30, 0] ∧
    constructionRefundPercent 1 true = 0 := by decide

def oldConstructionSchedules : List Nat := [1, 2, 3]
def oldConstructionFormFourSchedule : Nat := 4

theorem the_old_construction_annual_report_form_names_an_absent_schedule :
    oldConstructionSchedules.contains oldConstructionFormFourSchedule = false ∧
    oldConstructionSchedules.contains 3 = true := by decide

def ncrDeclarationRequired (listedCity demolitionBeforeBuilding : Bool) (plotArea : Nat) : Bool :=
  listedCity && demolitionBeforeBuilding && decide (200 ≤ plotArea)

theorem the_ncr_demolition_declaration_can_apply_below_the_national_producer_area :
    ncrDeclarationRequired true true 200 = true ∧
    ncrDeclarationRequired true true 199 = false ∧
    ncrDeclarationRequired false true 200 = false ∧
    constructionProducer true 400 = false := by decide

def isPrecommencementEvent (eventDate : Nat) : Bool := decide (eventDate < wasteRulesStart)
def savedWasteRulesYears : List Nat := [2016, 2016]

theorem both_successor_notifications_save_conduct_before_the_shared_start :
    savedWasteRulesYears = [2016, 2016] ∧
    isPrecommencementEvent 20260331 = true ∧ isPrecommencementEvent 20260401 = false := by decide

def oldVillageCoverage (population : Nat) : Bool := decide (3000 < population)
def currentRuralCoverage (ruralLocalBody : Bool) : Bool := ruralLocalBody

theorem the_successor_covers_rural_areas_below_the_amended_village_threshold :
    oldVillageCoverage 3000 = false ∧ oldVillageCoverage 3001 = true ∧
    currentRuralCoverage true = true := by decide

def oldSolidWasteBulkByQuantity (averageKgPerDay : Nat) : Bool := decide (100 < averageKgPerDay)
def solidWasteBulkByArea (coveredEntity : Bool) (floorArea : Nat) : Bool :=
  coveredEntity && decide (20000 ≤ floorArea)

theorem the_new_solid_waste_floor_area_branch_does_not_require_high_waste_tonnage :
    oldSolidWasteBulkByQuantity 70 = false ∧ solidWasteBulkByArea true 20000 = true ∧
    solidWasteBulkByArea true 19999 = false := by decide

inductive WasteStream where
  | biodegradable | nonbiodegradable | domesticHazardous | wet | dry | sanitary | specialCare
  deriving DecidableEq, BEq

def oldSourceStreams : List WasteStream := [.biodegradable, .nonbiodegradable, .domesticHazardous]
def currentSourceStreams : List WasteStream := [.wet, .dry, .sanitary, .specialCare]

theorem sanitary_waste_has_its_own_stream_in_the_new_source_rule :
    oldSourceStreams.length = 3 ∧ currentSourceStreams.length = 4 ∧
    oldSourceStreams.contains .sanitary = false ∧ currentSourceStreams.contains .sanitary = true := by decide

def firstSolidWasteAnnualMonthDay : Nat := 630
def solidPortalAnniversaryMonth : Nat := 4 + solidWastePortalMonths

theorem the_solid_waste_annual_reporting_date_precedes_the_portal_outer_window :
    firstSolidWasteAnnualMonthDay < solidPortalAnniversaryMonth * 100 ∧
    solidPortalAnniversaryMonth = 10 := by decide

def scheduleDirectsLandfill (adequateProcessing : Bool) : Bool := !adequateProcessing
def passesSpecialDepositConditions (adequateProcessing hasProcessingLink : Bool) : Bool :=
  !adequateProcessing && hasProcessingLink

theorem a_landfill_without_a_processing_link_exposes_a_literal_textual_tension :
    scheduleDirectsLandfill false = true ∧ passesSpecialDepositConditions false false = false ∧
    passesSpecialDepositConditions false true = true := by decide

abbrev RuleAddress := Nat × Nat × Nat
def authorisationFormCaptions : List RuleAddress := [(14, 1, 3), (14, 1, 5)]
def actualAuthorisationRules : List RuleAddress := [(41, 1, 3), (41, 1, 5)]

theorem two_solid_waste_authorisation_forms_point_to_the_landfill_rule :
    authorisationFormCaptions.map (fun address => address.1) = [14, 14] ∧
    actualAuthorisationRules.map (fun address => address.1) = [41, 41] ∧
    (authorisationFormCaptions.any actualAuthorisationRules.contains) = false := by decide

def ruralReportFormCaption : RuleAddress := (40, 2, 15)
def ruralReportFormRule : RuleAddress := (40, 2, 14)

theorem the_rural_annual_report_form_points_to_the_grievance_clause :
    ruralReportFormCaption = (40, 2, 15) ∧ ruralReportFormCaption ≠ ruralReportFormRule := by decide

def ruralScheduleMonths (population : Nat) : List Nat :=
  [(decide (20000 ≤ population), 18), (decide (10000 ≤ population ∧ population ≤ 20000), 24),
    (decide (population ≤ 10000), 36)].filterMap (fun row => if row.1 then some row.2 else none)

theorem both_rural_population_boundaries_can_match_two_schedule_rows :
    ruralScheduleMonths 10000 = [24, 36] ∧ ruralScheduleMonths 20000 = [18, 24] ∧
    ruralScheduleMonths 15000 = [24] := by decide

def urbanScheduleMonths (population : Nat) : List Nat :=
  [(decide (1000000 < population), 18),
    (decide (500000 ≤ population ∧ population ≤ 1000000), 24),
    (true, 36)].filterMap (fun row => if row.1 then some row.2 else none)

theorem the_all_urban_areas_row_also_reads_on_larger_cities :
    urbanScheduleMonths 1100000 = [18, 36] ∧ urbanScheduleMonths 750000 = [24, 36] ∧
    urbanScheduleMonths 400000 = [36] := by decide

def coprocessingPrintedReference : Nat × Nat := (11, 1)
def energyThresholdRule : Nat × Nat := (13, 1)

theorem the_coprocessing_rule_points_to_the_industrial_table :
    coprocessingPrintedReference = (11, 1) ∧ coprocessingPrintedReference ≠ energyThresholdRule := by decide

def landfillCalorificBar (kcalPerKg : Nat) : Bool := decide (1500 ≤ kcalPerKg)
def coprocessingCalorificTest (kcalPerKg : Nat) : Bool := decide (1500 < kcalPerKg)

theorem exactly_fifteen_hundred_passes_only_the_inclusive_calorific_test :
    landfillCalorificBar 1500 = true ∧ coprocessingCalorificTest 1500 = false ∧
    coprocessingCalorificTest 1501 = true := by decide

def scheduleEWasteYear : Nat := 2016
def supersedingEWasteYear : Nat := 2022
def supersedingEWasteStart : Nat := 20230401

theorem the_solid_waste_schedule_names_the_superseded_e_waste_rules :
    scheduleEWasteYear < supersedingEWasteYear ∧ supersedingEWasteStart < wasteRulesStart := by decide

def scheduleRuralOutreachCaption : RuleAddress := (40, 2, 19)
def ruralDoorCollectionScheduleRule : RuleAddress := (40, 2, 18)

theorem the_rural_schedule_caption_points_to_awareness_instead_of_door_collection :
    scheduleRuralOutreachCaption = (40, 2, 19) ∧
    scheduleRuralOutreachCaption ≠ ruralDoorCollectionScheduleRule := by decide

def wetWasteCertificateCanIssue (registeredBody facilityReport : Bool) : Bool :=
  registeredBody && facilityReport
def wetWasteOutsourcePath (existing unableToProcess localExemption : Bool) : Bool :=
  existing && unableToProcess && localExemption

theorem wet_waste_certificates_have_distinct_exemption_and_issuance_gates :
    wetWasteOutsourcePath true true true = true ∧ wetWasteOutsourcePath false true true = false ∧
    wetWasteOutsourcePath true true false = false ∧ wetWasteCertificateCanIssue true false = false ∧
    wetWasteCertificateCanIssue true true = true := by decide

inductive GuidelineStage where
  | draftForConsultation | issued
  deriving DecidableEq

def compensationDraftMeetings : List Nat := [20261005, 20261009, 20261015, 20261022, 20261029]
def compensationDraftPlaced : Nat := 20261126
def compensationStatusAtDecemberHearing : GuidelineStage := .draftForConsultation

theorem the_december_order_records_a_consultation_stage_after_five_drafting_meetings :
    compensationDraftMeetings.length = 5 ∧ compensationDraftMeetings.getLast? = some 20261029 ∧
    compensationDraftPlaced < 20261201 ∧ compensationStatusAtDecemberHearing ≠ .issued := by decide

def legacyAffidavitOutstandingAtSeptemberHearing : Bool := true
def stateReportedLegacyAffidavitFiled : Nat := 20261130
def amravatiRemediationMonth : Nat := 202705

theorem the_court_record_distinguishes_a_late_legacy_affidavit_from_remediation :
    legacyAffidavitOutstandingAtSeptemberHearing = true ∧
    20260929 < stateReportedLegacyAffidavitFiled ∧
    stateReportedLegacyAffidavitFiled < amravatiRemediationMonth * 100 := by decide

inductive CompensationStep where
  | restoration | statutoryPenalty
  deriving DecidableEq, BEq

def solidWasteRemedies : List CompensationStep := [.restoration, .statutoryPenalty]
def implementationCommitteeRule : Nat := 18
def monitoringCommitteeRule : Nat := 22

theorem compensation_is_separate_from_penalties_and_the_two_committees_have_distinct_mandates :
    solidWasteRemedies.contains .restoration = true ∧ solidWasteRemedies.contains .statutoryPenalty = true ∧
    implementationCommitteeRule ≠ monitoringCommitteeRule := by decide

end IndiaWasteManagement
