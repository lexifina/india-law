# Income-tax authority and transition audit

This pass records 17 findings and checks through 10 December 2026. It reviews enabling citations to the Income-tax Act, 1961, applies a separate Gazette screen after its repeal, and traces the published instruments through the Finance Acts and the December 2026 residence-verification changes. The previous forms audit covers a separate set of March 2026 form defects. [Lean proofs](lean/IndiaIncomeTaxAuthorityTransition.lean) · [Source manifest](data/income-tax-authority-transition/sources.csv) · [Previous forms audit](INCOME-TAX-FORMS-2026-AUDIT.md)

## Coverage

The parent Act registry resolves 545 previously unindexed central Gazette rows across 53 sections and 68 section and subsection combinations. The reviewed consolidation contains the cited address in 538 rows. Five rows refer to sections later omitted, and two cite a subsection that the Finance Act, 2025 later made inapplicable. The number recorded in one 2014 recital disagrees with the parent Act. Address resolution checks the recorded section and subsection marker. A particular instrument's scope and authority still depend on the law applicable at its date. [Resolution ledger](data/income-tax-authority-transition/authority-resolutions.csv) · [Parent addresses and PDF pages](data/income-tax-authority-transition/parent-addresses.csv)

The separate screen covers the 1,550 central Gazette Markdown records at or after 1 April 2026 in the pinned corpus, which ends on 19 November for this collection. It identifies 21 records whose body names the 1961 Act. Ten name old section 10(46), including recitals that use “in pursuance” and fall outside the original enabling-citation parser. The audit compares all ten Gazette PDFs, including the savings recitals and their statements of the covered years. Selected later orders are reviewed directly from the publisher. [Monthly coverage](data/income-tax-authority-transition/monthly-coverage.csv) · [Post-repeal mentions](data/income-tax-authority-transition/post-repeal-mentions.csv) · [Original screen scope](EXPANDED-AUDIT.md)

## Citation and statutory defects

### T01. The 2014 capital-gains Gazette prints Act 42 of 1961

Both the Hindi and English versions of S.O. 1498(E) print 42 as the Act number. The actual Income-tax Act, 1961 is Act 43 of 1961. The English recital names the Act and section 48, Explanation clause (v), and the operative text adds a cost inflation index entry to S.O. 709(E). The discrepancy is in the printed identifier. [Hindi Gazette](https://egazette.gov.in/WriteReadData/2014/159873.pdf#page=1) · [English Gazette](https://egazette.gov.in/WriteReadData/2014/159873.pdf#page=2) · [Principal Act identifier](https://www.incometaxindia.gov.in/hi/w/section-1-64)

**Lean** · `the_2014_capital_gains_notice_misstates_the_act_number` assumes the transcribed number and year pairs. It checks that the year agrees and the Act number differs.

### T02. The 2023 commodity fund notice gives clause (23EC) the wrong locator type

S.O. 3984(E) describes its power as “sub-section (23EC)” of section 10. The Act expressly calls (23EC) a clause of section 10 in a later cross-reference. The printed number still identifies the provision about contributions to qualifying commodity-market protection funds. [S.O. 3984(E)](https://egazette.gov.in/WriteReadData/2023/248667.pdf#page=2) · [Section 10(23EC)](https://cleartax-media.s3.amazonaws.com/finfo/wg-utils/cms-tool/acaa92e8-cc20-4fc1-b6f8-c4ffdbdb8099.pdf#page=74) · [Act cross-reference](https://cleartax-media.s3.amazonaws.com/finfo/wg-utils/cms-tool/acaa92e8-cc20-4fc1-b6f8-c4ffdbdb8099.pdf#page=113)

**Lean** · `the_commodity_fund_notice_gives_the_clause_the_wrong_kind` assumes the recorded locator types. It checks that the identifier is identical and the type differs.

### T03. The published savings clause omits “or,” and a later notice repeats it

The enacted English section 536(2)(c) prints “proceedings initiated on after” 1 April 2026. The November Kerala Abkari Workers Welfare Fund notice repeats the wording. The other nine reviewed section 10(46) Gazette PDFs print “on or after.” The Finance Act, 2026 changes the opening cross-reference in section 536(2) and substitutes clauses (g), (h), and part of (l). The Department's guidance explains clause (c) using the inclusive wording. [Act as published](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=491) · [November notice](https://egazette.gov.in/WriteReadData/2026/278060.pdf#page=3) · [July comparator](https://egazette.gov.in/WriteReadData/2026/274687.pdf#page=3) · [Finance Act](https://egazette.gov.in/WriteReadData/2026/271439.pdf#page=65) · [Department guidance](https://www.incometax.gov.in/iec/foportal/help/all-topics/e-filing-services/objective-and-scope-new-act-faq)

**Lean** · `the_november_recital_repeats_the_acts_missing_connector` uses transcribed word sequences. It checks agreement between the Act and the November notice and disagreement with the July comparator. The textual comparison leaves the legal construction of the omitted word open.

## Repeal, savings and timing

### T04. The initiation date and relevant tax year are separate tests

Section 536(2)(c) covers proceedings pending at commencement or initiated on or after commencement for tax years beginning before 1 April 2026, using the Department's inclusive reading of the connector. The November and July section 10(46) notices use savings language and identify earlier financial years. A legacy assessment year labelled 2026–27 concerns the financial year that started in 2025. [Act](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=491) · [Department guidance](https://www.incometax.gov.in/iec/foportal/help/all-topics/e-filing-services/objective-and-scope-new-act-faq) · [July notice periods](https://egazette.gov.in/WriteReadData/2026/274868.pdf#page=4)

**Lean** · `the_legacy_proceeding_test_uses_the_year_and_the_proceeding_separately` assumes that proceedings concern the stated tax year and that the start date is inclusive. It compares a pending legacy matter, a legacy matter initiated on the boundary, and a later proceeding for a new-Act year.

### T05. The Finance Act separates the legacy interest rule from any later rate change

As enacted, clause (g) directs use of the new Act's interest provisions for the stated legacy proceedings when a refund or default arises after commencement. Finance Act, 2026 section 122 replaces that with the legacy interest provisions and an inclusive commencement-day trigger. A substituted rate under the new Act applies from the date on which that rate is modified. [Enacted clause](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=492) · [Substituted clause](https://egazette.gov.in/WriteReadData/2026/271439.pdf#page=65)

**Lean** · `the_legacy_interest_rule_and_the_rate_modification_have_distinct_triggers` checks a legacy-year event on commencement and a hypothetical rate change in July. The example assumes a qualifying proceeding and supplied dates. It gives no actual interest rate.

### T06. The recapture provision now includes other reasons for legacy inclusion

Original clause (h) concerns a conditional deduction or exclusion and a later violation. The substituted text also covers other reasons if the amount would have been required to be included in a subsequent tax year under the repealed Act. The replacement keeps the legacy head-of-income rule. [Original clause](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=492) · [Amendment, clauses (h)(i)–(ii)](https://egazette.gov.in/WriteReadData/2026/271439.pdf#page=65)

**Lean** · `the_substituted_recapture_clause_covers_other_legacy_reasons` compares a reason outside the original condition-breach branch. It assumes that legacy law would require inclusion for the positive example and checks a negative example where legacy law would not.

### T07. Continuation of a legacy instrument is conditional on consistency

Section 536(2)(j) treats specified legacy instruments as issued under the corresponding new-Act provision insofar as they are consistent with it. The April treaty notice below has a separate chronology and enabling reference. A dated citation alone gives no comparison of the corresponding provisions. [Instrument savings clause](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=492)

**Lean** · `the_instrument_saving_requires_consistency` assumes a qualifying legacy instrument and a corresponding provision. It checks both values of the consistency condition. The factual consistency of any instrument requires source review.

### T08. The 2025 Finance Act uses omission and cessation as distinct instructions

Sections 71 and 73 omit sections 206AB and 206CCA from 1 April 2025. Section 72 adds a proviso under which section 206C(1H) ceases to apply from that day. The Gazette citations grouped under these addresses predate the changes, including the 6 January 2025 section 206C(1H) notice. [Finance Act commencement](https://egazette.gov.in/WriteReadData/2025/262125.pdf#page=1) · [Sections 71–73](https://egazette.gov.in/WriteReadData/2025/262125.pdf#page=34) · [January Gazette](https://egazette.gov.in/WriteReadData/2025/259978.pdf)

**Lean** · `two_sections_were_omitted_and_one_subsection_stopped_applying` assumes the printed omission list and cessation date. It verifies the two omissions, the different treatment of subsection (1H), and the example chronology.

### T09. The legacy ITR-2 amendment expressly names assessment year 2026–27

G.S.R. 227(E) uses sections 139 and 295 of the 1961 Act. Its English text specifies 31 March 2026 as its start and applies the replacement ITR-2 to returns for assessment year 2026–27. This is the legacy assessment year associated with the financial year ending 31 March 2026. The 2025 Act begins on 1 April. [G.S.R. 227(E)](https://egazette.gov.in/WriteReadData/2026/271435.pdf#page=38) · [New Act commencement](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=1)

**Lean** · `the_legacy_return_form_covers_the_assessment_year_named_for_2026` checks the stated start before the transition and the one-year difference between the legacy financial-year and assessment-year labels.

### T10. The joint-venture notice gives a deemed date and an open-ended label

S.O. 6290(E), dated 19 November 2026, invokes section 47(xx) of the 1961 Act with the new Act's section 536(2)(c). It deems the entity notification effective from 1 April 2023 and says it applies for assessment year 2023–24 and subsequent assessment years. The cited savings route refers to legacy tax years. The new Act separately provides for notified joint ventures in the definition attached to section 70(1)(zl). Applying the notice to a new-Act tax year would require resolving the relevant authority and savings. [November notification](https://egazette.gov.in/WriteReadData/2026/278064.pdf#page=2) · [Savings provision](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=491) · [New Act, section 70](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/acts/income-tax-act-2025/sec-070.md)

**Lean** · `the_joint_venture_notice_is_retroactive_and_cites_a_bounded_saving` checks the stated deemed date and Gazette date against the transition. It also checks that a new-Act year fails the modeled legacy-year predicate. Another source of authority is outside that predicate.

### T11. A difficulty-removal order can be made after repeal and apply to an earlier year

Section 535(2) permits adaptations for assessments for the year ending 31 March 2026 or an earlier year. Subsection (3) separately limits when an order can be made. S.O. 6385(E), dated 25 November 2026, cites both the general and specific adaptation powers and supplies a tolerance range for the earlier financial year and its 2026–27 assessment year. [Section 535](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=491) · [November order](https://www.incometax.gov.in/iec/foportal/sites/default/files/2026-11/Notification-no-153-2026.pdf#page=1)

**Lean** · `an_adaptation_order_can_be_made_after_repeal_for_an_earlier_year` assumes the reported year-end and dates. It checks the November order, a later tax year and a hypothetical order well after the three-year limit.

## December residence-verification instruments

### T12. The new form route changes at 1 April 2017

Substituted rule 75 uses Form 41A for income from the transfer of investments made before 1 April 2017. Investments made on or after that date use Form 41, and the rule also uses Form 41 for other income. Both investment branches require the certificate referenced in section 159(8)(a) and their respective information under paragraph (b). [Rule 75(2)–(5)](https://egazette.gov.in/WriteReadData/2026/278426.pdf#page=9)

**Lean** · `the_residence_form_changes_at_the_inclusive_investment_cutoff` assumes an otherwise covered claim and a single investment date or other income. It checks the forms for the day before, the boundary day, and other income.

### T13. The December amendment uses “substituted” for a form absent from the March sequence

The March Appendix III goes from Form 41 to Form 42. The December amendment expressly substitutes Form 41, then instructs that after Form 41 the following form shall be “substituted,” and prints Form 41A. Revised rule 75(2) names Form 41A as its intended form. The issue is the amendment verb relative to the visible baseline sequence. [March Appendix](https://www.incometax.gov.in/iec/foportal/sites/default/files/2026-03/En-Notified-IT-Rules-2026-20-03-2026.pdf#page=415) · [December amendment](https://egazette.gov.in/WriteReadData/2026/278426.pdf#page=12)

**Lean** · `the_december_amendment_uses_substitution_for_a_form_absent_in_march` uses the March form sequence and the printed December verb. It checks the missing baseline target and the actual verb. Effectiveness of the intended insertion is a legal question.

### T14. The legacy residence mapping leaves lettered references without literal destinations

Paragraph 4(i) of S.O. 6584(E) maps section 159(8) of the new Act to section 90(5) of the old Act when applying rule 75 to legacy assessments. Rule 75 separately references section 159(8)(a) for the certificate and (b) for other material. The old Act places those duties in standalone subsections 90(4) and (5). The order's instruction to adapt the rule as needed, and paragraph 2's express certificate requirement, provide a basis for reading the provisions together. The literal subsection substitution still produces absent addresses. Paragraph 4 also gives explicit legacy destinations for both form references. [Rule 75](https://egazette.gov.in/WriteReadData/2026/278426.pdf#page=9) · [New Act, section 159(8)](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=188) · [Old Act, section 90](https://www.incometaxindia.gov.in/w/section-90-63) · [Order, paragraphs 2 and 4](https://www.incometax.gov.in/iec/foportal/sites/default/files/2026-12/Notification-no-162-2026.pdf#page=2)

**Lean** · `literal_application_of_the_residence_mapping_leaves_absent_suffixes` assumes the three transcribed address sets and mapping. It checks that both new lettered provisions exist, both literal legacy destinations are absent, and the unlettered legacy subsection exists.

### T15. Form 41A offers individual status while requiring a management statement

Note 4 of Form 41A lists an individual as a status. Note 7 includes a certified statement that at least two directors or persons managing the applicant's affairs were resident in the other contracting state. The printed statement requirement supplies no separate instruction for an individual who manages their own affairs. Rule 75(3) links acceptance of residency to providing the required documents. Whether a different showing can satisfy the rule depends on its application. [Form 41A, notes 4 and 7](https://egazette.gov.in/WriteReadData/2026/278426.pdf#page=14) · [Rule 75(3)](https://egazette.gov.in/WriteReadData/2026/278426.pdf#page=9)

**Lean** · `the_early_investment_form_lists_individuals_and_an_entity_style_statement` checks the individual option and the literal two-person requirement. It assumes one person manages the applicant's affairs in the failing example.

### T16. The April treaty notice publishes a memorandum effective before repeal

S.O. 1715(E) is dated 2 April 2026 and invokes section 90(1) of the 1961 Act. It identifies 8 July 2025 as the date the bilateral memorandum entered into force, based on the later signature. The notice uses the legacy section after repeal while describing an arrangement that predates it. The dates do not establish whether a particular request or the notice itself is within a savings provision. [Treaty notification](https://egazette.gov.in/WriteReadData/2026/271537.pdf#page=2) · [Instrument savings](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=492)

**Lean** · `the_assistance_notice_postdates_repeal_and_the_memorandum_predates_it` compares the Gazette and memorandum dates with the modeled transition date.

### T17. The December order qualifies the response period by the assessment time remaining

Paragraph 3 of S.O. 6584(E) calls for a reasonable period to supply missing residence material in a pending assessment and makes that direction subject to the time available for completion. The order supplies no uniform number of days. Near the assessment deadline the two considerations can point to different response periods. [Order, paragraph 3](https://www.incometax.gov.in/iec/foportal/sites/default/files/2026-12/Notification-no-162-2026.pdf#page=2)

**Lean** · `a_short_assessment_window_caps_the_modeled_response_period` uses an illustrative fourteen-day request and remaining assessment windows of three and twenty days. It checks the smaller bound in each case. The assumed fourteen days represent a scenario, with reasonable time in an actual assessment left to its facts.

## Verification and reproduction

The replay uses 61 wording checks across 122 selected pages of 23 checksummed PDFs. It also checks the Gazette images for the bilingual 2014 misnumbering and the original savings-clause wording. The 1961 address register uses a published 2025 consolidation mirror and targeted Gazette verification for the amendment and transition points. This supplies dated locator checks while leaving full amendment-by-amendment validation of all 545 records open. [Checked anchors](data/income-tax-authority-transition/checked-anchors.csv) · [PDF coverage](data/income-tax-authority-transition/pdf-coverage.csv)

The national replay reproduced 7,030 candidate flags over 102,255 records, 1,162 cross-Act candidates and 202 enabling-authority flags. All 29 Global Law detector tests passed. The full suite compiled with Lean 4.35.0 and warnings as errors. Each new theorem depends on no axioms and rejects a tested change to a premise or comparison. The three Gazette authority passes now cover 3,196 of the original 19,334 unindexed rows, leaving 16,138 in that queue. Wider source and history gaps remain documented in the expanded audit. [Pinned methodology and scope](EXPANDED-AUDIT.md)

Use the pinned India Law corpus at `758a0a03fcbecc8579e061fd4681f2662a2c9506` and its cross-Act output. Download the PDFs from the manifest and extract UTF-8 text alongside each PDF with physical-page markers of the form `--- PDF N ---`. The replay used pypdf. Compare the generated CSVs with the committed results.

```sh
python3 vulnerabilities/tools/scan_income_tax_authority.py \
  /path/to/cross-act-output/authority.csv /path/to/india-law \
  /path/to/documents vulnerabilities/data/income-tax-authority-transition /path/to/results

lean -DwarningAsError=true vulnerabilities/lean/IndiaIncomeTaxAuthorityTransition.lean
```
