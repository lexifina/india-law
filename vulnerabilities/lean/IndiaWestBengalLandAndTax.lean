/-!
Models for WEST-BENGAL-LAND-AND-TAX-AUDIT.md.
Dates written as YYYYMMDD are ordered calendar labels. Source review supplies the
transcriptions, dates, and instrument status. The models check the stated
relationships and examples without deciding statutory interpretation.
-/
namespace IndiaWestBengalLandAndTax

-- WB01. The searchable header differs from the visible page and the later recital.
def ruleHiddenHeaderDate : Nat := 20261007
def ruleVisibleDate : Nat := 20261008
def ruleDateInLaterNotice : Nat := 20261008

theorem rule_pdf_text_layer_disagrees_with_its_visible_date :
    ruleHiddenHeaderDate ≠ ruleVisibleDate ∧ ruleVisibleDate = ruleDateInLaterNotice := by
  decide

-- WB02. These are the two sources for the time qualification in rule 5AA(1A).
inductive CutoffBasis where
  | amendmentCommencement
  | dateOrPeriodSpecifiedByGazette
  deriving DecidableEq

def formerRuleCutoff : CutoffBasis := .amendmentCommencement
def revisedRuleCutoff : CutoffBasis := .dateOrPeriodSpecifiedByGazette
def formerConversionDate : Nat := 20171107
def revisedConversionDate : Nat := 20260331

theorem amended_rule_changes_the_cutoff_basis_and_notice_advances_the_date :
    formerRuleCutoff ≠ revisedRuleCutoff ∧ formerConversionDate < revisedConversionDate := by
  decide

-- WB03. Receipt and conversion are separate events under Notification 3613.
def priorReceiptDeadline : Nat := 20260331
def revisedReceiptDeadline : Nat := 20270331

def withinNotifiedDates (converted received : Nat) : Bool :=
  decide (converted ≤ revisedConversionDate) && decide (received ≤ revisedReceiptDeadline)

theorem conversion_cutoff_and_application_deadline_are_distinct :
    priorReceiptDeadline = revisedConversionDate ∧ revisedConversionDate < revisedReceiptDeadline ∧
    withinNotifiedDates 20260330 20270331 = true ∧
    withinNotifiedDates 20260401 20270331 = false ∧
    withinNotifiedDates 20260330 20270401 = false := by
  decide

-- WB04. Selected conditions from the 2017 Act and the December notice.
def satisfiesSelectedRegularisationConditions
    (timely hasWaterBody publicInterest paid hasOrder : Bool) : Bool :=
  timely && !hasWaterBody && publicInterest && paid && hasOrder

theorem timely_payment_alone_does_not_supply_the_public_interest_order :
    satisfiesSelectedRegularisationConditions true false true true true = true ∧
    satisfiesSelectedRegularisationConditions true true true true true = false ∧
    satisfiesSelectedRegularisationConditions true false false true true = false ∧
    satisfiesSelectedRegularisationConditions true false true true false = false := by
  decide

-- WB05. Model the first two rural homestead bands, for examples below one acre.
def firstRuralHomesteadRate : Nat := 600
def secondRuralHomesteadRate : Nat := 1200

def wholeAreaHomesteadFee (area : Nat) : Nat :=
  area * (if area ≤ 10 then firstRuralHomesteadRate else secondRuralHomesteadRate)

def incrementalHomesteadFee (area : Nat) : Nat :=
  min area 10 * firstRuralHomesteadRate + (area - 10) * secondRuralHomesteadRate

theorem applying_the_higher_band_to_the_whole_area_changes_the_example_fee :
    wholeAreaHomesteadFee 10 = incrementalHomesteadFee 10 ∧
    wholeAreaHomesteadFee 11 = 13200 ∧ incrementalHomesteadFee 11 = 7200 := by
  decide

-- WB06. The two highest rows in final Schedule Part A entry 1, in page order.
def upperSalaryRows : List (Char × Nat × Nat) :=
  [('d', 50000, 170), ('d', 100000, 208)]

theorem two_salary_bands_share_a_label_and_have_distinct_figures :
    (upperSalaryRows.filter (fun row => row.1 == 'd')).length = 2 ∧
    upperSalaryRows.map Prod.snd = [(50000, 170), (100000, 208)] := by
  decide

-- WB07. The final commencement note defers Part C relative to the draft.
def draftPartCDate : Nat := 20261001
def finalPartCDate : Nat := 20270401
def finalSalaryDate : Nat := 20261001
def finalOtherPartADate : Nat := 20270401

theorem final_schedule_defers_part_c_and_retains_the_salary_start :
    draftPartCDate = finalSalaryDate ∧ draftPartCDate < finalPartCDate ∧
    finalOtherPartADate = finalPartCDate := by
  decide

-- WB08. The saved status of an individual factory instrument is a separate input.
def scheduleFactoryCitation : String := "Factories Act, 1948"
def actRepealedByOshCode : String := "Factories Act, 1948"
def oshCommencement : Nat := 20251121
def schedulePublication : Nat := 20260916

theorem the_new_tax_schedule_names_the_earlier_factory_act_after_repeal :
    scheduleFactoryCitation = actRepealedByOshCode ∧ oshCommencement < schedulePublication := by
  decide

-- WB09. The citation uses the right notification number with the wrong Part.
def financeNoticePart : Nat := 3
def financePartCitedBySchedule : Nat := 1
def financeNoticeNumber : Nat := 756
def financeNoticeNumberCitedBySchedule : Nat := 756

theorem schedule_cites_the_correct_finance_notice_number_in_the_wrong_part :
    financeNoticeNumber = financeNoticeNumberCitedBySchedule ∧
    financeNoticePart ≠ financePartCitedBySchedule := by
  decide

-- WB10. The proposed clock starts on election, including a casual vacancy.
def proposedPanchayatSections : List Nat := [12, 101, 146]
def proposedRemovalWaitMonths : Nat := 36

def proposedRemovalProtectionEnd (electedMonth : Nat) : Nat :=
  electedMonth + proposedRemovalWaitMonths

theorem proposed_vacancy_election_can_outlast_the_remaining_body_term :
    proposedPanchayatSections.length = 3 ∧ proposedRemovalProtectionEnd 0 = 36 ∧
    60 < proposedRemovalProtectionEnd 48 := by
  decide

end IndiaWestBengalLandAndTax
