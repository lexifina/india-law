# Securities and IFSC authority audit

This review through 10 December 2026 documents 21 findings and checks. It checks all 346 previously unindexed citations in the cohort, from 336 Gazette records across three Acts. The ledger records 342 section-address matches, three year readings corrected from the Gazette images and one printed Act-number discrepancy. Focused source checks also cover the legislation and regulations that those notices invoke. [Citation ledger](data/securities-authority/authority-resolutions.csv) · [Act totals](data/securities-authority/authority-totals.csv) · [Lean proofs](lean/IndiaSecuritiesAuthorities.lean)

## Forward contracts and the 2015 transition

### SE01. Three historical Gazette images correct extracted years

The September 1957 and December 1962 images both print the Forward Contracts (Regulation) Act, 1952. Their text layers say 1932. The April 1961 image gives Act 74 of 1952 where its text layer reads 1992. [September 1957 page](https://archive.org/download/in.gazette.e.1957.826/E-2152-1957-465-A-97867.pdf#page=1) · [December 1962 page](https://archive.org/download/in.gazette.e.1962.42/E-1905-1962-0360-85721.pdf#page=1) · [April 1961 page](https://archive.org/download/in.gazette.e.1961.177/E-1937-1961-0078-86977.pdf#page=1)

**Lean** · `the_three_forward_contracts_images_correct_extracted_years` compares the transcribed year lists for the print and text layers.

### SE02. The August 1957 notice prints Act 74 of 1954

S.R.O. 2713 gives the 1952 short title but prints 74 of 1954 in its section 12(1) recital. The parent identifier is Act 74 of 1952. The discrepancy is visible on the original page. [Original notification](https://archive.org/download/in.gazette.e.1957.756/E-2152-1957-0407-97796.pdf#page=1) · [Parent Act](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/1952.74.pdf#page=3)

**Lean** · `the_august1957_notice_prints_the_wrong_act_number_year` checks the Act number and the difference between the two years.

### SE03. The historical bye-law notice records a governing-body request

One route in section 12(1) permits government amendment of an association’s bye-laws on a written request from the governing body. The August 1957 Gazette expressly records that request before invoking section 12(1). [Written-request route](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/1952.74.pdf#page=10) · [Request stated in recital](https://archive.org/download/in.gazette.e.1957.756/E-2152-1957-0407-97796.pdf#page=1)

**Lean** · `the_historical_bylaw_notice_records_the_request_condition` checks the archived notice’s section address and recorded request. The theorem does not determine whether all statutory conditions were met.

### SE04. The 1962 notice uses separate powers for new and existing contracts

S.O. 3797 invokes section 17 to prohibit specified new forward contracts except with government permission. The same paragraph invokes section 16(a) to set a closing rate for covered contracts already entered into and still outstanding. [Both clauses of the notice](https://archive.org/download/in.gazette.e.1962.42/E-1905-1962-0360-85721.pdf#page=1) · [Section 16](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/1952.74.pdf#page=13) · [Section 17](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/1952.74.pdf#page=14)

**Lean** · `the_historical_notice_uses_two_different_contract_powers` compares the section numbers assigned to the two clauses.

### SE05. The exchange transition precedes repeal of the Forward Contracts Act

S.O. 2362(E) commences the relevant Finance Act provisions other than section 132 on 28 September 2015. S.O. 2363(E) commences section 132 on 29 September. Section 131 introduces the recognition transition and section 132 inserts the repeal and savings in section 29A. [First appointment](https://egazette.gov.in/WriteReadData/2015/165640.pdf#page=1) · [Repeal appointment](https://egazette.gov.in/WriteReadData/2015/165640.pdf#page=2) · [Section 29A](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/1952.74.pdf#page=19)

**Lean** · `the_exchange_transition_precedes_forward_contracts_repeal` orders the two appointed dates. It leaves the treatment of any particular transaction or proceeding to the applicable savings.

### SE06. Legacy exchange instruments have an earlier-of-two-dates limit

Section 28A preserves recognition of qualifying associations as stock exchanges. Its continuation provisions separately use a one-year period from repeal for the stated instruments, subject to an earlier date notified by SEBI. The limits concern the specified instruments and the conditions in section 28A. [Recognition provision](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/1952.74.pdf#page=18) · [Continuation wording](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/1952.74.pdf#page=19)

**Lean** · `legacy_exchange_instruments_use_the_earlier_continuation_end` tests which endpoint controls in two illustrative date orders. The inputs model the two stated endpoints.

## SEBI and IFSCA authority

### SE07. Annual-report rules and Board regulations use separate grants

The 2021 annual-report rules invoke section 29(2)(e), which assigns their rulemaking subject to the Central Government. Section 30 provides the Board’s regulation-making power subject to the Act and rules made under it. [Annual-report rules](https://egazette.gov.in/WriteReadData/2021/225859.pdf#page=8) · [Government rulemaking](https://indiacode.gov.in/server/api/core/bitstreams/72bf4f21-4458-44a1-8096-75c54fe8e8ce/content#page=33) · [Board regulations](https://indiacode.gov.in/server/api/core/bitstreams/72bf4f21-4458-44a1-8096-75c54fe8e8ce/content#page=34)

**Lean** · `the_annual_report_and_regulation_grants_name_different_makers` checks the two maker assignments under the transcribed grants.

### SE08. The Special Court scheme has three statutory locators and an earlier deemed date

The March 2020 Special Court designation invokes SEBI Act section 26A, SCRA section 26A and Depositories Act section 22C. The 2014 amending Act gives the Special Court changes deemed effect from 18 July 2013. In *SEBI v Classic Credit*, the Supreme Court treated the forum change as procedural for the earlier offences and pending proceedings it considered. [Three-Act designation](https://egazette.gov.in/WriteReadData/2020/218810.pdf#page=2) · [Special Court insertion](https://www.sebi.gov.in/sebi_data/attachdocs/1409135096979.pdf#page=5) · [Judgment](https://api.sci.gov.in/supremecourt/2008/8175/8175_2008_Judgement_21-Aug-2017.pdf#page=100)

**Lean** · `special_court_designation_uses_three_locators_and_an_earlier_deemed_date` compares the designation addresses and the enacted date ordering. The judgment supplies the interpretation of the pending trials.

### SE09. Section 15T(1) still directs readers to its omitted subsection (2)

Section 15T(1) retains the opening reference to subsection (2). Section 18 of Act 27 of 2014 expressly omitted subsection (2). The same amending Act inserted the separate section 15JB(4) bar on section 15T appeals against settlement orders under section 15JB. [Retained lead-in](https://indiacode.gov.in/server/api/core/bitstreams/72bf4f21-4458-44a1-8096-75c54fe8e8ce/content#page=26) · [Omission](https://www.sebi.gov.in/sebi_data/attachdocs/1409135096979.pdf#page=5) · [Settlement appeal provision](https://indiacode.gov.in/server/api/core/bitstreams/72bf4f21-4458-44a1-8096-75c54fe8e8ce/content#page=22)

**Lean** · `the_old_appeal_lead_in_and_the_live_settlement_bar_are_distinct` checks the obsolete locator and the address of the separate bar. It leaves other routes of review open.

### SE10. The IFSC transfer is tied to permitted activity in the centre

SEBI Act section 28C and IFSCA Act section 13 route the specified regulator powers to IFSCA for permitted financial products, services and institutions in the centre. The First Schedule lists the relevant Acts, including the three securities Acts. The geographic and activity qualifications govern the transfer. [SEBI allocation](https://indiacode.gov.in/server/api/core/bitstreams/72bf4f21-4458-44a1-8096-75c54fe8e8ce/content#page=33) · [Transfer provision](https://dea.gov.in/files/acts_documents/IFSCA_Act2019.pdf#page=5) · [Scheduled Acts](https://dea.gov.in/files/acts_documents/IFSCA_Act2019.pdf#page=12)

**Lean** · `the_ifsc_allocation_requires_the_centre_and_a_permitted_activity` checks the model with both conditions present and with each condition absent.

### SE11. The general grants and the transfer provisions started in separate tranches

S.O. 2844(E) starts sections 12 and 28 in August 2020. S.O. 3374(E) appoints 1 October 2020 for sections 13 and 33, which supply the scheduled transfer and amendments to other enactments. The earlier grants and the later allocation have separate appointments. [August appointment](https://egazette.gov.in/WriteReadData/2020/221275.pdf#page=2) · [October appointment](https://egazette.gov.in/WriteReadData/2020/222097.pdf#page=2)

**Lean** · `the_general_ifsca_grants_precede_the_transfer_and_amendment_start` checks the ordering of the two effective dates.

### SE12. The IFSC unit approval retains two separate steps

The February 2024 section 31 notification sends proposals for covered units to the Administrator (IFSCA) and also to the Approval Committee. The Administrator’s letter of approval follows approval of the proposal by the committee. [Approval requirement](https://egazette.gov.in/WriteReadData/2024/252475.pdf#page=7) · [Letter of approval](https://egazette.gov.in/WriteReadData/2024/252475.pdf#page=7)

**Lean** · `the_ifsc_unit_letter_is_a_separate_step_after_committee_approval` checks cases with either modeled step missing and with both steps satisfied.

## Intermediary and market-abuse regulations

### SE13. The January IFSCA amendment gives the wrong year for the principal regulations

The January 2026 intermediary amendment’s Hindi and English recitals name the principal regulations as 2026. The April original names the 2025 principal regulations, and the later second amendment uses 2025. [Principal instrument](https://egazette.gov.in/WriteReadData/2025/262494.pdf#page=34) · [Hindi recital](https://egazette.gov.in/WriteReadData/2026/269313.pdf#page=1) · [English recital](https://egazette.gov.in/WriteReadData/2026/269313.pdf#page=3) · [Later amendment](https://egazette.gov.in/WriteReadData/2026/275998.pdf#page=2)

**Lean** · `the_january_cmi_recital_misdates_the_principal_instrument` compares the recital years with the original principal title.

### SE14. The January Hindi authority addresses agree with the English print

The rendered Hindi page cites 28ग and 23छ, corresponding to SEBI Act section 28C and Depositories Act section 23G on the English page. The apparent mismatch in the extracted text comes from letter recognition. [Hindi original](https://egazette.gov.in/WriteReadData/2026/269313.pdf#page=1) · [English original](https://egazette.gov.in/WriteReadData/2026/269313.pdf#page=3)

**Lean** · `the_verified_cmi_authority_addresses_agree_between_languages` compares the normalized addresses read from the two images.

### SE15. The shared principal officer provision is paired with a separate distribution lead

The January intermediary amendment permits one principal officer for the listed activities in a multi-activity entity. A separate proviso requires a separate official as the vertical head for distribution activity. [Both provisos](https://egazette.gov.in/WriteReadData/2026/269313.pdf#page=3)

**Lean** · `shared_principal_officer_permission_leaves_the_distribution_head_requirement` checks the modeled head requirement for distribution with and without a separate head. It assumes the entity falls within the cited provisos.

### SE16. The English market-abuse Gazette numbers two provisions as regulation 15

The English page labels both the relaxation provision and the disapplication and savings provision as 15. The Hindi page labels them 14 and 15, respectively. The duplicate label in English makes a bare reference to regulation 15 ambiguous on that page. [English final page](https://egazette.gov.in/WriteReadData/2026/276001.pdf#page=17) · [Hindi final page](https://egazette.gov.in/WriteReadData/2026/276001.pdf#page=10)

**Lean** · `the_english_market_abuse_print_repeats_15` compares the two transcribed label pairs. It leaves correction of the published text open.

### SE17. Two English market-abuse authority locators are malformed

The English enabling recital prints “clauses I and (g)” for section 11(2) and “clauses (a) to I” for section 12A. The corresponding Hindi line gives sections 11(2)(e) and (g), and 12A(a) through (e). The differences are visible in the Gazette. [English recital](https://egazette.gov.in/WriteReadData/2026/276001.pdf#page=10) · [Hindi recital](https://egazette.gov.in/WriteReadData/2026/276001.pdf#page=1)

**Lean** · `both_english_market_abuse_recital_locators_differ_from_hindi` checks the two pairs of transcribed references.

### SE18. The IFSCA savings clause addresses two named SEBI regulations

The disapplication clause identifies the 2015 insider-trading regulations and the 2003 fraudulent and unfair trade practices regulations for the IFSC. It carries earlier actions under those regulations into the corresponding IFSCA provisions. [Disapplication and savings](https://egazette.gov.in/WriteReadData/2026/276001.pdf#page=17)

**Lean** · `the_ifsc_savings_clause_names_two_regulations_and_preserves_earlier_actions` verifies the number of named instruments and the modeled savings condition. It assumes the action falls within the express savings language.

## SEBI settlement transition

### SE19. The settlement commencement matches the printed Gazette interval

The notification is signed on 6 October 2026. The Gazette masthead gives 7 October and the electronic identifier encodes 8 October. The SEBI edition records 7 November as the effective date. That date is 31 elapsed days after the masthead date, consistent with the rule’s day-succeeding-the-thirtieth-day wording under the stated count. [Masthead and electronic identifier](https://egazette.gov.in/WriteReadData/2026/276939.pdf#page=1) · [Signed date](https://egazette.gov.in/WriteReadData/2026/276939.pdf#page=70) · [Effective date and clause](https://www.sebi.gov.in/sebi_data/attachdocs/oct-2026/1793359253398.pdf#page=1)

**Lean** · `the_recorded_settlement_commencement_matches_the_masthead_interval` compares the elapsed intervals from the two recorded publication indicators. It uses the effective date published by SEBI.

### SE20. Regulation 44 assigns pending applications to three routes

Approved terms remain under the 2018 route. For a High Powered Advisory Committee recommendation still awaiting panel approval, the applicant has a choice to exercise within 30 days of receiving the notice. Cases with no recommendation undergo a fresh Internal Committee meeting. Regulation 45 separately repeals the 2018 regulations with savings. [Approved and recommended terms](https://www.sebi.gov.in/sebi_data/attachdocs/oct-2026/1793359253398.pdf#page=45) · [Unrecommended applications and savings](https://www.sebi.gov.in/sebi_data/attachdocs/oct-2026/1793359253398.pdf#page=46)

**Lean** · `regulation44_assigns_three_routes_to_the_three_pending_stages` checks the rule selected for each stage at commencement. It assumes the application was pending then.

### SE21. The settlement table image preserves the I in section 15I(3)

The Gazette table describing a matter pending before the Board prints section 15I(3), as does SEBI’s separate English text. Dropping the I in extraction instead gives section 15(3), which concerns the CAG’s audit powers. The correctly printed address concerns review of an adjudicating officer’s order. [Rendered Gazette table](https://egazette.gov.in/WriteReadData/2026/276939.pdf#page=85) · [Regulator text](https://www.sebi.gov.in/sebi_data/attachdocs/oct-2026/1793359253398.pdf#page=16)

**Lean** · `the_settlement_table_image_preserves_the_board_review_locator` compares the verified printed label with the review address and a reading that drops the I.

## Verification and reproduction

The evidence register contains 58 selected pages from 21 checksummed PDFs. It records 56 wording checks and 41 parent section or subsection entries. Date, number and Hindi wording discrepancies were checked against Gazette images. The cross-Act and Global Law replays reproduced 7,030 flags across 102,255 pinned records, 1,162 cross-Act candidates and 202 enabling-authority flags. All 29 detector tests passed. All 21 new Lean theorems have no axiom dependencies. Each rejected a tested premise or condition change. [Source register](data/securities-authority/sources.csv) · [Wording checks](data/securities-authority/checked-anchors.csv)

Ten authority passes have checked 7,424 of the 19,334 originally unindexed citations. The queue retains 11,910. These totals measure address review within the pinned material. Other enacted text outside the inventories and additional amendment chains remain beyond that coverage. [Expanded scope](EXPANDED-AUDIT.md)

Use the cross-Act output for India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. Save the manifest PDFs and their UTF-8 page text with `--- PDF N ---` markers. Use OCR for the settlement table image.

```sh
python3 vulnerabilities/tools/scan_securities_authority.py \
  /path/to/cross-act-output/authority.csv /path/to/documents \
  vulnerabilities/data/securities-authority /path/to/results

lean -DwarningAsError=true vulnerabilities/lean/IndiaSecuritiesAuthorities.lean
```
