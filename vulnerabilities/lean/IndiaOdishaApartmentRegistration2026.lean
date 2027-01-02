import LegalProofs.History

/-!
# Odisha apartment registration

The Gazette facts, scope of the State rules and competing readings are
documented in `ODISHA-APARTMENT-REGISTRATION-2026-AUDIT.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaOdishaApartmentRegistration2026

private def actPresentationDays : Nat := 15
private def rulesAuthorityReturnDays : Nat := 30
private def sopClause85Days : Nat := 30

theorem odisha_sop_presentation_reading_uses_the_authority_return_period :
    sopClause85Days = rulesAuthorityReturnDays ∧
      actPresentationDays < 20 ∧ 20 ≤ sopClause85Days := by
  decide

private def sopApartmentRulesYear : Nat := 2023
private def apartmentDraftRulesYear : Nat := 2023
private def apartmentFinalRulesYear : Nat := 2024

theorem odisha_sop_cites_the_apartment_rules_draft_year :
    sopApartmentRulesYear = apartmentDraftRulesYear ∧
      sopApartmentRulesYear ≠ apartmentFinalRulesYear := by
  decide

private def sopStampOrdinanceYear : Nat := 2025
private def stampOrdinanceYear : Nat := 2026
private def stampOrdinanceAssociationDuty : Nat := 50000
private def sopAssociationDuty : Nat := 50000

theorem odisha_sop_matches_the_duty_but_cites_the_wrong_stamp_ordinance_year :
    sopAssociationDuty = stampOrdinanceAssociationDuty ∧
      sopStampOrdinanceYear ≠ stampOrdinanceYear := by
  decide

private inductive RegistrationEnactment where
  | principal
  | odishaAmendment
  deriving DecidableEq

private def sopSection22AEnactment : RegistrationEnactment := .odishaAmendment

-- The listed entries give the locations of the amending instruction and its
-- resulting section. This is not a full register of the principal Act.
private def registrationSectionAddresses : List (RegistrationEnactment × List String) :=
  [(.principal, ["22-A"]), (.odishaAmendment, ["1", "2"])]

private def hasRegistrationSection (enactment : RegistrationEnactment) (sectionNumber : String) :
    Bool :=
  (registrationSectionAddresses.lookup enactment).any (·.contains sectionNumber)

theorem odisha_sop_places_section_22a_in_the_amending_act :
    hasRegistrationSection sopSection22AEnactment "22-A" = false ∧
      hasRegistrationSection .principal "22-A" = true := by
  decide

private def formEPrintedRule : Nat × Nat := (6, 3)
private def declarationRegisterRule : Nat × Nat := (5, 2)
private def declarationRules : List (Nat × Nat) := [(5, 1), (5, 2), (6, 1), (6, 2)]

theorem odisha_form_e_cites_a_missing_subrule :
    declarationRules.contains formEPrintedRule = false ∧
      declarationRules.contains declarationRegisterRule = true := by
  decide

-- The values are year-month numbers. December is the last month in which
-- the Act's six-month clock from June 2023 could expire.
private def associationLastMonthUnderSection15 : Nat := 202312
private def finalFormAFirstPublishedMonth : Nat := 202402

theorem odisha_fixed_association_clock_precedes_the_final_form_and_new_projects :
    associationLastMonthUnderSection15 < finalFormAFirstPublishedMonth ∧
      associationLastMonthUnderSection15 < 202606 := by
  decide

private def permittedDeclarationRoutes : List Nat := [1, 2]
private def expressEntryRoutesUnderAct : List Nat := [1]
private def entryRoutesUnderRuleFive : List Nat := [1, 2]

theorem odisha_declaration_entry_cross_reference_omits_the_association_route :
    permittedDeclarationRoutes.contains 2 = true ∧
      expressEntryRoutesUnderAct.contains 2 = false ∧
      entryRoutesUnderRuleFive.contains 2 = true := by
  decide

private def odishaDeclarationEncumbranceConditions
    (apartmentHasCharge chargeDisclosed : Bool) : Bool :=
  (!apartmentHasCharge || chargeDisclosed) && !apartmentHasCharge

theorem odisha_existing_apartment_charge_blocks_the_literal_declaration :
    odishaDeclarationEncumbranceConditions true true = false ∧
      odishaDeclarationEncumbranceConditions true false = false ∧
      odishaDeclarationEncumbranceConditions false false = true := by
  decide

private inductive CommonAreaInterest where
  | undividedShare
  | demarcatedPortion
  deriving DecidableEq

private def apartmentActCommonInterest : CommonAreaInterest := .undividedShare
private def stampClarificationCommonInterest : CommonAreaInterest := .undividedShare

theorem odisha_stamp_clarification_matches_the_apartment_acts_undivided_interest :
    stampClarificationCommonInterest = apartmentActCommonInterest ∧
      CommonAreaInterest.demarcatedPortion ≠ apartmentActCommonInterest := by
  decide

private def reraDefaultSizeExemption (areaSqMetres units : Nat) : Bool :=
  decide (areaSqMetres ≤ 500 ∨ units ≤ 8)

private def sopReraLargerProjectCategory (units : Nat) : Bool :=
  decide (8 ≤ units)

theorem odisha_sop_unit_boundary_overlaps_the_default_rera_exemption :
    reraDefaultSizeExemption 400 8 = true ∧
      sopReraLargerProjectCategory 8 = true ∧
      sopReraLargerProjectCategory 7 = false := by
  decide

#print axioms odisha_sop_presentation_reading_uses_the_authority_return_period
#print axioms odisha_sop_cites_the_apartment_rules_draft_year
#print axioms odisha_sop_matches_the_duty_but_cites_the_wrong_stamp_ordinance_year
#print axioms odisha_sop_places_section_22a_in_the_amending_act
#print axioms odisha_form_e_cites_a_missing_subrule
#print axioms odisha_fixed_association_clock_precedes_the_final_form_and_new_projects
#print axioms odisha_declaration_entry_cross_reference_omits_the_association_route
#print axioms odisha_existing_apartment_charge_blocks_the_literal_declaration
#print axioms odisha_stamp_clarification_matches_the_apartment_acts_undivided_interest
#print axioms odisha_sop_unit_boundary_overlaps_the_default_rera_exemption

end Legal.IndiaOdishaApartmentRegistration2026
