/-!
Models for INCOME-TAX-AUTHORITY-TRANSITION-AUDIT.md.
The report records the source wording and scope of each comparison.
-/
namespace IndiaIncomeTaxAuthorityTransition

-- T01. The printed recital and the principal Act both supply an identifier.
def principalAct : Nat × Nat := (43, 1961)
def indexNoticeAct : Nat × Nat := (42, 1961)

theorem the_2014_capital_gains_notice_misstates_the_act_number :
    indexNoticeAct.2 = principalAct.2 ∧ indexNoticeAct.1 ≠ principalAct.1 := by
  decide

-- T02. The locator kind is independently read from the provision and the recital.
inductive LocatorKind where
  | clause
  | subsection
  deriving DecidableEq

def commodityFundRecital : LocatorKind × String := (.subsection, "23EC")
def commodityFundProvision : LocatorKind × String := (.clause, "23EC")

theorem the_commodity_fund_notice_gives_the_clause_the_wrong_kind :
    commodityFundRecital.2 = commodityFundProvision.2 ∧
    commodityFundRecital.1 ≠ commodityFundProvision.1 := by
  decide

-- T03. Compare the connector printed in the Act, one notice and a comparator.
def actProceedingConnector : List String := ["on", "after"]
def novemberProceedingConnector : List String := ["on", "after"]
def julyProceedingConnector : List String := ["on", "or", "after"]

theorem the_november_recital_repeats_the_acts_missing_connector :
    actProceedingConnector = novemberProceedingConnector ∧
    actProceedingConnector ≠ julyProceedingConnector := by
  decide

-- T04. Interpret the start formula inclusively as in the department's guidance.
def taxTransition : Nat := 20260401

def savedProceeding (yearStart initiation : Nat) (pending : Bool) : Bool :=
  decide (yearStart < taxTransition) && (pending || decide (taxTransition ≤ initiation))

theorem the_legacy_proceeding_test_uses_the_year_and_the_proceeding_separately :
    savedProceeding 20250401 20260301 true = true ∧
    savedProceeding 20250401 20260401 false = true ∧
    savedProceeding 20260401 20260402 false = false := by
  decide

-- T05. Under the amendment, the legacy interest provisions and the rate change have
-- separate conditions. Use a hypothetical later rate modification.
def amendedLegacyInterest (yearStart eventDay : Nat) : Bool :=
  decide (yearStart < taxTransition ∧ taxTransition ≤ eventDay)

def substituteInterestRate (rateChangeDay accrualDay : Nat) : Bool :=
  decide (rateChangeDay ≤ accrualDay)

theorem the_legacy_interest_rule_and_the_rate_modification_have_distinct_triggers :
    amendedLegacyInterest 20250401 20260401 = true ∧
    substituteInterestRate 20260701 20260401 = false ∧
    substituteInterestRate 20260701 20260701 = true := by
  decide

-- T06. Eligibility in this model presupposes inclusion in a later year under legacy law.
inductive InclusionReason where
  | breachedCondition
  | anotherLegacyReason
  deriving DecidableEq

def originalRecaptureTest (reason : InclusionReason) : Bool :=
  reason == .breachedCondition

def substitutedRecaptureTest (legacyInclusionDue : Bool) : Bool :=
  legacyInclusionDue

theorem the_substituted_recapture_clause_covers_other_legacy_reasons :
    originalRecaptureTest .anotherLegacyReason = false ∧
    substitutedRecaptureTest true = true ∧
    substitutedRecaptureTest false = false := by
  decide

-- T07. Assume the instrument was issued under the old Act and has a corresponding provision.
def savedInstrument (consistent : Bool) : Bool := consistent

theorem the_instrument_saving_requires_consistency :
    savedInstrument true = true ∧ savedInstrument false = false := by
  decide

-- T08. The Finance Act uses omission for two sections and cessation for a subsection.
def omittedTaxSections : List String := ["206AB", "206CCA"]
def ceasedSubsection : String := "206C(1H)"
def cessationDay : Nat := 20250401

theorem two_sections_were_omitted_and_one_subsection_stopped_applying :
    omittedTaxSections.contains "206AB" = true ∧ omittedTaxSections.contains "206CCA" = true ∧
    omittedTaxSections.contains ceasedSubsection = false ∧ 20250106 < cessationDay := by
  decide

-- T09. The legacy assessment-year label names the year after its financial year.
def legacyItr2EffectiveDay : Nat := 20260331
def legacyItr2AssessmentStartYear : Nat := 2026

theorem the_legacy_return_form_covers_the_assessment_year_named_for_2026 :
    legacyItr2EffectiveDay < taxTransition ∧ legacyItr2AssessmentStartYear = 2025 + 1 := by
  decide

-- T10. The Gazette date and stated deemed effect are independent of the general savings test.
def jointVentureGazette : Nat := 20261119
def jointVentureDeemedStart : Nat := 20230401

theorem the_joint_venture_notice_is_retroactive_and_cites_a_bounded_saving :
    jointVentureDeemedStart < taxTransition ∧ taxTransition < jointVentureGazette ∧
    savedProceeding 20260401 jointVentureGazette false = false := by
  decide

-- T11. The two order-making checks use distinct dates.
def lastLegacyYearEnd : Nat := 20260331

def withinAdaptationYears (yearEnd : Nat) : Bool :=
  decide (yearEnd ≤ lastLegacyYearEnd)

def clearOfOrderTimeLimit (date : Nat) : Bool :=
  decide (date < 20290401)

theorem an_adaptation_order_can_be_made_after_repeal_for_an_earlier_year :
    taxTransition < 20261125 ∧ withinAdaptationYears 20260331 = true ∧
    withinAdaptationYears 20270331 = false ∧ clearOfOrderTimeLimit 20261125 = true ∧
    clearOfOrderTimeLimit 20300101 = false := by
  decide

-- T12. An absent investment date represents other income in this model.
def currentResidenceForm (investmentDate : Option Nat) : String :=
  match investmentDate with
  | none => "41"
  | some day => if day < 20170401 then "41A" else "41"

theorem the_residence_form_changes_at_the_inclusive_investment_cutoff :
    currentResidenceForm (some 20170331) = "41A" ∧
    currentResidenceForm (some 20170401) = "41" ∧ currentResidenceForm none = "41" := by
  decide

-- T13. Compare the March form sequence with the December amendment verb.
def marchResidenceForms : List String := ["41", "42", "43"]
def newEarlyInvestmentForm : String := "41A"
def decemberFormVerb : String := "substituted"

theorem the_december_amendment_uses_substitution_for_a_form_absent_in_march :
    marchResidenceForms.contains newEarlyInvestmentForm = false ∧
    decemberFormVerb = "substituted" := by
  decide

-- T14. The order maps the subsection as a whole. Keep suffixes in a literal address test.
def newResidenceAddresses : List (Nat × String) := [(8, "a"), (8, "b")]
def oldResidenceAddresses : List (Nat × String) := [(4, ""), (5, "")]
def oldMappedSubsection : Nat := 5

theorem literal_application_of_the_residence_mapping_leaves_absent_suffixes :
    newResidenceAddresses.contains (8, "a") = true ∧
    newResidenceAddresses.contains (8, "b") = true ∧
    oldResidenceAddresses.contains (oldMappedSubsection, "a") = false ∧
    oldResidenceAddresses.contains (oldMappedSubsection, "b") = false ∧
    oldResidenceAddresses.contains (oldMappedSubsection, "") = true := by
  decide

-- T15. Assume an individual who manages their own affairs without two such persons.
def earlyFormIncludesIndividual : Bool := true
def earlyFormMinimumManagingPersons : Nat := 2

def canSupplyManagementStatement (managingPersons : Nat) : Bool :=
  decide (earlyFormMinimumManagingPersons ≤ managingPersons)

theorem the_early_investment_form_lists_individuals_and_an_entity_style_statement :
    earlyFormIncludesIndividual = true ∧ canSupplyManagementStatement 1 = false ∧
    canSupplyManagementStatement 2 = true := by
  decide

-- T16. The bilateral instrument and its publishing notice have distinct dates.
def assistanceMemorandumEntryDay : Nat := 20250708
def assistanceNotificationDay : Nat := 20260402

theorem the_assistance_notice_postdates_repeal_and_the_memorandum_predates_it :
    assistanceMemorandumEntryDay < taxTransition ∧ taxTransition < assistanceNotificationDay := by
  decide

-- T17. A time budget illustrates the explicit qualification in paragraph 3.
def conditionalResponseTime (requestedDays remainingAssessmentDays : Nat) : Nat :=
  min requestedDays remainingAssessmentDays

theorem a_short_assessment_window_caps_the_modeled_response_period :
    conditionalResponseTime 14 3 = 3 ∧ conditionalResponseTime 14 20 = 14 := by
  decide

end IndiaIncomeTaxAuthorityTransition
