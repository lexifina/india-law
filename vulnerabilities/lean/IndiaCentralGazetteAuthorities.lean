/-!
Models for CENTRAL-GAZETTE-AUTHORITY-AUDIT.md.
The transcriptions, legal addresses and instrument dates come from the sources
listed in the report. The proofs test the modeled comparisons.
-/
namespace IndiaCentralGazetteAuthorities

-- E01. These fields are independently read from the Act and from the two orders.
def environmentActNumber : Nat × Nat := (29, 1986)
def septemberCecRecitalNumber : Nat × Nat := (29, 1988)
def decemberCecRecitalNumber : Nat × Nat := (29, 1988)

theorem two_cec_recitals_print_the_same_different_act_year :
    septemberCecRecitalNumber = decemberCecRecitalNumber ∧
    septemberCecRecitalNumber.1 = environmentActNumber.1 ∧
    septemberCecRecitalNumber.2 ≠ environmentActNumber.2 := by
  decide

-- E02. The later recital both cites the 2023 constitution and repeats its predecessor.
def earlierCecNotificationNumber : Nat := 1008
def permanentCecNotificationNumber : Nat := 3946
def appointmentReferenceToConstitution : Nat := 3946
def constitutionSupersessionAddress : Nat := 1008
def appointmentSupersessionAddress : Nat := 1008

theorem the_appointment_order_repeats_the_old_supersession_address :
    constitutionSupersessionAddress = earlierCecNotificationNumber ∧
    appointmentSupersessionAddress = constitutionSupersessionAddress ∧
    appointmentReferenceToConstitution = permanentCecNotificationNumber ∧
    appointmentReferenceToConstitution ≠ appointmentSupersessionAddress := by
  decide

-- E03. The judgment and Gazette identify the appointment by the same file number.
def courtCecAppointmentDate : Nat := 20230908
def gazetteCecAppointmentHeading : Nat := 20231208
def courtCecAppointmentFile : String := "13-12/2022-SU"
def gazetteCecAppointmentFile : String := "13-12/2022-SU"

theorem the_judgment_and_appointment_notice_have_different_dates_for_the_same_file :
    courtCecAppointmentFile = gazetteCecAppointmentFile ∧
    courtCecAppointmentDate ≠ gazetteCecAppointmentHeading := by
  decide

-- E04. A member's tenure uses the earlier of these bounds.
def institutionalCecIsPermanent : Bool := true

def cecIndividualTerm (yearsUntilAgeLimit yearsUntilOtherOrder : Nat) : Nat :=
  min 3 (min yearsUntilAgeLimit yearsUntilOtherOrder)

theorem permanent_cec_status_coexists_with_bounded_individual_appointments :
    institutionalCecIsPermanent = true ∧ cecIndividualTerm 5 8 = 3 ∧
    cecIndividualTerm 2 8 = 2 ∧ cecIndividualTerm 5 1 = 1 := by
  decide

-- E05. A government report and public access to guidelines are separate obligations.
def cecReportingComplete (quarterlyReport publicGuidelines : Bool) : Bool :=
  quarterlyReport && publicGuidelines

theorem quarterly_submission_alone_does_not_supply_the_website_publication :
    cecReportingComplete true false = false ∧ cecReportingComplete true true = true := by
  decide

-- E06. Model only the two reservation categories in section 23.
inductive EnvironmentPower where
  | constituteAuthority
  | makeRules
  | other
  deriving DecidableEq

def includedInGeneralDelegation (power : EnvironmentPower) : Bool :=
  power != .constituteAuthority && power != .makeRules

theorem section_23_reserves_constitution_and_rulemaking_from_general_delegation :
    includedInGeneralDelegation .constituteAuthority = false ∧
    includedInGeneralDelegation .makeRules = false ∧ includedInGeneralDelegation .other = true := by
  decide

-- B01. These are the actors named in the three printed texts.
inductive StandardsActor where
  | bureau
  | executiveCommittee
  deriving DecidableEq

def section39Maker : StandardsActor := .executiveCommittee
def scientificRecitalMaker : StandardsActor := .bureau
def laboratoryRecitalMaker : StandardsActor := .bureau

theorem both_recruitment_recitals_name_a_different_actor_than_section_39 :
    scientificRecitalMaker = laboratoryRecitalMaker ∧ scientificRecitalMaker ≠ section39Maker := by
  decide

-- B02. Both relaxation clauses expressly call for Central Government approval.
def scientificRelaxationActor : StandardsActor := .executiveCommittee
def laboratoryRelaxationActor : StandardsActor := .bureau
def scientificRelaxationRequiresApproval : Bool := true
def laboratoryRelaxationRequiresApproval : Bool := true

theorem the_recruitment_relaxation_clauses_use_different_actors_and_share_approval :
    scientificRelaxationActor ≠ laboratoryRelaxationActor ∧
    scientificRelaxationRequiresApproval = true ∧ laboratoryRelaxationRequiresApproval = true := by
  decide

-- B03. Appointment is separate from making regulations or relaxing them.
inductive RecruitmentOfficer where
  | directorGeneral
  | deputyDirectorGeneralAdministration
  deriving DecidableEq

def scientificAppointmentOfficer : RecruitmentOfficer := .directorGeneral
def laboratoryAppointmentOfficer : RecruitmentOfficer := .deputyDirectorGeneralAdministration

theorem the_two_recruitment_sets_name_different_appointing_officers :
    scientificAppointmentOfficer ≠ laboratoryAppointmentOfficer := by
  decide

-- B04. Section 25(3)'s notification reference points to section 16(1).
def standardsPolicyTarget : Nat × Nat := (16, 1)
def compulsoryStandardAddress : Nat × Nat := (16, 1)
def standardMarkProhibitionSection : Nat := 17

theorem the_policy_notification_reference_points_to_the_compulsory_standard_provision :
    standardsPolicyTarget = compulsoryStandardAddress ∧
    compulsoryStandardAddress.1 ≠ standardMarkProhibitionSection := by
  decide

-- FT01. The two titles are tokenized with the Gazette's ampersand kept as a token.
def gazetteTradeTitle : List String :=
  ["foreign", "trade", "development", "&", "regulation", "act", "1992"]
def parentTradeTitle : List String :=
  ["foreign", "trade", "development", "and", "regulation", "act", "1992"]
def normalizeAmpersand (words : List String) : List String :=
  words.map fun word => if word == "&" then "and" else word

theorem the_ampersand_variant_can_join_the_numbered_foreign_trade_act :
    gazetteTradeTitle ≠ parentTradeTitle ∧ normalizeAmpersand gazetteTradeTitle = parentTradeTitle := by
  decide

-- FT02. The signature line of the sample order differs from its named operative actor.
def sectionsReservedFromDelegation : List Nat := [3, 5, 15, 16, 19]
def sampleTradeNoticePower : Nat := 5
def sampleTradeNamedMaker : String := "Central Government"
def sampleTradeSignerRole : String := "Director General of Foreign Trade"

theorem the_section_five_power_is_reserved_despite_the_dgft_signature_block :
    sectionsReservedFromDelegation.contains sampleTradeNoticePower = true ∧
    sampleTradeNamedMaker ≠ sampleTradeSignerRole := by
  decide

-- FT03. The deeming provision speaks of goods even after subsection (2) was amended.
inductive TradeSubject where | goods | service | technology
  deriving DecidableEq

def underExpandedTradeOrder (subject : TradeSubject) (provisoApplies : Bool) : Bool :=
  subject == .goods || provisoApplies

def customsDeemingAddress (subject : TradeSubject) : Bool := subject == .goods

theorem the_expanded_trade_order_does_not_rewrite_the_goods_deeming_text :
    underExpandedTradeOrder .service true = true ∧ underExpandedTradeOrder .technology true = true ∧
    customsDeemingAddress .goods = true ∧ customsDeemingAddress .service = false ∧
    customsDeemingAddress .technology = false := by
  decide

-- FT04. The order applies a consignment-level, inclusive value comparison.
def rcmcExemptionCeiling : Nat := 300000
def rcmcValueTest (fobRupees : Nat) : Bool := decide (fobRupees ≤ rcmcExemptionCeiling)

theorem the_rcmc_exemption_includes_the_ceiling :
    rcmcValueTest 300000 = true ∧ rcmcValueTest 300001 = false := by
  decide

-- FT05. Compare the apparent target in the title field and the target in the Gazette body.
def historicalCatalogueTarget : String := "Act 22 of 1992"
def historicalOperativeTarget : String := "Notification 38 (RE-2007)/2004-2009"

theorem the_2008_policy_order_changes_a_notification_under_the_act :
    historicalCatalogueTarget ≠ historicalOperativeTarget := by
  decide

-- EC01. The March order supplied its own inclusive endpoint.
def temporaryScheduleEnd : Nat := 20200630

def withinTemporarySchedulePeriod (day : Nat) : Bool :=
  decide (20200313 ≤ day ∧ day ≤ temporaryScheduleEnd)

theorem the_2020_schedule_order_has_a_bounded_stated_period :
    withinTemporarySchedulePeriod 20200312 = false ∧ withinTemporarySchedulePeriod 20200313 = true ∧
    withinTemporarySchedulePeriod 20200630 = true ∧ withinTemporarySchedulePeriod 20200701 = false := by
  decide

-- EC02. The repeal Act deletes an identified subsection.
def commodityDeletedSubsections : List String := ["1A"]

theorem the_farm_laws_repeal_omits_the_named_essential_commodities_subsection :
    commodityDeletedSubsections.contains "1A" = true ∧
    commodityDeletedSubsections.contains "1" = false ∧ commodityDeletedSubsections.contains "2" = false := by
  decide

-- EC03. Use the word actually typeset in G.S.R. 280(E).
def printedSugarSavingWord : String := "expect"
def ordinarySavingWord : String := "except"

theorem the_sugar_order_uses_a_different_word_in_its_saving_phrase :
    printedSugarSavingWord ≠ ordinarySavingWord := by
  decide

-- EC04. The three older images all have a readable Act year of 1955.
def extractedHistoricalActYears : List Nat := [1055, 1055, 1935]
def historicalActYearsOnPage : List Nat := [1955, 1955, 1955]

theorem the_historical_gazette_images_correct_three_text_layer_years :
    extractedHistoricalActYears.length = 3 ∧
    (extractedHistoricalActYears.zip historicalActYearsOnPage).all
      (fun (extracted, printed) => extracted != printed) = true ∧
    historicalActYearsOnPage.all (· == 1955) = true := by
  decide

end IndiaCentralGazetteAuthorities
