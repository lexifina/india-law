/-
  TWO-QUEUE-GAZETTE-AUTHORITY-AUDIT.md states the source readings for these
  comparisons. Calendar labels are encoded as YYYYMMDD.
-/

namespace IndiaTwoQueueGazetteAuthorities

def printedTnGstRecitalActNumbers : List Nat := [12, 12]
def tnGstActNumber : Nat := 19

theorem tamil_nadu_gst_recitals_print_the_central_act_number :
    printedTnGstRecitalActNumbers = [12, 12] ∧
      printedTnGstRecitalActNumbers.all (fun number => number != tnGstActNumber) = true := by
  decide

def goaReferralOrderDate : Nat := 20020822
def industrialDisputesRepealDay : Nat := 20251121
def goaAwardPublicationDate : Nat := 20261119

theorem goa_award_publication_follows_repeal_but_quoted_referral_precedes_it :
    goaReferralOrderDate < industrialDisputesRepealDay ∧
      industrialDisputesRepealDay < goaAwardPublicationDate := by
  decide

def wovenSacksEarlierCommencement : Nat := 20260106
def wovenSacksExtensionPublication : Nat := 20260105
def wovenSacksRevisedCommencement : Nat := 20261006

theorem woven_sacks_extension_was_published_before_the_prior_start :
    wovenSacksExtensionPublication < wovenSacksEarlierCommencement ∧
      wovenSacksEarlierCommencement < wovenSacksRevisedCommencement := by
  decide

def streetControlWithdrawalSubsection : Nat := 2
def amendedDirectorApprovalSubsection : Nat := 5
def printedChennaiCancellationLocator : Nat := 2

theorem chennai_withdrawal_cancellation_uses_a_different_limb_from_director_approval :
    printedChennaiCancellationLocator = streetControlWithdrawalSubsection ∧
      printedChennaiCancellationLocator ≠ amendedDirectorApprovalSubsection := by
  decide

inductive EnvironmentPower where
  | directions
  | constituteAuthority
  | rules
  deriving DecidableEq

def excludedEnvironmentDelegations : List EnvironmentPower := [.constituteAuthority, .rules]

theorem environment_act_reserves_authority_constitution_and_rules_from_delegation :
    excludedEnvironmentDelegations.contains .constituteAuthority = true ∧
      excludedEnvironmentDelegations.contains .rules = true ∧
      excludedEnvironmentDelegations.contains .directions = false := by
  decide

def exciseCommitteeSecondNoticeExtractedLocator : String := "18"
def exciseCommitteeSecondNoticePrintedLocator : String := "1B"
def exciseCommitteeActLocator : String := "1B"

theorem second_excise_committee_notice_matches_the_act_in_the_image :
    exciseCommitteeSecondNoticePrintedLocator = exciseCommitteeActLocator ∧
      exciseCommitteeSecondNoticePrintedLocator ≠ exciseCommitteeSecondNoticeExtractedLocator := by
  decide

def representationActNumber : Nat := 43
def coochBeharPollingNoticeActNumbers : List Nat := [43, 48, 48]

theorem two_cooch_behar_notices_print_an_act_number_different_from_the_first :
    coochBeharPollingNoticeActNumbers = [representationActNumber, 48, 48] ∧
      (coochBeharPollingNoticeActNumbers.filter (fun number => number != representationActNumber)).length = 2 := by
  decide

inductive DrawPeriod where
  | weekly
  | monthly
  deriving DecidableEq

def maharashtraMonthlyHeadings : Nat := 22
def maharashtraMonthlyHeadingPeriod : DrawPeriod := .monthly
def maharashtraMonthlyRecitalPeriod : DrawPeriod := .weekly

theorem monthly_draw_headings_and_recital_periods_differ :
    maharashtraMonthlyHeadings = 22 ∧
      maharashtraMonthlyHeadingPeriod ≠ maharashtraMonthlyRecitalPeriod := by
  decide

def reviewedLotteryDrawResults : Nat := 583
def lotteryFullStandardCitations : Nat := 581
def lotteryWrongNumberAndMonth : Nat := 1
def lotteryOmittedYear : Nat := 1
def lotteryRulesGazetteDate : Nat := 20001018
def lotteryTejaswiniRecitalDate : Nat := 20001118

theorem lottery_result_citation_variants_account_for_the_reviewed_draws :
    lotteryFullStandardCitations + lotteryWrongNumberAndMonth + lotteryOmittedYear =
      reviewedLotteryDrawResults ∧ lotteryTejaswiniRecitalDate ≠ lotteryRulesGazetteDate := by
  decide

def sezIcdHindiDeemedDate : Nat := 20261113
def sezIcdEnglishDeemedDate : Nat := 20261110
def sezIcdGazetteMasthead : Nat := 20261111

theorem sez_customs_station_deeming_dates_differ_between_languages :
    sezIcdEnglishDeemedDate < sezIcdGazetteMasthead ∧
      sezIcdGazetteMasthead < sezIcdHindiDeemedDate := by
  decide

def sez609ActualDate : Nat := 20260709
def sezFifthAmendmentNoteDateFor609 : Nat := 20261015
def sezFourthAmendmentNumber : Nat := 895

theorem sez_fifth_amendment_note_gives_the_wrong_date_for_609 :
    sez609ActualDate ≠ sezFifthAmendmentNoteDateFor609 ∧ sezFourthAmendmentNumber ≠ 609 := by
  decide

def sezFourthNoteNumber : Option Nat := none
def sezFourthNoteDate : Option Nat := none
def sezFourthCorrigendumCorrectsNote : Bool := false

theorem fourth_sez_amendment_places_no_number_or_date_in_the_note :
    sezFourthNoteNumber = none ∧ sezFourthNoteDate = none ∧
      sezFourthCorrigendumCorrectsNote = false := by
  decide

def foreignTradeActIdentifier : Nat × Nat := (22, 1992)
def sez2010PrintedForeignTradeActIdentifier : Nat × Nat := (28, 2005)
def sezPrincipalActIdentifier : Nat × Nat := (28, 2005)

theorem two_2010_sez_notices_pair_the_foreign_trade_title_with_the_sez_number :
    sez2010PrintedForeignTradeActIdentifier = sezPrincipalActIdentifier ∧
      sez2010PrintedForeignTradeActIdentifier ≠ foreignTradeActIdentifier := by
  decide

def ilandhaikulamSnapshotDate : Nat := 20050430
def sezActEnactmentDate : Nat := 20050623
def ilandhaikulamPublishedDate : Nat := 20080430

theorem ilandhaikulam_notice_postdates_its_act_despite_the_snapshot_date :
    ilandhaikulamSnapshotDate < sezActEnactmentDate ∧
      sezActEnactmentDate < ilandhaikulamPublishedDate := by
  decide

def telanganaMayCourtVolumeDate : Nat := 20220517
def telanganaJuneCourtStart : Nat := 20220602
def telanganaMayCourtEffectNeedsOfficer : Bool := true

theorem telangana_may_court_volume_does_not_supply_the_later_start_day :
    telanganaMayCourtVolumeDate < telanganaJuneCourtStart ∧
      telanganaMayCourtEffectNeedsOfficer = true := by
  decide

def telanganaCivilAmendmentAppointedDay : Nat := 20240901
def telanganaCivilAmendmentSnapshotStart : Nat := 20240920

theorem telangana_commencement_order_appoints_a_day_before_the_snapshot_start :
    telanganaCivilAmendmentAppointedDay < telanganaCivilAmendmentSnapshotStart := by
  decide

def cheriyalPrintedTerritoryColumn : Nat := 3
def cheriyalActualTerritoryColumn : Nat := 4

theorem cheriyal_notice_points_to_the_location_column_for_territory :
    cheriyalPrintedTerritoryColumn ≠ cheriyalActualTerritoryColumn := by
  decide

def telanganaSameSeatSatisfiesDifferentSeat (sameSeat : Bool) : Bool :=
  !sameSeat

theorem shared_court_seat_fails_the_different_seat_condition :
    telanganaSameSeatSatisfiesDifferentSeat true = false ∧
      telanganaSameSeatSatisfiesDifferentSeat false = true := by
  decide

def khammamGazetteMasthead : Nat := 20220601
def khammamPrintedOrderDate : Nat := 20220707

theorem khammam_printed_order_date_follows_the_gazette_masthead :
    khammamGazetteMasthead < khammamPrintedOrderDate := by
  decide

def telanganaAdaptationOrderSigned : Nat := 20141206
def telanganaAdaptationEffectiveDay : Nat := 20150101
def telanganaPredecessorCitationDay : Nat := 20141115

theorem telangana_predecessor_title_can_precede_effective_adaptation :
    telanganaPredecessorCitationDay < telanganaAdaptationOrderSigned ∧
      telanganaAdaptationOrderSigned < telanganaAdaptationEffectiveDay := by
  decide

inductive CourtRoute where
  | subordinateCourt
  | districtCourt
  deriving DecidableEq

def tamilNaduDefaultMunsifAppeal : CourtRoute := .subordinateCourt
def tamilNaduDefaultSubordinateAppeal : CourtRoute := .districtCourt
def jayankondamSpecificMunsifAppeal : CourtRoute := .subordinateCourt

theorem jayankondam_munsif_notification_designates_the_subordinate_route :
    jayankondamSpecificMunsifAppeal = tamilNaduDefaultMunsifAppeal ∧
      jayankondamSpecificMunsifAppeal ≠ tamilNaduDefaultSubordinateAppeal := by
  decide

def assamAmendingActSections : List String := ["1", "2"]
def assamInsertedPrincipalSection : String := "130A"
def assamRepeatedAmendingActLocator : String := "130A"

theorem assam_repeated_citation_assigns_a_principal_section_to_the_amending_act :
    assamRepeatedAmendingActLocator = assamInsertedPrincipalSection ∧
      assamAmendingActSections.contains assamRepeatedAmendingActLocator = false := by
  decide

def assamLiquidationProceedingEntity : String := "Sunrise"
def assamPrintedCancellationEntity : String := "Tripti"

theorem assam_liquidation_order_switches_the_named_society :
    assamLiquidationProceedingEntity ≠ assamPrintedCancellationEntity := by
  decide

def assamDissolutionOperativeUnderSix (appealTimely periodElapsed : Bool) : Bool :=
  appealTimely && periodElapsed

def assamDissolutionOperativeUnderSeven (appealTimely confirmationCommunicated : Bool) : Bool :=
  appealTimely && confirmationCommunicated

theorem assam_two_subsections_conflict_for_a_timely_unconfirmed_appeal :
    assamDissolutionOperativeUnderSix true true = true ∧
      assamDissolutionOperativeUnderSeven true false = false := by
  decide

inductive ElectionKind where
  | generalElection
  | byeElection
  deriving DecidableEq

def punjab209OrderElectionKind : ElectionKind := .byeElection
def punjab209StatutoryElectionKind : ElectionKind := .generalElection

theorem punjab_bye_election_order_cites_the_general_election_limb :
    punjab209OrderElectionKind ≠ punjab209StatutoryElectionKind := by
  decide

def punjabFinalPunctuationReplacement : String × String := (".", ".")
def punjabDraftPunctuationReplacement : String × String := (".", ":")
def punjabFinalAddsProviso : Bool := true

theorem punjab_final_punctuation_replacement_is_a_no_op :
    punjabFinalPunctuationReplacement.1 = punjabFinalPunctuationReplacement.2 ∧
      punjabDraftPunctuationReplacement.1 ≠ punjabDraftPunctuationReplacement.2 ∧
      punjabFinalAddsProviso = true := by
  decide

inductive PunjabRecordOfficer where
  | panchayatSecretary
  | panchayatDevelopmentSecretary
  deriving DecidableEq

def punjabHouseRegisterStatutoryOfficer : PunjabRecordOfficer := .panchayatSecretary
def punjabNewRecordCustodian : PunjabRecordOfficer := .panchayatDevelopmentSecretary

theorem punjab_house_register_provision_names_the_earlier_officer :
    punjabHouseRegisterStatutoryOfficer ≠ punjabNewRecordCustodian := by
  decide

def punjab2018SarpanchReservationRefs : List Nat := [3, 5]
def punjabOtherLocalBodiesReservationRule : Nat := 5
def punjab2024SarpanchRuleRetainsReference : Bool := false

theorem punjab_2018_sarpanch_rule_cited_a_different_body_rule_until_replacement :
    punjab2018SarpanchReservationRefs.contains punjabOtherLocalBodiesReservationRule = true ∧
      punjab2024SarpanchRuleRetainsReference = false := by
  decide

end IndiaTwoQueueGazetteAuthorities
