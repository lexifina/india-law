/-!
Facts transcribed for SOCIAL-SECURITY-SCHEME-CORRECTIONS-AUDIT.md.
Date labels are in calendar order. Theorems compare the encoded texts, arithmetic
and reference addresses. The Gazette review supplies the transcriptions.
-/
namespace IndiaSocialSecuritySchemeCorrections

-- SS01. All three preambles use publication for commencement.
def signatureDate : Nat := 20260629
def providentPublication : Nat := 20260701
def pensionPublication : Nat := 20260630
def assurancePublication : Nat := 20260630

theorem the_three_schemes_share_a_signature_date_and_start_on_two_dates :
    signatureDate < pensionPublication ∧ pensionPublication = assurancePublication ∧
    pensionPublication < providentPublication := by
  decide

-- SS02. Only the offence-class description is modeled. Other conditions remain.
inductive OffenceClass where
  | imprisonmentOnly
  | imprisonmentAndFine
  | fineOnly
  deriving DecidableEq

def classesOriginallyNamed : List OffenceClass := [.imprisonmentOnly, .imprisonmentAndFine]
def compoundingClass (kind : OffenceClass) : Bool :=
  !classesOriginallyNamed.contains kind

theorem the_compounding_corrigendum_reverses_the_named_scope :
    classesOriginallyNamed.contains .imprisonmentOnly = true ∧
    compoundingClass .imprisonmentOnly = false ∧ compoundingClass .imprisonmentAndFine = false ∧
    compoundingClass .fineOnly = true := by
  decide

-- SS03. Track the ordinary ceiling clause and its stated paragraph 9 provisos.
def formerCeilingProvisos : List Nat := [4]
def correctedCeilingProvisos : List Nat := [4, 6]
def correctedOrdinaryCeilingClass (internationalWorker : Bool) : Bool :=
  !internationalWorker

theorem corrected_epf_ceiling_clause_excludes_international_workers_and_cites_two_provisos :
    formerCeilingProvisos ≠ correctedCeilingProvisos ∧ correctedCeilingProvisos = [4, 6] ∧
    correctedOrdinaryCeilingClass true = false ∧ correctedOrdinaryCeilingClass false = true := by
  decide

-- SS04. Rates in basis points. Month thresholds are treated as exact boundaries.
def firstBandIncludesTwo : Bool := true

def printedDamageRate (months : Nat) : Option Nat :=
  if months < 2 then some 25
  else if 2 < months ∧ months < 4 then some 50
  else if 4 < months then some 100
  else none

def correctedDamageRate (months : Nat) : Option Nat :=
  if firstBandIncludesTwo && months == 2 then some 25 else printedDamageRate months

theorem changing_the_first_damage_band_fills_two_months_and_leaves_four_months_unassigned :
    printedDamageRate 2 = none ∧ printedDamageRate 4 = none ∧
    correctedDamageRate 2 = some 25 ∧ correctedDamageRate 3 = some 50 ∧
    correctedDamageRate 4 = none ∧ correctedDamageRate 5 = some 100 := by
  decide

-- SS05. The corrected interest proviso points to the inoperative account.
def originalInterestTarget : Nat := 54
def correctedInterestTarget : Nat := 55
def filingClaimsParagraph : Nat := 54
def inoperativeAccountParagraph : Nat := 55

theorem the_interest_corrigendum_points_to_inoperative_accounts :
    originalInterestTarget = filingClaimsParagraph ∧
    correctedInterestTarget = inoperativeAccountParagraph ∧ originalInterestTarget ≠ correctedInterestTarget := by
  decide

-- SS06. Compare the start printed in the waiver and the damages table.
def campaignContributionStart : Nat := 20090401
def originalCampaignDamageStart : Nat := 20090701
def correctedCampaignDamageStart : Nat := 20090401

theorem the_campaign_corrigendum_aligns_the_two_april_start_dates :
    campaignContributionStart < originalCampaignDamageStart ∧
    correctedCampaignDamageStart = campaignContributionStart := by
  decide

-- SS07. Correct the numbered address and the two unfinished references.
def formerCategoryRequirement : Nat := 8
def correctedCategoryRequirement : Nat := 7
def correctedCategoryPrograms : List String := ["Vishwas 2026", "Employees' Enrolment Campaign, 2026"]

theorem the_category_two_correction_changes_one_address_and_names_two_programs :
    formerCategoryRequirement ≠ correctedCategoryRequirement ∧
    correctedCategoryRequirement = 7 ∧ correctedCategoryPrograms.length = 2 ∧
    !correctedCategoryPrograms.contains "paragraph" := by
  decide

-- SS08. Address within paragraph 12 and the separate benefit paragraph.
def oldRetentionPath : List String := ["12", "8"]
def correctedRetentionPath : List String := ["12", "10", "b"]
def schemeCertificatePath : List String := ["12", "10", "i", "b"]
def oldWithdrawalBenefitTarget : Nat := 12
def correctedWithdrawalBenefitTarget : Nat := 13

theorem the_pension_survivor_clause_correction_changes_both_targets :
    oldRetentionPath ≠ correctedRetentionPath ∧ correctedRetentionPath ≠ schemeCertificatePath ∧
    oldWithdrawalBenefitTarget ≠ correctedWithdrawalBenefitTarget ∧ correctedWithdrawalBenefitTarget = 13 := by
  decide

-- SS09. The changed word appears in the deferred pension clause.
def originalDeferredPensionWord : String := "dues"
def correctedDeferredPensionWord : String := "dies"

theorem the_deferred_pension_corrigendum_changes_the_word_to_dies :
    originalDeferredPensionWord ≠ correctedDeferredPensionWord ∧ correctedDeferredPensionWord = "dies" := by
  decide

-- SS10. The pension membership and central contribution provisions have different bases.
def generalWageCeiling : Nat := 25000
def centralPensionContributionCeiling : Nat := 15000

def meetsGeneralCeiling (wages : Nat) : Bool := decide (wages ≤ generalWageCeiling)

theorem wages_can_meet_the_new_membership_ceiling_and_exceed_the_central_contribution_base :
    meetsGeneralCeiling 20000 = true ∧ min 20000 centralPensionContributionCeiling = 15000 ∧
    centralPensionContributionCeiling < generalWageCeiling := by
  decide

-- SS11. Masthead, Gazette identifier date, and stated effect are separately recorded.
def ceilingNoticeDate : Nat := 20260917
def pensionMembershipStatedDate : Nat := 20260917
def pensionMembershipMasthead : Nat := 20260925
def pensionMembershipGazetteIDDate : Nat := 20260929
def pensionContributionNoticeDate : Nat := 20261015
def pensionContributionStatedDate : Nat := 20260917

theorem the_pension_amendments_both_state_the_earlier_ceiling_date :
    pensionMembershipStatedDate = ceilingNoticeDate ∧ pensionContributionStatedDate = ceilingNoticeDate ∧
    ceilingNoticeDate < pensionMembershipMasthead ∧
    pensionMembershipMasthead < pensionMembershipGazetteIDDate ∧
    ceilingNoticeDate < pensionContributionNoticeDate := by
  decide

-- SS12. The insurance definition is aligned with the provident fund nomination rule.
def originalNominationTarget : Nat := 46
def correctedNominationTarget : Nat := 44
def providentNominationParagraph : Nat := 44
def providentPartialWithdrawalParagraph : Nat := 46

theorem the_insurance_nominee_definition_moves_from_withdrawal_to_nomination :
    originalNominationTarget = providentPartialWithdrawalParagraph ∧
    correctedNominationTarget = providentNominationParagraph ∧
    originalNominationTarget ≠ correctedNominationTarget := by
  decide

-- SS13. Three insertions expressly link an alternative fund to Code section 143.
def addedExemptionReferences : List Nat := [143, 143, 143]

theorem the_insurance_calculation_corrections_add_three_exemption_references :
    addedExemptionReferences.length = 3 ∧ addedExemptionReferences.all (· == 143) = true := by
  decide

-- SS14. The return now specifies the actual numbered rows for headcount.
def originallyPrintedHeadcountRows : List Char := ['A', 'B', 'C']
def correctedHeadcountRows : List Nat := [1, 2, 3]

def closingHeadcount (opening joined left : Nat) : Nat :=
  opening + joined - left

theorem the_insurance_return_names_the_three_numbered_headcount_inputs :
    originallyPrintedHeadcountRows.length = correctedHeadcountRows.length ∧
    correctedHeadcountRows = [1, 2, 3] ∧ closingHeadcount 20 4 3 = 21 := by
  decide

-- SS15. A ratio with no workload has no denominator under ordinary arithmetic.
def grievancePercentage (cases workload : Nat) : Option Nat :=
  if workload = 0 then none else some (100 * cases / workload)

theorem the_grievance_return_has_an_undefined_percentage_at_zero_workload :
    grievancePercentage 0 (0 + 0) = none ∧ grievancePercentage 1 (1 + 1) = some 50 := by
  decide

end IndiaSocialSecuritySchemeCorrections
