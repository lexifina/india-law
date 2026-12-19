# Social security scheme corrections and Gazette review

This pass adds 15 findings and checks through 10 December 2026. It compares the three 2026 Employees’ Provident Fund Organisation schemes with their August English corrigenda, the September Chapter III wage ceiling and two later pension amendments. It also compares the wage-compounding appointment with its enabling provision and subsequent correction. Each Lean theorem takes the transcribed facts or the stated arithmetic model as inputs. [Lean proofs](lean/IndiaSocialSecuritySchemeCorrections.lean) · [Source manifest](data/social-security-schemes-and-corrigenda/sources.csv)

## Gazette screening

The screen applied the same heading and title rules to all 65,332 Gazette and regulator records in the pinned India Law snapshot. It found 1,453 candidates across 27 collections, including 687 in the Union Gazette. A dated heading or publisher title identifies records worth checking. The index counts common quoted replacement patterns and records nearby instrument numbers for follow-up. A record can contain multiple instruments, a draft, republication or an administrative correction. [Coverage by collection](data/social-security-schemes-and-corrigenda/corrigendum-corpus-coverage.csv) · [Candidate records](data/social-security-schemes-and-corrigenda/corrigendum-candidates.csv)

The three English EPFO corrigenda have 44 numbered page groups and 94 line or table-row locators. The replay found 89 old phrases literally in the text layer of the original target pages. Five locators required reading the printed pages or accounting for spacing and punctuation. The replay also checked 52 targeted anchors on 154 selected pages of 15 source PDFs. These counts describe this pass's audit coverage. [Correction index](data/social-security-schemes-and-corrigenda/correction-locators.csv) · [Page observations](data/social-security-schemes-and-corrigenda/page-image-observations.csv) · [Focused coverage](data/social-security-schemes-and-corrigenda/pdf-coverage.csv)

## Commencement and delegated powers

### 1. The three June notifications start on two different dates

The three schemes are dated 29 June. Their commencement clauses use Gazette publication. The pension and deposit-linked insurance Gazettes are dated 30 June, while the provident fund Gazette is dated 1 July. The preambles preserve things done or omitted before supersession. The pension scheme's paragraph 29 expressly looks to the new provident fund scheme where the pension scheme has no corresponding provision. The day between the publication dates matters when attributing a source for a transitional event. [Provident fund cover and commencement](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/epf-scheme-2026.pdf#page=66) · [Pension commencement](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/eps-scheme-2026.pdf#page=43) · [Pension paragraph 29](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/eps-scheme-2026.pdf#page=58) · [Insurance commencement](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/edli-scheme-2026.pdf#page=13)

**Lean** · `the_three_schemes_share_a_signature_date_and_start_on_two_dates` assumes publication controls and uses the four recorded dates. It checks the sequence. Treatment of a saved event depends on the applicable savings and scheme provisions.

### 2. The May wage-compounding notice named offence classes excluded by the Code

Section 56(1) excludes offences punishable with imprisonment only or imprisonment and fine. S.O. 2455(E) originally named precisely those classes in the wording appointing central officers. S.O. 4573(E) in August corrected the description to follow the statutory exclusion. This is a difference between the printed scope of the appointment and the parent Code. [Code on Wages, section 56](https://www.labour.gov.in/static/uploads/2025/06/c328da14bbb15fc4ad571dc33e7a4ab3.pdf#page=25) · [Original appointment](https://archive.org/download/in.gazette.central.e.2026-05-12.272564/272564.pdf#page=3) · [August correction](https://ascent-hr.com/wp-content/uploads/2026/08/Code-on-Wages-Compounding-Offences-Change.pdf#page=2)

**Lean** · `the_compounding_corrigendum_reverses_the_named_scope` assumes the penalty classes as printed. It verifies the reversal of the offence-class test, with other statutory conditions left as separate inputs.

## Provident fund

### 3. The corrected ordinary contribution ceiling expressly excludes international workers

Paragraph 18(3) originally applied its wage ceiling to a member and referred in the proviso to paragraph 9(4). The August correction excludes international workers from that first clause and adds paragraph 9(6) to the proviso's cross-references. Paragraph 9(6) separately addresses a bilateral-agreement situation. A coverage determination can therefore depend on worker classification and the applicable agreement. [Original paragraph 18(3)](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/epf-scheme-2026.pdf#page=76) · [Paragraph 9(6)](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/epf-scheme-2026.pdf#page=69) · [August correction, item 8](https://archive.org/download/in.gazette.central.e.2026-08-04.275186/275186.pdf#page=2)

**Lean** · `corrected_epf_ceiling_clause_excludes_international_workers_and_cites_two_provisos` assumes the classification and the compared lists of addresses. It verifies the stated exception and added reference.

### 4. The damages table still leaves exactly four months without an express band

The original English table gives 0.25 per cent for less than two months, 0.50 per cent for more than two and less than four, and one per cent for more than four. G.S.R. 703(E) changes the wording on line 8 to include the first band's upper boundary. The second band's separate upper bound remains strict. The Hindi table and its separate correction show the same line-specific change. Reading the corrected boundaries literally covers exactly two months and leaves exactly four months out of the printed bands. [Original English table](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/epf-scheme-2026.pdf#page=78) · [English correction, item 9](https://archive.org/download/in.gazette.central.e.2026-08-04.275186/275186.pdf#page=2) · [Original Hindi table](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/epf-scheme-2026.pdf#page=15) · [Hindi correction, item 14](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-09-10.276456/pdf/#page=3)

**Lean** · `changing_the_first_damage_band_fills_two_months_and_leaves_four_months_unassigned` assumes strict and inclusive bounds as printed and treats the examples as exact elapsed months. It checks application of each table at the boundaries and on neighboring examples. The model leaves the rate at exactly four months unspecified.

### 5. The interest stoppage clause cited the claims paragraph

Paragraph 42(5) originally cited paragraph 54 as the source for when an account became inoperative. Paragraph 54 deals with filing claims. Item 13 in the August correction substitutes paragraph 55, which governs inoperative accounts. [Original interest rule](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/epf-scheme-2026.pdf#page=85) · [Paragraphs 54–55](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/epf-scheme-2026.pdf#page=94) · [August correction, item 13](https://archive.org/download/in.gazette.central.e.2026-08-04.275186/275186.pdf#page=3)

**Lean** · `the_interest_corrigendum_points_to_inoperative_accounts` assumes the two printed subjects and addresses. It verifies where the old and corrected references lead.

### 6. The enrolment campaign's waiver and damages table originally began three months apart

The campaign contribution waiver refers to a period beginning 1 April 2009. The original damages table for the same campaign began 1 July 2009. The August corrigendum changes the table date to 1 April. The two clauses still govern different consequences. [Waiver and damages table](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/epf-scheme-2026.pdf#page=99) · [August correction, item 19](https://archive.org/download/in.gazette.central.e.2026-08-04.275186/275186.pdf#page=3)

**Lean** · `the_campaign_corrigendum_aligns_the_two_april_start_dates` assumes the two original dates and the corrected date. It verifies the change from different starts to the same start.

### 7. The exemption regularisation provision changes an address and fills two program references

The Category-II provision originally referred to subparagraph 8. The August correction substitutes subparagraph (7). In the following conditions it replaces two unfinished paragraph references with VISHWAS 2026 and the Employees' Enrolment Campaign, 2026 respectively. The programs have different conditions in the scheme. [Printed exemption provision](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/epf-scheme-2026.pdf#page=104) · [August correction, item 21](https://archive.org/download/in.gazette.central.e.2026-08-04.275186/275186.pdf#page=3)

**Lean** · `the_category_two_correction_changes_one_address_and_names_two_programs` assumes the replacement number and recorded program names. It checks the changed address and replacement of the two placeholders.

## Pension

### 8. The survivor clause's corrected certificate reference still skips a level

Paragraph 15(5)(c) originally pointed to paragraph 12(8) for retained membership and to paragraph 12 for a withdrawal benefit. The August correction changes the addresses to clause (b) of paragraph 12(10) and to paragraph 13. Paragraph 13 bears the withdrawal-benefit subject. The printed certificate clause (b) sits inside item (i) of paragraph 12(10), so the correction still omits an intermediate label. [Survivor clause](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/eps-scheme-2026.pdf#page=55) · [Certificate clause](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/eps-scheme-2026.pdf#page=51) · [Paragraph 13](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/eps-scheme-2026.pdf#page=52) · [August correction, item 8](https://archive.org/download/in.gazette.central.e.2026-08-04.275187/275187.pdf#page=2)

**Lean** · `the_pension_survivor_clause_correction_changes_both_targets` assumes the printed nested path and the original and corrected references. It verifies the remaining path difference and the move to paragraph 13 for withdrawal.

### 9. A one-letter correction supplies the missing death verb

In the deferred pension provision, the original print places “dues” after the pension phrase. The correction replaces it with “dies”. The clause then expressly addresses death after superannuation and before deferred pension starts. [Original clause](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/eps-scheme-2026.pdf#page=51) · [August correction, item 7](https://archive.org/download/in.gazette.central.e.2026-08-04.275187/275187.pdf#page=1)

**Lean** · `the_deferred_pension_corrigendum_changes_the_word_to_dies` compares the two words from the same locator.

### 10. The pension membership comparator and central contribution base differ

The 17 September notification sets the Chapter III wage ceiling at ₹25,000. The September amendment adds a membership branch for existing provident fund members outside the pension scheme whose wages at the date of the new ceiling meet it. The October amendment fixes the wage base for the Central Government's contribution under paragraph 4(2) at ₹15,000 a month and removes the Government from the first proviso. These figures serve different purposes in the scheme. [Chapter III ceiling](https://ascent-hr.com/wp-content/uploads/2026/09/Notification-for-increasing-wage-ceiling-to-25K-.pdf#page=2) · [Membership amendment](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-09-25.276595/pdf/#page=2) · [Contribution amendment](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-10-15.277193/pdf/#page=2)

**Lean** · `wages_can_meet_the_new_membership_ceiling_and_exceed_the_central_contribution_base` assumes both ceilings and supplies example monthly wages of ₹20,000. It checks the threshold comparison and the capped base. Other membership conditions are outside the numerical example.

### 11. Both pension amendments specify the earlier ceiling date

G.S.R. 847(E) states effect from 17 September. Its masthead is dated 25 September and its electronic Gazette identifier contains 29 September. G.S.R. 890(E), dated 15 October, also states effect from 17 September. The clauses therefore require separate records for the stated effect, Gazette date and, where available, electronic publication. [September Gazette identifier and clause](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-09-25.276595/pdf/) · [October clause](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-10-15.277193/pdf/#page=2)

**Lean** · `the_pension_amendments_both_state_the_earlier_ceiling_date` assumes the dates printed in the documents and checks their order. Whether a particular adjustment can operate retrospectively requires the applicable legal authority.

## Deposit-linked insurance

### 12. The original nominee definition pointed to partial withdrawals

Paragraph 2(1)(f) originally referred to paragraph 46 of the provident fund scheme for nomination. Paragraph 46 deals with partial withdrawal. The August correction gives paragraph 44, which governs nomination. The later Hindi correction changes the corresponding numbers in that edition. [Original definition](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/edli-scheme-2026.pdf#page=13) · [Nomination and withdrawal rules](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/epf-scheme-2026.pdf#page=86) · [August correction, item 1](https://archive.org/download/in.gazette.central.e.2026-08-04.275188/275188.pdf#page=1) · [Hindi correction](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-09-10.276271/pdf/#page=1)

**Lean** · `the_insurance_nominee_definition_moves_from_withdrawal_to_nomination` assumes the two paragraph subjects and the old and corrected citations. It verifies the change of destination.

### 13. Three corrected benefit calculations explicitly name section 143

The August corrigendum supplies three qualifications in the paragraph 21 balance calculations, identifying an alternative provident fund as one exempted under section 143. The paragraph already uses that exemption in identifying membership. The correction carries it through the separate computations. [Original calculation](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/edli-scheme-2026.pdf#page=16) · [August correction, item 4](https://archive.org/download/in.gazette.central.e.2026-08-04.275188/275188.pdf#page=2)

**Lean** · `the_insurance_calculation_corrections_add_three_exemption_references` assumes the three inserted references at the checked locators. It verifies their number and common section.

### 14. The closing headcount formula uses numbered rows after correction

The monthly return's headcount instruction originally used the letters A, B and C, although its inputs are rows 1, 2 and 3. The August English correction and September Hindi correction give the calculation by number. These are the opening, joining and leaving headcounts. [Original return](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/edli-scheme-2026.pdf#page=22) · [August correction, item 9](https://archive.org/download/in.gazette.central.e.2026-08-04.275188/275188.pdf#page=2) · [Hindi correction](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-09-10.276271/pdf/#page=2)

**Lean** · `the_insurance_return_names_the_three_numbered_headcount_inputs` assumes the two sets of labels and a representative set of headcounts. It checks the correspondence in count and the example result.

### 15. The grievance percentages have a zero denominator in an empty month

The same return's grievance table computes row 3 as the opening balance plus receipts. Rows 5 and 7 both divide by row 3. An establishment with no opening or new grievances has zero workload. The table provides no branch for that input. The August English correction changes the grievance heading and leaves the calculations as printed. [Grievance formulas](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/edli-scheme-2026.pdf#page=22) · [August correction, item 9](https://archive.org/download/in.gazette.central.e.2026-08-04.275188/275188.pdf#page=2)

**Lean** · `the_grievance_return_has_an_undefined_percentage_at_zero_workload` assumes the printed denominator and represents a ratio with zero denominator as an undefined result. It checks the empty case and an example with positive workload. The source review covers the printed form.

## Reproduction and limits

The pinned snapshot and cross-Act replays reproduced 7,030 text candidates in 102,255 records, 1,162 cross-Act candidates and 202 enabling-authority flags. All 29 upstream detector tests passed. The new corrigendum inventory leaves candidate records outside the focused source checks available for further review. The November EPFO Board announcement records additional proposals and approvals. This report uses the issued scheme notifications, the selected Hindi corrections and the September and October pension amendments. [National replay scope](EXPANDED-AUDIT.md) · [November Board announcement](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2338667&lang=1&reg=3)

Run the scanners from the India Law root. Supply the pinned legislative tree, the named PDFs from the source manifest and UTF-8 sibling text files with physical-page markers of the form `--- PDF N ---`. Compare the outputs with the committed tables.

```sh
python vulnerabilities/tools/scan_gazette_corrigenda.py /path/to/pinned-tree /path/to/catalogue-results

python vulnerabilities/tools/scan_social_security_schemes.py \
  /path/to/documents vulnerabilities/data/social-security-schemes-and-corrigenda /path/to/focused-results

lean -DwarningAsError=true vulnerabilities/lean/IndiaSocialSecuritySchemeCorrections.lean
```
