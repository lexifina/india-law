# Central Gazette authority audit

This pass documents 19 findings and checks through 10 December 2026. It follows enabling citations in central Gazette records for the Environment (Protection) Act, the Bureau of Indian Standards Act, the Foreign Trade (Development and Regulation) Act, and the Essential Commodities Act. It applies Global Law's reference and history methodology to the pinned corpus and checks selected amendment and notification texts against the published documents. [Lean proofs](lean/IndiaCentralGazetteAuthorities.lean) · [Source manifest](data/central-gazette-authority/sources.csv) · [Expanded audit method](EXPANDED-AUDIT.md)

The cross-Act screen put 19,334 enabling citations outside its parent Act index. This pass resolved the section addresses of 1,457 such citations in 1,457 records, grouped into 37 section and subsection combinations. One historical Essential Commodities Act declaration uses the definition then printed in section 2. The address check establishes a match to the reviewed text, with temporal and substantive authority checked for the specific cases documented below. [Resolution ledger](data/central-gazette-authority/authority-resolutions.csv) · [Parent address register](data/central-gazette-authority/parent-address-checklist.csv)

| Act family | Citation rows |
| --- | ---: |
| Environment (Protection) Act, 1986 | 514 |
| Bureau of Indian Standards Act, 2016 | 409 |
| Foreign Trade (Development and Regulation) Act, 1992 | 291 |
| Essential Commodities Act, 1955 | 243 |

The text screen extracted an agreeing Act number in 1,137 rows and no Act number in 315. Five extracted numbers disagreed with the parent. Original Gazette pages preserve the discrepancy in two English recitals and show the correct number for the other three. [Grouped counts](data/central-gazette-authority/authority-group-totals.csv) · [Original number observations](data/central-gazette-authority/original-number-observations.csv)

## Environment (Protection) Act

### E01. Two English CEC recitals give the wrong Act year

The September 2023 notification constituting the permanent Central Empowered Committee and the December notification appointing its members both name the 1986 Act and print the number as “29 of 1988” in their English recitals. The parent is Act 29 of 1986. The disagreement is visible on the Gazette pages themselves. [Parent Act](https://cpcb.gov.in/backend/storage/medias/eprotect_act_1986.pdf#page=2) · [Constitution notice](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2023-09-05.248555/pdf/#page=4) · [Appointment notice](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2023-12-08.250520/pdf/#page=2)

**Lean** · `two_cec_recitals_print_the_same_different_act_year` assumes the three transcribed number and year pairs. It verifies agreement between the two recitals, a shared Act number, and disagreement with the Act year. The legal effect of the miscitation is open.

### E02. The appointment recital repeats the predecessor's supersession

S.O. 3946(E) supersedes S.O. 1008(E) of 17 September 2002 and constitutes the permanent committee. S.O. 5238(E) repeats the supersession reference to S.O. 1008(E) while expressly identifying S.O. 3946(E) as the instrument that constituted the permanent body. [Constitution recital](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2023-09-05.248555/pdf/#page=4) · [Appointment recital](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2023-12-08.250520/pdf/#page=2)

**Lean** · `the_appointment_order_repeats_the_old_supersession_address` assumes the recorded instrument numbers and their stated roles. It verifies the repeated supersession target and the distinct current constitution reference.

### E03. The judgment and the appointment Gazette give different dates

Paragraph 19 of the Supreme Court's 31 January 2024 judgment dates the member appointment notification to 8 September 2023. The Gazette heading for S.O. 5238(E) gives 8 December 2023. Both documents list the same five members and give file number 13-12/2022-SU. Paragraph 20 discusses the separate 5 September constitution notification. [Supreme Court judgment](https://api.sci.gov.in/supremecourt/1995/2997/2997_1995_3_1501_49976_Judgement_31-Jan-2024.pdf#page=16) · [Gazette date and roster](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2023-12-08.250520/pdf/#page=2) · [Gazette file number](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2023-12-08.250520/pdf/#page=3)

**Lean** · `the_judgment_and_appointment_notice_have_different_dates_for_the_same_file` compares the transcribed heading dates and normalized file numbers. The roster match comes from the source review. The model leaves the reason for the discrepancy and its legal effect open.

### E04. Individual appointments have bounds even though the institution is permanent

The September notice constitutes a permanent authority. The December appointments specify the earliest of three years, reaching age 66, or another Central Government order. [Constitution notice](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2023-09-05.248555/pdf/#page=4) · [Appointment terms](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2023-12-08.250520/pdf/#page=2)

**Lean** · `permanent_cec_status_coexists_with_bounded_individual_appointments` assumes institutional permanence and models the appointment limits using whole years. It checks examples in which each of the three limits controls. Actual tenure depends on individual dates and orders.

### E05. Quarterly government reporting and website publication are separate duties

The constitution notice calls for quarterly reports to the Central Government and the environment ministry for review and audit. Paragraph 21 of the judgment directs the CEC to publish public-meeting agendas in advance, maintain minutes, and post its guidelines on its website. [Quarterly reporting](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2023-09-05.248555/pdf/#page=5) · [Supreme Court directions](https://api.sci.gov.in/supremecourt/1995/2997/2997_1995_3_1501_49976_Judgement_31-Jan-2024.pdf#page=17)

**Lean** · `quarterly_submission_alone_does_not_supply_the_website_publication` assumes that government reporting and posting the guidelines are separate required facts. It checks the case where only the report has been submitted and the case where both actions have occurred.

### E06. General delegation excludes two specified powers

Section 23 excludes constituting an authority under section 3(3) and making rules under section 25 from its general delegation power. The section conditions other delegations on the Gazette instrument and its specified limits. [Section 23](https://www.indiacode.nic.in/bitstream/123456789/4316/1/ep_act_1986.pdf#page=14)

**Lean** · `section_23_reserves_constitution_and_rulemaking_from_general_delegation` models the express reservation list. It verifies exclusion for the two named categories and absence of that exclusion for the residual category. A particular delegation still needs independent authority and any applicable conditions.

## Bureau of Indian Standards

### B01. The recruitment recitals and section 39 name different actors

Section 39 gives the regulation-making power to the Executive Committee with prior Central Government approval. The 2026 scientific and laboratory recruitment recitals cite section 39 and name the Bureau as making the regulations with that approval. Section 2(33) defines regulations by reference to the Bureau and section 37 provides for authentication of its instruments. Those provisions supply context for the recital wording. The available documents establish the named actors, with internal adoption left open. [BIS Act, section 2](https://www.bis.gov.in/wp-content/uploads/2020/12/BIS-Act-2016.pdf#page=3) · [Sections 37–39](https://www.bis.gov.in/wp-content/uploads/2020/12/BIS-Act-2016.pdf#page=16) · [Scientific regulations](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-10-29.277536/pdf/#page=28) · [Laboratory regulations](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-11-04.277708/pdf/#page=11)

**Lean** · `both_recruitment_recitals_name_a_different_actor_than_section_39` treats the named Bureau and Executive Committee as distinct labels. It verifies the textual discrepancy. The model leaves actual authorization and validity open.

### B02. The relaxation clauses name different decision makers

Regulation 18 for scientific recruitment names the Executive Committee. Regulation 11 for laboratory technical recruitment names the Bureau. Both clauses require approval of the Central Government and recorded reasons. [Scientific regulation 18](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-10-29.277536/pdf/#page=33) · [Laboratory regulation 11](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-11-04.277708/pdf/#page=14)

**Lean** · `the_recruitment_relaxation_clauses_use_different_actors_and_share_approval` assumes the actor names and approval requirements from the printed clauses. It checks the actor difference and shared approval condition.

### B03. The appointment powers have separate definitions

The scientific regulations define the Director General as the appointing authority. The laboratory technical regulations name the Deputy Director General (Administration). [Scientific definition](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-10-29.277536/pdf/#page=28) · [Laboratory definition](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-11-04.277708/pdf/#page=11)

**Lean** · `the_two_recruitment_sets_name_different_appointing_officers` checks that the two transcribed offices differ.

### B04. Section 25(3) points to the compulsory standard provision

The notification language in section 25(3) expressly refers to section 16(1). Section 17 separately sets out prohibitions concerning covered goods, articles, processes, systems and services. [Section 25](https://www.bis.gov.in/wp-content/uploads/2020/12/BIS-Act-2016.pdf#page=12) · [Sections 16 and 17](https://www.bis.gov.in/wp-content/uploads/2020/12/BIS-Act-2016.pdf#page=9)

**Lean** · `the_policy_notification_reference_points_to_the_compulsory_standard_provision` assumes the printed cross-reference and the two numbered addresses. It verifies that the target is section 16(1).

## Foreign Trade (Development and Regulation) Act

### FT01. The Gazette's ampersand caused a missed Act match

The pinned Act title spells out “and.” Gazette recitals use “&,” including S.O. 801(E) with the explicit number 22 of 1992. Preserving the conjunction during normalization joins the 291 previously unindexed citations to the correct Act and its reviewed sections 3 and 5. [Gazette example](https://archive.org/download/in.gazette.e.2008.235/E_439_2008_001.pdf#page=3) · [Pinned Act identity](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/acts/foreign-trade-development-and-regulation-act-1992/README.md)

**Lean** · `the_ampersand_variant_can_join_the_numbered_foreign_trade_act` assumes the two pre-tokenized titles. It verifies that spelling out the ampersand makes them equal. The scanner and address register provide the 291-row result.

### FT02. The section 5 power is reserved and the notice names its maker

Section 6(3) excludes the powers in sections 3, 5, 15, 16 and 19 from its delegation route. S.O. 5092(E) says that the Central Government makes the section 5 policy amendment. Its signature block identifies the Director General of Foreign Trade, also acting as ex-officio Additional Secretary, and the notice states that it was issued with the minister's approval. [Section 6](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/acts/foreign-trade-development-and-regulation-act-1992/sec-006.md) · [S.O. 5092(E)](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-09-16.276262/pdf/#page=2)

**Lean** · `the_section_five_power_is_reserved_despite_the_dgft_signature_block` assumes the reservation list and compares the expressly named maker and the signature role. It verifies section 5's inclusion in the list and the distinct role labels.

### FT03. The expanded order power and the goods deeming clause have different wording

The 2010 amendment adds services and technology to section 3(2). Its proviso limits application to providers availing themselves of policy benefits or dealing with specified services or technologies. The reviewed consolidation still begins section 3(3)'s Customs Act deeming provision with “All goods.” [2010 amendment](https://prsindia.org/files/bills_acts/acts_parliament/2010/the-foreign-trade-%28development-and-regulation%29-amendment-act%2C-2010.pdf#page=3) · [Consolidated section 3](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/acts/foreign-trade-development-and-regulation-act-1992/sec-003.md)

**Lean** · `the_expanded_trade_order_does_not_rewrite_the_goods_deeming_text` models the three subject categories with the proviso satisfied for covered services and technology. It checks the difference between the categories in the two clauses. Legal treatment under other provisions and actual orders is outside the model.

### FT04. Exactly ₹3,00,000 meets the registration-certificate value test

S.O. 5092(E) inserts paragraph 2.57(c), which exempts an export consignment from the RCMC or Certificate of Registration requirement when its FOB value does not exceed ₹3,00,000. Above that value the requirement continues wherever it otherwise applies under the policy. [Paragraph 2.57(c) and effect statement](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-09-16.276262/pdf/#page=2)

**Lean** · `the_rcmc_exemption_includes_the_ceiling` assumes the inclusive threshold and whole rupees. It checks the ceiling and the next whole rupee. It models the value test alone.

### FT05. A 2008 catalogue title misidentifies the amendment target

The pinned catalogue labels S.O. 801(E) as amendments in the Act. The Gazette uses the Act and the then-current foreign trade policy as authority. Its operative text amends Notification No. 38 (RE-2007)/2004–2009. [Catalogue entry](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/gazette/2008/04/01/e.2008.235.md) · [Gazette operative text](https://archive.org/download/in.gazette.e.2008.235/E_439_2008_001.pdf#page=3)

**Lean** · `the_2008_policy_order_changes_a_notification_under_the_act` checks that the target suggested by the catalogue title and the target named by the operative text differ. Both labels come from the source review.

## Essential Commodities Act

### EC01. The 2020 Schedule addition prints its own end date

S.O. 1087(E) invokes section 2A(2) to add a temporary Schedule entry. It gives publication on 13 March 2020 as the start and states that the notification remains in force through 30 June 2020. The parent section supplies the Schedule amendment power. [Section 2A](https://goacivilsupplies.gov.in/wp-content/uploads/2025/05/The-Essential-Commodities-Act-1955.pdf#page=5) · [Schedule order](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2020-03-13.218645/pdf/#page=2)

**Lean** · `the_2020_schedule_order_has_a_bounded_stated_period` assumes the Gazette's publication date and the stated inclusive end. It verifies the endpoints and the days immediately outside them for this notification's original wording.

### EC02. The Farm Laws Repeal Act omits subsection (1A)

Section 3 of the Farm Laws Repeal Act, 2021 directs omission of subsection (1A) of section 3 of the Essential Commodities Act. The instruction leaves the other numbered provisions of section 3 available for their separate applications. [Amending instruction](https://thc.nic.in/Central%20Governmental%20Acts/Farm%20Laws%20Repeal%20Act%2C2021.pdf#page=2)

**Lean** · `the_farm_laws_repeal_omits_the_named_essential_commodities_subsection` checks that the omission list includes (1A) and excludes (1) and (2).

### EC03. The Sugar (Control) Order prints “expect” in the savings formula

The English preamble to G.S.R. 280(E) names the 1966 and 2018 orders being superseded. In the ensuing savings phrase, the Gazette page prints “expect as respects things done or omitted.” The ordinary formula uses “except.” The observation establishes a printing defect, with the effect on acts under the superseded orders left open. [English Gazette page](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2025-05-01.262830/pdf/#page=7)

**Lean** · `the_sugar_order_uses_a_different_word_in_its_saving_phrase` assumes the observed word and the ordinary wording. It verifies the difference.

### EC04. Three historic Act-year flags come from text extraction

The pinned Gazette texts contain “10 of 1055” in the 1957 and 1959 records and “10 of 1935” in the 1960 record. The three Gazette page images all print “10 of 1955,” the correct number and year. [1957 Gazette](https://archive.org/download/in.gazette.e.1957.783/E-2152-1957-0429-97823.pdf#page=1) · [1959 Gazette](https://archive.org/download/in.gazette.e.1959.505/E-2049-1959-0157-92121.pdf#page=1) · [1960 Gazette](https://archive.org/download/in.gazette.e.1960.743/E-1936-1960-0245-86950.pdf#page=1) · [Parent Act](https://goacivilsupplies.gov.in/wp-content/uploads/2025/05/The-Essential-Commodities-Act-1955.pdf#page=2)

**Lean** · `the_historical_gazette_images_correct_three_text_layer_years` compares the three extracted and visually checked years in source order. The image readings are inputs to the theorem.

## Verification and coverage

The replay reproduced 45 wording checks across 49 selected pages of 17 checksummed PDFs and recorded six page-image observations. The pinned national screen reproduced 7,030 candidates across 102,255 records, 1,162 cross-Act candidates and 202 enabling-authority flags. Global Law's 29 detector tests passed. The full suite compiled under Lean 4.35.0 with warnings as errors. Each of the 19 new theorems has no axiom dependencies and rejected a tested change to one of its inputs or conditions. [PDF coverage](data/central-gazette-authority/pdf-coverage.csv) · [Wording checks](data/central-gazette-authority/checked-anchors.csv) · [Page-image observations](data/central-gazette-authority/page-image-observations.csv)

The central and preceding state passes together reviewed 2,651 of the 19,334 previously unindexed citations, leaving 16,683 rows in that specific queue. Additional unresolved screening flags, uneven amendment histories, and laws or instruments outside the inventoried publications limit the wider audit. Lean checks the stated models against the transcribed inputs. Source accuracy, completeness, and disputed legal interpretations require independent evidence. [State Gazette authority audit](STATE-GAZETTE-AUTHORITY-AUDIT.md) · [National corpus scope](EXPANDED-AUDIT.md)

To reproduce the address check, use the pinned cross-Act output and the PDFs in the manifest. Save UTF-8 text alongside each PDF with physical-page markers in the form `--- PDF N ---`. The replay used pypdf and OCR for the two scanned parent Act copies. Compare the generated CSVs with the committed data and consult the rendered pages for the image observations.

```sh
python3 vulnerabilities/tools/scan_central_gazette_authority.py \
  /path/to/cross-act-output/authority.csv /path/to/documents \
  vulnerabilities/data/central-gazette-authority /path/to/results

lean -DwarningAsError=true vulnerabilities/lean/IndiaCentralGazetteAuthorities.lean
```
