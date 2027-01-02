import LegalProofs.History

/-!
# Continued India audit

The addresses, subjects and dates below come from the sources in `CONTINUING-AUDIT.md`. A difference in the printed
addresses or dates describes the instrument. Judicial consequences are taken from the cited decisions.
-/

set_option autoImplicit false

namespace Legal.IndiaContinuation

/-! ## Cross-references and the body named by a provision -/

private inductive PortBody where
  | maritimeBoard | disputeResolutionCommittee
  deriving DecidableEq

private def portsRulemakingBody : PortBody := .maritimeBoard
private def portsCivilCourtPowerHolder : PortBody := .disputeResolutionCommittee

theorem ports_rulemaking_names_different_body :
    portsRulemakingBody ≠ portsCivilCourtPowerHolder := by decide

private abbrev Address := Nat × Nat × String

private def mentalHealthPrinted : Address := (82, 2, "e")
private def mentalHealthRule19 : Nat × Nat := (74, 2)
private def mentalHealthDisqualification : Address := (74, 2, "e")

theorem mental_health_board_disqualification_reference :
    mentalHealthPrinted ≠ mentalHealthDisqualification ∧
      mentalHealthRule19 = (mentalHealthDisqualification.1, mentalHealthDisqualification.2.1) := by decide

private def poshPrinted : Address := (11, 2, "c")
private def poshInquiryPower : Address := (11, 3, "c")
private def poshInquiryClauses : List Address := [(11, 3, "a"), (11, 3, "b"), (11, 3, "c")]

theorem posh_inquiry_rulemaking_cites_absent_clause :
    poshInquiryClauses.contains poshPrinted = false ∧
      poshInquiryClauses.contains poshInquiryPower = true := by decide

private def reraOriginal : Address := (53, 4, "h")
private def reraCorrigendum : Address := (53, 4, "g")
private def reraTribunalPower : Address := (53, 4, "g")

theorem rera_tribunal_reference_corrected :
    reraOriginal ≠ reraTribunalPower ∧ reraCorrigendum = reraTribunalPower := by decide

-- Act 60 of 1973 omitted §24(1)(d). The current §49A(2)(d) still names it.
private def advocatesExemptionRef : Address := (24, 1, "d")
private def advocatesBarCouncilRef : Address := (24, 3, "d")
private def advocatesSection24Clauses : List Address :=
  [(24, 1, "a"), (24, 1, "b"), (24, 1, "c"), (24, 1, "e"), (24, 1, "f"),
    (24, 2, "a"), (24, 2, "b"), (24, 3, "a"), (24, 3, "aa"), (24, 3, "c"), (24, 3, "d")]

theorem advocates_exemption_cites_omitted_training_clause :
    advocatesSection24Clauses.contains advocatesExemptionRef = false ∧
      advocatesSection24Clauses.contains advocatesBarCouncilRef = true := by decide

-- Maharashtra Act XXXI of 1965 repealed §32L and inserted §32K(3). The 2026 reprint of §72C names both sections.
private def tenancyRecoveryNames : List String := ["32K", "32L"]
private def tenancyRecoverySurviving : List String := ["32K"]

theorem tenancy_recovery_list_retains_repealed_address :
    tenancyRecoveryNames.contains "32L" = true ∧ tenancyRecoverySurviving.contains "32L" = false ∧
      tenancyRecoverySurviving.contains "32K" = true := by decide

private def panchayatPrinted : Address := (25, 3, "a")
private def panchayat14ARef : Address := (25, 2, "a")
private def panchayatRelevantClauses : List Address := [(25, 2, "a"), (25, 2, "b")]

theorem panchayats_section_26_mismatched_locator :
    panchayatRelevantClauses.contains panchayatPrinted = false ∧
      panchayatRelevantClauses.contains panchayat14ARef = true := by decide

private inductive AppealGround where
  | dismissal | removal | otherTermination | reducedRank | supersession
  deriving DecidableEq

private def schoolAppealTimeGrounds : List AppealGround :=
  [.dismissal, .removal, .otherTermination, .reducedRank]

theorem school_supersession_omitted_from_printed_timing_rule :
    schoolAppealTimeGrounds.contains .supersession = false := by decide

-- The events in the first election sequence are ordered even when some fall on the same calendar day.
theorem zilla_first_president_precedes_nominee_publication (election nomination publication : Nat)
    (nominatedAfter : election < nomination) (publishedAfter : nomination ≤ publication) :
    ¬ publication ≤ election :=
  Nat.not_le_of_gt (Nat.lt_of_lt_of_le nominatedAfter publishedAfter)

-- Jaipur Development Authority Act §18(3) adds a subsection number to the supervision locator.
private def jaipurPrintedSupervision : Nat × Option Nat × String := (16, some 1, "g")
private def jaipurSupervision : Nat × Option Nat × String := (16, none, "g")

theorem jaipur_supervision_reference_adds_a_subsection :
    jaipurPrintedSupervision ≠ jaipurSupervision := by decide

-- Rajasthan VAT Act §34 retained two obsolete references after the 2014 substitution of §24.
private def rajasthanVat34References : List (Nat × Option String) :=
  [(2, some "b"), (3, some "c"), (4, none)]
private def rajasthanVat24Addresses : List (Nat × Option String) :=
  [(1, none), (2, none), (3, none), (3, some "a"), (3, some "b"), (4, none), (5, none), (6, none)]

theorem rajasthan_vat_reopening_list_keeps_two_stale_addresses :
    rajasthanVat34References.filter (fun address => !rajasthanVat24Addresses.contains address) =
      [(2, some "b"), (3, some "c")] := by decide

-- The two 2023 Parishad Acts share the same staff reference. Only Ayodhya also points the experts clause to §16.
private def parishadStaffPrinted : Nat × Nat := (34, 4)
private def parishadStaffProvision : Nat × Nat := (35, 4)
private def parishadSection34Subsections : List Nat := [1, 2]
private def ayodhyaPrintedAssociation : Nat := 16
private def parishadSurveysAndExperts : Nat := 17

theorem parishad_regulation_references_miss_staff_and_experts :
    parishadSection34Subsections.contains parishadStaffPrinted.2 = false ∧
      parishadStaffPrinted ≠ parishadStaffProvision ∧
      ayodhyaPrintedAssociation ≠ parishadSurveysAndExperts := by decide

private inductive RentRuleSubject where
  | appealForm | clericalCorrection | otherCivilCourtPowers
  deriving DecidableEq

-- Use the empty clause label for citations that end at a subsection.
private def upRentRule44g : Address := (34, 5, "")
private def upRentRule44h : Address := (35, 1, "k")
private def upRent35FirstClauses : List String := []
private def upRentProvisions : List (Address × RentRuleSubject) :=
  [((33, 5, ""), .appealForm), ((34, 5, ""), .clericalCorrection), ((34, 1, "h"), .otherCivilCourtPowers)]

theorem up_rent_rule_entries_miss_their_statutory_subjects :
    upRentProvisions.contains (upRentRule44g, .clericalCorrection) = true ∧
      upRentProvisions.contains (upRentRule44g, .appealForm) = false ∧
      upRentProvisions.contains ((33, 5, ""), .appealForm) = true ∧
      (upRentRule44h.1, upRentRule44h.2.1) = (35, 1) ∧ upRent35FirstClauses.contains upRentRule44h.2.2 = false ∧
      upRentProvisions.contains ((34, 1, "h"), .otherCivilCourtPowers) = true := by decide

-- The 2020 Jammu and Kashmir adaptation order removed §4(2)(a), leaving (b) and (c).
private def jkAgrarianCeilingException : String := "a"
private def jkAgrarianVestingExceptions : List String := ["b", "c"]

theorem jk_agrarian_ceiling_exception_cites_omitted_clause :
    jkAgrarianVestingExceptions.contains jkAgrarianCeilingException = false := by decide

-- The restoration regulation entry points to §81(7). The provision ends at subsection (6).
private def jkWaterLandRestorationCitation : Nat := 7
private def jkWaterSection81Subsections : List Nat := [1, 2, 3, 4, 5, 6]

theorem jk_water_restoration_rule_cites_absent_subsection :
    jkWaterSection81Subsections.contains jkWaterLandRestorationCitation = false := by decide

-- The 2011 fund reference survived the 2022 replacement of the target. The model tracks the original subdivision.
private def municipalFundReference : RefFlag where
  citing := [(20260515, true)]
  target := [(20220522, false), (20220521, true)]

theorem municipal_fund_refers_to_removed_subdivision :
    municipalFundReference.certified 20261208 = true := by decide

-- The India Code consolidation retains §2(e)'s reference after Finance Act 2015 §139 omitted §6(3).
private def femaCapitalAccountReference : RefFlag where
  citing := [(20261208, true)]
  target := [(20191015, false), (20191014, true)]

theorem fema_capital_account_definition_cites_omitted_subsection :
    femaCapitalAccountReference.certified 20261208 = true := by decide

-- The August 2026 omission removed §49(2), while the compounding paragraph in §34 still names it.
private def delhiDevelopmentCompoundingReference : RefFlag where
  citing := [(20261208, true)]
  target := [(20260801, false), (20260731, true)]

theorem delhi_compounding_clause_cites_omitted_subsection :
    delhiDevelopmentCompoundingReference.certified 20261208 = true := by decide

-- The 2013 amendment omitted §14(7). Section 106(2) continues to name it alongside §14(1).
private def waqfJointBoardReference : RefFlag where
  citing := [(20261208, true)]
  target := [(20131101, false), (20131031, true)]

theorem waqf_common_board_cites_removed_composition_subsection :
    waqfJointBoardReference.certified 20261208 = true := by decide

private inductive Definition where
  | collector | affectedFamily | majorAirport | leasedAirport
  deriving DecidableEq

private def oldCollectorClause : String := "3(c)"
private def copiedCollectorClause : String := "3(c)"
private def currentAcquisitionDefinitions : List (String × Definition) :=
  [("3(c)", .affectedFamily), ("3(g)", .collector)]

theorem copied_collector_clause_keeps_old_label_but_changes_meaning :
    oldCollectorClause = copiedCollectorClause ∧
      currentAcquisitionDefinitions.contains (copiedCollectorClause, .affectedFamily) = true ∧
      currentAcquisitionDefinitions.contains (copiedCollectorClause, .collector) = false ∧
      currentAcquisitionDefinitions.contains ("3(g)", .collector) = true := by decide

private def airportPrintedDefinition : String := "2(h)"
private def aeraDefinitions : List (String × Definition) :=
  [("2(h)", .leasedAirport), ("2(i)", .majorAirport)]

theorem airport_major_airport_pointer_resolves_to_leased_airport :
    aeraDefinitions.contains (airportPrintedDefinition, .leasedAirport) = true ∧
      aeraDefinitions.contains (airportPrintedDefinition, .majorAirport) = false ∧
      aeraDefinitions.contains ("2(i)", .majorAirport) = true := by decide

private inductive MiningAct where
  | amendment2015 | principal1957
  deriving DecidableEq

private def mineralTrustPrinted : MiningAct × String := (.amendment2015, "9B")
private def mineralTrustProvision : MiningAct × String := (.principal1957, "9B")
private def installingProvision : MiningAct × String := (.amendment2015, "9")

theorem mineral_foundation_reference_names_amending_act :
    mineralTrustPrinted ≠ mineralTrustProvision ∧ mineralTrustPrinted ≠ installingProvision := by decide

-- The road-safety guidance points §134A to its installing Act rather than the principal Act.
private def goodSamaritanPrintedActYear : Nat := 2019
private def goodSamaritanPrincipalYear : Nat := 1988

theorem rah_veer_guidelines_name_amending_act :
    goodSamaritanPrintedActYear ≠ goodSamaritanPrincipalYear := by decide

-- The Delhi appointment Gazette points §45D to its installing Act rather than the principal Act.
private def delhiAppointmentPrintedActYear : Nat := 2023
private def delhiAppointmentPrincipalYear : Nat := 1991

theorem delhi_appointment_references_amending_act :
    delhiAppointmentPrintedActYear ≠ delhiAppointmentPrincipalYear := by decide

/-! ## Enactment, publication and temporary instruments -/

-- *Kumho Petrochemicals*, paragraphs 3 and 35–41. The review's start and the attempted extension are distinct events.
private def kumhoSunsetReview : Date := 20131231
private def kumhoLastDay : Date := 20140101
private def kumhoExtension : Date := 20140123

theorem kumho_review_preceded_expiry_but_renewal_followed_it :
    kumhoSunsetReview < kumhoLastDay ∧ kumhoLastDay < kumhoExtension := by decide

-- Act 33 of 2019, notification S.O. 3154(E), and the ruling in *Hindustan Construction Company*.
private def arbitrationDeemedOmission : Date := 20151023
private def arbitrationNewSectionStarted : Date := 20190830
private def arbitrationHolding : Date := 20191127

theorem arbitration_transition_dates_are_distinct :
    arbitrationDeemedOmission < arbitrationNewSectionStarted ∧
      arbitrationNewSectionStarted < arbitrationHolding := by decide

-- *Chatha Rice Mills*: time within the published calendar day matters. Seconds since midnight are used here.
private def chathaPublicationSecond : Nat := 20 * 3600 + 46 * 60 + 58
private def chathaNewRateAvailable (second : Nat) : Bool := decide (chathaPublicationSecond ≤ second)

theorem chatha_same_day_is_insufficient (filing : Nat) (before : filing < chathaPublicationSecond) :
    chathaNewRateAvailable filing = false ∧ chathaNewRateAvailable chathaPublicationSecond = true := by
  simp [chathaNewRateAvailable, Nat.not_le.mpr before]

private def substituteDeadline (current target next : Date) : Option Date :=
  if current = target then some next else none

-- S.O. 2902(E) changed June to September. S.O. 4501(E) again identifies June as the text to be replaced.
private def juteOriginalEnd : Date := 20250630
private def juteJuneAmendmentEnd : Date := 20250930
private def juteOctoberAmendmentIssued : Date := 20251001
private def juteOctoberClaimedEnd : Date := 20251231

theorem jute_successive_orders_target_different_text_states :
    substituteDeadline juteOriginalEnd juteOriginalEnd juteJuneAmendmentEnd = some juteJuneAmendmentEnd ∧
      substituteDeadline juteJuneAmendmentEnd juteOriginalEnd juteOctoberClaimedEnd = none ∧
      juteJuneAmendmentEnd < juteOctoberAmendmentIssued := by decide

-- G.S.R. 238(E) as printed on 31 March 2021, and its corrigendum G.S.R. 244(E) on 1 April 2021.
private def seaCargoEnd : Date := 20210331
private def seaCargoOldTarget : Date := 20200930
private def seaCargoNewEnd : Date := 20210415

theorem sea_cargo_corrigendum_changes_replacement_target :
    substituteDeadline seaCargoEnd seaCargoOldTarget seaCargoNewEnd = none ∧
      substituteDeadline seaCargoEnd 20210331 seaCargoNewEnd = some seaCargoNewEnd := by decide

-- The 2021 extension was itself dated after the preceding report deadline.
private def raviBeasOldEnd : Date := 20210805
private def raviBeasExtensionDated : Date := 20210823
private def raviBeasExtensionUploaded : Date := 20210903
private def raviBeasNewEnd : Date := 20220805

theorem ravi_beas_report_extension_postdates_previous_deadline :
    raviBeasOldEnd < raviBeasExtensionDated ∧ raviBeasExtensionDated < raviBeasExtensionUploaded ∧
      substituteDeadline raviBeasOldEnd raviBeasOldEnd raviBeasNewEnd = some raviBeasNewEnd := by decide

-- S.O. 2184(E) lists these complete sections of Act 12 of 2022. Partially commenced sections are separate.
private def accountingNoticeFullSections : List (Nat × Nat) :=
  [(1, 15), (17, 19), (24, 24), (28, 35), (38, 50), (52, 54), (59, 59), (63, 71),
    (74, 83), (85, 87), (92, 92), (96, 104)]

private def accountingNoticeCommencesWhole (sectionNumber : Nat) : Bool :=
  accountingNoticeFullSections.any fun interval => decide (interval.1 ≤ sectionNumber ∧ sectionNumber ≤ interval.2)

private def accountingNoticePartSections : List Nat := [16, 36, 37, 51, 84]

-- Each pair gives the regulation-making amendment and the amendment that supplies §21(9).
private def accountingDisclosureAmendments : List (Nat × Nat) := [(35, 21), (71, 56), (104, 89)]

theorem accounting_disclosure_entries_commenced_without_their_targets :
    accountingDisclosureAmendments.map (fun (power, target) =>
      (accountingNoticeCommencesWhole power,
        accountingNoticeCommencesWhole target || accountingNoticePartSections.contains target)) =
      [(true, false), (true, false), (true, false)] := by decide

-- The Ministry's chronology and the final Act's commencement and savings clauses.
private def securitiesSecondOrdinanceLapsed : Date := 20140116
private def securitiesThirdOrdinanceIssued : Date := 20140328
private def securitiesThirdOrdinanceLapsed : Date := 20140718
private def securitiesActAssent : Date := 20140822

theorem securities_intervals_between_instruments :
    securitiesSecondOrdinanceLapsed < securitiesThirdOrdinanceIssued ∧
      securitiesThirdOrdinanceIssued < securitiesThirdOrdinanceLapsed ∧
      securitiesThirdOrdinanceLapsed < securitiesActAssent := by decide

-- *Tarsem Singh* identifies these three provisions for the limited invalidation of §3J.
private inductive AcquisitionBenefit where
  | additionalAmount23_1A | solatium23_2 | interest28Proviso
  deriving DecidableEq

private def printedHighwaysExclusions : List AcquisitionBenefit :=
  [.additionalAmount23_1A, .solatium23_2, .interest28Proviso]
private def courtScopeForTheseBenefits : List AcquisitionBenefit :=
  [.additionalAmount23_1A, .solatium23_2, .interest28Proviso]

theorem tarsem_holding_restores_the_three_recorded_benefits :
    ∀ benefit : AcquisitionBenefit,
      printedHighwaysExclusions.contains benefit = true ∧ courtScopeForTheseBenefits.contains benefit = true := by
  intro benefit
  cases benefit <;> decide

#print axioms ports_rulemaking_names_different_body
#print axioms mental_health_board_disqualification_reference
#print axioms posh_inquiry_rulemaking_cites_absent_clause
#print axioms rera_tribunal_reference_corrected
#print axioms advocates_exemption_cites_omitted_training_clause
#print axioms tenancy_recovery_list_retains_repealed_address
#print axioms panchayats_section_26_mismatched_locator
#print axioms school_supersession_omitted_from_printed_timing_rule
#print axioms zilla_first_president_precedes_nominee_publication
#print axioms jaipur_supervision_reference_adds_a_subsection
#print axioms rajasthan_vat_reopening_list_keeps_two_stale_addresses
#print axioms parishad_regulation_references_miss_staff_and_experts
#print axioms up_rent_rule_entries_miss_their_statutory_subjects
#print axioms jk_agrarian_ceiling_exception_cites_omitted_clause
#print axioms jk_water_restoration_rule_cites_absent_subsection
#print axioms municipal_fund_refers_to_removed_subdivision
#print axioms fema_capital_account_definition_cites_omitted_subsection
#print axioms delhi_compounding_clause_cites_omitted_subsection
#print axioms waqf_common_board_cites_removed_composition_subsection
#print axioms copied_collector_clause_keeps_old_label_but_changes_meaning
#print axioms airport_major_airport_pointer_resolves_to_leased_airport
#print axioms mineral_foundation_reference_names_amending_act
#print axioms rah_veer_guidelines_name_amending_act
#print axioms delhi_appointment_references_amending_act
#print axioms kumho_review_preceded_expiry_but_renewal_followed_it
#print axioms arbitration_transition_dates_are_distinct
#print axioms chatha_same_day_is_insufficient
#print axioms jute_successive_orders_target_different_text_states
#print axioms sea_cargo_corrigendum_changes_replacement_target
#print axioms ravi_beas_report_extension_postdates_previous_deadline
#print axioms accounting_disclosure_entries_commenced_without_their_targets
#print axioms securities_intervals_between_instruments
#print axioms tarsem_holding_restores_the_three_recorded_benefits

end Legal.IndiaContinuation
