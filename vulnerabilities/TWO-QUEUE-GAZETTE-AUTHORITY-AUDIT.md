# Gazette authority review across the original and expanded scans

This pass checks 225 citations from the original first-recital queue and 3,713 occurrences from the expanded scan of later recitals. The later occurrences appear in 1,144 source records. The matched parents include central Acts, state adaptations and state Acts. The source review covers the pinned material and selected later official publications through 10 December 2026. [Original queue dispositions](data/two-queue-gazette-authority/authority-resolutions.csv) · [Later review counts](data/two-queue-later-gazette-authority/review-totals.csv)

The method reuses the [original cross-Act scan](EXPANDED-AUDIT.md) and the [full-text extension](GAZETTE-RECITAL-COVERAGE-AUDIT.md) at India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. Each retained occurrence has a checked Act address. Review of a repeated citation also preserves the Gazette, the recital location and any individually verified reading. The cases distinguish statutory scope, dates, Gazette metadata, optical character recognition and typographical errors. A checked Act address establishes the provision being invoked or identified. Particular legal effects can depend on commencement, delegation, savings and the facts of the decision. [First-recital sources](data/two-queue-gazette-authority/sources.csv) · [Later-recital sources](data/two-queue-later-gazette-authority/sources.csv)

## Gazette names, dates and delegated powers

### TQ01. Two Tamil Nadu GST notifications give the central Act number

The February 2020 issue contains an annual-return extension and a GSTR-3B timing amendment. Both English recitals name the Tamil Nadu Goods and Services Tax Act, 2017 and print Act 12 of 2017. Act 12 is the central Act. The Tamil Nadu Act is Act 19 of 2017. The first notice in the same issue invokes the Tamil Nadu rules and section 168 without giving the erroneous number. [Annual return notice](https://www.stationeryprinting.tn.gov.in/extraordinary/2020/59_Ex_VI_1.pdf#page=1) · [GSTR-3B notice](https://www.stationeryprinting.tn.gov.in/extraordinary/2020/59_Ex_VI_1.pdf#page=2) · [Tamil Nadu Act](https://www.gstcouncil.gov.in/sites/default/files/2024-02/tamil-nadu-sgst.pdf#page=8)

**Lean** · `tamil_nadu_gst_recitals_print_the_central_act_number` compares the two printed identifiers with the state Act number. The Gazette images and state Act supply the readings.

### TQ02. A 2026 Goa award quotes a referral issued in 2002

The later recital in the 19 November 2026 Gazette identifies an order of 22 August 2002 under section 10(1)(d) of the Industrial Disputes Act, 1947. The award was delivered in 2026. The repeal date under the Industrial Relations Code, as specified by the 2026 amendment, was 21 November 2025. The earlier date describes the referral and the later dates describe the award and its publication. This supplies a historical explanation for the old authority appearing in the 2026 issue. [Award and quoted referral](https://goaprintingpress.gov.in/downloads/2627/2627-34-SII-OG.pdf#page=11) · [Industrial Relations Code amendment](https://egazette.gov.in/WriteReadData/2026/269764.pdf)

**Lean** · `goa_award_publication_follows_repeal_but_quoted_referral_precedes_it` compares the quoted referral date, repeal day and Gazette publication day. Those dates are inputs from the printed sources. Applying the savings provision to the underlying proceeding requires its own facts.

### TQ03. The January woven-sack amendment precedes the earlier commencement

For the checked woven-sack conformity order, the September 2025 amendment prescribed 6 January 2026 as the commencement of the principal order. The amendment published on 5 January 2026 substitutes 6 October 2026. Its own commencement is publication. Both dates matter when reading the order and the note listing earlier amendments. [Earlier January start](https://egazette.gov.in/WriteReadData/2025/265977.pdf#page=2) · [January amendment and October start](https://egazette.gov.in/WriteReadData/2026/269115.pdf#page=2)

**Lean** · `woven_sacks_extension_was_published_before_the_prior_start` orders the earlier commencement date, publication of the extension and the new commencement date. It assumes the two notices amend the same conformity order.

### TQ04. The Chennai cancellation uses the withdrawal provision

The 2026 Chennai Gazette invokes section 118(2) of the Tamil Nadu Urban Local Bodies Act to cancel an earlier notification in a one-time house-site regularization program. Section 118(2) permits the Government to notify withdrawal of the listed public property from municipal control. The later statutory instruction to obtain orders from the Director appears in subsection (5) through Act 25 of 2024. The provisions supply separate locators for the different actions. [Cancellation recital](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/137_Ex_II_2_2026.pdf#page=31) · [Principal Act, section 118](https://www.tnurbantree.tn.gov.in/wp-content/uploads/2023/07/Act-2023.pdf#page=90) · [Amendment to subsection (5)](https://www.stationeryprinting.tn.gov.in/extraordinary/2024/223_Ex_IV_2_2024.pdf#page=13)

**Lean** · `chennai_withdrawal_cancellation_uses_a_different_limb_from_director_approval` compares the cancellation's printed locator with the two subsection numbers. It assumes the statutory classification of the actions. Any title or occupancy claim calls for separate evidence.

### TQ05. Environmental delegation expressly reserves authority constitution and rulemaking

Section 23 of the Environment (Protection) Act permits notification-based delegation subject to specified conditions and limits. Its express exceptions are the power to constitute an authority under section 3(3) and the power to make rules under section 25. Directions under section 5 fall outside those two exceptions. The distinction matters when screening a Gazette instruction citing section 23 alongside a delegated power. [Section 23 and its exceptions](https://indiacode.gov.in/server/api/core/bitstreams/2eeec562-717d-4070-b70e-a91a4269c9ca/content#page=11)

**Lean** · `environment_act_reserves_authority_constitution_and_rules_from_delegation` checks the two listed exceptions and the directions category against the supplied exception list. The printed list is the premise. A direction still depends on the actual delegation and its terms.

### TQ06. The second 2008 excise notice prints subsection 35B(1B)

The searchable layer gives subsection (18) in G.S.R. 404(E). The companion notification's original image gives (1B). This is the notice concerning the 6/2007 table of committees. Section 35B(1B) authorizes the Board to constitute committees. The earlier review checked G.S.R. 403(E) on the preceding page. [G.S.R. 404(E) image](https://archive.org/download/in.gazette.e.2008.448/E_291_2008_001.pdf#page=3) · [Section 35B(1B)](https://indiacode.gov.in/server/api/core/bitstreams/ec305f13-0597-4ec8-b033-f8ca878b79cc/content#page=67)

**Lean** · `second_excise_committee_notice_matches_the_act_in_the_image` compares the printed and extracted locators with the legislative address. The image and the Act supply those premises.

### TQ07. Two Cooch Behar election notices print Act 48 of 1951

S.O. 248 on the first Gazette page prints Act 43 of 1951. S.O. 249, appointing bye-election dates under section 30, prints Act 48 of 1951. S.O. 250 repeats Act 48 while invoking section 56 for poll hours. The image shows distinct numbers in the three notices. The correct number of the Representation of the People Act, 1951 is 43. [Three notices in the Gazette](https://archive.org/download/in.gazette.e.1958.252/E-2102-1958-0025-95281.pdf#page=1) · [Principal Act identifier](https://www.legislative.gov.in/static/uploads/2025/07/bc1af8cb87510787b60a5801af2c36a8.pdf#page=8)

**Lean** · `two_cooch_behar_notices_print_an_act_number_different_from_the_first` checks the three image transcriptions and counts two departures from the principal Act's number. It assumes the scope of the selected three notices.

## Lotteries and special economic zones

### TQ08. Monthly lottery results carry a weekly recital

Twenty-two of the 583 Maharashtra draw-result notices have monthly headings and use the weekly draw formula. The 19 March 2026 issue, for example, identifies the Ganeshlaxmi Maghi Ganpati Monthly result in the heading and publication sentence. The intervening recital describes it as a Maharashtra State Weekly Lotteries Draw. Maharashtra's 2000 rules direct Gazette publication of draw results under rule 14. [March 2026 result p. 68](https://egazette.servantsofknowledge.in/details/in.gazette.maharashtra.2026-03-19.Ordinary_CENTRAL-SECTION_Part-1/pdf/#page=68), [original State rules p. 6](http://lottery.maharashtra.gov.in/Niyam-2000.pdf#page=6).

**Lean** · `monthly_draw_headings_and_recital_periods_differ` checks the count of 22 and the inequality of the monthly heading and weekly recital categories. The reviewed Gazette pages supply the counts and classifications.

### TQ09. Two lottery results vary the rules-notice citation

The 23 January 2025 issue cites MSL-1000/CR-127/LOTTERYs-3 dated 18 November 2000 in the Tejaswini result on p. 28. The Ganeshlaxmi Vijayee result on p. 131 gives MSL-1000/CR-127/LOTTERY-3 and 18 October with the year missing. The original Maharashtra Gazette gives 18 October 2000. The same Tejaswini scheme uses the standard number and full October date in the 21 May 2026 issue. The other 581 reviewed result notices give the standard full citation. [January 2025 Gazette p. 28](https://egazette.servantsofknowledge.in/details/in.gazette.maharashtra.2025-01-23.Ordinary_CENTRAL-SECTION_Part-1/pdf/#page=28), [January 2025 Gazette p. 131](https://egazette.servantsofknowledge.in/details/in.gazette.maharashtra.2025-01-23.Ordinary_CENTRAL-SECTION_Part-1/pdf/#page=131), [original State rules p. 1](http://lottery.maharashtra.gov.in/Niyam-2000.pdf#page=1), [May 2026 comparator p. 121](https://egazette.servantsofknowledge.in/details/in.gazette.maharashtra.2026-05-21.Ordinary_CENTRAL-SECTION_Part-1/pdf/#page=121).

**Lean** · `lottery_result_citation_variants_account_for_the_reviewed_draws` checks that 581 full citations and the two variants account for all 583 notices and that the printed Tejaswini date differs from the original rules date. The seven Gazette issues and the original rules supply those premises.

### TQ10. The bilingual semiconductor SEZ notice gives two customs dates

S.O. 6148(E) deems the Visakhapatnam semiconductor SEZ an inland container depot under SEZ Act section 53(2) and Customs Act section 7. Hindi p. 2 appoints 13 November 2026. English p. 4 appoints 10 November 2026. Both dates appear in the operative clauses. The masthead gives 11 November. In the separate establishment recital, Hindi p. 1 also calls the 2006 Rules an Act. English p. 3 identifies the Rules by title. [Gazette masthead and Hindi recital p. 1](https://egazette.gov.in/WriteReadData/2026/277885.pdf#page=1), [Hindi customs date p. 2](https://egazette.gov.in/WriteReadData/2026/277885.pdf#page=2), [English establishment recital p. 3](https://egazette.gov.in/WriteReadData/2026/277885.pdf#page=3), [English customs date p. 4](https://egazette.gov.in/WriteReadData/2026/277885.pdf#page=4).

**Lean** · `sez_customs_station_deeming_dates_differ_between_languages` orders the three transcribed dates. It places the masthead date between the English and Hindi operative dates and leaves their legal priority open.

### TQ11. The Fifth SEZ Amendment misdates its predecessor

The bilingual history note in G.S.R. 962(E) pairs G.S.R. 609(E) with 15 October 2026. G.S.R. 609(E), the Second Amendment, is dated 9 July 2026. The Third and Fourth Amendments dated 15 October are G.S.R. 893(E) and G.S.R. 895(E). The discrepancy lies in the history note below the Fifth Amendment's substitution of rule 24(2). [Fifth Amendment p. 2](https://egazette.gov.in/WriteReadData/2026/277588.pdf#page=2), [Second Amendment p. 2](https://egazette.gov.in/WriteReadData/2026/274331.pdf#page=2), [Third Amendment p. 2](https://egazette.gov.in/WriteReadData/2026/277277.pdf#page=2), [Fourth Amendment p. 3](https://egazette.gov.in/WriteReadData/2026/277245.pdf#page=3).

**Lean** · `sez_fifth_amendment_note_gives_the_wrong_date_for_609` compares the date printed for G.S.R. 609(E) with the date in that instrument and checks that 895 and 609 are distinct notification numbers. The three Gazette PDFs supply those values.

### TQ12. The Fourth SEZ Amendment leaves its history note unfinished

The printed English note in G.S.R. 895(E) leaves dots where the previous amendment's number and date would appear. G.S.R. 967(E) corrects the name of the Fund Management Regulations once and the Centres Authority name twice. The corrections are confined to those three locations on pp. 3–4 of the Fourth Amendment. [Fourth Amendment p. 4](https://egazette.gov.in/WriteReadData/2026/277245.pdf#page=4), [Corrigendum p. 2](https://egazette.gov.in/WriteReadData/2026/277681.pdf#page=2).

**Lean** · `fourth_sez_amendment_places_no_number_or_date_in_the_note` checks the recorded absence of both fields and the recorded scope of the corrigendum. The printed note and the three correction instructions supply those premises.

### TQ13. The indexed 2010 SEZ notices give the foreign trade Act a different Act number

S.O. 76(E) identifies offences under the Foreign Trade (Development and Regulation) Act, 1992, and S.O. 77(E) appoints the jurisdictional Development Commissioner as enforcement officer. In the Commerce Ministry’s indexed Gazette text both recitals pair the foreign trade title with Act 28 of 2005. The direct PDF download was unavailable during this pass, leaving the printed page comparison open. The foreign trade Act is Act 22 of 1992, and Act 28 of 2005 is the SEZ Act that supplies sections 21(1) and 21(2). [January 2010 Gazette pp. 1–2](https://www.commerce.gov.in/wp-content/uploads/2021/06/10-SEZ-Rules-amendment-dated-13-January-2010.pdf#page=1), [Foreign Trade Act p. 5](https://indiacode.gov.in/server/api/core/bitstreams/99caa88a-4758-4407-a675-590f4456e2d1/content#page=5), [original SEZ Act p. 1](https://www.sezindia.gov.in/sites/default/files/SEZAct2005.pdf#page=1).

**Lean** · `two_2010_sez_notices_pair_the_foreign_trade_title_with_the_sez_number` checks the transcribed identifier against both enacted Act numbers. It establishes the mismatch in the indexed reading. The transcribed identifier is a premise.

### TQ14. The Ilandhaikulam notice is dated in 2008

The corpus places S.O. 1057(E) on 30 April 2005, before the SEZ Act received assent on 23 June 2005. The Commerce Department's notice and its official catalogue give 30 April 2008. The notice also refers to the July 2007 project approval. The departmental date places the notice after enactment and the 2006 commencement of section 4. [Commerce notice p. 1](https://www.sezindia.gov.in/sites/default/files/notifications_for_establishment/files/SO1057ENotificationdated30thApril2008.pdf#page=1), [official zone catalogue](https://sezindia.gov.in/notifications-for-establishments/64), [original SEZ Act p. 1](https://www.sezindia.gov.in/sites/default/files/SEZAct2005.pdf#page=1).

**Lean** · `ilandhaikulam_notice_postdates_its_act_despite_the_snapshot_date` checks that the corpus date precedes enactment and that the department's notice date follows enactment. The corpus record, enacted Act and Commerce notice supply the three dates.

## Civil courts

### TQ15. The May 2022 Adilabad court notice ties establishment to the judge assuming charge

The 17 May 2022 Telangana Gazette record assigns the publication date as the in-force date. Under sections 10(1) and 11 of the Telangana Civil Courts Act, 1972, Adilabad Notification I ties establishment to the officer posted as District Judge assuming charge. Notification II ties the deemed establishment of the existing lower courts to the District Court’s establishment. The later Rangareddy order, G.O.Ms.No.73 of 1 June 2022, supersedes the May Rangareddy order and specifies 2 June 2022. [May Gazette p1](https://egazette.servantsofknowledge.in/details/in.gazette.telangana.2022-05-17.1674642198065/pdf/#page=1) · [Rangareddy order p4](https://tshc.gov.in/documents/admin_56_2022_06_02_14_34_42.pdf#page=4)

**Lean** · `telangana_may_court_volume_does_not_supply_the_later_start_day` checks that 17 May precedes 2 June and that the May notice specifies an officer-assumption trigger.

### TQ16. The Telangana pecuniary amendment order appoints 1 September 2024

G.O.Ms.No.74, published on 20 September 2024, exercises section 1(2) of the Telangana Civil Courts (Amendment) Act, 2024 and appoints 1 September 2024. The repository record uses 20 September as the in-force date. The High Court’s 30 September circular directs that original suits and proceedings instituted on or after 1 September and exceeding ₹10 lakh be transferred from Junior Civil Judges to Senior Civil Judges. [Gazette p1](https://egazette.servantsofknowledge.in/details/in.gazette.telangana.2024-09-20.1727333953422/pdf/#page=1) · [High Court circular p1](https://cdnbbsr.s3waas.gov.in/s3ec05ba304f3809ed31d0ad97b5a2b5df/uploads/2024/10/2024100447.pdf#page=1)

**Lean** · `telangana_commencement_order_appoints_a_day_before_the_snapshot_start` compares the appointed 1 September date with the 20 September date in the repository record.

### TQ17. The Cheriyal appellate notice points to the location column

The Cheriyal Judicial Notification II of 7 December 2024 tells readers to find the revenue mandals in column 3. Column 3 lists the seats of the courts. Column 4 contains the jurisdiction descriptions, including an entry of original jurisdiction for the Siddipet Senior Civil Judge under the appellate heading. The mismatch appears on the printed page. [Cheriyal judicial notice p3](https://egazette.servantsofknowledge.in/details/in.gazette.telangana.2024-12-07.1738043281916/pdf/#page=3)

**Lean** · `cheriyal_notice_points_to_the_location_column_for_territory` checks that the cited column number and the territory column number differ.

### TQ18. The Makthal appellate notice lists two courts at the same seat

Section 17(1)(iii) of the Telangana Civil Courts Act, 1972 routes Junior Civil Judge appeals to the District Court. Section 17(3) permits the High Court, with previous State sanction, to direct appeals to a Senior Civil Judge established at a place remote from the District Court seat. The Makthal Judicial Notification II cites subsection (3) and recites previous sanction, yet both court rows specify Narayanpet as the seat and list the same mandals. The table leaves the route from the Junior Civil Judge unclear. [Act p13](https://indiacode.gov.in/server/api/core/bitstreams/8d8637fb-c1ec-45b8-82f2-8cd0cfda3655/content#page=13) · [Act p14](https://indiacode.gov.in/server/api/core/bitstreams/8d8637fb-c1ec-45b8-82f2-8cd0cfda3655/content#page=14) · [Makthal judicial notice p5](https://egazette.servantsofknowledge.in/details/in.gazette.telangana.2024-12-07.1738043281916/pdf/#page=5)

**Lean** · `shared_court_seat_fails_the_different_seat_condition` checks the distinct-seat condition inherent in the statutory requirement for a remote seat. The printed Narayanpet locations supply the shared-seat premise.

### TQ19. The Khammam amendment prints June and July dates

Telangana Gazette Extraordinary No.127-A prints a 1 June 2022 masthead. The Khammam jurisdiction amendment on the same page identifies G.O.Ms.No.89 dated 7 July 2022. Its operative paragraph amends the original 17 May order under section 15(1) read with section 21. Both dates appear in the page image, and the reviewed sources leave their chronology unresolved. [Khammam Gazette p1](https://egazette.servantsofknowledge.in/details/in.gazette.telangana.2022-06-01.1674470102321/pdf/#page=1)

**Lean** · `khammam_printed_order_date_follows_the_gazette_masthead` checks that the printed 7 July order date follows the printed 1 June masthead date.

### TQ20. The November 2014 Jangaon notice predates the Telangana title adaptation

The 15 November 2014 Jangaon sitting notice cites section 21(1) of the Andhra Pradesh Civil Courts Act, 1972. Section 100 of the Andhra Pradesh Reorganisation Act, 2014 continued the territorial operation of existing laws, and section 101 supplied the adaptation power. Telangana’s G.O.Ms.No.17 was dated 6 December, published 8 December, and took effect 1 January 2015. The November citation therefore uses the title then applicable in Telangana. [Jangaon Gazette p1](https://archive.org/download/in.gazette.telangana.2014-11-15.1438748998710/1438748998710.pdf#page=1) · [Reorganisation Act p29](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_5_5_00058_201406_1517807327989&filename=201406.pdf&type=actfile#page=29) · [Adaptation Gazette p1](https://archive.org/download/in.gazette.telangana.2014-12-08.1439176341934/1439176341934.pdf#page=1)

**Lean** · `telangana_predecessor_title_can_precede_effective_adaptation` checks the order of the November Gazette date, the adaptation order date, and its January effective date.

### TQ21. The Jayankondam notice designates a specific court for Munsif appeals

The first proviso to section 13 of the Tamil Nadu Civil Courts Act, 1873 authorizes the High Court, with previous State sanction, to direct qualifying local appeals to a Subordinate Judge’s court. The High Court’s April 2017 notice names the District Munsif Court, Jayankondam as the originating court and the Subordinate Judge, Jayankondam as the appeal forum from the date that judge assumes charge. The text names a local forum within the Subordinate Court route in section 13-A, which Act 1 of 2004 inserted. [First proviso p7](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1873/1873TN3.pdf#page=7) · [Section 13-A amendment p21](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1873/1873TN3.pdf#page=21) · [Jayankondam Gazette p1](https://www.stationeryprinting.tn.gov.in/extraordinary/2017/105_Ex_II_2.pdf#page=1)

**Lean** · `jayankondam_munsif_notification_designates_the_subordinate_route` checks the published appeal destination against the two general court routes in section 13-A.

## Co-operative societies and panchayats

### TQ22. Assam exemption orders cite section 130A under the wrong Act title

Order COOP.38/2021/17 of 4 October 2021 cites “Section 130(A)” of the 2021 Amendment Act to exempt two societies from sections 39 and 41(2). This title appears in four first-recital rows and 17 additional-recital rows. Assam Act XVI of 2021 contains sections 1 and 2. Section 2 inserts section 130A into the 2007 principal Act, with deemed commencement on 25 March 2020. The similarly titled Assam Act LI of 2021 deletes section 6(3). A 6 April 2022 order supplies a control by citing the 2007 Act as amended. [October 2021 order](https://archive.org/download/in.gazette.assam_weekly.2021-11-24.47/47.pdf#page=9) · [Act XVI](https://prsindia.org/files/bills_acts/acts_states/assam/2012/Act4of2012Assam.pdf#page=67) · [Act LI](https://faolex.fao.org/docs/pdf/ind212065.pdf#page=2) · [April 2022 order](https://archive.org/download/in.gazette.assam_weekly.2022-05-18.20/20.pdf#page=10)

**Lean** · `assam_repeated_citation_assigns_a_principal_section_to_the_amending_act` checks that the recital’s locator equals the inserted principal section and falls outside the two enacted amendment sections. The section list comes from the scanned Act.

### TQ23. An Assam cancellation order names a different society in its operative clause

Order CGDG.6/2023/Pt-I/208 describes the inquiry into Sunrise Trading Cooperative Society Ltd., appoints its liquidator and directs its creditors to file claims. The intervening cancellation clause names Tripti Janajati Trading C.S. Ltd. with registration G.31/2020-2021. On the same page, order /202 names Tripti throughout and gives registration G.44/2018-19. Both orders print Act IV of 2013, the number of the amending Act. The principal Act is IV of 2012. The two names in order /208 leave creditors with conflicting directions about which registration the order cancelled. [Assam Gazette, printed p. 531](https://archive.org/download/in.gazette.assam_weekly.2026-06-17.24/24.pdf#page=5) · [Principal Act](https://prsindia.org/files/bills_acts/acts_states/assam/2012/Act4of2012Assam.pdf#page=2) · [Amending Act](https://indiacode.gov.in/server/api/core/bitstreams/fdab411b-bd07-431e-ba7f-ae25bb055d89/content#page=1)

**Lean** · `assam_liquidation_order_switches_the_named_society` compares the society named in the inquiry and liquidation passages with the society named in the cancellation clause, using the printed names in order /208.

### TQ24. Assam section 94 gives conflicting effective dates for a cancellation under appeal

The 2007 Act’s section 94(6) prints “Where an appeal is presented” and makes cancellation effective when the two-month period expires. Section 94(7) delays effectiveness on timely appeal until the State confirms the order and communicates its confirmation by registered post. Appeals timely under both provisions can trigger both directions. The repealed 1949 Act’s corresponding section 65(6) reads “Where no appeal is presented.” The Registrar’s consolidation through Act IV of 2013 carries the 2007 wording. The text of listed Assam Ordinance II of 2026 was unavailable for this check. [2007 Gazette, printed p. 415](https://prsindia.org/files/bills_acts/acts_states/assam/2012/Act4of2012Assam.pdf#page=48) · [1949 Act, printed p. 288](https://indiacode.gov.in/server/api/core/bitstreams/55be0751-3e5a-44e1-b03d-13146464e126/content#page=20) · [Registrar consolidation](https://rcs.assam.gov.in/sites/default/files/swf_utility_folder/departments/rcsa_lipl_in_oid_3/menu/document/Assam%20Co-ooperative%20Societies%20Act%202007.pdf#page=47) · [Ordinance listing](https://legislative.assam.gov.in/documents-detail/the-assam-co-operative-societies-amendment-ordinance-2026-assam-ordinance-noii-of)

**Lean** · `assam_two_subsections_conflict_for_a_timely_unconfirmed_appeal` evaluates the two printed conditions for an appeal timely under both provisions, after the period has expired and before State confirmation has been communicated.

### TQ25. Punjab invokes the general-election provision to direct a bye-election

Punjab order P.A.9/94/S.209/2020/5834, gazetted 7 February 2020, invokes section 209(1) to direct Gram Panchayat member bye-elections by 30 April. Section 209(1) lets the State Government direct a general election. Section 22 addresses casual vacancies. Section 56(1) of the Punjab State Election Commission Act gives the Election Commission the vacancy-election notification and deadline. The State’s June 2018 general-election notice uses section 209(1) for the election type that provision names. [February 2020 order, printed p. 225](https://archive.org/download/in.gazette.punjab.2020-02-07.2981455/2981455.pdf#page=1) · [Section 209](https://indiacode.gov.in/server/api/core/bitstreams/baa4ec8d-0a36-4d2f-ab3e-3cc9937f9688/content#page=95) · [Section 22](https://indiacode.gov.in/server/api/core/bitstreams/baa4ec8d-0a36-4d2f-ab3e-3cc9937f9688/content#page=16) · [Election Commission Act section 56](https://indiacode.gov.in/server/api/core/bitstreams/45b479bb-d0d7-49f2-85aa-491dc53384b9/content#page=34) · [June 2018 order](https://archive.org/download/in.gazette.punjab.2018-06-26.2430107/2430107.pdf#page=3)

**Lean** · `punjab_bye_election_order_cites_the_general_election_limb` compares the election type expressly named by the order with the type expressly named by section 209(1).

### TQ26. Punjab’s final reservation rule repeats the punctuation it directs officials to replace

The draft G.S.R. 32 published 1 May 2026 proposed replacing the full stop at the end of rule 6 with a colon before adding a proviso. The two archived copies of the draft are byte-identical. Final G.S.R. 33 published and commenced 11 May. Its printed rule 2 directs replacing a full stop with a full stop and separately adds the proviso for rebuilding the roster when reorganisation affects at least ten percent of Zila Parishads. [Draft, PDF p. 2](https://archive.org/download/in.gazette.punjabdsa.2026-05-01.91028/91028.pdf#page=2) · [Final, printed p. 389](https://archive.org/download/in.gazette.punjabdsa.2026-05-11.91172/91172.pdf#page=2)

**Lean** · `punjab_final_punctuation_replacement_is_a_no_op` checks that the final’s two printed signs match and that the draft’s differ. It records the final’s explicit addition of the proviso as a separate premise.

### TQ27. Punjab’s house-register provision retains the earlier secretary title

Punjab Act 18 of 2026 took effect on 20 November and assigns records duties to the Panchayat Development Secretary in new section 26. The specific house-number register duties in section 43(4) still name the Panchayat Secretary. The January 2026 cadre order assigns the merged officers’ earlier duties to the new cadre, and the November Act preserves existing terms for Panchayat Secretaries who decline to merge. The surviving statutory title matters when identifying the officer responsible for updating and transmitting the registers. [2014 insertion of section 43(4)](https://prsindia.org/files/bills_acts/acts_states/punjab/1994/1994PB9.pdf#page=153) · [January cadre order](https://archive.org/download/in.gazette.punjabdsa.2026-01-23.90170/90170.pdf#page=2) · [November 2026 Act](https://archive.org/download/in.gazette.punjabdsa.2026-11-20.93031/93031.pdf#page=3)

**Lean** · `punjab_house_register_provision_names_the_earlier_officer` compares the express officer names in section 43(4) and the new section 26 records clause. The transition provisions supply context for continuing duties.

### TQ28. Punjab’s 2018 Sarpanch rule referred to a rule for other local offices

Final G.S.R. 85 of 13 November 2018 directed that the first Sarpanch reservation use rules 3 and 5. Rule 3 concerns Sarpanches. Rule 5 reserves Chairmen and Vice-Chairmen offices of Panchayat Samitis and Zila Parishads for women. The September 2024 amendment substituted rule 6A and dropped the reference to rule 5. [November 2018 Gazette, printed p. 2250](https://archive.org/download/in.gazette.punjab.2018-11-13.2554764/2554764.pdf#page=3) · [Rule 5](https://upload.indiacode.nic.in/showfile?actid=AC_PB_82_958_00001_00001_1550136310956&filename=the_punjab_reservation_for_the_offices_of_sarpanches_of_gram_panchayats_and_chairmen_and_vice-chairmen_of_panchayat_samitis_and_zila_parishads_rules%2C_1994.pdf&type=rule#page=2) · [September 2024 replacement, printed p. 596](https://www.indiacode.nic.in/bitstream/123456789/20767/1/3197_l.s_ord_19-9-2024.pdf#page=18)

**Lean** · `punjab_2018_sarpanch_rule_cited_a_different_body_rule_until_replacement` checks that the 2018 list includes rule 5. The replacement text supplies the premise that the 2024 rule omits that locator.

## Reproduction and remaining coverage

The [original and expanded scan commands](GAZETTE-RECITAL-COVERAGE-AUDIT.md#reproduction-and-remaining-coverage) produce the starting CSV inventories. To rebuild the inputs for this batch, subtract the earlier reviewed ledgers with the new queue utility. Use the earlier `authority-resolutions.csv` ledgers for the first queue. Use the earlier full `reviewed-occurrences.csv` replay for the later queue. The utility preserves first-recital multiplicity and retains each later occurrence's offset, so an earlier match in a file cannot consume a different later occurrence.

```sh
python vulnerabilities/tools/rebuild_gazette_queue.py first \
  first-recital-repro/authority.csv previous-first-queue.csv prior-first-ledgers/*.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  later-recital-repro/additional-authority.csv previous-later-queue.csv \
  earlier-later-review/reviewed-occurrences.csv

python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first-queue.csv documents vulnerabilities/data/two-queue-gazette-authority first-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later-queue.csv documents vulnerabilities/data/two-queue-later-gazette-authority later-review

lean -DwarningAsError=true vulnerabilities/lean/IndiaTwoQueueGazetteAuthorities.lean
```

Save the sources under their manifest filenames and extract their page text to adjacent UTF-8 files with `--- PDF N ---` markers. Use the cited images for visual readings. The Assam amending Gazette page 67 requires a visually verified text transcription because the scan lacks a text layer for that page. The source registers preserve the original-file checksums. The 28 new proofs check particular comparisons given the stated readings and assumptions. [Lean proofs](lean/IndiaTwoQueueGazetteAuthorities.lean)

The Global Law replay reproduced 7,030 candidates across 102,255 pinned records and passed all 29 upstream tests. The original cross-Act and enabling-authority outputs reproduced byte for byte, as did the full-text later-recital scan. The original queue now has 10,852 of 19,334 entries checked and 8,482 open. The separate out-of-index later queue has 10,273 of 14,630 occurrences checked and 4,357 open. These counts concern explicit recognized recitals in the pinned corpus. Additional sources and other kinds of legislative defects remain in scope for the continuing audit.

AI assisted with screening, source review, drafting and formalization.
