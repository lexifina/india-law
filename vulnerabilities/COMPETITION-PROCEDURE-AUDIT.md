# Competition Act procedure and Commission filing guidance

This audit records nineteen findings as of 9 December 2026. It compares the Competition Act amendments brought into force in September 2024, the combination and general regulations, the settlement and commitment rules, and the Commission's filing material. The Commission's guidance is evidence of what readers are told. The Act, Gazette instruments and their savings provisions supply the legal comparison. [2023 amending Act](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf) · [September commencement](https://www.cci.gov.in/images/combinationlegalframeworknotification/en/notification1725955342.pdf#page=2) · [Combinations Regulations](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf) · [Lean proofs](lean/IndiaCompetitionProcedure.lean)

## Combination review and public participation

### 1. The standstill provision omits the separate deemed-approval trigger

Section 6(2A) states two events that end the ordinary standstill, expiry of 150 days and the Commission passing an order under section 31. The proviso to section 31(1) deems a combination approved without a separate order if the Commission fails to form its preliminary opinion within the section 29(1B) period. CCI's newer merger FAQ reads that deemed approval as an additional event ending the standstill. The text of section 6(2A) still describes an order being passed. [Original wording, section 6](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-act-20021652103427.pdf#page=15) · [150-day substitution](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf#page=5) · [Sections 29 and 31 amendments](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf#page=10) · [Section 31(1) proviso](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf#page=11) · [New merger FAQ](https://cci.gov.in/images/whatsnew/en/faq-book-english-compressed1747724324.pdf#page=68)

**Lean.** `phase_one_deeming_is_absent_from_the_literal_standstill_triggers` compares the two provisions at day 35, assuming a valid notice, no excluded time, no opinion and no separate order. It models a literal reading of the two triggers. The Commission's additional trigger comes from its construction of the Act.

### 2. The general FAQ still gives the 210-day standstill and review period

The Commission's general FAQ cites 210 days for the ordinary standstill and attributes the same review period to the former section 31(11). The 2023 amendments effective from 10 September 2024 cut the standstill to 150 days in section 6(2A), replace the outer deemed-approval rule with 150 days in section 31(6), and omit subsection (11). Regulation 33 preserves the previous regulations for notices already given before commencement. [General FAQ](https://www.cci.gov.in/faqs) · [Standstill amendment](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf#page=5) · [Review amendment](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf#page=12) · [Savings](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=34)

**Lean.** `the_general_faq_gives_the_former_standstill_and_final_review_period` places day 160 after the amended cap and before the former cap. It assumes the clock has run without exclusions and concerns a notice governed by the new regime.

### 3. The general FAQ gives 30 working days for the preliminary opinion

The general FAQ describes 30 working days and cites former regulation 19(1). Section 29(1B) now specifies 30 days from receipt. Regulation 19 of the 2024 instrument instead concerns calling for a report from the Director General. Regulation 14 governs the clock effects of defects and information requests. [General FAQ](https://www.cci.gov.in/faqs) · [Section 29(1B)](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf#page=10) · [Regulation 14](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=30) · [Regulation 19](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=31)

**Lean.** `the_general_faq_counts_working_days_for_phase_one` checks that five full weeks exceed 30 calendar days and contain only 25 working days under a five-day week. It assumes no extra holidays, excluded time or restart of the clock.

### 4. The show-cause response instructions retain the former 30-day period

The general FAQ gives parties 30 days to reply to a notice under section 29(1). The amended section gives 15 days. The separate statement of objections under section 29A(1) has a 25-day response period and occurs later in the review. [General FAQ](https://www.cci.gov.in/faqs) · [Sections 29(1) and 29A(1)](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf#page=10)

**Lean.** `the_general_faq_gives_the_former_show_cause_response_period` checks that a reply on day 20 fits the FAQ period and falls outside the amended section 29(1) period. It assumes elapsed days from receipt of that particular notice.

### 5. The general FAQ gives the former publication form and deadline

The FAQ's publication answer directs parties to use Form IV in Schedule II within ten working days of the publication direction. Regulation 21 now gives seven days and requires Form III in Schedule I. The current Form IV is used for offering modifications. Section 29(3) also gives affected persons ten days after publication to object, compared with the 15 working days reported in the old FAQ. [General FAQ](https://www.cci.gov.in/faqs) · [Section 29 amendments](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf#page=10) · [Regulation 21](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=32) · [Forms III and IV](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=44)

**Lean.** `the_general_faq_gives_the_former_publication_form_and_deadline` checks the form mismatch and nine days from direction that include seven working days. It also checks a separate example of 12 days after publication including ten working days for an objection. Each example assumes the stated working-day count.

### 6. The current public notice form points to the wrong summary field

Current Form III directs the publisher to column 1 of Form II for the combination summary. The public summary required by regulation 13(2) is attachment 7.6 of Form II or attachment 8.6 of Form I. Form II starts with basic information, and a party may have given only Form I. The Commission's downloadable Form III repeats the Gazette wording. [Regulation 13(2)](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=29) · [Form I, attachment 8.6](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=37) · [Form II, attachment 7.6](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=43) · [Public notice template](https://www.cci.gov.in/images/combinationfillingnotice/Form_III.pdf)

**Lean.** `the_publication_form_points_away_from_both_summary_attachments` compares the printed field with both attachment addresses. It leaves the parties' ability to supply the correct public summary in practice open.

### 7. The change-reporting deadline can expire before the change occurs

Regulation 15(1) requires the notifier to inform the Commission of any change to the filed information within ten working days of the Secretary's acknowledgement. A change arising on the eleventh working day cannot be reported as an event within that window. Subregulations (2) to (5) provide for assessment and possible invalidation after notice of a significant change. They supply no separate time anchor for a change that occurs later. [Regulation 13(3)](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=29) · [Regulation 15](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=31)

**Lean.** `a_change_after_the_acknowledgement_window_cannot_be_reported_in_time` proves that any report made on or after an eleventh-working-day change falls beyond the printed tenth-day deadline. It assumes the day of acknowledgement sets the clock and leaves the Commission's treatment of a late-arising change open.

### 8. The stock-exchange filing clock names shares even where the Act covers convertibles

Section 6A covers specified exchange acquisitions of shares or convertible securities and makes the early implementation route conditional on a notice given within the prescribed period. Regulation 5(4) starts its 30 days on the first acquisition of shares, including when it describes a series of transactions in convertible securities. Section 2(v) includes securities that entitle the holder to receive voting shares. For convertible instruments outside that definition, the text names no acquisition that starts the clock. The newer merger FAQ repeats that formulation. [Section 2(v)](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-act-20021652103427.pdf#page=8) · [Section 6A](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf#page=7) · [Regulation 5(4)](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=27) · [New merger FAQ](https://cci.gov.in/images/whatsnew/en/faq-book-english-compressed1747724324.pdf#page=77)

**Lean.** `the_share_based_clock_has_no_trigger_for_convertible_only_purchases` finds the first purchase in a two-purchase convertible-only series and finds no share purchase. It assumes the series otherwise falls under section 6A and the instruments are outside the statutory shares definition. It leaves conversion and the determination of the filing trigger open.

## Thresholds, filings and fees

### 9. The 2026 advocacy booklet's small-target guidance omits the deal-value qualification

The Commission's advocacy booklet lists the ₹450-crore assets and ₹1,250-crore turnover thresholds under its exemption heading. Section 5(e) overrides the assets-and-turnover routes in clauses (a) to (c). An acquisition can still qualify independently under clause (d) when its deal value exceeds ₹2,000 crore and the target has substantial business operations in India. The booklet discusses that route separately. Read alone, its exemption paragraph gives an incomplete test. [Advocacy booklet](https://www.cci.gov.in/images/publications_booklet/en/competition-advocacy-booklet-2026-english1779277830.pdf#page=59) · [Section 5(d) and (e)](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf#page=4) · [Minimum Value Rules](https://www.cci.gov.in/images/legalframeworkrule/en/competition-minimum-value-of-assets-or-turnover-rules-20241731054717.pdf#page=2) · [Substantial operations tests](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=26)

**Lean.** `the_small_target_amounts_can_coexist_with_a_notifiable_deal_value` gives a target with ₹300 crore in Indian assets and ₹100 crore in Indian turnover acquired for ₹2,100 crore. It assumes the target meets the substantial-operations test and that no other exemption applies.

### 10. The general FAQ gives the former Form I and Form II filing fees

The general FAQ's fee answer quotes ₹20 lakh for Form I and ₹65 lakh for Form II. Regulation 11 of the 2024 instrument sets ₹30 lakh and ₹90 lakh. The difference is ₹10 lakh and ₹25 lakh respectively before considering any fee credits for refiling. [General FAQ](https://www.cci.gov.in/faqs) · [Regulation 11](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=29)

**Lean.** `the_general_faq_understates_both_notice_fees` computes the two differences in lakh rupees. It uses the base fees and leaves case-specific adjustments open.

### 11. The Form I notes give the opposite 1,000-word limit

The Commission's forms page links Form I notes that instruct filers to submit a public summary of at least 1,000 words. The general FAQ repeats that direction. Regulation 13(2) sets a maximum of 1,000 words, and the currently mandated Form I points to regulation 13(2). The two limits coincide only at exactly 1,000 words. [Forms page](https://www.cci.gov.in/combination/combination/filing-of-combination-notice/form) · [Form I notes, item 8.6](https://www.cci.gov.in/images/content/en/notes-to-form-11652806167.pdf#page=14) · [Regulation 13(2)](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=29)

**Lean.** `the_filing_notes_and_the_rule_apply_opposite_summary_limits` tests lengths of 900 and 1,100 words under both inequalities. It holds the other summary requirements fixed.

### 12. The general FAQ gives three months to preserve the fee after withdrawal

The general FAQ directs readers to former regulation 16A and describes credit for the paid fee if a withdrawn notice is refiled within three months. Current regulation 16(2) gives 45 days from withdrawal. This differs from invalidation and a Commission direction to change the filing form, which have their own triggers. [General FAQ](https://www.cci.gov.in/faqs) · [Regulation 16](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=31)

**Lean.** `the_general_faq_gives_a_longer_refiling_credit_after_withdrawal` treats three calendar months as at least 84 days and checks that day 60 is within that window and beyond 45 days. It assumes permitted withdrawal and an otherwise qualifying new notice.

### 13. The introductory filing notes still state a 30-day filing deadline

The introductory notes available from the Commission's forms page still describe a general deadline of 30 days from the board decision or transaction document. Section 6(2) now requires ordinary notice after the relevant trigger and before consummation. CCI's regulation-of-combination page also describes the filing window as ending before consummation. Section 6A has a separate route for certain open offers and stock-exchange acquisitions. [Forms page](https://www.cci.gov.in/combination/combination/filing-of-combination-notice/form) · [Introductory notes](https://www.cci.gov.in/images/content/en/introductory-notes-to-forms1651927980.pdf#page=1) · [Amended section 6(2)](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf#page=5) · [CCI combination overview](https://www.cci.gov.in/regulation-of-combination)

**Lean.** `the_introductory_notes_give_a_deadline_before_the_statutory_filing_limit` puts a day-40 notice after the notes' deadline and before a hypothetical day-80 closing. The example concerns only the ordinary filing window. It leaves the standstill and other closing requirements open.

### 14. The filing procedure page points to interagency cooperation for confidentiality

CCI's filing-procedure page cites regulation 30(1) of the combination regulations and the 2009 General Regulations for a filing confidentiality request. The current combinations instrument places confidentiality in regulation 7 and directs filers under regulation 13(1) to use the 2024 General Regulations. Current regulation 30 is an unnumbered provision for cooperation with other agencies or statutory authorities. [Filing procedure](https://www.cci.gov.in/combination/combination/filing-of-combination-notice/procedure) · [Regulation 7](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=28) · [Regulation 13(1)](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=29) · [Regulation 30](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-combinations-regulations-20241731302064.pdf#page=34)

**Lean.** `the_filing_page_points_to_interagency_cooperation_for_confidentiality` compares the number printed by the website with the subjects at regulations 7 and 30. It leaves filing practice and the operation of the confidentiality protections open.

## Settlement, commitment and exemptions

### 15. The settlement rules still print references to the repealed general rules

Settlement regulations 10, 12(3), 13 and 14 refer to the 2009 General Regulations for monitoring, information use, confidentiality, and inspection or copying. Regulation 57(2)(c) of the 2024 General Regulations deems those references to point to the corresponding replacement provisions, including regulations 36, 38 and 51 for the formerly numbered 35, 37 and 50. The August 2026 Commitment amendment updates its equivalent references expressly. The published settlement instrument retains the former edition and numbers. [Settlement regulations 10 and 12–14](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-settlement-regulations-20241731065378.pdf#page=14) · [Inspection proviso](https://www.cci.gov.in/images/legalframeworkregulation/en/the-competition-commission-of-india-settlement-regulations-20241731065378.pdf#page=15) · [General Regulations savings](https://www.cci.gov.in/images/legalframeworkregulation/en/gazette-notification-published-on-17-sep-2024-regarding-the-competition-commission-of-india-gene1726597917.pdf#page=57) · [Commitment amendment, items 11–16](https://cci.gov.in/images/legalframeworkregulation/en/gazette-notification-published-on-19-august-2026-regarding-the-competition-commission-of-india-c1787113455.pdf#page=4)

**Lean.** `settlement_regulations_keep_the_edition_retired_from_commitments` checks the printed edition and the three renumbered subjects against the replacement addresses. It assumes the Gazette mapping and leaves the legal operation of the deeming provision to regulation 57.

### 16. The commitment cure procedure omits a filing-date rule for a timely returned application

The August 2026 amendment allows initial filing within 60 days, subject to the existing discretionary extension and the earlier cutoff when the party receives the investigation report. It also requires a defective application to be returned and refiled within ten working days of the return communication. The amendment expressly credits the original fee on refiling. It gives no equivalent express rule carrying the original filing date over when the cure window extends past the ordinary filing deadline. [Section 48B(2)](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf#page=17) · [Commitment regulation 3](https://cci.gov.in/public/images/legalframeworkregulation/en/the-competition-commission-of-india-commitment-regulations-20241731302607.pdf#page=8) · [August amendment, items 2–3](https://cci.gov.in/images/legalframeworkregulation/en/gazette-notification-published-on-19-august-2026-regarding-the-competition-commission-of-india-c1787113455.pdf#page=4)

**Lean.** `a_timely_commitment_application_can_be_refiled_after_the_ordinary_limit` checks a day-58 application, day-59 communication and day-62 refiling. It assumes the original filing was otherwise eligible, the investigation report has yet to arrive and no special extension is counted. It proves that the cure and filing periods can straddle each other. Acceptance of a cured filing depends on the construction of the procedure.

### 17. The amended commitment rule states resumption both before and after the exclusion calculation

Regulation 4(7) already resumed the inquiry if the Commitment proceeding exceeded the period measured from receipt of the complete application. The amendment changes that period to 180 working days and leaves the original resumption phrase in place. Its new proviso directs resumption after excluding the time spent by the applicant or another party providing information, clarifications or responses. The proviso supplies the adjusted calculation. Reading the main resumption sentence alone can lead to an earlier date. A further proviso allows a recorded extension. [Original regulation 4(7)](https://cci.gov.in/public/images/legalframeworkregulation/en/the-competition-commission-of-india-commitment-regulations-20241731302607.pdf#page=9) · [August amendment, items 5–8](https://cci.gov.in/images/legalframeworkregulation/en/gazette-notification-published-on-19-august-2026-regarding-the-competition-commission-of-india-c1787113455.pdf#page=4) · [Commission statement](https://cci.gov.in/images/whatsnew/en/general-statement-ammendement-to-commitment-regulations1787099886.pdf#page=2)

**Lean.** `the_commitment_resumption_dates_diverge_when_response_time_is_excluded` tests 185 working days with a 15-working-day exclusion and no further extension. It compares the original sentence read alone with the proviso's adjusted clock.

### 18. The general FAQ cites the expired regional rural bank instrument as in force

The FAQ lists S.O. 2561(E) of August 2017 under exemptions in force and gives its five-year duration. The Ministry issued a later five-year exemption, S.O. 3238(E), for regional rural banks notified under section 23A(1) of the Regional Rural Banks Act. It was signed on 14 July 2023 and published on 19 July 2023. Its five-year period runs from publication. CCI's 2026 booklet cites the later notification. [General FAQ](https://www.cci.gov.in/faqs) · [2017 Gazette](https://www.cci.gov.in/images/combinationlegalframeworknotification/en/notificiation-100820171651822085.pdf#page=2) · [2023 Gazette](https://www.cci.gov.in/images/legalframeworkregulation/en/gazette-notification1711531873.pdf) · [2026 advocacy booklet](https://www.cci.gov.in/images/publications_booklet/en/competition-advocacy-booklet-2026-english1779277830.pdf#page=59)

**Lean.** `the_general_faq_cites_the_expired_rural_bank_exemption` checks that the audit date follows the earlier instrument's five-year anniversary and is within the later period. It assumes five years from each publication date and leaves application to a particular bank and its notification open.

### 19. The general FAQ can select the wrong financial year for turnover

The general FAQ applies the same reference date to assets and turnover, using the financial year of the board decision or acquisition document. The amended section 5 Explanation (c) uses the financial year in which the notice is filed to select the preceding year for the turnover calculation. Explanation (e) uses the proposed combination for its primary book-value anchor, with a separate fallback. Both the 2026 advocacy booklet and the newer merger FAQ describe the filing-based turnover rule. [General FAQ](https://www.cci.gov.in/faqs) · [Section 5 Explanation](https://www.cci.gov.in/public/images/legalframeworkact/en/the-competition-amendment-act-20231681363446.pdf#page=4) · [2026 advocacy booklet](https://www.cci.gov.in/images/publications_booklet/en/competition-advocacy-booklet-2026-english1779277830.pdf#page=58) · [New merger FAQ](https://cci.gov.in/images/whatsnew/en/faq-book-english-compressed1747724324.pdf#page=15)

**Lean.** `the_filing_year_and_transaction_trigger_can_select_different_turnover_years` calculates the prior financial year for a March 2025 trigger and a July 2025 filing. The examples select 2023–24 and 2024–25 respectively. It assumes April-start financial years and available audited accounts for the comparison.

## Coverage and replay

The [source manifest](data/competition-procedure/sources.csv) records 24 PDFs and five Commission web pages. The [PDF coverage](data/competition-procedure/pdf-coverage.csv) comprises 152 selected pages, including four pages read from the newer merger FAQ's rendered images. The [numbered inventory](data/competition-procedure/numbered-units.csv) covers all 34 combination regulations and four gazetted forms, 57 general regulations, 16 commitment regulations, 16 settlement regulations, 16 clauses of the August commitment amendment, and 13 exemption schedule entries. The [wording checks](data/competition-procedure/checked-anchors.csv) record 68 presence checks and one absence check. The source review supplies the legal premises for the Lean file.

The [corpus screen](data/competition-procedure/corpus-coverage.csv) covered 96,813 Act sections, regulator records and Gazette texts across the pinned India Law trees, including the available Gazette years before 2023. It found [131 records with competition-law mentions](data/competition-procedure/corpus-mentions.csv). The separate Global Law-derived current-text scan reran against all 102,255 records in its input and reproduced the 7,030 flags from the expanded audit. Those flags are review candidates. The pinned Competition Act section 6 contains the original optional-notice language, which explains why source review uses the Gazette amendments and commencement instrument to establish the current procedure. [Pinned section 6](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/acts/competition-act-2002/sec-006.md) · [Expanded audit detector results](EXPANDED-AUDIT.md#coverage-and-detector-results) · [Global Law detector descriptions](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md)

Use the [expanded audit instructions](EXPANDED-AUDIT.md#reproduce) to extract the pinned corpus. Save the sources under the names in `sources.csv`. The digests identify the bytes used here. Commission web pages can change between captures. Open pages 15, 60, 68 and 77 of `new-merger-faq.pdf` for the image-based checks. On macOS, extract the selectable text and replay the five generated CSVs with these commands.

```sh
swiftc vulnerabilities/tools/extract_paginated_pdf_text.swift -o extract-competition-pdfs
./extract-competition-pdfs competition-sources/*.pdf
python3 vulnerabilities/tools/scan_competition_procedure.py \
  india-legislation competition-sources vulnerabilities/data/competition-procedure competition-results
```

Build `IndiaCompetitionProcedure.lean` with the Global Law Lean 4.35.0 setup in the [first audit](README.md#reproduce-the-flags). The individual entries describe the facts and assumptions each theorem takes from the source review.
