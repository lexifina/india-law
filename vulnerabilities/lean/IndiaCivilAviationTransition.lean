import LegalProofs.History

/-!
# Indian civil aviation transition

The audit report gives the Gazette locations for these transcriptions. The
models check the printed dates, addresses, classifications and consequences.
-/

set_option autoImplicit false

namespace Legal.IndiaCivilAviationTransition

private inductive SavingPhrase where
  | consistencyCondition
  | deemedUnderCorrespondingProvisions
  deriving DecidableEq

private def rule220AfterShall : List SavingPhrase := [.consistencyCondition]
private def section43AfterShall : List SavingPhrase :=
  [.consistencyCondition, .deemedUnderCorrespondingProvisions]

theorem english_rule_220_ends_after_the_consistency_condition :
    rule220AfterShall = [.consistencyCondition] ∧
      section43AfterShall.contains .deemedUnderCorrespondingProvisions = true ∧
      rule220AfterShall.contains .deemedUnderCorrespondingProvisions = false := by
  decide

private inductive RadioLicenceIssuer where
  | wirelessPlanningAndCoordinationWing
  | directorateGeneralOfCivilAviation
  deriving DecidableEq

private def rule219Preserved : List RadioLicenceIssuer :=
  [.wirelessPlanningAndCoordinationWing, .directorateGeneralOfCivilAviation]
private def rule219RenewalApplicantIssuers : List RadioLicenceIssuer := rule219Preserved
private def rule219CorrespondingGrantIssuers : List RadioLicenceIssuer :=
  [.wirelessPlanningAndCoordinationWing]

theorem radio_renewal_grant_omits_an_issuer_allowed_to_apply :
    rule219RenewalApplicantIssuers.contains .directorateGeneralOfCivilAviation = true ∧
      rule219CorrespondingGrantIssuers.contains .directorateGeneralOfCivilAviation = false ∧
      rule219CorrespondingGrantIssuers.contains .wirelessPlanningAndCoordinationWing = true := by
  decide

private inductive AppealRecipient where
  | firstAppellateOfficer
  | secondAppellateOfficer
  | centralGovernment
  deriving DecidableEq

private def section33AppealFromDirectorGeneral : AppealRecipient := .centralGovernment
private def dangerousGoodsRule22Recipients : List AppealRecipient :=
  [.firstAppellateOfficer, .secondAppellateOfficer]
private def niyamRule216Recipients : List AppealRecipient :=
  [.firstAppellateOfficer, .secondAppellateOfficer]

theorem aviation_appeal_rules_omit_the_central_government_destination :
    dangerousGoodsRule22Recipients.contains section33AppealFromDirectorGeneral = false ∧
      niyamRule216Recipients.contains section33AppealFromDirectorGeneral = false := by
  decide

private structure InFlightImaging where
  isAerialSurvey : Bool
  usesPhotographyOrVideo : Bool
  hasPermission : Bool

private def fifthTable1Row4 (act : InFlightImaging) : Bool :=
  act.isAerialSurvey && !act.hasPermission
private def fifthTable2Row2 (act : InFlightImaging) : Bool :=
  act.usesPhotographyOrVideo && !act.hasPermission
private def compoundingTableNumbers : List Nat := [2]

theorem photographic_survey_can_match_both_offence_tables :
    ∃ act : InFlightImaging,
      fifthTable1Row4 act = true ∧ fifthTable2Row2 act = true ∧
        compoundingTableNumbers.contains 1 = false ∧
        compoundingTableNumbers.contains 2 = true := by
  exact ⟨⟨true, true, false⟩, by decide⟩

private inductive PenaltyScope where
  | wholeSubrule
  | proviso
  deriving DecidableEq

private structure PenaltyAddress where
  rule : Nat
  subrule : Nat
  scope : PenaltyScope
  deriving DecidableEq

private def sixthRow114Description : PenaltyAddress := ⟨177, 3, .wholeSubrule⟩
private def sixthRow114RelevantRule : PenaltyAddress := ⟨177, 3, .proviso⟩

theorem sixth_schedule_row_114_points_to_two_different_scopes :
    sixthRow114Description.rule = sixthRow114RelevantRule.rule ∧
      sixthRow114Description.subrule = sixthRow114RelevantRule.subrule ∧
      sixthRow114Description.scope ≠ sixthRow114RelevantRule.scope := by
  decide

private def section32BarsPenalty (priorAction : Bool) : Bool := priorAction
private def scheduleBarsPenalty (priorAction knownToOfficer : Bool) : Bool :=
  priorAction && knownToOfficer

theorem previous_action_can_bar_penalty_before_the_officer_knows :
    section32BarsPenalty true = true ∧ scheduleBarsPenalty true false = false := by
  decide

private inductive DemolitionAppealDisposition where
  | confirm
  | reject
  | modify
  deriving DecidableEq

private def demolitionRule7Dispositions : List DemolitionAppealDisposition := [.confirm, .reject]
private def demolitionRule8AppealOrders : List DemolitionAppealDisposition := [.confirm, .modify]
private def demolitionRule10AppealOrders : List DemolitionAppealDisposition := [.confirm, .modify]

theorem demolition_enforcement_calls_for_an_unlisted_appeal_disposition :
    demolitionRule7Dispositions.contains .modify = false ∧
      demolitionRule8AppealOrders.contains .modify = true ∧
      demolitionRule10AppealOrders.contains .modify = true := by
  decide

private def interestReportingDays : Nat := 30

theorem registration_deadline_can_precede_creation_of_the_interest :
    ∃ (registrationDay interestDay : Nat),
      0 < registrationDay ∧ registrationDay + interestReportingDays < interestDay ∧
        ∀ filedDay : Nat, interestDay ≤ filedDay →
          registrationDay + interestReportingDays < filedDay := by
  refine ⟨10, 45, by decide, by decide, ?_⟩
  intro filedDay filedAfterCreation
  exact Nat.lt_of_lt_of_le (by decide : 10 + interestReportingDays < 45) filedAfterCreation

private def formIIRequiredBy : List Nat := [7, 10]
private def formIICaptionCites : List Nat := [10]

theorem aircraft_object_dues_form_omits_the_quarterly_reporting_address :
    formIIRequiredBy.contains 7 = true ∧
      formIIRequiredBy.contains 10 = true ∧
      formIICaptionCites.contains 7 = false ∧
      formIICaptionCites.contains 10 = true := by
  decide

private def passengerFeeReference : Nat × Nat := (1937, 88)
private def passengerFeeSuccessor : Nat × Nat := (2026, 134)
private def principalRulesCutover : Nat := 20270101

theorem airport_tariff_act_cites_the_retiring_passenger_fee_rule :
    20261209 < principalRulesCutover ∧
      passengerFeeReference.1 ≠ passengerFeeSuccessor.1 ∧
      passengerFeeReference.2 ≠ passengerFeeSuccessor.2 := by
  decide

private inductive TariffFunction where
  | developmentFees
  | passengerServiceFee
  deriving DecidableEq

private def aeraSection13Function (clause : Char) : Option TariffFunction :=
  match clause with
  | 'b' => some .developmentFees
  | 'c' => some .passengerServiceFee
  | _ => none

private def oldUserDevelopmentFeeClause : Char := 'b'
private def niyamPassengerServiceFeeClause : Char := 'c'
private def niyamUserDevelopmentFeeClause : Char := 'c'

theorem the_user_development_fee_rule_points_to_the_passenger_fee_function :
    aeraSection13Function niyamUserDevelopmentFeeClause = some .passengerServiceFee ∧
      aeraSection13Function oldUserDevelopmentFeeClause = some .developmentFees ∧
      niyamUserDevelopmentFeeClause = niyamPassengerServiceFeeClause := by
  decide

private def merchantShippingRepeal : Nat := 20260315
private def aviationWreckReference : Nat × Nat := (1958, 13)
private def currentShippingWreckPart : Nat × Nat := (2025, 12)
private def currentPartNumberUsedForOtherVessels : Nat := 13

theorem aviation_wreck_reference_retains_the_old_part_and_act :
    merchantShippingRepeal < 20261209 ∧
      aviationWreckReference.1 ≠ currentShippingWreckPart.1 ∧
      aviationWreckReference.2 ≠ currentShippingWreckPart.2 ∧
      aviationWreckReference.2 = currentPartNumberUsedForOtherVessels := by
  decide

end Legal.IndiaCivilAviationTransition
