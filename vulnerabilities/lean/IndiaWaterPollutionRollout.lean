import LegalProofs.History

/-!
# Water pollution amendment and state adoption

The report records the source texts and the limits of each model. Dates used
for ordering have the format YYYYMMDD. The Karnataka adoption status in the
model is the status recorded in the November 2026 appraisal minutes.
-/

set_option autoImplicit false

namespace Legal.IndiaWaterPollutionRollout

private def inForceOn (start day : Nat) : Bool := decide (start ≤ day)

private def andhraResolution : Nat := 20260820
private def andhraExecutiveDate : Nat := 20260911
private def meghalayaResolution : Nat := 20250305
private def meghalayaExecutiveDate : Nat := 20250424

theorem legislative_and_executive_readings_cover_different_days :
    (∃ day, inForceOn andhraResolution day = true ∧ inForceOn andhraExecutiveDate day = false) ∧
    (∃ day, inForceOn meghalayaResolution day = true ∧ inForceOn meghalayaExecutiveDate day = false) := by
  exact ⟨⟨20260825, by decide⟩, ⟨20250315, by decide⟩⟩

private def adoptedWaterAmendment : Nat × Nat := (5, 2024)
private def westBengalOperativeTitle : Nat × Nat := (5, 1974)
private def principalWaterAct : Nat × Nat := (6, 1974)
private def adjudicatorAppointmentCitation : Nat × Nat := (6, 1981)

theorem the_two_implementation_notices_keep_act_numbers_with_wrong_years :
    westBengalOperativeTitle.1 = adoptedWaterAmendment.1 ∧
      westBengalOperativeTitle.2 ≠ adoptedWaterAmendment.2 ∧
      adjudicatorAppointmentCitation.1 = principalWaterAct.1 ∧
      adjudicatorAppointmentCitation.2 ≠ principalWaterAct.2 := by
  decide

private inductive WaterVersion where
  | prior
  | amended
  deriving DecidableEq

private def karnatakaVersion : WaterVersion := .prior
private def penaltyTableListsSection45E : Bool := true
private def hasSection45E (version : WaterVersion) : Bool := version == .amended

theorem the_karnataka_penalty_table_lists_an_amended_section_early :
    penaltyTableListsSection45E = true ∧ hasSection45E karnatakaVersion = false := by
  decide

private def portalPrescription (operational : Bool) : Bool := operational
private def section27aAvailable (version : WaterVersion) : Bool := version == .amended

theorem the_all_states_portal_prescription_reaches_a_state_without_section27a :
    portalPrescription true = true ∧ section27aAvailable karnatakaVersion = false := by
  decide

private def daysToAppealFromReceipt : Nat := 60
private def daysToPayFromImposition : Nat := 90

theorem delayed_receipt_can_leave_an_appeal_window_after_payment_is_due :
    ∃ receipt appeal : Nat,
      receipt ≤ appeal ∧ daysToPayFromImposition < appeal ∧
      appeal ≤ receipt + daysToAppealFromReceipt := by
  exact ⟨40, 95, by decide⟩

private inductive ParentAct where
  | water
  | environment
  deriving DecidableEq

private def inquiryRuleFundCitation : ParentAct × Nat := (.water, 16)
private def statutoryFundCitation : ParentAct × Nat := (.environment, 16)

theorem the_inquiry_rule_and_water_act_name_different_section16_addresses :
    inquiryRuleFundCitation.2 = statutoryFundCitation.2 ∧
      inquiryRuleFundCitation.1 ≠ statutoryFundCitation.1 := by
  decide

private def firstWaterAmendmentDate : Nat := 20240215
private def environmentFundProvisionDate : Nat := 20240401

theorem the_water_credit_provision_precedes_the_environment_fund_provision :
    ∃ day, inForceOn firstWaterAmendmentDate day = true ∧
      inForceOn environmentFundProvisionDate day = false := by
  exact ⟨20240301, by decide⟩

private def fundReportsRequireLocalLegislature : Bool := true
private def andamanNicobarHasLocalLegislature : Bool := false
private def andamanNicobarCoveredFromFirstCommencement : Bool := true

theorem fund_reporting_names_a_local_legislature_a_covered_territory_lacks :
    andamanNicobarCoveredFromFirstCommencement = true ∧
      fundReportsRequireLocalLegislature = true ∧ andamanNicobarHasLocalLegislature = false := by
  decide

private structure OfficePurchase where
  necessaryForProjectUnit : Bool
  withinAdministrativeCap : Bool
  forGovernmentOffice : Bool

private def administrativePurchaseListed (purchase : OfficePurchase) : Bool :=
  purchase.necessaryForProjectUnit && purchase.withinAdministrativeCap

private def governmentOfficePurchaseBarred (purchase : OfficePurchase) : Bool :=
  purchase.forGovernmentOffice

theorem necessary_equipment_for_a_government_project_unit_office_matches_both_rules :
    ∃ purchase : OfficePurchase,
      administrativePurchaseListed purchase = true ∧ governmentOfficePurchaseBarred purchase = true := by
  exact ⟨⟨true, true, true⟩, by decide⟩

private def consentOperativeUntilCancelled (cancelled : Bool) : Bool := !cancelled

private def beforeStatedExpiry (day : Nat) (expiry : Option Nat) : Bool :=
  match expiry with
  | none => false
  | some lastDay => decide (day < lastDay)

theorem an_indefinite_consent_lacks_the_date_used_in_the_cancellation_sentence :
    consentOperativeUntilCancelled false = true ∧
      beforeStatedExpiry 20260601 none = false := by
  decide

private def paragraph5IncreaseCapCitation : Nat := 1
private def subparagraphsWithScheduleFeeCeiling : List Nat := [2]

theorem the_fee_increase_citation_still_points_to_the_replaced_ceiling :
    subparagraphsWithScheduleFeeCeiling.contains paragraph5IncreaseCapCitation = false ∧
      subparagraphsWithScheduleFeeCeiling.contains 2 = true := by
  decide

private inductive ConsentDecision where
  | grant
  | refusal
  deriving DecidableEq

private def establishmentRowBefore : List ConsentDecision := [.grant, .refusal]
private def establishmentRowAfter : List ConsentDecision := [.grant]
private def decisionDaysForRedEstablishment : Nat := 60

theorem the_amended_establishment_row_leaves_out_the_refusal_deadline :
    establishmentRowBefore.contains .refusal = true ∧
      establishmentRowAfter.contains .refusal = false ∧
      establishmentRowAfter.contains .grant = true ∧ decisionDaysForRedEstablishment = 60 := by
  decide

private inductive ClearanceBody where
  | appraisalCommittee
  | regulatoryAuthority
  deriving DecidableEq

private def guidelinesLocationConditionSetter : ClearanceBody := .appraisalCommittee
private def eiaRecommendationBody : ClearanceBody := .appraisalCommittee
private def eiaDecisionBody : ClearanceBody := .regulatoryAuthority

theorem the_guidelines_attribute_conditions_to_the_eia_recommending_body :
    guidelinesLocationConditionSetter = eiaRecommendationBody ∧
      guidelinesLocationConditionSetter ≠ eiaDecisionBody := by
  decide

end Legal.IndiaWaterPollutionRollout
