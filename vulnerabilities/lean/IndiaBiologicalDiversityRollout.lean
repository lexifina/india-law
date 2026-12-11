import LegalProofs.History

/-!
# Biological Diversity Act and administrative rollout

The accompanying report supplies the published inputs and the limits of each
comparison. Calendar dates used only for ordering have the format YYYYMMDD.
-/

set_option autoImplicit false

namespace Legal.IndiaBiologicalDiversityRollout

private def rulesSigningDayInOctober : Nat := 22
private def rulesGazetteDayInOctober : Nat := 25

private def decemberDayAfterSixty (octoberDay : Nat) : Nat :=
  octoberDay + 60 - (31 + 30)

theorem the_rules_dates_yield_two_sixty_day_calculations :
    decemberDayAfterSixty rulesSigningDayInOctober = 21 ∧
      decemberDayAfterSixty rulesGazetteDayInOctober = 24 := by
  decide

private def newCertificateRuleStart : Nat := 20251101
private def fullCertificatePortalOperation : Nat := 20260121
private def newCertificateRuleRequiresPortal : Bool := true

theorem the_online_certificate_rule_predates_full_portal_operation :
    newCertificateRuleRequiresPortal = true ∧
      ∃ date, newCertificateRuleStart ≤ date ∧ date < fullCertificatePortalOperation := by
  exact ⟨by decide, ⟨20251201, by decide⟩⟩

private inductive BiodiversityAct where
  | principal
  | amending
  deriving DecidableEq

private def punjabConstitutionCitation : BiodiversityAct × Nat := (.amending, 22)
private def stateBoardConstitutionPower : BiodiversityAct × Nat := (.principal, 22)
private def principalSectionChangedByAmendment22 : Nat := 24

theorem the_punjab_notification_names_the_amending_acts_section22 :
    punjabConstitutionCitation ≠ stateBoardConstitutionPower ∧
      principalSectionChangedByAmendment22 ≠ stateBoardConstitutionPower.2 := by
  decide

private inductive Government where
  | union
  | state
  deriving DecidableEq

private def governmentOfNamedPunjabRegionalOffice : Government := .union
private def governmentOfEligibleExOfficioDepartments : Government := .state

theorem the_punjab_regional_office_seat_can_represent_a_union_department :
    governmentOfNamedPunjabRegionalOffice ≠ governmentOfEligibleExOfficioDepartments := by
  decide

private def governmentIssuingGoaAppointment : Government := .state
private def governmentNamedInSection55A : Government := .union

theorem the_goa_notice_uses_a_different_appointing_government :
    governmentIssuingGoaAppointment ≠ governmentNamedInSection55A := by
  decide

private inductive AppellateSection where
  | determinationOrBoardOrder
  | adjudicatingOfficerOrder
  deriving DecidableEq

private def rule24AppealCitation : AppellateSection := .determinationOrBoardOrder
private def statutoryPenaltyAppeal : AppellateSection := .adjudicatingOfficerOrder

private def ordinaryDays : AppellateSection → Nat
  | .determinationOrBoardOrder => 30
  | .adjudicatingOfficerOrder => 60

theorem a_penalty_appeal_can_fall_between_the_two_ordinary_windows :
    rule24AppealCitation ≠ statutoryPenaltyAppeal ∧
      ∃ filingDay, ordinaryDays rule24AppealCitation < filingDay ∧
        filingDay ≤ ordinaryDays statutoryPenaltyAppeal := by
  exact ⟨by decide, ⟨45, by decide⟩⟩

private inductive InquiryRecipient where
  | presentingOfficer
  | respondent
  deriving DecidableEq

private def recipientsNamedForInquiryDate : List InquiryRecipient := [.presentingOfficer]

theorem the_required_communication_can_omit_the_respondent_at_the_inquiry_stage :
    recipientsNamedForInquiryDate.contains .presentingOfficer = true ∧
      recipientsNamedForInquiryDate.contains .respondent = false := by
  decide

private inductive PenaltyRuleText where
  | ordinaryAmount
  | opportunityToBeHeard
  | relationToCompensation
  deriving DecidableEq

private def damageComparatorCitation : PenaltyRuleText := .opportunityToBeHeard
private def continuedPenaltyCitations : List PenaltyRuleText :=
  [.opportunityToBeHeard, .relationToCompensation]

theorem the_penalty_rule_points_to_subrules_that_do_not_supply_the_base_amount :
    damageComparatorCitation ≠ .ordinaryAmount ∧
      continuedPenaltyCitations.contains .ordinaryAmount = false := by
  decide

private def nationalFundInstruction (realisedUnderRules : Bool) : Bool := realisedUnderRules
private def stateOrTerritoryFundInstruction (section7Penalty : Bool) : Bool := section7Penalty

theorem a_section7_penalty_matches_both_fund_instructions :
    nationalFundInstruction true = true ∧ stateOrTerritoryFundInstruction true = true := by
  decide

private def oldHighCourtAppealAppliesAfterTribunal : Bool := false
private def highCourtAppealAfterAmendmentNamesDirections : Bool := true
private def statutoryTribunalAppealNamesDirections : Bool := false

theorem the_direction_amendment_updates_a_disapplied_appeal_section :
    oldHighCourtAppealAppliesAfterTribunal = false ∧
      highCourtAppealAfterAmendmentNamesDirections = true ∧
      statutoryTribunalAppealNamesDirections = false := by
  decide

private inductive BenefitSharingBody where
  | authority
  | stateBoard
  | territoryCouncil
  deriving DecidableEq

private def issuersNamedInAppealClause : List BenefitSharingBody := [.authority, .stateBoard]
private def issuersNamedInRejectionForm : List BenefitSharingBody := [.stateBoard, .territoryCouncil]

theorem the_rejection_form_names_a_council_outside_the_literal_appeal_list :
    issuersNamedInRejectionForm.contains .territoryCouncil = true ∧
      issuersNamedInAppealClause.contains .territoryCouncil = false := by
  decide

private inductive PriorIntimationForm where
  | stateFormOne
  | regulationFormB
  deriving DecidableEq

private def punjabIntimationForm : PriorIntimationForm := .stateFormOne
private def benefitSharingRegulationForm : PriorIntimationForm := .regulationFormB

theorem two_published_rules_prescribe_different_labels_for_the_state_filing :
    punjabIntimationForm ≠ benefitSharingRegulationForm := by
  decide

private def recordedCodeReferences : List (Nat × Nat) :=
  [(1860, 193), (1860, 196), (1860, 228), (1860, 21), (1973, 195)]
private def retainedProcedureChapter : Nat × Nat := (1973, 26)
private def successorCodesStart : Nat := 20240701
private def reviewDate : Nat := 20261209

theorem the_printed_code_references_remain_after_the_replacement_date :
    successorCodesStart < reviewDate ∧
      recordedCodeReferences.all (fun reference => reference.1 < 2023) = true ∧
      retainedProcedureChapter.1 = 1973 := by
  decide

end Legal.IndiaBiologicalDiversityRollout
