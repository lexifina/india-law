# West Bengal land conversion and profession-tax audit

This pass records ten findings and checks through 10 December 2026. It covers the land-regularisation notices, the final profession-tax schedule and its draft, and the published February Panchayat Bill. The proofs check consequences of the source facts listed below. [Lean proofs](lean/IndiaWestBengalLandAndTax.lean) · [Source manifest](data/west-bengal-land-and-tax/sources.csv)

## State catalogue screen

The nine filtered PRS catalogue pages linked to 439 PDFs. All 439 were retrieved and checksummed. The English text screen used 6,616 searchable pages across 415 PDFs. Twenty-four PDFs yielded no qualifying English text. Of the 439 links, 278 match a normalized title in the earlier 802-entry West Bengal India Code inventory and 161 have no exact title match. Multiple documents can cover the same Act, and the earlier inventory includes several kinds of source records. The pinned Git snapshot has no West Bengal state directory. [Catalogue pages](data/west-bengal-land-and-tax/catalogue-pages.csv) · [PDF coverage](data/west-bengal-land-and-tax/catalogue-pdf-coverage.csv) · [Title comparison](data/west-bengal-land-and-tax/catalogue-title-overlap.csv) · [Earlier state audit](FURTHER-STATE-AUDIT.md)

The document-level Global Law screen surfaced five candidates. The review traced them to a historical share denomination, a text match in the 1932 preamble, ordinary wording about preceding sections, a historical electricity payment window, and two distinct Constitutional definitions under the same article. The targeted Gazette comparison below also checks matters the document-level screen cannot infer from a consolidated PDF, including commencement, repeal and a duplicate label in a table. [Candidate dispositions](data/west-bengal-land-and-tax/catalogue-candidate-review.csv)

## Land regularisation

### 1. The October Gazette PDF has a different date in its searchable text layer

The visibly rendered masthead of SAR-652 and the body of Notification 3186 give 8 October 2026. A separate string in the PDF text layer gives 7 October. The December notification also identifies the publication as 8 October. The mismatch can produce a spurious one-day gap in an automated chronology. [October Gazette page](https://www.allowb.org/assets/pdfs/conversion/SAR-652_L%20%26%20LR%20and%20R%20%26%20RR%20Dept._3186.pdf#page=1) · [December recital](https://allowb.org/assets/pdfs/conversion/Notification-Regularization-Post%20Facto%20Conversion.pdf#page=1)

**Lean** · `rule_pdf_text_layer_disagrees_with_its_visible_date` assumes the date values read from the PDF layer, visible page and December recital. It proves that the first differs and that the other two agree.

### 2. The rule now lets notifications move an eligibility date formerly tied to commencement

Rule 5AA(1A) formerly used the commencement of the Third Amendment Act of 2017. The October amendment replaces that trigger with a date or period the Government may specify by Gazette notification from time to time. The 2017 Bill's explanatory material described a one-time measure. The enacted proviso uses discretionary public-interest wording and contains no express 2017 cutoff. The 2018 notification recites the 7 November 2017 commencement and cutoff. The December 2026 notice advances the occurrence cutoff to 31 March 2026. [Rule amendment](https://www.allowb.org/assets/pdfs/conversion/SAR-652_L%20%26%20LR%20and%20R%20%26%20RR%20Dept._3186.pdf#page=1) · [2017 Bill and explanatory statement](https://prsindia.org/files/bills_acts/bills_states/west-bengal/2017/WB%20Bill%20No.%2047%20of%202017.pdf#page=2) · [Enacted proviso](https://wbllroa.in/wp-content/uploads/2023/08/1191-LP-WBLR-3rd-Amd-Act-2017.pdf#page=2) · [Earlier cutoff](https://www.allowb.org/assets/pdfs/conversion/Post-facto-conv-regu-fee-chart-1D.pdf#page=1) · [Revised cutoff](https://allowb.org/assets/pdfs/conversion/Notification-Regularization-Post%20Facto%20Conversion.pdf#page=1)

**Lean** · `amended_rule_changes_the_cutoff_basis_and_notice_advances_the_date` assumes the old and new kinds of trigger and the two observed dates. It verifies the change of basis and chronology. The reach of the rulemaking power is a question of statutory interpretation.

### 3. An earlier filing deadline reappears as the new conversion cutoff

The 13 August 2024 notice permitted receipt of applications through 31 March 2026 for conversions made before 7 November 2017. Notification 3613 reuses 31 March 2026 as the conversion cutoff, while allowing the Collector to receive the new applications through 31 March 2027. It was signed on 26 November 2026 and appears in the 1 December Gazette with immediate-effect wording. [2024 filing notice](https://wbllroa.in/wp-content/uploads/2024/08/Subject-extension-of-time-for-submitting-application-in-form-1C-and-1D.pdf#page=1) · [2026 cutoff and filing date](https://allowb.org/assets/pdfs/conversion/Notification-Regularization-Post%20Facto%20Conversion.pdf#page=1) · [Effect clause](https://allowb.org/assets/pdfs/conversion/Notification-Regularization-Post%20Facto%20Conversion.pdf#page=2)

**Lean** · `conversion_cutoff_and_application_deadline_are_distinct` assumes the two notified date tests. It verifies the reused date and distinguishes an example meeting both tests from a late conversion and a late application.

### 4. The extension is subject to the statutory regularisation conditions

The proviso to section 4C(6) addresses a State Government public-interest judgment and an order, excludes any plot containing a water body, requires payment of the prescribed fee, and is subject to the Act's other provisions. The 2018 notice describes case-by-case Collector action with departmental approval. Notification 3613 describes itself as a partial modification and opens the timing and fee route for the land it specifies. [Statutory proviso](https://wbllroa.in/wp-content/uploads/2023/08/1191-LP-WBLR-3rd-Amd-Act-2017.pdf#page=2) · [2018 approval wording](https://www.allowb.org/assets/pdfs/conversion/Post-facto-conv-regu-fee-chart-1D.pdf#page=2) · [2026 notification](https://allowb.org/assets/pdfs/conversion/Notification-Regularization-Post%20Facto%20Conversion.pdf#page=1)

**Lean** · `timely_payment_alone_does_not_supply_the_public_interest_order` assumes timely action and the listed statutory inputs. It verifies that the model separately checks the presence of a water body, the public-interest condition and an order. The model covers selected conditions of this route.

### 5. Applying a land fee band to the whole plot creates a sharp threshold

The notified rural homestead rate is ₹600 per decimal for an area up to 10 decimals and ₹1,200 per decimal for an area above 10 decimals up to one acre. The table gives a unit price for each area range without a worked example. Applying the rate for the whole plot gives ₹6,000 at 10 decimals and ₹13,200 at 11. Applying the higher rate only to the increment gives ₹7,200 at 11. The arithmetic illustrates the size of the difference. The audit supplies no administrative ruling on how the band applies. [Published fee table](https://allowb.org/assets/pdfs/conversion/Notification-Regularization-Post%20Facto%20Conversion.pdf#page=2)

**Lean** · `applying_the_higher_band_to_the_whole_area_changes_the_example_fee` assumes the two prices, the 10-decimal threshold and the two stated calculation rules. It verifies the arithmetic under each rule.

## Profession tax

### 6. The final salary table gives the two highest bands the same label

Both salary bands under Part A, entry 1 use the label `d)`. The row above ₹50,000 through ₹1 lakh shows ₹170 per month and the row above ₹1 lakh shows ₹208. The bands remain distinguishable by their printed ranges, but a citation or data key using only the letter is ambiguous. [Final schedule, Part A](https://www.ricago.com/assets/front/base/file/file_management/7712.pdf#page=2)

**Lean** · `two_salary_bands_share_a_label_and_have_distinct_figures` assumes the printed labels, lower thresholds and amounts. It verifies that the label selects two rows with different values.

### 7. The final notification defers Part C beyond the draft's start date

The August draft placed Part C alongside salaries and Part B on 1 October 2026. The final September notice moves Part C to 1 April 2027 with Part A entries 2 and 3. It retains 1 October 2026 for the salary entry and Part B. Section 1(2) of the amending Act separately provides for provision-specific commencement. [Draft note](https://ascent-hr.com/wp-content/uploads/2026/08/WB-PAT-Aug-18-Circular.pdf#page=4) · [Final note](https://www.ricago.com/assets/front/base/file/file_management/7712.pdf#page=4) · [Finance Act commencement clause](https://prsindia.org/files/bills_acts/acts_states/west-bengal/2026/Act13of2026WB.pdf#page=4)

**Lean** · `final_schedule_defers_part_c_and_retains_the_salary_start` assumes the dates assigned in those schedule notes. It checks the difference between the draft and final Part C dates and the alignment with the other final entries.

### 8. The new tax schedule refers to registration under the repealed Factories Act

Part C entry 14 describes factories liable to register under the Factories Act, 1948. Section 143(1)(a) of the Occupational Safety, Health and Working Conditions Code, 2020 repealed that Act on issuance of the 21 November 2025 commencement notification. Section 143(3) saves compatible actions under corresponding Code provisions. Section 8 of the General Clauses Act can also matter when reading a reference to a repealed and re-enacted provision. The printed description of the tax class still points to the older Act. [Tax schedule entry](https://www.ricago.com/assets/front/base/file/file_management/7712.pdf#page=3) · [Repeal list](https://labour.py.gov.in/sites/default/files/occupational-safety-health-and-working-condition-code-2020.pdf#page=76) · [Savings](https://labour.py.gov.in/sites/default/files/occupational-safety-health-and-working-condition-code-2020.pdf#page=77) · [Commencement notice](https://pbtpj.in/circularsuploads/3059.pdf#page=9) · [General Clauses Act, section 8](https://www.indiacode.nic.in/bitstream/123456789/2328/1/189710.pdf#page=10)

**Lean** · `the_new_tax_schedule_names_the_earlier_factory_act_after_repeal` assumes the two Act references, the commencement date and the tax Gazette publication date. It verifies the retained citation and the sequence. The applicable registration status of a particular factory depends on the succession and savings rules.

### 9. The final tax notification cites the correct Act notice in the wrong Gazette part

Notification 1607-F.T. cites Law Department Notification 756-L dated 7 August 2026 as published in Part I. The enacted Gazette identifies that notice in Part III. The new Schedule cross-head refers to section 3(2A) of the principal Act, and Notification 1607 separately invokes the schedule-making power in section 3(3). The error is in the Gazette citation. [Citation in the final notification](https://www.ricago.com/assets/front/base/file/file_management/7712.pdf#page=1) · [Visible Part III masthead](https://prsindia.org/files/bills_acts/acts_states/west-bengal/2026/Act13of2026WB.pdf#page=3) · [Section 3(2A) insertion](https://prsindia.org/files/bills_acts/acts_states/west-bengal/2026/Act13of2026WB.pdf#page=4)

**Lean** · `schedule_cites_the_correct_finance_notice_number_in_the_wrong_part` assumes the two printed Gazette part and notice numbers. It verifies the matching number and different part.

## Panchayat Bill

### 10. The introduced Bill starts a fresh removal protection period for casual-vacancy elections

February Bill 9 proposes a three-year bar on convening a removal meeting in each tier under sections 12(12), 101(12) and 146(12). It uses the officeholder's election date for both the first election after reconstitution and an election to fill a casual vacancy. The model describes the proposal as published. Assent and an appointed commencement date remained unverified in the sources used here. [February Bill, clauses 1–4](https://prsindia.org/files/bills_acts/bills_states/west-bengal/2026/Bill9of2026WB.pdf#page=2)

**Lean** · `proposed_vacancy_election_can_outlast_the_remaining_body_term` assumes the three target sections and a 36-month protected period. In an illustrative 60-month body term it shows that an election at month 48 puts the end of the proposed removal protection past month 60. The example ends at the modeled body term and addresses the protection during that term.

## Reproduction and coverage

The focused replay checks 40 text anchors on 24 pages of 12 checksummed PDF sources. The [image observations](data/west-bengal-land-and-tax/page-image-observations.csv) record the visible facts used where extraction loses layout or introduces extra text. December reporting about a new land-conversion Bill and a separate Panchayat staffing Bill remains outside the operative-law findings because the audit did not verify their signed text and commencement. [Land Bill reporting](https://www.theweek.in/news/india/2026/12/07/west-bengal-passes-business-and-governance-bills.html) · [Staffing Bill reporting](https://www.theweek.in/wire-updates/national/2026/12/09/bengal-assembly-passes-amendment-bill-to-revive-regular-recruitment-across-panchayat-system.amp.html)

The national Global Law replay reproduced 7,030 candidate flags across 102,255 pinned records, 1,162 cross-Act candidates and 202 enabling-authority flags. All 29 upstream detector tests passed. These are screening results. Unresolved candidates, missing or unnumbered records, image-only material, and incomplete amendment histories limit the review. The evidence establishes the findings for the scope documented in each pass. [National detector scope](EXPANDED-AUDIT.md) · [India Code coverage](FURTHER-STATE-AUDIT.md)

Run the focused and catalogue checks from the repository root. For the focused replay, save the PDFs under the names in the manifest and provide a sibling UTF-8 text file for each, with pages separated by `--- PDF N ---` markers. Scanned pages require OCR or transcription. For the catalogue replay, save the PDFs under the filenames in `catalogue-sources.csv` and install `pypdf`. Compare the generated tables with the checked-in tables. Run the Lean command from the Global Law Lean project.

```sh
python vulnerabilities/tools/scan_west_bengal_land_and_tax.py \
  focused-pdfs vulnerabilities/data/west-bengal-land-and-tax west-bengal-focused-output

python vulnerabilities/tools/scan_kerala_catalogue.py --state west-bengal \
  catalogue-pdfs vulnerabilities/data/west-bengal-land-and-tax \
  ../global-law/vulnerabilities/scripts west-bengal-catalogue-output

lake env lean -DwarningAsError=true /path/to/india-law/vulnerabilities/lean/IndiaWestBengalLandAndTax.lean
```
