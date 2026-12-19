import LegalProofs.History

/-!
# Amendment and recovered Gazette checks

The Gazette transcriptions, commencement dates and provision subjects are
documented in `AMENDMENT-REVIEW.md`. Each theorem checks the corresponding
textual claim under the encoding stated there.
-/

set_option autoImplicit false

namespace Legal.IndiaAmendmentReview

private def auditDate : Date := 20261208
private def delhiPoliceAmendment : Date := 20260515
private def delhiPoliceExceptionAddress : Nat := 112
private def delhiPoliceOmissions : List Nat := [88, 89, 90, 95, 98, 99, 101, 102, 103, 106, 108, 112]
private def delhiPolicePunishment : History := [(delhiPoliceAmendment, true)]
private def delhiPoliceException : History := [(delhiPoliceAmendment, false), (19780701, true)]

theorem delhi_police_punishment_keeps_omitted_exception :
    delhiPoliceOmissions.contains delhiPoliceExceptionAddress = true ∧
      delhiPolicePunishment.at auditDate = true ∧ delhiPoliceException.at auditDate = false :=
  ⟨rfl, rfl, rfl⟩

private def railwaysOmissionDate : Date := 20260619
private def railwaysLevelCrossingSection : Nat := 176
private def railwaysLevelCrossing : History := [(railwaysOmissionDate, false), (19900701, true)]
private def railwaysDefinitionRanges : List (Nat × Nat) := [(173, 176), (172, 176)]
private def railwaysArrestRange : Nat × Nat := (172, 175)

private def inSectionRange (address : Nat) (ends : Nat × Nat) : Bool :=
  ends.1 ≤ address && address ≤ ends.2

theorem railways_definition_lists_keep_omitted_section :
    railwaysLevelCrossing.at auditDate = false ∧
      railwaysDefinitionRanges.all (inSectionRange railwaysLevelCrossingSection) = true ∧
      inSectionRange railwaysLevelCrossingSection railwaysArrestRange = false :=
  ⟨rfl, rfl, rfl⟩

private inductive Sanction where
  | criminal | civil | omitted
  deriving DecidableEq

private def drugsCivilDate : Date := 20241231
private def drugsOmissionDate : Date := 20270630
private def repeatFineProvision : History := [(drugsOmissionDate, false), (drugsCivilDate, true)]

private def analystReportSanction (date : Date) : Sanction :=
  if drugsOmissionDate ≤ date then .omitted
  else if drugsCivilDate ≤ date then .civil else .criminal

private def repeatFineCondition (priorConviction currentConviction : Bool) : Bool :=
  priorConviction && currentConviction

theorem drugs_repeat_fine_requires_a_conviction_in_the_civil_period :
    drugsCivilDate ≤ auditDate ∧ auditDate < drugsOmissionDate ∧
      repeatFineProvision.at drugsOmissionDate = false ∧
      ∀ (date : Date), drugsCivilDate ≤ date → date < drugsOmissionDate → ∀ (priorConviction : Bool),
        repeatFineProvision.at date = true ∧ analystReportSanction date = .civil ∧
          repeatFineCondition priorConviction (decide (analystReportSanction date = .criminal)) = false := by
  refine ⟨by decide, by decide, rfl, ?_⟩
  intro date afterConversion beforeOmission priorConviction
  have before : ¬ drugsOmissionDate ≤ date := Nat.not_le_of_lt beforeOmission
  have live : repeatFineProvision.at date = true := by
    change (if drugsOmissionDate ≤ date then false else if drugsCivilDate ≤ date then true else false) = true
    rw [ite_eq_right before, ite_eq_left afterConversion]
  have civil : analystReportSanction date = .civil := by
    unfold analystReportSanction
    rw [ite_eq_right before, ite_eq_left afterConversion]
  refine ⟨live, civil, ?_⟩
  rw [civil]
  cases priorConviction <;> rfl

private inductive RopewaySubject where
  | insuranceCover | reopenAfterClosure | prescribedReturns | makeRules
  deriving DecidableEq

private def reopeningRuleReference : Nat × Nat := (20, 2)
private def ropewaySubsectionSubjects : List ((Nat × Nat) × RopewaySubject) :=
  [((20, 2), .insuranceCover), ((22, 2), .reopenAfterClosure)]

theorem manipur_ropeway_reopening_rule_points_to_insurance :
    List.lookup reopeningRuleReference ropewaySubsectionSubjects = some .insuranceCover ∧
      List.lookup (22, 2) ropewaySubsectionSubjects = some .reopenAfterClosure := by decide

private def returnsPenaltyRuleReference : Nat := 29
private def ropewaySectionSubjects : List (Nat × RopewaySubject) :=
  [(29, .prescribedReturns), (36, .makeRules)]

theorem manipur_ropeway_returns_penalty_points_to_the_returns_duty :
    List.lookup returnsPenaltyRuleReference ropewaySectionSubjects = some .prescribedReturns ∧
      List.lookup 36 ropewaySectionSubjects = some .makeRules := by decide

private inductive AccidentOutcome where
  | death | permanentDisablement | minorInjuryOnly
  deriving DecidableEq

private def noFaultLiabilityOutcomes : List AccidentOutcome := [.death, .permanentDisablement]
private def noFaultAmountMentions : List AccidentOutcome := [.death, .minorInjuryOnly]

theorem manipur_ropeway_minor_injury_amount_lacks_the_matching_liability_trigger :
    noFaultAmountMentions.contains .minorInjuryOnly = true ∧
      noFaultLiabilityOutcomes.contains .minorInjuryOnly = false ∧
      noFaultLiabilityOutcomes.contains .permanentDisablement = true := by decide

private inductive CouncilDefinition where
  | practitionersList | appointedOfficer
  deriving DecidableEq

private def registerDefinitions : List (Char × String × CouncilDefinition) :=
  [('j', "Register", .practitionersList), ('k', "Register", .appointedOfficer)]

theorem arunachal_homoeopathy_register_names_the_list_and_the_officer :
    List.lookup 'j' registerDefinitions = some ("Register", .practitionersList) ∧
      List.lookup 'k' registerDefinitions = some ("Register", .appointedOfficer) := by decide

private def printedRegulationAuthority : Option Nat := none
private def councilRulemakingSection : Nat := 15
private def assemblyLayingSection : Nat := 16
private def printedAssemblyLayingReference : Nat := assemblyLayingSection

theorem arunachal_homoeopathy_rulemaking_addresses_are_missing_or_self_referential :
    printedRegulationAuthority = none ∧ printedAssemblyLayingReference = assemblyLayingSection ∧
      printedAssemblyLayingReference ≠ councilRulemakingSection := by decide

private def recognisedQualificationAddresses : List (Nat × Nat) := [(1973, 2), (1973, 3)]
private def homoeopathyCouncilRepeal : Date := 20210705
private def homoeopathyRecognitionRegulations : Date := 20230712
private def nationalRecognitionActYear : Nat := 2020

theorem arunachal_homoeopathy_qualification_definition_names_the_old_schedules :
    recognisedQualificationAddresses.map Prod.fst = [1973, 1973] ∧
      recognisedQualificationAddresses.all (fun address => address.1 != nationalRecognitionActYear) = true ∧
      homoeopathyCouncilRepeal < homoeopathyRecognitionRegulations ∧
      homoeopathyRecognitionRegulations ≤ auditDate := by decide

private def armedPoliceAmendmentNumber : Nat := 45
private def nationalSubstantiveCodeNumber : Nat := 45
private def nationalProcedureCodeNumber : Nat := 46
private def arunachalGeneralProcedureCodeNumber : Nat := 46

theorem arunachal_armed_police_procedure_title_has_the_other_codes_number :
    armedPoliceAmendmentNumber = nationalSubstantiveCodeNumber ∧
      armedPoliceAmendmentNumber ≠ nationalProcedureCodeNumber ∧
      arunachalGeneralProcedureCodeNumber = nationalProcedureCodeNumber := by decide

private inductive JudicialSubject where
  | refusingOath | giftsToScreenOffender | falseEvidence | interruptingJudicialProceeding
  deriving DecidableEq

private def nyayaSubjects : List (Nat × JudicialSubject) :=
  [(213, .refusingOath), (251, .giftsToScreenOffender), (229, .falseEvidence),
    (267, .interruptingJudicialProceeding)]
private def arunachalTenancySubstitutions : List Nat := [213, 251]
private def arunachalGstSubstitutions : List Nat := [213, 251]
private def arunachalGstSummonsSubstitutions : List Nat := [229, 267]

theorem arunachal_tenancy_and_gst_substitute_unrelated_offence_addresses :
    arunachalTenancySubstitutions = arunachalGstSubstitutions ∧
      arunachalGstSubstitutions.map (fun s => List.lookup s nyayaSubjects) =
        [some .refusingOath, some .giftsToScreenOffender] ∧
      arunachalGstSummonsSubstitutions.map (fun s => List.lookup s nyayaSubjects) =
        [some .falseEvidence, some .interruptingJudicialProceeding] := by decide

private def oldGstProcedureChapter : Nat × Bool := (26, false)
private def replacedGstProcedureChapter : Nat × Bool := (28, true)

theorem arunachal_gst_amendment_flips_the_procedural_chapter_exception :
    oldGstProcedureChapter.2 = false ∧
      replacedGstProcedureChapter.2 = true ∧
      oldGstProcedureChapter.2 ≠ replacedGstProcedureChapter.2 := by decide

#print axioms delhi_police_punishment_keeps_omitted_exception
#print axioms railways_definition_lists_keep_omitted_section
#print axioms drugs_repeat_fine_requires_a_conviction_in_the_civil_period
#print axioms manipur_ropeway_reopening_rule_points_to_insurance
#print axioms manipur_ropeway_returns_penalty_points_to_the_returns_duty
#print axioms manipur_ropeway_minor_injury_amount_lacks_the_matching_liability_trigger
#print axioms arunachal_homoeopathy_register_names_the_list_and_the_officer
#print axioms arunachal_homoeopathy_rulemaking_addresses_are_missing_or_self_referential
#print axioms arunachal_homoeopathy_qualification_definition_names_the_old_schedules
#print axioms arunachal_armed_police_procedure_title_has_the_other_codes_number
#print axioms arunachal_tenancy_and_gst_substitute_unrelated_offence_addresses
#print axioms arunachal_gst_amendment_flips_the_procedural_chapter_exception

end Legal.IndiaAmendmentReview
