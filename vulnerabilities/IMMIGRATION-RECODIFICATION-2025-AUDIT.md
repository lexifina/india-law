# The 2025 immigration recodification

This pass reviews the 36-section Immigration and Foreigners Act, its principal rules and orders, and changes published through 9 December 2026. It adds eight source-verified findings with individual [Lean proofs](lean/IndiaImmigrationRecodification2025.lean). The Act took effect on 1 September 2025. The review distinguishes limits in the printed text from questions that depend on delegation, savings, or judicial construction. [Act 13 of 2025](https://mha.gov.in/files/acts_rules_documets/ImmigrationForeignersAct2025.pdf) · [S.O. 3981(E), commencement](https://mha.gov.in/files/acts_rules_documets/NotificationCommencementImmigrationForeignersAct2025.pdf#page=2) · [Ministry instrument index](https://www.mha.gov.in/foreigners-division)

## Compounding and appeals

### 1. The abetment clause reaches an offence with no corresponding notified amount

Section 25(1) includes completed abetment under section 24 among the offences that can be compounded. Section 24 reaches abetment of section 22, the document-fraud offence, as well as abetment of sections 21 and 23. The cap in the proviso to section 25(1) names only sections 21 and 23. The September compounding notification lists amounts for sections 21 and 23 and defines the section 24 amount by reference to the notified amount for the offence abetted. It provides no section 22 row to resolve that reference. This leaves a gap between the head of eligibility and the amount-setting provisions for that particular abetment case. [Act, sections 22–25](https://mha.gov.in/files/acts_rules_documets/ImmigrationForeignersAct2025.pdf#page=10) · [S.O. 3999(E), table row 3](https://egazette.gov.in/WriteReadData/2025/265887.pdf#page=11)

**Lean.** `abetment_inclusion_does_not_supply_the_document_fraud_amount` checks that section 24 is listed for compounding and reaches an underlying section 22 offence. It also checks that section 22 is absent from both the statutory cap's list and the notification's original-offence rows. The inputs are the published lists. The model records a missing address for an amount.

### 2. The compounding provisions leave the interval between institution and trial unclear

Section 25(1) expressly lists compounding before institution of prosecution or during trial. Subsection (4) describes the effect of compounding before institution or before commencement of trial. Subsection (5) requires notice and discharge through the court after institution of prosecution or during trial. A prosecution can already exist before trial begins. That stage appears in both consequence clauses' timing language and has no express entry in subsection (1)'s list. For an existing prosecution, subsection (5) supplies the court-facing procedure if the case is lawfully compounded. [Act, section 25(1), (4) and (5)](https://mha.gov.in/files/acts_rules_documets/ImmigrationForeignersAct2025.pdf#page=10)

**Lean.** `pretrial_compounding_stage_is_omitted_and_has_overlapping_consequences` checks the three clauses against a model with separate institution and trial events. It proves the gap in the express eligibility list and the overlapping time predicates for the intermediate stage. It assumes those events can occur on different dates.

### 3. The amended premises appeal rule changes the named recipient

Section 14(3) gives a person subject to a civil authority's premises direction thirty days to appeal to the Central Government. Original rule 21(5) used the same recipient. The June 2026 amendment directs filing to the Commissioner, Bureau of Immigration, and rule 21(6) says the Commissioner passes the reasoned order. Section 5(3) permits prescribed functions for the Commissioner and section 28 permits delegation by notification. The September 2025 delegation to the Commissioner expressly lists section 7(2), sections 13 and 29, rule 10(1), and specified powers under the Order, with no express listing of section 14(3). The new rule can be read as assigning the Commissioner the Central Government's appeal function. The change in named recipients leaves the Commissioner's capacity to decide material to the construction of the two provisions. [Act, section 14](https://mha.gov.in/files/acts_rules_documets/ImmigrationForeignersAct2025.pdf#page=6) · [Original rule 21](https://egazette.gov.in/WriteReadData/2025/265858.pdf#page=29) · [G.S.R. 424(E)](https://thc.nic.in/Central%20Governmental%20Rules/Immigration%20and%20Foreigners%20Rules%2C%202025..pdf#page=17) · [S.O. 3998(E), table entry 2](https://egazette.gov.in/WriteReadData/2025/265886.pdf#page=3)

**Lean.** `premises_appeal_rule_changes_the_express_recipient` checks that the original rule names the same recipient as section 14(3), and the amended rule names a different one. It compares the roles printed in those sources and leaves the effect of an assignment or delegation to statutory interpretation.

## Registration and reporting

### 4. The student reporting rule and Form II use different starting events

Section 9 places a reporting duty on an institution that admits a foreign student. Rule 16 sends that report through the Rule 12(1) system and borrows the period mentioned there. The ordinary period in Rule 12(1) runs for fourteen days from the person's arrival in India. Form II instead says its student and course information is due within twenty-four hours from admission. An institution can admit an already present foreign student after the ordinary arrival-based period has ended. Rule 16 also covers OCI students, whose own registration is exempt under Rule 12(4)(d). That makes the admission-based instruction important even when the student's personal registration clock is absent. [Act, section 9](https://mha.gov.in/files/acts_rules_documets/ImmigrationForeignersAct2025.pdf#page=5) · [Rules 12 and 16](https://egazette.gov.in/WriteReadData/2025/265858.pdf#page=27) · [Form II](https://egazette.gov.in/WriteReadData/2025/265858.pdf#page=32)

**Lean.** `institution_can_admit_after_the_borrowed_reporting_deadline` uses admission twenty days after arrival. It shows that the borrowed ordinary deadline precedes admission, and the form gives twenty-four hours after admission. It assumes the ordinary branch of Rule 12(1) and measures both periods in hours.

### 5. The June registration amendment can cut across an existing filing window

For the short-visa class covered by the third proviso to Rule 12(1), the original rule placed registration within fourteen days after 180 days from arrival had elapsed. From 1 June 2026 the amended proviso puts the registration period before expiry of those 180 days. It takes effect on publication and gives no express transition date for an applicant already in the former fourteen-day period. Its separate emergency qualification amends the fourth proviso. Applying the third proviso's new clock to an already open former window would put the deadline before the amendment itself took effect. The treatment of those cases depends on transition and accrued-rights principles. [Original Rule 12](https://egazette.gov.in/WriteReadData/2025/265858.pdf#page=25) · [G.S.R. 424(E), rule 2](https://thc.nic.in/Central%20Governmental%20Rules/Immigration%20and%20Foreigners%20Rules%2C%202025..pdf#page=17)

**Lean.** `registration_window_can_be_open_when_the_new_rule_sets_an_earlier_limit` uses a person who has been in India for 182 days on the amendment date and is otherwise within the third proviso's class. It checks that the former window is open and that the same day is outside the amended window. The theorem concerns the printed dates rather than the outcome of a particular filing.

### 6. The hospital rule describes arrival reporting for a broader class than the Act

Section 10 identifies foreigners receiving indoor medical treatment and attendants for whom the institution provides lodging or sleeping facilities. Rule 18(1) asks the institution to record particulars from every foreigner on arrival, and rule 18(5) directs transmission of those arrival particulars using Form III. The printed wording reaches a foreign outpatient who receives no lodging and attends no inpatient. Section 30(2)(k) expressly provides for the manner of submitting information under section 10. That link gives a basis for reading the rule within the statutory class. The June amendment corrects the departure deadline in rule 18(6) and leaves the arrival wording in place. [Act, section 10](https://mha.gov.in/files/acts_rules_documets/ImmigrationForeignersAct2025.pdf#page=5) · [Rule 18 and Form III](https://egazette.gov.in/WriteReadData/2025/265858.pdf#page=28) · [G.S.R. 424(E), rule 3](https://thc.nic.in/Central%20Governmental%20Rules/Immigration%20and%20Foreigners%20Rules%2C%202025..pdf#page=17)

**Lean.** `medical_arrival_rule_has_broader_printed_scope_than_section_ten` compares an outpatient's arrival with the two categories section 10 names. It assumes a foreign outpatient who receives neither indoor treatment nor accommodation as an attendant. It proves the scope difference on that reading of the arrival rule.

## Repeals and continued references

### 7. An enforcement case applied the repealed reporting provisions to a later private visit

In *Mukhtiyar Ahmed Khan v. Union of India*, the Madhya Pradesh High Court quashed a report under sections 7 and 14 of the Foreigners Act, 1946 for an alleged November 2025 failure to report a private visit. September commencement and repeal preceded the alleged omission. The Court held that the saving in section 36 of the 2025 Act did not sustain prosecution for conduct after repeal under the old Act. It left any step permissible under the 2025 Act for the competent authority to consider. The successor framework's section 8(1) proviso excludes non-commercial residences from the ordinary keeper duty, subject to a valid direction under section 8(3). [Madhya Pradesh High Court, 2026:MPHC-JBP:8894](https://www.livelaw.in/pdf_upload/wp487632025finalorder28-01-2026digi-654531.pdf#page=5) · [Act, section 8](https://mha.gov.in/files/acts_rules_documets/ImmigrationForeignersAct2025.pdf#page=5) · [Section 36](https://mha.gov.in/files/acts_rules_documets/ImmigrationForeignersAct2025.pdf#page=13) · [S.O. 3981(E)](https://mha.gov.in/files/acts_rules_documets/NotificationCommencementImmigrationForeignersAct2025.pdf#page=2)

**Lean.** `later_private_visit_falls_outside_the_saved_old_act_and_the_reporting_duty` checks the visit date against the repeal. It then models the successor statute for a non-commercial residence without a specific direction, and checks the effect of adding a direction. That second check assumes the stated facts rather than treating the judgment as a ruling on any future report under the new Act.

### 8. Citizenship detection still names the former Act and tribunal order

Citizenship Act section 6A(1)(b) defines detection of a foreigner by proceedings under the Foreigners Act, 1946 and the Foreigners (Tribunals) Order, 1964. Clause (e) dates detection by the opinion of a tribunal constituted under the 1964 Order. The 2025 Act repealed the former Act, and the 2025 Order superseded the former tribunal order. Paragraph 16(2) of the new Order expressly provides for referrals on section 6A(3) requirements. The older addresses remain in the Citizenship Act, alongside a corresponding mechanism in the newer Order. Section 8 of the General Clauses Act and the respective savings are relevant to reading them together. [Citizenship Act, section 6A](https://www.mha.gov.in/PDF_Other/ic_act55.pdf#page=6) · [Act 13 of 2025, section 36](https://mha.gov.in/files/acts_rules_documets/ImmigrationForeignersAct2025.pdf#page=13) · [S.O. 3986(E), supersession](https://www.mha.gov.in/sites/default/files/2025-09/4merged_16092025.pdf#page=52) · [Paragraph 16](https://www.mha.gov.in/sites/default/files/2025-09/4merged_16092025.pdf#page=58) · [General Clauses Act, section 8](https://www.indiacode.nic.in/bitstream/123456789/2328/1/A1897-10.pdf)

**Lean.** `citizenship_detection_definition_retains_both_superseded_addresses` checks the two earlier instruments' status on 9 December 2026 and compares the printed tribunal order year with the successor order. It assumes the recorded repeal, supersession and statutory references. It leaves the effect of a particular tribunal decision to the applicable law.

## Coverage and review

The corpus screen examined 55,738 pinned central and state Act files, Gazette texts and regulator documents, plus ten official PDF representations. The PDF check reviewed 86 available English pages. The index records 25 principal rules, 21 principal order paragraphs, eight forms and six schedules. The Act corpus contains all 36 section labels. The Hindi-only substantive corrigendum to S.O. 3986(E) is recorded separately from the English extraction. [Corpus coverage](data/immigration-recodification-2025/corpus-coverage.csv) · [PDF coverage](data/immigration-recodification-2025/pdf-coverage.csv) · [Forms and paragraph index](data/immigration-recodification-2025/headings.csv)

The address checker recognized 96 explicit section, rule and paragraph mentions in the selected instruments. Each resolved to an indexed address or, for the parent subsections it could check, an available marker. The legacy screen produced 54 citations in the corpus and official PDFs, including five dated on or after the transition. There are 19 Gazette records with explicit mentions of the new framework. Those counts include retirement and savings text, changes to the schedules and procedure, and unrelated instruments that cite the Act. The findings follow review of the effect and subject matter of the references as well as their addresses. [Address checks](data/immigration-recodification-2025/address-coverage.csv) · [Legacy citations](data/immigration-recodification-2025/legacy-citations.csv) · [Gazette mentions](data/immigration-recodification-2025/gazette-mentions.csv)

The review also checked that G.S.R. 424(E) corrected the departure wording in Rule 18(6), that the June amendment to the Foreigners Order changed definitions and the protected-area provisions, and that the November exemption amendment changed exemption categories. The High Court's separate ruling on bail conditions and executive holding-centre powers illustrates the importance of keeping judicial release and executive orders distinct. [G.S.R. 424(E)](https://egazette.gov.in/WriteReadData/2026/273046.pdf) · [S.O. 3216(E)](https://egazette.gov.in/WriteReadData/2026/273576.pdf) · [S.O. 6027(E)](https://egazette.gov.in/WriteReadData/2026/277692.pdf) · [Delhi High Court, CRL.REF. 2/2021](https://lawchakra.in/wp-content/uploads/2026/11/delhi-high-court-foreigners-visa-overstay-bail-detention-centre-judgment.pdf#page=28)

## Reproduce

Use India Law corpus revision `758a0a03fcbecc8579e061fd4681f2662a2c9506`. Save the listed PDFs under the manifest's `document` filenames. Layout extraction used `pypdf` 7.3.1. The proof module uses Lean 4.35.0 and Global Law at `f2c98dd20ed447881b3e22f94c51c840faf89025`. [Source manifest](data/immigration-recodification-2025/sources.csv)

```sh
data=vulnerabilities/data/immigration-recodification-2025
python3 vulnerabilities/tools/extract_layout_pdf_text.py downloaded-pdfs/*.pdf
python3 vulnerabilities/tools/scan_immigration_recodification.py \
  india-law downloaded-pdfs "$data/sources.csv" replay
for filename in address-candidates.csv address-coverage.csv corpus-coverage.csv gazette-mentions.csv headings.csv legacy-citations.csv pdf-coverage.csv; do
  cmp "$data/$filename" "replay/$filename" || exit 1
done

proof="$PWD/vulnerabilities/lean/IndiaImmigrationRecodification2025.lean"
(
  cd global-law/lean-proofs
  lake build +LegalProofs.History
  lake env lean -DwarningAsError=true "$proof"
)
```
