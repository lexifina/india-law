/-!
Models for MOTOR-VEHICLES-AUTHORITY-AUDIT.md.
The report gives the published inputs and the scope of the comparisons.
-/
namespace IndiaMotorVehiclesAuthority

-- MV01 and MV02. Each recital is recorded independently of the principal Act.
def motorVehiclesAct : Nat × Nat := (59, 1988)
def internationalClassificationCitation : Nat × Nat := (59, 1989)
def delhiFareCitation : Nat × Nat := (15, 1988)

theorem the_international_classification_notice_misstates_the_act_year :
    internationalClassificationCitation.1 = motorVehiclesAct.1 ∧
    internationalClassificationCitation.2 ≠ motorVehiclesAct.2 := by
  decide

theorem the_delhi_fare_notice_misstates_the_act_number :
    delhiFareCitation.2 = motorVehiclesAct.2 ∧ delhiFareCitation.1 ≠ motorVehiclesAct.1 := by
  decide

-- MV03. The commencement notice activates the replacement of section 67(1).
def fareAmendmentStart : Nat := 20190901
def formerFareClause : String := "i"
def currentFareFactors : List String := ["a", "b", "c", "d"]
def earlierHaryanaFareDate : Nat := 20190530
def laterHaryanaFareDate : Nat := 20191104

theorem the_november_haryana_fare_notice_reuses_a_superseded_address :
    earlierHaryanaFareDate < fareAmendmentStart ∧ fareAmendmentStart ≤ laterHaryanaFareDate ∧
    currentFareFactors.contains formerFareClause = false := by
  decide

-- MV04. Model the second tier of the current factors and the separate direction.
def gazettedTelanganaFactor : String × String := ("d", "i")
def letteredFareFactors : List String := ["a", "b", "c", "d"]
def childAddressesInFactorD : List String := []

theorem the_telangana_fare_notice_names_a_child_address_absent_from_factor_d :
    letteredFareFactors.contains gazettedTelanganaFactor.1 = true ∧
    childAddressesInFactorD.contains gazettedTelanganaFactor.2 = false := by
  decide

-- MV05. These are the subsections expressly cited by the two state instruments.
def stateTransportDirections : Nat := 1
def stateTransportScheme : Nat := 3

theorem the_punjab_timetable_and_kerala_scheme_use_different_subsections :
    stateTransportDirections ≠ stateTransportScheme := by
  decide

-- MV06. Check the base statutory amount separately from the notice's two amounts.
def juneDelhiFineStatement : Nat := 2000
def juneDelhiCompoundingAmount : Nat := 2000
def oldSection194Base : Nat := 2000
def amendedSection194Base : Nat := 20000

theorem the_delhi_highway_notice_uses_the_pre_amendment_base_fine :
    juneDelhiFineStatement = oldSection194Base ∧
    juneDelhiFineStatement ≠ amendedSection194Base ∧
    juneDelhiCompoundingAmount = juneDelhiFineStatement := by
  decide

-- MV07. The lists contain section labels. The retained 194E entry has an additional condition.
def formerCompoundingSample : List String := ["177", "177A", "194", "194E"]
def augustCompoundingSections : List String :=
  ["180", "181", "182", "182A", "183", "184", "189", "190", "192", "192B", "194E", "198"]

theorem the_august_compounding_list_omits_the_delhi_highway_provision :
    formerCompoundingSample.contains "194" = true ∧
    augustCompoundingSections.contains "194" = false ∧
    augustCompoundingSections.contains "194E" = true := by
  decide

-- MV08. The endpoint jurisdiction is explicitly stated in the Gazette table.
inductive Jurisdiction where | delhi | haryana
  deriving DecidableEq

def issuingTerritory : Jurisdiction := .delhi
def dwarkaRouteTerminalTerritory : Jurisdiction := .haryana

theorem the_delhi_highway_table_names_a_terminal_point_in_haryana :
    issuingTerritory ≠ dwarkaRouteTerminalTerritory := by
  decide

-- MV09. Compare the words identifying coverage and the amount used as the base.
inductive MonetaryLabel where | fine | penalty
  deriving DecidableEq

def annualAmountsCovered : List MonetaryLabel := [.fine, .penalty]
def namedAnnualBase : MonetaryLabel := .fine
def stateMultiplierAmountsCovered : List MonetaryLabel := [.fine, .penalty]

theorem the_annual_revision_mentions_penalties_but_keeps_the_existing_fines_base :
    annualAmountsCovered.contains .penalty = true ∧ namedAnnualBase ≠ .penalty ∧
    stateMultiplierAmountsCovered.contains .penalty = true := by
  decide

-- MV10. The following function models only section 177's own fallback route.
inductive FallbackOutcome where | outsideSection177 | warning | monetaryPenalty
  deriving DecidableEq

def fallbackOutcome (hasSpecificAmount firstContravention : Bool) : FallbackOutcome :=
  if hasSpecificAmount then .outsideSection177
  else if firstContravention then .warning
  else .monetaryPenalty

theorem the_general_traffic_penalty_uses_a_warning_only_in_its_first_fallback_case :
    fallbackOutcome false true = .warning ∧
    fallbackOutcome false false = .monetaryPenalty ∧
    fallbackOutcome true true = .outsideSection177 := by
  decide

-- MV11. Keep the nested labels on the two express Gazette addresses.
def signsAddress : Nat × Nat × String := (116, 1, "a")
def stageCarriageRoutesAddress : Nat × Nat × String := (68, 3, "ca")

theorem the_sign_and_route_notices_reach_distinct_nested_authorities :
    signsAddress = (116, 1, "a") ∧ stageCarriageRoutesAddress = (68, 3, "ca") ∧
    signsAddress ≠ stageCarriageRoutesAddress := by
  decide

-- MV12. Use the same issuance origin in both service examples.
def physicalDeliveryDays : Nat := 15
def electronicDeliveryDays : Nat := 3
def contestDaysFromIssue : Nat := 45

theorem the_challan_contest_clock_runs_from_issuance_for_both_delivery_modes :
    contestDaysFromIssue - physicalDeliveryDays = 30 ∧
    contestDaysFromIssue - electronicDeliveryDays = 42 := by
  decide

-- MV13. The resolution deadline is measured from expiry of the contest window.
def authorityResolutionDays : Nat := 30
def resolutionDeadline : Nat := contestDaysFromIssue + authorityResolutionDays

theorem the_resolution_deadline_uses_expiry_of_the_contest_period :
    resolutionDeadline = 75 ∧ 10 + authorityResolutionDays < 50 ∧ 50 ≤ resolutionDeadline := by
  decide

-- MV14. The two events have their own dates in this hypothetical.
def rejectionResponseDays : Nat := 30
def courtDepositPercent : Nat := 50

theorem receipt_and_upload_can_produce_two_response_dates :
    50 + rejectionResponseDays = 80 ∧ 55 + rejectionResponseDays = 85 ∧
    80 < 82 ∧ 82 ≤ 85 ∧ courtDepositPercent = 50 := by
  decide

-- MV15. Here both versions are compared against the same hypothetical expiry.
def draftReminderDay (paymentExpiry : Nat) : Nat := paymentExpiry - 15
def finalReminderDay (paymentExpiry : Nat) : Nat := paymentExpiry

theorem the_final_reminder_start_differs_from_the_draft :
    draftReminderDay 75 = 60 ∧ finalReminderDay 75 = 75 := by
  decide

-- MV16. The default paths for one challan depend on opposite contest facts.
def beforeFirstDefault (timelyContest : Bool) : Bool := !timelyContest
def beforeRejectedDefault (timelyContest rejection : Bool) : Bool := timelyContest && rejection

theorem an_uncontested_challan_and_a_rejected_contest_take_different_default_paths
    (contested rejected : Bool) :
    (beforeFirstDefault contested && beforeRejectedDefault contested rejected) = false := by
  cases contested <;> rfl

-- MV17. Count established offences for each separate one-year period.
def repeatGround (countInPeriod : Nat) : Bool := decide (5 ≤ countInPeriod)
def firstCountingDay : Nat := 20260101
def finalRuleGazetteDay : Nat := 20260121

theorem the_final_repeat_rule_uses_separate_periods_and_an_earlier_counting_start :
    firstCountingDay < finalRuleGazetteDay ∧ repeatGround 3 = false ∧
    repeatGround 2 = false ∧ repeatGround (3 + 2) = true := by
  decide

-- MV18. Notice identity and the disputed driver's identity are separate inputs.
def initialElectronicNoticeOwner : Bool := true
def ownerCanDisputeDriverIdentity : Bool := true

theorem the_registered_owner_notice_allows_a_separate_driver_identity_issue :
    initialElectronicNoticeOwner = true ∧ ownerCanDisputeDriverIdentity = true := by
  decide

-- MV19. The type word in the recital differs from the unnumbered clause structure.
def licensingRecitalKind : String := "sub-section"
def licensingActKind : String := "clause"

theorem the_2021_licensing_rules_mislabel_clause_q :
    licensingRecitalKind ≠ licensingActKind := by
  decide

-- MV20. The printed traffic rule still names the repealed Act's certificate.
def cameraCertificateCitation : String := "65B(4)"
def currentElectronicRecordCertificate : String := "63(4)"
def evidenceTransitionDay : Nat := 20240701

theorem the_traffic_certificate_citation_differs_from_the_new_evidence_provision :
    cameraCertificateCitation ≠ currentElectronicRecordCertificate ∧
    evidenceTransitionDay < finalRuleGazetteDay := by
  decide

end IndiaMotorVehiclesAuthority
