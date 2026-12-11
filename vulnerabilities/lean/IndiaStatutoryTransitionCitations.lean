/-
  STATUTORY-TRANSITION-CITATIONS-AUDIT.md records the Gazette readings and premises.
  Dates use YYYYMMDD. These theorems compare the modeled statutory facts.
-/

namespace IndiaStatutoryTransitionCitations

def assamNoticeCitationYear : Nat := 2013
def assamPrincipalActYear : Nat := 2012
def assamAmendmentActYear : Nat := 2013

theorem assam_cancellation_notice_uses_the_amending_act_year :
    assamNoticeCitationYear = assamAmendmentActYear ∧ assamNoticeCitationYear ≠ assamPrincipalActYear := by
  decide

def assamRegistrationPrintedDay : Nat := 32
def maximumDayInMay : Nat := 31

theorem assam_registration_date_exceeds_the_length_of_may :
    maximumDayInMay < assamRegistrationPrintedDay := by
  decide

def assamPrintedLiquidatorSection : Nat := 95
def assamAppointmentSection : Nat := 95
def assamCancellationSection : Nat := 94

theorem assam_abbreviated_notice_names_the_liquidator_appointment_section :
    assamPrintedLiquidatorSection = assamAppointmentSection ∧
      assamPrintedLiquidatorSection ≠ assamCancellationSection := by
  decide

def assamCancellationPublicationDay : Nat := 20250402
def assamClaimsWindowStart : Nat := 20250402
def assamAppealWindowStart : Nat := 20250402
def assamNoticeClaimMonths : Nat := 2
def assamActAppealMonths : Nat := 2

theorem assam_liquidation_claims_and_appeals_use_the_publication_date :
    assamClaimsWindowStart = assamCancellationPublicationDay ∧
      assamAppealWindowStart = assamCancellationPublicationDay ∧
      assamNoticeClaimMonths = assamActAppealMonths := by
  decide

def tnSpecialMagistrateOrderDay : Nat := 20240625
def bnssProceduralCommencementDay : Nat := 20240701
def tnSpecialMagistrateGazetteDay : Nat := 20240710
def tnNoticeUsesSpecialMagistrateAppointment : Bool := true

def bnssGeneralAppointmentSaving (inForce special : Bool) : Bool := inForce && !special

theorem tn_special_magistrate_notice_straddles_commencement_and_meets_the_exception :
    tnSpecialMagistrateOrderDay < bnssProceduralCommencementDay ∧
      bnssProceduralCommencementDay < tnSpecialMagistrateGazetteDay ∧
      bnssGeneralAppointmentSaving true tnNoticeUsesSpecialMagistrateAppointment = false := by
  decide

def epfLegacyRepealStartDay : Nat := 20251121
def epfReplacementSchemePublicationDay : Nat := 20260701
def epfInvestmentAmendmentPublicationDay : Nat := 20260909
def epfInvestmentAmendmentCitedSection : Nat := 17
def epfLegacyExemptionSection : Nat := 17

theorem epf_investment_notice_cites_the_former_exemption_after_the_transitions :
    epfLegacyRepealStartDay < epfReplacementSchemePublicationDay ∧
      epfReplacementSchemePublicationDay < epfInvestmentAmendmentPublicationDay ∧
      epfInvestmentAmendmentCitedSection = epfLegacyExemptionSection := by
  decide

def socialSecurityEarlyEpsCommencementDay : Nat := 20230503
def socialSecurityMainCommencementDay : Nat := 20251121
def socialSecurityCommencementCorrectionDay : Nat := 20251220
def socialSecurityEarlierRepealSerial : Nat := 6
def socialSecurityRepealSerialExcludedFromRepeatedCommencement : Nat := 6

theorem social_security_correction_accounts_for_the_earlier_partial_repeal :
    socialSecurityEarlyEpsCommencementDay < socialSecurityMainCommencementDay ∧
      socialSecurityMainCommencementDay < socialSecurityCommencementCorrectionDay ∧
      socialSecurityEarlierRepealSerial = socialSecurityRepealSerialExcludedFromRepeatedCommencement := by
  decide

def portsReplacementEnactmentDay : Nat := 20250821
def tamilHarbourCraftNoticePublicationDay : Nat := 20260211
def portsReplacementEffectiveDay : Nat := 20260401

theorem tamil_harbour_craft_notice_precedes_the_ports_acts_replacement :
    portsReplacementEnactmentDay < tamilHarbourCraftNoticePublicationDay ∧
      tamilHarbourCraftNoticePublicationDay < portsReplacementEffectiveDay := by
  decide

def portsRuleSaving (madeUnderFormerAct replacementMade : Bool) : Bool :=
  madeUnderFormerAct && !replacementMade

theorem ports_rule_saving_tests_prior_authority_and_replacement :
    portsRuleSaving true false = true ∧
      portsRuleSaving false false = false ∧ portsRuleSaving true true = false := by
  decide

def insuranceRegistrationBeforeAmendment : String := "42D(1)"
def insuranceRegistrationAfterAmendment : String := "42D(1)"
def insuranceCertificateCitations : List String := ["42D(1)", "42D(1)"]

theorem both_current_insurance_certificate_forms_use_the_registration_locator :
    insuranceRegistrationBeforeAmendment = insuranceRegistrationAfterAmendment ∧
      insuranceCertificateCitations = [insuranceRegistrationAfterAmendment, insuranceRegistrationAfterAmendment] := by
  decide

def historicalGazetteExtractedYears : List Nat := [1009, 1055, 1958, 1855]
def historicalGazetteImageYears : List Nat := [1899, 1955, 1955, 1955]

theorem four_historical_extracts_disagree_with_the_gazette_images :
    historicalGazetteExtractedYears.length = 4 ∧
      historicalGazetteImageYears = [1899, 1955, 1955, 1955] ∧
      (historicalGazetteExtractedYears.zip historicalGazetteImageYears).all
        (fun years => years.1 != years.2) = true := by
  decide

def bankingMoratoriumGazetteDay : Nat := 19610607
def bankingShortTitleChangeDay : Nat := 19660301
def bankingMoratoriumPrintedTitle : String := "Banking Companies Act"
def bankingTitleBeforeChange : String := "Banking Companies Act"

theorem old_banking_moratorium_citation_matches_the_title_before_renaming :
    bankingMoratoriumGazetteDay < bankingShortTitleChangeDay ∧
      bankingMoratoriumPrintedTitle = bankingTitleBeforeChange := by
  decide

def pmlaModeledNonBankConditionsHold
    (privacyAndSecuritySatisfied centreNotified : Bool) : Bool :=
  privacyAndSecuritySatisfied && centreNotified

theorem pmla_non_bank_authentication_requires_the_two_statutory_conditions :
    pmlaModeledNonBankConditionsHold true true = true ∧
      pmlaModeledNonBankConditionsHold true false = false ∧
      pmlaModeledNonBankConditionsHold false true = false := by
  decide

def bengaluruWardOrderSubsection : Nat := 3
def bengaluruReservationRotationSubsection : Nat := 4
def bengaluruMarchNoticeSubsections : List Nat := [3, 4]

theorem bengaluru_ward_notice_invokes_the_order_and_reservation_provisions :
    bengaluruWardOrderSubsection < bengaluruReservationRotationSubsection ∧
      bengaluruMarchNoticeSubsections = [bengaluruWardOrderSubsection, bengaluruReservationRotationSubsection] := by
  decide

end IndiaStatutoryTransitionCitations
