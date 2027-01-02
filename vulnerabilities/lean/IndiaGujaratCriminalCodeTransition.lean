/-!
Checks for Gujarat's November 2026 court notices and the criminal-code transition.
Publication status, transcribed locators, and the cited statutory readings are inputs.
The models check the recorded rules and comparisons under those premises.
-/

namespace IndiaGujaratCriminalCodeTransition

private def noticeEffective (gazettePublished sameDayOrLater : Bool) : Bool :=
  gazettePublished && sameDayOrLater

theorem the_three_gujarat_notices_make_gazette_publication_the_commencement_gate :
    noticeEffective false true = false ∧ noticeEffective true false = false ∧
    noticeEffective true true = true := by decide

private def criminalNotificationAndDistrictForwarding : Nat × Nat := (20261103, 20261104)

theorem the_criminal_notice_and_district_forwarding_have_separate_dates :
    criminalNotificationAndDistrictForwarding.1 < criminalNotificationAndDistrictForwarding.2 := by
  decide

private def bnsJulyAppointment (sectionNumber subsection : Nat) : Bool :=
  !(decide (sectionNumber = 106) && decide (subsection = 2))

theorem the_original_bns_july_order_excludes_section_106_subsection_2 :
    bnsJulyAppointment 106 1 = true ∧ bnsJulyAppointment 106 2 = false := by decide

private def bnssFirstScheduleJulyAppointment (entrySection entrySubsection : Nat) : Bool :=
  !(decide (entrySection = 106) && decide (entrySubsection = 2))

theorem the_bnss_july_order_has_a_separate_corresponding_first_schedule_exception :
    bnssFirstScheduleJulyAppointment 106 2 = false ∧
    bnssFirstScheduleJulyAppointment 106 1 = true := by decide

private def bnssPendingClasses : List String :=
  ["appeal", "application", "trial", "inquiry", "investigation"]

private def preservesCrpc (kind : String) (pendingImmediatelyBefore : Bool) : Bool :=
  pendingImmediatelyBefore && bnssPendingClasses.contains kind

theorem the_bnss_saving_tests_the_statutory_pending_class :
    preservesCrpc "investigation" true = true ∧ preservesCrpc "trial" true = true ∧
    preservesCrpc "inquiry" false = false ∧ preservesCrpc "ministerial intake" true = false := by decide

private def inquiryInParvinder (judicialAct : Bool) (_complaintFiled : Bool) : Bool :=
  judicialAct

theorem filing_alone_does_not_establish_a_pending_inquiry_in_parvinder :
    inquiryInParvinder false true = false ∧ inquiryInParvinder true true = true := by decide

private def cognizancePermittedOnHearingGround (bnssProvisoApplicable heard : Bool) : Bool :=
  !bnssProvisoApplicable || heard

theorem parvinder_applies_the_hearing_gate_to_the_identified_cognizance_order :
    cognizancePermittedOnHearingGround true false = false ∧
    cognizancePermittedOnHearingGround true true = true := by decide

private def orderCarriedBy531 (inForce specialMagistrateAppointment : Bool) : Bool :=
  inForce && !specialMagistrateAppointment

theorem the_general_carryforward_excludes_special_magistrate_appointments :
    orderCarriedBy531 true false = true ∧ orderCarriedBy531 true true = false ∧
    orderCarriedBy531 false false = false := by decide

private def consentCarriedBy531 (sanctionOrConsent oldProceedingCommenced : Bool) : Bool :=
  sanctionOrConsent && !oldProceedingCommenced

theorem section_531_consent_branch_assumes_an_old_sanction_and_no_commenced_proceeding :
    consentCarriedBy531 true false = true ∧ consentCarriedBy531 true true = false ∧
    consentCarriedBy531 false false = false := by decide

private def newPeriodNotBlockedByEarlierExpiry (expiredBeforeCommencement longerNewPeriod : Bool) : Bool :=
  !expiredBeforeCommencement && longerNewPeriod

theorem a_longer_new_period_alone_does_not_revive_an_expired_old_period :
    newPeriodNotBlockedByEarlierExpiry true true = false ∧
    newPeriodNotBlockedByEarlierExpiry false true = true := by decide

private def bsaPendingClasses : List String :=
  ["application", "trial", "inquiry", "investigation", "proceeding", "appeal"]

private def preservesEvidenceAct (kind : String) (pendingImmediatelyBefore : Bool) : Bool :=
  pendingImmediatelyBefore && bsaPendingClasses.contains kind

theorem evidence_savings_use_pending_status_and_the_listed_proceeding_classes :
    preservesEvidenceAct "investigation" true = true ∧
    preservesEvidenceAct "appeal" true = true ∧
    preservesEvidenceAct "application" false = false := by decide

private def gujaratAhmedabadDesignation (chief inAhmedabad : Bool) : Option String :=
  if !inAhmedabad then none
  else if chief then some "Chief Judicial Magistrate"
  else some "Additional Chief Judicial Magistrate"

theorem the_criminal_manual_ahmedabad_designations_use_two_distinct_offices :
    gujaratAhmedabadDesignation true true = some "Chief Judicial Magistrate" ∧
    gujaratAhmedabadDesignation false true = some "Additional Chief Judicial Magistrate" ∧
    gujaratAhmedabadDesignation true false = none := by decide

private def acjmHasSpecifiedPower (highCourtDirected : Bool) : Bool :=
  highCourtDirected

theorem an_additional_chief_judicial_magistrates_power_depends_on_high_court_direction :
    acjmHasSpecifiedPower true = true ∧ acjmHasSpecifiedPower false = false := by decide

private def civilNoteEvidenceName : String := "Bharatiya Shakshya Adhiniyam"
private def statutoryEvidenceName : String := "Bharatiya Sakshya Adhiniyam"

theorem the_civil_manual_introductory_note_uses_a_different_evidence_act_spelling :
    civilNoteEvidenceName ≠ statutoryEvidenceName := by decide

private def manualExpirySubsection : Nat := 2
private def statutoryExpirySubsection : Nat := 3

theorem criminal_manual_paragraph_20_puts_the_detention_expiry_in_the_wrong_subsection :
    manualExpirySubsection ≠ statutoryExpirySubsection := by decide

private def policePeriodWithinLimits (policeDays elapsedDays initialWindow : Nat) : Bool :=
  decide (policeDays ≤ 15 ∧ elapsedDays ≤ initialWindow)

theorem the_new_police_custody_limit_has_a_total_and_an_initial_window :
    policePeriodWithinLimits 15 40 40 = true ∧ policePeriodWithinLimits 16 40 40 = false ∧
    policePeriodWithinLimits 15 41 40 = false ∧ policePeriodWithinLimits 15 60 60 = true := by decide

private def custodyPeriod (higherPunishmentClass : Bool) : Nat :=
  if higherPunishmentClass then 90 else 60

theorem section_187_uses_different_statutory_maxima_for_the_two_punishment_classes :
    custodyPeriod true = 90 ∧ custodyPeriod false = 60 := by decide

private def releaseAtExpiry (periodExpired preparedAndFurnishedBail : Bool) : Bool :=
  periodExpired && preparedAndFurnishedBail

theorem section_187_release_at_expiry_has_a_separate_bail_condition :
    releaseAtExpiry true true = true ∧ releaseAtExpiry true false = false ∧
    releaseAtExpiry false true = false := by decide

private def remandProductionModeAllowed (policeCustody inPerson audiovisual : Bool) : Bool :=
  inPerson || (!policeCustody && audiovisual)

theorem electronic_production_does_not_supply_the_police_custody_production_condition :
    remandProductionModeAllowed true false true = false ∧
    remandProductionModeAllowed true true false = true := by decide

theorem the_further_judicial_custody_route_allows_both_recorded_production_modes :
    remandProductionModeAllowed false false true = true ∧
    remandProductionModeAllowed false true false = true ∧
    remandProductionModeAllowed false false false = false := by decide

private def bnssCopyRecipient (accused victimRepresented : Bool) : Bool :=
  accused || victimRepresented

theorem the_section_230_victim_recipient_condition_is_separate_from_accused_status :
    bnssCopyRecipient false true = true ∧ bnssCopyRecipient false false = false ∧
    bnssCopyRecipient true false = true := by decide

private def centralDisclosureTrigger : String := "production or appearance of the accused"
private def manualDisclosureSentenceTail : String := "production or appearance of the accused and the victim"

theorem the_manual_places_the_victim_phrase_after_the_section_230_trigger :
    centralDisclosureTrigger ≠ manualDisclosureSentenceTail := by decide

private def formalFixedDisclosureDays (bnss : Bool) : Option Nat :=
  if bnss then some 14 else none

theorem the_formal_fourteen_day_limit_is_stated_in_the_new_section :
    formalFixedDisclosureDays true = some 14 ∧ formalFixedDisclosureDays false = none := by decide

private def copiesFurnishedByListedMode (paperCopy electronicCopy : Bool) : Bool :=
  paperCopy || electronicCopy

private def inspectionOnly (voluminous directedInspection : Bool) : Bool :=
  voluminous && directedInspection

theorem section_230_distinguishes_an_electronic_copy_from_the_special_inspection_branch :
    copiesFurnishedByListedMode false true = true ∧
    copiesFurnishedByListedMode false false = false ∧ inspectionOnly true true = true ∧
    inspectionOnly false true = false := by decide

private def bnssPreCommittalDocumentSection (policeReport : Bool) : Nat :=
  if policeReport then 230 else 231

theorem section_232_accepts_compliance_with_either_applicable_disclosure_section :
    bnssPreCommittalDocumentSection true = 230 ∧ bnssPreCommittalDocumentSection false = 231 := by
  decide

private def manualCommittalDescription : List Nat := [231]
private def statuteCommittalDocumentSections : List Nat := [230, 231]

theorem criminal_manual_paragraph_83_mentions_only_one_of_two_committal_document_routes :
    statuteCommittalDocumentSections.filter (fun n => !manualCommittalDescription.contains n) = [230] :=
  by decide

private def committalClock (bnss : Bool) : String × Nat :=
  if bnss then ("taking cognizance, days", 90) else ("submission of charge sheet, months", 2)

theorem the_two_committal_regimes_use_different_triggers_and_units :
    (committalClock true).1 ≠ (committalClock false).1 ∧
    (committalClock true).2 = 90 ∧ (committalClock false).2 = 2 := by decide

private def bnssCommittalExtensionConditions (recordedReasons : Bool) (proposedDays : Nat) : Bool :=
  recordedReasons && decide (proposedDays ≤ 180)

theorem section_232_extension_has_a_stated_limit_and_recorded_reasons :
    bnssCommittalExtensionConditions true 180 = true ∧
    bnssCommittalExtensionConditions true 181 = false ∧
    bnssCommittalExtensionConditions false 180 = false := by decide

private def forwardCommittalApplication (sessionCase applicationFiled authorizedFiler : Bool) : Bool :=
  sessionCase && applicationFiled && authorizedFiler

theorem the_committal_proviso_requires_forwarding_qualifying_applications :
    forwardCommittalApplication true true true = true ∧
    forwardCommittalApplication true false true = false ∧
    forwardCommittalApplication false true true = false := by decide

private def exceptionalAdjournment (beyondControl heardOpposition reasons : Bool) (granted : Nat) : Bool :=
  beyondControl && heardOpposition && reasons && decide (granted ≤ 2)

theorem the_reported_adjournment_rule_requires_cause_hearing_reasons_and_the_cap :
    exceptionalAdjournment true true true 2 = true ∧
    exceptionalAdjournment true true true 3 = false ∧
    exceptionalAdjournment true false true 2 = false ∧
    exceptionalAdjournment true true false 2 = false := by decide

private def optionalSummaryStatutoryGate (capitalOrLife : Bool) (maxYears : Nat) : Bool :=
  !capitalOrLife && decide (maxYears ≤ 3)

theorem the_new_optional_summary_gate_uses_a_ceiling_and_separate_exclusions :
    optionalSummaryStatutoryGate false 2 = true ∧ optionalSummaryStatutoryGate false 3 = true ∧
    optionalSummaryStatutoryGate false 4 = false ∧ optionalSummaryStatutoryGate true 3 = false := by
  decide

private def manualSummaryLiteralYears (years : Nat) : Bool :=
  decide (years = 3)

theorem the_literal_three_year_reading_is_narrower_than_the_statutory_ceiling :
    manualSummaryLiteralYears 2 = false ∧ optionalSummaryStatutoryGate false 2 = true ∧
    manualSummaryLiteralYears 3 = true := by decide

private def mandatorySummary (eligibleMagistrate listedOffence : Bool) : Bool :=
  eligibleMagistrate && listedOffence

theorem listed_summary_offences_use_a_separate_mandatory_route :
    mandatorySummary true true = true ∧ mandatorySummary true false = false ∧
    mandatorySummary false true = false := by decide

private def optionalSummaryProcedure (hearing reasons : Bool) : Bool :=
  hearing && reasons

theorem a_discretionary_summary_trial_uses_both_procedural_conditions :
    optionalSummaryProcedure true true = true ∧ optionalSummaryProcedure true false = false ∧
    optionalSummaryProcedure false true = false := by decide

private def summaryCustodySentenceCapMonths : Nat := 3

theorem the_summary_sentence_cap_and_eligibility_ceiling_use_different_units :
    summaryCustodySentenceCapMonths = 3 ∧
    optionalSummaryStatutoryGate false 3 = true ∧
    summaryCustodySentenceCapMonths < 3 * 12 := by decide

private def sessionsJudgmentDeadlineDays (recordedReasonsForExtension : Bool) : Nat :=
  if recordedReasonsForExtension then 45 else 30

theorem the_sessions_judgment_rule_has_an_ordinary_and_a_reasons_based_period :
    sessionsJudgmentDeadlineDays false = 30 ∧ sessionsJudgmentDeadlineDays true = 45 := by
  decide

private def sessionsJudgmentStart : String := "completion of arguments"
private def ordinaryJudgmentStart : String := "termination of trial"

theorem the_two_judgment_rules_use_distinct_starting_events :
    sessionsJudgmentStart ≠ ordinaryJudgmentStart := by decide

private def absencePair : (Nat × Nat) × (Nat × Nat) := ((256, 279), (317, 355))

theorem the_absence_paragraph_has_separate_complainant_and_accused_correspondences :
    absencePair.1 = (256, 279) ∧ absencePair.2 = (317, 355) ∧
    absencePair.1.2 ≠ absencePair.2.2 := by decide

private def earlierWitnessCommission : Nat := 503
private def oldCodeWitnessCommission : Nat := 284
private def currentWitnessCommission : Nat := 319

theorem the_witness_commission_amendment_replaces_an_inherited_earlier_locator :
    earlierWitnessCommission ≠ oldCodeWitnessCommission ∧
    oldCodeWitnessCommission ≠ currentWitnessCommission := by decide

private def civilOfficialPrivilegePairs : List (Nat × Nat) := [(123, 129), (124, 130)]

theorem the_civil_manual_preserves_separate_official_record_and_confidence_references :
    civilOfficialPrivilegePairs.map Prod.snd = [129, 130] ∧
    civilOfficialPrivilegePairs.contains (123, 130) = false := by decide

private def legislatureProceedingsProofLocators : String × String := ("78(2)", "77(b)")

theorem proof_of_legislative_proceedings_uses_a_numbered_to_lettered_locator_change :
    legislatureProceedingsProofLocators.1 = "78(2)" ∧
    legislatureProceedingsProofLocators.2 = "77(b)" := by decide

private def civilHistoricalCourtOffenceList : List String := ["476", "476-A", "478", "480"]
private def civil1973CourtOffenceList : List Nat := [340, 341, 345]
private def civilBnssCourtOffenceList : List Nat := [379, 380, 384]

theorem the_civil_manual_replaces_the_historical_list_with_two_explicit_code_lists :
    civilHistoricalCourtOffenceList.length = 4 ∧ civil1973CourtOffenceList.length = 3 ∧
    civilBnssCourtOffenceList.length = 3 ∧
    civil1973CourtOffenceList ≠ civilBnssCourtOffenceList := by decide

private def oldCivilExamConjunction : String := "or"
private def newCivilExamConjunction : String := "and"

theorem the_civil_exam_amendment_changes_the_join_between_the_two_codes :
    oldCivilExamConjunction ≠ newCivilExamConjunction := by decide

private def securityChapters : Nat × Nat := (8, 9)
private def maintenanceChapters : Nat × Nat := (9, 10)

theorem the_single_judge_security_rule_uses_the_security_chapter_in_both_codes :
    securityChapters = (8, 9) ∧ securityChapters.2 ≠ maintenanceChapters.2 := by decide

private def oldRule341SubsectionLabel : String := "i"
private def correctedRule341SubsectionLabel : String := "1"
private def counterpartAppealLocator : Nat × Nat := (380, 1)

theorem the_high_court_appeal_rule_corrects_the_old_subsection_and_names_the_new_one :
    oldRule341SubsectionLabel ≠ correctedRule341SubsectionLabel ∧
    counterpartAppealLocator = (380, 1) := by decide

private def courtJusticeChapters : Nat × Nat := (26, 28)

theorem the_advocate_appearance_rule_adopts_the_distinct_new_court_justice_chapter :
    courtJusticeChapters.1 = 26 ∧ courtJusticeChapters.2 = 28 := by decide

private def printedPublicTranquillityChapter : Nat := 9
private def enactedPublicTranquillityChapter : Nat := 11
private def enactedElectionChapter : Nat := 9

theorem the_annual_return_gives_the_election_chapter_for_public_tranquillity :
    printedPublicTranquillityChapter = enactedElectionChapter ∧
    printedPublicTranquillityChapter ≠ enactedPublicTranquillityChapter := by decide

private def ocrPublicAuthorityContemptChapter : Nat := 12
private def printedPublicAuthorityContemptChapter : Nat := 13
private def enactedPublicAuthorityContemptChapter : Nat := 13

theorem the_rendered_contempt_row_resolves_the_chapter_number_in_the_text_layer :
    printedPublicAuthorityContemptChapter = enactedPublicAuthorityContemptChapter ∧
    ocrPublicAuthorityContemptChapter ≠ printedPublicAuthorityContemptChapter := by decide

private def printedDocumentOffenceChapter : Option Nat := none
private def enactedDocumentOffenceChapter : Option Nat := some 18

theorem the_new_document_offence_label_leaves_its_chapter_implicit :
    printedDocumentOffenceChapter ≠ enactedDocumentOffenceChapter := by decide

private def lastCrpc1973Chapter : Nat := 37
private def inheritedAnnualNoteChapters : List Nat := [23, 36, 42, 46]

theorem the_existing_annual_note_names_two_chapters_outside_the_1973_code :
    inheritedAnnualNoteChapters.filter (fun n => decide (lastCrpc1973Chapter < n)) =
      [42, 46] := by decide

private def annualNoteParentAnchor : Nat × Nat := (46, 330)
private def annualNoteInstructionAnchor : Nat × Nat := (27, 369)

theorem the_annual_note_chapter_replacement_names_a_different_parent_chapter_and_section :
    annualNoteParentAnchor.1 ≠ annualNoteInstructionAnchor.1 ∧
    annualNoteParentAnchor.2 ≠ annualNoteInstructionAnchor.2 := by decide

private def oldForm88PoliceReportLocator : Nat := 172
private def correctedCrpcPoliceReportLocator : Nat := 173
private def bnssPoliceReportLocator : Nat := 193

theorem the_police_report_register_amendment_corrects_the_crpc_locator_as_well :
    oldForm88PoliceReportLocator ≠ correctedCrpcPoliceReportLocator ∧
    bnssPoliceReportLocator ≠ correctedCrpcPoliceReportLocator := by decide

private def form68Number : Nat := 68
private def form68VisibleCrpcLocator : Nat := 356
private def form68VisibleBnssLocator : Nat := 394

theorem form_68s_label_is_distinct_from_the_two_visible_section_addresses :
    form68Number ≠ form68VisibleCrpcLocator ∧
    form68VisibleCrpcLocator ≠ form68VisibleBnssLocator := by decide

private def publicHealthChapterRemapping : Nat × Nat := (14, 15)
private def publicReligionChapterRemapping : Nat × Nat := (15, 16)

theorem the_annual_return_uses_distinct_public_health_and_religion_changes :
    publicHealthChapterRemapping.2 = publicReligionChapterRemapping.1 ∧
    publicHealthChapterRemapping.2 ≠ publicReligionChapterRemapping.2 := by decide

private def ahmedabadCourtDesignations : List (String × String) :=
  [("Court of Chief Metropolitan Magistrate", "Court of Chief Judicial Magistrate"),
   ("Court of Metropolitan Magistrate", "Court of Additional Chief Judicial Magistrate")]

theorem the_designation_note_propagates_the_two_distinct_court_titles :
    ahmedabadCourtDesignations.map Prod.snd =
      ["Court of Chief Judicial Magistrate", "Court of Additional Chief Judicial Magistrate"] := by
  rfl

private def femaleVictimStatementFallback
    (womanMagistrateAvailable maleMagistrate womanPresent : Bool) : Bool :=
  !womanMagistrateAvailable && maleMagistrate && womanPresent

theorem the_section_183_fallback_preserves_the_presence_requirement :
    femaleVictimStatementFallback false true true = true ∧
    femaleVictimStatementFallback false true false = false ∧
    femaleVictimStatementFallback true true true = false := by decide

private def disabilityStatementAssistance (interpreter specialEducator audiovisual : Bool) : Bool :=
  (interpreter || specialEducator) && audiovisual

theorem the_disability_statement_route_keeps_assistance_and_recording_distinct :
    disabilityStatementAssistance true false true = true ∧
    disabilityStatementAssistance false true true = true ∧
    disabilityStatementAssistance true false false = false ∧
    disabilityStatementAssistance false false true = false := by decide

private def qualifyingStatementTreatedAsChief
    (statementRecordedUnderRelevantProvision coveredDisability : Bool) : Bool :=
  statementRecordedUnderRelevantProvision && coveredDisability

theorem recorded_disability_statements_have_a_distinct_examination_in_chief_effect :
    qualifyingStatementTreatedAsChief true true = true ∧
    qualifyingStatementTreatedAsChief true false = false ∧
    qualifyingStatementTreatedAsChief false true = false := by decide

end IndiaGujaratCriminalCodeTransition
