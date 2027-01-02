/- Source readings and examples for PLANNING-AUTHORITY-AUDIT.md. -/

namespace IndiaPlanningAuthorities

private def bargarhAppointedJulyDay : Nat := 11
private def bargarhGazetteJulyDay : Nat := 19

/-- The order appoints an earlier day in the same month as its Gazette issue. -/
theorem bargarh_stated_commencement_precedes_publication_by_eight_days :
    bargarhAppointedJulyDay < bargarhGazetteJulyDay ∧
    bargarhGazetteJulyDay - bargarhAppointedJulyDay = 8 := by decide

private def bargarhAppointmentIssue : Nat := 1142
private def bargarhDeclarationIssue : Nat := 1143
private def bargarhAppointmentDepartmentNumber : Nat := 13866
private def bargarhDeclarationDepartmentNumber : Nat := 13869
private def bargarhAppointmentDates : Nat × Nat := (20140711, 20140719)
private def bargarhDeclarationDates : Nat × Nat := (20140711, 20140719)

/-- The two numbering sequences put appointment first on the same printed dates. -/
theorem bargarh_appointment_numbers_precede_declaration_numbers_on_equal_dates :
    bargarhAppointmentIssue < bargarhDeclarationIssue ∧
    bargarhAppointmentDepartmentNumber < bargarhDeclarationDepartmentNumber ∧
    bargarhAppointmentDates = bargarhDeclarationDates := by decide

private def ordinaryDelegationExceptions : List Nat := [15, 17, 21, 24, 105, 109, 111, 134]
private def bargarhDelegationExceptions : List Nat := []

private def meetsSection26Text (writtenOrder : Bool) (exceptions : List Nat)
    (sectionNumber : Nat) : Bool :=
  writtenOrder && !(exceptions.contains sectionNumber)

/-- Under the local wording, section 24 clears the exception list. -/
theorem bargarh_adaptation_removes_the_express_delegation_exception_for_section24 :
    meetsSection26Text true ordinaryDelegationExceptions 24 = false ∧
    meetsSection26Text true bargarhDelegationExceptions 24 = true ∧
    meetsSection26Text false bargarhDelegationExceptions 24 = false := by decide

private def odishaPlanningAcquisitionReference : Nat × Nat := (1, 1894)
private def meghalayaCompensationReference : Nat × Nat := (1, 1894)
private def repealedLandAcquisitionAct : Nat × Nat := (1, 1894)
private def landAcquisitionSavingProvision : Nat × Nat := (114, 2)

/-- Both printed references identify the Act named in the repeal provision. -/
theorem two_state_land_provisions_reference_the_act_named_in_section114_repeal :
    odishaPlanningAcquisitionReference = repealedLandAcquisitionAct ∧
    meghalayaCompensationReference = repealedLandAcquisitionAct ∧
    landAcquisitionSavingProvision = (114, 2) := by decide

private def odishaDraftMinimumDays : Nat := 15
private def odishaAssemblyLayingDays : Nat := 14

/-- Fourteen days satisfies the recorded laying period and is short for the draft. -/
theorem odisha_planning_rules_have_different_draft_and_laying_periods :
    14 < odishaDraftMinimumDays ∧ odishaDraftMinimumDays ≤ 15 ∧
    odishaAssemblyLayingDays = 14 := by decide

private def entryTaxScheduledGoodsAdded : Bool := true

private def scheduledGoodsExemptionInText (addedPower notification publicInterest : Bool) :
    Bool :=
  addedPower && notification && publicInterest

/-- The amendment adds a route conditioned on notification and public interest. -/
theorem odisha_entry_tax_amendment_adds_a_public_interest_goods_route :
    scheduledGoodsExemptionInText false true true = false ∧
    scheduledGoodsExemptionInText entryTaxScheduledGoodsAdded true true = true ∧
    scheduledGoodsExemptionInText entryTaxScheduledGoodsAdded false true = false ∧
    scheduledGoodsExemptionInText entryTaxScheduledGoodsAdded true false = false := by decide

private inductive Convener
  | designatedAuthority
  | districtIndustriesCentreGeneralManager
  deriving DecidableEq

private def declaredPrivateParkConvener : Convener := .districtIndustriesCentreGeneralManager

private def industrialAreaBoardConvener (isDeclaredPrivatePark : Bool) : Convener :=
  if isDeclaredPrivatePark then declaredPrivateParkConvener else .designatedAuthority

/-- The 2019 substitution specifies two different offices as convener. -/
theorem kerala_declared_private_parks_have_a_distinct_industrial_board_convener :
    industrialAreaBoardConvener true = .districtIndustriesCentreGeneralManager ∧
    industrialAreaBoardConvener false = .designatedAuthority := by decide

private def meghalayaSanctionPeriodMonths : Nat := 6

private def deemedSanction (monthsSinceReceipt : Nat) (eligible timelyOrder : Bool) : Bool :=
  eligible && decide (meghalayaSanctionPeriodMonths ≤ monthsSinceReceipt) && !timelyOrder

/-- The expiry consequence is conditional on an eligible application and no timely order. -/
theorem meghalaya_sanction_can_be_deemed_without_a_written_approval :
    deemedSanction 5 true false = false ∧
    deemedSanction 6 true false = true ∧
    deemedSanction 6 true true = false ∧
    deemedSanction 6 false false = false := by decide

private def securityExempt (namedLender securityForLoan : Bool) : Bool :=
  namedLender && securityForLoan

private def sanctionRequiredByLenderProviso (namedLender transferToNonTribal : Bool) : Bool :=
  namedLender && transferToNonTribal

/-- The security exemption and the later sanction requirement coexist. -/
theorem meghalaya_lender_security_exemption_preserves_the_onward_sanction_requirement :
    securityExempt true true = true ∧
    securityExempt true false = false ∧
    securityExempt false true = false ∧
    sanctionRequiredByLenderProviso true true = true := by decide

end IndiaPlanningAuthorities
