# Employees’ State Insurance regulations rollout

This pass records 18 findings and checks through 10 December 2026. It compares the July draft, the final Employees’ State Insurance (General) Regulations, 2026, two wage notifications, the parent Code and rules, and the March Supreme Court decision on adoption-related maternity benefit. [Lean proofs](lean/IndiaESIRegulationRollout.lean) · [Source manifest](data/esi-regulations-and-rollout/sources.csv)

The English index covers 122 draft and 126 final regulation labels, 27 draft and 29 final forms, and three schedules in each edition. The normalized text comparison locates differences in 52 of the 122 comparable regulation blocks, 23 of the 27 comparable form blocks and three schedules. A difference is a review signal and can reflect punctuation, layout or substantive editing. There were 250 parsed references to forms and regulations within the two instruments. Every parsed label resolves in its edition. The purpose of the destination, nesting of a reference and bilingual inconsistencies require checks against the source pages. [Publication index](data/esi-regulations-and-rollout/publication-index.csv) · [Draft-to-final comparison](data/esi-regulations-and-rollout/draft-final-comparison.csv) · [Reference checks](data/esi-regulations-and-rollout/same-publication-references.csv)

## Publication, savings and wage notices

### 1. The draft has two publication indicators with different consultation dates

The draft Gazette masthead reads 22 July 2026. Its electronic identifier contains 29 July. The final preamble says the draft was made available to the public on 22 July. Section 158(a) requires at least 45 days from publication in the Official Gazette. The date printed in the final recital and the date embedded in the draft identifier therefore need separate fields in any consultation chronology. [Draft masthead and identifier](https://labour-codes-by-vivek.github.io/sources/ntf-2026-07-13-draft-esi-general-regulations.pdf#page=1) · [Final recital](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=117) · [Section 158](https://www.labour.gov.in/static/uploads/2025/07/b0620548445580767b5c0d18c95c26f7.pdf#page=96)

**Lean** · `the_two_draft_date_indicators_produce_different_consultation_bounds` assumes the two day-of-year labels and the minimum interval. Adding 45 days gives 5 September and 12 September respectively. The model leaves the legally controlling publication date open.

### 2. The November instruments act on three different legal addresses

The final General Regulations supersede the 1950 General Regulations with a saving for earlier acts and omissions. Section 164(2)(b) provides a one-year continuation for compatible instruments made under the former ESI Act. The corrected commencement notification identifies the applicable entry for section 164. On 21 November 2026, the new General Regulations were published alongside the wage notice that supersedes rule 50 of the separate 1950 Central Rules and the exemption notice that uses the amount specified in rule 52. [1950 General Regulations](https://thc.nic.in/Central%20Governmental%20Regulations/Employees%27%20State%20Insurance%20%28General%29%20Regulations%2C%201950.pdf#page=8) · [Final regulation preamble](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=117) · [Code savings](https://www.labour.gov.in/static/uploads/2025/07/b0620548445580767b5c0d18c95c26f7.pdf#page=98) · [Commencement corrigendum](https://archive.org/download/in.gazette.central.e.2025-12-20.268694/268694.pdf#page=2) · [Wage and exemption notices](https://beta.arfma.org/resources/government-circulars/esi-wage-ceiling-notifications-so-6338e-6339e-2026.pdf)

**Lean** · `the_esi_instruments_have_three_distinct_transition_addresses` assumes the three named targets and whether an earlier act falls within the saving. It verifies that the addresses remain distinct.

### 3. The new membership ceilings and the contribution exemption use different wage periods

S.O. 6339(E) specifies monthly ceilings of ₹21,000 generally and ₹25,000 for a qualifying person with a disability. S.O. 6338(E) uses the average daily wage amount in former rule 52. The High Court's reprint gives an inclusive ₹176 threshold and identifies the September 2019 amendment. [Monthly ceilings](https://beta.arfma.org/resources/government-circulars/esi-wage-ceiling-notifications-so-6338e-6339e-2026.pdf#page=2) · [Exemption notice](https://beta.arfma.org/resources/government-circulars/esi-wage-ceiling-notifications-so-6338e-6339e-2026.pdf#page=4) · [Former rule 52](https://thc.nic.in/Central%20Governmental%20Rules/Employees%E2%80%99%20State%20Insurance%20%28Central%29%20Rules%2C%201950..pdf#page=25)

**Lean** · `monthly_membership_and_daily_contribution_exemption_use_distinct_tests` assumes the thresholds and qualifying classification. It checks ₹22,000 per month under each membership ceiling and ₹176 and ₹177 under the daily exemption.

## New claim provisions and retained eligibility wording

### 4. The English and Hindi versions both skip paragraph (5) of regulation 29B

The printed employment-injury procedure moves from paragraph (4), on direct payment to dependants, to paragraph (6), on recording reasons and making an ordinary claim after refusal. Both editions have the same numbered jump. The source establishes a numbering gap. [Hindi page](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=20) · [English page](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=136)

**Lean** · `both_editions_of_the_injury_claim_provision_skip_five` compares both read sequences and verifies the missing label.

### 5. Deemed-claim administration has a separate appointment trigger

Regulations 29A–29D and Forms 1C and 8B are new in the final edition. The last proviso to regulation 29C assigns the start of administration under regulations 29A and 29B to a Director-General order. Publication of the General Regulations and activation of that procedure are distinct events. This audit did not establish the date of a separate activation order. [Deemed and employment-injury claims](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=135) · [Appointment clause and funeral claims](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=137) · [Edition index](data/esi-regulations-and-rollout/draft-final-comparison.csv)

**Lean** · `the_deemed_claim_route_begins_at_the_modeled_director_order_date` assumes an optional order date and tests the modeled day before appointment and the first day of operation.

### 6. A missing employer return changes the payment route while the claim can continue

Regulation 29A uses the employer's Form 8B return, a certificate issued in the Corporation's system and the specified Aadhaar-linked details for deemed sickness and maternity payments. Regulation 38(3) sets a monthly minimum for Form 8B and requires a nil return where applicable. Regulation 29C preserves the ordinary claim routes and prevents withholding solely because an employer misses the return or verification deadline. [Deemed-claim requirements](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=135) · [Ordinary claim path and safeguard](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=136) · [Non-filing safeguard](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=137) · [Form 8B](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=197)

**Lean** · `the_form_8b_condition_gates_deemed_payment_and_the_claim_route_survives` assumes the three automatic payment inputs and the other applicable requirements for an ordinary claim. It checks the effect of an absent return and separate claim input.

### 7. The general benefit-choice wording is broader than the statutory list it cites

Regulation 29C describes a person entitled to more than one benefit for the same period. It also gives a higher-daily-rate default when the person makes no choice. Section 41(5) refers specifically to the concurrent benefit combinations in subsection (4), which names sickness, maternity and temporary disablement. The statute's choice clause contains no express higher-rate default. The regulation's reference to section 41(5) matters when reading the scope of the general wording. [Regulation 29C](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=136) · [Section 41(4)–(5)](https://www.labour.gov.in/static/uploads/2025/07/b0620548445580767b5c0d18c95c26f7.pdf#page=37)

**Lean** · `regulation_29c_prints_a_broader_description_than_the_section_41_list` assumes concurrent benefits for the comparison. It checks that the statutory list excludes a pair involving permanent disablement even though the general phrase, read alone, would cover it. The proof assumes no actual entitlement to the example pair.

### 8. ESI keeps its adoption-age condition after the ruling on section 60(4)

Regulation 87 uses up to three months of age, following the express addition to the Chapter IV definition of insured woman in section 2(91). The Supreme Court held the age limit in Chapter VI section 60(4) unconstitutional in March 2026 and read that subsection without an age condition. The November ESI procedure retains the separately printed Chapter IV age condition. Sections 41(7)(b) and 61 matter to the coordination of the two chapters. The judgment's express disposition addresses section 60(4). [ESI regulation 87](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=161) · [Code definition](https://www.labour.gov.in/static/uploads/2025/07/b0620548445580767b5c0d18c95c26f7.pdf#page=14) · [Chapter VI provisions](https://www.labour.gov.in/static/uploads/2025/07/b0620548445580767b5c0d18c95c26f7.pdf#page=47) · [Supreme Court, paragraphs 167–168](https://api.sci.gov.in/supremecourt/2021/18032/18032_2021_7_1502_69584_Judgement_17-Mar-2026.pdf#page=99)

**Lean** · `the_esi_age_text_remains_after_the_ruling_on_the_parallel_chapter` holds other eligibility conditions fixed. It checks the printed boundary at three months and the difference at four months under the ESI text and the Court's reading of Chapter VI.

### 9. The two language versions give different figures for the same cataract entry

The English extended-sickness list in regulation 50 gives 6/60 or less for immature cataract. The Hindi list gives 6/6 or less. The separate discharge list in regulation 103 gives 6/6 or less in both English and Hindi. The draft already shows the discrepancy in regulation 50. The distinction survives visual inspection of the final pages. [English regulation 50](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=145) · [Hindi regulation 50](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=29) · [English regulation 103](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=167) · [Hindi regulation 103](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=50) · [July draft](https://labour-codes-by-vivek.github.io/sources/ntf-2026-07-13-draft-esi-general-regulations.pdf#page=94)

**Lean** · `the_english_and_hindi_extended_sickness_tables_print_different_thresholds` assumes the common numerator and the visually checked denominators. It verifies which paired lists disagree.

## Deadlines, forms and delegated administration

### 10. The two life-certificate procedures use different calendar months

The July draft used January for the permanent-disablement life certificate. Final regulation 111 moves it to April and creates a rolling twelve-month validity period for submission through the designated portal. Regulation 112 retains January for the dependants’ declaration and life certificate. [Draft regulation 111](https://labour-codes-by-vivek.github.io/sources/ntf-2026-07-13-draft-esi-general-regulations.pdf#page=110) · [Final regulations 111–112](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=171)

**Lean** · `the_final_life_certificate_months_diverge_by_benefit` assumes the printed calendar months and the digital validity period. It verifies the split.

### 11. Medical appeals have a specific 90-day filing period

Section 37(7) permits an appeal to the Medical Appeal Tribunal or directly to the Employees’ Insurance Court. Rules 23–24 use 90 days from communication and permit late filing for sufficient reasons. Rule 24 is headed as a second appeal and its body accepts the decision of either the Board or the Tribunal as the trigger. Regulation 119's general three-year period should be tracked separately from the specific appeal procedure. [Section 37](https://www.labour.gov.in/static/uploads/2025/07/b0620548445580767b5c0d18c95c26f7.pdf#page=34) · [Rules 23–24](https://www.labour.gov.in/static/uploads/2026/05/c63c658b9cc252b4e29c8da26c235c48.pdf#page=165) · [General court period](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=172)

**Lean** · `medical_appeals_have_their_own_ordinary_period_and_condonation` assumes the ordinary period and whether lateness is excused. It compares days 90 and 91 under those inputs.

### 12. The recovery proviso sets independent limits measured from different dates

Section 125 uses an initial five-year period. For the Corporation's court application following such a proceeding, final regulation 119(2) sets the ordinary three-year limit from accrual and an eight-year outer cap from the period to which the claim relates. When the employer has declared the amount, the clause separately states a five-year limit from declaration. [Section 125](https://www.labour.gov.in/static/uploads/2025/07/b0620548445580767b5c0d18c95c26f7.pdf#page=75) · [Regulation 119](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=173)

**Lean** · `the_esi_recovery_proviso_combines_two_distinct_limits` assumes the whole-year comparison points and the stated triggers. It verifies that a claim within the modeled accrual period can still fail the outer cap.

### 13. The final leave-pay adjustment waits for actual payment

Regulation 102 keeps the protection against reducing employment benefits solely because of contribution liability. It permits a same-period leave-pay adjustment by a benefit actually received, requires a written calculation and requires reversal to the extent the benefit is reduced or disallowed. Withdrawal of a class of benefit instead requires prior approval. [Draft regulation 102](https://labour-codes-by-vivek.github.io/sources/ntf-2026-07-13-draft-esi-general-regulations.pdf#page=106) · [Final regulation 102](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=166)

**Lean** · `the_final_leave_pay_formula_waits_for_receipt_and_restores_a_reversed_adjustment` assumes otherwise applicable leave pay of 100 and a same-period payment of 20 later reduced to 15. It verifies zero adjustment before receipt and the 5-unit reversal in that example.

### 14. The final Form 9 fixes the draft's accident-book reference

The draft form cited regulation 66. That regulation governs commutation of permanent disablement benefit. The final Form 9 cites regulation 53, which governs the accident book. [Draft Form 9](https://labour-codes-by-vivek.github.io/sources/ntf-2026-07-13-draft-esi-general-regulations.pdf#page=126) · [Final Form 9](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=198) · [Final commutation rule](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=153)

**Lean** · `the_final_accident_book_form_points_to_the_accident_book_rule` assumes the cited addresses and the titles of the corresponding regulations. It checks the transfer to the correct subject.

### 15. Claim forms update the fine but omit the Code's dishonesty qualifier

The draft sickness-benefit form prints a maximum fine of ₹2,000 for a false statement to obtain benefit. The final form uses ₹50,000, also used in final Forms 12, 13 and 20. Section 133(o) uses dishonesty in describing its false-return, report, statement or information offence and section 133(iii) sets the maximum fine. Form 7's general warning omits that qualifier. [Draft Form 7](https://labour-codes-by-vivek.github.io/sources/ntf-2026-07-13-draft-esi-general-regulations.pdf#page=123) · [Final Form 7](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=194) · [Code offence and sanction](https://www.labour.gov.in/static/uploads/2025/07/b0620548445580767b5c0d18c95c26f7.pdf#page=81)

**Lean** · `the_form_updates_the_fine_and_the_code_has_a_dishonesty_condition` assumes the recorded maxima and the statutory element. It checks the change in amount and the modeled application of the qualifier.

### 16. Acquiring a family voids the old nomination immediately

Regulation 78 directs use of new Form 1C. A prior nomination made without a family becomes invalid immediately on acquiring one, while the employee has 90 days to nominate again. Paragraph (8) provides a route for an heir or legal representative where a valid nomination is absent. [Nomination and replacement period](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=158) · [Payee fallback](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=159) · [Form 1C](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=182)

**Lean** · `the_previous_nomination_ends_during_the_fresh_filing_window` assumes the old nomination was valid when made without a family. It checks an example within the 90-day window after acquiring a family.

### 17. The final relaxation clause adds public interest and ratification safeguards

Draft regulation 122 left the terms to the Director-General's judgment. The final provision requires public interest, reasons recorded in writing, and placement before the Corporation for ratification. [Draft clause](https://labour-codes-by-vivek.github.io/sources/ntf-2026-07-13-draft-esi-general-regulations.pdf#page=112) · [Final clause](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=174)

**Lean** · `relaxation_adds_reasons_public_interest_and_ratification_submission` assumes the three stated safeguards. It verifies that omitting any one of the modeled conditions changes the result.

### 18. The final accident-report provision moves the name of the recipients into its provisos

The draft's opening line named the appropriate Branch Office and Insurance Medical Officer. The final opening line specifies Form 10 and the filing mode without naming recipients. It still names both in the serious-injury and delayed-absence provisos, and it retains a route using the occupational safety rules' accident form with the additional Form 10 information. [Draft regulation 55](https://labour-codes-by-vivek.github.io/sources/ntf-2026-07-13-draft-esi-general-regulations.pdf#page=96) · [Final regulation 55](https://egazette.labourcodesadvisor.com/2026/278125.pdf#page=148)

**Lean** · `accident_report_recipients_move_out_of_the_opening_clause` assumes the locations of the designations in the original and final text. It checks where they appear and leaves the operation of the service rule for an individual case open.

## Verification and limits

The focused replay verifies 66 anchors across 225 selected pages in ten checksummed source PDFs. Image readings cover the wage notices, the English and Hindi numbering jump, and the four vision-entry readings. The national Global Law replay reproduced 7,030 text candidates across 102,255 records, 1,162 cross-Act candidates and 202 enabling-authority flags. All 29 upstream detector tests passed. Coverage includes the complete English draft and final numbering and form inventories and selected Hindi comparisons. Remaining national candidate and coverage limits are recorded in the earlier reports. [Focused anchors](data/esi-regulations-and-rollout/checked-anchors.csv) · [Image observations](data/esi-regulations-and-rollout/page-image-observations.csv) · [National detector scope](EXPANDED-AUDIT.md)

Supply the named PDFs and their UTF-8 sibling text files with physical-page markers of the form `--- PDF N ---`. The two wage notices and the selected reprint pages use visual or OCR readings when their searchable text omits characters.

```sh
python vulnerabilities/tools/scan_esi_regulations.py \
  /path/to/documents vulnerabilities/data/esi-regulations-and-rollout /path/to/results

lean -DwarningAsError=true vulnerabilities/lean/IndiaESIRegulationRollout.lean
```
