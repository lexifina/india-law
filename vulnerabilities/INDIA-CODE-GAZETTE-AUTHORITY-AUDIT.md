# Gazette citations and the India Code section catalogue

This pass checks 512 first-recital citations and 637 later occurrences against selected Act and Gazette PDFs. It then uses India Code's structured Act and section records to locate another 2,023 first-recital citations and 698 later occurrences. The two reviews use disjoint input rows. [PDF review of first recitals](data/registry-era-gazette-review/authority-resolutions.csv) · [PDF review of later recitals](data/registry-era-later-gazette-review/review-totals.csv) · [India Code lookup totals](data/india-code-gazette-locators/lookup-totals.csv)

The structured check requires an exact normalized Act title and year, a compatible publisher jurisdiction, agreement with a recognized Act number in the recital, and the same official Act identity on the section record. It also checks the recorded subsection's numbered line marker where the Gazette parser captured one. Cases with competing identities, competing section records or an uncertain marker stay in the queue. The ledger gives the publisher's Act and section item links and a digest of the section text. The source is the available catalogue capture, including partial collections identified in its page inventory. It establishes an address in that edition and supports later review of operative dates, amendments, delegation, savings and any subordinate clauses. [Catalogue inventory](data/india-code-gazette-locators/catalogue-pages.csv) · [First-recital locator matches](data/india-code-gazette-locators/authority-resolutions.csv) · [Later locator matches](data/india-code-gazette-locators/later-registered-locators.csv)

The input remains India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. The selected Gazette and legal-source review runs through 10 December 2026 local time. The cases below include printed defects, extraction corrections, different State editions, and temporal or statutory controls. [PDF source register](data/registry-era-gazette-review/sources.csv) · [Additional-recital methodology](GAZETTE-RECITAL-COVERAGE-AUDIT.md)

The Lean models take the cited source readings, provision subjects and dates as inputs. Each theorem checks the stated relationship between those inputs. [Lean proofs](lean/IndiaRegistryGazetteAuthorities.lean)

## Registration and market committees

### RG01. A Tamil Nadu registration provision was struck down after enactment

Tamil Nadu Act 1 of 2026 records Presidential assent on 9 January 2026 and introduces section 34-C of the Registration Act, 1908. The provision imposed production of original documents as a condition on registration, subject to the specified exceptions. In its common order of 23 June 2026 in *M/s. Dugars v. State of Tamil Nadu* and connected matters, the Madras High Court struck down the inserted section. The order treats it as reviving the earlier invalidated requirements without curing the legal defect. The recorded holding is the result in that common order. [Inserted section and assent](https://files.verified.realestate/kb/tn-acts-rules-23-01-2026-tn-act-1-of-2026-gazette-54999a.pdf#page=2) · [Court's reasoning and disposition, pp. 112–113](https://files.verified.realestate/kb/tn-registration-34c-judgment-c10e6f.pdf#page=112) · [Operative disposition](https://files.verified.realestate/kb/tn-registration-34c-judgment-c10e6f.pdf#page=113)

**Lean** · `tamil_nadu_registration_judgment_targets_the_inserted_section` checks that the section identified in the judgment is the one introduced by the amendment and that assent precedes the order. The theorem assumes the readings and dates in both sources. The court supplies the legal holding.

### RG02. Kerala registration fee recitals rely on a State addition to section 78

The Central Act's section 78 concerns the fee table. Kerala Act 7 of 1968 renumbers it as subsection (1) and adds a subsection (2) allowing remission by published order in the public interest. The December 2025 Koottikkal flood-related exemption cites the Kerala subsection and supersedes an earlier order. A lookup confined to the unnumbered Central section would miss that authority. [Kerala renumbering](https://regn.py.gov.in/downloads/the-registration-act-1908.pdf#page=61) · [Kerala remission provision](https://regn.py.gov.in/downloads/the-registration-act-1908.pdf#page=62) · [Kerala order](https://archive.org/download/in.gazette.keralacompose.2025-12-18.extraordinary-45169/extraordinary-45169.pdf#page=2)

**Lean** · `kerala_registration_remission_uses_a_state_inserted_subsection` checks the Central section's numbering status and the agreement between the Kerala notice and State amendment. It assumes the source readings and the Kerala scope of the notice.

### RG03. Uttar Pradesh registration office notices use a State subsection

The 1971 Uttar Pradesh amendment inserted section 3(3). The later 1975 amendment includes Assistant Inspectors-General in that subsection's office list. The Gazette notification published on 4 May 2026 invokes section 3(3) to constitute the specified offices. The Central section is divided into subsections (1) and (2). [Central Act section 3](https://indiacode.gov.in/server/api/core/bitstreams/68fce2b6-753d-4b78-8552-27a40a4336fe/content#page=11) · [1971 insertion](https://prsindia.org/files/bills_acts/acts_states/uttar-pradesh/1971/1971UP14.pdf#page=4) · [1975 amendment](https://prsindia.org/files/bills_acts/acts_states/uttar-pradesh/1971/1971UP14.pdf#page=8) · [May office notification](https://archive.org/download/in.gazette.uttarpradesh_extraordinary.2026-05-04.c_202606051629497040/c_202606051629497040.pdf#page=5)

**Lean** · `up_registrar_office_notice_matches_a_state_only_subsection` tests whether the printed locator occurs in the two subsection lists. It assumes the applicable Uttar Pradesh version and the parent section as read.

### RG04. Telangana uses separate powers for a market area and a market committee

Section 3(3) follows the proposal and objection process for declaring a notified area. Section 5 governs composition of the committee. The Mancherial constitution notice invokes section 5 for the committee. The two addresses therefore matter when a register groups locality changes and committee appointments by the same Act title. [Notified-area provision](https://indiacode.gov.in/server/api/core/bitstreams/597b5eb5-f64d-43dc-92ad-3b0143cd3d89/content#page=11) · [Committee composition](https://indiacode.gov.in/server/api/core/bitstreams/597b5eb5-f64d-43dc-92ad-3b0143cd3d89/content#page=14) · [Mancherial notice](https://egazette.servantsofknowledge.in/details/in.gazette.telangana.2021-01-08.1624962164320/pdf/#page=1)

**Lean** · `telangana_market_committee_and_area_declaration_have_separate_locators` compares the committee notice with the composition provision and the separate area declaration section. It assumes the document concerns the committee and uses the cited address as printed.

### RG05. Two Telangana market committee recitals print 1996 beside Act 16 of 1966

The Amangal and Kotagiri committee notices in the 25 October 2021 issue both give 1996 in the short title. Both also give Act 16 of 1966 and name the markets legislation and section 5. The earlier and later occurrences are separate recitals in one issue. [Amangal image](https://archive.org/download/in.gazette.telangana.2021-10-25.1659333405438/1659333405438.pdf#page=1) · [Kotagiri image](https://archive.org/download/in.gazette.telangana.2021-10-25.1659333405438/1659333405438.pdf#page=2) · [Committee provision](https://indiacode.gov.in/server/api/core/bitstreams/597b5eb5-f64d-43dc-92ad-3b0143cd3d89/content#page=14)

**Lean** · `two_telangana_market_recitals_print_a_different_short_title_year` counts the two transcribed years and compares them with the Act's year. The two Gazette images supply the transcriptions.

## Juvenile justice and disability rules

### RG06. Adoption certificate cites the 2021 amending Act

Schedule I of the Adoption Regulations, 2022 cites section 38 of the 2021 Juvenile Justice Amendment Act. That Act ends at section 29. Its section 12 amends section 38(5) of the 2015 principal Act by adding the District Magistrate to the reporting step. The Child Welfare Committee's declaration authority is in principal Act section 38. Regulation 2(5) of the same Regulations points to that provision through its definition of “Act”. [Schedule I](https://egazette.gov.in/WriteReadData/2022/239138.pdf#page=175) · [Regulation 2](https://egazette.gov.in/WriteReadData/2022/239138.pdf#page=138) · [Amendment section 12](https://cdnbbsr.s3waas.gov.in/s371e09b16e21f7b6919bbfc43f6a5b2f0/uploads/2026/06/202606161127027515.pdf#page=3) · [End of Amendment Act](https://cdnbbsr.s3waas.gov.in/s371e09b16e21f7b6919bbfc43f6a5b2f0/uploads/2026/06/202606161127027515.pdf#page=6) · [Principal Act section 38](https://cdnbbsr.s3waas.gov.in/s371e09b16e21f7b6919bbfc43f6a5b2f0/uploads/2026/06/202606162057195409.pdf#page=21)

**Lean** · `adoption_certificate_assigns_a_principal_section_to_the_amendment` compares the certificate's printed 38, the principal Act's adoption declaration section 38, and the amending Act's last section 29.

### RG07. Assam disability rules use different powers in draft and final form

Assam draft No. SWD.428/2017/184 invokes section 100(1)–(2) of the Rights of Persons with Disabilities Act, the Central Government's rulemaking authority. Final notification No. SWD.428/2017/197 identifies that draft and invokes section 101(1)–(2), the State Government's authority. The draft notice is dated 15 February 2019 and its issue masthead 18 February. The final recital records that the draft copies were made available on 16 February. [Draft Gazette](https://dpns.assam.gov.in/sites/default/files/swf_utility_folder/departments/directorate_printing_uneecopscloud_com_oid_3/menu/document/no._71_swd_428-2017-184_dated_15-02-19.pdf#page=1) · [Final Gazette](https://socialjustice.assam.gov.in/sites/default/files/public_utility/The%20Rights%20of%20Persons%20with%20Disabilities%20%28Assam%29%20Rules%2C%202019.pdf#page=1) · [Central authority](https://cdnbbsr.s3waas.gov.in/s3e58aea67b01fa747687f038dfde066f6/uploads/2023/10/202310161053958942.pdf#page=30) · [State authority](https://cdnbbsr.s3waas.gov.in/s3e58aea67b01fa747687f038dfde066f6/uploads/2023/10/202310161053958942.pdf#page=31)

**Lean** · `assam_disability_final_rules_use_the_state_route_after_the_draft` checks the draft's 100 against the Central power, the final's 101 against the State power, and the difference between their citations.

### RG08. The disability Act's state research committee entry cites community living

Section 101(2)(a) names section 5(2) for constituting the Committee for Research on Disability. Section 5(2) concerns community living. The Committee appears in section 6(2)(ii), and the parallel Central rulemaking provision in section 100(2)(a) cites section 6(2). Puducherry's 2018 rules also apply section 6(2) to the Committee's procedure. [State rulemaking provision](https://cdnbbsr.s3waas.gov.in/s3e58aea67b01fa747687f038dfde066f6/uploads/2023/10/202310161053958942.pdf#page=31) · [Sections 5 and 6](https://cdnbbsr.s3waas.gov.in/s3e58aea67b01fa747687f038dfde066f6/uploads/2023/10/202310161053958942.pdf#page=5) · [Central rulemaking provision](https://cdnbbsr.s3waas.gov.in/s3e58aea67b01fa747687f038dfde066f6/uploads/2023/10/202310161053958942.pdf#page=30) · [Puducherry Rule 3](https://styandptg.py.gov.in/2018/DECEMBER/EXTRAORDINARYPART-II/1/77-PART-II%20No%2077%20dated%2021-12-2018.pdf#page=4)

**Lean** · `disability_state_research_rules_entry_points_to_the_wrong_section` compares the printed address (5, 2) with the Committee's parent address (6, 2). The section numbers differ and both addresses use subsection (2).

### RG09. Tamil Nadu juvenile justice fund rules cite the Board training clause

Tamil Nadu's 2018 juvenile justice fund rules notification cites section 110(2)(iv) alongside section 105(3). The 2022 amendment repeats that citation. Clause (iv) concerns Board member induction and sensitisation. Clause (lv) addresses fund administration under section 105(3), which both state notices also cite. [2018 Gazette](https://stationeryprinting.tn.gov.in/gazette/2018/2_III_1a.pdf#page=2) · [2022 Gazette](https://www.stationeryprinting.tn.gov.in/gazette/2022/44_III_1a.pdf#page=8) · [Section 105(3)](https://cdnbbsr.s3waas.gov.in/s371e09b16e21f7b6919bbfc43f6a5b2f0/uploads/2026/06/202606162057195409.pdf#page=39) · [Training clause](https://cdnbbsr.s3waas.gov.in/s371e09b16e21f7b6919bbfc43f6a5b2f0/uploads/2026/06/202606162057195409.pdf#page=40) · [Fund clause](https://cdnbbsr.s3waas.gov.in/s371e09b16e21f7b6919bbfc43f6a5b2f0/uploads/2026/06/202606162057195409.pdf#page=43)

**Lean** · `tamil_nadu_juvenile_fund_recitals_use_the_training_clause` compares the recital's clause (iv) with the Act's specific fund clause (lv).

### RG10. Delhi Board appointment cites general principles and carries a different year

Delhi Extraordinary No. 257 prints section 3 in both languages for a social worker appointment to Juvenile Justice Board-II. Section 3 states general principles and section 4 provides for the Board and its composition. The notice is dated 2 December 2016 and the issue masthead 3 December 2016. The pinned record carries 2 June 2012. [Delhi Gazette](https://archive.org/download/delhi.egaz.2016.12.2/egaz20178413.pdf#page=1) · [General principles](https://cdnbbsr.s3waas.gov.in/s371e09b16e21f7b6919bbfc43f6a5b2f0/uploads/2026/06/202606162057195409.pdf#page=7) · [Board composition](https://cdnbbsr.s3waas.gov.in/s371e09b16e21f7b6919bbfc43f6a5b2f0/uploads/2026/06/202606162057195409.pdf#page=8)

**Lean** · `delhi_juvenile_board_notice_differs_on_address_and_snapshot_year` compares the Gazette's section 3 with the Act's section 4 and the snapshot's 2012 with the Gazette's 2016.

## Maharashtra and Goa

### RG11. Maharashtra nomination notices cite a subsection absent from section 20

The Khed Municipal Council order published on 27 January 2026 invokes section 20(1) of the Maharashtra Municipal Councils, Nagar Panchayats and Industrial Townships Act, 1965. Section 20 is a single unnumbered provision for Gazette publication of nominated councillors. The official consolidation identifies its substitution by Maharashtra Act XLI of 1994, section 124. The same subsection formula recurs across 28 English notice occurrences, including the malformed wording in the Parola order. Twenty of those occurrences are in the 24 January 2026 Nasik issue. [Khed Gazette, PDF p2](https://archive.org/download/in.gazette.maharashtra.2026-01-27.Extra-Ordinary_KOKAN-DIVISION_Part-1-A/Extra-Ordinary_KOKAN-DIVISION_Part-1-A.pdf#page=2), [Nasik Gazette, first occurrence, PDF p1](https://archive.org/download/in.gazette.maharashtra.2026-01-24.Extra-Ordinary_NASIK-DIVISION_Part-1-A/Extra-Ordinary_NASIK-DIVISION_Part-1-A.pdf#page=1), [Section 20 and amendment footnote, PDF p49](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/09/202509291527179307.pdf#page=49).

**Lean** · `municipal_nominated_councillor_notices_add_a_subsection_to_section_20` uses the notices' subsection number 1 and section 20's empty list of numbered subsections.

### RG12. Nagar Panchayat Vice-President notices cite the Municipal Council provision

The Lanja and Devrukh orders published on 23 and 24 January 2026 cite section 51A(4) and identify both bodies as Nagar Panchayats. Section 51A(4) governs publication of a Municipal Council Vice-President. Section 341B-2(4) gives the corresponding publication rule for a Nagar Panchayat. Both provisions specify Gazette notification by the Collector within fifteen days of election. Section 341C permits a separate published extension of Municipal Council provisions. Neither order identifies such an extension. [Lanja Gazette, PDF p5](https://archive.org/download/in.gazette.maharashtra.2026-01-23.Extra-Ordinary_KOKAN-DIVISION_Part-1-A/Extra-Ordinary_KOKAN-DIVISION_Part-1-A.pdf#page=5), [Devrukh Gazette, PDF p6](https://archive.org/download/in.gazette.maharashtra.2026-01-24.Extra-Ordinary_KOKAN-DIVISION_Part-1-A/Extra-Ordinary_KOKAN-DIVISION_Part-1-A.pdf#page=6), [Section 51A, PDF p69](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/09/202509291527179307.pdf#page=69), [Sections 341B-2 and 341C, PDF pp205 and 207](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/09/202509291527179307.pdf#page=205).

**Lean** · `nagar_vice_president_notice_uses_the_municipal_council_address` compares the printed section 51A(4) with the two bodies' statutory publication provisions.

### RG13. English Nashik direct presidential election notices cite section 51(1)(a)

Eleven orders in the 22 December 2025 Nasik issue publish results of direct elections for Municipal Council presidents and pair section 19(1) with section 51(1)(a) in English. Each paired Marathi notice cites section 51A-1A. Section 51(1) is unlettered and provides for election by councillors from among themselves. Section 51A-1A supplies the direct-election procedure. The later amendment deemed in force from 26 December 2025 deals with holding both offices and voting. It took effect after these notices. [Nasik Gazette, first affected order, PDF p143](https://archive.org/download/in.gazette.maharashtra.2025-12-22.Extra-Ordinary_NASIK-DIVISION_Part-1-A/Extra-Ordinary_NASIK-DIVISION_Part-1-A.pdf#page=143), [Sections 51 and 51A-1A, PDF pp66–68](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/09/202509291527179307.pdf#page=66), [Maharashtra Act VI of 2026, PDF p2](https://bombayhighcourt.gov.in/bhc/libweb/legislation/acts/Stateact/2026acts/2026.06.pdf#page=2).

**Lean** · `nashik_direct_president_recitals_add_a_letter_to_the_councillor_route` compares the printed section 51(1)(a) with sections 51(1) and 51A-1A.

### RG14. Administrator orders cite the clause for splitting a smaller urban area

The 11 December 2023 Godhani (Railway) and 11 February 2025 Yerkheda orders describe rural village panchayats designated as transitional areas and constituted as Nagar Panchayats under section 341A. Both appoint interim administrators under the printed locator section 340(2)(e)(i). Section 340(2)(e) concerns splitting a smaller urban area. Paragraph (i) of section 340(2) covers specified reorganisation cases, including a split. The published recitals identify rural-to-transitional constitution as their factual basis. Section 341A supplies the constitution power. Any extension of another provision to the transitional area under section 341C requires its own published order. [Godhani Gazette, PDF p7](https://archive.org/download/in.gazette.maharashtra.2023-12-11.Extra-Ordinary_CENTRAL-SECTION_Part-1-A/Extra-Ordinary_CENTRAL-SECTION_Part-1-A.pdf#page=7), [Yerkheda Gazette, PDF p6](https://archive.org/download/in.gazette.maharashtra.2025-02-11.Extra-Ordinary_CENTRAL-SECTION_Part-1-A/Extra-Ordinary_CENTRAL-SECTION_Part-1-A.pdf#page=6), [Sections 340 and 341A, PDF pp200 and 202–203](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/09/202509291527179307.pdf#page=200).

**Lean** · `rural_administrator_recital_uses_the_smaller_urban_area_address` compares the printed administrator locator with the provision under which the orders say the transitional areas were constituted.

### RG15. Goa's certified registration extract provision points to the appeal subsection

Section 9 of the Goa Co-operative Societies Act, 2001 identifies certified extracts by referring to the register under section 8(3). Section 8(3) provides for appeals against refusal to register. Section 8(4) requires the Registrar to maintain the societies register. The discrepancy appears in the original Gazette on printed page 179 and in the Government Printing Press consolidation. The 2026 amendment changes section 7 and leaves these locators as printed. [Original Gazette, PDF p7](https://goaprintingpress.gov.in/downloads/0102/0102-8-SIII-EOG.pdf#page=7), [Government consolidation, PDF p22](https://goaprintingpress.gov.in/wp-content/uploads/2025/02/Co-op.-Societies-Act-2001-amended-upto-2022-Index-.pdf#page=22), [Goa Act 23 of 2026, PDF p2](https://goaprintingpress.gov.in/downloads/2627/2627-26-SI-EOG-2.pdf#page=2).

**Lean** · `goa_certified_extract_rule_points_to_the_appeal_subsection` checks that sections 8(3) and 8(4) share a section number and have different subsection numbers.

### RG16. Satchitanand cancellation cites section 19 and has two signature dates

Order ARCS/CZ/HSG/147/ADM/50/2471 cancels the housing society's registration under section 19, giving failure of its registered purpose as the ground. Section 20(1) authorises de-registration on that ground after an opportunity to be heard. Section 19 permits cancellation after a section 20(1) de-registration and after other specified events. The published order identifies no earlier de-registration order. The 11 January 2024 issue gives 13 December 2023 below the signature. The 6 March 2025 issue reproduces the order with a 13 December heading date and an 11 December execution formula. [January Gazette, PDF p1](https://goaprintingpress.gov.in/downloads/2324/2324-41-SII-OG-0.pdf#page=1), [March Gazette, PDF pp25–26](https://goaprintingpress.gov.in/downloads/2425/2425-49-SII-OG.pdf#page=25), [Sections 19–20, PDF pp28–29](https://goaprintingpress.gov.in/wp-content/uploads/2025/02/Co-op.-Societies-Act-2001-amended-upto-2022-Index-.pdf#page=28).

**Lean** · `goa_republished_housing_order_records_a_distinct_power_and_signature_day` compares the printed section 19 with section 20 and the signature dates of 13 and 11 December 2023.

### RG17. Official Assignee recitals cite the duties subsection for appointment

The Sahara Nagamasjid and Madina Nagamasjid orders in the 6 March 2025 Gazette each describe their 2 September 2024 Official Assignee appointment as made under section 20(3). Section 20(2) empowers the Registrar to appoint an Official Assignee following de-registration. Section 20(3) sets the Assignee's asset-realisation and liquidation duties and time limit. The March issue records how the earlier appointments were described. [Both Goa recitals, PDF p23](https://goaprintingpress.gov.in/downloads/2425/2425-49-SII-OG.pdf#page=23), [Section 20, PDF p29](https://goaprintingpress.gov.in/wp-content/uploads/2025/02/Co-op.-Societies-Act-2001-amended-upto-2022-Index-.pdf#page=29).

**Lean** · `goa_assignee_recitals_name_the_duties_subsection_as_appointment_power` checks that the printed subsection 3 is the duties provision and that subsection 2 supplies appointment authority.

### RG18. Sankhali recovery officer order gives the wrong Goa amendment number

Order 3/6/Urban Credit/TS-II/BZ/2018/RCS/3154 in the 27 March 2025 Goa Gazette calls the amendment Goa Act 36 of 2021 and prints 2001 in its title. The amendment that changed eligibility under section 91D(1) is the Goa Co-operative Societies (Amendment) Act, 2021, Goa Act 34 of 2021, section 29. The commencement notification identified in the order brought that change into force on 1 April 2023. [Sankhali Gazette, PDF p3](https://goaprintingpress.gov.in/downloads/2425/2425-52-SII-OG.pdf#page=3), [Amending Act, PDF p13](https://goaprintingpress.gov.in/downloads/2122/2122-29-SI-EOG-1.pdf#page=13), [Commencement notification, PDF p1](https://goaprintingpress.gov.in/downloads/2223/2223-47-SI-EOG-3.pdf#page=1).

**Lean** · `goa_recovery_officer_order_pairs_the_amendment_year_with_the_wrong_number` compares the shared year 2021 and the Act numbers 36 and 34.

### RG19. Goa's 2026 amendment deems commencement and preserves Ordinance actions

The Goa Co-operative Societies (Amendment) Act, 2026, Goa Act 23 of 2026, was published on 28 September. Section 1(2) gives it deemed effect from 6 July 2026. Section 31(1) repeals Ordinance No. 6 of 2026. Section 31(2) treats action already taken under the principal Act as amended by that Ordinance as action taken under the principal Act as amended by the new Act. [Goa Gazette, publication and section 1, PDF p1](https://goaprintingpress.gov.in/downloads/2627/2627-26-SI-EOG-2.pdf#page=1), [Repeal and savings, PDF p9](https://goaprintingpress.gov.in/downloads/2627/2627-26-SI-EOG-2.pdf#page=9).

**Lean** · `goa_2026_amendment_names_both_a_deemed_start_and_ordinance_savings` checks the deemed date, Ordinance number and express savings clause.

## Customs and finance

### RG20. Pondicherry customs recital prints 1873 in the Act title

G.S.R. 234 of 1 March 1960 cites section 23 of the Sea Customs Act with a title year of 1873 and the parenthetical citation “8 of 1878.” The enacted title is the Sea Customs Act, 1878. [Gazette, PDF p. 1](https://archive.org/download/in.gazette.e.1960.349/E-1976-1960-0023-88958.pdf#page=1), [India Code, original Act, PDF p. 15](https://indiacode.gov.in/server/api/core/bitstreams/5caa478e-7f7a-4e8b-bc0b-c3a693f9650a/content#page=15)

**Lean** · `pondicherry_customs_recital_gives_a_different_title_year` uses the two years printed in the recital and the enacted year. It checks that the parenthetical year agrees with the Act and the title year differs.

### RG21. Paraffin wax exemption cites the ship stores section

S.R.O. 2175 exempts imported paraffin wax from customs duty and cites section 28. Section 28 covers provisions and stores shipped for use on outgoing vessels. Section 23 contains the general exemption power for imports and exports. [Gazette, PDF p. 1](https://archive.org/download/in.gazette.e.1955.318/E-2215-1955-0299-102028.pdf#page=1), [India Code, section 28, PDF p. 23](https://indiacode.gov.in/server/api/core/bitstreams/5caa478e-7f7a-4e8b-bc0b-c3a693f9650a/content#page=23), [India Code, section 23, PDF p. 21](https://indiacode.gov.in/server/api/core/bitstreams/5caa478e-7f7a-4e8b-bc0b-c3a693f9650a/content#page=21)

**Lean** · `paraffin_wax_notice_names_the_ship_stores_section` assumes the Gazette reading and the statutory subject of section 23. It checks that the printed and relevant section numbers differ.

### RG22. Disinfectant drawback notice cites section 48B(1)

G.S.R. 421 of 31 May 1958 allows drawback on imported inputs used in disinfectants and antiseptics and prints section 48B(1). Section 43B(1), inserted by Act 35 of 1953, authorises the Central Government to allow drawback by notification. [Gazette, PDF p. 3](https://archive.org/download/in.gazette.e.1958.674/E-2098-1958-0016-94891.pdf#page=3), [India Code, 1953 amendment, PDF p. 1](https://indiacode.gov.in/server/api/core/bitstreams/7b462f88-b0f3-4f80-9709-fd6f07393cd4/content#page=1)

**Lean** · `sea_customs_421_drawback_notice_misstates_the_section_number` assumes the image reading and the allowance provision from the amendment. It checks that their section paths differ.

### RG23. Disinfectant drawback rules cite two subsections

G.S.R. 422 of 31 May 1958 cites section 43B(1) when making the disinfectant and antiseptic drawback rules and subsection (3) when recording prior publication. Section 43B(3) authorises the rules and requires prior publication. [Gazette, PDF p. 3](https://archive.org/download/in.gazette.e.1958.674/E-2098-1958-0016-94891.pdf#page=3), [India Code, 1953 amendment, PDF p. 1](https://indiacode.gov.in/server/api/core/bitstreams/7b462f88-b0f3-4f80-9709-fd6f07393cd4/content#page=1)

**Lean** · `sea_customs_422_names_different_subsections_for_rules_and_publication` uses the two printed subsections and the amending Act. It checks that the later citation agrees with the rulemaking subsection and the opening citation differs.

### RG24. Confectionery drawback rules print two section numbers

G.S.R. 607 of 12 July 1958 cites section 48B(3) in the opening of its rulemaking recital. It then cites section 43B(3) for prior publication in the same recital. The 1953 amendment places the rulemaking power and prior-publication requirement in section 43B(3). [Gazette, PDF p. 1](https://archive.org/download/in.gazette.e.1958.467/E-2069-1958-0107-93732.pdf#page=1), [India Code, 1953 amendment, PDF p. 1](https://indiacode.gov.in/server/api/core/bitstreams/7b462f88-b0f3-4f80-9709-fd6f07393cd4/content#page=1)

**Lean** · `sea_customs_607_gives_different_section_numbers_in_one_recital` assumes the two image readings. It checks that the section paths printed in the recital differ.

### RG25. Telecommunication drawback amendment prints subsection (3)

The image of S.R.O. 4081 of 21 December 1957 prints section 43B(3). OCR reads the subsection as (5). Section 43B(3) supplies the power to make drawback rules after prior publication. [Gazette, PDF p. 1](https://archive.org/download/in.gazette.e.1957.932/E-2153-1957-0600-98014.pdf#page=1), [India Code, 1953 amendment, PDF p. 1](https://indiacode.gov.in/server/api/core/bitstreams/7b462f88-b0f3-4f80-9709-fd6f07393cd4/content#page=1)

**Lean** · `sea_customs_4081_image_matches_the_drawback_rulemaking_subsection` assumes the image reading, OCR output, and statutory subsection. It checks that the image agrees with the Act and the OCR numeral differs.

### RG26. Sea Customs repeal took effect in February 1963

Act 35 of 1953 inserted section 43B into the Sea Customs Act. The Repealing and Amending Act, 1957 repealed the 1953 amending Act and saved other enactments in which the repealed enactment had been applied or incorporated. The Customs Act, 1962 repealed the whole Sea Customs Act from 1 February 1963. Its section 160(3) saves earlier actions and instruments to the extent consistent with the new Act and provides for reading documentary references as references to the new Act or its corresponding provision. [India Code, 1953 amendment, PDF p. 1](https://indiacode.gov.in/server/api/core/bitstreams/7b462f88-b0f3-4f80-9709-fd6f07393cd4/content#page=1), [India Code, 1957 savings, PDF p. 1](https://indiacode.gov.in/server/api/core/bitstreams/ac35d6a8-3698-4d32-839e-542bace1ab49/content#page=1), [India Code, 1957 Schedule, PDF p. 9](https://indiacode.gov.in/server/api/core/bitstreams/ac35d6a8-3698-4d32-839e-542bace1ab49/content#page=9), [India Code, commencement, PDF p. 13](https://indiacode.gov.in/server/api/core/bitstreams/9a6c33e4-515d-4dfb-b348-6c585b0da8df/content#page=13), [India Code, repeal and savings, PDF pp. 127–128](https://indiacode.gov.in/server/api/core/bitstreams/9a6c33e4-515d-4dfb-b348-6c585b0da8df/content#page=127)

**Lean** · `sea_customs_repeal_date_is_distinct_from_retention_of_earlier_inserted_text` takes the commencement date, insertion, and savings as source-reviewed premises. It records their coexistence. Application of section 160(3) to individual instruments depends on their terms.

### RG27. Finance Act section 147 retains exemptions after the 2024 substitution

Section 147(3) of the Finance Act, 2002 applies Central Excise Act provisions and rules to Special Additional Excise Duty. Section 160 of the Finance (No. 2) Act, 2024 replaces subsection (3) and retains exemptions in its express list. On 17 April 2026 the Lok Sabha adopted a resolution approving G.S.R. 272(E), which cites Central Excise Act section 3B and Finance Act section 147 to amend the Eighth Schedule rate for high-speed diesel. [Original section 147, PDF p. 134](https://upload.wikimedia.org/wikipedia/commons/b/bb/Acts_of_the_Parliament_of_India_2002.pdf#page=134), [2024 Gazette, PDF p. 69](https://egazette.gov.in/WriteReadData/2024/256436.pdf#page=69), [2026 Gazette, PDF p. 2](https://egazette.gov.in/WriteReadData/2026/271739.pdf#page=2), [Lok Sabha, PDF p. 3](https://sansad.in/getFile/dms/fetch/2cfd4bea-adce-4e3a-b179-f0f85e425dd5?source=dsp2#page=3)

**Lean** · `finance_147_replacement_retains_exemptions_and_lok_sabha_records_approval` uses the 2024 provision and the Lok Sabha record as premises. It checks that the replacement is subsection (3), its text includes exemptions, and the approval concerns the 2026 rate notice.

## Goa's 2026 co-operative societies amendment

### RG28. Goa's substitution instruction gives the wrong IPC Act number

Section 30 of Goa Act 23 of 2026 directs a substitution in section 124 of the principal co-operative societies Act. Its description of the outgoing Indian Penal Code reference gives Act 46 of 1860. The prior section 124 identifies Act XLV of 1860. Section 22 of the same amendment uses the correct number 45 in a separate substitution instruction. The target's title and year identify the intended reference while the Act number in section 30 differs. [Section 30](https://goaprintingpress.gov.in/downloads/2627/2627-26-SI-EOG-2.pdf#page=9) · [Separate section 22](https://goaprintingpress.gov.in/downloads/2627/2627-26-SI-EOG-2.pdf#page=6) · [Prior section 124](https://goaprintingpress.gov.in/wp-content/uploads/2025/02/Co-op.-Societies-Act-2001-amended-upto-2022-Index-.pdf#page=103)

**Lean** · `goa_substitution_instruction_names_a_different_ipc_act_number` compares the new instruction's description of the old Act number with the existing reference. The Gazette and consolidation supply the two readings.

## Reproduction and remaining coverage

Use the [original and extended Gazette scan commands](GAZETTE-RECITAL-COVERAGE-AUDIT.md#reproduction-and-remaining-coverage) to regenerate both citation inventories. Rebuild the previous stage's queues using the [queue utility and earlier ledgers](TWO-QUEUE-GAZETTE-AUTHORITY-AUDIT.md#reproduction-and-remaining-coverage). The PDF stage applies first to those pending inputs.

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first.csv documents vulnerabilities/data/registry-era-gazette-review first-pdf-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later.csv documents vulnerabilities/data/registry-era-later-gazette-review later-pdf-review

python vulnerabilities/tools/rebuild_gazette_queue.py first \
  previous-first.csv first-after-pdf.csv first-pdf-review/authority-resolutions.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  previous-later.csv later-after-pdf.csv later-pdf-review/reviewed-occurrences.csv

python vulnerabilities/tools/scan_india_code_gazette_locators.py \
  india-code-catalogue first-after-pdf.csv later-after-pdf.csv india-code-review

lean -DwarningAsError=true vulnerabilities/lean/IndiaRegistryGazetteAuthorities.lean
```

Save the PDFs with the filenames in the source registers and adjacent UTF-8 page text marked `--- PDF N ---`. Use the specified visual transcriptions for image-only text. The India Code utility uses the numbered, gzip-compressed search pages in the collection directories. Their page indices and uncompressed stream digests are in the catalogue inventory. The [catalogue fetcher](tools/fetch_india_code.py) obtains public collection pages. An exact reproduction of the index results requires page bytes matching the recorded digests, since later publisher updates can change the returned records.

The Global Law replay reproduced 7,030 candidates across 102,255 pinned records and passed all 29 upstream tests. The original and extended Gazette outputs reproduced byte for byte. All 28 new theorems compiled with warnings treated as errors, had no axiom dependencies, and rejected one tested change to a modeled input each. [Lean proofs](lean/IndiaRegistryGazetteAuthorities.lean)

The first-recital queue now has 13,387 checked entries out of 19,334 and 5,947 open. The separate later out-of-index queue has 11,608 checked occurrences out of 14,630 and 3,022 open. These measures concern recognized recitals and available source material. Further legislative and Gazette texts and legal operation of the matched provisions remain within the broader audit.

AI assisted with screening, drafting and formalization.
