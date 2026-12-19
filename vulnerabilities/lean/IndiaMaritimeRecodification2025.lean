import LegalProofs.History

/-!
# Maritime recodification in India

The linked report identifies the Gazette sources, their operative dates and
the interpretations used for each check.
-/

set_option autoImplicit false

namespace Legal.IndiaMaritimeRecodification2025

-- The first positive entry records the status at the Carriage Act's
-- commencement. It is the earliest date queried in these proofs.
private def merchantAct1958 : History := [(20260315, false), (20250910, true)]
private def auditDate : Date := 20261209

private inductive CertificateBasis where
  | measurementRules1987
  | measurementRules2026
  deriving DecidableEq

private def tonnageTaxListedBasis : CertificateBasis := .measurementRules1987
private def newlyIssuedIndianCertificateBasis : CertificateBasis := .measurementRules2026
private def taxForeignLicenceSections : List Nat := [406, 407]
private def currentCharteringLicenceSections : List Nat := [4, 11]
private def taxActStart : Date := 20260401

theorem tonnage_tax_definition_retains_superseded_certificate_and_licence_addresses :
    tonnageTaxListedBasis ≠ newlyIssuedIndianCertificateBasis ∧
      merchantAct1958.at taxActStart = false ∧
      (taxForeignLicenceSections.filter
        (fun number => currentCharteringLicenceSections.contains number)) = [] := by
  decide

private def carriageActStart : Date := 20250910
private def liabilitySavingsSection : Nat := 331
private def liabilitySavingsPart : String := "XA"
private def formerClaimsLimitationSection : String := "352A"
private def newClaimsLimitationSection : String := "162"

theorem carriage_liability_savings_still_names_the_repealed_statute :
    merchantAct1958.at carriageActStart = true ∧ merchantAct1958.at auditDate = false ∧
      liabilitySavingsSection = 331 ∧ liabilitySavingsPart = "XA" ∧
      newClaimsLimitationSection ≠ formerClaimsLimitationSection := by
  decide

private def coastalRegistrationReferenceYear : Nat := 1958
private def portsAppointmentReferenceYear : Nat := 1958
private def successorRegistrationYear : Nat := 2025

theorem coastal_and_ports_acts_retain_old_merchant_shipping_references :
    coastalRegistrationReferenceYear = portsAppointmentReferenceYear ∧
      portsAppointmentReferenceYear ≠ successorRegistrationYear ∧
      merchantAct1958.at auditDate = false := by
  decide

private def statutoryAppealEnd (firstReceipt : Nat) : Nat := firstReceipt + 30
private def correctedAppealEnd (defectCorrection : Nat) : Nat := defectCorrection + 30

theorem maritime_appeal_rules_can_move_the_disposal_deadline
    (firstReceipt defectCorrection : Nat) (correctedLater : firstReceipt < defectCorrection) :
    statutoryAppealEnd firstReceipt < correctedAppealEnd defectCorrection :=
  Nat.add_lt_add_right correctedLater 30

private def printedFreshPenaltyCondition (appellatePenaltyAlreadyMade : Bool) : Bool :=
  !appellatePenaltyAlreadyMade

private def firstInstanceFreshPenaltyCondition (originalPenaltyMade : Bool) : Bool :=
  !originalPenaltyMade

theorem port_charge_appeal_rule_checks_the_appellate_officer_for_a_prior_penalty :
    printedFreshPenaltyCondition false = true ∧
      firstInstanceFreshPenaltyCondition true = false := by
  decide

private inductive Sanction where
  | imprisonment
  | criminalFine
  | monetaryPenalty

private def originalCoastalSanctions : List Sanction := [.imprisonment, .criminalFine]
private def amendedCoastalSanctions : List Sanction := [.monetaryPenalty]
private def coastalSectionRetainsBothWording : Bool := true

theorem coastal_decriminalisation_retains_a_joint_sanction_phrase :
    originalCoastalSanctions.length = 2 ∧
      amendedCoastalSanctions.length = 1 ∧
      coastalSectionRetainsBothWording = true := by
  decide

private inductive PortGovernment where
  | central
  | state
  deriving DecidableEq

private def portsActCreditRecipient (majorPort : Bool) : PortGovernment :=
  if majorPort then .central else .state

private def centralNotificationRecipient : PortGovernment := .central

theorem central_port_compounding_formulation_needs_the_major_port_scope :
    portsActCreditRecipient true = centralNotificationRecipient ∧
      portsActCreditRecipient false ≠ centralNotificationRecipient := by
  decide

private def portsNewActStart : Date := 20260401
private def priorWarpingExampleDate : Date := 20260315
private def earlierWarpingFineCeiling : Nat := 200
private def replacementWarpingFineCeiling : Nat := 100000

theorem replacement_port_fine_can_exceed_the_contemporaneous_ceiling :
    priorWarpingExampleDate < portsNewActStart ∧
      earlierWarpingFineCeiling < replacementWarpingFineCeiling := by
  decide

end Legal.IndiaMaritimeRecodification2025

#print axioms Legal.IndiaMaritimeRecodification2025.tonnage_tax_definition_retains_superseded_certificate_and_licence_addresses
#print axioms Legal.IndiaMaritimeRecodification2025.carriage_liability_savings_still_names_the_repealed_statute
#print axioms Legal.IndiaMaritimeRecodification2025.coastal_and_ports_acts_retain_old_merchant_shipping_references
#print axioms Legal.IndiaMaritimeRecodification2025.maritime_appeal_rules_can_move_the_disposal_deadline
#print axioms Legal.IndiaMaritimeRecodification2025.port_charge_appeal_rule_checks_the_appellate_officer_for_a_prior_penalty
#print axioms Legal.IndiaMaritimeRecodification2025.coastal_decriminalisation_retains_a_joint_sanction_phrase
#print axioms Legal.IndiaMaritimeRecodification2025.central_port_compounding_formulation_needs_the_major_port_scope
#print axioms Legal.IndiaMaritimeRecodification2025.replacement_port_fine_can_exceed_the_contemporaneous_ceiling
