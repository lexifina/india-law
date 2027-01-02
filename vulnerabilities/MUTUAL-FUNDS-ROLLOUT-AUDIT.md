# SEBI mutual fund regulations and the 2026 rollout

This pass records thirteen findings as of 9 December 2026. It compares the last published 1996 regulations, the 2026 Gazette text and amendments, the March Master Circular and later instructions, and a draft offer document filed with SEBI. The findings concern document identity, the scope and timing of requirements, cross-references, and ambiguities at thresholds. The [Lean module](lean/IndiaMutualFundsRollout.lean) checks the specific comparison described under each finding. [2026 regulations](https://egazette.gov.in/WriteReadData/2026/269372.pdf#page=122) · [March Master Circular](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf)

## Gazette identity and statutory transition

### 1. Both consolidated editions use the notification number for debt securities

The July and October consolidations show SEBI/LAD-NRO/GN/2026/296 on their first pages. The January Gazette assigns /294 to the Mutual Funds Regulations. Both consolidations give /294 in the closing history. The Gazette assigns /296 to the January amendment of the Issue and Listing of Non-Convertible Securities Regulations. Searching by the number on the cover can therefore retrieve a different legal instrument. The SEBI copy listed in April matches the January Gazette PDF. [Mutual Funds Gazette](https://egazette.gov.in/WriteReadData/2026/269372.pdf#page=122) · [July consolidation](https://www.sebi.gov.in/sebi_data/attachdocs/jul-2026/1783933012694.pdf#page=1) · [October consolidation](https://www.sebi.gov.in/sebi_data/attachdocs/oct-2026/1792659909505.pdf#page=1) · [Debt securities Gazette](https://egazette.gov.in/WriteReadData/2026/269490.pdf#page=3)

**Lean.** `the_consolidated_header_names_the_debt_securities_notice` compares the three suffixes under the shared notification prefix. It assumes the identifiers transcribed from those pages and establishes the mismatch.

### 2. The infrastructure debt fund saving cuts off before the old regime ends

Regulation 1 starts the 2026 framework on 1 April, and regulation 85(1) repeals the 1996 regulations on that date. Regulation 85(2)(d) continues the old rules until winding up for infrastructure debt fund schemes launched before notification in January. The 1996 text contains launch and ongoing scheme rules in Chapter VI-B. The 2026 text retains the definition and the saving, with no replacement chapter for that scheme type. A hypothetical lawful launch in February therefore falls outside the express scheme-level saving. The general savings for approvals, pending applications and accrued rights in regulation 85(2)(a)–(c) may still matter for a particular scheme. [Commencement](https://egazette.gov.in/WriteReadData/2026/269372.pdf#page=122) · [Saving](https://egazette.gov.in/WriteReadData/2026/269372.pdf#page=188) · [1996 Chapter VI-B](https://www.sebi.gov.in/sebi_data/attachdocs/jan-2026/1768571780322.pdf#page=63) · [Master Circular, paragraph 4.7](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=68)

**Lean.** `an_interim_launch_misses_the_express_infrastructure_debt_saving` compares a hypothetical 1 February launch with the January notification and April repeal. It uses the Gazette publication date for notification. The result also holds using the 14 January signature date. The proof leaves approval and other savings for that case open.

### 3. The winding-up procedure cites a voting step that applies to one route

Regulation 36(2) provides three routes to winding up, initiated by a trustee determination, a unitholder resolution, or a Board direction. Regulation 36(4) expressly requires the additional consent vote for the trustee-determination route. Regulation 38(1) introduces the procedure for schemes under all of regulation 36(2) with a reference to compliance with both regulations 36(3) and 36(4). The procedure then supplies distinct routes for unitholder authorisation and Board-directed winding up. Reading the reference to regulation 36(4) as subject to its own scope resolves the inconsistency. The opening text omits that qualification. [Regulations 36–38](https://egazette.gov.in/WriteReadData/2026/269372.pdf#page=154) · [Regulation 38 continuation](https://egazette.gov.in/WriteReadData/2026/269372.pdf#page=155)

**Lean.** `the_winding_up_intro_cites_a_condition_for_only_one_route` checks that the general introduction names the additional vote and that the scope of the cited sub-regulation includes only the trustee route. It treats the three routes as distinct and leaves votes and directions for any actual winding up open.

### 4. The sectoral overlap transition points to different deadlines

The 26 February categorisation circular gives existing sectoral and thematic schemes three years from its date to meet the portfolio overlap limit, with mandatory merger after that period if the limit is still exceeded. The Master Circular repeats the three-year language using the date of the circular in paragraph 3.8.1(g). Reading that phrase in the consolidated document gives 20 March 2029, compared with 26 February 2029 in the original. Paragraph 3.8.9 also gives existing schemes a general deadline of 26 August 2026 for the section. The specific transition can qualify the general deadline. The consolidated clauses leave users to determine the relationship between the specific and general dates and which issue date the copied language uses. [February circular](https://www.sebi.gov.in/sebi_data/attachdocs/feb-2026/1772079826878.pdf#page=4) · [Master Circular, special transition](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=32) · [General transition](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=40)

**Lean.** `the_two_overlap_instruments_and_general_deadline_give_different_dates` adds three calendar years to each stated issue date and compares the results with the express August deadline. It leaves the applicable deadline for an individual scheme open.

## Intraday borrowing

### 5. The amended regulation preceded the wider operating conditions

The March addendum postponed the narrow conditions in Master Circular paragraph 5.9.1 to 15 July. The July amendment replaced regulation 42(2) with a provision covering timing mismatches subject to SEBI conditions, effective on Gazette publication on 7 July. The 10 July circular implements wider conditions, including pay-ins relating to investments, and supersedes the March instructions from 1 September. A July date after the 15th is therefore after the amended regulation and the deferred March start, but before the wider conditions were effective. The published sources give distinct effective dates for the enabling regulation and the operating instructions. [March addendum](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774433435925.pdf#page=1) · [July amendment](https://www.sebi.gov.in/sebi_data/attachdocs/jul-2026/1783489470324.pdf#page=2) · [July operating conditions](https://www.sebi.gov.in/sebi_data/attachdocs/jul-2026/1783685402131.pdf#page=1) · [September commencement](https://www.sebi.gov.in/sebi_data/attachdocs/jul-2026/1783685402131.pdf#page=3)

**Lean.** `the_broader_conditions_start_after_the_amended_intraday_rule` compares the three dates using 20 July and checks that investment pay-ins appear only in the later purpose list. It assumes the effective dates and purpose categories shown in the reviewed instruments and leaves the treatment of other interim transactions open.

### 6. A filed draft presents two versions of the intraday exception together

Item 11 of the Canara Robeco Arbitrage Fund draft published on SEBI’s site says that regulation 42(2) exempts intraday borrowing from the 20% cap in regulation 42(1)(a). The next sentence presents the July replacement covering timing mismatches against sub-regulation (1) as a whole, subject to specified conditions. The first description matches the superseded January text. The disclosure gives both as current text without dating the earlier wording. The filing is an example of the version mismatch in a draft disclosure. [Filed draft, item 11](https://www.sebi.gov.in/sebi_data/attachdocs/oct-2026/1793076493894.pdf#page=49) · [Amendment substituting regulation 42(2)](https://www.sebi.gov.in/sebi_data/attachdocs/jul-2026/1783489470324.pdf#page=2)

**Lean.** `the_draft_offer_document_retains_the_superseded_intraday_description` checks that the filing contains both scopes and that the old scope differs from the amended one. It takes the descriptions from the draft and leaves any final prospectus or trade treatment open.

## Broken references and disclosure thresholds

### 7. The gold and silver ETF expense footnote omits the sub-regulation number

Master Circular paragraph 4.2.5 points to the regulation-based limits for recurring expenses. Footnote 63 cites regulation 66(b)(i). Regulation 66 has numbered sub-regulations. The open-ended index fund and ETF base expense ceiling appears in regulation 66(7)(b)(i). This leaves the footnote with an incomplete path to that fee table. [Circular, paragraph 4.2.5 and footnote 63](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=46) · [ETF limits](https://www.sebi.gov.in/sebi_data/attachdocs/jul-2026/1783933012694.pdf#page=56)

**Lean.** `the_etf_fee_footnote_lacks_the_subregulation_number` checks the first subdivision of the printed address against the numbered subdivisions of regulation 66 and compares it with the table address. The proof assumes the subdivision structure and leaves charge calculations open.

### 8. The overseas investment cap is in a different paragraph from the cited one

Master Circular paragraph 13.11.2 gives the separate ceilings for overseas securities and overseas ETFs. Its reservation provision cites paragraph 13.11.3.1, which is absent. The new-offer and ongoing-scheme paragraphs both cite 13.11.3 for the maximum limits, but 13.11.3 describes new offers. The next note names paragraphs 13.11.4 and 13.11.5 as soft limits even though 13.11.5 introduces management and due diligence. Those links obscure which amounts are ceilings and which are reporting limits. [Overseas investment limits and notes](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=211) · [Management, due diligence and reporting](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=212)

**Lean.** `the_overseas_cross_references_miss_the_caps_table` checks that the reservation reference has no numbered paragraph and that neither of the two maximum-limit citations reaches the cap table. It uses the published paragraph addresses and leaves discretionary allocations and reporting treatment open.

### 9. The liquid fund transfer footnote misses the maturity rule

Paragraph 13.2.1 of the March Master Circular applies its 91-day limit to purchases and inter-scheme transfers. Footnote 330 cites a nonexistent numbered paragraph 13.1.10 to explain the date from which the transfer requirement applied. Paragraph 13.1 is a prudential limits table and row 10 concerns debt with structured obligations or credit enhancement. The 2013 Master Circular placed the equivalent transfer note on its 91-day rule and cited the corresponding paragraph. The 2026 operative sentence still supplies a clear rule despite the broken historical note. [Current rule and footnote](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=204) · [Row 10](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=203) · [2013 Master Circular](https://www.sebi.gov.in/sebi_data/attachdocs/1378979660117.pdf#page=119)

**Lean.** `the_liquid_transfer_footnote_misses_the_maturity_paragraph` compares the footnote’s address with the paragraph that states the maturity rule. It assumes the transcribed addresses and makes no inference about an actual transfer.

### 10. The commodity risk table gives two readings at exactly 15%

Paragraph 6.16.2 assigns risk score 4 to the 10–15% annualised volatility band and score 5 to the 15–20% band. Annexure 10 repeats these bands for gold and silver. The table expressly uses strict inequalities at its outer boundaries and gives no tie rule for 15%. With both middle ranges read as inclusive at their endpoints, the same reported volatility falls in both rows. The choice can affect an input to the scheme’s published risk assessment. [Risk table](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=97) · [Annexure risk table](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=435)

**Lean.** `fifteen_percent_commodity_volatility_can_match_both_score_rows` checks matching at 1,500 basis points and the separation immediately below and above it. It assumes inclusive dash ranges and leaves SEBI’s endpoint convention and the overall scheme score open.

### 11. The monthly report example uses a calendar deadline where the rule uses working days

Paragraph 6.20.1(a) calls for the monthly cumulative report by the third working day of the month. The August allotment example in paragraph 6.20.2(a) gives 3 September without qualifying it as a working-day count. The May revision updates the report formats and expressly preserves the other paragraph 6.20 conditions. In September 2028, the first is a Friday. With Saturday and Sunday excluded and no additional holidays, the third working day is Tuesday 5 September. The example appears to move the deadline forward two days on that calendar. [Monthly report deadline and example](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=105) · [May form revision](https://www.sebi.gov.in/sebi_data/attachdocs/may-2026/1779193408747.pdf#page=1)

**Lean.** `the_monthly_report_example_can_precede_the_third_working_day` checks the third element of the working-day sequence against the example’s date. It assumes the calendar and working days listed in the report.

### 12. The short-history advertisement rule omits exactly six months

Paragraph 14.2.2 bars past-performance figures below six months of existence. It requires the specified simple annualised calculation when the scheme is older than six months and younger than one year. Exactly six months fits neither limb. Paragraph 14.2.1 gives the general performance-display rules and paragraph 14.2.3 gives separate provisions for specified short-horizon funds. The boundary remains unspecified in the ordinary short-history rule for other schemes. [General performance disclosures](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=232) · [Short-history rule](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=233)

**Lean.** `the_short_performance_rule_omits_exactly_six_months` checks the two strict comparisons at six months and their neighbouring cases. It assumes the literal age thresholds and leaves the general provisions and special scheme categories open.

### 13. The advertisement checklist still points to the schedule due to be deleted

The October amendment moves the advertisement code invoked in regulations 28 and 81(l) to Chapter IIID of the Intermediaries Regulations and deletes the Fifth Schedule. Both October Gazette amendments use the 180th day from publication. The October consolidation records 8 April 2027 as the effective date and reproduces the old schedule in a footnote. Chapter 14 of the March Master Circular and item 31 of its quarterly compliance test still depend expressly on the Fifth Schedule. The checklist will name the deleted address after the transfer if the printed circular and checklist continue without an update. [Mutual Funds amendment](https://egazette.gov.in/WriteReadData/2026/277042.pdf#page=2) · [Intermediaries amendment](https://egazette.gov.in/WriteReadData/2026/277050.pdf#page=9) · [Omission and effective date](https://www.sebi.gov.in/sebi_data/attachdocs/oct-2026/1792659909505.pdf#page=76) · [Circular chapter 14](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=232) · [Checklist item 31](https://www.sebi.gov.in/sebi_data/attachdocs/mar-2026/1774024028162.pdf#page=514)

**Lean.** `the_advertisement_checklist_names_the_omitted_schedule_after_transfer` compares the reference used by regulation 28 on either side of the effective date with the checklist address. It assumes the amendment date recorded by SEBI and the continued use of the March checklist after that date.

## Coverage and replication

The [source manifest](data/mutual-funds-rollout/sources.csv) records 19 public PDFs and their hashes. The [page inventory](data/mutual-funds-rollout/pdf-coverage.csv) records the selected pages and extracted text coverage. The [numbered index](data/mutual-funds-rollout/numbered-index.csv) locates all 85 regulations in each of the three 2026 texts and 1,124 numbered paragraphs in the main circular. The [reference check](data/mutual-funds-rollout/paragraph-references.csv) screens 177 references to numbered paragraphs and identifies two targets absent from the heading index. It generates candidates, and page inspection establishes the context and scope. The [Gazette identifier check](data/mutual-funds-rollout/notification-identities.csv) records published identifiers in the selected pages.

The [corpus screen](data/mutual-funds-rollout/corpus-coverage.csv) searched 69,900 pinned central and State legislation, regulator, and Gazette texts for references to this subject and recorded [19 matching documents](data/mutual-funds-rollout/corpus-mentions.csv). It measures reference discovery in the snapshot. The PDF checks use publication history, effective dates, internal references, scope and thresholds. The December informal guidance concerns a particular director appointment and independent-director criteria. The November net settlement and accredited-investor circulars concern distinct requirements. [December guidance](https://www.sebi.gov.in/enforcement/informal-guidance/dec-2026/request-for-informal-guidance-by-way-of-an-interpretive-letter-under-the-securities-and-exchange-board-of-india-informal-guidance-scheme-2025-regarding-provisions-of-securities-and-exchange-board-o-_82862.html) · [Net settlement](https://www.sebi.gov.in/sebi_data/attachdocs/nov-2026/1793874209372.pdf) · [Accredited investors](https://www.sebi.gov.in/sebi_data/attachdocs/nov-2026/1793874966416.pdf)

Download the listed PDFs under the names in the manifest. Use [extract_paginated_pdf_text.swift](tools/extract_paginated_pdf_text.swift) to produce page-marked text files in the same directory. From the repository root, run the scanner with the pinned India corpus, the PDF directory, the manifest, and an output directory.

```sh
python3 vulnerabilities/tools/scan_mutual_funds_rollout.py \
  /path/to/india-corpus /path/to/mutual-fund-pdfs \
  vulnerabilities/data/mutual-funds-rollout/sources.csv /path/to/results
```
