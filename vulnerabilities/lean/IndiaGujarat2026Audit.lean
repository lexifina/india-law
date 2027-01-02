import LegalProofs.History

/-!
# Gujarat Acts, commencement and delegated legislation

The source statements and the scope of each comparison are recorded in
`GUJARAT-2026-AUDIT.md`.
-/

set_option autoImplicit false

namespace Legal.IndiaGujarat2026Audit

private inductive DefinitionGroup where
  | general | marriage | succession | liveIn
  deriving DecidableEq

private def civilCodeSection3 : List (Nat × DefinitionGroup) :=
  [(1, .general), (1, .marriage), (2, .succession), (3, .liveIn)]

theorem gujarat_civil_code_repeats_subsection_one_in_section_three :
    (civilCodeSection3.filter (fun entry => entry.1 == 1)).map Prod.snd =
      [.general, .marriage] := by
  decide

private inductive ForumLocation where
  | insideGujarat | outsideGujarat
  deriving DecidableEq

private inductive DecreeClause where
  | a | b
  deriving DecidableEq

private def decreeClause : ForumLocation → DecreeClause
  | .insideGujarat => .a
  | .outsideGujarat => .b

private def section8Reference (courtLocation _marriageLocation : ForumLocation) : DecreeClause :=
  decreeClause courtLocation

private def section11Eligibility (_courtLocation marriageLocation : ForumLocation) : DecreeClause :=
  decreeClause marriageLocation

theorem gujarat_decree_registration_uses_two_different_location_tests
    (courtLocation marriageLocation : ForumLocation)
    (differentLocations : courtLocation ≠ marriageLocation) :
    section8Reference courtLocation marriageLocation ≠
      section11Eligibility courtLocation marriageLocation := by
  cases courtLocation <;> cases marriageLocation
  · exact (differentLocations rfl).elim
  · decide
  · decide
  · exact (differentLocations rfl).elim

private inductive StatementScope where
  | obligatory | optional | outsideScope
  deriving DecidableEq

private def section384Scope (location : ForumLocation) (gujaratResident : Bool) : StatementScope :=
  match location with
  | .insideGujarat => .obligatory
  | .outsideGujarat => if gujaratResident then .optional else .outsideScope

private def section387UnqualifiedScope (partnersInLiveInRelationship : Bool) : StatementScope :=
  if partnersInLiveInRelationship then .obligatory else .outsideScope

theorem gujarat_live_in_scope_differs_for_residents_outside_the_state :
    section384Scope .outsideGujarat true = .optional ∧
      section387UnqualifiedScope true = .obligatory ∧
      section384Scope .outsideGujarat true ≠ section387UnqualifiedScope true := by
  decide

private def liveInFilingMonths : Nat := 1

private def liveInClockElapsed (entryMonth checkedMonth : Nat) : Prop :=
  entryMonth + liveInFilingMonths < checkedMonth

theorem gujarat_live_in_entry_clock_can_elapse_before_commencement
    (entryMonth commencementMonth : Nat)
    (twoFullMonthsBeforeCommencement : entryMonth + 2 ≤ commencementMonth) :
    liveInClockElapsed entryMonth commencementMonth ∧
      ¬ liveInClockElapsed commencementMonth commencementMonth := by
  constructor
  · change entryMonth + 1 < commencementMonth
    exact Nat.lt_of_succ_le twoFullMonthsBeforeCommencement
  · exact Nat.not_lt_of_ge (Nat.le_add_right _ _)

private inductive CourtFeeAct where
  | courtFees1870 | bombayCourtFees1959 | gujaratCourtFees2004
  deriving DecidableEq

private def section373FeeReference : CourtFeeAct := .courtFees1870

private def generalGujaratCourtFeeReplacements : List (CourtFeeAct × CourtFeeAct) :=
  [(.courtFees1870, .bombayCourtFees1959), (.bombayCourtFees1959, .gujaratCourtFees2004)]

theorem gujarat_succession_deposit_names_a_predecessor_fee_act :
    (generalGujaratCourtFeeReplacements.lookup section373FeeReference).bind
      (generalGujaratCourtFeeReplacements.lookup ·) = some .gujaratCourtFees2004 ∧
      section373FeeReference ≠ .gujaratCourtFees2004 := by
  decide

-- Elapsed calendar days from 1 January 2026. Any earlier shop start can
-- be represented by day zero because only the later date is selected.
private def appointedBusinessActDay : Nat := 304
private def commencementNoticeSignatureDay : Nat := 306
private def commencementNoticeGazetteDay : Nat := 334
private def publicServicesRulesGazetteDay : Nat := 331
private def shopRegistrationDays : Nat := 60

private def shopRegistrationDeadline (businessStartDay : Nat) : Nat :=
  let laterDay :=
    if businessStartDay ≤ appointedBusinessActDay then appointedBusinessActDay else businessStartDay
  laterDay + shopRegistrationDays

theorem gujarat_shop_clock_has_elapsed_thirty_days_at_the_commencement_gazette
    (businessStartDay : Nat) (alreadyOperating : businessStartDay ≤ appointedBusinessActDay) :
    appointedBusinessActDay < commencementNoticeSignatureDay ∧
      commencementNoticeSignatureDay < commencementNoticeGazetteDay ∧
      commencementNoticeGazetteDay - appointedBusinessActDay = 30 ∧
      shopRegistrationDeadline businessStartDay - commencementNoticeGazetteDay = 30 := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  unfold shopRegistrationDeadline
  rw [ite_eq_left alreadyOperating]
  decide

private def publicServicesAppealDays : Nat := 45

private def rule13DisposalDeadline (deemedAppealDay applicantFilingDay : Option Nat) : Option Nat :=
  (deemedAppealDay.or applicantFilingDay).map (· + publicServicesAppealDays)

private def section11AutomaticSecondAppeal (deadlinePassed decisionGiven : Bool) : Bool :=
  deadlinePassed && !decisionGiven

private def rule15ApplicantSecondAppeal (applicantFilingDay : Option Nat) : Bool :=
  applicantFilingDay.isSome

theorem gujarat_auto_escalation_has_no_applicant_filing_date
    (autoEscalationDay : Nat) :
    publicServicesRulesGazetteDay + 3 = commencementNoticeGazetteDay ∧
      rule13DisposalDeadline none none = none ∧
      rule13DisposalDeadline (some autoEscalationDay) none =
        some (autoEscalationDay + 45) ∧
      section11AutomaticSecondAppeal true false = true ∧
      rule15ApplicantSecondAppeal none = false := by
  exact ⟨by decide, rfl, rfl, rfl, rfl⟩

private inductive ShopSubmission where
  | registration | intimation
  deriving DecidableEq

private def submissionFor (threshold workers : Nat) : ShopSubmission :=
  if threshold ≤ workers then .registration else .intimation

private def newShopActThreshold : Nat := 20
private def printedShopRulesThreshold : Nat := 10

theorem gujarat_shop_rules_and_act_route_ten_to_nineteen_workers_differently
    (workers : Nat) (atLeastTen : 10 ≤ workers) (belowTwenty : workers < 20) :
    submissionFor newShopActThreshold workers = .intimation ∧
      submissionFor printedShopRulesThreshold workers = .registration := by
  exact ⟨ite_eq_right (Nat.not_le_of_lt belowTwenty), ite_eq_left atLeastTen⟩

private inductive TeacherRuleSubject where
  | constitution | requisitions | eligibility | minimumTestMarks | ranking
  deriving DecidableEq

private def teacherRuleSubjects : List (Nat × TeacherRuleSubject) :=
  [(6, .eligibility), (7, .constitution), (8, .requisitions)]

private def teacherSubruleSubjects : List ((Nat × Nat) × TeacherRuleSubject) :=
  [((10, 1), .minimumTestMarks), ((12, 1), .ranking)]

private def selectionCommitteeDefinitionReference : Nat := 8
private def unqualifiedListReference : Nat × Nat := (12, 1)

theorem gujarat_teacher_committee_definition_points_to_vacancy_requisitions :
    teacherRuleSubjects.lookup selectionCommitteeDefinitionReference = some .requisitions ∧
      teacherRuleSubjects.lookup 7 = some .constitution := by
  decide

theorem gujarat_unqualified_teacher_list_points_to_ranking :
    teacherSubruleSubjects.lookup unqualifiedListReference = some .ranking ∧
      teacherRuleSubjects.lookup 6 = some .eligibility ∧
      teacherSubruleSubjects.lookup (10, 1) = some .minimumTestMarks := by
  decide

private def educationFireDocumentRequired (applyingForSchoolRegistration : Bool) : Prop :=
  applyingForSchoolRegistration = true

private def educationalHeightThreshold : Nat := 9
private def educationalAreaThreshold : Nat := 500
private def highRiseThreshold : Nat := 15

private def fireRulesEducationCertificate (height area : Nat) : Prop :=
  educationalHeightThreshold ≤ height ∨ educationalAreaThreshold < area

private def fireFeeTableSchoolCertificate (height area : Nat) : Prop :=
  (educationalHeightThreshold < height ∧ height < highRiseThreshold) ∨
    educationalAreaThreshold < area ∨ highRiseThreshold ≤ height

theorem gujarat_school_registration_demands_fire_document_below_fire_rule_thresholds
    (height area : Nat) (lowBuilding : height < educationalHeightThreshold)
    (smallBuilding : area ≤ educationalAreaThreshold) :
    educationFireDocumentRequired true ∧ ¬ fireRulesEducationCertificate height area := by
  exact ⟨rfl, fun required => required.elim
    (Nat.not_le_of_lt lowBuilding) (Nat.not_lt_of_ge smallBuilding)⟩

theorem gujarat_fire_rules_and_fee_table_split_at_exactly_nine_metres
    (area : Nat) (smallBuilding : area ≤ educationalAreaThreshold) :
    fireRulesEducationCertificate 9 area ∧ ¬ fireFeeTableSchoolCertificate 9 area := by
  refine ⟨Or.inl (Nat.le_refl _), ?_⟩
  rintro (⟨aboveNine, _⟩ | aboveArea | highRise)
  · exact Nat.lt_irrefl _ aboveNine
  · exact Nat.not_lt_of_ge smallBuilding aboveArea
  · exact (by decide : ¬ highRiseThreshold ≤ educationalHeightThreshold) highRise

private inductive DevelopmentUse where
  | mercantile2 | health2
  deriving DecidableEq

private def includesIndoorHospital : DevelopmentUse → Nat → Prop
  | .mercantile2, beds => 0 < beds ∧ beds ≤ 20
  | .health2, beds => 0 < beds ∧ beds ≤ 20

private def rah1SpecificFloorShareLimit : DevelopmentUse → Option Nat
  | .mercantile2 => some 10
  | .health2 => none

private def satisfiesRah1CategoryLimit (use : DevelopmentUse) (floorShare : Nat) : Prop :=
  match rah1SpecificFloorShareLimit use with
  | some limit => floorShare ≤ limit
  | none => True

theorem gujarat_rah1_hospital_use_has_two_categories_with_different_caps
    (beds : Nat) (positiveCapacity : 0 < beds) (withinBedLimit : beds ≤ 20) :
    includesIndoorHospital .mercantile2 beds ∧ includesIndoorHospital .health2 beds ∧
      ¬ satisfiesRah1CategoryLimit .mercantile2 11 ∧
      satisfiesRah1CategoryLimit .health2 11 := by
  refine ⟨⟨positiveCapacity, withinBedLimit⟩, ⟨positiveCapacity, withinBedLimit⟩, ?_, trivial⟩
  change ¬ 11 ≤ 10
  decide

end Legal.IndiaGujarat2026Audit

#print axioms Legal.IndiaGujarat2026Audit.gujarat_civil_code_repeats_subsection_one_in_section_three
#print axioms Legal.IndiaGujarat2026Audit.gujarat_decree_registration_uses_two_different_location_tests
#print axioms Legal.IndiaGujarat2026Audit.gujarat_live_in_scope_differs_for_residents_outside_the_state
#print axioms Legal.IndiaGujarat2026Audit.gujarat_live_in_entry_clock_can_elapse_before_commencement
#print axioms Legal.IndiaGujarat2026Audit.gujarat_succession_deposit_names_a_predecessor_fee_act
#print axioms Legal.IndiaGujarat2026Audit.gujarat_shop_clock_has_elapsed_thirty_days_at_the_commencement_gazette
#print axioms Legal.IndiaGujarat2026Audit.gujarat_auto_escalation_has_no_applicant_filing_date
#print axioms Legal.IndiaGujarat2026Audit.gujarat_shop_rules_and_act_route_ten_to_nineteen_workers_differently
#print axioms Legal.IndiaGujarat2026Audit.gujarat_teacher_committee_definition_points_to_vacancy_requisitions
#print axioms Legal.IndiaGujarat2026Audit.gujarat_unqualified_teacher_list_points_to_ranking
#print axioms Legal.IndiaGujarat2026Audit.gujarat_school_registration_demands_fire_document_below_fire_rule_thresholds
#print axioms Legal.IndiaGujarat2026Audit.gujarat_fire_rules_and_fee_table_split_at_exactly_nine_metres
#print axioms Legal.IndiaGujarat2026Audit.gujarat_rah1_hospital_use_has_two_categories_with_different_caps
