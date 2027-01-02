/-
  SOURCE-VARIANT-AUTHORITY-AUDIT.md records the editions and transcriptions.
  Dates use YYYYMMDD. The models use the stated legal conditions as inputs.
-/

namespace IndiaSourceVariantAuthorities

def planningActTitleWord : String := "Planning"
def october9TitleWord : String := "Panning"
def october28TitleWord : String := "Panning"
def planningActNumber : Nat × Nat := (35, 1972)
def october9ActNumber : Nat × Nat := (35, 1972)
def october28ActNumber : Nat × Nat := (35, 1972)

theorem both_tamil_nadu_recitals_misspell_the_identified_act :
    october9TitleWord ≠ planningActTitleWord ∧
      october28TitleWord ≠ planningActTitleWord ∧
      october9ActNumber = planningActNumber ∧ october28ActNumber = planningActNumber := by
  decide

def extraordinaryGovernmentOrder : Nat × Nat := (179, 20261007)
def ordinaryGovernmentOrder : Nat × Nat := (179, 20261007)
def extraordinarySro : String := "A-18(a)/2026"
def ordinarySro : String := "A-20/2026"
def extraordinaryPublication : Nat := 20261009
def ordinaryPublication : Nat := 20261028

theorem one_tamil_nadu_order_appears_under_two_sro_numbers :
    extraordinaryGovernmentOrder = ordinaryGovernmentOrder ∧
      extraordinarySro ≠ ordinarySro ∧ extraordinaryPublication < ordinaryPublication := by
  decide

structure DeclarationFacts where
  madeOrSubscribed : Bool
  receivableByLawAsEvidence : Bool
  materiallyFalse : Bool
  knowsOrBelievesFalseOrDoesNotBelieveTrue : Bool

def section236Elements (facts : DeclarationFacts) : Prop :=
  facts.madeOrSubscribed = true ∧ facts.receivableByLawAsEvidence = true ∧
    facts.materiallyFalse = true ∧ facts.knowsOrBelievesFalseOrDoesNotBelieveTrue = true

def applicantDeclaration : DeclarationFacts := ⟨true, true, true, true⟩
def certifierDeclaration : DeclarationFacts := ⟨true, true, true, false⟩

theorem one_declarants_knowledge_does_not_supply_the_others_section_236_elements :
    section236Elements applicantDeclaration ∧ ¬ section236Elements certifierDeclaration := by
  exact ⟨⟨rfl, rfl, rfl, rfl⟩, fun facts => Bool.noConfusion facts.2.2.2⟩

def miningEarlierTitle : String := "Regulation and Development"
def miningLaterTitle : String := "Development and Regulation"
def miningAmendmentEffectiveDay : Nat := 19991218
def miningCentralGazetteDay : Nat := 19580601
def miningKarnatakaGazetteDay : Nat := 20260902
def miningKarnatakaTitle : String := "Regulation and Development"
def miningEarlierActNumber : Nat × Nat := (67, 1957)
def miningKarnatakaActNumber : Nat × Nat := (67, 1957)

theorem the_post_amendment_karnataka_recital_uses_the_historical_mining_title :
    miningCentralGazetteDay < miningAmendmentEffectiveDay ∧
      miningAmendmentEffectiveDay < miningKarnatakaGazetteDay ∧
      miningKarnatakaTitle = miningEarlierTitle ∧ miningKarnatakaTitle ≠ miningLaterTitle ∧
      miningKarnatakaActNumber = miningEarlierActNumber := by
  decide

def boilersAssentDay : Nat := 20250404
def boilersCommencementDay : Nat := 20250501
def boilersRepealSection : Nat := 45
def boilersNoticeAppliesToWholeAct : Bool := true
def previousBoilerRulesContinueUntilReplaced : Bool := true

theorem boilers_repeal_takes_effect_with_commencement_and_rules_have_a_saving :
    boilersAssentDay < boilersCommencementDay ∧
      boilersNoticeAppliesToWholeAct = true ∧ boilersRepealSection = 45 ∧
        previousBoilerRulesContinueUntilReplaced = true := by
  decide

def ruralReplacementEffectiveDay : Nat := 20260701
def ruralEarlierActRepealDay : Nat := 20260701
def ruralCommencementNotification : Nat := 2382
def ruralRepealNotification : Nat := 2383
def ruralCommencementSection : Nat × Nat := (1, 2)
def ruralRepealSection : Nat × Nat := (37, 1)

theorem two_rural_employment_notifications_use_distinct_powers_on_the_same_day :
    ruralReplacementEffectiveDay = ruralEarlierActRepealDay ∧
      ruralCommencementNotification ≠ ruralRepealNotification ∧
      ruralCommencementSection ≠ ruralRepealSection := by
  decide

end IndiaSourceVariantAuthorities
