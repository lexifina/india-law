/-
  PENDING-GAZETTE-COHORTS-AUDIT.md gives the primary readings and premises.
  The dates below are YYYYMMDD. The theorems compare the transcribed terms.
-/

namespace IndiaPendingGazetteCohorts

def electronicFormClause : Char := 'r'
def electronicRecordClause : Char := 't'
def depositorSummonsPrintedDefinition : Char := 'r'

theorem depositor_summons_refers_to_form_under_the_record_label :
    depositorSummonsPrintedDefinition = electronicFormClause ∧
      depositorSummonsPrintedDefinition ≠ electronicRecordClause := by
  decide

def depositorInspectionCitedDefinitions : List Char := ['r']

theorem depositor_inspection_recital_names_one_of_two_definitions :
    depositorInspectionCitedDefinitions.contains electronicFormClause = true ∧
      depositorInspectionCitedDefinitions.contains electronicRecordClause = false := by
  decide

def depositorCourtCertificateCites : String := "i"
def depositorProclamationAuthorization : String := "i"
def depositorProclamationPublication : String := "ii"

theorem depositor_proclamation_certificate_cites_issuance_clause :
    depositorCourtCertificateCites = depositorProclamationAuthorization ∧
      depositorCourtCertificateCites ≠ depositorProclamationPublication := by
  decide

def depositorInitialApplicationDays : Nat := 30
def depositorPriorExtensionDays : Nat := 15
def depositorAmendmentRemovedDays : Nat := 15
def depositorAmendmentInsertedDays : Nat := 30

theorem depositor_amendment_doubles_the_possible_attachment_extension :
    depositorAmendmentRemovedDays = depositorPriorExtensionDays ∧
      depositorAmendmentInsertedDays = 2 * depositorPriorExtensionDays ∧
      depositorInitialApplicationDays + depositorAmendmentInsertedDays = 60 := by
  decide

def aiimsBeforeAmendmentTitleWord : String := "Institute"
def aiimsAfterAmendmentTitleWord : String := "Institutes"
def aiimsNoticeTitleWords : List String := ["Institute", "Institute"]
def aiimsNoticeActNumbers : List Nat := [25, 25]
def aiimsPrincipalActNumber : Nat := 25

theorem two_aiims_notices_retain_the_older_title_word :
    aiimsNoticeTitleWords = [aiimsBeforeAmendmentTitleWord, aiimsBeforeAmendmentTitleWord] ∧
      aiimsNoticeTitleWords.contains aiimsAfterAmendmentTitleWord = false ∧
      aiimsNoticeActNumbers = [aiimsPrincipalActNumber, aiimsPrincipalActNumber] := by
  decide

def manualWorkerEnactedProvisionNumbers : List Nat := [3, 4, 5, 6]
def manualWorkerCatalogueProvisionNumbers : List Nat := [3, 3, 4, 5]
def manualWorkerWelfareNoticeSection : Nat := 4
def manualWorkerEnactedSchemeSection : Nat := (manualWorkerEnactedProvisionNumbers.drop 1).headD 0
def manualWorkerCatalogueSchemeSection : Nat := (manualWorkerCatalogueProvisionNumbers.drop 1).headD 0

theorem manual_worker_notice_matches_the_enacted_scheme_locator :
    manualWorkerEnactedSchemeSection = manualWorkerWelfareNoticeSection ∧
      manualWorkerCatalogueSchemeSection ≠ manualWorkerWelfareNoticeSection ∧
      manualWorkerEnactedProvisionNumbers ≠ manualWorkerCatalogueProvisionNumbers := by
  decide

def reservedForestNoticeSection : Nat := 16
def reservedForestDeclarationSection : Nat := 16
def reservedForestPrintedAcquisitionYear : Nat := 1870
def reservedForestAcquisitionFootnoteYear : Nat := 1894

theorem forest_reservation_cites_a_section_retaining_the_old_acquisition_year :
    reservedForestNoticeSection = reservedForestDeclarationSection ∧
      reservedForestPrintedAcquisitionYear < reservedForestAcquisitionFootnoteYear := by
  decide

inductive PetroleumProduct where
  | crude | diesel | petrol | naturalGas | aviationTurbineFuel
  deriving BEq

def stateListPetroleumProducts : List PetroleumProduct :=
  [.crude, .diesel, .petrol, .naturalGas, .aviationTurbineFuel]

def vatReductionNoticeProduct : PetroleumProduct := .aviationTurbineFuel
def vatRepealPreservesStateListEntry : Bool := true

theorem aviation_fuel_lies_in_the_product_class_saved_by_the_state_gst_act :
    vatRepealPreservesStateListEntry = true ∧
      stateListPetroleumProducts.contains vatReductionNoticeProduct = true := by
  decide

def modifiedPlanProposalClause : Nat := 3
def modifiedPlanFinalClause : Nat := 4
def modifiedPlanCommentDays : Nat := 15
def pickedDraftNoticeCommentDays : Nat := 15

theorem plan_modification_has_separate_comment_and_final_publication_stages :
    modifiedPlanProposalClause < modifiedPlanFinalClause ∧
      pickedDraftNoticeCommentDays = modifiedPlanCommentDays := by
  decide

def assamGaonStatuteSection : Nat := 5
def assamCourtGaonSection : Nat := 5
def assamAnchalikSection : Nat := 31
def assamZillaSection : Nat := 65
def assamBatchDismissed : Bool := true

theorem assam_delimitation_review_preserves_three_separate_addresses :
    assamGaonStatuteSection = assamCourtGaonSection ∧
      assamGaonStatuteSection < assamAnchalikSection ∧
      assamAnchalikSection < assamZillaSection ∧ assamBatchDismissed = true := by
  decide

def haryanaProtectionIntentionSubsection : Nat := 1
def haryanaProtectionObjectionSubsection : Nat := 2
def haryanaProtectionDeclarationSubsection : Nat := 3
def haryanaProtectionIntentionMonths : Nat := 2
def haryanaProtectionObjectionMonths : Nat := 2

theorem haryana_monument_notice_stages_share_a_two_month_period :
    haryanaProtectionIntentionSubsection < haryanaProtectionObjectionSubsection ∧
      haryanaProtectionObjectionSubsection < haryanaProtectionDeclarationSubsection ∧
      haryanaProtectionIntentionMonths = 2 ∧
      haryanaProtectionIntentionMonths = haryanaProtectionObjectionMonths := by
  decide

def waqfSelectedFormerLocators : List Nat := [40, 65, 69]
def waqfSelectedCurrentLocators : List Nat := [65, 69]
def waqfHistoricalPropertyNoticeSection : Nat := 40

theorem waqf_edition_retains_direct_management_and_omits_the_property_locator :
    waqfSelectedFormerLocators.contains waqfHistoricalPropertyNoticeSection = true ∧
      waqfSelectedCurrentLocators.contains waqfHistoricalPropertyNoticeSection = false ∧
      waqfSelectedCurrentLocators.contains 65 = true ∧ waqfSelectedCurrentLocators.contains 69 = true := by
  decide

def policeDeputyProvisoSection : Nat := 33
def policeCommissionerRulesSection : Nat := 33
def policePublicOrderSection : Nat := 37
def policeDeputyCanMakeSection33Rules : Bool := false

theorem police_deputy_rulemaking_exception_names_the_rulemaking_section :
    policeDeputyProvisoSection = policeCommissionerRulesSection ∧
      policeDeputyProvisoSection ≠ policePublicOrderSection ∧
      policeDeputyCanMakeSection33Rules = false := by
  decide

end IndiaPendingGazetteCohorts
