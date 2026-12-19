/-!
The heading kinds and line numbers come from the reviewed Gazette and corpus records.
A numbered heading for a new Act changes ownership from that line onwards.
-/

namespace IndiaActBoundaries

inductive Heading where
  | separateAct (number year : Nat)
  | quotedShortTitle

def ownerAt (fileAct : Nat × Nat) (headings : List (Nat × Heading)) (line : Nat) : Nat × Nat :=
  headings.foldl (fun owner (start, heading) =>
    match heading with
    | .separateAct number year => if start ≤ line then (number, year) else owner
    | .quotedShortTitle => owner) fileAct

def railwayHeadings : List (Nat × Heading) := [(83, .separateAct 14 1959)]

theorem reserve_bank_act_begins_inside_the_railway_amendment_file :
    ownerAt (13, 1959) railwayHeadings 81 = (13, 1959) ∧
      ownerAt (13, 1959) railwayHeadings 83 = (14, 1959) ∧
      ownerAt (13, 1959) railwayHeadings 91 = (14, 1959) := by decide

def compensationHeadings : List (Nat × Heading) := [(23, .separateAct 22 1959)]

theorem census_act_begins_inside_the_displaced_persons_amendment_file :
    ownerAt (21, 1959) compensationHeadings 21 = (21, 1959) ∧
      ownerAt (21, 1959) compensationHeadings 23 = (22, 1959) ∧
      ownerAt (21, 1959) compensationHeadings 31 = (22, 1959) := by decide

def hajHeadings : List (Nat × Heading) := [(151, .separateAct 52 1959)]

theorem penal_code_amendment_follows_the_haj_committee_repeal_and_savings :
    ownerAt (51, 1959) hajHeadings 149 = (51, 1959) ∧
      ownerAt (51, 1959) hajHeadings 151 = (52, 1959) ∧
      ownerAt (51, 1959) hajHeadings 165 = (52, 1959) := by decide

def hajSectionsIndexedInSeparateFiles : List Nat := List.range' 1 6
def hajDutiesOriginalSection : Nat := 9
def hajDutiesCorpusLabel : Nat := 8
def hajFurtherRetainedSections : List Nat := List.range' 10 10

def missingHajProvisions : List Nat :=
  let present := hajSectionsIndexedInSeparateFiles ++ [hajDutiesOriginalSection] ++ hajFurtherRetainedSections
  (List.range' 1 19).filter (fun provision => !present.contains provision)

theorem the_haj_transcription_loses_sections_seven_and_eight_and_mislabels_section_nine :
    missingHajProvisions = [7, 8] ∧ hajDutiesOriginalSection = 9 ∧ hajDutiesCorpusLabel = 8 ∧
      hajDutiesOriginalSection ≠ hajDutiesCorpusLabel := by decide

def printedPenalCodeAmendmentDate : Nat := 19591217
def copiedPenalCodeAmendmentDate : Nat := 19591211

theorem the_penal_code_amendment_date_in_the_haj_file_precedes_the_printed_assent_date :
    copiedPenalCodeAmendmentDate = 19591211 ∧ printedPenalCodeAmendmentDate = 19591217 ∧
      copiedPenalCodeAmendmentDate < printedPenalCodeAmendmentDate := by decide

def sugarFileHeadings : List (Nat × Heading) :=
  [(5, .separateAct 59 1959), (47, .separateAct 60 1959), (131, .separateAct 61 1959)]

theorem mineral_oils_act_begins_after_the_sugar_ordinance_repeal :
    ownerAt (58, 1959) sugarFileHeadings 3 = (58, 1959) ∧
      ownerAt (58, 1959) sugarFileHeadings 5 = (59, 1959) ∧
      ownerAt (58, 1959) sugarFileHeadings 13 = (59, 1959) := by decide

theorem indian_tariff_act_has_its_own_boundary_inside_the_sugar_file :
    ownerAt (58, 1959) sugarFileHeadings 45 = (59, 1959) ∧
      ownerAt (58, 1959) sugarFileHeadings 47 = (60, 1959) ∧
      ownerAt (58, 1959) sugarFileHeadings 57 = (60, 1959) := by decide

theorem the_married_womens_property_extension_has_its_own_boundary_inside_the_sugar_file :
    ownerAt (58, 1959) sugarFileHeadings 129 = (60, 1959) ∧
      ownerAt (58, 1959) sugarFileHeadings 131 = (61, 1959) ∧
      ownerAt (58, 1959) sugarFileHeadings 143 = (61, 1959) := by decide

def commercialCourtsQuotedHeading : List (Nat × Heading) := [(25, .quotedShortTitle)]

theorem the_commercial_courts_quoted_substitution_stays_in_the_amending_act :
    ownerAt (28, 2018) commercialCourtsQuotedHeading 23 = (28, 2018) ∧
      ownerAt (28, 2018) commercialCourtsQuotedHeading 25 = (28, 2018) := by decide

def maharashtraQuotedHeadings : List (Nat × Heading) :=
  [(51, .quotedShortTitle), (69, .quotedShortTitle), (79, .quotedShortTitle)]

theorem the_three_maharashtra_schedule_quotes_stay_in_the_same_amending_act :
    ownerAt (15, 1980) maharashtraQuotedHeadings 51 = (15, 1980) ∧
      ownerAt (15, 1980) maharashtraQuotedHeadings 69 = (15, 1980) ∧
      ownerAt (15, 1980) maharashtraQuotedHeadings 79 = (15, 1980) := by decide

end IndiaActBoundaries
