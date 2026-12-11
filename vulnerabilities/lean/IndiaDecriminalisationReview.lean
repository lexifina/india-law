/-!
# State decriminalisation amendments

The enacted English text, prior versions, and limits of each model are
documented in `DECRIMINALISATION-REVIEW.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaDecriminalisationReview

private inductive MarketPaymentTerm where
  | prisonMonths (months : Nat)
  | fineMultipleOfPrice (multiple : Nat)
  | bothMultipleOfPrice (multiple : Nat)
  | dailyContinuingFine (rupees : Nat)
  | furtherFineByOffence (first second third : Nat)

private def oldMarketPaymentTerms : List MarketPaymentTerm :=
  [.prisonMonths 6, .fineMultipleOfPrice 2, .dailyContinuingFine 1000]

private def enactedMarketPaymentTerms : List MarketPaymentTerm :=
  [.prisonMonths 3, .bothMultipleOfPrice 2, .furtherFineByOffence 10000 20000 30000]

private def statedFineMultiples (terms : List MarketPaymentTerm) : List Nat :=
  terms.filterMap fun
    | .fineMultipleOfPrice multiple => some multiple
    | _ => none

private def statedDailyFines (terms : List MarketPaymentTerm) : List Nat :=
  terms.filterMap fun
    | .dailyContinuingFine rupees => some rupees
    | _ => none

theorem karnataka_market_payment_clause_loses_named_fine_and_daily_amount :
    statedFineMultiples oldMarketPaymentTerms = [2] ∧
      enactedMarketPaymentTerms.filterMap (fun
        | .bothMultipleOfPrice multiple => some multiple
        | _ => none) = [2] ∧
      statedFineMultiples enactedMarketPaymentTerms = [] ∧
      statedDailyFines oldMarketPaymentTerms = [1000] ∧
      statedDailyFines enactedMarketPaymentTerms = [] := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

private inductive RegistrationOutcome where
  | fineOnConviction (capInRupees : Nat)
  | initialPenalty
  | warning
  deriving DecidableEq

private def tourismRegistrationFirstClause : List RegistrationOutcome :=
  [.fineOnConviction 10000]

private def tourismRegistrationEscalationTriggers : List RegistrationOutcome :=
  [.initialPenalty, .warning]

theorem karnataka_tourism_escalation_cites_a_clause_with_no_warning :
    tourismRegistrationFirstClause.contains (.fineOnConviction 10000) = true ∧
      tourismRegistrationEscalationTriggers.contains .warning = true ∧
      tourismRegistrationFirstClause.contains .warning = false := by
  decide

private inductive TouristSiteSanction where
  | custody (months : Option (Nat × Nat))
  | fine | prescribedPenalty | warning | higherMonetaryPenalty | licenceSuspension

private def formerTouristSiteSanctions : List (Nat × TouristSiteSanction) :=
  [(8, .custody (some (3, 36))), (8, .fine)]

private def enactedTouristSiteSanctions : List (Nat × TouristSiteSanction) :=
  [(8, .prescribedPenalty), (9, .warning), (9, .prescribedPenalty),
   (10, .higherMonetaryPenalty), (11, .licenceSuspension), (12, .custody none)]

private def touristSiteCustodyLimits
    (sanctions : List (Nat × TouristSiteSanction)) : List (Nat × (Nat × Nat)) :=
  sanctions.filterMap fun
    | (subsection, .custody (some months)) => some (subsection, months)
    | _ => none

theorem karnataka_tourist_site_custody_has_no_stated_term :
    touristSiteCustodyLimits formerTouristSiteSanctions = [(8, (3, 36))] ∧
      enactedTouristSiteSanctions.getLast? = some (12, .custody none) ∧
      touristSiteCustodyLimits enactedTouristSiteSanctions = [] := by
  exact ⟨rfl, rfl, rfl⟩

private inductive ScheduleColumn where
  | section | subsection | subject | amount
  deriving DecidableEq

private def municipalOrdinaryPenaltyColumn : Nat := 3
private def scheduleElevenColumns : List (Nat × ScheduleColumn) :=
  [(1, .section), (2, .subsection), (3, .subject), (4, .amount)]

theorem karnataka_ordinary_penalty_amount_reference_now_points_to_subject :
    scheduleElevenColumns.lookup municipalOrdinaryPenaltyColumn = some .subject ∧
      scheduleElevenColumns.lookup 4 = some .amount ∧ municipalOrdinaryPenaltyColumn ≠ 4 := by
  decide

private def municipalDrainPlumberImport : Nat := 218
private def municipalNameDisclosureDuty : Nat × Nat := (218, 2)
private def scheduleElevenDrainPlumberRow : (Nat × Nat) × Nat :=
  ((240, 2), 223)

theorem karnataka_municipal_plumber_row_cites_the_sewer_contents_section :
    scheduleElevenDrainPlumberRow.1 = (240, 2) ∧
      scheduleElevenDrainPlumberRow.2 = 223 ∧
      municipalDrainPlumberImport = municipalNameDisclosureDuty.1 ∧
      scheduleElevenDrainPlumberRow.2 ≠ municipalDrainPlumberImport := by
  decide

private inductive MunicipalSubject where
  | waterSupplyWorks | sewerContentsFlow
  deriving DecidableEq

private def scheduleElevenWaterAndSewerRows : List (Nat × MunicipalSubject) :=
  [(219, .waterSupplyWorks), (223, .sewerContentsFlow)]

private def scheduleTwelveSewerFlowRow : Nat × MunicipalSubject × Nat :=
  (219, .sewerContentsFlow, 500)

theorem karnataka_continuing_sewer_penalty_points_to_water_supply :
    scheduleElevenWaterAndSewerRows.lookup scheduleTwelveSewerFlowRow.1 =
      some .waterSupplyWorks ∧
      scheduleElevenWaterAndSewerRows.lookup 223 = some scheduleTwelveSewerFlowRow.2.1 ∧
      scheduleTwelveSewerFlowRow.1 ≠ 223 ∧ scheduleTwelveSewerFlowRow.2.2 = 500 := by
  decide

private inductive InquiryRecovery where
  | magistrateAsOwnFine
  deriving DecidableEq

private def formerMpInquiryPenalty : Nat × List InquiryRecovery :=
  (50000, [.magistrateAsOwnFine])

private def enactedMpInquiryPenalty : Nat × List InquiryRecovery :=
  (50000, [])

theorem mp_cooperative_inquiry_keeps_cap_and_drops_special_recovery :
    formerMpInquiryPenalty.1 = enactedMpInquiryPenalty.1 ∧
      enactedMpInquiryPenalty.1 = 50000 ∧
      formerMpInquiryPenalty.2.contains .magistrateAsOwnFine = true ∧
      enactedMpInquiryPenalty.2.contains .magistrateAsOwnFine = false := by
  decide

private def sikkimBreedingRepeatThreshold : Nat := 2
private def sikkimBreedingRepeatRange : Nat × Nat := (6000, 10000)

private def sikkimBreedingPenalty (occurrence : Nat) : Option (Nat × Nat) :=
  if sikkimBreedingRepeatThreshold ≤ occurrence then some sikkimBreedingRepeatRange else none

theorem sikkim_breeding_subsection_sets_a_penalty_only_from_second_occurrence :
    sikkimBreedingPenalty 1 = none ∧ sikkimBreedingPenalty 2 = some (6000, 10000) ∧
      ∀ occurrence : Nat, 2 ≤ occurrence → sikkimBreedingPenalty occurrence = some (6000, 10000) := by
  refine ⟨by decide, by decide, ?_⟩
  intro occurrence repeated
  exact ite_eq_left repeated

private inductive OffenceClassification where
  | cognizableBailable
  | nonCognizableBailable
  deriving DecidableEq

private def sikkimLivestockSectionSeventeen : Nat × Option Nat := (5000, none)
private def sikkimLivestockSectionNineteen : OffenceClassification := .cognizableBailable
private def bnssFineOnlyDefault : OffenceClassification := .nonCognizableBailable

theorem sikkim_livestock_fine_only_clause_retains_special_cognizability :
    sikkimLivestockSectionSeventeen = (5000, none) ∧
      sikkimLivestockSectionNineteen = .cognizableBailable ∧
      sikkimLivestockSectionNineteen ≠ bnssFineOnlyDefault := by
  decide

#print axioms karnataka_market_payment_clause_loses_named_fine_and_daily_amount
#print axioms karnataka_tourism_escalation_cites_a_clause_with_no_warning
#print axioms karnataka_tourist_site_custody_has_no_stated_term
#print axioms karnataka_ordinary_penalty_amount_reference_now_points_to_subject
#print axioms karnataka_municipal_plumber_row_cites_the_sewer_contents_section
#print axioms karnataka_continuing_sewer_penalty_points_to_water_supply
#print axioms mp_cooperative_inquiry_keeps_cap_and_drops_special_recovery
#print axioms sikkim_breeding_subsection_sets_a_penalty_only_from_second_occurrence
#print axioms sikkim_livestock_fine_only_clause_retains_special_cognizability

end Legal.IndiaDecriminalisationReview
