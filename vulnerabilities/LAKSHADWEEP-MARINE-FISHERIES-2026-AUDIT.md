# Lakshadweep marine fisheries regulation and rules, 2026

The October 1 Lakshadweep Gazette republishes the February 20 Regulation and its February corrigendum. The same issue contains 15 rules, seven fisheries forms and eight numbered notifications. This pass indexes all 27 original sections and checks the rules and forms against the parent addresses, then reads the operative provisions for authority, timing, jurisdiction, fees and transitions. The February corrigendum addresses four spellings in the preamble. The October issue includes the original preamble and the correction on separate pages. [October Gazette](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf) · [Original Regulation](https://egazette.gov.in/WriteReadData/2026/270376.pdf) · [February corrigendum](https://egazette.gov.in/WriteReadData/2026/270531.pdf) · [Sources](data/lakshadweep-fisheries-2026/sources.csv)

The existing rules and forms checker produced one numbering signal under rule 4. The second `(1)` labels the first column of the fee table. The printed rule’s subrules run from (1) to (4). [Fee table](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=18) · [Numbering signal](data/lakshadweep-fisheries-2026/rule-address-candidates.csv)

## Findings and checks

### 1. The rules’ publication date and the parent Regulation’s appointed date are separate

Section 1(3) requires the Administrator to appoint a date in the Union territory Gazette. The October cover republishes the Regulation for general information, while rule 1(2) gives publication as the date for the rules. Sections 3(50) and 22 of the General Clauses Act allow powers under an article 240 Regulation to be used to prepare rules before commencement and hold their operation until the parent starts. The October issue and the public sources reviewed through 10 December 2026 did not establish a separate appointment. The filtered Gazette portal also failed to return the known October issue, so its search results leave coverage gaps. [Regulation section 1](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=1) · [Republication](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=1) · [Rules commencement](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=17) · [General Clauses Act section 22](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/1897.10.pdf#page=14) · [Territory Gazette listing](https://lakshadweep.gov.in/document-category/gazatte-notifications/) · [Gazette search portal](https://egazette.utl.gov.in/)

`publication_of_rules_is_independent_of_parent_commencement` checks what the model returns when an appointment is unknown, later than publication or earlier than publication. It assumes the statutory commencement condition and does not assign an actual appointment date.

### 2. The adjudication order points to the Appellate Authority’s review power

Section 13(7) tells the adjudicating officer to pass an order under section 17 or dismiss the proceeding. Section 17 gives the Appellate Authority review powers over an adjudicating officer’s order where no section 16 appeal was filed. Section 15 contains the adjudicating officer’s penalty and disposal powers. Rule 11(6) directs the reasoned order through section 13(7) read with section 15. The two printed routes name different sections and different decision-makers. [Order provision](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=8) · [Penalty provision](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=9) · [Review provision](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=11) · [Rule 11](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=20)

`adjudication_order_points_to_appellate_review` checks the transcribed addresses and compares the named offices. It leaves the legal construction of section 13(7) with the statute and rules.

### 3. The abandoned-vessel rule starts the period at seizure

Under the second proviso to section 13(5), the six-month period to apply for release runs from receipt of the show-cause notice. Rule 12(1) measures six months of being unclaimed from seizure and also allows the initiation of disposal proceedings when release conditions have been breached. If the notice is received after seizure, the rule’s date can arrive while the statutory period remains open. Section 15(1) supplies a separate consequence for an adjudicated unlicensed-vessel contravention and measures release against presentation of a valid licence. [Notice and abandonment](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=8) · [Unlicensed-vessel penalty](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=9) · [Disposal rule](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=20)

`disposal_period_starts_earlier_when_notice_follows_seizure` proves the order of the two endpoints for a common period measured from different dates. It assumes that receipt follows seizure and leaves calendar counting and the legal effect of initiation to the applicable law.

### 4. The port-movement rule names a different destination recipient

Section 8 specifies the original licensing officer and the destination port authority. Section 24(2)(j) repeats those roles. Rule 6(2) specifies the original licensing officer and the authorised officer for the destination port. The difference matters where the destination authorised officer and port authority are separate. [Section 8](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=6) · [Delegation](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=13) · [Rule 6](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=19)

`port_movement_rule_names_a_different_destination_recipient` checks which role each recipient list expressly names. It assumes distinct role labels and allows that an individual can perform both roles.

### 5. Seizure reports and release depend on different deadlines

Section 12(1) delegates the reporting deadline for a vessel and fish. Rule 8 gives seven days, with a recorded sufficient-cause exception. Section 12(3) sets seven days in the Regulation itself for gear or devices and has no express equivalent exception. Section 13(4) separately requires release of the vessel or gear if no show-cause notice is issued within fourteen days of seizure. Rule 10 uses the same report form across seizure categories. [Section 12 and release proviso](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=7) · [Rules 8 and 10](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=19)

`vessel_and_gear_reports_have_different_extensions` checks the different effect of recorded cause on day eight and the independent notice boundary in a model that counts elapsed days.

### 6. The licence appeal has no corresponding form or procedure in the October rules

Section 11(1) provides an appeal to the adjudicating officer from specified licensing and security decisions and refers to a prescribed form and manner. Section 24(2)(l) identifies the subject for rulemaking. Form III in the October issue communicates a refusal. The 15 rules and seven forms supply no dedicated section 11 appeal form or filing manner. Section 16 has a separate appeal to the Appellate Authority from orders of the adjudicating officer. [First appeal](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=6) · [Delegated subject](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=13) · [Appeal from the adjudicator](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=10) · [Refusal form](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=25) · [Forms inventory](data/lakshadweep-fisheries-2026/forms.csv)

`listed_forms_do_not_include_the_section_eleven_appeal` checks the two statutory addresses and the form subjects. It takes the October inventory as its scope and leaves other routes or subsequent instructions open.

### 7. The October licence form and fee table cover vessels

Section 6(6) requires a licence to establish or operate an offshore platform. Section 6(9) calls for a prescribed form, particulars and fee for both section 6(3) vessel applications and section 6(8) platform applications. Rule 4, Form I and the published fee table cover vessel use. The October package includes no form or price row identifying the platform application branch. [Platform licence obligation](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=4) · [Both applications](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=5) · [Fee table](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=18) · [Application form](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=23)

`offshore_application_has_no_matching_printed_form` checks that section 6(8) is one of the branches needing prescribed particulars and compares it with the published form subjects. The fee-table reading is recorded separately in the source evidence.

### 8. The package leaves interim detention and release details unspecified

Sections 12(2) and 13(5) refer respectively to a prescribed place and manner of detention and prescribed conditions for release on bond or other security. Section 24(2)(n) and (r) names both subjects. Rules 8 to 13 cover reports, inquiry, fish disposal, abandonment and gear destruction. They do not prescribe the detention place and manner or interim bond conditions. The security deposit for a new fishing licence in rule 4 serves a different purpose. [Detention](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=7) · [Bond release](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=8) · [Delegated subjects](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=13) · [Procedural rules](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=19) · [Licence deposit](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=18)

`listed_seizure_rules_leave_out_detention_and_interim_bond_procedures` checks two missing topics against the classified October seizure rules. It assumes those published rules define the inventory being checked.

### 9. The voyage-report rule expressly names the master

Section 9 and its rulemaking paragraph identify the owner as the person furnishing voyage reports. Rule 7(1) says owner or master and sets a monthly date. Form V accepts either signature. This leaves a textual question about whether the master can perform the owner’s duty or is independently obliged to report when the roles are held by different people. [Section 9](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=6) · [Rulemaking paragraph](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=13) · [Rule 7](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=19) · [Form V](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=27)

`voyage_report_rule_also_names_the_master` checks the role’s presence in the two texts. It makes no finding about individual liability.

### 10. The October text keeps the former Merchant Shipping registration address

Section 2(q) and both limbs of section 6(4) refer to the Merchant Shipping Act, 1958. That Act was still current when the Regulation was promulgated on 20 February. On 15 March 2026 the Merchant and Coastal Shipping Acts of 2025 replaced the 1958 Act. The registration provisions in Part III of the 2025 Merchant Shipping Act apply to fishing vessels through section 261, subject to the Act’s scope and exceptions. Section 324(2)(c) and (f) provides construction and registration savings and section 8 of the General Clauses Act can apply to corresponding re-enactments. The October text still uses the old address for the owner and licensing test. [October sections 2 and 6](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=2) · [Licensing test](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=4) · [15 March commencement](https://shipmin.gov.in/sites/default/files/MS%20Act%202025_merged.pdf#page=1) · [Part XIII application](https://shipmin.gov.in/sites/default/files/MS%20Act%202025_merged.pdf#page=89) · [Savings](https://shipmin.gov.in/sites/default/files/MS%20Act%202025_merged.pdf#page=118) · [Coastal Shipping section 42](https://shipmin.gov.in/sites/default/files/Coastal%20Shipping%20Act%202025.pdf#page=14)

`republished_fisheries_text_retains_old_shipping_registration_reference` checks the order of the three recorded dates and the two Act years. Transition rules and eligibility for a specific vessel are outside that comparison.

### 11. The paper movement form names Aadhaar as its crew identification field

Form IV asks for the crew’s names, Aadhaar IDs and mobile numbers. Section 14(2) contemplates Aadhaar or another viable means notified by the Administrator for the distinct obligation to carry proof of identity. Rule 6 allows a digital channel approved by the Department, and the paper form supplies no printed way to state an alternative crew ID. This is a difference in the fields and the two obligations. [Identity provision](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=8) · [Rule 6](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=19) · [Form IV](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=26)

`movement_form_does_not_list_the_statutory_identity_alternative` checks the named identification options. It assumes the paper form’s printed fields and leaves the treatment of any alternative notifications or digital submissions open.

### 12. Two rows can describe the same motorised recreational craft

Rule 4(2) attaches the fee to the vessel classification and rule 4(3) adds a security deposit for a new licence. Row 2 gives ₹500 and ₹2,500 for motorised fishing craft no longer than ten metres. Row 7 gives ₹5,000 and ₹20,000 for recreational fishing craft. The Regulation includes recreational fishing in its fishing definition. A motorised recreational fishing craft of nine metres fits the literal wording of both rows, and the table states no priority for that overlap. [Fishing definition](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=2) · [Fees and security table](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=18)

`short_motorised_recreational_craft_can_match_both_fee_rows` evaluates the two predicates for that example and checks both amounts. It assumes the example is eligible to be classified as a recreational fishing craft and does not set the amount payable.

### 13. The rules’ explanatory note points to the recovery section

The enacting citation in the rules correctly names section 24. Their explanatory note says section 23 provides rulemaking authority. Section 23 is recovery of dues, including penalties and other sums. The note is expressly outside the operative rules. [Rules preamble](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=17) · [Explanatory note](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=22) · [Recovery](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=12) · [Rulemaking](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=13)

`explanatory_note_points_to_recovery_instead_of_rulemaking` compares the two printed section numbers with the provision topics.

### 14. The adjudicator and appellate notices cite the authorised-officer section

Section 3 confers powers to authorise officers for the authorised-officer role. Notices (2) and (3) cite that section with the relevant definitions in section 2. Those definitions in turn identify the specific powers in sections 13(2) and 16(1). The specific provisions have their own rank conditions, including section 13(3)’s comparison with the authorised officer. The October notices expressly name the intended offices and link to the special powers indirectly through the definitions. [Definitions](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=2) · [Section 3](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=3) · [Section 13](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=7) · [Section 16](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=10) · [Adjudicator notice](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=32) · [Appellate notice](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=33)

`three_appointments_have_two_distinct_specific_statutory_references` checks the direct statutory appointment addresses for the three offices and the section cited by the two notices. It leaves their legal sufficiency and individual ranks open.

### 15. The seven printed fisheries forms link back to their rules

The seven fisheries forms have corresponding uses in rules 4, 5, 6, 7, 10 and 13. The raw PDF text on page 23 also contains a draft town-planning Form B with a rule 16 reference. Rendering the page reveals the fisheries Form I, with the unrelated draft text hidden in the PDF layer. The eight numbered fisheries notices begin on page 31. [Form I as printed](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=23) · [Final form](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=29) · [Notice inventory](data/lakshadweep-fisheries-2026/notices.csv) · [Visual record](data/lakshadweep-fisheries-2026/manual-evidence.csv)

`all_seven_fisheries_forms_reciprocate_the_printed_rule_links` checks the two directions of the form links and the two inventory counts from the transcribed records.

### 16. Rule 9 uses different conditions for disposal of seized fish

Section 12(4) authorises the disposal of seized fish where suitable storage is absent and the authorised officer considers disposal necessary. Rule 9(1) directs disposal where fish is perishable or keeping it would cause deterioration, loss of quality or loss of value. Read in isolation, the rule’s wording can cover fish even where suitable storage exists. Section 24(2)(o) gives a rulemaking power for the manner of disposal and handling of proceeds under section 12(4). [Section 12(4)](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=7) · [Delegation](https://egazette.gov.in/WriteReadData/2026/270376.pdf#page=13) · [Rule 9](https://cdn.s3waas.gov.in/s358238e9ae2dd305d79c2ebc8c1883422/uploads/2026/10/17908481815598.pdf#page=19)

`rule_disposal_condition_is_broader_than_literal_parent_condition` checks an example with perishable fish and suitable storage against both textual predicates. It leaves their combined legal effect open.

## Reproduction

Use the pinned PDFs and UTF-8 sidecars made with plain extraction and `--- PDF N ---` page markers. The scanner passes the original section index to the existing rules and forms checker and separately checks the recorded source observations. The Lean module uses the transcribed roles, addresses, dates and conditions as inputs. [Source manifest](data/lakshadweep-fisheries-2026/sources.csv) · [Rule and form coverage](data/lakshadweep-fisheries-2026/rule-address-coverage.csv) · [Candidate table](data/lakshadweep-fisheries-2026/rule-address-candidates.csv) · [Lean proofs](lean/IndiaLakshadweepFisheries2026.lean)

```sh
python vulnerabilities/tools/scan_lakshadweep_fisheries.py \
  /path/to/pinned-documents vulnerabilities/data/lakshadweep-fisheries-2026 \
  /path/to/results
lean -DwarningAsError=true vulnerabilities/lean/IndiaLakshadweepFisheries2026.lean
```
