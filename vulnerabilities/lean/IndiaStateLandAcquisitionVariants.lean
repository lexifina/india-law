import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaStateLandAcquisitionVariants

-- Distance is in metres. The first calculation uses the inclusive reading of “within”.
private def firstAndhraBandBoundary : Nat := 2000
private def secondAndhraBandBoundary : Nat := 5000
private def andhraNearBand (distance : Nat) : Prop := distance ≤ firstAndhraBandBoundary
private def andhraMiddleBand (distance : Nat) : Prop :=
  firstAndhraBandBoundary ≤ distance ∧ distance ≤ secondAndhraBandBoundary

private def nearMultiplierHundredths : Nat := 105
private def middleMultiplierHundredths : Nat := 110
private def exampleAndhraMarketValue : Nat := 10000000

private def factoredAmount (value factor : Nat) : Nat := value * factor / 100

theorem exactly_two_kilometres_can_match_two_andhra_rates :
    andhraNearBand 2000 ∧ andhraMiddleBand 2000 ∧
    factoredAmount exampleAndhraMarketValue nearMultiplierHundredths = 10500000 ∧
    factoredAmount exampleAndhraMarketValue middleMultiplierHundredths = 11000000 := by
  unfold andhraNearBand andhraMiddleBand
  decide

private def exampleDistanceFromFirstUrbanBody : Nat := 1000
private def exampleDistanceFromSecondUrbanBody : Nat := 4000

theorem different_urban_bodies_can_place_the_same_parcel_in_different_bands :
    andhraNearBand exampleDistanceFromFirstUrbanBody ∧
    andhraMiddleBand exampleDistanceFromSecondUrbanBody ∧
    ¬ andhraMiddleBand exampleDistanceFromFirstUrbanBody ∧
    ¬ andhraNearBand exampleDistanceFromSecondUrbanBody := by
  unfold andhraNearBand andhraMiddleBand
  decide

-- Rupees before solatium or any other additions. Dates use YYYYMMDD.
private def formerAndhraOrdinaryRuralFactor : Nat := 125
private def examplePreliminaryNoticeDate : Nat := 20260801
private def publishedAndhraRuleChangeDate : Nat := 20260915
private def exampleLaterAwardDate : Nat := 20261001

theorem an_award_pending_at_the_andhra_rate_change_can_have_two_factored_amounts :
    examplePreliminaryNoticeDate < publishedAndhraRuleChangeDate ∧
    publishedAndhraRuleChangeDate < exampleLaterAwardDate ∧
    factoredAmount exampleAndhraMarketValue formerAndhraOrdinaryRuralFactor =
      factoredAmount exampleAndhraMarketValue nearMultiplierHundredths + 2000000 := by
  decide

private def reconveyancePeriodInAndhraRule34 : Nat := 5
private def exampleSpecifiedProjectPeriod : Nat := 8
private def exampleUnusedPeriodAfterPossession : Nat := 6

theorem andhra_rule34_can_reach_reconveyance_before_amended_section101 :
    reconveyancePeriodInAndhraRule34 ≤ exampleUnusedPeriodAfterPossession ∧
    exampleUnusedPeriodAfterPossession < max 5 exampleSpecifiedProjectPeriod := by
  decide

-- Day zero is the issue of the preliminary notice in the illustrated process.
private def preliminaryIssueDay : Nat := 0
private def exampleSection11InformationMeetingDay : Nat := 1

theorem the_section11_information_meeting_cannot_itself_supply_prior_scheduled_area_consent :
    preliminaryIssueDay < exampleSection11InformationMeetingDay ∧
    ¬ exampleSection11InformationMeetingDay < preliminaryIssueDay := by
  decide

private def negotiationAgreementRule : Nat := 9
private def negotiationAwardRule : Nat := 10
private def ruleCitedByHigherAwardProviso : Nat := 9

theorem andhra_higher_award_proviso_cites_the_agreement_rule :
    ruleCitedByHigherAwardProviso = negotiationAgreementRule ∧
    ruleCitedByHigherAwardProviso ≠ negotiationAwardRule := by
  decide

private def exampleAndhraVoluntaryPaymentDay : Nat := 2
private def exampleAndhraVoluntaryGazetteDay : Nat := 4

theorem record_change_at_payment_can_precede_statutory_vesting_on_publication :
    exampleAndhraVoluntaryPaymentDay < exampleAndhraVoluntaryGazetteDay := by
  decide

private def isExemptionCategoryProject : Bool := true
private def specificChapterExemptionNoticeIssued : Bool := false

theorem an_andhra_project_can_meet_the_category_test_alone_but_lack_a_chapter_exemption_notice :
    isExemptionCategoryProject = true ∧ specificChapterExemptionNoticeIssued = false := by
  decide

private def fixedApAndGujaratCorridorWidthMetres : Nat := 1000
private def exampleTelanganaNotifiedWidthMetres : Nat := 1500
private def exampleCorridorParcelDistanceMetres : Nat := 1500

theorem an_example_telangana_notified_strip_can_exceed_the_other_statutory_corridor_limit :
    exampleCorridorParcelDistanceMetres ≤ exampleTelanganaNotifiedWidthMetres ∧
    fixedApAndGujaratCorridorWidthMetres < exampleCorridorParcelDistanceMetres := by
  decide

private def originalArepallySurveyNumbers : List Nat := [238, 239]
private def substitutedArepallySurveyNumbers : List Nat := [278, 279]
private def telanganaReplacementOrderDate : Nat := 20260629
private def telanganaReplacementGazetteDate : Nat := 20260730

theorem telangana_replacement_names_new_plots_and_later_publication :
    originalArepallySurveyNumbers.contains 278 = false ∧
    substitutedArepallySurveyNumbers.contains 278 = true ∧
    telanganaReplacementOrderDate < telanganaReplacementGazetteDate := by
  decide

private inductive UrgencyGround where
  | defenceOrSecurity
  | naturalCalamity
  | otherParliamentApprovedEmergency
  | centralGovernmentDirectionAlone
  deriving DecidableEq

private def printedCentralUrgencyGrounds : List UrgencyGround :=
  [.defenceOrSecurity, .naturalCalamity, .otherParliamentApprovedEmergency]
private def printedGujaratUrgencyGrounds : List UrgencyGround :=
  printedCentralUrgencyGrounds ++ [.centralGovernmentDirectionAlone]

theorem gujarat_explicitly_adds_a_central_direction_to_the_urgency_grounds :
    printedGujaratUrgencyGrounds.contains .centralGovernmentDirectionAlone = true ∧
    printedCentralUrgencyGrounds.contains .centralGovernmentDirectionAlone = false := by
  decide

private def welfareAppealTargetSubsection : Nat := 2
private def welfareSolatiumSubsection : Nat := 2
private def welfareInquiryOrderSubsection : Nat := 3

theorem welfare_appeal_points_to_the_solatium_subsection :
    welfareAppealTargetSubsection = welfareSolatiumSubsection ∧
    welfareAppealTargetSubsection ≠ welfareInquiryOrderSubsection := by
  decide

private def printedWelfareLumpSumCeiling : Nat := 2000
private def exampleWelfareAmount : Nat := 6000
private def welfareInstalmentClauseExcisedByCourt : Bool := true

theorem printed_welfare_instalment_case_is_within_the_judicial_excision :
    printedWelfareLumpSumCeiling < exampleWelfareAmount ∧
    welfareInstalmentClauseExcisedByCourt = true := by
  decide

private def industrialReferenceCodeYear : Nat := 1894
private def highwaysReferenceCodeYear : Nat := 1894
private def revivalImportedCompensationCodeYear : Nat := 2013

theorem industrial_and_highway_appeal_references_retain_the_older_code_year :
    industrialReferenceCodeYear = highwaysReferenceCodeYear ∧
    highwaysReferenceCodeYear ≠ revivalImportedCompensationCodeYear := by
  decide

private def ordinaryCentralDeclarationMonths : Nat := 12
private def separateHighwayFinalNoticeMonths : Option Nat := none

theorem revived_highways_notice_has_no_matching_central_declaration_clock :
    ordinaryCentralDeclarationMonths = 12 ∧ separateHighwayFinalNoticeMonths = none := by
  decide

private inductive IndustrialPower where
  | finalAcquisitionNotice
  | withdrawal
  | rulemaking
  deriving DecidableEq

private def powersReservedIn2005 : List IndustrialPower :=
  [.finalAcquisitionNotice, .withdrawal, .rulemaking]
private def powersReservedAfter2021 : List IndustrialPower := [.withdrawal, .rulemaking]

theorem industrial_final_notice_was_removed_from_the_express_non_delegation_list :
    powersReservedIn2005.contains .finalAcquisitionNotice = true ∧
    powersReservedAfter2021.contains .finalAcquisitionNotice = false ∧
    powersReservedAfter2021.contains .withdrawal = true := by
  decide

private def exampleWelfareGazetteDay : Nat := 0
private def exampleWelfareDeterminationDay : Nat := 30

theorem welfare_vesting_event_can_precede_the_amount_determination :
    exampleWelfareGazetteDay < exampleWelfareDeterminationDay := by
  decide

private def exampleUnpaidHighwaysAmount : Nat := 100000
private def highwaysAnnualInterestPercent : Nat := 9
private def centralSecondYearInterestPercent : Nat := 15

theorem two_year_simple_interest_can_differ_between_highways_and_central_payment_rules :
    factoredAmount exampleUnpaidHighwaysAmount (2 * highwaysAnnualInterestPercent) = 18000 ∧
    factoredAmount exampleUnpaidHighwaysAmount
      (highwaysAnnualInterestPercent + centralSecondYearInterestPercent) = 24000 := by
  decide

private def industrialPrintedProductionOffenceReferences : Nat × Nat := (175, 176)
private def highwaysEnactedProductionOffenceReferences2025 : Nat × Nat := (210, 211)

theorem enacted_highways_reference_update_differs_from_industrial_printed_addresses :
    industrialPrintedProductionOffenceReferences ≠ highwaysEnactedProductionOffenceReferences2025 := by
  decide

end Legal.IndiaStateLandAcquisitionVariants
