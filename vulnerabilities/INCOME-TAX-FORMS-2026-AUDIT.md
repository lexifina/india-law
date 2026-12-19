# Income-tax forms under the 2025 Act

This pass indexes all 333 rules and 190 numbered forms in the March 2026 Gazette. It compares the form instructions with the Income-tax Acts of 1961 and 2025, the April corrigendum and later amendments reviewed through 9 December 2026. The four findings have individual [Lean proofs](lean/IndiaIncomeTaxForms2026.lean). [March Gazette](https://www.incometax.gov.in/iec/foportal/sites/default/files/2026-03/En-Notified-IT-Rules-2026-20-03-2026.pdf) · [April corrigendum](https://egazette.gov.in/WriteReadData/2026/271857.pdf) · [Act as amended by the Finance Act, 2026](https://www.incometaxindia.gov.in/documents/d/guest/income_tax_act_2025_as_amended_by_fa_act_2026-pdf)

## Findings

### 1. Two Tribunal forms name the wrong Act for block assessments

Rule 193 prescribes Form 115 for Tribunal appeals and Form 116 for cross-objections. Form 115 row 18 and Form 116 row 20 both ask for the block-assessment amounts when the original order came under section 294 of the repealed 1961 Act. That Act's section 294 concerns the interim charge of tax while Parliament has yet to provide for the year's charge. Block assessment is in section 158BC of the 1961 Act and section 294 of the 2025 Act. Note 3 of both forms uses the 2025 Act's section numbers, so the note and the form's detailed rows point to different enactments. A reader can infer the current section from the note and the subject matter. Section 536 of the 2025 Act separately governs legacy assessments. [Forms 115 and 116](https://www.incometax.gov.in/iec/foportal/sites/default/files/2026-03/En-Notified-IT-Rules-2026-20-03-2026.pdf#page=686) · [Rule 193](https://www.incometax.gov.in/iec/foportal/sites/default/files/2026-03/En-Notified-IT-Rules-2026-20-03-2026.pdf#page=151) · [1961 Act, section 294](https://www.incometaxindia.gov.in/w/section-294-35) · [1961 Act, section 158BC](https://wmstatic-prd.incometaxindia.gov.in/web/guest/w/section-158bc-30) · [2025 Act, section 294](https://www.incometaxindia.gov.in/documents/d/guest/income_tax_act_2025_as_amended_by_fa_act_2026-pdf#page=392)

**Lean.** `tribunal_forms_name_the_wrong_block_assessment_provision` compares the two printed Act-year and section pairs with the subjects of the three provisions. It assumes the transcribed pairs and subjects. The conclusion covers the printed fields, independent of how the filing system implements them.

### 2. The cross-objection form's service-date instructions point to a missing field

In Form 116 Part C, row 14 asks for the declared income. Row 15(iii) asks about the order's type. The two instructions in rows 15(iv) and (v) for entering the service date both point to row 14(iii), which has no such choice. The same instructions point to an existing order-type field in Form 115, where the order details are in row 14. Item 65 of the April corrigendum relabels the yes and no choices within Form 116 row 15(iii), leaving the two references to row 14(iii) in place. The date of receipt of the Tribunal's notice of appeal is separately collected in row 18 and governs the cross-objection period under section 362(4). [Form 116, Part C](https://www.incometax.gov.in/iec/foportal/sites/default/files/2026-03/En-Notified-IT-Rules-2026-20-03-2026.pdf#page=691) · [Corrigendum, items 64–65](https://egazette.gov.in/WriteReadData/2026/271857.pdf) · [2025 Act, section 362(4)](https://www.incometaxindia.gov.in/documents/d/guest/income_tax_act_2025_as_amended_by_fa_act_2026-pdf#page=449)

**Lean.** `cross_objection_service_dates_depend_on_a_missing_field` checks that the form's printed destination is absent and the actual order-type field exists. The model uses the recorded Part C labels after the corrigendum.

### 3. The Tribunal appeal form and the Act print different rectification clocks

Form 115 Note 9 measures six months for a miscellaneous application from actual receipt of the Tribunal order. Section 363(2) of the 2025 Act describes the Tribunal's rectification window as six months from the end of the month in which it passed the order. For a delayed service, the printed dates can differ. Under the similarly worded predecessor provision, the Bombay High Court in *Accost Media LLP* held that the filing period began on service, taking account of the obligation to supply a copy and the applicant's need for one. That decision provides a basis for reconciling the language. The comparison concerns the dates on the face of the sources and distinguishes a party's filing from the Tribunal's act of rectification. [Form 115, Note 9](https://www.incometax.gov.in/iec/foportal/sites/default/files/2026-03/En-Notified-IT-Rules-2026-20-03-2026.pdf#page=689) · [2025 Act, section 363](https://www.incometaxindia.gov.in/documents/d/guest/income_tax_act_2025_as_amended_by_fa_act_2026-pdf#page=449) · [Accost Media LLP, paragraphs 3–5](https://www.livelaw.in/pdf_upload/accost-media-bhc-634905.pdf#page=3)

**Lean.** `form_and_act_print_different_rectification_clocks` uses an April order, service on 10 May and a filing on 5 November. It checks that filing falls after the unadjusted end-of-October window and on or before the form's 10 November date. It assumes the printed triggers and this calendar example. The court's approach to service and the effect on a specific filing require separate analysis.

### 4. The block return form was gazetted after a filing period could expire

From 1 April 2026, rule 180(1) called for Form ITR-BN for returns under section 294(1)(a). G.S.R. 656(E) first published the form itself as Appendix IV. The instrument is dated 24 July and recorded by the Gazette on 25 July, with deemed effect from 1 April. Section 294(1)(a) lets an authorised notice fix up to sixty days for the return, with a further thirty days in specified audit cases. A notice served on 15 April under the new Act could have run its full response period before the form appeared in the Gazette. Relief for any actual notice or late return depends on the applicable facts and directions. [March Rule 180](https://www.incometaxindia.gov.in/documents/81799/11848482/En-Notified-IT-Rules-2026-20-03-2026.pdf/a332bf2a-da14-8b94-dde2-5a2ea1428318?t=1773990110473#page=139) · [2025 Act, section 294](https://www.incometaxindia.gov.in/documents/d/guest/income_tax_act_2025_as_amended_by_fa_act_2026-pdf#page=392) · [G.S.R. 656(E) and Appendix IV](https://egazette.gov.in/WriteReadData/2026/274815.pdf) · [CBDT notice of introduction](https://www.incometax.gov.in/iec/foportal/latest-news?link=1&page=%2C2)

**Lean.** `block_return_deadline_can_precede_publication_of_the_form` checks that the rule's start and the form's deemed start coincide, yet both a sixty-day period and a ninety-day extended period for the example notice finish before the Gazette date. It assumes a valid notice served on the stated day. The calculation concerns the published form and does not encode filing-system availability or the outcome of any penalty or assessment.

## Coverage and reproduction

The [rule index](data/income-tax-forms-2026/rule-index.csv) and [form index](data/income-tax-forms-2026/form-index.csv) locate every numbered heading in the March English text. The authority screen compares the rule printed in each form heading with rules that mention the form number in running text. All twelve apparent misses appear as bare numbers in the tables to rules 145 and 219. The separate citation screen records 67 express section-and-Act references to the 1961 and 2025 Income-tax Acts and the Information Technology Act. It finds the two block-assessment citations in Forms 115 and 116 and the rule 233 reference already documented in the Jan Vishwas review. Many citations to the 1961 Act expressly concern transactions or proceedings governed by its savings. The form-row, date and publication findings come from following the source texts around those references. This check covers the original English rules and numbered forms, with targeted review of changes affecting the reported findings. [Authority candidates](data/income-tax-forms-2026/authority-candidates.csv) · [Act references](data/income-tax-forms-2026/act-references.csv) · [Jan Vishwas omissions review](UNION-JAN-VISHWAS-2023-REFERENCES-AUDIT.md)

Use the India Law snapshot at `758a0a03fcbecc8579e061fd4681f2662a2c9506`. The Gazette Markdown file's SHA-256 is `476ad5034cac9d09de66cb9e3172c7e6567232e9308b235fc9d60672047de351`. Use Lean 4.35.0 and the Global Law library at `f2c98dd20ed447881b3e22f94c51c840faf89025`.

```sh
python3 vulnerabilities/tools/scan_income_tax_2026_forms.py \
  india-law/central/gazette/2026/03/20/CG-DL-E-20032026-271092.md results
diff -r vulnerabilities/data/income-tax-forms-2026 results

proof="$PWD/vulnerabilities/lean/IndiaIncomeTaxForms2026.lean"
(
  cd global-law/lean-proofs
  lake build +LegalProofs.History
  lake env lean -DwarningAsError=true "$proof"
)
```
