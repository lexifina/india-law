# Gazette citations across statutory transitions

This pass traces 427 first-recital citations and 303 later occurrences to the identified Act and Gazette editions. The review follows the change from older enactments to successor laws and checks discrepancies against the original publications. The pinned corpus remains India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. The selected source review runs through 11 December 2026. [First-recital ledger](data/statutory-transition-citations/authority-resolutions.csv) · [Later-recital totals](data/statutory-transition-later-citations/review-totals.csv) · [Lean proofs](lean/IndiaStatutoryTransitionCitations.lean)

## Assam cancellation and liquidation notices

### TC01. An Assam cancellation notice prints the amendment's Act number for the principal Act

The Ghenai GPSS cancellation notice identifies the 2007 Co-operative Societies Act as Act IV of 2013 in its inspection and cancellation recitals. The principal Act bears Act IV of 2012. Act IV of 2013 is the separately gazetted 2012 Amendment Act. The notice then invokes section 95(1) of the 2007 Act to appoint a liquidator. [Principal Act number](https://prsindia.org/files/bills_acts/acts_states/assam/2012/Act4of2012Assam.pdf#page=2) · [Amendment Act number](https://prsindia.org/files/bills_acts/acts_states/assam/2013/2013Assam4.pdf#page=2) · [Printed inspection and cancellation recitals](https://archive.org/download/in.gazette.assam_weekly.2025-04-02.14/14.pdf#page=7)

**Lean** · `assam_cancellation_notice_uses_the_amending_act_year` checks that the printed Act-number year matches the amendment's year and differs from the principal Act's year. The two enacted texts and the Gazette image supply those values.

### TC02. The same notice gives an impossible registration date

The Gazette image prints the registration number D-32 of 2013–2014 followed by “32rd May, 2013”. The impossible day appears in the line identifying the society's registration. [Printed registration date](https://archive.org/download/in.gazette.assam_weekly.2025-04-02.14/14.pdf#page=7)

**Lean** · `assam_registration_date_exceeds_the_length_of_may` compares 32 with the number of days in May. It assumes the day and month as printed.

### TC03. The abbreviated liquidator citations resolve in the context of this Gazette issue

The 2 April 2025 issue contains 35 uses of section 95 of “the Act 2007” to appoint liquidators. In context each follows a cancellation recital under section 94 of the Assam Co-operative Societies Act. Section 95(1) authorizes the Registrar to appoint a liquidator after making a cancellation order under section 94. The ledger uses the abbreviation only within this issue. [Co-operative liquidation notice](https://archive.org/download/in.gazette.assam_weekly.2025-04-02.14/14.pdf#page=7) · [Liquidator appointment provision](https://prsindia.org/files/bills_acts/acts_states/assam/2012/Act4of2012Assam.pdf#page=48) · [Cancellation provision](https://prsindia.org/files/bills_acts/acts_states/assam/2012/Act4of2012Assam.pdf#page=47)

**Lean** · `assam_abbreviated_notice_names_the_liquidator_appointment_section` compares the printed number with the governing appointment and cancellation section numbers. It takes the identity of the Act from the surrounding recitals.

### TC04. The claims and appeal periods both run from publication of the cancellation

The April 2025 notice asks for claims within two months of publication. That is the publication-based claims period stated in section 94(3). Section 94(5) separately gives members two months after publication of the cancellation order to appeal. Those matching periods govern different actions. The earlier audit records the separate tension between subsections (6) and (7) on when an order takes effect after an appeal. [Gazette masthead and claims period](https://archive.org/download/in.gazette.assam_weekly.2025-04-02.14/14.pdf#page=7) · [Statutory claims period](https://prsindia.org/files/bills_acts/acts_states/assam/2012/Act4of2012Assam.pdf#page=47) · [Statutory appeal period](https://prsindia.org/files/bills_acts/acts_states/assam/2012/Act4of2012Assam.pdf#page=48) · [Earlier Assam findings](TWO-QUEUE-GAZETTE-AUTHORITY-AUDIT.md)

**Lean** · `assam_liquidation_claims_and_appeals_use_the_publication_date` checks that the modeled notice and statutory periods start at the same publication date and have the same length. It assumes those are the clocks specified in the two provisions.

## Criminal procedure and provident funds

### TC05. A Tamil Nadu appointment notice falls across the criminal procedure transition

Madras High Court notification 234/2024 appoints thirteen officials as Special Judicial Magistrates under former Criminal Procedure Code section 13 for a 120-day training period from assumption of charge. It bears 25 June 2024 and appears in the 10 July Gazette. The Bharatiya Nagarik Suraksha Sanhita's relevant provisions commenced on 1 July. Section 531(2)(b) expressly excludes appointments as Special Magistrates from its general carry-over. The successor appointment provision is section 11. A conclusion about an individual appointment would require evidence of assumption of charge and any separate appointment or order under the successor law. [Appointment and stated powers](https://www.stationeryprinting.tn.gov.in/gazette/2024/28_VI_1_2024.pdf#page=4) · [Date on the appointment notice](https://www.stationeryprinting.tn.gov.in/gazette/2024/28_VI_1_2024.pdf#page=5) · [Commencement notification](https://egazette.gov.in/WriteReadData/2024/252354.pdf#page=2) · [Special Magistrate exclusion](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=157) · [Successor appointment provision](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=6)

**Lean** · `tn_special_magistrate_notice_straddles_commencement_and_meets_the_exception` places the order and publication on either side of commencement and tests the modeled general saving with the Special Magistrate flag set. The model assumes the statutory classification in the notice and compares the effect of this saving clause under that assumption.

### TC06. The September 2026 provident fund notice uses the former exemption provision

Section 17(3)(a) of the 1952 Act addressed investment and accounting directions for exempt establishments. The social security commencement instruments brought the general repeal of that Act into effect from 21 November 2025, with the earlier pension-specific commencement handled separately. The replacement provident fund scheme was published on 1 July 2026. S.O. 5009(E), gazetted 9 September 2026, cites former section 17(3)(a) to amend a 2015 investment notification. The cited power is from the earlier Act. The continued effect and amendment of a saved investment instrument pose a separate question under the successor framework. [Former investment power for exempt establishments](https://thc.nic.in/Central%20Governmental%20Acts/Employees%20Provident%20Funds%20and%20Miscellaneous%20Provisions%20Act%2C1952.pdf#page=79) · [Repeal provision](https://www.labour.gov.in/static/uploads/2025/07/b0620548445580767b5c0d18c95c26f7.pdf#page=98) · [November commencement](https://egazette.gov.in/WriteReadData/2025/267882.pdf#page=2) · [July publication identifier](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/epf-scheme-2026.pdf#page=1) · [Scheme supersession and commencement](https://pdunass.epfo.gov.in/wp-content/uploads/pdunass-documents/research/e-resources/labour-codes/schemes-2026/epf-scheme-2026.pdf#page=66) · [September investment notification](https://egazette.gov.in/WriteReadData/2026/276091.pdf#page=2)

**Lean** · `epf_investment_notice_cites_the_former_exemption_after_the_transitions` orders the three modeled dates and checks that the notice cites the former provision's section. It assumes the commencement records and citation as transcribed.

### TC07. The social security corrigendum distinguishes the earlier pension-specific repeal

S.O. 2060(E) brought parts of the Social Security Code into force on 3 May 2023 in relation to the Employees' Pension Scheme, 1995. Entry (vi) concerned the corresponding repeal. The December 2025 corrigendum to the main November commencement excludes that earlier entry when describing commencement of section 164(1). The scope of that exception matters when dating the rest of the repeal. [May 2023 partial repeal](https://egazette.gov.in/WriteReadData/2023/245642.pdf#page=2) · [December commencement correction](https://archive.org/download/in.gazette.central.e.2025-12-20.268694/268694.pdf#page=2)

**Lean** · `social_security_correction_accounts_for_the_earlier_partial_repeal` compares the May 2023, November 2025 and December 2025 dates and matches the excepted serial number to the earlier notification. The Gazette tables supply the serial number and the dates.

## Other regulatory transitions and original-image checks

### TC08. The Tamil Nadu harbour-craft amendment predates the Ports Act replacement date

The Indian Ports Act, 2025 was enacted in August 2025. Tamil Nadu's 11 February 2026 Gazette still invokes section 6(1)(k) of the 1908 Act to amend its harbour-craft rules. The Union commenced the replacement Act on 1 April 2026. The older authority was still the cited regime on publication of the Tamil Nadu amendment. [Replacement Act as published](https://egazette.gov.in/WriteReadData/2025/265616.pdf#page=1) · [February Gazette date](https://www.stationeryprinting.tn.gov.in/gazette/2026/6_III_1a_2026.pdf#page=1) · [Original harbour-craft enabling recital](https://www.stationeryprinting.tn.gov.in/gazette/2026/6_III_1a_2026.pdf#page=2) · [April commencement](https://shipmin.gov.in/sites/default/files/Indian%20Ports%20Act%2C%202025%20shall%20come%20into%20force.pdf#page=1)

**Lean** · `tamil_harbour_craft_notice_precedes_the_ports_acts_replacement` places the state notice between enactment and commencement of the replacement Act. It assumes the source dates and the printed citation.

### TC09. The Ports Act saves earlier rules until a replacement is made

Section 85(1) repeals the Indian Ports Act, 1908. Section 85(2)(a) continues notifications, rules, regulations, bye-laws, orders and exemptions made, issued or granted under the repealed Act as if issued under the new Act, until a new instrument is made, issued or granted under it. For an older rule, the two facts to trace under this clause are the original statutory basis and the existence of a replacement instrument. [Port Act savings clause](https://egazette.gov.in/WriteReadData/2025/265616.pdf#page=25)

**Lean** · `ports_rule_saving_tests_prior_authority_and_replacement` tests the model of this savings clause with an instrument made under the old Act, an instrument outside that class, and an instrument with a replacement. It takes the clause and the modeled instrument status as inputs.

### TC10. Both 2026 insurance registration forms retain the section 42D(1) address

The earlier Insurance Act edition and the April 2026 consolidation both locate the Authority's registration provision for insurance intermediaries in section 42D(1). The July 2026 forms refer to that subsection for certificates issued to an individual and to an entity. The two forms can therefore be aligned to the current registration provision by their actual citations. [Earlier registration provision](https://thc.nic.in/Central%20Governmental%20Acts/Insurance%20Act%2C1938.pdf#page=58) · [Current registration provision](https://indiacode.gov.in/server/api/core/bitstreams/286a13a9-69c5-467f-801c-b74c4636947d/content#page=58) · [Individual certificate](https://egazette.gov.in/WriteReadData/2026/274981.pdf#page=11) · [Entity certificate](https://egazette.gov.in/WriteReadData/2026/274981.pdf#page=12)

**Lean** · `both_current_insurance_certificate_forms_use_the_registration_locator` compares the locators in the earlier and current editions with both form citations. The comparison is of the addresses transcribed from the two editions and forms.

### TC11. Four historic Gazette images correct extracted Act-number years

The pinned text yields the parenthetical years 1009 in the 1958 stamp-duty order, 1055 in the 1958 commodities order, 1958 in the 1959 commodities order and 1855 in the 1961 commodities order. The Gazette images read 1899, 1955, 1955 and 1955, respectively. These are extraction errors in four retained citations. [1958 stamp rebate image](https://archive.org/download/in.gazette.e.1958.645/E-2112-1958-0025-95912.pdf#page=7) · [1958 commodities order image](https://archive.org/download/in.gazette.e.1958.748/E-2069-1958-0159-93789.pdf#page=1) · [1959 commodities order image](https://archive.org/download/in.gazette.e.1959.517/E-2049-1959-0154-92118.pdf#page=2) · [1961 commodities order image](https://archive.org/download/in.gazette.e.1961.650/E-2454-1961-0068-112508.pdf#page=1)

**Lean** · `four_historical_extracts_disagree_with_the_gazette_images` compares the extracted and visually transcribed years position by position. Each printed reading is tied to a specific notice on the checked page.

### TC12. A 1961 moratorium used the Banking Act's then-current title

The June 1961 Cuttack Bank moratorium invokes section 45(2) of the Banking Companies Act, 1949. The amendment changing the short title to the Banking Regulation Act took effect on 1 March 1966. The older title in this notice is consistent with the edition then in use. [1961 banking notice](https://archive.org/download/in.gazette.e.1961.486/E-1937-1961-0156-87057.pdf#page=1) · [Short-title amendment and effective date](https://indiacode.gov.in/server/api/core/bitstreams/264432b5-2ee6-498b-b41f-4c961bd9738b/content#page=9)

**Lean** · `old_banking_moratorium_citation_matches_the_title_before_renaming` compares the Gazette date with the date of the short-title substitution and checks the notice's title against the earlier one. The statute and notice supply those dates and titles.

### TC13. The PMLA distinguishes banking-company authentication from notified non-bank permission

Section 11A(1)(a) provides an Aadhaar authentication route for a reporting entity that is a banking company. The proviso gives the Central Government power to permit other reporting entities by notification after it is satisfied about the prescribed privacy and security standards and consults the specified authorities. A notification for an individual non-bank reporting entity thus needs the proviso in the authority trace. [Banking-company authentication provision](https://indiacode.gov.in/server/api/core/bitstreams/e5a7b350-4e52-4a8f-bb47-fe0f186223e5/content#page=15) · [Conditions for other reporting entities](https://indiacode.gov.in/server/api/core/bitstreams/e5a7b350-4e52-4a8f-bb47-fe0f186223e5/content#page=16)

**Lean** · `pmla_non_bank_authentication_requires_the_two_statutory_conditions` checks the effect of the privacy-and-security condition and the notification condition in the stated model. The statutory reading supplies those two inputs and also records the consultation requirement.

### TC14. Bengaluru's reservation notice uses two distinct ward provisions

The March 2026 Bengaluru South notice refers to an earlier delimitation of 72 wards and invokes subsections 29(3) and 29(4) for the ward-wise reservation. Subsection (3) covers the Government's order determining wards and reserved seats. Subsection (4) provides for women's reservations and carries a rotation proviso. The notice preserves the distinction between the earlier delimitation and the reservation exercise. [Ward order and reservation subsections](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=20) · [Rotation of reserved seats](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act36of2025KA.pdf#page=20) · [March reservation notice](https://archive.org/download/in.gazette.karnataka_eo.2026-03-07.10023/10023.pdf#page=3)

**Lean** · `bengaluru_ward_notice_invokes_the_order_and_reservation_provisions` matches the notice's two numbers to the statutory order and reservation subsections. It assumes the roles and locators read from the statute and notice.

## Reproduction and pending coverage

Reconstruct the incoming queues using the [preceding amendment audit](AMENDMENT-GAZETTE-AUTHORITY-AUDIT.md#reproduction-and-remaining-coverage). Download the PDFs from the source register and supply adjacent UTF-8 page text marked `--- PDF N ---`. The four historic Act-number checks additionally record the visually transcribed readings at the specified pages. Some Act pages use OCR. For the 1961 Income-tax Act PDF, decode the extract's `/c` decimal glyph escapes as Windows-1252 before matching the text. [Source register](data/statutory-transition-citations/sources.csv) · [Page checks](data/statutory-transition-citations/source-checklist.csv)

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first.csv documents vulnerabilities/data/statutory-transition-citations first-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later.csv documents vulnerabilities/data/statutory-transition-later-citations later-review

python vulnerabilities/tools/rebuild_gazette_queue.py first \
  previous-first.csv remaining-first.csv first-review/authority-resolutions.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  previous-later.csv remaining-later.csv later-review/reviewed-occurrences.csv

lean -DwarningAsError=true vulnerabilities/lean/IndiaStatutoryTransitionCitations.lean
```

The first-recital queue has 15,368 of 19,334 entries checked and 3,966 open. The separate additional out-of-index queue has 12,927 of 14,630 checked and 1,703 open. These figures measure source coverage for the identified Gazette recitals. The individual Lean results depend on the stated transcriptions and assumptions.

AI assisted with screening, research, drafting and formalization.
