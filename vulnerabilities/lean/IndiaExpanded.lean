import LegalProofs.History

/-!
# Expanded India audit

`vulnerabilities/EXPANDED-AUDIT.md` identifies the Gazette, consolidation and judgments behind the facts below.
The models check the specified citations, dates and printed categories. Court holdings enter as sourced facts.
-/

set_option autoImplicit false

namespace Legal.IndiaExpanded

private def checkedOn : Date := 20261208

-- The list records the particular labelled entries under review in IBC §§79 and 81.
private abbrev Subunit := Nat × Nat × String

private def ibcTargets : List Subunit :=
  [(79, 2, "Explanation(ii)"), (79, 14, "c"), (79, 14, "e"), (79, 15, "e"), (81, 4, "e")]

private def relativesRef : Subunit := (79, 1, "Explanation(ii)")
private def dwellingRef : Subunit := (79, 13, "e")
private def ornamentsRef : Subunit := (79, 14, "c")
private def otherDebtsRef : Subunit := (79, 14, "f")
private def applicantDetailsRef : Subunit := (81, 3, "e")

theorem ibc239g_relative_explanation :
    ibcTargets.contains relativesRef = false ∧
    ibcTargets.contains (79, 2, "Explanation(ii)") = true := by decide

theorem ibc239h_dwelling_clause :
    ibcTargets.contains dwellingRef = false ∧ ibcTargets.contains (79, 14, "e") = true := by decide

theorem ibc239i_distinguishes_two_references :
    ibcTargets.contains ornamentsRef = true ∧ ibcTargets.contains otherDebtsRef = false ∧
    ibcTargets.contains (79, 15, "e") = true := by decide

theorem ibc239k_applicant_details_clause :
    ibcTargets.contains applicantDetailsRef = false ∧ ibcTargets.contains (81, 4, "e") = true := by decide

-- Act 12 of 2023 moved the parental-guidance proviso from §4(1)(i) to §4(2)(i) on 11 August 2023.
-- Current §5A(1)(a) retains the old citation. The history tracks the specific proviso at its former address.
private def certificationProviso : RefFlag where
  citing := [(20230811, true)]
  target := [(20230811, false), (20230810, true)]

theorem cinematograph_old_proviso_omitted : certificationProviso.certified checkedOn = true := by decide

-- The second schedule to the Cinematograph (Certification) Rules, 2024 uses these two printed codes.
private inductive VideoCategory where
  | adults | parentalGuidance
  deriving DecidableEq

private def adultFormCode : String := "V/A"
private def guidanceFormCode : String := "V/A"

theorem video_form_code_cannot_identify_both_classes (categoryOf : String → VideoCategory) :
    ¬ (categoryOf adultFormCode = .adults ∧ categoryOf guidanceFormCode = .parentalGuidance) := by
  rintro ⟨adult, guidance⟩
  have sameCode : adultFormCode = guidanceFormCode := by decide
  have sameCategory : VideoCategory.adults = VideoCategory.parentalGuidance :=
    adult.symm.trans ((congrArg categoryOf sameCode).trans guidance)
  cases sameCategory

-- AERA Act §17(a) still names the MRTP Commission. The dates distinguish repeal of the Act and dissolution of the body.
private def mrtpActRepealed : Date := 20090901
private def mrtpCommissionDissolved : Date := 20091014
private def aeraCommissionReference : RefFlag where
  citing := [(20241018, true)]
  target := [(mrtpCommissionDissolved, false), (20091013, true)]

theorem aera_reference_names_dissolved_body :
    mrtpActRepealed < mrtpCommissionDissolved ∧ aeraCommissionReference.certified checkedOn = true := by decide

-- S.O. 3568(E), S.O. 3569(E), IBC §252 and S.O. 3677(E).
private def bifrClosed : Date := 20161201
private def companies230Commenced : Date := 20161215
private def pendingBeforeBifrPossible (d : Date) : Prop := d < bifrClosed

theorem companies230_cannot_reach_pending_bifr_case (d : Date) (inForce : companies230Commenced ≤ d) :
    ¬ pendingBeforeBifrPossible d := by
  have ordered : bifrClosed ≤ companies230Commenced := by decide
  exact Nat.not_lt_of_ge (Nat.le_trans ordered inForce)

-- In S.O. 663(E), the English recital points to §3(1) and the Hindi recital points to §3A(1).
private def englishHighwaysLocator : String × Nat := ("3", 1)
private def hindiHighwaysLocator : String × Nat := ("3A", 1)
-- Within §3 and §3A, only §3A has numbered subsections.
private def highwaySubsections : List (String × Nat) := [("3A", 1), ("3A", 2), ("3A", 3)]

theorem highways_corrigendum_language_locators :
    englishHighwaysLocator ≠ hindiHighwaysLocator ∧
    highwaySubsections.contains englishHighwaysLocator = false ∧
    highwaySubsections.contains hindiHighwaysLocator = true := by decide

-- Companies Act §245(1), (2) and (3), and clause 72 of the Corporate Laws (Amendment) Bill as introduced.
private inductive ClassActionSubject where
  | auditorLiability | applicantThreshold
  deriving DecidableEq

private def classActionThresholdRef : Nat := 2
private def proposedThresholdRef : Nat := 3
private def classActionSubjects : List (Nat × ClassActionSubject) :=
  [(2, .auditorLiability), (3, .applicantThreshold)]

theorem class_action_threshold_reference_matches_only_proposal :
    classActionSubjects.contains (classActionThresholdRef, .applicantThreshold) = false ∧
    classActionSubjects.contains (classActionThresholdRef, .auditorLiability) = true ∧
    classActionSubjects.contains (proposedThresholdRef, .applicantThreshold) = true := by decide

-- *Tirumala Constructions* treats 1 July 2017 as the cutoff for the transitional power at issue here.
private def vat84a : Enactment := ⟨20060401, 20180406⟩
private def gstCutoff : Date := 20170701
private def gujaratOriginalRevisionDeadline : Date := 20160330
private def gujaratRevisionNotice : Date := 20180901

theorem gujarat_vat_84a_dates_straddle_gst_cutoff :
    vat84a.statedFrom < gujaratOriginalRevisionDeadline ∧ gujaratOriginalRevisionDeadline < gstCutoff ∧
    gstCutoff < vat84a.publishedOn ∧ vat84a.publishedOn < gujaratRevisionNotice := by decide

-- Social Security Code §60(4) and *Hamsaanandini Nanduri*, 2026 INSC 246, paragraphs 166–168.
private def printedAdoptionBenefit (ageMonths : Nat) (otherwiseEligible : Bool) : Option Nat :=
  if otherwiseEligible && decide (ageMonths < 3) then some 12 else none

private def benefitAfterReadDown (otherwiseEligible : Bool) : Option Nat :=
  if otherwiseEligible then some 12 else none

theorem adoption_age_gate_excludes_three_months_and_above (ageMonths : Nat) (older : 3 ≤ ageMonths) :
    printedAdoptionBenefit ageMonths true = none ∧ benefitAfterReadDown true = some 12 := by
  simp [printedAdoptionBenefit, benefitAfterReadDown, Nat.not_lt_of_ge older]

-- CPC §89(2)(c)–(d) as printed and as construed in *Afcons Infrastructure*, paragraph 16.
private inductive Settlement where
  | courtCompromise | externalReferral
  deriving DecidableEq

private def printedMediation : Settlement := .courtCompromise
private def printedJudicialSettlement : Settlement := .externalReferral
private def afconsMediation : Settlement := .externalReferral
private def afconsJudicialSettlement : Settlement := .courtCompromise

theorem afcons_interchanges_two_procedures :
    printedMediation = afconsJudicialSettlement ∧ printedJudicialSettlement = afconsMediation ∧
    printedMediation ≠ afconsMediation := by decide

-- In 2014 the definition moved from (viiia) to (viiib). Act 48 of 2021 replaced the printed pointer and deemed the
-- replacement effective from 1 May 2014. The two dates distinguish the printed mismatch and the text of the repair.
private def ndpsDefinitionMoved : Date := 20140501
private def ndpsCorrectionAct : Enactment := ⟨20140501, 20211229⟩
private def ndpsDefinitionAddressAfterMove : String := "viiib"
private def ndpsPointerBeforeCorrection : String := "viiia"
private def ndpsCorrectedPointer : String := "viiib"

theorem ndps_renumbering_and_repair :
    ndpsPointerBeforeCorrection ≠ ndpsDefinitionAddressAfterMove ∧
    ndpsCorrectedPointer = ndpsDefinitionAddressAfterMove ∧
    ndpsCorrectionAct.statedFrom = ndpsDefinitionMoved ∧
    ndpsDefinitionMoved < ndpsCorrectionAct.publishedOn := by decide

-- The 8 December 2025 order records what S.O. 5320(E) omitted. S.O. 465(E) then names the Acts, and Act 1 of 2026
-- ties repeal to the commencement notification with retrospective effect from the Code's commencement date.
private def industrialCodeCommenced : Date := 20251121
private def firstIndustrialNoticeNamesRepealedActs : Bool := false
private def laterIndustrialNoticeNamesRepealedActs : Bool := true
private def laterIndustrialNoticeDate : Date := 20260202
private def industrialRepealAmendment : Enactment := ⟨20251121, 20260216⟩

theorem industrial_relations_repeal_clarification_is_retrospective :
    firstIndustrialNoticeNamesRepealedActs = false ∧ laterIndustrialNoticeNamesRepealedActs = true ∧
    industrialRepealAmendment.statedFrom = industrialCodeCommenced ∧
    industrialCodeCommenced < laterIndustrialNoticeDate ∧
    laterIndustrialNoticeDate < industrialRepealAmendment.publishedOn := by decide

-- Section 352(4), table row 6(b), and the Gazette corrigendum of 30 January 2026.
private def printedTaxRegistrationLocator : String := "12(1)(ac)"
private def correctedTaxRegistrationLocator : String := "12A(1)(ac)"
private def taxCorrigendumPublished : Date := 20260130
private def newIncomeTaxActCommenced : Date := 20260401

theorem income_tax_table_reference_fixed_before_commencement :
    printedTaxRegistrationLocator ≠ correctedTaxRegistrationLocator ∧
    taxCorrigendumPublished < newIncomeTaxActCommenced := by decide

-- Act 47 of 2009 and the Court's account of the older and amended definitions in *Independent Schools' Federation*.
private def educationGratuityNotification : Date := 19970403
private def gratuityValidation : Enactment := ⟨19970403, 20091231⟩
private def teacherCoveredByOldDefinition : Bool := false
private def teacherCoveredByAmendedDefinition : Bool := true

theorem gratuity_teacher_definition_cure :
    teacherCoveredByOldDefinition = false ∧ teacherCoveredByAmendedDefinition = true ∧
    gratuityValidation.statedFrom = educationGratuityNotification ∧
    educationGratuityNotification < gratuityValidation.publishedOn := by decide

#print axioms ibc239g_relative_explanation
#print axioms ibc239h_dwelling_clause
#print axioms ibc239i_distinguishes_two_references
#print axioms ibc239k_applicant_details_clause
#print axioms cinematograph_old_proviso_omitted
#print axioms video_form_code_cannot_identify_both_classes
#print axioms aera_reference_names_dissolved_body
#print axioms companies230_cannot_reach_pending_bifr_case
#print axioms highways_corrigendum_language_locators
#print axioms class_action_threshold_reference_matches_only_proposal
#print axioms gujarat_vat_84a_dates_straddle_gst_cutoff
#print axioms adoption_age_gate_excludes_three_months_and_above
#print axioms afcons_interchanges_two_procedures
#print axioms ndps_renumbering_and_repair
#print axioms industrial_relations_repeal_clarification_is_retrospective
#print axioms income_tax_table_reference_fixed_before_commencement
#print axioms gratuity_teacher_definition_cure

end Legal.IndiaExpanded
