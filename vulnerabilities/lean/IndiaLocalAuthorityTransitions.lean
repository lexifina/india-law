/- Source readings and examples for LOCAL-AUTHORITY-TRANSITIONS-AUDIT.md. -/

namespace IndiaLocalAuthorityTransitions

private def originalRecoverySection : Nat := 148
private def amendedRecoverySection : Nat := 156
private def bbmpDraftRecoverySection : Nat := 156
private def bbmpRecoveryAmendmentDay : Nat := 20240307
private def bbmpDraftGazetteDay : Nat := 20240319

/-- The printed citation matches the provision in force on the draft date. -/
theorem bbmp_draft_uses_the_section_that_received_the_recovery_power :
    bbmpRecoveryAmendmentDay < bbmpDraftGazetteDay ∧
    bbmpDraftRecoverySection = amendedRecoverySection ∧
    bbmpDraftRecoverySection ≠ originalRecoverySection := by decide

private def bbmpDraftRuleYear : Nat := 2024
private def bbmpDraftFormYears : List Nat := [2023, 2023]
private def bbmpFinalFormYears : List Nat := [2024, 2024]

/-- Both compared form bodies use the draft's short-title year after final publication. -/
theorem bbmp_final_forms_correct_the_draft_rule_year :
    bbmpDraftFormYears.length = bbmpFinalFormYears.length ∧
    bbmpDraftFormYears.all (· != bbmpDraftRuleYear) = true ∧
    bbmpFinalFormYears.all (· == bbmpDraftRuleYear) = true := by decide

private def electronicServiceRequiresAffixture : Bool := true

private def serviceShown (direct electronic affixed : Bool) : Bool :=
  direct || (electronic && (!electronicServiceRequiresAffixture || affixed))

/-- Rule 8's modeled electronic route needs the added service step. -/
theorem bbmp_electronic_service_route_includes_affixture :
    serviceShown false true false = false ∧
    serviceShown false true true = true ∧
    serviceShown true false false = true := by decide

private def goaMunicipalActOriginal : Nat × Nat := (16, 1968)
private def goaMunicipalActCorrected : Nat × Nat := (7, 1969)
private def goaAdministratorActIdentifier : Nat × Nat := (7, 1969)

/-- The later Gazette follows the original corrigendum's replacement number. -/
theorem goa_administrator_recital_uses_the_corrected_municipal_act_number :
    goaAdministratorActIdentifier = goaMunicipalActCorrected ∧
    goaAdministratorActIdentifier ≠ goaMunicipalActOriginal := by decide

private def goaInvestmentObjectionMonths : Nat := 1

private def canIssueInvestmentDeclaration (gazette newspaper : Bool)
    (monthsFromGazette : Nat) (validObjection : Bool) : Bool :=
  gazette && newspaper && decide (goaInvestmentObjectionMonths ≤ monthsFromGazette) &&
    !validObjection

/-- Both publication channels and the objection interval matter under section 42. -/
theorem goa_investment_declaration_has_two_publication_requirements :
    canIssueInvestmentDeclaration true false 1 false = false ∧
    canIssueInvestmentDeclaration false true 1 false = false ∧
    canIssueInvestmentDeclaration true true 0 false = false ∧
    canIssueInvestmentDeclaration true true 1 true = false ∧
    canIssueInvestmentDeclaration true true 1 false = true := by decide

private def excisePreviousPublicationClauses : List Char := ['a', 'b', 'c', 'e', 'f', 'i', 'l', 'm']
private def immediateExciseRulesException : Bool := true

private def previousPublicationRequired (clause : Char) (governmentConsidersImmediate : Bool) :
    Bool :=
  excisePreviousPublicationClauses.contains clause &&
    !(immediateExciseRulesException && governmentConsidersImmediate)

/-- The urgency proviso changes the requirement on the listed clause (f). -/
theorem chhattisgarh_excise_proviso_changes_the_draft_requirement_for_clause_f :
    previousPublicationRequired 'f' false = true ∧
    previousPublicationRequired 'f' true = false ∧
    previousPublicationRequired 'g' false = false := by decide

private def bombayChapterSixteenExceptions : List String :=
  ["327", "329", "330", "330A", "335", "336", "337"]

/-- Section 330A occurs among the provisions excepted from the City exclusion. -/
theorem maharashtra_city_scope_distinguishes_general_rulemaking_and_delegation :
    bombayChapterSixteenExceptions.contains "328" = false ∧
    bombayChapterSixteenExceptions.contains "330A" = true := by decide

private def notifiedAreaMunicipalAct : Nat × Nat := (6, 1965)
private def municipalActRepealYears : List Nat := [1965, 1994]
private def notifiedAreaAddress : Nat × Char := (389, 'A')

/-- The printed Panchayat territorial exclusion points into an Act on the repeal list. -/
theorem telangana_notified_area_exception_names_the_repealed_municipal_act :
    municipalActRepealYears.contains notifiedAreaMunicipalAct.2 = true ∧
    notifiedAreaAddress = (389, 'A') := by decide

private def vatAppointmentAddress : (Nat × Nat) × Nat × Nat := ((4, 2005), 3, 2)
private def gstAppointmentAddress : (Nat × Nat) × Nat := ((7, 2017), 3)

/-- The appointment notification uses section 3 from two distinct enactments. -/
theorem odisha_joint_appointment_recital_uses_two_statutory_addresses :
    vatAppointmentAddress.1 ≠ gstAppointmentAddress.1 ∧
    vatAppointmentAddress.2.1 = gstAppointmentAddress.2 ∧
    vatAppointmentAddress.2.2 = 2 := by decide

private def factoryCloseDayReference : Nat × Nat := (63, 1948)
private def factoriesActRepealedBySafetyCode : Nat × Nat := (63, 1948)
private def stateCloseDayNotificationSection : Nat × Nat := (10, 1)

/-- The factory-linked proviso names the repealed Act beside a separate notification power. -/
theorem punjab_factory_linked_close_day_points_to_the_repealed_factories_act :
    factoryCloseDayReference = factoriesActRepealedBySafetyCode ∧
    stateCloseDayNotificationSection = (10, 1) := by decide

end IndiaLocalAuthorityTransitions
