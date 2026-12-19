/- Source readings and calendar examples for CENTRAL-AUTHORITY-EDITIONS-AUDIT.md. -/

namespace IndiaCentralAuthorityEditions

private def cantonmentCatalogueDay : Nat := 19610428
private def cantonmentPrintedDay : Nat := 19510428
private def cantonmentCatalogueAddress : Nat × Nat := (20, 4)
private def cantonmentPrintedAddress : Nat × Nat := (26, 4)

/-- The original Gazette resolves both discrepancies in the cantonment record. -/
theorem cantonment_catalogue_changes_both_the_publication_day_and_section :
    cantonmentPrintedDay < cantonmentCatalogueDay ∧
    cantonmentPrintedAddress.1 ≠ cantonmentCatalogueAddress.1 ∧
    cantonmentPrintedAddress.2 = cantonmentCatalogueAddress.2 := by decide

private def mineralOilsCatalogueDay : Nat := 15610928
private def mineralOilsPrintedDay : Nat := 19610928
private def mineralOilsActAssentDay : Nat := 19580904

/-- The catalogue date orders the notice before the Act that it cites. -/
theorem mineral_oils_catalogue_date_reverses_the_act_and_notice_order :
    mineralOilsCatalogueDay < mineralOilsActAssentDay ∧
    mineralOilsActAssentDay < mineralOilsPrintedDay := by decide

private def catalogueDevelopmentCouncilSection : Nat := 0
private def printedDevelopmentCouncilSection : Nat := 6
private def industriesActNumber : Nat × Nat := (65, 1951)
private def industriesOtherCatalogueNumbers : List (Nat × Nat) := [(85, 1951), (65, 1051)]
private def industriesOtherPrintedNumbers : List (Nat × Nat) := [(65, 1951), (65, 1951)]

/-- The source pages correct one section and two Act-number transcriptions. -/
theorem industry_gazette_images_correct_three_transcribed_addresses :
    catalogueDevelopmentCouncilSection < printedDevelopmentCouncilSection ∧
    industriesOtherCatalogueNumbers.all (· != industriesActNumber) = true ∧
    industriesOtherPrintedNumbers.all (· == industriesActNumber) = true := by decide

private def industryExtensionPrintedIdentifier : Nat × Nat := (65, 1931)
private def industryExtensionPrintedTitleYear : Nat := 1951

/-- The August 1971 notice prints a different year in its Act identifier. -/
theorem industry_extension_notice_prints_a_mismatching_act_year :
    industryExtensionPrintedIdentifier.1 = industriesActNumber.1 ∧
    industryExtensionPrintedTitleYear = industriesActNumber.2 ∧
    industryExtensionPrintedIdentifier.2 ≠ industryExtensionPrintedTitleYear := by decide

private def postOfficeActIdentifier : Nat × Nat := (6, 1898)
private def postalNoticePrintedIdentifier : Nat × Nat := (6, 1398)
private def postalNoticePrintedTitleYear : Nat := 1898

/-- The printed postal recital preserves the Act number and changes the identifier year. -/
theorem postal_notice_title_and_parenthetical_act_year_disagree :
    postalNoticePrintedIdentifier.1 = postOfficeActIdentifier.1 ∧
    postalNoticePrintedTitleYear = postOfficeActIdentifier.2 ∧
    postalNoticePrintedIdentifier.2 ≠ postalNoticePrintedTitleYear := by decide

private def companyActCatalogueYears : List Nat := [1966, 1958]
private def companyActPrintedYears : List Nat := [1956, 1956]

/-- Both Gazette images give 1956 where the catalogue gives another year. -/
theorem companies_gazette_images_correct_two_parenthetical_act_years :
    companyActCatalogueYears.all (· != 1956) = true ∧
    companyActPrintedYears.all (· == 1956) = true ∧
    companyActCatalogueYears.length = companyActPrintedYears.length := by decide

private def gasRecitalTitle : String := "Petroleum and Natural Gas Regulatory Act, 2006"
private def gasDefinedTitle : String := "Petroleum and Natural Gas Regulatory Board Act, 2006"
private def gasRecitalIdentifier : Nat × Nat := (19, 2006)
private def gasActIdentifier : Nat × Nat := (19, 2006)

/-- A single regulation gives two titles with the same enabling Act identifier. -/
theorem gas_pipeline_recital_omits_board_from_the_defined_act_name :
    gasRecitalTitle ≠ gasDefinedTitle ∧
    gasRecitalIdentifier = gasActIdentifier := by decide

private def gasGeneralCommencementDay : Nat := 20071001
private def gasPipelineRegulationDay : Nat := 20080506
private def gasSection16CommencementDay : Nat := 20100715

/-- The 2008 regulation falls between the two commencement dates. -/
theorem gas_pipeline_regulations_precede_the_section16_commencement :
    gasGeneralCommencementDay ≤ gasPipelineRegulationDay ∧
    gasPipelineRegulationDay < gasSection16CommencementDay := by decide

private def designActTitleChangeDay : Nat := 20200113
private def designOrdinanceDay : Nat := 20200826
private def designRecruitmentRulesDay : Nat := 20210102
private def designActTitleBefore : String := "National Institute of Design Act, 2014"
private def designActTitleAfter : String := "National Institutes of Design Act, 2014"

/-- Both instruments use the earlier title after its statutory replacement. -/
theorem design_instruments_postdate_the_plural_short_title :
    designActTitleChangeDay < designOrdinanceDay ∧
    designActTitleChangeDay < designRecruitmentRulesDay ∧
    designActTitleBefore ≠ designActTitleAfter := by decide

private def financeOriginalExemptionDay : Nat := 20200202
private def financeActAssentDay : Nat := 20200327
private def financeExemptionUpdateDay : Nat := 20200409
private def healthCessBillClause : Nat := 139
private def healthCessActSection : Nat := 141
private def declaredBillProvisions : List (Nat × Option Char) :=
  [(115, some 'a'), (115, some 'b'), (139, none), (145, none)]

/-- The declared Bill clause and the enacted section occupy different addresses. -/
theorem health_cess_exemption_cross_reference_follows_enactment :
    financeOriginalExemptionDay < financeActAssentDay ∧
    financeActAssentDay < financeExemptionUpdateDay ∧
    declaredBillProvisions.contains (healthCessBillClause, none) = true ∧
    healthCessBillClause ≠ healthCessActSection := by decide

private def financeCommencementOriginal (sectionNumber : Nat) : Bool :=
  decide (116 ≤ sectionNumber ∧ sectionNumber ≤ 129) || sectionNumber == 132

private def financeCommencementCorrected (sectionNumber : Nat) : Bool :=
  decide (118 ≤ sectionNumber ∧ sectionNumber ≤ 131) || sectionNumber == 134

/-- The corrigendum changes the membership of the printed appointed-day list. -/
theorem finance_2020_corrigendum_changes_the_appointed_day_list :
    (List.range 142).filter
        (fun n => financeCommencementOriginal n && !financeCommencementCorrected n) =
      [116, 117, 132] ∧
    (List.range 142).filter
        (fun n => financeCommencementCorrected n && !financeCommencementOriginal n) =
      [130, 131, 134] := by decide

private def tariffBillPeriodMonths : Nat := 6

private def expiryForFailureToEnact (monthsFromIntroduction : Nat) (billBecameLaw : Bool) :
    Bool :=
  decide (tariffBillPeriodMonths ≤ monthsFromIntroduction) && !billBecameLaw

/-- The Tariff Act's Bill condition counts from introduction in Parliament. -/
theorem tariff_protective_notice_has_a_six_month_bill_deadline :
    expiryForFailureToEnact 5 false = false ∧
    expiryForFailureToEnact 6 false = true ∧
    expiryForFailureToEnact 6 true = false := by decide

end IndiaCentralAuthorityEditions
