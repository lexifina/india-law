import LegalProofs.History

set_option autoImplicit false

namespace Legal.IndiaRailwayAdministration

-- Publication comparisons use YYYYMMDD ordering.
private def refundAmendmentStatedStart : Nat := 20260116
private def refundAmendmentDigitalGazetteDate : Nat := 20260117

theorem the_refund_amendment_states_a_start_before_the_electronic_gazette_date :
    refundAmendmentStatedStart < refundAmendmentDigitalGazetteDate := by
  decide

private def ordinaryConfirmedRefundHours : Nat := 4
private def sleeperConfirmedRefundHours : Nat := 8

theorem the_generic_help_cutoff_and_sleeper_cutoff_differ_at_six_hours :
    ordinaryConfirmedRefundHours ≤ 6 ∧ 6 < sleeperConfirmedRefundHours := by
  decide

private def marchAnnouncedWindows : List Nat := [72, 24, 8]
private def irctcGeneralWindows : List Nat := [48, 12, 4]

theorem the_march_refund_announcement_and_general_guide_show_different_windows :
    marchAnnouncedWindows ≠ irctcGeneralWindows ∧
    marchAnnouncedWindows.length = irctcGeneralWindows.length := by
  decide

private def generalAnnouncementRequiresTdr : Bool := false

private def lateTrainRuleRequiresTdr (delayHours : Nat) (isETicket travelled : Bool) : Bool :=
  decide (3 < delayHours) && isETicket && !travelled

theorem the_late_train_guide_requires_a_tdr_under_the_broad_announcement :
    lateTrainRuleRequiresTdr 4 true false ≠ generalAnnouncementRequiresTdr := by
  decide

private def submissionIsAllowed (cancelled tdrFiled : Bool) : Bool :=
  cancelled || tdrFiled

private def literalRefundDenial (cancelled tdrFiled : Bool) : Bool :=
  !cancelled || !tdrFiled

theorem cancelling_without_a_separate_tdr_can_match_the_provisos_denial :
    submissionIsAllowed true false = true ∧ literalRefundDenial true false = true := by
  exact ⟨rfl, rfl⟩

private inductive PaymentLabel where
  | fine
  | penalty
  deriving DecidableEq

private def cleanlinessCollectionLabel : PaymentLabel := .fine
private def revisedInitialChargeLabel : PaymentLabel := .penalty
private def revisedCourtChargeLabel : PaymentLabel := .fine

theorem the_cleanliness_collection_rule_still_names_the_court_charge_label :
    cleanlinessCollectionLabel ≠ revisedInitialChargeLabel ∧
    cleanlinessCollectionLabel = revisedCourtChargeLabel := by
  decide

private inductive ClaimJurisdiction where
  | goodsAndPassengerClaims
  | untowardIncidents
  | rates
  deriving BEq

private def rctJurisdiction : List ClaimJurisdiction :=
  [.goodsAndPassengerClaims, .untowardIncidents, .rates]
private def civilCourtBar : List ClaimJurisdiction :=
  [.goodsAndPassengerClaims, .untowardIncidents, .rates]
private def section16ApplicationJurisdiction : List ClaimJurisdiction :=
  [.goodsAndPassengerClaims, .untowardIncidents]

theorem the_rates_class_enters_jurisdiction_and_the_bar_but_not_section16 :
    rctJurisdiction.contains .rates = true ∧
    civilCourtBar.contains .rates = true ∧
    section16ApplicationJurisdiction.contains .rates = false := by
  exact ⟨rfl, rfl, rfl⟩

private def goodsWaitingNoticeCitation : Nat × String := (1890, "78B")
private def claimsDocumentNoticeCitation : Nat × String := (1989, "106")

theorem the_goods_waiting_clause_and_document_rule_name_different_notices :
    goodsWaitingNoticeCitation ≠ claimsDocumentNoticeCitation := by
  decide

private inductive RefundKind where
  | passengerFare
  | goodsFreight
  deriving BEq

private def rule7RefundChecklist : List RefundKind := [.passengerFare, .goodsFreight]
private def section106RefundNotice : List RefundKind := [.goodsFreight]

theorem the_document_checklist_includes_passenger_fare_but_section106_does_not :
    rule7RefundChecklist.contains .passengerFare = true ∧
    section106RefundNotice.contains .passengerFare = false := by
  exact ⟨rfl, rfl⟩

private inductive FilingMethod where
  | inPerson
  | registeredPost
  | electronicMail
  deriving BEq

private def rule5ElectronicReceipt : List FilingMethod := [.registeredPost, .electronicMail]
private def rule11EndorsementText : List FilingMethod := [.inPerson, .registeredPost]

theorem the_email_receipt_is_named_in_rule5_but_not_in_rule11 :
    rule5ElectronicReceipt.contains .electronicMail = true ∧
    rule11EndorsementText.contains .electronicMail = false := by
  exact ⟨rfl, rfl⟩

private inductive RegulationsIssuer where
  | ratesTribunal
  | claimsTribunal
  deriving DecidableEq

private def definedRegulationsIssuer : RegulationsIssuer := .ratesTribunal
private def empoweredRegulationsIssuer : RegulationsIssuer := .claimsTribunal

theorem the_definition_of_regulations_still_names_the_old_railway_tribunal :
    definedRegulationsIssuer ≠ empoweredRegulationsIssuer := by
  decide

private def claimsEvidenceCitations : Nat × Nat × Nat := (1872, 123, 124)
private def currentEvidenceCitations : Nat × Nat × Nat := (2023, 129, 130)

theorem the_public_record_provision_still_names_the_old_evidence_addresses :
    claimsEvidenceCitations ≠ currentEvidenceCitations := by
  decide

private def oldLegalServiceMinimumYears : Nat := 3
private def newViceChairLegalServiceRankSatisfied : Bool := true

theorem the_new_vice_chair_route_can_miss_the_old_judicial_member_duration :
    newViceChairLegalServiceRankSatisfied = true ∧
    ¬ (oldLegalServiceMinimumYears ≤ 2) := by
  decide

end Legal.IndiaRailwayAdministration
