# Planning, tax and land-transfer authorities

This pass checks 94 first-recital citations and 51 later occurrences from India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. It covers selected Act editions and instruments in Chhattisgarh, Karnataka, Kerala, Meghalaya and Odisha. Each cited page supplies the inputs used in the corresponding Lean theorem. An address match establishes what appears at the specified location in the cited edition. [First-recital ledger](data/planning-authority-citations/authority-resolutions.csv) · [Later-recital totals](data/planning-authority-later-citations/review-totals.csv) · [Lean proofs](lean/IndiaPlanningAuthorities.lean)

## Odisha planning notifications

### PA01. Bargarh’s stated commencement precedes publication by eight days

Section 1(3) authorizes the State Government to appoint commencement dates by area. S.R.O. 304/2014 appoints 11 July 2014 for the seventeen villages in the Bargarh Master Plan Area. The issue that publishes the notification is dated 19 July 2014. The two dates matter when tracing the authority for steps taken during that interval. The notification supplies an appointed date and a publication date. Their legal effect for a particular step depends on the applicable commencement and publication law. [Area-specific commencement power](https://indiacode.gov.in/server/api/core/bitstreams/df03cf5f-22ef-4b68-a435-52dc7e487353/content#page=1) · [Gazette No. 1141 and the appointed date](https://archive.org/download/in.gazette.odisha.2014-07-19.1141/1141.pdf#page=1) · [Department notification No. 13862](https://archive.org/download/in.gazette.odisha.2014-07-19.1141/1141.pdf#page=2)

**Lean** · `bargarh_stated_commencement_precedes_publication_by_eight_days` orders two dates in the same month and computes the eight-day difference. It takes both dates from the printed issue.

### PA02. The appointment has lower issue and department numbers than the declaration

Section 80(1) provides for a declaration that administrative provisions are needed. Subsection (2) directs the State Government to appoint an officer upon that declaration. The appointment bears Gazette number 1142 and department number 13866. The declaration bears 1143 and 13869. Both instruments are dated 11 July and appear in issues dated 19 July. Both cite the area commencement notification No. 13862. The published numbering makes the dependency easy to miss. Establishing the sequence of legal acts would require evidence beyond the printed numbers and dates. [Declaration and consequent appointment](https://indiacode.gov.in/server/api/core/bitstreams/df03cf5f-22ef-4b68-a435-52dc7e487353/content#page=33) · [Gazette No. 1142 and appointment No. 13866](https://archive.org/download/in.gazette.odisha.2014-07-19.1142/1142.pdf#page=1) · [Gazette No. 1143 and declaration No. 13869](https://archive.org/download/in.gazette.odisha.2014-07-19.1143/1143.pdf#page=1)

**Lean** · `bargarh_appointment_numbers_precede_declaration_numbers_on_equal_dates` compares both numbering sequences and checks equality of the two pairs of dates.

### PA03. The Bargarh adaptation deletes eight express delegation exceptions

Section 26(1) ordinarily authorizes a written delegation of the Chairman’s functions to officers while reserving functions under eight specified sections, including section 24 on staff. Gazette No. 1144 invokes section 80(4)(a). Schedule B, item 11, substitutes the Special Planning Authority for the Chairman in section 26 and removes the eight-section exception list. The local wording changes which functions the express exception bars. The written-order condition in section 26(1) remains part of that wording. [Ordinary delegation and section 24 exception](https://indiacode.gov.in/server/api/core/bitstreams/df03cf5f-22ef-4b68-a435-52dc7e487353/content#page=10) · [Gazette No. 1144 invokes section 80(4)(a)](https://archive.org/download/in.gazette.odisha.2014-07-19.1144/1144.pdf#page=1) · [Adaptation removes the delegation exceptions](https://archive.org/download/in.gazette.odisha.2014-07-19.1144/1144.pdf#page=2)

**Lean** · `bargarh_adaptation_removes_the_express_delegation_exception_for_section24` tests section 24 under the original and local exception lists with a written order and under the local list without one. The model tests the two stated conditions in section 26(1). Other limits on particular functions require their own review.

### PA04. Two State land provisions still print references to the 1894 acquisition Act

Sections 63 and 64 in the India Code edition of the Odisha planning Act refer to Act 1 of 1894 for acquisition and its local modifications. Section 4A of the Meghalaya land-transfer Act refers to the 1894 Act for compensation principles. Section 114 of Act 30 of 2013 repeals Act 1 of 1894 and expressly preserves the general application of section 6 of the General Clauses Act, subject to the 2013 Act. Tracing the operative authority for a specific case calls for the State provision, the later Act and the applicable interpretation and savings rules. [Odisha acquisition and modification provisions](https://indiacode.gov.in/server/api/core/bitstreams/df03cf5f-22ef-4b68-a435-52dc7e487353/content#page=28) · [Meghalaya compensation by reference to the 1894 Act](https://megrevenuedm.gov.in/acts/land-transfer-act-1971.pdf#page=2) · [Commencement of the 2013 Act](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=8) · [Repeal and the General Clauses Act saving](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=47)

**Lean** · `two_state_land_provisions_reference_the_act_named_in_section114_repeal` compares the transcribed Act identifiers and records the separate saving at section 114(2).

### PA05. Draft consideration and Assembly laying have different statutory periods

Section 127(2) sets an earliest date of fifteen days for considering a published draft. Subsection (3) addresses objections received before the specified date. Subsection (4) links commencement to final publication. Subsection (5) requires section 125 rules to be laid before the Legislative Assembly for fourteen days. The two durations govern different steps. [Draft consideration and publication](https://indiacode.gov.in/server/api/core/bitstreams/df03cf5f-22ef-4b68-a435-52dc7e487353/content#page=44) · [Assembly laying applies to section 125 rules](https://indiacode.gov.in/server/api/core/bitstreams/df03cf5f-22ef-4b68-a435-52dc7e487353/content#page=44)

**Lean** · `odisha_planning_rules_have_different_draft_and_laying_periods` checks that fourteen days falls below the draft minimum, that fifteen days meets it and that the stated laying period is fourteen days.

## Exemption and approval powers

### PA06. The first Entry Tax edition omits a power added by amendment

As enacted, section 6 of Orissa Act 11 of 1999 authorizes exemptions by notification for classes of persons engaged in charity or social services. Section 4 of Act 2 of 2004 adds a whole or partial public-interest exemption for scheduled goods. The original and amending editions explain why the public-interest recitals in the ledger can name a power absent from the original section’s text. The 2004 amendment contains an appointed-day commencement clause, and validity of a particular exemption depends on its governing dates and conditions. [Original section 6 exemption power](https://blinkvisa.com/blog/wp-content/uploads/2023/10/The-Orissa-Entry-Tax-Act-1999-.pdf#page=6) · [Act 2 of 2004 adds the public-interest goods exemption](https://blinkvisa.com/blog/wp-content/uploads/2023/10/The-Orissa-Entry-Tax-Act-1999-.pdf#page=23)

**Lean** · `odisha_entry_tax_amendment_adds_a_public_interest_goods_route` evaluates the original and expanded text by treating the addition, a notification and public interest as separate conditions. It assumes the expanded version applies in the example using the added power.

### PA07. Declared private parks have a distinct Industrial Area Board convener

Kerala Act 23 of 2019 substituted section 5(4). Under that substitution the ordinary convener is the designated authority of the industrial area. For a private park declared an Industrial Area by Government, the convener is the district’s District Industries Centre General Manager. The District Collector chairs the Board. Act 25 of 2024 made the private park’s Chief Executive Officer a special invitee under a separate provision. A check of a particular board's composition should verify the government declaration and the law applicable at the time. [2019 substitution of section 5(4)](https://industry.kerala.gov.in/images/act/6_The_Kerala_Industrial_Single_Window_Clearance_Boards_and_Township_Area_Development_Amendment_Act-2019.pdf#page=6) · [2024 special-invitee provision](https://prsindia.org/files/bills_acts/acts_states/kerala/2000/2000KERALA5.pdf#page=36)

**Lean** · `kerala_declared_private_parks_have_a_distinct_industrial_board_convener` checks the two branches of the 2019 substitution, with the existence of a qualifying government declaration as an input.

### PA08. Meghalaya provides for deemed sanction on an undecided land application

Section 4(2) requires written orders and reasons for refusal. Sections 4(3) and 4(4) set a six-month limit and deem sanction granted if the competent authority fails to pass an order within that period. Rule 6(4) measures the period from the authority’s receipt of the application. This creates a route to sanction without a signed approval. Whether an application qualifies, when it was received and whether the authority made a timely order are factual and legal premises. [Written decisions and deemed sanction after six months](https://megrevenuedm.gov.in/acts/land-transfer-act-1971.pdf#page=2) · [Rule 6(4) counts from receipt by the authority](https://megrevenuedm.gov.in/acts/Meghalaya_Transfer_of_Land_Regulation_%20Act_%201971%28rules%29.pdf#page=2)

**Lean** · `meghalaya_sanction_can_be_deemed_without_a_written_approval` checks an eligible application before and at expiry, tests a timely order and excludes an ineligible example. The model treats six months as an elapsed-month threshold.

### PA09. A lender designation preserves the sanction requirement for onward transfers

Meghalaya section 11(a) exempts land transferred as security for a loan from a lender specified by government notification. Its proviso requires section 3 sanction for a transfer from such a lender to a non-tribal. A notification dated 25 November 2025 and published on 11 December designates the Jowai Co-operative Urban Bank under this clause. The designation identifies the lender eligible for the security exemption. The separate transfer condition still applies under the proviso. [Lender security exemption and onward-transfer proviso](https://megrevenuedm.gov.in/acts/land-transfer-act-1971.pdf#page=4) · [Jowai bank designation in the 11 December 2025 Gazette](https://megpns.gov.in/gazette/2025/12/11-12-25-IIA.pdf#page=32)

**Lean** · `meghalaya_lender_security_exemption_preserves_the_onward_sanction_requirement` tests the exemption with and without the statutory classification and a security transaction, and tests the onward-transfer condition for a named lender.

## Reproduction and remaining coverage

Reconstruct the incoming queues from the [saved-authorities review](SAVED-AUTHORITIES-AUDIT.md#reproduction-and-remaining-coverage). Download the registered PDF versions and extract adjacent UTF-8 page text marked `--- PDF N ---`. Use PDFKit for the December 2025 Meghalaya Gazette if the text extractor lacks AES support. The source register lists SHA-256 digests and page numbers. The paired ledgers account for each incoming occurrence once. [Source register](data/planning-authority-citations/sources.csv) · [Checked page wording](data/planning-authority-citations/source-checklist.csv)

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first.csv documents vulnerabilities/data/planning-authority-citations first-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later.csv documents vulnerabilities/data/planning-authority-later-citations later-review

python vulnerabilities/tools/rebuild_gazette_queue.py first \
  previous-first.csv remaining-first.csv first-review/authority-resolutions.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  previous-later.csv remaining-later.csv later-review/reviewed-occurrences.csv
```

The audit has checked 16,277 of 19,334 first-recital citations outside the original parent index and 13,507 of 14,630 later occurrences outside that index. The two queues retain 3,057 and 1,123 entries respectively. Their scope is the pinned corpus and the identified sources. Coverage of uncaptured legislation, local instruments and case law remains open. [Expanded coverage](EXPANDED-AUDIT.md)
