import Lean

/-!
# Delhi Jan Vishwas amendments of 2026

The models use the provision labels, predicates, alternatives and amounts
transcribed in the audit. They check their consequences under the stated
readings. Questions of statutory construction and individual facts remain
inputs to the models.
-/

namespace IndiaDelhiJanVishwas2026

def shortTitleAndCommencementEnglish : Option Nat × Nat := (some 2, 3)
def shortTitleAndCommencementHindi : Option Nat × Nat := (none, 1)
def shortTitleAndCommencementBill : Option Nat × Nat := (some 1, 2)

theorem the_short_title_and_commencement_have_three_printed_numberings :
    shortTitleAndCommencementEnglish ≠ shortTitleAndCommencementHindi ∧
      shortTitleAndCommencementEnglish ≠ shortTitleAndCommencementBill ∧
      shortTitleAndCommencementHindi ≠ shortTitleAndCommencementBill := by decide

def layingLabelEnglish : Nat := 4
def layingLabelHindi : Nat := 2
def layingLabelBill : Nat := 2
def orderMakingLabel : Nat := 1
def firstPublicationOfOrderRequired : Bool := true

theorem the_laying_label_changes_but_the_order_reference_remains :
    layingLabelEnglish ≠ layingLabelBill ∧ layingLabelHindi = layingLabelBill ∧
      orderMakingLabel = 1 ∧ firstPublicationOfOrderRequired = true := by decide

def shopsGeneralMinimum : Option Nat := some 10000
def industryConstructionMinimum : Option Nat := none
def revisionMinimumIncrement (minimum : Option Nat) : Option Nat := minimum.map (· / 10)

theorem periodic_revision_can_calculate_from_a_stated_minimum_only :
    revisionMinimumIncrement shopsGeneralMinimum = some 1000 ∧
      revisionMinimumIncrement industryConstructionMinimum = none := by decide

def industryScheduleIdentifier : Nat × Nat := (2010, 1)
def industryActIdentifier : Nat × Nat := (2010, 8)

theorem the_industry_schedule_and_principal_act_give_different_numbers :
    industryScheduleIdentifier.1 = industryActIdentifier.1 ∧
      industryScheduleIdentifier.2 ≠ industryActIdentifier.2 := by decide

def industryOmittedSections : List Nat := [28, 29]
def industryInsertionAnchor : Nat := 28
def industryInsertedSections : List (Nat × Char) := [(28, 'A'), (28, 'B')]
def sectionsAfterIndustryOmission : List Nat :=
  [27, 28, 29, 30].filter (fun number => !industryOmittedSections.contains number)

theorem the_industry_insertion_names_an_anchor_removed_by_the_prior_direction :
    sectionsAfterIndustryOmission.contains industryInsertionAnchor = false ∧
      industryInsertedSections.map Prod.fst = [industryInsertionAnchor, industryInsertionAnchor] := by decide

def formerIndustryOfficerDefence (withoutKnowledge dueDiligence : Bool) : Bool :=
  withoutKnowledge && dueDiligence
def amendedIndustryOfficerDefence (withoutKnowledge dueDiligence : Bool) : Bool :=
  withoutKnowledge || dueDiligence

theorem either_fact_now_satisfies_the_ordinary_company_officer_defence :
    formerIndustryOfficerDefence true false = false ∧
      formerIndustryOfficerDefence false true = false ∧
      amendedIndustryOfficerDefence true false = true ∧
      amendedIndustryOfficerDefence false true = true ∧
      amendedIndustryOfficerDefence false false = false := by decide

def shopsCivilPenaltySections : List Nat := [40, 41]
def shopsGeneralPenaltyExceptions : List Nat := [33, 41, 42]
def shopsExpressAdjudicationSections : List Nat := [40]

theorem the_shops_false_entry_penalty_is_outside_the_express_order_power :
    shopsCivilPenaltySections.contains 41 = true ∧
      shopsGeneralPenaltyExceptions.contains 41 = true ∧
      shopsExpressAdjudicationSections.contains 41 = false := by decide

def shopsAppealDays : Nat := 60
def shopsLateAdmissionHindiDays : Nat := 30
def shopsLateAdmissionEnglishDays : Nat := 60

theorem a_forty_five_day_shops_appeal_falls_between_the_hindi_thresholds :
    shopsLateAdmissionHindiDays < 45 ∧ 45 ≤ shopsAppealDays ∧
      45 ≤ shopsLateAdmissionEnglishDays := by decide

def shopsSection33DailyBefore : Nat := 5
def shopsSection33DailyAfter : Nat × Nat := (250, 500)
def shopsSection33AccrualDays (contraventionDays : Nat) : Nat := contraventionDays

theorem the_shops_recordkeeping_substitution_leaves_a_daily_unit :
    shopsSection33DailyBefore * shopsSection33AccrualDays 3 = 15 ∧
      shopsSection33DailyAfter.1 * shopsSection33AccrualDays 3 = 750 ∧
      shopsSection33DailyAfter.2 * shopsSection33AccrualDays 3 = 1500 := by decide

def electricityScheduleIdentifier : Nat × Nat := (2000, 2)
def electricityPrincipalIdentifier : Nat × Nat := (2001, 2)
def electricityTitleYear : Nat := 2000
def marketsScheduleIdentifier : Nat × Nat := (1999, 7)
def marketsPrincipalIdentifier : Nat × Nat := (1999, 7)
def marketsTitleYear : Nat := 1998

theorem the_electricity_year_follows_the_title_while_the_markets_year_follows_the_enactment :
    electricityScheduleIdentifier.1 = electricityTitleYear ∧
      electricityScheduleIdentifier ≠ electricityPrincipalIdentifier ∧
      marketsScheduleIdentifier = marketsPrincipalIdentifier ∧
      marketsScheduleIdentifier.1 ≠ marketsTitleYear := by decide

def nyaya : String := "Bharatiya Nyaya Sanhita"
def procedure : String := "Bharatiya Nagarik Suraksha Sanhita"
def criminalCodeIdentifiers : List (String × Nat) := [(nyaya, 45), (procedure, 46)]
def electricityCivilCourtEnglish : String × Nat := (nyaya, 46)
def electricityCivilCourtHindi : String × Nat := (procedure, 46)

theorem the_electricity_civil_court_reference_crosses_criminal_code_identifiers :
    criminalCodeIdentifiers.contains electricityCivilCourtEnglish = false ∧
      criminalCodeIdentifiers.contains electricityCivilCourtHindi = true := by decide

def electricityPublicServantEnglish : String × Nat := ("Bharatiya Nagrik Sanhita", 45)
def electricityPublicServantHindi : String × Nat := (nyaya, 45)
def nyayaPublicServantAddress : Nat × Nat := (2, 28)
def electricityPublicServantAddress : Nat × Nat := (2, 28)

theorem the_public_servant_reference_has_the_nyaya_number_with_a_different_english_title :
    electricityPublicServantAddress = nyayaPublicServantAddress ∧
      criminalCodeIdentifiers.contains electricityPublicServantEnglish = false ∧
      criminalCodeIdentifiers.contains electricityPublicServantHindi = true := by decide

def electricityDelhiCeilings : Nat × Nat := (100000, 6000)
def electricityUnionInitial : Nat × Nat := (10000, 500000)
def electricityUnionDaily : Nat × Nat := (1000, 10000)
def electricityUnionCommencement : Nat × Nat := (6, 1)

theorem the_central_and_delhi_commission_penalties_have_different_stated_bounds :
    electricityUnionInitial.2 > electricityDelhiCeilings.1 ∧
      electricityUnionDaily.2 > electricityDelhiCeilings.2 ∧
      electricityUnionInitial.1 = 10000 ∧ electricityUnionDaily.1 = 1000 ∧
      electricityUnionCommencement = (6, 1) := by decide

def electricitySection43NamedActs : List Nat := [1910, 1948]
def electricitySection48NamedActs : List Nat := [1910, 1948]
def electricityUnionSection185Repeals : List Nat := [1910, 1948, 1998]

theorem the_delhi_electricity_provisions_retain_two_acts_in_the_union_repeal_list :
    electricitySection43NamedActs.all electricityUnionSection185Repeals.contains = true ∧
      electricitySection48NamedActs = electricitySection43NamedActs ∧
      electricitySection43NamedActs.length = 2 := by decide

def accommodationOrdinaryAppealSubsection : Nat := 1
def accommodationLateAdmissionSubsection : Nat := 2
def accommodationDisposalTarget : Nat := 2

theorem the_accommodation_disposal_clock_points_to_condonation :
    accommodationDisposalTarget = accommodationLateAdmissionSubsection ∧
      accommodationDisposalTarget ≠ accommodationOrdinaryAppealSubsection := by decide

def accommodationRepealEffective (appointedDay : Option Nat) (day : Nat) : Bool :=
  appointedDay.any (fun start => start ≤ day)

theorem publication_alone_does_not_fill_the_accommodation_repeal_commencement_condition :
    accommodationRepealEffective none 25 = false ∧
      accommodationRepealEffective (some 28) 25 = false ∧
      accommodationRepealEffective (some 28) 28 = true := by decide

inductive AccommodationProvision where
  | commencement | savings | registration | certification | adjudication | penaltyAppeal
  deriving DecidableEq, BEq

def repealActProvisions : List AccommodationProvision := [.commencement, .savings]
def legacyAccommodationProcedures : List AccommodationProvision :=
  [.registration, .certification, .adjudication, .penaltyAppeal]

theorem the_repeal_act_has_no_substantive_counterparts_for_the_named_procedures :
    (legacyAccommodationProcedures.filter repealActProvisions.contains).isEmpty = true ∧
      repealActProvisions.contains .savings = true := by decide

def marketsProcedureEditTarget : Nat := 2
def marketsCivilCourtClause : Nat := 3
def marketsPowersClause : Nat := 2

theorem the_markets_procedure_edit_names_the_powers_clause :
    marketsProcedureEditTarget = marketsPowersClause ∧
      marketsProcedureEditTarget ≠ marketsCivilCourtClause := by decide

def marketsEnglishDirections : Nat := 15
def marketsHindiDirections : Nat := 16
def marketsEnglishChapterHeadingEdit : Option Nat := none
def marketsHindiChapterHeadingEdit : Option Nat := some 14

theorem the_markets_hindi_schedule_adds_a_chapter_heading_direction :
    marketsHindiDirections = marketsEnglishDirections + 1 ∧
      marketsEnglishChapterHeadingEdit ≠ marketsHindiChapterHeadingEdit := by decide

def marketsBylawEnglish : Nat × Nat × Option Nat := (5000, 100, none)
def marketsBylawHindi : Nat × Nat × Option Nat := (25000, 500, some 25000)

theorem the_markets_bylaw_penalty_has_different_figures_in_the_two_texts :
    marketsBylawEnglish.1 < marketsBylawHindi.1 ∧
      marketsBylawEnglish.2.1 < marketsBylawHindi.2.1 ∧
      marketsBylawEnglish.2.2 ≠ marketsBylawHindi.2.2 := by decide

def marketsAdjudicationSections : List Nat := [103, 104, 105, 106, 108]
def marketsRuleBreachPenaltySection : Nat := 116
def marketsRuleBreachCivilCeiling : Nat := 25000

theorem the_markets_rule_breach_penalty_is_outside_the_new_express_adjudication_list :
    marketsAdjudicationSections.contains marketsRuleBreachPenaltySection = false ∧
      marketsAdjudicationSections.contains 108 = true ∧
      marketsRuleBreachCivilCeiling = 25000 := by decide

def marketsInformationNoticeMinDays : Nat := 10
def marketsNonResponseCivil (noticeDays : Nat) (noReason deadlineMissed : Bool) : Bool :=
  decide (marketsInformationNoticeMinDays ≤ noticeDays) && noReason && deadlineMissed
def marketsAdjudication106Clauses : List Char := ['a']

theorem the_markets_nonresponse_branch_requires_notice_and_covers_a_different_clause_from_falsehood :
    marketsNonResponseCivil 9 true true = false ∧ marketsNonResponseCivil 10 true true = true ∧
      marketsNonResponseCivil 10 true false = false ∧
      marketsAdjudication106Clauses.contains 'a' = true ∧
      marketsAdjudication106Clauses.contains 'b' = false := by decide

inductive MarketsConduct where
  | obstructAudit | ignoreReviewOrder | obstructSeizure | refuseDelivery
  deriving DecidableEq, BEq

def marketsOldSeizurePenalty : List MarketsConduct := [.obstructSeizure, .refuseDelivery]
def marketsNewSpecialPenalty : List MarketsConduct := [.obstructAudit, .ignoreReviewOrder, .refuseDelivery]

theorem the_markets_new_specific_penalty_keeps_refusal_and_drops_the_standalone_seizure_obstruction_branch :
    marketsOldSeizurePenalty.contains .obstructSeizure = true ∧
      marketsNewSpecialPenalty.contains .obstructSeizure = false ∧
      marketsNewSpecialPenalty.contains .refuseDelivery = true := by decide

inductive WaterCompensationStep where
  | amountConsideredByBoard | memberWithPriorCEOApproval | appealToNotifiedAuthority | determinationOnBoardApplication
  deriving DecidableEq

def waterCompensationEnglish : WaterCompensationStep × WaterCompensationStep :=
  (.amountConsideredByBoard, .appealToNotifiedAuthority)
def waterCompensationHindi : WaterCompensationStep × WaterCompensationStep :=
  (.memberWithPriorCEOApproval, .determinationOnBoardApplication)

theorem the_water_compensation_texts_name_different_amount_and_dispute_steps :
    waterCompensationEnglish.1 ≠ waterCompensationHindi.1 ∧
      waterCompensationEnglish.2 ≠ waterCompensationHindi.2 := by decide

def waterAppointmentEnglish : List Nat := [91, 107]
def waterOrderEnglish : List Nat := [91, 10]
def waterAppointmentHindi : List Nat := [91, 97]
def waterOrderHindi : List Nat := [91, 97]
def waterWorksObstruction : Nat := 107
def waterDelegatedDecisionAppeal : Nat := 97

theorem the_water_appointment_and_order_lists_name_different_sections :
    waterAppointmentEnglish.contains waterWorksObstruction = true ∧
      waterOrderEnglish.contains waterWorksObstruction = false ∧
      waterOrderEnglish.contains 10 = true ∧
      waterAppointmentHindi = waterOrderHindi ∧
      waterOrderHindi.contains waterDelegatedDecisionAppeal = true ∧
      waterOrderHindi.contains waterWorksObstruction = false := by decide

def waterDomesticFirstTier : Nat × Nat := (500, 25000)
def waterDomesticSecondTier : Nat × Nat := (1000, 50000)
def waterNonDomesticFirstTier : Nat × Nat := (500, 50000)
def waterNonDomesticSecondTier : Nat × Nat := (1000, 100000)

theorem the_water_building_notice_upper_thresholds_overlap :
    400 ≤ waterDomesticFirstTier.1 ∧ 400 ≤ waterDomesticSecondTier.1 ∧
      waterDomesticFirstTier.2 ≠ waterDomesticSecondTier.2 ∧
      400 ≤ waterNonDomesticFirstTier.1 ∧ 400 ≤ waterNonDomesticSecondTier.1 ∧
      waterNonDomesticFirstTier.2 ≠ waterNonDomesticSecondTier.2 := by decide

def waterMisuseAddress : Nat × Nat := (19, 1)
def waterUnsafePipeAddress : Nat × Nat := (19, 1)
def waterMisuseBase : Nat := 10000
def waterUnsafePipeBase : Nat := 10000

theorem two_water_subject_rows_share_one_address_and_amount :
    waterMisuseAddress = waterUnsafePipeAddress ∧ waterMisuseBase = waterUnsafePipeBase ∧
      [waterMisuseAddress, waterUnsafePipeAddress].count (19, 1) = 2 := by decide

def waterPlumberEnglishLabels : List Nat := [1, 3, 4, 5]
def waterPlumberHindiLabels : List Nat := [1, 3, 4, 4, 5]

theorem the_water_hindi_table_repeats_the_negligent_work_subsection :
    waterPlumberEnglishLabels.count 4 = 1 ∧ waterPlumberHindiLabels.count 4 = 2 := by decide

def waterObstructionBase : Nat := 25000
def waterObstructionRepeatedTextCeiling : Nat := 50000
def waterObstructionSeparateRepeatColumn : Option Nat := none

theorem the_water_works_obstruction_row_has_no_separate_add_on_amount :
    waterObstructionSeparateRepeatColumn = none ∧
      waterObstructionBase + waterObstructionRepeatedTextCeiling ≠ waterObstructionRepeatedTextCeiling := by decide

inductive WaterRuleMaker where
  | government | board
  deriving DecidableEq

def waterGeneralRuleMaker : WaterRuleMaker := .government
def waterCaseProcedureRuleMaker : WaterRuleMaker := .board
def waterGeneralRegulationMaker : WaterRuleMaker := .board

theorem the_water_adjudication_rule_power_names_the_board :
    waterCaseProcedureRuleMaker ≠ waterGeneralRuleMaker ∧
      waterCaseProcedureRuleMaker = waterGeneralRegulationMaker := by decide

def educationOldCodeNumbersInDirections : List Nat := [43, 43, 43, 43]
def educationOldCodeNumbersInPrincipalActs : List Nat := [45, 45, 45, 45]

theorem all_four_education_substitutions_quote_a_different_ipc_act_number :
    (educationOldCodeNumbersInDirections.zip educationOldCodeNumbersInPrincipalActs).length = 4 ∧
      (educationOldCodeNumbersInDirections.zip educationOldCodeNumbersInPrincipalActs).all
        (fun pair => pair.1 != pair.2) = true := by decide

def educationInquiryRuleAuthority : String := "Government"
def educationAppealFormAuthority : String := "State Government"

theorem the_education_inquiry_and_appeal_clauses_use_different_authority_labels :
    educationInquiryRuleAuthority ≠ educationAppealFormAuthority := by decide

inductive EducationDirectorate where
  | higherEducation | trainingAndTechnicalEducation
  deriving DecidableEq

def degreeAdjudicationRank : EducationDirectorate := .higherEducation
def diplomaAdjudicationRank : EducationDirectorate := .higherEducation
def diplomaDepartmentPublishingItemEight : EducationDirectorate := .trainingAndTechnicalEducation

theorem the_diploma_adjudication_rank_uses_the_higher_education_benchmark :
    diplomaAdjudicationRank = degreeAdjudicationRank ∧
      diplomaAdjudicationRank ≠ diplomaDepartmentPublishingItemEight := by decide

end IndiaDelhiJanVishwas2026
