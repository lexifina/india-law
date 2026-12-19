# State editions and Gazette authority

This pass checks 271 first-recital citations and 179 later occurrences against identified Act editions, Gazette notices and court records. It uses India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506` for the citation queues. The selected source review runs through 11 December 2026. [First-recital ledger](data/state-edition-citations/authority-resolutions.csv) · [Later-recital totals](data/state-edition-later-citations/review-totals.csv) · [Lean proofs](lean/IndiaStateEditionAuthorities.lean)

## Territorial editions and dated court orders

### SE01. Delhi's 1993 extension already includes section 4A

The 1993 extension applies the Haryana Essential Services Maintenance Act to Delhi with modifications. Its scheduled text contains section 4A. A January 2023 Delhi order cites sections 3 and 4A of that extended Act. The dated extension supplies the territorial basis for the older recital. [1993 extension to Delhi](https://mha.gov.in/files/notice_document/video_60.PDF#page=4) · [Section 4A in the extension](https://mha.gov.in/files/notice_document/video_60.PDF#page=5) · [January 2023 Delhi order](https://egazette.gov.in/WriteReadData/2023/241647.pdf#page=2)

**Lean** · `delhi_extension_already_contains_the_section_used_in_2023` orders the two dates and checks that the modeled extension contains section 4A. The two Gazettes supply the dates and the section locator.

### SE02. The 2024 Chandigarh extension has a different territorial scope

S.O. 5475(E) extends the Haryana Essential Services Maintenance Act to Chandigarh. The September 2026 Delhi order continues to cite G.S.R. 526(E), the 1993 Delhi instrument. The title of the Haryana parent Act is shared, while the extensions identify different territories. [2024 extension to Chandigarh](https://egazette.gov.in/WriteReadData/2024/259504.pdf#page=7) · [Delhi order's 1993 reference](https://egazette.gov.in/WriteReadData/2026/276235.pdf#page=2)

**Lean** · `chandigarh_extension_and_september_delhi_notice_have_distinct_territories` checks the two territories and the extension date named in the Delhi notice. It assumes the territorial labels as published.

### SE03. The September 2026 Delhi renewal follows the prior end date

The renewal says the preceding order lasts through 23 September 2026 and sets the later interval from 24 September 2026 through 23 March 2027, both days included. Section 4A permits extension for a period of up to six months on the stated public-interest condition. The publication and the new interval's starting date are separate entries. [Earlier end and renewal interval](https://egazette.gov.in/WriteReadData/2026/276235.pdf#page=2) · [Extension limit in the 1993 text](https://mha.gov.in/files/notice_document/video_60.PDF#page=5)

**Lean** · `delhi_renewal_follows_the_prior_end_and_uses_the_stated_month_limit` checks the adjacent September dates, publication before the renewal period, and the renewal's stated length against the stated maximum. It assumes the statutory condition and duration are read as stated in the sources.

### SE04. The Karnataka zoning-regulation amendment has a distinct prior-publication rule

The High Court reproduces section 13-E of the Karnataka Town and Country Planning Act with a requirement to publish the draft for at least a month before amending the regulations. It separately reproduces section 74, the general power to make rules after previous publication. The address matters when checking the governing draft period. [Section 13-E as reproduced by the court](https://www.livelaw.in/pdf_upload/2026/06/18/kahc0108114920251-1-680955.pdf#page=19) · [Separate general rulemaking section](https://www.livelaw.in/pdf_upload/2026/06/18/kahc0108114920251-1-680955.pdf#page=20)

**Lean** · `karnataka_zoning_amendment_has_its_own_prior_publication_clause` distinguishes the two section names and checks the period against the quoted section. The judgment supplies the statutory language used in the model.

### SE05. The Supreme Court later sets interim conditions on Karnataka's Premium FAR scheme

The High Court dismissed the appeal and writ petitions in its 15 June 2026 decision. The Supreme Court's 22 September interim order says the scheme may not be used for regularisation of unauthorized construction and that use of Premium FAR is subject to the final outcome of the proceedings. The record contains both a dismissal below and a later interim restriction. [June decision date](https://www.livelaw.in/pdf_upload/2026/06/18/kahc0108114920251-1-680955.pdf#page=1) · [High Court dismissal](https://www.livelaw.in/pdf_upload/2026/06/18/kahc0108114920251-1-680955.pdf#page=138) · [September interim order date](https://www.livelaw.in/pdf_upload/2026/09/24/5324120262026-09-22-702324.pdf#page=1) · [Supreme Court operative conditions](https://www.livelaw.in/pdf_upload/2026/09/24/5324120262026-09-22-702324.pdf#page=2)

**Lean** · `later_premium_far_order_adds_interim_restrictions_after_the_dismissal` orders the two dates and checks the three transcribed dispositions or conditions. It records those dated court orders as model premises.

## Printed and compiled citation discrepancies

### SE06. The original Gazette dates the Essential Supplies order to 1951

The pinned metadata places the issue in 1061 and its text extract dates the notification to 1961. The original issue dates both the masthead and S.R.O. 1470 to 22 September 1951. The image resolves a date discrepancy that otherwise changes where the order falls relative to the life of the enabling Act. [Printed 1951 date and order](https://archive.org/download/in.gazette.e.1951.54/E-2436-1951-0145-112394.pdf#page=1)

**Lean** · `two_extracted_dates_disagree_with_the_1951_gazette_image` compares both extracted years with the transcribed printed year. The same original Gazette page supplies the image reading.

### SE07. Haryana adds exchange deeds to the transfers named in section 7A

The earlier text of section 7A names transfer by sale or lease within its specified registration conditions. Haryana Act 25 of 2026 inserts exchange deeds after lease. The amendment expands the transaction types expressly named in that provision. [Earlier transfer wording](https://prsindia.org/files/bills_acts/acts_states/haryana/1975/ActNo8of1975Haryana.pdf#page=14) · [Exchange deed added](https://prsindia.org/files/bills_acts/acts_states/haryana/1975/ActNo8of1975Haryana.pdf#page=64)

**Lean** · `haryana_registration_amendment_adds_exchange_to_the_named_transfers` tests whether exchange belongs to the earlier and later lists of named transfer modes. It takes the lists from the two editions and models that textual change.

### SE08. Haryana's July Act carries the exchange amendment back to January

Ordinance 1 of 2026 was published in January. Haryana Act 25 of 2026 was published on 10 July and deems commencement from 30 January. It repeals the Ordinance and deems actions under it to have been taken under the Act. The publication date, deemed start and savings clause each bear on the applicable text. [Ordinance issued in January](https://archive.org/download/in.gazette.haryana.2026-01-30.Extra-Ordinary_Leg-12-2026/Extra-Ordinary_Leg-12-2026.pdf#page=1) · [July Act and savings](https://prsindia.org/files/bills_acts/acts_states/haryana/1975/ActNo8of1975Haryana.pdf#page=64)

**Lean** · `haryana_exchange_act_backdates_commencement_and_preserves_ordinance_actions` matches the deemed date with the modeled Ordinance date, compares it with July publication and checks the recorded savings clause. It assumes the dates and transition text read from the Gazettes.

### SE09. A Maharashtra Canal Officer notice cites the definition provision

The July 2026 notice appoints Canal Officers using section 2(4) of the Maharashtra Irrigation Act as its cited address. That subsection defines Canal Officer and describes officers appointed by the State Government. Section 8(1) separately expressly provides for appointment by the Appropriate Authority. The notice then cites a separate farmer-management enactment for its further assignment of powers. [Canal Officer appointment recital](https://archive.org/download/in.gazette.maharashtra.2026-07-16.Extra-Ordinary_CENTRAL-SECTION_Part-4-B/Extra-Ordinary_CENTRAL-SECTION_Part-4-B.pdf#page=4) · [Definition of Canal Officer](https://bombayhighcourt.gov.in/bhc/libweb/legislation/acts/1976.38.pdf#page=8) · [Express appointment provision](https://bombayhighcourt.gov.in/bhc/libweb/legislation/acts/1976.38.pdf#page=11)

**Lean** · `maharashtra_canal_order_cites_the_definition_address` matches the printed address to the definition and compares it with the separate appointment address. The reading preserves the two statutory roles in the model.

### SE10. Goa's rulemaking list retains the former deemed-conversion procedure

The Goa Land Revenue Code's section 199 rulemaking list still mentions conditions for deemed conversion permission under section 32(3). The reproduced section 32(3) instead gives an appeal after a failure to decide within the stated period. Subsection 32(5) separately addresses the penalty for failure to inform the Mamlatdar. The rulemaking list retains wording from a former version of the conversion procedure. [Rulemaking cross-reference](https://indiacode.gov.in/server/api/core/bitstreams/3b8bf998-2952-4f4d-b5a3-4fa3170fdbb3/content#page=55) · [Appeal on failure to decide](https://indiacode.gov.in/server/api/core/bitstreams/3b8bf998-2952-4f4d-b5a3-4fa3170fdbb3/content#page=14) · [Separate penalty for failure to inform](https://indiacode.gov.in/server/api/core/bitstreams/3b8bf998-2952-4f4d-b5a3-4fa3170fdbb3/content#page=15)

**Lean** · `goa_rules_clause_retains_a_subject_replaced_in_section_32` compares the rulemaking subject with the subject of the referenced subsection and the separate penalty subsection. It takes the three functions from the text.

### SE11. The Goa Code compilation attributes the forty-five-day change to a different Act

The Code compilation annotates the revised decision period with a footnote naming Goa Act 2 of 2026. The original amendment reducing the period from sixty days to forty-five is Goa Act 9 of 2026. The annotation therefore points readers to a different enactment from the one containing the replacement. [Compilation footnote naming Act 2](https://indiacode.gov.in/server/api/core/bitstreams/3b8bf998-2952-4f4d-b5a3-4fa3170fdbb3/content#page=60) · [Act 9 replaces sixty days with forty five](https://archive.org/download/in.goa.egaz.2526-47.SI/2526-47-SI-EOG-1.pdf#page=2)

**Lean** · `goa_conversion_deadline_edition_names_a_different_act_from_the_gazette` compares the two Act numbers and verifies the direction of the change in the number of days. The compilation and original amendment supply the two readings.

### SE12. The Goa Code compilation keeps an extra opening phrase after a substitution

Goa Act 20 of 2024 directs substitution of the opening occupant-or-tenant words in section 32(1). The compilation prints the substituted opening, including the certificate condition, then repeats the earlier opening before the list of situations. The duplicate in the compilation can obscure how the enacted condition attaches to the list. [Two introductory clauses in the compilation](https://indiacode.gov.in/server/api/core/bitstreams/3b8bf998-2952-4f4d-b5a3-4fa3170fdbb3/content#page=14) · [Enacted substitution instruction](https://archive.org/download/in.goa.egaz.2425-27.SI/2425-27-SI-EOG-2.pdf#page=1)

**Lean** · `goa_compilation_retains_an_extra_introductory_clause_after_substitution` compares the number of introductions in the printed compilation with the single introduction supplied by the substitution instruction. The figures depend on the two source readings.

### SE13. Two Karnataka building bye-law issues cite a numbered subsection absent from the printed fire provision

The February 2025 and February 2026 building bye-law issues invoke section 325(1) of the Karnataka Municipalities Act, 1964. The checked statutory edition begins section 325 with an unnumbered power of the Commissioner to give notice concerning fire precautions. The Gazette recitals supply a subsection number and concern State-made model bye-laws. The citations therefore need separate examination of the governing edition and the available bye-law power. [Commissioner's unnumbered fire provision](https://indiacode.gov.in/server/api/core/bitstreams/709736ba-80a0-4a1f-9364-43539d124467/content#page=200) · [February 2025 bye-law recitals](https://archive.org/download/in.gazette.karnataka_eo.2025-02-05.64/64.pdf#page=10) · [February 2026 bye-law recitals](https://archive.org/download/in.gazette.karnataka_eo.2026-02-21.9969/9969.pdf#page=1)

**Lean** · `karnataka_building_bye_law_cites_a_number_absent_from_the_fire_provision` checks that the printed subsection number is absent from the modeled structure of the provision and records its Commissioner notice role. The Gazette issues and checked Act edition supply the premises.

### SE14. A May Karnataka draft prints 1966 next to Act 22 of 1964

The May 2026 draft Second Amendment to the model building bye-laws names the Karnataka Municipalities Act, 1966 while its parenthetical gives Karnataka Act 22 of 1964. The printed short-title year differs from the number-year pair in the same draft. [May draft and its parenthetical](https://archive.org/download/in.gazette.karnataka_eo.2026-05-08.10294/10294.pdf#page=1)

**Lean** · `karnataka_may_draft_prints_different_title_and_parenthetical_years` checks the two printed years against the parent Act's title year. The Gazette draft supplies both printed readings.

## Historical cross-Act references

### SE15. The 1992 trade Act names the prior import-control Act in its repeal

Section 3 of the Imports and Exports (Control) Act, 1947 supplies the older power to prohibit or restrict imports and exports. Section 20 of the Foreign Trade (Development and Regulation) Act, 1992 names that Act and the 1992 Ordinance in its repeal provision. The historical section 3 citations belong to the earlier instrument. [Original import and export control power](https://haryanaindustries.com/act/Central%20Acts/Imports%20and%20Exports%20%28Control%29%20Act%2C%201947.pdf#page=2) · [1992 repeal and saving](https://indiacode.gov.in/server/api/core/bitstreams/99caa88a-4758-4407-a675-590f4456e2d1/content#page=16)

**Lean** · `foreign_trade_repeal_names_the_act_containing_the_historical_control_power` checks the recorded address and order of the two Act years and the transcribed repeal reference. It assumes the legal roles of those addresses as stated in the texts.

### SE16. The Tiruchirappalli statute expressly applies the earlier Coimbatore legislation

The Tiruchirappalli City Municipal Corporation Act, 1994 defines the 1981 Act as the Coimbatore City Municipal Corporation Act. Section 8 applies the earlier Act's provisions subject to the exceptions in the adopting Act and the adaptations stated in the section. The earlier city Act can therefore be part of the statutory chain for a Tiruchirappalli notice. [Meaning of the 1981 Act](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1994/1994TN27.pdf#page=2) · [Conditional application of the earlier Act](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1994/1994TN27.pdf#page=4)

**Lean** · `tiruchirappalli_act_applies_the_earlier_coimbatore_provisions_conditionally` orders the two Act years and checks the modeled adoption section and the stated exception. It takes the cross-reference and its condition as inputs from the Act.

## Reproduction and pending coverage

Reconstruct the incoming queues using the [preceding statutory-transition review](STATUTORY-TRANSITION-CITATIONS-AUDIT.md#reproduction-and-pending-coverage). Download the PDFs in the source register and supply adjacent UTF-8 page text marked `--- PDF N ---`. The 1951 masthead and the Tiruchirappalli definition use visual transcriptions. The Delhi extension and the early Essential Supplies Act use recovered page text. [Source register](data/state-edition-citations/sources.csv) · [Case checks](data/state-edition-citations/source-checklist.csv)

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first.csv documents vulnerabilities/data/state-edition-citations first-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later.csv documents vulnerabilities/data/state-edition-later-citations later-review

python vulnerabilities/tools/rebuild_gazette_queue.py first \
  previous-first.csv remaining-first.csv first-review/authority-resolutions.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  previous-later.csv remaining-later.csv later-review/reviewed-occurrences.csv

lean -DwarningAsError=true vulnerabilities/lean/IndiaStateEditionAuthorities.lean
```

The first-recital queue has 15,639 of 19,334 citations checked and 3,695 open. The additional out-of-index queue has 13,106 of 14,630 occurrences checked and 1,524 open. The results cover the cited Gazette records and identified Act editions. The formal models use the stated transcriptions and assumptions.

AI assisted with screening, research, drafting and formalization.
