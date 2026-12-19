import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaBankNominationAndDeceasedClaims

-- Section 45ZA(1B) and rule 2(16).
private def maximumDepositNominees : Nat := 4
private def filedShares : List Nat := [20, 20, 20, 20, 20]
private def namesRecognizedUnderRule : Nat := 4

private def meetsCountAndWholeDepositRequirements (shares : List Nat) : Prop :=
  shares.length ≤ maximumDepositNominees ∧ shares.sum = 100

theorem recognizing_first_four_cannot_validate_five_equal_shares :
    ¬ meetsCountAndWholeDepositRequirements filedShares ∧
    (filedShares.take namesRecognizedUnderRule).length = 4 ∧
    (filedShares.take namesRecognizedUnderRule).sum = 80 ∧
    ¬ meetsCountAndWholeDepositRequirements (filedShares.take namesRecognizedUnderRule) := by
  unfold meetsCountAndWholeDepositRequirements
  decide

-- Sections 45ZE(1), 45ZE(2), and 45ZG(1), and rule 4(1).
private def jointSignaturesRequired : Bool := true
private def jointHirers : Nat := 2
private def deathsOfJointHirers : Nat := 1
private def lockerSubsectionsInSuccessivePriorityRule : List Nat := [1]
private def prescribedSuccessiveModeAppliesToJointHire : Bool := true

theorem joint_signature_locker_route_differs_from_the_prescribed_successive_mode :
    jointSignaturesRequired = true ∧
    0 < deathsOfJointHirers ∧ deathsOfJointHirers < jointHirers ∧
    lockerSubsectionsInSuccessivePriorityRule.contains 2 = false ∧
    prescribedSuccessiveModeAppliesToJointHire = true := by
  decide

-- Days are relative to the depositor's death. No payment was made before the first nominee died.
private def depositorDeathDay : Nat := 0
private def firstNomineeDeathDay : Nat := 3
private def proposedPaymentDay : Nat := 7
private def successorPaymentCutoffInSection45ZG : Option Nat := none

theorem first_nominee_can_survive_depositor_and_die_before_any_payment :
    depositorDeathDay < firstNomineeDeathDay ∧
    firstNomineeDeathDay < proposedPaymentDay ∧
    successorPaymentCutoffInSection45ZG = none := by
  decide

-- Rule 2(12) names filing, including an acknowledgement field before recording.
-- RBI paragraphs 273 to 276 address conformity and rejection.
private def formAcknowledgesFiling (received : Bool) : Bool := received
private def rbiAcknowledgementAfterVerification (received conforming : Bool) : Bool :=
  received && conforming

theorem filing_can_be_acknowledgeable_without_verified_registration :
    formAcknowledgesFiling true = true ∧
    rbiAcknowledgementAfterVerification true false = false := by
  decide

-- Amounts are in rupees. Only the lapsed allotment is deemed un-nominated.
private def exampleDeposit : Nat := 2000000
private def exampleLapsedSharePercent : Nat := 25
private def ordinaryCommercialThreshold : Nat := 1500000

theorem comparing_lapsed_share_or_whole_deposit_can_change_the_claim_route :
    exampleDeposit * exampleLapsedSharePercent / 100 = 500000 ∧
    exampleDeposit * exampleLapsedSharePercent / 100 < ordinaryCommercialThreshold ∧
    ordinaryCommercialThreshold < exampleDeposit := by
  decide

private def withinOpeningDepositThreshold (amount limit : Nat) : Prop := amount < limit
private def withinUpToDepositThreshold (amount limit : Nat) : Prop := amount ≤ limit

theorem a_deposit_at_the_limit_fails_the_opening_test_but_meets_up_to :
    ∀ limit : Nat, ¬ withinOpeningDepositThreshold limit limit ∧
      withinUpToDepositThreshold limit limit ∧ ¬ limit < limit := by
  intro limit
  exact ⟨Nat.lt_irrefl limit, Nat.le_refl limit, Nat.lt_irrefl limit⟩

private def simplifiedLockerText
    (noDispute noNomination noSurvivorMandate noWill : Bool) : Bool :=
  noDispute && (noNomination || noSurvivorMandate || noWill)

theorem simplified_locker_wording_can_admit_an_undisputed_will_case :
    simplifiedLockerText true true false false = true ∧
    simplifiedLockerText true false false true = true := by
  decide

-- Annex references are represented by their numbers within the applicable RBI direction.
private def ruralDepositDisclaimerAnnex : Nat := 9
private def ruralLockerDisclaimerAnnex : Nat := 9
private def ruralTocDisclaimerAnnex : Nat := 8
private def ruralTocAffidavitAnnex : Nat := 9

theorem rural_cooperative_disclaimer_citations_point_to_the_affidavit :
    ruralDepositDisclaimerAnnex = ruralTocAffidavitAnnex ∧
    ruralLockerDisclaimerAnnex = ruralTocAffidavitAnnex ∧
    ruralLockerDisclaimerAnnex ≠ ruralTocDisclaimerAnnex := by
  decide

private def urbanAboveLimitSuretyAnnex : Nat := 8
private def urbanTocDisclaimerAnnex : Nat := 8
private def urbanTocDepositBondAnnex : Nat := 7

theorem urban_cooperative_deposit_surety_citation_points_to_the_disclaimer :
    urbanAboveLimitSuretyAnnex = urbanTocDisclaimerAnnex ∧
    urbanAboveLimitSuretyAnnex ≠ urbanTocDepositBondAnnex := by
  decide

private def urbanLockerInventoryDocumentReference : Nat := 234
private def urbanLockerClaimDocumentList : Nat := 233
private def urbanLockerReleaseSafeguards : Nat := 234

theorem urban_cooperative_inventory_cites_safeguards_in_place_of_claim_document_list :
    urbanLockerInventoryDocumentReference = urbanLockerReleaseSafeguards ∧
    urbanLockerInventoryDocumentReference ≠ urbanLockerClaimDocumentList := by
  decide

private def urbanNominatedSafeCustodyInventoryAnnex : Nat := 10
private def urbanOtherSafeCustodyInventoryAnnex : Nat := 10
private def urbanTocLockerInventoryAnnex : Nat := 10
private def urbanTocSafeCustodyInventoryAnnex : Nat := 11

theorem urban_cooperative_safe_custody_routes_cite_the_locker_inventory :
    urbanNominatedSafeCustodyInventoryAnnex = urbanTocLockerInventoryAnnex ∧
    urbanOtherSafeCustodyInventoryAnnex = urbanTocLockerInventoryAnnex ∧
    urbanOtherSafeCustodyInventoryAnnex ≠ urbanTocSafeCustodyInventoryAnnex := by
  decide

private def urbanLockerIndemnityCitation : Nat := 7
private def urbanTocLockerIndemnityAnnex : Nat := 12

theorem urban_cooperative_locker_indemnity_citation_points_to_the_deposit_bond :
    urbanLockerIndemnityCitation = urbanTocDepositBondAnnex ∧
    urbanLockerIndemnityCitation ≠ urbanTocLockerIndemnityAnnex := by
  decide

private def paymentBankClaimListParagraph : Nat := 224
private def paymentBankCitedEndParagraph : Nat := 288
private def paymentBankLastNumberedParagraph : Nat := 263

theorem payment_bank_document_range_ends_beyond_its_last_paragraph :
    paymentBankClaimListParagraph ≤ paymentBankLastNumberedParagraph ∧
    paymentBankLastNumberedParagraph < paymentBankCitedEndParagraph := by
  decide

-- Calendar days from receipt of all required documents.
private def calendarDaysToProcessAndContact : Nat := 15
private def exampleContactDay : Nat := 14
private def exampleInventoryAndDeliveryDay : Nat := 45

theorem timely_locker_contact_can_precede_delivery_outside_fifteen_days :
    exampleContactDay ≤ calendarDaysToProcessAndContact ∧
    calendarDaysToProcessAndContact < exampleInventoryAndDeliveryDay := by
  decide

private inductive Branch where
  | concerned
  | other
  deriving DecidableEq

private def onlineVerificationBranchesUnderRBI : List Branch := [.concerned, .other]
private def onlineVerificationBranchesUnderPortalWording : List Branch := [.concerned]

theorem online_original_verification_at_another_branch_has_different_textual_treatment :
    onlineVerificationBranchesUnderRBI.contains .other = true ∧
    onlineVerificationBranchesUnderPortalWording.contains .other = false := by
  decide

private def bankMissingPersonPolicyThreshold : Nat := 100000
private def defaultRBIMissingPersonThreshold : Nat := 100000
private def exampleMissingPersonClaimAmount : Nat := 100000

theorem exact_missing_person_cutoff_meets_bank_policy_but_fails_rbi_default :
    exampleMissingPersonClaimAmount ≤ bankMissingPersonPolicyThreshold ∧
    ¬ exampleMissingPersonClaimAmount < defaultRBIMissingPersonThreshold := by
  decide

private def claimInvolvesAnUndisputedWillCoveringLocker : Bool := true
private def bankAffidavitFormDeclaresIntestacy : Bool := true

theorem bank_lockers_affidavit_cannot_truthfully_declare_intestacy_for_the_example_will :
    claimInvolvesAnUndisputedWillCoveringLocker = true ∧
    bankAffidavitFormDeclaresIntestacy = true ∧
    (not claimInvolvesAnUndisputedWillCoveringLocker) ≠ bankAffidavitFormDeclaresIntestacy := by
  decide

end Legal.IndiaBankNominationAndDeceasedClaims
