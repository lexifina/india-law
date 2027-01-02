# Territorial powers and Gazette citations

This pass checks 120 first-recital citations and 49 later occurrences against identified Act and Gazette editions. The incoming queues use India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. The source review runs through 11 December 2026. An address match establishes where the provision appears in the cited edition. A Gazette's territorial scope, effective date and any subsequent amendments may require further checks. [First-recital ledger](data/territorial-powers-citations/authority-resolutions.csv) · [Later-recital totals](data/territorial-powers-later-citations/review-totals.csv) · [Lean proofs](lean/IndiaTerritorialPowers.lean)

## Haryana municipal powers and the duration of enforcement stays

### TP01. Two property-tax notices pair one Act's title with another Act's number

The September and November 2018 notices amend the same 2013 property-tax notification. Both cite sections 69 and 84(1) of the “Haryana Municipal Corporation Act, 1973” beside the identifier 24 of 1973. Haryana Act 24 of 1973 is the Haryana Municipal Act, whose section 84(1) gives the State Government a tax exemption power. The Haryana Municipal Corporation Act is Act 16 of 1994 and contains its exemption power in section 149(1). The cited title can direct readers away from the identified parent Act. [September 2018 property-tax notice](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2018-09-28.Extra-Ordinary_No-2-3-2018-R-II/pdf/#page=2) · [November 2018 property-tax notice](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2018-11-16.Ordinary_No-14-5-2017-3C-II/pdf/#page=1) · [Municipal Act exemption power](https://ulbharyana.gov.in/Website/DynamicUploadContent/CONTENTFILES/9f0fd4e3-a1ce-4f90-94f8-3de6e59a9f59.pdf#page=68) · [Distinct Municipal Corporation Act and number](https://indiacode.gov.in/server/api/core/bitstreams/d0f2ee69-b3a3-40ae-aa1e-f409aeec7967/content#page=1) · [Corporation Act exemption power](https://indiacode.gov.in/server/api/core/bitstreams/d0f2ee69-b3a3-40ae-aa1e-f409aeec7967/content#page=89)

**Lean** · `haryana_tax_notices_give_the_municipal_act_number_with_the_corporation_title` checks both recorded Act-number pairs and the shared title words. It compares the cited exemption section with the addresses in the two Acts. The Gazette and Act readings supply those inputs.

### TP02. The industrial enforcement stay has no fixed endpoint in section 5A

Haryana Act 26 of 2025 inserts section 5A into the Haryana Civic Amenities Act. Its text ties the suspension of punitive action already initiated to the interval from submission of a qualifying portal application until the Government makes a final decision. Section 5A supplies a court exception and gives no fixed decision period. Where the exception is inapplicable, delay in deciding the application can extend the statutory suspension. The source check concerns the text of section 5A and leaves any deadline under another rule or court order open. [Section 5A stay and end point](https://prsindia.org/files/bills_acts/acts_states/haryana/2016/2016HR14.pdf#page=13)

**Lean** · `the_industrial_stay_has_no_fixed_endpoint_in_the_undecided_case` checks that for every number of days after submission, the modeled stay lasts if punitive action had been initiated, the application was submitted, neither court condition applies and no final decision has been made. The absence of a final decision is a premise of the example.

### TP03. A case can fall within the court exception by referral or pendency

Section 5A excepts cases already forwarded to a court or pending before one. The separate section 4(2) uses the same two conditions for its suspension of earlier notices and restoration orders in declared areas. Section 5A ties its own stay to the application described in that section. The two provisions have distinct triggers and both require attention to the procedural status of the case. [Industrial stay court exception](https://prsindia.org/files/bills_acts/acts_states/haryana/2016/2016HR14.pdf#page=13) · [Separate municipal declaration and earlier stay](https://prsindia.org/files/bills_acts/acts_states/haryana/2016/2016HR14.pdf#page=11)

**Lean** · `either_court_condition_excludes_the_modeled_industrial_stay` checks two examples in which the application remains undecided. One is forwarded to a court and the other is pending before a court. Each condition independently defeats the section 5A stay in the model. The proof takes the two alternative conditions from the Gazette.

### TP04. A January 2026 catalogue entry changes the year printed in its reference number

The 14 January 2026 issue prints 09/06/2025-4CII in both language versions. The pinned record lists 09/06/2026-4CII as the notification number. Another notification in the same issue prints 09/05/2026-4CII. The publication year and the year in the reference number are distinct fields. [January 2026 masthead and Hindi reference](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-01-14.Extra-Ordinary_09-06-2026-4CII/pdf/#page=1) · [English reference](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-01-14.Extra-Ordinary_09-06-2026-4CII/pdf/#page=19) · [Distinct number in the same issue](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-01-14.Extra-Ordinary_9-05-2026-4CII/pdf/#page=4) · [Pinned catalogue record](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/states/haryana/gazette/2026/01/14/haryana-extra-ordinary-09-06-2026-4cii.md)

**Lean** · `both_haryana_language_pages_disagree_with_the_catalogue_number` compares the verified printed strings with the pinned metadata string. It checks the agreement between the Hindi and English pages and their difference from the metadata.

## Territorial and transitional checks

### TP05. Odisha's older planning law ceases to apply within the constituted authority's jurisdiction

Section 128(1) of the Odisha Development Authorities Act, 1982 ties cessation of the older planning Act to constitution of the Authority and limits cessation to the area under its jurisdiction. Section 128(2)(b) separately continues earlier actions within its terms until supersession, subject to consistency with the Act. The date and geographic area both matter when assessing a citation to the 1956 short-title Act. [Constitution and territorial limit](https://indiacode.gov.in/server/api/core/bitstreams/bf4e90d6-f86a-4a64-a380-e266cc0cd111/content#page=40) · [Saving of consistent actions until superseded](https://indiacode.gov.in/server/api/core/bitstreams/bf4e90d6-f86a-4a64-a380-e266cc0cd111/content#page=40)

**Lean** · `odisha_planning_cessation_requires_constitution_and_territorial_scope` checks three scenarios using the two conditions in section 128(1). It takes constitution and jurisdiction as inputs and leaves the status of any earlier individual action to the saving provision.

### TP06. Telangana's market Act gives separate powers to constitute a committee and direct it

Section 4(1) provides for constituting market committees. Section 4(3)(a) and (b) directs those committees to establish markets as the State Government specifies. A Venkateshwarapally issue uses both addresses in separate parts, one constituting the committee and the other directing it to establish markets. [Appointment of a committee](https://indiacode.gov.in/server/api/core/bitstreams/597b5eb5-f64d-43dc-92ad-3b0143cd3d89/content#page=12) · [Direction to establish markets](https://indiacode.gov.in/server/api/core/bitstreams/597b5eb5-f64d-43dc-92ad-3b0143cd3d89/content#page=13) · [March 2023 Gazette in the pinned corpus](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/states/telangana/gazette/2023/03/06/telangana-1690884971262.md)

**Lean** · `telangana_constituting_a_committee_and_directing_it_use_distinct_powers` compares the statutory functions read from subsections (1) and (3).

### TP07. Two June 2021 homoeopathy schedule notices precede the July repeal

Section 13(2) of the Homoeopathy Central Council Act, 1973 provided the earlier route for amending its Second Schedule. The regulator's schedule records S.O. 2618(E) and S.O. 2619(E) on 29 June 2021. S.O. 2693(E) brought section 58 of the replacement Act into force on 5 July 2021. The separate S.O. 2695(E) repealed the earlier Act effective that same day. The replacement Act's 2020 title year alone gives an earlier date than the actual repeal. [Earlier recognition schedule power](https://nch.org.in/upload/cchhccact.pdf#page=8) · [Regulator's schedule and June notification dates](https://nch.org.in/upload/2ndScheduleupto2.7.2021.pdf#page=36) · [Commencement of repeal provision](https://nch.org.in/upload/228113.pdf#page=4) · [Separate repeal notification](https://nch.org.in/upload/228113.pdf#page=6)

**Lean** · `june_homoeopathy_schedule_notices_precede_the_separate_july_repeal` orders the transcribed June and July dates and compares the two July notification numbers.

## Previously verified citations

The later-recital ledger links eleven additional occurrences to the four habitation Gazettes previously checked against the Karnataka Land Reforms Act. It also links two occurrences in a duplicate pinned English record of the 5 February 2025 Karnataka building bye-laws to the existing section 325 finding. Both source paths are retained in the replay. [Habitations finding and proof](KARNATAKA-LAND-AUTHORITY-AUDIT.md#kl01-four-habitation-gazettes-name-the-revenue-act-with-the-reforms-acts-year) · [Building bye-laws finding and proof](STATE-EDITION-AUTHORITY-AUDIT.md#se13-two-karnataka-building-bye-law-issues-cite-a-numbered-subsection-absent-from-the-printed-fire-provision) · [Occurrence-level dispositions](data/territorial-powers-later-citations/manual-review.csv)

The Assam planning address checks use an earlier edition to locate sections 9 and 10 and the opening marker of section 10(1). Assam's 1994 amendment replaces the wording of subsection (1) and adds subsection (3). A citation to section 10 can therefore reach a later provision's publication procedure. The Act text and procedural steps applicable to an individual plan depend on the edition at the relevant date. [Amendment as published](https://www.indiacode.nic.in/bitstream/123456789/5379/1/the_assam_town_and_country_planning_%28amendment%29_act%2C_1994._0_recognized.pdf#page=2)

## Reproduction and pending coverage

Rebuild the incoming queues using the [source-variant review](SOURCE-VARIANT-AUTHORITY-AUDIT.md#reproduction-and-pending-coverage). Download the PDFs in the source register and supply adjacent UTF-8 page text marked `--- PDF N ---`. The manual ledger records Gazette pages for specific corrections and findings. [Source register](data/territorial-powers-citations/sources.csv) · [Checked page wording](data/territorial-powers-citations/source-checklist.csv)

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first.csv documents vulnerabilities/data/territorial-powers-citations first-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later.csv documents vulnerabilities/data/territorial-powers-later-citations later-review

python vulnerabilities/tools/rebuild_gazette_queue.py first \
  previous-first.csv remaining-first.csv first-review/authority-resolutions.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  previous-later.csv remaining-later.csv later-review/reviewed-occurrences.csv

lean -DwarningAsError=true vulnerabilities/lean/IndiaTerritorialPowers.lean
```

The first-recital queue has 15,935 of 19,334 citations checked and 3,399 open. The later-recital queue has 13,259 of 14,630 occurrences checked and 1,371 open. These figures measure the queues from the pinned corpus and the identified editions. The Lean models use the cited factual assumptions.

AI assisted with screening, research, drafting and formalization.
