/-
  FISCAL-AUTHORITY-AUDIT.md records the sources and modeled assumptions.
  Dates are represented as YYYYMMDD.
-/

namespace IndiaFiscalAuthorities

def professionTaxOriginalCutoff : Nat := 20260430
def professionTaxOrderPublication : Nat := 20260502
def professionTaxExtendedCutoff : Nat := 20260505

theorem the_profession_tax_order_was_published_after_the_ordinary_cutoff :
    professionTaxOriginalCutoff < professionTaxOrderPublication ∧
      professionTaxOrderPublication < professionTaxExtendedCutoff := by
  decide

def departmentIndexDate : Nat := 20260505

theorem an_inclusive_may_five_reading_differs_from_the_printed_before_cutoff :
    departmentIndexDate = professionTaxExtendedCutoff ∧
      ¬ (departmentIndexDate < professionTaxExtendedCutoff) ∧
      departmentIndexDate ≤ professionTaxExtendedCutoff := by
  decide

def enrolledReturnDeemedFiled (paidAnnualTax : Bool) : Bool := paidAnnualTax

def enrolledReturnExempt (classCovered : Bool) (documentsSubmitted : Bool) : Bool :=
  classCovered && documentsSubmitted

def exampleAnnualPaymentMade : Bool := false

theorem the_payment_deeming_rule_and_class_return_exemption_have_distinct_conditions :
    enrolledReturnDeemedFiled exampleAnnualPaymentMade = false ∧
      enrolledReturnExempt true true = true ∧ enrolledReturnExempt true false = false := by
  decide

def professionTaxProvisosCommence : Nat := 20260401
def returnExemptionNoticeDate : Nat := 20260401
def returnExemptionPublicationDate : Nat := 20260504

theorem the_return_exemption_notice_date_precedes_gazette_publication :
    returnExemptionNoticeDate = professionTaxProvisosCommence ∧
      returnExemptionNoticeDate < returnExemptionPublicationDate := by
  decide

def newIncomeTaxActCommencement : Nat := 20260401
def oldHospitalRegistrationAddress : Nat × String := (1961, "12AB")
def newHospitalRegistrationAddress : Nat × String := (2025, "332")
def hospitalDocumentAddressInNotice : Nat × String := (1961, "12AB")

theorem a_new_hospital_registration_has_a_different_address_from_the_required_document :
    newIncomeTaxActCommencement < returnExemptionPublicationDate ∧
      hospitalDocumentAddressInNotice = oldHospitalRegistrationAddress ∧
      hospitalDocumentAddressInNotice ≠ newHospitalRegistrationAddress := by
  decide

def professionTaxOrdinaryMonthlyRate : Nat := 200
def professionTaxFebruaryRate : Nat := 300
def annualConstitutionalLimit : Nat := 2500

theorem a_full_year_of_the_specified_salary_rates_equals_the_annual_limit :
    11 * professionTaxOrdinaryMonthlyRate + professionTaxFebruaryRate =
      annualConstitutionalLimit := by
  decide

def karnatakaDraftPublicationDay : Nat := 20240711
def karnatakaFinalPublicationDay : Nat := 20250205
def draftFireProvisionAddress : String := "325(1)"
def finalFireProvisionAddress : String := "325(1)"
def numberedFireSubsectionsInCheckedAct : List Nat := []

theorem the_numbered_fire_citation_already_appears_in_the_earlier_draft :
    karnatakaDraftPublicationDay < karnatakaFinalPublicationDay ∧
      draftFireProvisionAddress = finalFireProvisionAddress ∧
      numberedFireSubsectionsInCheckedAct.contains 1 = false := by
  decide

def corporationPublicationSection : Nat := 428
def corporationLegislativeLayingSection : Nat := 508
def corporationLegislativeLayingSubsection : Nat := 3
def stateLegislativeHousesSpecified : Nat := 2

theorem the_corporations_act_addresses_publication_and_two_house_laying_separately :
    corporationPublicationSection ≠ corporationLegislativeLayingSection ∧
      corporationLegislativeLayingSubsection = 3 ∧ stateLegislativeHousesSpecified = 2 := by
  decide

def irrigationActApplies (commencementAppointed : Bool) (areaDelineated : Bool) : Bool :=
  commencementAppointed && areaDelineated

def exampleIrrigationAreaDelineated : Bool := false

theorem a_general_commencement_does_not_apply_the_farmers_act_to_an_undelineated_area :
    irrigationActApplies true exampleIrrigationAreaDelineated = false ∧
      irrigationActApplies true true = true ∧ irrigationActApplies false true = false := by
  decide

def odishaVatRepealedForGoods (goodsInEntry54 : Bool) : Bool := !goodsInEntry54
def odishaEntryTaxRepealHasEntry54Exception : Bool := false

theorem odisha_gst_repeal_specifies_an_entry54_exception_for_vat :
    odishaVatRepealedForGoods true = false ∧
      odishaVatRepealedForGoods false = true ∧
      odishaEntryTaxRepealHasEntry54Exception = false := by
  decide

def motorTaxPrincipalActCommencement : Nat := 20170401
def motorTaxAmendmentDeemedDay : Nat := 20180223
def motorTaxAmendmentPublicationDay : Nat := 20180404
def amendedMotorTaxExemptions : List String := ["tax", "penalty"]
def amendedMotorTaxOrdersCanBeRetrospective : Bool := true

theorem haryana_motor_tax_amendment_adds_penalties_and_retrospective_exemptions :
    motorTaxPrincipalActCommencement < motorTaxAmendmentDeemedDay ∧
      motorTaxAmendmentDeemedDay < motorTaxAmendmentPublicationDay ∧
      amendedMotorTaxExemptions.contains "penalty" = true ∧
      amendedMotorTaxOrdersCanBeRetrospective = true := by
  decide

end IndiaFiscalAuthorities
