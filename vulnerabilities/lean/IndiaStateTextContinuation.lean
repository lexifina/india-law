import LegalProofs.History

/-!
# Further checks on Indian Gazette texts

The names, subjects, addresses and dates are transcribed in
`FURTHER-STATE-AUDIT.md`. The theorems check consequences of those inputs.
-/

set_option autoImplicit false

namespace Legal.IndiaStateTextContinuation

private inductive StreetSubject where
  | layoutApproval | maintenanceOrders | layoutSpecifications | temporaryErections
  deriving DecidableEq

private def arunachalDemolitionTarget : Nat := 240
private def arunachalStreetSubjects : List (Nat × StreetSubject) :=
  [(238, .layoutApproval), (240, .maintenanceOrders)]

theorem arunachal_street_demolition_reference_points_to_maintenance :
    List.lookup arunachalDemolitionTarget arunachalStreetSubjects = some .maintenanceOrders ∧
      List.lookup 238 arunachalStreetSubjects = some .layoutApproval := by decide

private def arunachalErectionTarget : Nat × Nat × Char := (238, 1, 'c')
private def arunachalErectionSubjects : List ((Nat × Nat × Char) × StreetSubject) :=
  [((238, 1, 'c'), .layoutSpecifications), ((250, 1, 'c'), .temporaryErections)]

theorem arunachal_street_erection_exception_points_to_layout_details :
    List.lookup arunachalErectionTarget arunachalErectionSubjects = some .layoutSpecifications ∧
      List.lookup (250, 1, 'c') arunachalErectionSubjects = some .temporaryErections := by decide

private def goaShopsOriginalStart : Date := 20261116
private def goaEaseAmendmentsStart : Date := 20261120
private def originalRegistrationApplies (headcount : Nat) : Prop := 20 ≤ headcount
private def originalIntimationApplies (headcount : Nat) : Prop := headcount < 20

theorem goa_original_compensation_condition_has_no_common_headcount (headcount : Nat) :
    ¬ (originalRegistrationApplies headcount ∧ originalIntimationApplies headcount) :=
  fun h => Nat.not_lt_of_ge h.1 h.2

private inductive RegistrationSubject where
  | initialDeadline | renewalDeadline
  deriving DecidableEq

private def goaLateRenewalTarget : Nat := 3
private def goaRegistrationSubjects : List (Nat × RegistrationSubject) :=
  [(3, .initialDeadline), (4, .renewalDeadline)]

theorem goa_renewal_late_fee_points_to_initial_registration :
    List.lookup goaLateRenewalTarget goaRegistrationSubjects = some .initialDeadline ∧
      List.lookup 4 goaRegistrationSubjects = some .renewalDeadline := by decide

private def goaRegistrationLabels : List String := ["1", "2", "3", "4", "5", "6", "7", "a", "b", "c", "d", "e"]
private def goaRegistrationOmissionLabel : String := "i"

theorem goa_registration_omission_has_no_literal_target :
    goaRegistrationLabels.contains goaRegistrationOmissionLabel = false ∧
      goaRegistrationLabels.contains "1" = true := by decide

private def goaCompensationReplacementHeading : Nat := 1923
private def goaCompensationReplacementBody : Nat := 2020
private def employeesCompensationRepeal : Date := 20251121

theorem goa_replaced_compensation_heading_keeps_the_older_act :
    goaCompensationReplacementHeading ≠ goaCompensationReplacementBody ∧
      employeesCompensationRepeal < goaShopsOriginalStart ∧
      goaShopsOriginalStart < goaEaseAmendmentsStart := by decide

private def goaRulesStart : Date := 20261116
private def rulesIntimationApplies (headcount : Nat) : Prop := headcount < 10

theorem goa_intimation_rules_started_before_the_statutory_threshold_changed
    (headcount : Nat) (atLeastTen : 10 ≤ headcount) (belowTwenty : headcount < 20) :
    originalIntimationApplies headcount ∧ ¬ rulesIntimationApplies headcount ∧
      goaRulesStart = goaShopsOriginalStart ∧ goaRulesStart + 4 = goaEaseAmendmentsStart :=
  ⟨belowTwenty, Nat.not_lt_of_ge atLeastTen, by decide, by decide⟩

private def goaHoardingsPublished : Date := 20251024
private def hoardingAircraftCitation : Nat := 1934
private def hoardingDisplayPenalCodeCitation : Nat := 1860
private def aircraftActRepeal : Date := 20250101
private def ipcRepeal : Date := 20240701

theorem goa_hoarding_schedules_name_two_codes_already_repealed :
    hoardingAircraftCitation = 1934 ∧ hoardingDisplayPenalCodeCitation = 1860 ∧
      aircraftActRepeal < goaHoardingsPublished ∧ ipcRepeal < goaHoardingsPublished := by decide

private def goaHoardingsEmergencyActCitation : Nat := 1962
private def defenceActExpiry : Date := 19680710

theorem goa_hoardings_exemption_names_the_expired_emergency_act :
    goaHoardingsEmergencyActCitation = 1962 ∧ defenceActExpiry < goaHoardingsPublished := by decide

private def andhraWaterwaysGazette : Date := 20230501
private def landAcquisition1894Repeal : Date := 20140101
private def andhraAcquisitionNamedActs : List Nat := [1894, 2013]

theorem andhra_waterways_acquisition_lists_a_repealed_act :
    andhraAcquisitionNamedActs = [1894, 2013] ∧
      landAcquisition1894Repeal < andhraWaterwaysGazette := by decide

private def auditDate : Date := 20261208
private def andhraWaterwayJurisdictionCitations : List (Nat × Date) :=
  [(1908, 20260401), (1963, 20211103), (1917, 20220607)]

theorem andhra_waterways_savings_name_two_acts_repealed_before_enactment :
    (andhraWaterwayJurisdictionCitations.filter (fun entry => decide (entry.2 < andhraWaterwaysGazette))).map Prod.fst =
      [1963, 1917] ∧
      andhraWaterwayJurisdictionCitations.all (fun entry => decide (entry.2 ≤ auditDate)) = true := by decide

private def higherSoilBand (paise : Nat) : Bool := decide (50 < paise)
private def lowerSoilBand (paise : Nat) : Bool := decide (paise < 50)
private def classABaseUnit (paise : Nat) : Bool := decide (50 ≤ paise)

theorem karnataka_land_equivalence_bands_leave_fifty_paise_outside_both :
    higherSoilBand 50 = false ∧ lowerSoilBand 50 = false ∧ classABaseUnit 50 = true := by decide

private def kiadbRentCitation : Nat × Nat := (1961, 22)
private def karnatakaRentControlRepeal : Date := 20011231

theorem karnataka_board_tenancy_exclusion_names_the_repealed_act :
    kiadbRentCitation = (1961, 22) ∧ karnatakaRentControlRepeal < auditDate := by decide

private def teaSchemeOriginalPriorityCitation : Nat × Nat := (1913, 230)
private def teaSchemeSubstitutedPriorityCitation : Nat × Nat := (1956, 530)
private def companies1956Repeal : Date := 20190130

theorem assam_tea_fund_priority_points_to_the_repealed_1956_act :
    teaSchemeOriginalPriorityCitation = (1913, 230) ∧
      teaSchemeSubstitutedPriorityCitation = (1956, 530) ∧ companies1956Repeal < auditDate := by decide

private def teaCognizabilityGazetteCodeYear : Nat := 1973
private def teaCognizabilityOnlineCodeYear : Nat := 1898
private def criminalProcedure1973Repeal : Date := 20240701

theorem assam_tea_cognizability_texts_name_different_former_codes :
    teaCognizabilityGazetteCodeYear = 1973 ∧ teaCognizabilityOnlineCodeYear = 1898 ∧
      teaCognizabilityGazetteCodeYear ≠ teaCognizabilityOnlineCodeYear ∧
      criminalProcedure1973Repeal < auditDate := by decide

private def assamCommissionPublicServant : Nat × Nat := (1860, 21)
private def assamTeaInspectorPublicServant : Nat × Nat := (1860, 21)
private def newPublicServantDefinition : Nat × Nat × Nat := (2023, 2, 28)

theorem assam_commission_and_tea_inspectors_name_the_former_definition :
    assamCommissionPublicServant = assamTeaInspectorPublicServant ∧
      assamTeaInspectorPublicServant = (1860, 21) ∧
      newPublicServantDefinition = (2023, 2, 28) ∧ ipcRepeal < auditDate := by decide

private inductive TurnoverCategory where
  | micro | mini | small | medium | large
  deriving DecidableEq

private def manipurTurnoverRows : List (Nat × TurnoverCategory) :=
  [(1, .micro), (2, .mini), (3, .small), (4, .medium), (4, .large)]

theorem manipur_turnover_schedule_repeats_row_four :
    (manipurTurnoverRows.filter (fun entry => entry.1 == 4)).map Prod.snd =
      [TurnoverCategory.medium, .large] := by decide

#print axioms arunachal_street_demolition_reference_points_to_maintenance
#print axioms arunachal_street_erection_exception_points_to_layout_details
#print axioms goa_original_compensation_condition_has_no_common_headcount
#print axioms goa_renewal_late_fee_points_to_initial_registration
#print axioms goa_registration_omission_has_no_literal_target
#print axioms goa_replaced_compensation_heading_keeps_the_older_act
#print axioms goa_intimation_rules_started_before_the_statutory_threshold_changed
#print axioms goa_hoarding_schedules_name_two_codes_already_repealed
#print axioms goa_hoardings_exemption_names_the_expired_emergency_act
#print axioms andhra_waterways_acquisition_lists_a_repealed_act
#print axioms andhra_waterways_savings_name_two_acts_repealed_before_enactment
#print axioms karnataka_land_equivalence_bands_leave_fifty_paise_outside_both
#print axioms karnataka_board_tenancy_exclusion_names_the_repealed_act
#print axioms assam_tea_fund_priority_points_to_the_repealed_1956_act
#print axioms assam_tea_cognizability_texts_name_different_former_codes
#print axioms assam_commission_and_tea_inspectors_name_the_former_definition
#print axioms manipur_turnover_schedule_repeats_row_four

end Legal.IndiaStateTextContinuation
