import LegalProofs.History

/-!
# Indian oilfields and petroleum lease transition

The report identifies the published inputs, assumptions and legal questions
left open by these models. Calendar dates used only for ordering are YYYYMMDD.
-/

set_option autoImplicit false

namespace Legal.IndiaOilfieldsTransition

private def appointedAmendmentDate : Nat := 20250415
private def appointmentNoticePublication : Nat := 20250416

theorem oilfields_amendment_date_precedes_the_appointment_publication :
    appointedAmendmentDate < appointmentNoticePublication := by
  decide

private inductive RoyaltyBasis where
  | exRoyalty
  | cumRoyalty
  deriving DecidableEq

private def mayRoyaltyRateBasisPoints : Nat := 1250
private def juneRoyaltyRateBasisPoints : Nat := 2000
private def mayRoyaltyBasis : RoyaltyBasis := .exRoyalty
private def juneRoyaltyBasis : RoyaltyBasis := .cumRoyalty
private def juneRoyaltyEffectiveDate : Nat := 20260511
private def juneRoyaltyPublication : Nat := 20260604

theorem june_royalty_revision_reaches_earlier_production_at_a_higher_rate :
    ∃ productionDate : Nat,
      juneRoyaltyEffectiveDate ≤ productionDate ∧
        productionDate < juneRoyaltyPublication ∧
        mayRoyaltyRateBasisPoints < juneRoyaltyRateBasisPoints ∧
        mayRoyaltyBasis ≠ juneRoyaltyBasis := by
  exact ⟨20260520, by decide⟩

private inductive ChangeSource where
  | parliament
  | stateLegislature
  | delegatedNotification
  deriving DecidableEq

private inductive Government where
  | central
  | state
  deriving DecidableEq

private def rule15RecognisesRoyaltyRateChange : Bool := true
private def rule15InitialSetOffRecipient : ChangeSource → Option Government
  | .parliament => some .central
  | .stateLegislature => some .state
  | .delegatedNotification => none

theorem rule15_has_no_express_setoff_destination_for_a_delegated_royalty_change :
    rule15RecognisesRoyaltyRateChange = true ∧
      rule15InitialSetOffRecipient .parliament = some .central ∧
      rule15InitialSetOffRecipient .stateLegislature = some .state ∧
      rule15InitialSetOffRecipient .delegatedNotification = none := by
  decide

private def rule15IncludesFirstRoyalty (reducesEconomicBenefit : Bool) : Bool :=
  reducesEconomicBenefit
private def leaseFormIncludesFirstRoyalty (reducesEconomicBenefit traditionalMineral : Bool) : Bool :=
  reducesEconomicBenefit && traditionalMineral

theorem prescribed_lease_excludes_a_first_royalty_that_fits_rule15_text :
    rule15IncludesFirstRoyalty true = true ∧
      leaseFormIncludesFirstRoyalty true false = false := by
  decide

private inductive Product where
  | crudeOil
  | condensate
  | naturalGas
  | oilShale
  deriving DecidableEq

private def section3MineralOilExamples : List Product :=
  [.crudeOil, .condensate, .naturalGas, .oilShale]
private def royaltyScheduleProductCategories : List Product := [.crudeOil, .condensate, .naturalGas]
private def monthlyReturnProductCategories : List Product := [.crudeOil, .condensate, .naturalGas]

theorem oil_shale_has_no_express_royalty_or_monthly_return_category :
    section3MineralOilExamples.contains .oilShale = true ∧
      royaltyScheduleProductCategories.contains .oilShale = false ∧
      monthlyReturnProductCategories.contains .oilShale = false := by
  decide

private def minimumExtensionMonths : Nat := 3
private def advanceFilingMonths : Nat := 6

theorem permitted_short_extension_can_have_no_in_term_renewal_window :
    ∃ termMonths : Nat, minimumExtensionMonths ≤ termMonths ∧
      (∀ filingMonth : Nat,
        termMonths < 2 * filingMonth → termMonths < filingMonth + advanceFilingMonths) := by
  refine ⟨3, by decide, ?_⟩
  intro filingMonth _afterMidpoint
  exact Nat.lt_of_lt_of_le (by decide : 3 < advanceFilingMonths) (Nat.le_add_left _ _)

private def savedTenureStillRunning (elapsed tenure : Nat) : Bool := elapsed < tenure
private def rule56Relinquishes
    (nominated qualifyingDiscovery approvedDevelopment producing : Bool) (elapsed : Nat) : Bool :=
  nominated && decide (2 ≤ elapsed) && !(qualifyingDiscovery || approvedDevelopment || producing)

theorem nomination_area_can_meet_relinquishment_before_saved_tenure_ends :
    savedTenureStillRunning 2 3 = true ∧
      rule56Relinquishes true false false false 2 = true := by
  decide

private inductive AdjudicationMatter where
  | designationEligibility
  | continuity
  | inquiry
  | payment
  | recovery
  deriving DecidableEq

private def section9AMatters : List AdjudicationMatter := [.designationEligibility, .inquiry]
private def adjudicationChapterMatters : List AdjudicationMatter :=
  [.continuity, .inquiry, .payment, .recovery]

theorem adjudication_chapter_lacks_the_eligibility_rules_named_in_section9a :
    section9AMatters.contains .designationEligibility = true ∧
      adjudicationChapterMatters.contains .designationEligibility = false ∧
      adjudicationChapterMatters.contains .inquiry = true := by
  decide

private inductive Respondent where
  | lessee
  | otherPerson
  deriving DecidableEq

private def complaintRespondents : List Respondent := [.lessee, .otherPerson]
private def statutoryHearingRespondents : List Respondent := [.lessee, .otherPerson]
private def rule48TimedHearingRespondents : List Respondent := [.lessee]
private def rule48SufficientCauseSubject : Respondent := .lessee

theorem rule48_uses_the_lessee_for_procedural_steps_that_can_involve_other_people :
    complaintRespondents.contains .otherPerson = true ∧
      statutoryHearingRespondents.contains .otherPerson = true ∧
      rule48TimedHearingRespondents.contains .otherPerson = false ∧
      rule48SufficientCauseSubject ≠ .otherPerson := by
  decide

private inductive AppellateProvision where
  | section9A
  | section9B
  deriving DecidableEq

private inductive AppellateLabel where
  | tribunal
  | authority
  deriving DecidableEq

private def adjudicatorOrderSource : AppellateProvision := .section9A
private def appealClauseThisSection : AppellateProvision := .section9B
private def statutoryAppellateBody : AppellateLabel := .tribunal
private def rule48AppellateBody : AppellateLabel := .authority

theorem oilfields_appeal_text_misidentifies_the_order_source_and_body_label :
    appealClauseThisSection ≠ adjudicatorOrderSource ∧
      rule48AppellateBody ≠ statutoryAppellateBody := by
  decide

private def leaseMediationEnforcementSection : Nat := 27
private def initialMediationCommencement : List Nat :=
  [1, 3, 26, 31, 32, 33, 34, 35, 36, 37, 38, 45, 46, 47, 50, 51, 52, 53, 54, 56, 57]
private def mediationCouncilEstablishmentSection : Nat := 31

theorem lease_enforcement_cites_a_section_outside_the_commencement_list :
    initialMediationCommencement.contains leaseMediationEnforcementSection = false ∧
      initialMediationCommencement.contains mediationCouncilEstablishmentSection = true ∧
      leaseMediationEnforcementSection ≠ mediationCouncilEstablishmentSection := by
  decide

private def retainedPublicServantAddress : Nat × Nat := (1860, 21)
private def successorPublicServantAddress : Nat × Nat × Nat := (2023, 2, 28)
private def penalCodeRepealDate : Nat := 20240701

theorem oilfield_inspection_provision_retains_the_repealed_penal_code_address :
    penalCodeRepealDate < appointedAmendmentDate ∧
      retainedPublicServantAddress.1 ≠ successorPublicServantAddress.1 ∧
      retainedPublicServantAddress.2 ≠ successorPublicServantAddress.2.1 := by
  decide

end Legal.IndiaOilfieldsTransition
