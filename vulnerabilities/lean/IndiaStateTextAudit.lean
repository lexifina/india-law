import LegalProofs.History

/-!
# References and wording in Indian Gazette publications

The transcriptions and effective dates are sourced in `STATE-TEXT-AUDIT.md`.
The comparisons use those inputs. The construction of the Acts and the effect
of transitional provisions are questions of law.
-/

set_option autoImplicit false

namespace Legal.IndiaStateTextAudit

-- The earlier entries anchor the histories at the first date used below.
private def indianPenalCode : History := [(20240701, false), (20190603, true)]
private def criminalProcedureCode : History := [(20240701, false), (20190603, true)]
private def assamShopsPublished : Date := 20250321
private def assamShopsAmended : Date := 20260902

-- The pairs record the Act title year and cited section.
private def assamPrincipalInspectionCitations : List (Nat × Nat) :=
  [(1860, 21), (1860, 175), (1860, 176), (1973, 94)]
private def assamAmendedPublicServantCitation : Nat × Nat × Nat := (2023, 2, 28)
private def assamAmendedSearchCodeYear : Nat := 2023

theorem assam_shops_used_the_older_codes_on_publication :
    indianPenalCode.at assamShopsPublished = false ∧
      criminalProcedureCode.at assamShopsPublished = false ∧
      assamPrincipalInspectionCitations.map Prod.fst = [1860, 1860, 1860, 1973] ∧
      assamAmendedPublicServantCitation = (2023, 2, 28) ∧
      assamAmendedSearchCodeYear = 2023 ∧ assamShopsPublished < assamShopsAmended := by decide

-- The path inside section 24 records subsection, clause and sub-clause.
private def publicServantSubsectionClauses : List (Nat × Char) := []
private def inspectionSubsectionClauses : List (Nat × Char) :=
  [(2, 'a'), (2, 'b'), (2, 'c'), (2, 'd'), (2, 'e'), (2, 'f'), (2, 'g')]
private def principalSearchAddress : Nat × (Nat × Char) := (2, (2, 'e'))
private def amendedSearchAddress : Nat × (Nat × Char) := (3, (2, 'e'))
private def section24Subclauses (n : Nat) : List (Nat × Char) :=
  if n = 2 then publicServantSubsectionClauses else if n = 3 then inspectionSubsectionClauses else []

theorem assam_shops_amendment_fixed_the_inspection_address :
    (section24Subclauses principalSearchAddress.1).contains principalSearchAddress.2 = false ∧
      (section24Subclauses amendedSearchAddress.1).contains amendedSearchAddress.2 = true := by decide

private def assamMarginalSubstitution : Nat × Nat := (2, 2023)
private def assamAmendmentMargin : Nat × Nat := (46, 2023)
private def bnssGazetteIdentity : Nat × Nat := (46, 2023)

theorem assam_shops_amendment_assigns_two_numbers_to_the_named_code :
    assamMarginalSubstitution ≠ bnssGazetteIdentity ∧ assamAmendmentMargin = bnssGazetteIdentity := by decide

private def assamOriginalCognizanceWords : List String := ["unless", "a", "complaint", "in", "respect", "thereof", "is", "made"]
private def assamAmendedCognizanceWords : List String := ["and", "30", "made", "by", "or", "with", "the", "previous", "sanction"]

theorem assam_shops_cognizance_replacement_drops_the_express_complaint :
    assamOriginalCognizanceWords.contains "complaint" = true ∧
      assamAmendedCognizanceWords.contains "complaint" = false ∧
      assamAmendedCognizanceWords.contains "sanction" = true := by decide

private inductive ProcurementTopic where
  | appealForm | appealHearing | professionalStandards | bidAndContractManagement | other
  deriving DecidableEq

private def procurementRulemakingLabels : List (Nat × ProcurementTopic) :=
  [(22, .appealForm), (24, .appealHearing), (23, .professionalStandards),
    (24, .bidAndContractManagement), (25, .other)]

theorem assam_procurement_rulemaking_label_24_names_two_topics :
    (procurementRulemakingLabels.filter (fun entry => entry.1 == 24)).map Prod.snd =
      [ProcurementTopic.appealHearing, .bidAndContractManagement] := by decide

private def odishaHealthPublished : Date := 20211102
private def odishaMedicalActsInDefinition : List Nat := [1956, 1970, 1973, 1948]
private def medicalActsRepealed : List (Nat × Date) :=
  [(1956, 20200925), (1970, 20210611), (1973, 20210705), (1948, 20260319)]

theorem odisha_health_definition_names_three_acts_repealed_before_publication :
    odishaMedicalActsInDefinition = medicalActsRepealed.map Prod.fst ∧
      (medicalActsRepealed.filter (fun entry => entry.2 < odishaHealthPublished)).map Prod.fst =
        [1956, 1970, 1973] ∧ odishaHealthPublished < 20260319 := by decide

private structure UniversityGazette where
  actNumber : Nat
  published : Date
  companyRegistration : Nat × Nat
  companyDirector : Nat × Nat × Nat

private def universityGazettes : List UniversityGazette :=
  [⟨15, 20230316, (1956, 25), (1956, 2, 13)⟩, ⟨16, 20230316, (1956, 25), (1956, 2, 13)⟩,
   ⟨17, 20230316, (1956, 25), (1956, 2, 13)⟩, ⟨18, 20230316, (1956, 25), (1956, 2, 13)⟩,
   ⟨19, 20230316, (1956, 25), (1956, 2, 13)⟩, ⟨20, 20230316, (1956, 25), (1956, 2, 13)⟩,
   ⟨21, 20230331, (1956, 25), (1956, 2, 13)⟩]
private def companies1956 : History := [(20190130, false), (20190129, true)]

theorem karnataka_university_acts_name_the_repealed_companies_act :
    universityGazettes.map UniversityGazette.actNumber = [15, 16, 17, 18, 19, 20, 21] ∧
      universityGazettes.all (fun entry => !(companies1956.at entry.published) &&
        entry.companyRegistration == (1956, 25) && entry.companyDirector == (1956, 2, 13)) = true := by decide

private def reservationGovernmentCompanyCitation : Nat × Nat := (1956, 617)
private def reservationDeemedEffective : Date := 20221101
private def currentGovernmentCompanyDefinition : Nat × Nat × Nat := (2013, 2, 45)

theorem karnataka_reservation_act_uses_the_former_government_company_definition :
    companies1956.at reservationDeemedEffective = false ∧
      reservationGovernmentCompanyCitation = (1956, 617) ∧
      reservationGovernmentCompanyCitation.1 ≠ currentGovernmentCompanyDefinition.1 := by decide

private def bengaluruCommitteeCitation : Option Nat := none
private def bengaluruCommitteeConstitution : Nat := 95

theorem bengaluru_committee_definition_leaves_the_section_unprinted :
    bengaluruCommitteeCitation = none ∧
      bengaluruCommitteeCitation ≠ some bengaluruCommitteeConstitution := by decide

private inductive MotorProvisionSubject where
  | workers | undertakings
  deriving DecidableEq

private def motorActDefinitionSubjects : List (Char × MotorProvisionSubject) :=
  [('f', .workers), ('g', .undertakings)]
private def motorRulesUndertakingCitations : List Char := ['f', 'g']

theorem karnataka_motor_rules_cite_both_worker_and_undertaking_definitions :
    motorRulesUndertakingCitations.map (fun key => List.lookup key motorActDefinitionSubjects) =
      [some MotorProvisionSubject.workers, some .undertakings] := by decide

private def motorActPublished : Date := 20240307
private def oshCommencement : Date := 20251121
private def motorActDefinitionCitations : List (Nat × Nat × Char) := [(1948, 2, 'l'), (1961, 2, 'g')]
private def oshRepealedLabourActs : List (Nat × Date) := [(1948, oshCommencement), (1961, oshCommencement)]

private def bengaluruFactoryCitations : List (Nat × Nat) := [(2020, 37), (1948, 63)]
private def bengaluruCommencement : Date := 20250515
private def factoriesActRepeal : Date := 20251121
private def factoriesAct : History := [(factoriesActRepeal, false), (bengaluruCommencement, true)]
private def oshCode : History := [(oshCommencement, true)]

theorem bengaluru_factory_citations_have_no_overlapping_force (day : Date) :
    bengaluruCommencement ≤ day →
      (factoriesAct.at day && oshCode.at day) = false ∧
        bengaluruFactoryCitations = [(2020, 37), (1948, 63)] := by
  intro _
  refine ⟨?_, rfl⟩
  change ((if factoriesActRepeal ≤ day then false else if bengaluruCommencement ≤ day then true else false) &&
    (if oshCommencement ≤ day then true else false)) = false
  have inForceSameDay : factoriesActRepeal = oshCommencement := by decide
  rw [inForceSameDay]
  by_cases h : oshCommencement ≤ day
  · rw [ite_eq_left h, ite_eq_left h]
    rfl
  · rw [ite_eq_right h, ite_eq_right h, Bool.and_false]

theorem karnataka_motor_definition_citations_predate_the_two_repeals :
    motorActDefinitionCitations.map Prod.fst = oshRepealedLabourActs.map Prod.fst ∧
      oshRepealedLabourActs.all (fun entry => decide (motorActPublished < entry.2 ∧ entry.2 ≤ 20261208)) = true := by decide

private def lokayuktaCitations : List (Nat × Nat) :=
  [(1973, 2), (1973, 197), (1860, 193), (1860, 79), (1860, 21)]

theorem himachal_lokayukta_act_names_both_repealed_criminal_codes :
    lokayuktaCitations.map Prod.fst = [1973, 1973, 1860, 1860, 1860] ∧
      indianPenalCode.at 20190603 = true ∧ criminalProcedureCode.at 20190603 = true ∧
      indianPenalCode.at 20261208 = false ∧ criminalProcedureCode.at 20261208 = false := by decide

private def oshCodeCitations : List (Nat × List Nat) :=
  [(1860, [21]), (1860, [175, 176]), (1973, [94]), (1860, [176])]

theorem union_workplace_code_started_after_repeal_of_its_criminal_code_targets :
    oshCodeCitations.map Prod.fst = [1860, 1860, 1973, 1860] ∧
      indianPenalCode.at oshCommencement = false ∧
      criminalProcedureCode.at oshCommencement = false := by decide

#print axioms assam_shops_used_the_older_codes_on_publication
#print axioms assam_shops_amendment_fixed_the_inspection_address
#print axioms assam_shops_amendment_assigns_two_numbers_to_the_named_code
#print axioms assam_shops_cognizance_replacement_drops_the_express_complaint
#print axioms assam_procurement_rulemaking_label_24_names_two_topics
#print axioms odisha_health_definition_names_three_acts_repealed_before_publication
#print axioms karnataka_university_acts_name_the_repealed_companies_act
#print axioms karnataka_reservation_act_uses_the_former_government_company_definition
#print axioms bengaluru_committee_definition_leaves_the_section_unprinted
#print axioms karnataka_motor_rules_cite_both_worker_and_undertaking_definitions
#print axioms bengaluru_factory_citations_have_no_overlapping_force
#print axioms karnataka_motor_definition_citations_predate_the_two_repeals
#print axioms himachal_lokayukta_act_names_both_repealed_criminal_codes
#print axioms union_workplace_code_started_after_repeal_of_its_criminal_code_targets

end Legal.IndiaStateTextAudit
