/-!
The recorded locators and dates are inputs from the cited statutory texts and editions.
Procedural models distinguish the scope of a special statute and the effect attributed
to the named provision. Any particular dispute requires its own statutory and factual premises.
-/
namespace IndiaArbitrationLegacyReferences

private def arbitration1940 : Nat × Nat := (10, 1940)
private def arbitration1996 : Nat × Nat := (26, 1996)

private def bbauEnglishCitation : Nat × Nat := (2, 1940)

theorem babasaheb_ambedkar_universitys_english_text_prints_a_different_act_number :
    bbauEnglishCitation.2 = arbitration1940.2 ∧ bbauEnglishCitation.1 ≠ arbitration1940.1 := by
  decide

private def bbauHindiRenderedIdentity : Bool × Nat := (true, 1940)

theorem babasaheb_ambedkar_universitys_hindi_title_pairs_conciliation_with_the_old_year :
    bbauHindiRenderedIdentity.1 = true ∧ bbauHindiRenderedIdentity.2 = arbitration1940.2 ∧
    bbauHindiRenderedIdentity.2 ≠ arbitration1996.2 := by decide

private def cauEnglishCitation : Nat × Nat := (2, 1940)
private def cauHindiCitation : Nat × Nat := (10, 1940)

theorem central_agricultural_universitys_english_citation_has_the_wrong_number :
    cauEnglishCitation.2 = arbitration1940.2 ∧ cauEnglishCitation.1 ≠ arbitration1940.1 := by
  decide

theorem central_agricultural_universitys_language_editions_disagree_on_the_act_number :
    cauHindiCitation = arbitration1940 ∧ cauEnglishCitation ≠ cauHindiCitation := by decide

private def tezpurEnglishCitation : Nat × Nat := (2, 1940)
private def tezpurHindiCitation : Nat × Nat := (2, 1940)

theorem both_tezpur_editions_repeat_the_same_incorrect_number :
    tezpurEnglishCitation = tezpurHindiCitation ∧ tezpurEnglishCitation ≠ arbitration1940 := by
  decide

private def ignouPrintedCitation : Nat × Nat := (2, 1940)

theorem the_ignou_tribunal_clause_prints_the_wrong_number_for_1940 :
    ignouPrintedCitation.2 = arbitration1940.2 ∧ ignouPrintedCitation.1 ≠ arbitration1940.1 := by
  decide

private def jamiaServiceCitation : Nat × Nat := (10, 1940)
private def pondicherryServiceCitation : Nat × Nat := (10, 1940)

theorem jamias_english_tribunal_clause_retains_the_repealed_act :
    jamiaServiceCitation = arbitration1940 ∧ jamiaServiceCitation ≠ arbitration1996 := by decide

theorem the_pondicherry_employee_clause_retains_the_correct_number_of_the_earlier_act :
    pondicherryServiceCitation = arbitration1940 ∧
    pondicherryServiceCitation ≠ arbitration1996 := by decide

private def jamiaCatalogueAct : Nat × Nat := (58, 1988)
private def jamiaLinkedHindiPdfAct : Nat × Nat := (54, 1988)

theorem the_hindi_attachment_linked_by_jamias_catalogue_has_a_different_act_identity :
    jamiaCatalogueAct.2 = jamiaLinkedHindiPdfAct.2 ∧
    jamiaCatalogueAct.1 ≠ jamiaLinkedHindiPdfAct.1 := by decide

private def generalArbitrationChange : Nat := 19960822
private def hindiUniversityActEnactment : Nat := 19970108
private def hindiUniversityActCitation : Nat × Nat := (10, 1940)

theorem the_hindi_vishwavidyalaya_act_names_the_earlier_regime_after_the_repeal :
    generalArbitrationChange < hindiUniversityActEnactment ∧
    hindiUniversityActCitation = arbitration1940 := by decide

private def urduUniversityActEnactment : Nat := 19970108
private def urduUniversityActCitation : Nat × Nat := (10, 1940)

theorem the_national_urdu_university_act_names_the_earlier_regime_after_the_repeal :
    generalArbitrationChange < urduUniversityActEnactment ∧
    urduUniversityActCitation = arbitration1940 := by decide

private def nehuPrintedCitation : Nat × Nat := (2, 1940)
private def hyderabadPrintedCitation : Nat × Nat := (2, 1940)
private def ycmouPrintedCitation : Nat × Nat := (2, 1940)

theorem the_north_eastern_hill_university_act_prints_the_wrong_number :
    nehuPrintedCitation.1 ≠ arbitration1940.1 ∧ nehuPrintedCitation.2 = arbitration1940.2 := by
  decide

theorem the_university_of_hyderabad_act_prints_the_wrong_number :
    hyderabadPrintedCitation.1 ≠ arbitration1940.1 ∧
    hyderabadPrintedCitation.2 = arbitration1940.2 := by decide

theorem the_yashwantrao_chavan_open_university_act_prints_the_wrong_number :
    ycmouPrintedCitation.1 ≠ arbitration1940.1 ∧ ycmouPrintedCitation.2 = arbitration1940.2 := by
  decide

private def mhAgriActBody : Nat × Nat := (10, 1940)
private def mhAgriEditorialPointer : Nat × Nat := (26, 1996)

theorem the_maharashtra_agricultural_university_footnote_points_to_a_different_act_from_the_body :
    mhAgriActBody = arbitration1940 ∧ mhAgriEditorialPointer = arbitration1996 ∧
    mhAgriActBody ≠ mhAgriEditorialPointer := by decide

private def upKrishiLiteralYear : Nat := 1940
private def visvaBharatiLiteralCitation : Nat × Nat := (10, 1940)

theorem up_krishi_still_names_the_earlier_arbitration_year :
    upKrishiLiteralYear = arbitration1940.2 ∧ upKrishiLiteralYear ≠ arbitration1996.2 := by decide

theorem the_latest_visva_bharati_printing_still_cites_the_repealed_act :
    visvaBharatiLiteralCitation = arbitration1940 ∧ visvaBharatiLiteralCitation ≠ arbitration1996 := by
  decide

private def commonCentralUniversitiesCitation : Nat × Nat := (26, 1996)

theorem the_general_central_universities_employee_clause_names_the_later_act :
    commonCentralUniversitiesCitation = arbitration1996 ∧
    commonCentralUniversitiesCitation ≠ jamiaServiceCitation := by decide

private def employeeExpressJudicialProviso (general2009Act : Bool) : List Nat :=
  if general2009Act then [32, 226] else []

theorem the_general_2009_university_provision_has_an_express_constitutional_proviso :
    employeeExpressJudicialProviso true = [32, 226] ∧
    employeeExpressJudicialProviso false = [] := by decide

private def employmentReferenceRequest (eitherParty employeeRequested universityRequested : Bool) :
    Bool :=
  employeeRequested || (eitherParty && universityRequested)

theorem ignous_either_party_trigger_differs_from_the_employee_only_trigger :
    employmentReferenceRequest true false true = true ∧
    employmentReferenceRequest false false true = false ∧
    employmentReferenceRequest false true false = true := by decide

private def ignouExcludedOldSection : Nat := 2
private def ycmouExcludedOldSection : Nat := 2

theorem two_open_university_incorporations_expressly_exclude_old_section_2 :
    ignouExcludedOldSection = 2 ∧ ycmouExcludedOldSection = 2 := by decide

private def staffProvisionImportedForStudent (pondicherry : Bool) : List Nat :=
  if pondicherry then [2] else [2, 3, 4]

theorem jamia_and_pondicherry_use_different_printed_student_cross_reference_lists :
    staffProvisionImportedForStudent true = [2] ∧
    staffProvisionImportedForStudent false = [2, 3, 4] := by decide

private def universityAcademicDisciplineAppeal (removed : Bool) (debarmentYears days : Nat) : Bool :=
  (removed && decide (1 < debarmentYears)) && decide (days ≤ 10)

theorem the_listed_student_appeal_route_uses_discipline_type_and_ten_day_receipt_window :
    universityAcademicDisciplineAppeal true 2 10 = true ∧
    universityAcademicDisciplineAppeal true 1 10 = false ∧
    universityAcademicDisciplineAppeal false 2 10 = false ∧
    universityAcademicDisciplineAppeal true 2 11 = false := by decide

private def jamiaUniversityNomination : String := "Executive Council"
private def bbauUniversityNomination : String := "Board of Management"

theorem the_two_university_tribunal_provisions_assign_nomination_to_different_bodies :
    jamiaUniversityNomination ≠ bbauUniversityNomination := by decide

private def corporationBodyCitation : Nat × Nat := (10, 1940)
private def corporationFootnoteCitation : Nat × Nat := (26, 1996)

theorem the_non_trading_corporation_body_and_editorial_note_name_different_acts :
    corporationBodyCitation = arbitration1940 ∧ corporationFootnoteCitation = arbitration1996 ∧
    corporationBodyCitation ≠ corporationFootnoteCitation := by decide

private def corporationDelegationGate (isArbitrationParty powerCapableOfLawfulExercise : Bool) :
    Bool :=
  isArbitrationParty && powerCapableOfLawfulExercise

theorem corporate_arbitrator_delegation_has_a_separate_lawful_power_gate :
    corporationDelegationGate true true = true ∧ corporationDelegationGate true false = false ∧
    corporationDelegationGate false true = false := by decide

private def delhiBettermentExcludedAct : Nat × Nat := (10, 1940)
private def mumbaiBettermentExcludedAct : Nat × Nat := (10, 1940)
private def coalCompensationExcludedAct : Nat × Nat := (10, 1940)
private def brahmaputraExcludedAct : Nat × Nat := (10, 1940)
private def riverBoardsExcludedAct : Nat × Nat := (10, 1940)
private def requisitionExcludedAct : Nat × Nat := (10, 1940)
private def antiquitiesExcludedAct : Nat × Nat := (10, 1940)

theorem delhi_betterment_the_named_exclusion_still_points_to_the_1940_act :
    delhiBettermentExcludedAct = arbitration1940 ∧
    delhiBettermentExcludedAct ≠ arbitration1996 := by decide

theorem mumbai_betterment_the_named_exclusion_still_points_to_the_1940_act :
    mumbaiBettermentExcludedAct = arbitration1940 ∧
    mumbaiBettermentExcludedAct ≠ arbitration1996 := by decide

theorem coal_compensation_the_named_exclusion_still_points_to_the_1940_act :
    coalCompensationExcludedAct = arbitration1940 ∧
    coalCompensationExcludedAct ≠ arbitration1996 := by decide

theorem the_brahmaputra_board_act_retains_the_earlier_statutory_exclusion :
    brahmaputraExcludedAct = arbitration1940 ∧ brahmaputraExcludedAct ≠ arbitration1996 := by
  decide

theorem the_river_boards_act_retains_the_earlier_statutory_exclusion :
    riverBoardsExcludedAct = arbitration1940 ∧ riverBoardsExcludedAct ≠ arbitration1996 := by
  decide

theorem the_requisition_compensation_act_retains_the_earlier_statutory_exclusion :
    requisitionExcludedAct = arbitration1940 ∧ requisitionExcludedAct ≠ arbitration1996 := by
  decide

theorem the_antiquities_compensation_act_retains_the_earlier_statutory_exclusion :
    antiquitiesExcludedAct = arbitration1940 ∧ antiquitiesExcludedAct ≠ arbitration1996 := by
  decide

private def religiousEndowmentsOldChapter : Nat × (Nat × Nat) := (4, (10, 1940))
private def religiousEndowmentsOldSection : Nat × (Nat × Nat) := (21, (10, 1940))

theorem religious_endowments_the_order_of_reference_still_names_the_1940_court_arbitration_chapter :
    religiousEndowmentsOldChapter = (4, arbitration1940) ∧
    religiousEndowmentsOldChapter.2 ≠ arbitration1996 := by decide

theorem religious_endowments_the_assent_rule_retains_the_old_section_21_locator :
    religiousEndowmentsOldSection = (21, arbitration1940) ∧
    religiousEndowmentsOldSection.2 ≠ arbitration1996 := by decide

private def securitiesCourtPublishedAct : Nat × Nat := (10, 1940)
private def securitiesConsolidationPublishedAct : Nat × Nat := (19, 1940)

theorem the_two_official_securities_act_editions_disagree_on_the_number_in_section_10 :
    securitiesCourtPublishedAct = arbitration1940 ∧
    securitiesCourtPublishedAct ≠ securitiesConsolidationPublishedAct := by decide

private def securitiesConsolidationSection9B : Nat × Nat := (10, 1940)

theorem the_same_securities_consolidation_uses_two_numbers_for_the_1940_act :
    securitiesConsolidationSection9B = arbitration1940 ∧
    securitiesConsolidationSection9B ≠ securitiesConsolidationPublishedAct := by decide

private def mumbaiBettermentWithinCap (increase charge : Nat) : Prop :=
  2 * charge ≤ increase

private def delhiBettermentAllowed (inside : Bool) (increase charge : Nat) : Prop :=
  if inside then 3 * charge = increase else 3 * charge ≤ increase

theorem delhi_uses_a_fixed_fraction_inside_and_a_cap_elsewhere :
    delhiBettermentAllowed true 12 4 ∧
    ¬ delhiBettermentAllowed true 12 3 ∧ delhiBettermentAllowed false 12 3 := by
  unfold delhiBettermentAllowed
  decide

theorem the_mumbai_cap_can_allow_a_charge_above_both_delhi_limits :
    mumbaiBettermentWithinCap 12 6 ∧
    ¬ delhiBettermentAllowed true 12 6 ∧ ¬ delhiBettermentAllowed false 12 6 := by
  unfold mumbaiBettermentWithinCap delhiBettermentAllowed
  decide

private def delhiGovernmentLandChargeable (governmentLand letByGovernment : Bool) : Bool :=
  !governmentLand || letByGovernment

theorem the_delhi_government_land_exemption_has_a_letting_exception :
    delhiGovernmentLandChargeable true false = false ∧
    delhiGovernmentLandChargeable true true = true := by decide

private def mumbaiPublicInstitutionExempt (ownerIsPublicInstitution qualifyingUseNow : Bool) : Bool :=
  ownerIsPublicInstitution && qualifyingUseNow

theorem the_mumbai_public_institution_exemption_depends_on_continuing_qualifying_use :
    mumbaiPublicInstitutionExempt true true = true ∧
    mumbaiPublicInstitutionExempt true false = false := by decide

private def delhiReceiptPeriod : Nat := 3
private def mumbaiReceiptPeriod : Nat := 3

theorem both_betterment_assessments_use_three_months_from_receipt :
    delhiReceiptPeriod = 3 ∧ mumbaiReceiptPeriod = 3 := by decide

private inductive AssessmentResponse where
  | accepted
  | dissented
  | absent
  deriving DecidableEq

private inductive AssessmentRoute where
  | awaitingResponse
  | finalAssessment
  | arbitralAssessment
  deriving DecidableEq

private def assessmentRoute (period elapsedMonths : Nat) (response : AssessmentResponse) :
    AssessmentRoute :=
  match response with
  | .accepted => if elapsedMonths ≤ period then .finalAssessment else .arbitralAssessment
  | .dissented => .arbitralAssessment
  | .absent => if elapsedMonths ≤ period then .awaitingResponse else .arbitralAssessment

theorem timely_acceptance_and_unanswered_assessment_take_different_routes :
    assessmentRoute delhiReceiptPeriod 3 .accepted = .finalAssessment ∧
    assessmentRoute delhiReceiptPeriod 3 .dissented = .arbitralAssessment ∧
    assessmentRoute mumbaiReceiptPeriod 2 .absent = .awaitingResponse ∧
    assessmentRoute mumbaiReceiptPeriod 4 .absent = .arbitralAssessment ∧
    assessmentRoute mumbaiReceiptPeriod 4 .accepted = .arbitralAssessment := by decide

private def delhiPanel : String × Nat × Nat := ("Central Government", 3, 1)
private def mumbaiPanel : String × Nat × (Nat × Nat) := ("State Government", 3, (1, 2))

theorem delhi_and_mumbai_have_distinct_appointment_authorities_and_qualification_rules :
    delhiPanel.1 ≠ mumbaiPanel.1 ∧ delhiPanel.2.1 = 3 ∧ mumbaiPanel.2.1 = 3 ∧
    delhiPanel.2.2 = 1 ∧ mumbaiPanel.2.2 = (1, 2) := by decide

-- Summons, discovery, interrogatories, affidavits, public records and commissions.
private def delhiExpressEvidencePowers : List Nat := [1, 2, 3]
private def mumbaiExpressEvidencePowers : List Nat := [1, 2, 4, 5, 6]

theorem the_two_statutes_list_distinct_civil_court_powers :
    delhiExpressEvidencePowers = [1, 2, 3] ∧
    mumbaiExpressEvidencePowers = [1, 2, 4, 5, 6] ∧
    delhiExpressEvidencePowers ≠ mumbaiExpressEvidencePowers := by decide

private def differentViewsMajority (votes : Nat) : Prop := 3 < 2 * votes

theorem a_majority_of_a_full_three_member_panel_can_decide_a_disagreement :
    differentViewsMajority 2 ∧ ¬ differentViewsMajority 1 := by
  unfold differentViewsMajority
  decide

private def governmentRemovalGround (personalMisconduct : Bool) : Bool :=
  personalMisconduct

private def governmentSetAsideGround (procurementFault awardMisconduct : Bool) : Bool :=
  procurementFault || awardMisconduct

theorem procurement_fault_can_trigger_award_review_without_a_personal_removal_ground :
    governmentSetAsideGround true false = true ∧
    governmentRemovalGround false = false ∧
    governmentSetAsideGround false false = false := by decide

private def coalCompensationRoute (agreementReached : Bool) : Nat :=
  if agreementReached then 1 else 2

theorem coal_compensation_changes_route_when_an_agreement_cannot_be_reached :
    coalCompensationRoute true = 1 ∧ coalCompensationRoute false = 2 := by decide

private def coalPartyMayNominateMiningAssessor (governmentNominated : Bool) : Bool :=
  governmentNominated

theorem the_coal_act_conditions_the_partys_statutory_nomination_on_the_first_nomination :
    coalPartyMayNominateMiningAssessor true = true ∧
    coalPartyMayNominateMiningAssessor false = false := by decide

private def coalStatutoryApportionment (entitlementDisputed : Bool) (entitled : Nat) : Prop :=
  entitlementDisputed = true ∧ 1 < entitled

theorem statutory_coal_apportionment_uses_a_dispute_and_multiple_entitled_persons :
    coalStatutoryApportionment true 2 ∧
    ¬ coalStatutoryApportionment true 1 ∧ ¬ coalStatutoryApportionment false 2 := by
  unfold coalStatutoryApportionment
  decide

private def coalAwardAppeal : String × Nat := ("High Court", 30)
private def coalOfficerAppeal : String × Nat := ("Central Government", 21)
private def coalAppealExpressStaySubsection : Nat := 2

theorem coal_appeals_against_awards_and_officers_orders_use_different_forums_and_periods :
    coalAwardAppeal = ("High Court", 30) ∧
    coalOfficerAppeal = ("Central Government", 21) ∧ coalAwardAppeal ≠ coalOfficerAppeal := by
  decide

theorem the_coal_acts_express_stay_power_names_the_officer_appeal_subsection :
    coalAppealExpressStaySubsection = 2 ∧ coalAppealExpressStaySubsection ≠ 1 := by decide

private def brahmaputraScope (boardParty stateParty coveredMatter : Bool) : Bool :=
  boardParty && stateParty && coveredMatter

private def riverBoardScope (interestedGovernments : Nat) (listedMatter governmentRequest : Bool) :
    Bool :=
  decide (2 ≤ interestedGovernments) && listedMatter && governmentRequest

theorem the_river_board_referral_requires_two_governments_and_a_request_by_one :
    brahmaputraScope true true true = true ∧ riverBoardScope 1 true true = false ∧
    riverBoardScope 2 true false = false ∧ riverBoardScope 2 true true = true := by decide

private def brahmaputraReferral (necessaryOrExpedient : Bool) (_negotiationStarted : Bool) :
    Bool :=
  necessaryOrExpedient

theorem the_brahmaputra_board_route_can_start_before_conciliation :
    brahmaputraReferral true false = true ∧ brahmaputraReferral true true = true ∧
    brahmaputraReferral false true = false := by decide

private def riverBoardJudgeEligible (sittingSupremeCourt formerSupremeCourt sittingHighCourt : Bool) :
    Bool :=
  sittingSupremeCourt || formerSupremeCourt || sittingHighCourt

theorem the_river_boards_appointment_rule_lists_former_supreme_court_judges :
    riverBoardJudgeEligible false true false = true ∧
    riverBoardJudgeEligible false false true = true ∧
    riverBoardJudgeEligible false false false = false := by decide

private def arbitrationPartIExcludedProvisions : List (Nat × Option Nat) :=
  [(40, some 1), (41, none), (43, none)]

private def statutoryPartIApplies (expresslyExcepted inconsistent : Bool) : Bool :=
  !expresslyExcepted && !inconsistent

theorem the_1996_statutory_arbitration_rule_preserves_inconsistent_special_provisions :
    arbitrationPartIExcludedProvisions = [(40, some 1), (41, none), (43, none)] ∧
    statutoryPartIApplies false true = false ∧
    statutoryPartIApplies true false = false ∧ statutoryPartIApplies false false = true := by
  decide

private def purushottamDeedDate : Nat := 20051109
private def purushottamDeedCitation : Nat × Nat := (10, 1940)
private def purushottamAppliedAct : Nat × Nat := (26, 1996)

theorem purushottams_post_repeal_deed_and_the_courts_applied_act_differ :
    generalArbitrationChange < purushottamDeedDate ∧
    purushottamDeedCitation = arbitration1940 ∧ purushottamAppliedAct = arbitration1996 ∧
    purushottamDeedCitation ≠ purushottamAppliedAct := by decide

private def goaPrintedCommencement : Nat := 19660615
private def goaPrintedNotificationDate : Nat := 19660624

theorem the_goa_extension_footnote_prints_commencement_before_the_notification_date :
    goaPrintedCommencement < goaPrintedNotificationDate := by decide

private def goaContinuedInstrument (preExisting isConsistent : Bool) : Bool :=
  preExisting && isConsistent

theorem the_goa_extension_conditions_continuation_of_older_instruments_on_consistency :
    goaContinuedInstrument true true = true ∧ goaContinuedInstrument true false = false ∧
    goaContinuedInstrument false true = false := by decide

private def goaFunctionaryFallback (uncertain noCorrespondingFunctionary : Bool) : Bool :=
  uncertain || noCorrespondingFunctionary

theorem the_goa_extension_assigns_disputed_or_missing_functionaries_to_the_lieutenant_governor :
    goaFunctionaryFallback true false = true ∧ goaFunctionaryFallback false true = true ∧
    goaFunctionaryFallback false false = false := by decide

private def pondicherryAct1940SchedulePart : Nat := 1
private def pondicherryFixedDatePart : Nat := 2

theorem the_pondicherry_arbitration_entry_is_in_the_generally_in_force_part :
    pondicherryAct1940SchedulePart = 1 ∧
    pondicherryAct1940SchedulePart ≠ pondicherryFixedDatePart := by decide

private def pondicherryRepealCorrespondingLaw (coveredLaw applicableToRenoncants : Bool) : Bool :=
  coveredLaw && !applicableToRenoncants

theorem the_pondicherry_repeal_clause_carves_out_law_applicable_to_renoncants :
    pondicherryRepealCorrespondingLaw true false = true ∧
    pondicherryRepealCorrespondingLaw true true = false := by decide

private def mergedStates1940Schedule : Nat := 2

private def mergedStatesExtension (schedule : Nat) (withinLegislativePower : Bool) : Bool :=
  if schedule = 1 then true else decide (schedule = 2) && withinLegislativePower

theorem the_merged_states_extension_conditions_the_second_schedule_on_legislative_power :
    mergedStatesExtension 1 false = true ∧
    mergedStatesExtension mergedStates1940Schedule false = false ∧
    mergedStatesExtension mergedStates1940Schedule true = true := by decide

private def jamiaCatalogueStudentTrigger : String := "orders of resolution"
private def jamiaUniversityStudentTrigger : String := "orders or resolution"

theorem the_two_jamia_copies_print_different_connectives_in_the_student_appeal_trigger :
    jamiaCatalogueStudentTrigger ≠ jamiaUniversityStudentTrigger := by decide

end IndiaArbitrationLegacyReferences
