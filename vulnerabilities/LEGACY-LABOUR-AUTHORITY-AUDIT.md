# Legacy labour Act authority audit

This pass records 20 findings and checks through 10 December 2026. It reviews 745 previously unindexed citations across 15 former labour Acts, 63 section addresses and 80 section and subsection groups. The replay checks original Gazette pages for all 64 citations with catalogue dates on or after 21 November 2025. The cited Gazette date and the date of the underlying order can differ. [Address ledger](data/legacy-labour-authority/authority-resolutions.csv) · [Statutory addresses](data/legacy-labour-authority/parent-addresses.csv) · [Post-transition Gazette register](data/legacy-labour-authority/post-gazette-register.csv) · [Lean proofs](lean/IndiaLegacyLabourAuthorities.lean)

The review compares the repeals, savings and source dates before assessing the citations. The Occupational Safety, Health and Working Conditions Code commenced on 21 November 2025 and its section 143 governs repeal and savings for the Acts it lists. S.O. 5322(E) brought the remaining relevant wage provisions into force that day. The Industrial Relations Code's February 2026 repeal notice and amending Act address the November commencement notice's omission. The existing expanded audit documents that correction. [OSH commencement](https://egazette.gov.in/WriteReadData/2025/267884.pdf#page=1) · [Wages commencement](https://egazette.gov.in/WriteReadData/2025/267885.pdf#page=2) · [Prior industrial relations audit](EXPANDED-AUDIT.md)

## Factory orders and night work

### LL01. Forty-three Haryana orders keep the Factories Act citation after repeal

All 43 original notices cite section 66(1)(b) of the Factories Act and the State's 17 June 2022 Labour Department notification. Their headings run from 27 November 2025 to 6 October 2026. Each states a one-year exemption from issuance. The first heading postdates the OSH Code's appointed start and section 143 lists the Factories Act among the repealed laws. The original notices establish the repeated citation. The practical effect of each order depends on corresponding powers and savings. [November original](https://archive.org/download/in.gazette.haryana.2025-11-27.Extra-Ordinary_No-11-81-20254Lab/Extra-Ordinary_No-11-81-2025%E2%80%934Lab.pdf#page=1) · [Original notice register](data/legacy-labour-authority/post-gazette-register.csv) · [Section 143](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content#page=74)

**Lean** · `the_forty_three_factory_notices_keep_the_old_citation_after_transition` uses the grouped heading dates and verified citation fact. It checks the sum and that every group falls after the transition. It leaves the legal effect of the citations open.

### LL02. The October night-work orders have separate dates for heading and publication

The six October orders have headings dated 6 October 2026. Their Gazette mastheads are dated 13 October, while the catalogue dates use 6 October. The operative wording measures the one-year term from issuance. The ledger records each of these date fields for the 43 notices, including 22 notices where the heading and masthead differ. [October original](https://archive.org/download/in.gazette.haryana.2026-10-06.Ordinary_No-11-29-2026-53--4-Lab-4079/Ordinary_No-11-29-2026-53-%E2%80%93-4-Lab-4079.pdf#page=1) · [Date ledger](data/legacy-labour-authority/night-exemption-dates.csv)

**Lean** · `issuance_and_gazette_publication_are_distinct_dates_for_the_october_orders` checks the October heading date, masthead date and issuance wording. It assumes the printed fields and does not choose the legal start in a disputed case.

### LL03. The factory orders also cite the earlier version of Haryana's night-work policy

The June 2022 policy date appears in all 43 orders. Notification 11/6/2022-4Lab dated 4 July 2025 expressly supersedes earlier notifications on the same subject. Section 143(3) of the OSH Code continues earlier actions insofar as they are compatible with corresponding provisions. Section 43 separately requires consent and prescribed safeguards for employment before 6 a.m. or beyond 7 p.m. The repeated reference to the earlier date needs to be reconciled with both the State's supersession and the Code. [July policy](https://ascent-hr.com/wp-content/uploads/2025/07/exemption-notification-of-the-employment-of-women-in-factories-in-night-shifts-in-haryana.pdf#page=1) · [Section 43](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content#page=41) · [Continuation condition](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content#page=75)

**Lean** · `continuing_the_instrument_does_not_supply_the_separate_night_work_conditions` checks the order of the two policy dates, the express supersession and the separate conditions of compatibility, consent and safeguards. The model uses the transcribed policy and Code terms.

### LL04. Chhattisgarh's dangerous-operations amendment uses the former rulemaking sections

The 9 February 2026 order, gazetted on 9 March, amends the Chhattisgarh Factories Rules under sections 87 and 115 of the Factories Act. It sets conditions and exclusions in schedules regulating dangerous work. The current Code's section 44 separately provides for prior safeguards where employing women in a hazardous operation is considered dangerous. The published amendment cites the earlier framework after its repeal. [March Gazette, English amendment](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2026-03-09.123/pdf/#page=4) · [OSH Code section 44](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content#page=41)

**Lean** · `the_hazard_amendment_uses_the_former_rulemaking_address_after_repeal` verifies the order date and the differing addresses. It assumes the two printed statutes and leaves the scope of the current rulemaking route open.

### LL05. Haryana's election order names a poll before the exemption week

The April order cites former section 65(2) and exempts qualifying workers from section 52(1)(a) for 12–19 April 2026. It separately prohibits work by those voters on election day, 9 April. The operative condition and the stated exemption interval use different dates. [Haryana Gazette](https://archive.org/download/in.gazette.haryana.2026-04-08.Extra-Ordinary_FW-Election-2026-712/Extra-Ordinary_FW-Election%2C-2026-712.pdf#page=1)

**Lean** · `the_haryana_election_order_names_a_poll_before_its_exemption_week` checks that the poll lies outside the printed exemption interval and the interval includes its stated opening day. It assumes the dates in the original.

## Industrial disputes

### LL06. Three December extensions invoke the former public-utility power

S.O. 5792(E), 5795(E) and 5794(E) cite the Industrial Disputes Act to extend public-utility status for six months from 17, 28 and 15 December 2025. Each identifies an earlier 2025 declaration. The December headings and new effective dates follow 21 November, the date the February repeal text treats as the trigger. The earlier declarations and the further periods are separate instruments. [Lead and zinc extension](https://egazette.gov.in/WriteReadData/2025/268514.pdf#page=2) · [Second extension](https://egazette.gov.in/WriteReadData/2025/268517.pdf#page=2) · [Banking extension](https://egazette.gov.in/WriteReadData/2025/268518.pdf#page=2) · [Later repeal specification](https://egazette.gov.in/WriteReadData/2026/269764.pdf#page=2)

**Lean** · `all_three_public_utility_renewals_start_after_the_deemed_repeal` assumes the three printed effective dates and the common duration. It checks that each new period begins after the date named in the repeal specification. The proof leaves statutory savings open.

### LL07. The new strike-notice clause uses a different scope

Former section 22(1) attaches the special strike-notice restriction to workers in a public utility service. Industrial Relations Code section 62(1) applies its strike-notice wording to a person employed in an industrial establishment. The public-utility label alone no longer describes the scope of the new Code's clause. [Former section 22](https://indiacode.gov.in/server/api/core/bitstreams/9ca93b85-94c5-48cb-88c8-549ae58956cd/content#page=35) · [Code section 62](https://egazette.gov.in/WriteReadData/2020/222118.pdf#page=30)

**Lean** · `the_new_strike_notice_clause_is_not_limited_to_public_utility_services` checks the scope for a modeled industrial establishment outside the former public-utility category. Other conditions for a particular industrial dispute are outside the model.

### LL08. Two Punjab tribunal approvals were dated earlier than their publication suggests

The December 2025 and March 2026 Gazettes reproduce headings dated 11 November 2025 and 3 November 2023 respectively. A third approval is headed 11 May 2026 and gazetted in June. All cite former section 8. The December removal-of-difficulties order directs the continued adjudication of existing and new cases during the transition. The February amending Act expressly continues the existing Tribunals and statutory authorities until their counterparts function. These provisions inform the treatment of cases and bodies without establishing the basis of each post-transition appointment. [December Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2025-12-05.89344/pdf/#page=1) · [March Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-03-13.90671/pdf/#page=1) · [June Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-06-26.91676/pdf/#page=1) · [Continuity order](https://egazette.gov.in/WriteReadData/2025/268334.pdf#page=3) · [Amending Act](https://www.labour.gov.in/static/uploads/2026/02/91ef39e2096112f8b798e6c45c732e2f.pdf#page=2)

**Lean** · `the_punjab_tribunal_dates_separate_legacy_orders_from_a_new_approval` compares the three original heading and Gazette dates. It checks that two headings predate the transition and every Gazette date follows it. It assumes the dates as printed rather than using publication as a proxy for the earlier proceedings.

### LL09. Kerala's November referral expressly invokes savings for an earlier dispute

Four reviewed Kerala Gazette records use former section 10(1)(c) together with section 104(3) of the Industrial Relations Code. The order dated 5 November 2026 in the 17 November Gazette names an alleged denial of work effective 1 August 2025. Section 104(3) preserves the operation of section 6 of the General Clauses Act. The order thus gives a date and savings citation relevant to the choice of regime. [Kerala Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-11-17.ordinary-52427/pdf/#page=2) · [Section 104](https://egazette.gov.in/WriteReadData/2020/222118.pdf#page=51)

**Lean** · `the_november_kerala_reference_names_savings_for_a_dispute_with_an_earlier_date` verifies the transcribed alleged start, referral date and express savings reference. It assumes the earlier date printed in the order and makes no finding about the merits or pending status.

### LL10. The journalist recovery reference followed a representation made in 2024

Kerala's 5 June 2026 order refers a dispute under section 17(2) of the Working Journalists Act and former section 10(1)(c) of the Industrial Disputes Act. It records a representation dated 8 August 2024, before the changes to both enactments. The earlier representation is relevant to savings. It supplies no date of commencement of any judicial proceedings. [June Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-06-16.ordinary-49301/pdf/#page=2) · [Journalists Act section 17](https://indiacode.gov.in/server/api/core/bitstreams/3ed267b6-ad4e-47f8-ac3b-e73ce42762bd/content#page=20)

**Lean** · `the_journalist_recovery_reference_follows_a_pre_transition_representation` checks that the printed representation and referral were on opposite sides of the transition and records the cited recovery subsection.

## Contract labour and welfare boards

### LL11. The Kerala cleaning order and the Code's core-activity test depend on different facts

Two fresh Kerala notices invoke the former Contract Labour Act's section 10(1) and rely on the permanence of particular work. One prohibits contract labour for cleaning at a dental college. The other covers named operations at a distillery. The current OSH Code's section 57 uses a core-activity test with stated exceptions. Its definition treats sanitation including cleaning as outside core activity when the establishment was not set up for that activity. The cleaning order raises a specific question about the applicable power and any continuation of the older procedure. [Cleaning order](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2025-12-31.extraordinary-45468/pdf/#page=2) · [Distillery order](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-01-16.extraordinary-45819/pdf/#page=2) · [Definition](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content#page=10) · [Section 57](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content#page=44)

**Lean** · `the_core_activity_test_does_not_follow_from_permanent_ancillary_cleaning` assumes an establishment not set up to provide cleaning. It checks the statutory exclusion in that example and the different section references. It leaves the status of each real establishment and order open.

### LL12. A single Punjab Board order identity appears in two dated Gazettes

The Punjab Construction Workers' Welfare Board order with file ending /94 and heading 17 March 2026 appears in the 30 March and 17 August Gazettes. Both print a clause giving effect from publication. The August PDF image contains the worker representative table even though the extracted page text omits its names. The second printing does not say which publication should govern the shared clause. [March Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-03-30.90795/pdf/#page=1) · [August Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-08-17.92257/pdf/#page=1)

**Lean** · `the_punjab_board_order_reappears_with_two_publication_dates` compares the transcribed order identity and publication dates. It establishes that the two publications refer to the same file and heading date and leaves the operative date to the applicable law.

### LL13. The replacement welfare board provision is in the Social Security Code

The Punjab order invokes section 18 of the former Construction Workers Act. The OSH Code lists that Act in its repeals. Section 7 of the Social Security Code supplies the corresponding Board constitution address and describes its composition. The continuation of prior actions and the constitution of a new Board have distinct statutory questions. [Old section 18](https://indiacode.gov.in/server/api/core/bitstreams/40ae0bb9-4329-4aaa-9616-9e4f85cec5bb/content#page=9) · [New section 7](https://www.labour.gov.in/static/uploads/2025/07/b0620548445580767b5c0d18c95c26f7.pdf#page=18) · [Punjab order](https://egazette.servantsofknowledge.in/details/in.gazette.punjabdsa.2026-03-30.90795/pdf/#page=1)

**Lean** · `the_constitution_of_a_construction_welfare_board_has_a_new_code_address` checks the distinct transcribed addresses. It does not decide the current composition or legal status of the Punjab Board.

## Wage claims and rulemaking

### LL14. The Haryana claims appointment cites the old procedure with a different ordinary filing period

The 4 December 2025 notice appoints officials under former Minimum Wages Act section 20(1). Former section 20 normally allowed six months for a claim. The new wage claims procedure in section 45 generally gives three years and has its own appointment and scope wording. Both regimes provide for late applications on sufficient cause. The note concerns the printed authority and potential filing-clock difference on transition. [Haryana appointment](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2025-12-04.Extra-Ordinary_No-6-65-2018-1Lab-1153611/pdf/) · [Former section 20](https://www.labour.gov.in/static/uploads/2025/06/e04badc6b412ac4c430cd5223e07ac58.pdf#page=11) · [New section 45](https://www.labour.gov.in/static/uploads/2025/06/c328da14bbb15fc4ad571dc33e7a4ab3.pdf#page=20)

**Lean** · `the_wage_claim_codes_have_different_normal_filing_windows` models the two periods in months and a filing after twelve months, assuming no late-admission decision. It leaves the governing statute and elapsed calendar period in a particular case open.

### LL15. Kerala publishes the same wage order with two Gazette numbers and dates

The photography and videography revision dated 24 January 2026 appears as S.R.O. 102/2026 on 28 January and S.R.O. 108/2026 on 29 January. Both cite the same March 2025 draft and specify effect from Gazette publication. The English schedule agrees across the two texts. The earlier draft also predates the wage-code transition and may bear on the savings analysis. [28 January Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-01-28.extraordinary-46132/pdf/#page=2) · [29 January Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-01-29.extraordinary-46155/pdf/#page=2)

**Lean** · `the_kerala_wage_revision_repeats_a_publication_trigger_on_two_dates` checks the order identity, the distinct publication dates and the timing of the earlier draft. Schedule comparison and legal choice of operative date remain separate from those checks.

### LL16. Odisha's two wage drafts use different forms of address within the same page

The August 2018 Gazette drafts describe “sub-section (1b) of Section 5” in their recitals. Their publication sentences then refer explicitly to clause (b) of subsection (1). The Act locates the publication procedure in the latter clause. Both readings come from the original PDFs. [Gazette 1362](https://egazette.servantsofknowledge.in/details/in.gazette.odisha.2018-08-03.1362/pdf/#page=1) · [Gazette 1363](https://egazette.servantsofknowledge.in/details/in.gazette.odisha.2018-08-03.1363/pdf/#page=1) · [Former section 5](https://www.labour.gov.in/static/uploads/2025/06/e04badc6b412ac4c430cd5223e07ac58.pdf#page=6)

**Lean** · `the_odisha_wage_draft_recital_and_publication_sentence_use_different_locator_forms` checks that the subsection list lacks the compressed label and records the separate clause address printed in the explanatory sentence.

### LL17. The 1958 mines inquiry contains a false extraction flag

The extracted Gazette recital gives “35 of 1932” for the Mines Act. The original Gazette image of S.O. 187 prints “35 of 1952.” The source defect is in the text extraction. [1958 original image](https://archive.org/download/in.gazette.e.1958.540/E-2102-1958-0019-95273.pdf#page=1) · [Act identity in the OSH repeal list](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content#page=74)

**Lean** · `the_mines_inquiry_page_corrects_the_extracted_year` assumes the visually read original and extracted years. It checks agreement between the printed and statutory years and disagreement with the extraction.

### LL18. Tamil Nadu published proposed wage-rule omissions after the transition

The 3 December 2025 Gazette invokes former Minimum Wages Act section 30 and proposes omission of rule 28-B and Form XII. It invites comments and states that the draft will be considered after three months from publication. This Gazette supplies evidence of a proposal under a legacy citation. [Tamil Nadu Gazette](https://www.stationeryprinting.tn.gov.in/gazette/2025/48_III_1a_2025.pdf#page=2)

**Lean** · `the_tamil_nadu_wage_omissions_are_proposed_after_the_transition` checks the date, draft status and comment period from the original.

### LL19. Three Code on Wages clauses still name Trade Unions Act registration

Sections 18(2)(k), 45(4)(b) and 52(1) of the Code on Wages refer respectively to union fee deductions, a union filing a member's wage claim, and a union making a complaint. Each names registration under the Trade Unions Act, 1926. The Industrial Relations Code repealed that Act and section 9 provides the new registration route. Statutory savings and the construction of references to re-enacted provisions matter for existing and newly registered unions. [Wages Code](https://www.labour.gov.in/static/uploads/2025/06/c328da14bbb15fc4ad571dc33e7a4ab3.pdf) · [Registration under section 9](https://egazette.gov.in/WriteReadData/2020/222118.pdf#page=11) · [Repeal specification](https://egazette.gov.in/WriteReadData/2026/269764.pdf#page=2)

**Lean** · `three_wage_code_clauses_retain_the_old_union_registration_act` compares the three transcribed registration references and the successor section. It leaves eligibility of a particular union and any applicable savings to legal interpretation.

### LL20. The Code on Wages employer definition points to the former factory occupier provision

The employer definition in section 2(l)(i) of the Code on Wages identifies the occupier through section 2(n) of the Factories Act. The OSH Code defines an occupier in section 2(1)(zs) and repeals the Factories Act. The Wage Code's printed definition still requires the reader to account for the changed address. [Wage Code employer definition](https://www.labour.gov.in/static/uploads/2025/06/c328da14bbb15fc4ad571dc33e7a4ab3.pdf#page=3) · [OSH occupier definition](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content#page=16)

**Lean** · `the_wage_employer_definition_still_uses_the_former_occupier_locator` checks the Act years and locator labels from the two Codes. It does not classify any actual employer.

## Verification and coverage

The replay reproduced 162 wording checks across 191 selected pages of 91 checksummed PDFs, including all 64 original post-transition Gazette records identified in this cohort. It also reproduced the 43 pairs of Haryana order and masthead dates. The images settle the Mines Act number and the presence of the Punjab representative table. Lean 4.35.0 compiled the full suite with warnings as errors. Each of the 20 new theorems has no axiom dependencies and rejected a tested change. The national replay reproduced 7,030 flags across 102,255 records, 1,162 cross-Act candidates and 202 enabling-authority flags. All 29 Global Law detector tests passed. [Wording checks](data/legacy-labour-authority/checked-anchors.csv) · [Source manifest](data/legacy-labour-authority/sources.csv) · [Coverage](data/legacy-labour-authority/pdf-coverage.csv)

The five Gazette authority passes have reviewed 4,379 of the 19,334 citations originally outside the parent Act index. The queue still contains 14,955 rows. The corpus omits other instruments, and the date and address checks do not settle legal authority for every individual instrument. [Expanded audit scope](EXPANDED-AUDIT.md)

Use the cross-Act output for India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. Obtain the PDFs listed in the manifest and put UTF-8 text alongside each with page markers in the form `--- PDF N ---`. Compare the generated tables with the committed data.

```sh
python3 vulnerabilities/tools/scan_legacy_labour_authority.py \
  /path/to/cross-act-output/authority.csv /path/to/documents \
  vulnerabilities/data/legacy-labour-authority /path/to/results

lean -DwarningAsError=true vulnerabilities/lean/IndiaLegacyLabourAuthorities.lean
```
