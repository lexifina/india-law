# State Gazette authority audit

This pass records 18 findings and checks through 10 December 2026. It checks Haryana shop notices, Tamil Nadu urban local body orders, and Punjab electricity-duty exemptions against their parent laws and selected amendments. The Lean module tests the statutory addresses, dates and examples stated below. [Lean proofs](lean/IndiaStateGazetteAuthorities.lean) · [Source manifest](data/state-gazette-authority/sources.csv)

The original cross-Act pass left 19,334 recital citations outside its parent index. The follow-up checks 1,194 of those citations in 1,193 Gazette records. It covers 563 Haryana citations, 322 Tamil Nadu citations and 309 Punjab citations. There are 1,180 rows whose printed addresses are present in the reviewed Acts, one Haryana definition appearing alongside a grant of exemption, and 13 Punjab citations with an absent locator. The checks establish whether an address exists in the relevant parent text. The scope of a particular notice still depends on its conditions and the law at the relevant date. [Resolution ledger](data/state-gazette-authority/authority-resolutions.csv) · [Parent address register](data/state-gazette-authority/parent-address-checklist.csv) · [National detector scope](EXPANDED-AUDIT.md)

## Haryana shops and commercial establishments

### 1. The Act preserves the ordinance period with a deemed start

Ordinance 4 of 2025 took effect on publication on 12 November 2025. The replacement, Haryana Act 13 of 2026, bears a short title ending in 2025, received assent on 28 January 2026 and appeared in the 5 February Gazette. It is deemed to operate from 12 November 2025. Section 11 repeals the ordinance and saves acts and actions under it. [Ordinance](https://haryanaassembly.gov.in/wp-content/uploads/2025/12/Haryana-Ordinance-No.4-of-2025-2.pdf#page=3) · [Act and dates](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-02-05.Extra-Ordinary_Leg-14-2026/pdf/#page=2) · [Savings](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-02-05.Extra-Ordinary_Leg-14-2026/pdf/#page=4)

**Lean** · `haryana_act_aligns_its_stated_start_with_the_ordinance_publication` assumes the Gazette dates, recorded assent and deemed start. It verifies their order and the common start date.

### 2. The fewer-than-twenty branch expressly applies only the intimation section

New section 1(5) applies the general provisions to establishments with at least twenty workers and section 13A to establishments below twenty. Section 13A imposes an online intimation duty and provides an information number. It contains no express penalty. The fact that section 26 is a general penalty provision creates a question about its reach into the section 13A branch under a literal reading of section 1(5). [Application clause](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-02-05.Extra-Ordinary_Leg-14-2026/pdf/#page=2) · [Intimation duty](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-02-05.Extra-Ordinary_Leg-14-2026/pdf/#page=3) · [Residual penalty](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-02-05.Extra-Ordinary_Leg-14-2026/pdf/#page=4)

**Lean** · `haryana_threshold_places_small_employers_in_the_intimation_only_branch` holds other coverage requirements fixed. It verifies the two textual branches at nineteen and twenty workers.

### 3. The May notice cites section 28 while offering relief from section 13A

Notification 02/26/2026-2Lab exempts establishments that register under section 3 of the Occupational Safety, Health and Working Conditions Code after Haryana finalizes its rules. It expressly names both state registration under section 13 and intimation under section 13A. Its cited exemption provision, section 28, sits in the general branch of the 1958 Act. The application clause and the express coverage of the order therefore need to be read together. The source review located Haryana's May draft of the OSH rules and leaves the later finalization date open. [Exemption notice](https://ascent-hr.com/wp-content/uploads/2026/05/Haryana-Shop-Act-OSH-Code-Exemption-Notification.pdf#page=1) · [Section 28](https://prsindia.org/files/bills_acts/acts_states/haryana/1958/1958HR15.pdf#page=26) · [Application clause](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-02-05.Extra-Ordinary_Leg-14-2026/pdf/#page=2) · [Draft Haryana OSH rules](https://avantiscdnprodstorage.blob.core.windows.net/legalupdatedocs/55512/Draft-Haryana-Occupational-Safety-Health-and-Working-Conditions-Rules-2026-MAY042026.pdf#page=2)

**Lean** · `the_may_notice_names_a_small_shop_duty_and_cites_a_general_section` assumes the literal section 1(5) application split and the two named targets. It checks the tension for a nineteen-worker establishment. The model leaves the legal effect of the order open.

### 4. Registration and intimation use the same initial period and issue different records

Section 13 calls for an application within one month of starting business and a verified registration certificate. Section 13A uses the same initial period but provides a basic information number for online intimation. The two records have different statutory destinations. [Registration process](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-02-05.Extra-Ordinary_Leg-14-2026/pdf/#page=2) · [Intimation process](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-02-05.Extra-Ordinary_Leg-14-2026/pdf/#page=3)

**Lean** · `the_two_haryana_filings_share_a_deadline_and_have_different_outputs` assumes the worker threshold, statutory outcomes and one-month periods. It compares the two filings at the threshold.

### 5. Change and closure reporting have different deadlines

Section 13(4) gives seven days after a change in application particulars. Section 13(6) gives thirty days after closure. Section 13(5) separately provides for a fee-free amended certificate for the changes named there. [Section 13(4)–(6)](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-02-05.Extra-Ordinary_Leg-14-2026/pdf/#page=3)

**Lean** · `change_reporting_and_closure_reporting_use_different_deadlines` assumes the two trigger events and elapsed-day arithmetic. It checks that a report on day ten falls on different sides of the two limits.

### 6. The Act changes three working-time figures

The amendment moves the ordinary daily maximum from nine to ten hours, changes the quarterly overtime ceiling from fifty to 156 hours, and increases the time before a rest interval from five to six hours. The parent text identifies the overtime exception and the separate quarterly basis. [Original section 7](https://prsindia.org/files/bills_acts/acts_states/haryana/1958/1958HR15.pdf#page=14) · [Original section 8](https://prsindia.org/files/bills_acts/acts_states/haryana/1958/1958HR15.pdf#page=15) · [Amending instructions](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-02-05.Extra-Ordinary_Leg-14-2026/pdf/#page=2)

**Lean** · `the_haryana_amendment_raises_three_separate_work_time_figures` assumes the old and new figures in their respective units. It verifies each comparison independently.

### 7. The March notice sets a twelve-hour spread-over condition while section 8(2) prints ten

The 30 March exemption names sections 9 and 10. Condition 3 sets a twelve-hour limit including rest. Section 8(2) prints ten hours including rest, and the February Act changes subsection (1) of section 8 alone. The March notice also preserves compliance with other applicable labour legislation, and names a separate night-work application. The parent weekly off-day provision is in section 11. [Parent spread-over provision](https://prsindia.org/files/bills_acts/acts_states/haryana/1958/1958HR15.pdf#page=15) · [Weekly off-day provision](https://prsindia.org/files/bills_acts/acts_states/haryana/1958/1958HR15.pdf#page=17) · [Amending instruction](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-02-05.Extra-Ordinary_Leg-14-2026/pdf/#page=2) · [March exemption and conditions](https://www.sgcms.com/regulatory-updates/wp-content/uploads/2026/04/1774869255.pdf)

**Lean** · `the_march_notice_allows_a_longer_spread_over_and_does_not_name_section_eight` checks the printed exemption list and verifies that an eleven-hour spread-over would meet the notice's numerical condition while exceeding the Act's printed limit. The model assumes no independent applicable exemption.

### 8. False records and wilful omissions are addressed by a specific penalty

Section 20(6) specifies a penalty for the stated false-record and wilful-omission conduct. Section 26 operates where the Act provides no specific penalty for the contravention. Keeping these routes separate matters when a Gazette record is classified by its statutory violation. [Section 20(6)](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-02-05.Extra-Ordinary_Leg-14-2026/pdf/#page=3) · [Section 26](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-02-05.Extra-Ordinary_Leg-14-2026/pdf/#page=4)

**Lean** · `the_specific_false_record_penalty_precedes_the_residual_route_in_the_model` assumes the conduct is established and uses the presence of a specific penalty as a separate fact. It compares the routes in the model. Actual liability depends on proof of the statutory elements.

## Tamil Nadu urban local bodies

### 9. The power to make retrospective rules has its own deemed start

The Urban Local Bodies Rules took effect on 13 April 2023. Subsection (1) of section 36 of the 2024 Second Amendment substitutes express power to make rules prospectively or retrospectively in section 198(1). The amendment gives that subsection a deemed start of 13 April 2023 and separately provides for appointment of the rest. Rulemaking power and the commencement of a particular rule remain distinct. [2023 Rules](https://www.stationeryprinting.tn.gov.in/extraordinary/2023/124_Ex_III_1a_2023.pdf#page=13) · [Amending Act commencement](https://www.stationeryprinting.tn.gov.in/extraordinary/2024/223_Ex_IV_2_2024.pdf#page=7) · [Section 36](https://www.stationeryprinting.tn.gov.in/extraordinary/2024/223_Ex_IV_2_2024.pdf#page=15)

**Lean** · `the_tamil_nadu_act_aligns_its_stated_rulemaking_date_with_the_2023_rules` verifies the coincident dates and the order relative to assent.

### 10. Rule 290 has used three different validity expressions

The original rule specified three years from issue. The March 2025 amendment substituted validity up to 31 March of the third year. The September 2026 amendment specifies ten years from issue and successive ten-year renewals. An earlier record using an issue anniversary and one using a March cutoff can describe different periods. [Original rule](https://www.stationeryprinting.tn.gov.in/extraordinary/2023/124_Ex_III_1a_2023.pdf#page=265) · [March 2025 amendment](https://avantiscdnprodstorage.blob.core.windows.net/legalupdatedocs/40772/Govt-of-TN-issued-amendments-to-the-Tamil-Nadu-Urban-Local-Bodies-Rules-2023-MAR252025.pdf#page=1) · [September 2026 amendment](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/374_Ex_III_1a_2026.pdf#page=1)

**Lean** · `three_versions_of_rule_290_use_distinct_expiry_terms` distinguishes the three transcribed term expressions. The model leaves the treatment of individual pre-existing licences open.

### 11. The local licence exception requires both the same premises and the same trade

The September addition to rule 289(1) uses an existing state shops registration for the same premises and trade or business. A second proviso preserves the other provisions of the urban rules. This exception therefore depends on the scope of the state registration. [Substituted licence provisions](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/374_Ex_III_1a_2026.pdf#page=1)

**Lean** · `the_municipal_licence_exemption_requires_both_scope_matches` checks a matching registration and examples where either the premises or the trade differs.

### 12. The state registration route has its own threshold and deemed-grant rule

Act 21 of 2023 substitutes the registration provision in the 2018 amending Act. It requires registration for establishments with ten or more workers and deems registration granted when the Inspector fails to issue the certificate within twenty-four hours of receipt. The 2018 Act was brought into operation on 2 July 2024. The registration route is separate from the intimation provision for smaller shops and establishments. [State registration provision](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1947/1947TN36.pdf#page=43) · [Smaller establishment intimation provision](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1947/1947TN36.pdf#page=37) · [Commencement appointment](https://stationeryprinting.tn.gov.in/extraordinary/2024/216_Ex_II_2_2024.pdf#page=1)

**Lean** · `the_deemed_state_registration_rule_uses_a_worker_threshold_and_a_clock` assumes an otherwise valid application and a certificate that has not issued. It compares the worker and elapsed-hour cases.

### 13. The 2025 changes address businesses outside Schedules I–III

The original rule 289(1) refers to trades or businesses listed in the three schedules. The March 2025 proviso provides for licences for other trades or businesses and the separate fee proviso permits councils to fix the corresponding fee. This structure predates the September 2026 registration-based exception. [Original scope](https://www.stationeryprinting.tn.gov.in/extraordinary/2023/124_Ex_III_1a_2023.pdf#page=263) · [Added provisos](https://avantiscdnprodstorage.blob.core.windows.net/legalupdatedocs/40772/Govt-of-TN-issued-amendments-to-the-Tamil-Nadu-Urban-Local-Bodies-Rules-2023-MAR252025.pdf#page=1)

**Lean** · `the_2025_rule_extension_covers_a_qualifying_unlisted_trade` compares the scope of the original listed-trade wording with the added route for a qualifying unlisted trade.

### 14. The new licence term exceeds the collection choices printed in rule 300-A

The 2025 amendment lets the licensee choose fee collection for one, two or three years. The September 2026 notice extends the licence period to ten years and amends rules 289 and 290. It contains no corresponding change to rule 300-A. The printed rule history therefore has separate licence validity and collection intervals. [Rule 300-A addition](https://avantiscdnprodstorage.blob.core.windows.net/legalupdatedocs/40772/Govt-of-TN-issued-amendments-to-the-Tamil-Nadu-Urban-Local-Bodies-Rules-2023-MAR252025.pdf#page=1) · [2026 amendment scope](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/374_Ex_III_1a_2026.pdf#page=1)

**Lean** · `the_retained_fee_collection_choices_are_shorter_than_the_new_licence_term` verifies the mismatch in units of years under the printed terms. It supplies no separate rule for charging fees after the selected collection interval.

### 15. The Avadi notice invokes withdrawal of municipal control

Section 118(1) concerns vesting of streets and specified appurtenances. Section 118(2) authorizes notified withdrawals from municipal control for the listed classes. The September Avadi Gazette cites subsection (2). Its operative English text withdraws the land from municipal control and the Schedule describes a cart track. Any later land transfer must be traced separately. [Principal section 118](https://www.tnurbantree.tn.gov.in/wp-content/uploads/2023/07/Act-2023.pdf#page=90) · [Avadi notice](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/406_Ex_II_2_2026.pdf#page=1)

**Lean** · `the_avadi_notice_cites_the_control_withdrawal_subsection` assumes the subsection labels and cited address. It verifies which provision the notice invokes.

## Punjab electricity duty

### 16. Thirteen published exemption notices cite “section 23rd”

The thirteen Gazette PDFs all print that wording. The original English Punjab Electricity (Duty) Act and the authoritative Punjabi text published in February 2026 end at section 16. Section 12 expressly supplies the power to exempt by Gazette notification in the public interest, and the earlier comparison notice cites section 12. The defect is in the printed locator. The legal effect of each notice depends on the applicable authority and facts. [Original Act](https://www.indiacode.nic.in/bitstream/123456789/8198/1/punjab_elecricity_%28duty%29act%2C_2005.pdf) · [Authoritative Punjabi text](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-02-07.90457/pdf/#page=8) · [July example](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-07-31.92091/pdf/) · [October example](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-10-23.92739/pdf/) · [Earlier notice](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2025-08-08.86777/pdf/)

**Lean** · `all_thirteen_notices_print_a_locator_beyond_the_acts_sections` assumes the full list of signed Gazette readings and the terminal section of the Act. It verifies the repeated locator and the separate section 12 address.

### 17. The exemption windows start before the two dates printed on each notice

Each of the thirteen notices prints a period start before the date next to the official's signoff, a later date under the notification heading, and a still later Gazette publication date. The dated eligibility certificates are another source of dates. For example, notice ENRG/10/47/2026-ENERGY/1327 prints 14 August at signoff and 18 August in the heading, with an eligibility certificate dated 2 June. The audit records these fields separately. [July example](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-07-31.92091/pdf/) · [October example with distinct dates](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-10-23.92738/pdf/) · [All period and notice dates](data/state-gazette-authority/punjab-exemption-periods.csv)

**Lean** · `each_of_the_thirteen_notices_lists_a_period_beginning_before_its_date` compares the four transcribed dates for each notice. The effect on liability for an earlier period depends on legal authority and is outside the date comparison.

### 18. The notices use seven- and ten-year terms with an earlier exhaustion condition

Nine of the thirteen notices state ten years and four state seven. The nominal terminal dates match the stated year counts through the day before the relevant anniversary. Each also ends at an earlier exhaustion or utilization of the eligible incentive if that occurs first. The examples retain the express exclusions for the Social Security and Infrastructure Development funds. [Seven-year notice](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-10-23.92731/pdf/) · [Ten-year notice](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-10-23.92739/pdf/) · [Replayed calculations](data/state-gazette-authority/punjab-exemption-periods.csv)

**Lean** · `the_notices_use_two_nominal_terms_with_an_earlier_exhaustion_condition` checks the two observed counts and models an example where exhaustion precedes the nominal end.

## Verification and limits

The scanner reproduces 64 text anchors on 81 selected pages of 28 checksummed PDFs. It checks the thirteen Punjab PDFs and an earlier comparison notice. The original text and cross-Act screens were replayed, reproducing 7,030 text candidates over 102,255 records, 1,162 cross-Act candidates and 202 enabling-authority flags. All 29 Global Law detector tests passed. The new address checks cover the stated families. Other unresolved citation families and any later amendments remain outside this pass. [Checked anchors](data/state-gazette-authority/checked-anchors.csv) · [Image observations](data/state-gazette-authority/page-image-observations.csv) · [Coverage](data/state-gazette-authority/pdf-coverage.csv)

Supply the pinned cross-Act output and the PDFs named in the source manifest. Add UTF-8 sibling text files with physical-page markers of the form `--- PDF N ---` and compare the new CSVs with the committed results.

```sh
python vulnerabilities/tools/scan_state_gazette_authority.py \
  /path/to/cross-act-output/authority.csv \
  /path/to/documents vulnerabilities/data/state-gazette-authority /path/to/results

lean -DwarningAsError=true vulnerabilities/lean/IndiaStateGazetteAuthorities.lean
```
