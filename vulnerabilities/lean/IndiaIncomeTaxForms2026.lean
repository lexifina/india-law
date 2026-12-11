import LegalProofs.History

/-!
# 2026 Income-tax forms and transition

The models use the provision subjects, row labels, triggering events and
published dates documented in INCOME-TAX-FORMS-2026-AUDIT.md.
-/

set_option autoImplicit false

namespace Legal.IndiaIncomeTaxForms2026

private inductive SectionSubject where
  | interimTaxCharge
  | blockAssessment
  deriving DecidableEq

private abbrev ActAddress := Nat × String
private def appealForm115BlockCitation : ActAddress := (1961, "294")
private def crossObjectionForm116BlockCitation : ActAddress := (1961, "294")
private def sectionSubjects : List (ActAddress × SectionSubject) :=
  [((1961, "294"), .interimTaxCharge), ((1961, "158BC"), .blockAssessment),
    ((2025, "294"), .blockAssessment)]

theorem tribunal_forms_name_the_wrong_block_assessment_provision :
    sectionSubjects.lookup appealForm115BlockCitation = some .interimTaxCharge ∧
      sectionSubjects.lookup crossObjectionForm116BlockCitation = some .interimTaxCharge ∧
      sectionSubjects.lookup (1961, "158BC") = some .blockAssessment ∧
      sectionSubjects.lookup (2025, "294") = some .blockAssessment := by
  decide

private def form116PartCSubitems : List (Nat × List Nat) := [(14, []), (15, [1, 2, 3, 4, 5, 6])]
private def form116ServiceDateBranchesPointTo : Nat × Nat := (14, 3)
private def form116OrderTypeAddress : Nat × Nat := (15, 3)

private def form116HasSubitem (address : Nat × Nat) : Bool :=
  (form116PartCSubitems.lookup address.1).any (fun subitems => subitems.contains address.2)

theorem cross_objection_service_dates_depend_on_a_missing_field :
    form116HasSubitem form116ServiceDateBranchesPointTo = false ∧
      form116HasSubitem form116OrderTypeAddress = true := by
  decide

private def monthDay (month day : Nat) : Nat := month * 100 + day
private def rectificationMonths : Nat := 6
private def orderMonth : Nat := 4
private def receiptMonth : Nat := 5
private def receiptDay : Nat := 10
private def filingDate : Nat := monthDay 11 5

-- The fixed months in this example are in the same year. The statute's
-- unadjusted window is measured through the end of October.
private def unadjustedRectificationWindowEnd : Nat :=
  monthDay (orderMonth + rectificationMonths) 31

private def formRectificationFilingEnd : Nat :=
  monthDay (receiptMonth + rectificationMonths) receiptDay

theorem form_and_act_print_different_rectification_clocks :
    unadjustedRectificationWindowEnd < filingDate ∧
      filingDate ≤ formRectificationFilingEnd := by
  decide

-- Days since 1 April 2026. The July Gazette expressly backdates its
-- legal commencement. Physical publication is a separate event.
private def blockReturnRuleStart : Nat := 0
private def blockReturnFormDeemedStart : Nat := 0
private def blockReturnFormPublication : Nat := 30 + 31 + 30 + 24
private def blockReturnNotice : Nat := 14
private def maximumOriginalResponseDays : Nat := 60
private def maximumAdditionalResponseDays : Nat := 30

theorem block_return_deadline_can_precede_publication_of_the_form :
    blockReturnFormDeemedStart = blockReturnRuleStart ∧
      blockReturnRuleStart ≤ blockReturnNotice ∧
      blockReturnNotice + maximumOriginalResponseDays < blockReturnFormPublication ∧
      blockReturnNotice + maximumOriginalResponseDays + maximumAdditionalResponseDays
        < blockReturnFormPublication := by
  decide

end Legal.IndiaIncomeTaxForms2026

#print axioms Legal.IndiaIncomeTaxForms2026.tribunal_forms_name_the_wrong_block_assessment_provision
#print axioms Legal.IndiaIncomeTaxForms2026.cross_objection_service_dates_depend_on_a_missing_field
#print axioms Legal.IndiaIncomeTaxForms2026.form_and_act_print_different_rectification_clocks
#print axioms Legal.IndiaIncomeTaxForms2026.block_return_deadline_can_precede_publication_of_the_form
