import LegalProofs.History

/-!
# Indian statutes from PDF publishers

The recorded words, addresses and dates are transcriptions from `PDF-AUDIT.md`. The theorems compare those inputs.
Questions about commencement, savings and the interpretation of a reference are independent of these comparisons.
-/

set_option autoImplicit false

namespace Legal.IndiaPdfAudit

private def acquisition1894 : History := [(20140101, false), (20131231, true)]
private def floodGazetteDate : Date := 20251129

-- In each triple: Act year, first section cited and last section cited.
private def floodValuationCitation : Nat × Nat × Nat := (1894, 23, 23)
private def floodPaymentCitation : Nat × Nat × Nat := (1894, 31, 35)

theorem flood_compensation_citations_name_the_repealed_act :
    floodValuationCitation.1 = 1894 ∧ floodPaymentCitation.1 = 1894 ∧
      acquisition1894.at floodGazetteDate = false := by decide

private def floodPublishedLimit : List String := ["not", "exceeding", "between"]
private def floodModelLimit : List String := ["not", "exceeding", "the", "difference", "between"]
private def floodPublishedAwardLocator : Option (Nat × Nat) := none
private def floodModelAwardLocator : Option (Nat × Nat) := some (18, 2)

theorem flood_compensation_clauses_omit_model_text :
    floodPublishedLimit.contains "difference" = false ∧
      floodModelLimit.contains "difference" = true ∧
      floodPublishedAwardLocator ≠ floodModelAwardLocator := by decide

private def anatomyReferral : Nat × Nat := (1898, 174)
private def anatomyPublicServant : Nat × Nat := (1860, 21)
private def criminalCodeIn1974Amendment : Nat := 1973
private def anatomyPublishedDate : Date := 20240615
private def ipcRepealDate : Date := 20240701

theorem anatomy_act_prints_two_older_code_citations :
    anatomyReferral.1 ≠ criminalCodeIn1974Amendment ∧ anatomyPublicServant = (1860, 21) ∧
      anatomyPublishedDate < ipcRepealDate := by decide

private def disclosureMunicipalAct : Nat × List Nat := (2001, [8, 20])
private def successorMunicipalAct : Nat × List Nat := (2023, [8, 20])

theorem disclosure_definition_keeps_the_former_act_name :
    disclosureMunicipalAct.1 ≠ successorMunicipalAct.1 ∧
      disclosureMunicipalAct.2 = successorMunicipalAct.2 := by decide

private def municipalRepealDate : Date := 20230329
private def municipalUndertakingOrder : Date := 20230417
private def replacementMunicipalActPublished : Date := 20231109

theorem municipal_repeal_order_precedes_replacement_publication :
    municipalRepealDate < municipalUndertakingOrder ∧
      municipalUndertakingOrder < replacementMunicipalActPublished := by decide

private inductive GeneralClausesSubject where
  | repeal | reEnactment | expiration
  deriving DecidableEq

private def municipalSavingsCitations : List Nat := [22, 26]
private def generalClausesSubjects : List (Nat × GeneralClausesSubject) :=
  [(22, .repeal), (24, .reEnactment), (26, .expiration)]

theorem municipal_repeal_saving_also_cites_the_expiration_rule :
    municipalSavingsCitations.contains 22 = true ∧
      municipalSavingsCitations.contains 26 = true ∧
      generalClausesSubjects.lookup 22 = some .repeal ∧
      generalClausesSubjects.lookup 26 = some .expiration := by decide

private def metrologyToleranceCitation : Nat × Nat := (1956, 89)
private def metrology1956Successor : Nat × Nat := (1976, 60)
private def metrology1976Successor : Nat × Nat := (2010, 1)

theorem weights_and_measures_tolerance_rule_names_superseded_act :
    metrologyToleranceCitation ≠ metrology1956Successor ∧
      metrologyToleranceCitation ≠ metrology1976Successor := by decide

private def marketingSearchCitation : Nat × List Nat := (115, [4, 5, 6, 7, 8])
private def criminalProcedure115Subsections : List Nat := []
private def criminalProcedure100Subsections : List Nat := [1, 2, 3, 4, 5, 6, 7, 8]

theorem marketing_search_rule_cites_subsections_absent_from_section_115 :
    marketingSearchCitation.1 = 115 ∧
      marketingSearchCitation.2.all (fun n => !(criminalProcedure115Subsections.contains n)) = true ∧
      marketingSearchCitation.2.all (fun n => criminalProcedure100Subsections.contains n) = true := by decide

private inductive CouncilStaffSubject where
  | generalStaffTerms | actingRegistrar
  deriving DecidableEq

private def medicalCommitteeHasAllowanceUnder12 : Bool := true
private def medicalCommitteeCoveredBy31e : Bool := false
private def medicalConditionsRuleSubject : CouncilStaffSubject := .generalStaffTerms
private def medicalSection14_3Subject : CouncilStaffSubject := .actingRegistrar

theorem medical_council_rulemaking_items_have_mismatched_scope :
    medicalCommitteeHasAllowanceUnder12 ≠ medicalCommitteeCoveredBy31e ∧
      medicalConditionsRuleSubject ≠ medicalSection14_3Subject := by decide

private def medicalRegistrarQualificationAct : Nat × Nat := (1956, 102)
private def medicalRegistrationRuleQualificationAct : Nat × Nat := (1956, 102)
private def medicalCouncil1956 : History := [(20200925, false), (20200924, true)]

theorem medical_qualification_citations_name_the_repealed_act :
    medicalRegistrarQualificationAct = medicalRegistrationRuleQualificationAct ∧
      medicalRegistrarQualificationAct = (1956, 102) ∧ medicalCouncil1956.at 20261208 = false := by decide

#print axioms flood_compensation_citations_name_the_repealed_act
#print axioms flood_compensation_clauses_omit_model_text
#print axioms anatomy_act_prints_two_older_code_citations
#print axioms disclosure_definition_keeps_the_former_act_name
#print axioms municipal_repeal_order_precedes_replacement_publication
#print axioms municipal_repeal_saving_also_cites_the_expiration_rule
#print axioms weights_and_measures_tolerance_rule_names_superseded_act
#print axioms marketing_search_rule_cites_subsections_absent_from_section_115
#print axioms medical_council_rulemaking_items_have_mismatched_scope
#print axioms medical_qualification_citations_name_the_repealed_act

end Legal.IndiaPdfAudit
