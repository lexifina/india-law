import LegalProofs.History

/-!
# References in Indian central legislation

The findings and primary sources are listed in `vulnerabilities/README.md`. The definitions below record the relevant
numbering, subjects and commencement dates from those sources. The theorems check the literal references against those
facts. Alternative powers, savings and judicial interpretations are addressed in the report.
-/

set_option autoImplicit false

namespace Legal.IndiaReferences

private def checkedOn : Date := 20261208

/-! ## References to omitted provisions or events -/

-- Delhi Act 6 of 2003 replaced section 124 and omitted section 126 from 1 August 2003.
-- The May 2026 India Code text of section 170(a) still specifies both former events.
private def delhi124Authentication : RefFlag where
  citing := [(20260515, true)]
  target := [(20030801, false), (20030731, true)]

private def delhi126Amendment : RefFlag where
  citing := [(20260515, true)]
  target := [(20030801, false), (20030731, true)]

theorem delhi_appeal_events_missing :
    delhi124Authentication.certified checkedOn = true ∧
    delhi126Amendment.certified checkedOn = true := by decide

-- Finance Act, 2017, section 169(d) omitted IT Act section 52A from 26 May 2017.
-- The 2025 consolidation still prints the reference in section 87(2)(w).
private def itTribunalPowers : RefFlag where
  citing := [(20250627, true)]
  target := [(20170526, false), (20170525, true)]

theorem it_rulemaking_target_omitted :
    itTribunalPowers.certified checkedOn = true := by decide

-- Jan Vishwas Act 8 of 2026, Schedule item 61, and S.O. 2796(E) removed PNGRB Act section 44 on 2 June 2026.
-- The September 2026 consolidation still prints the reference in section 57(3).
private def petroleumCognizability : RefFlag where
  citing := [(20260927, true)]
  target := [(20260602, false), (20260601, true)]

theorem petroleum_list_target_omitted :
    petroleumCognizability.certified checkedOn = true := by decide

/-! ## References to clauses never enacted at the cited location -/

-- Carriage by Road Act section 20(2)(b) names (4)(d) of section 4. The lettered clauses of section 4 are under (7).
private def carrierEligibilityReference : Nat × String := (4, "d")
private def carrierRegistrationClauses : List (Nat × String) := [(7, "a"), (7, "b"), (7, "c"), (7, "d")]

theorem carriage_eligibility_clause_missing :
    carrierRegistrationClauses.contains carrierEligibilityReference = false ∧
    carrierRegistrationClauses.contains (7, "d") = true := by decide

-- IBC section 240(2)(zzj) names clause (f) of section 208(2). That subsection lists (a) through (e).
private def professionalFunctionsReference : String := "f"
private def professionalConductClauses : List String := ["a", "b", "c", "d", "e"]

theorem ibc_professional_functions_clause_missing :
    professionalConductClauses.contains professionalFunctionsReference = false ∧
    professionalConductClauses.contains "e" = true := by decide

/-! ## References that resolve to the wrong subject -/

private inductive Subject where
  | curriculum | boardCommittees | membershipEnrolment | restitution | disciplinaryAppeal
  deriving DecidableEq

private def lookupSubject (clauses : List (String × Subject)) (name : String) : Option Subject :=
  clauses.findSome? fun (label, subject) => if label = name then some subject else none

-- IBC section 240(2)(zzg) cites clause (l) of section 196 without a subsection number.
-- The two clauses labelled (l), and the actual curriculum clause, are recorded below.
private def curriculumReference : String := "l"
private def ibc196_1Subjects : List (String × Subject) := [("e", .curriculum), ("l", .boardCommittees)]
private def ibc196_2Subjects : List (String × Subject) := [("l", .membershipEnrolment)]

theorem ibc_curriculum_reference_mismatch :
    some Subject.curriculum ∉
      [lookupSubject ibc196_1Subjects curriculumReference, lookupSubject ibc196_2Subjects curriculumReference] ∧
    lookupSubject ibc196_1Subjects "e" = some .curriculum := by decide

-- IBC section 240(2)(zzzb) cites section 220(7). Section 220(6) covers restitution, and Act 6 of 2026 put the appeal
-- in subsection (7) from 26 May 2026 under S.O. 2625(E).
private def restitutionReference : Nat := 7
private def disciplinaryAppealCommenced : Date := 20260526

private def ibc220Subject (d : Date) (subsection : Nat) : Option Subject :=
  if subsection = 6 ∧ 20161115 ≤ d then some .restitution
  else if subsection = 7 ∧ disciplinaryAppealCommenced ≤ d then some .disciplinaryAppeal
  else none

theorem ibc_restitution_reference_before_appeal (d : Date) (inForce : 20161115 ≤ d)
    (beforeAppeal : d < disciplinaryAppealCommenced) :
    ibc220Subject d restitutionReference = none ∧ ibc220Subject d 6 = some .restitution := by
  simp [ibc220Subject, restitutionReference, inForce, Nat.not_le.mpr beforeAppeal]

theorem ibc_restitution_reference_after_appeal (d : Date) (appealInForce : disciplinaryAppealCommenced ≤ d) :
    ibc220Subject d restitutionReference = some .disciplinaryAppeal ∧
    ibc220Subject d 6 = some .restitution := by
  have restitutionInForce : 20161115 ≤ d := Nat.le_trans (by decide : 20161115 ≤ disciplinaryAppealCommenced) appealInForce
  simp [ibc220Subject, restitutionReference, appealInForce, restitutionInForce]

#print axioms delhi_appeal_events_missing
#print axioms it_rulemaking_target_omitted
#print axioms petroleum_list_target_omitted
#print axioms carriage_eligibility_clause_missing
#print axioms ibc_professional_functions_clause_missing
#print axioms ibc_curriculum_reference_mismatch
#print axioms ibc_restitution_reference_before_appeal
#print axioms ibc_restitution_reference_after_appeal

end Legal.IndiaReferences
