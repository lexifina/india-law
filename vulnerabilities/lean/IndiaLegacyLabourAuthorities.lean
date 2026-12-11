/-!
Models for LEGACY-LABOUR-AUTHORITY-AUDIT.md.
Inputs are the Gazette readings and assumptions identified in that report.
-/
namespace IndiaLegacyLabourAuthorities

def labourTransition : Nat := 20251121

-- LL01. The counts group the original Haryana notices by their heading dates.
def haryanaNightOrdersByDay : List (Nat × Nat) :=
  [(20251127, 1), (20251202, 5), (20260501, 4), (20260506, 11),
   (20260708, 1), (20260709, 5), (20260825, 10), (20261006, 6)]
def haryanaNightOrdersAllCiteFormerSection66 : Bool := true

theorem the_forty_three_factory_notices_keep_the_old_citation_after_transition :
    haryanaNightOrdersByDay.foldl (fun total pair => total + pair.2) 0 = 43 ∧
    haryanaNightOrdersByDay.all (fun pair => decide (labourTransition < pair.1)) = true ∧
    haryanaNightOrdersAllCiteFormerSection66 = true := by
  decide

-- LL02. These values describe the sampled October batch.
def sampleNightOrderHeading : Nat := 20261006
def sampleNightOrderGazette : Nat := 20261013
def nightPermissionNamesIssuance : Bool := true

theorem issuance_and_gazette_publication_are_distinct_dates_for_the_october_orders :
    sampleNightOrderHeading < sampleNightOrderGazette ∧ nightPermissionNamesIssuance = true := by
  decide

-- LL03. A prior compatible instrument and the current substantive conditions have different roles.
def citedNightPolicyDate : Nat := 20220617
def supersedingNightPolicyDate : Nat := 20250704
def julyPolicyExpresslySupersedes : Bool := true

def continueOshInstrument (issuedUnderLegacyAct compatible : Bool) : Bool :=
  issuedUnderLegacyAct && compatible

def nightWorkConditionsMet (consent prescribedSafety : Bool) : Bool :=
  consent && prescribedSafety

theorem continuing_the_instrument_does_not_supply_the_separate_night_work_conditions :
    citedNightPolicyDate < supersedingNightPolicyDate ∧ julyPolicyExpresslySupersedes = true ∧
    continueOshInstrument true true = true ∧ continueOshInstrument true false = false ∧
    nightWorkConditionsMet true false = false ∧ nightWorkConditionsMet true true = true := by
  decide

-- LL04. Compare the cited former rulemaking address to the new safeguard address.
def chhattisgarhHazardOrderDay : Nat := 20260209
def chhattisgarhHazardCitedSection : Nat := 87
def oshWomensHazardSafeguards : Nat := 44

theorem the_hazard_amendment_uses_the_former_rulemaking_address_after_repeal :
    labourTransition < chhattisgarhHazardOrderDay ∧
    chhattisgarhHazardCitedSection ≠ oshWomensHazardSafeguards := by
  decide

-- LL05. Model the exemption interval and the separately stated election day.
def electionPollDay : Nat := 20260409
def weeklyHolidayExemption (day : Nat) : Bool :=
  decide (20260412 ≤ day ∧ day ≤ 20260419)

theorem the_haryana_election_order_names_a_poll_before_its_exemption_week :
    weeklyHolidayExemption electionPollDay = false ∧ weeklyHolidayExemption 20260412 = true := by
  decide

-- LL06. The December notices expressly set three further effective dates.
def decemberPublicUtilityStarts : List Nat := [20251217, 20251228, 20251215]
def publicUtilityRenewalMonths : Nat := 6

theorem all_three_public_utility_renewals_start_after_the_deemed_repeal :
    decemberPublicUtilityStarts.length = 3 ∧
    decemberPublicUtilityStarts.all (fun day => decide (labourTransition < day)) = true ∧
    publicUtilityRenewalMonths = 6 := by
  decide

-- LL07. Assume a worker employed in an otherwise covered industrial establishment.
def oldSpecialStrikeNoticeScope (publicUtility : Bool) : Bool := publicUtility
def newStrikeNoticeScope (industrialEstablishment : Bool) : Bool := industrialEstablishment

theorem the_new_strike_notice_clause_is_not_limited_to_public_utility_services :
    oldSpecialStrikeNoticeScope false = false ∧ newStrikeNoticeScope true = true := by
  decide

-- LL08. Use the dates in the Punjab headings separately from Gazette dates.
def punjabTribunalAppointmentDates : List (Nat × Nat) :=
  [(20251111, 20251205), (20231103, 20260313), (20260511, 20260626)]

theorem the_punjab_tribunal_dates_separate_legacy_orders_from_a_new_approval :
    (punjabTribunalAppointmentDates.filter (fun row => decide (row.1 < labourTransition))).length = 2 ∧
    punjabTribunalAppointmentDates.all (fun row => decide (labourTransition < row.2)) = true := by
  decide

-- LL09. The date of the dispute and the date of referral differ in the November example.
def keralaNovemberDisputeDate : Nat := 20250801
def keralaNovemberReferenceDate : Nat := 20261105
def keralaReferenceNamesGeneralSaving : Bool := true

theorem the_november_kerala_reference_names_savings_for_a_dispute_with_an_earlier_date :
    keralaNovemberDisputeDate < labourTransition ∧ labourTransition < keralaNovemberReferenceDate ∧
    keralaReferenceNamesGeneralSaving = true := by
  decide

-- LL10. Use the dated representation and referral from the published order.
def journalistRepresentationDate : Nat := 20240808
def journalistReferenceDate : Nat := 20260605
def journalistRecoverySubsection : Nat := 2

theorem the_journalist_recovery_reference_follows_a_pre_transition_representation :
    journalistRepresentationDate < labourTransition ∧ labourTransition < journalistReferenceDate ∧
    journalistRecoverySubsection = 2 := by
  decide

-- LL11. Consider an establishment that was not set up to provide sanitation services.
def cleaningIsCoreForExample (setUpForCleaning : Bool) : Bool := setUpForCleaning
def keralaCleaningProhibitionCitedSection : Nat := 10
def oshCoreProhibitionSection : Nat := 57

theorem the_core_activity_test_does_not_follow_from_permanent_ancillary_cleaning :
    cleaningIsCoreForExample false = false ∧
    keralaCleaningProhibitionCitedSection ≠ oshCoreProhibitionSection := by
  decide

-- LL12. Same printed Punjab order identity, different Gazette dates.
def boardMarchIdentity : Nat × Nat := (94, 20260317)
def boardAugustIdentity : Nat × Nat := (94, 20260317)
def boardGazetteDates : Nat × Nat := (20260330, 20260817)

theorem the_punjab_board_order_reappears_with_two_publication_dates :
    boardMarchIdentity = boardAugustIdentity ∧ boardGazetteDates.1 < boardGazetteDates.2 := by
  decide

-- LL13. Both statutes use a State Welfare Board, but at different legislative addresses.
def formerBoardAddress : Nat := 18
def socialSecurityBoardAddress : Nat := 7

theorem the_constitution_of_a_construction_welfare_board_has_a_new_code_address :
    formerBoardAddress ≠ socialSecurityBoardAddress := by
  decide

-- LL14. Compare normal filing limits in months and leave condonation outside the example.
def formerMinimumWageClaimMonths : Nat := 6
def wageCodeClaimMonths : Nat := 36

theorem the_wage_claim_codes_have_different_normal_filing_windows :
    formerMinimumWageClaimMonths < 12 ∧ 12 ≤ wageCodeClaimMonths := by
  decide

-- LL15. The Kerala order identity is shared while the Gazette entries differ.
def wageOrderJanuary28 : Nat × Nat := (5, 20260124)
def wageOrderJanuary29 : Nat × Nat := (5, 20260124)
def photographyGazetteDate28 : Nat := 20260128
def photographyGazetteDate29 : Nat := 20260129
def photographyDraftGazette : Nat := 20250307

theorem the_kerala_wage_revision_repeats_a_publication_trigger_on_two_dates :
    wageOrderJanuary28 = wageOrderJanuary29 ∧ photographyGazetteDate28 ≠ photographyGazetteDate29 ∧
    photographyDraftGazette < labourTransition ∧ labourTransition < photographyGazetteDate28 := by
  decide

-- LL16. Compare the forms of address in two places in the Odisha originals.
def odishaWagePrintedSubsection : String := "1b"
def odishaWageActualSubsections : List String := ["1", "2"]
def odishaWagePrintedClauseAddress : Nat × String := (1, "b")

theorem the_odisha_wage_draft_recital_and_publication_sentence_use_different_locator_forms :
    odishaWageActualSubsections.contains odishaWagePrintedSubsection = false ∧
    odishaWagePrintedClauseAddress = (1, "b") := by
  decide

-- LL17. The year on the image was read separately from the OCR layer.
def minesExtractedActYear : Nat := 1932
def minesPrintedActYear : Nat := 1952
def minesParentActYear : Nat := 1952

theorem the_mines_inquiry_page_corrects_the_extracted_year :
    minesPrintedActYear = minesParentActYear ∧ minesPrintedActYear ≠ minesExtractedActYear := by
  decide

-- LL18. A publication for comment is a different procedural state from a final omission.
def tamilNaduDraftGazetteDay : Nat := 20251203
def tamilNaduDraftIsFinal : Bool := false
def tamilNaduDraftCommentMonths : Nat := 3

theorem the_tamil_nadu_wage_omissions_are_proposed_after_the_transition :
    labourTransition < tamilNaduDraftGazetteDay ∧ tamilNaduDraftIsFinal = false ∧
    tamilNaduDraftCommentMonths = 3 := by
  decide

-- LL19. Three wage-code clauses name the same former registration enactment.
def wageCodeUnionCitationYears : List Nat := [1926, 1926, 1926]
def industrialRelationsRegistration : Nat × Nat := (2020, 9)

theorem three_wage_code_clauses_retain_the_old_union_registration_act :
    wageCodeUnionCitationYears.length = 3 ∧ wageCodeUnionCitationYears.all (· == 1926) = true ∧
    industrialRelationsRegistration.1 ≠ 1926 ∧ industrialRelationsRegistration.2 = 9 := by
  decide

-- LL20. Compare the former occupier locator named in the Wages Code to the new OSH locator.
def wageEmployerOccupierReference : Nat × String := (1948, "2(n)")
def currentOshOccupierReference : Nat × String := (2020, "2(1)(zs)")

theorem the_wage_employer_definition_still_uses_the_former_occupier_locator :
    wageEmployerOccupierReference.1 ≠ currentOshOccupierReference.1 ∧
    wageEmployerOccupierReference.2 ≠ currentOshOccupierReference.2 := by
  decide

end IndiaLegacyLabourAuthorities
