# Karnataka land authority audit

This review through 10 December 2026 documents 20 findings and checks on Karnataka land administration. It checks all 412 previously unindexed citation rows in the selected cohort. The ledger records 381 ordinary address matches, 25 restored section suffixes, five printed title discrepancies and one title corrected against a Gazette image. It covers four Acts and preserves each original citation. [Citation ledger](data/karnataka-land-authority/authority-resolutions.csv) · [Parent addresses](data/karnataka-land-authority/parent-addresses.csv) · [Lean proofs](lean/IndiaKarnatakaLandAuthorities.lean)

## Habitations and revenue boundaries

### KL01. Four habitation Gazettes name the Revenue Act with the Reforms Act’s year

Fifteen English recital occurrences in four issues invoke section 38A of the Karnataka Land Revenue Act, 1961. The habitation provision is section 38A of the Karnataka Land Reforms Act, 1961, Act 10 of 1962. Other original notices give that title and number. The apparent duplicate R in one Reforms Act title in the extracted corpus is absent from the corresponding Gazette image. [November 18 issue](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2022-11-18.4926/pdf/#page=16) · [November 25 issue](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2022-11-25.4953/pdf/#page=34) · [December 9 issue](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2022-12-09.5005/pdf/#page=5) · [January 27 issue](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2023-01-27.5213/pdf/#page=33) · [Correctly printed reference](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2023-12-21.6611/pdf/#page=10) · [Section 38A](https://indiacode.gov.in/server/api/core/bitstreams/e7401747-d4f8-4e60-a453-0d4fc1dc2065/content#page=44)

**Lean** · `four_habitation_gazettes_name_the_wrong_parent_act` checks the four-issue count and compares the transcribed Act names. The text and image checks establish the source readings.

### KL02. Twenty-five citations use a bracketed suffix in section 38A

All 25 original Gazettes in this group print section 38(A) and describe declarations of unrecorded habitations. The initial extractor stopped at 38. Their letter suffix identifies section 38A of the Reforms Act. [2022 Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2022-12-03.4981/pdf/#page=71) · [2026 Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-05-15.10332/pdf/#page=1) · [Section 38A](https://indiacode.gov.in/server/api/core/bitstreams/e7401747-d4f8-4e60-a453-0d4fc1dc2065/content#page=44) · [Complete wording checklist](data/karnataka-land-authority/checked-anchors.csv)

**Lean** · `twenty_five_bracketed_labels_retain_the_section38a_suffix` checks the count and the suffix letter in the verified list.

### KL03. Section 38A uses a different application clock from section 38

Section 38(1)(b) prints the fixed date of 31 March 1983 for applying under its dwelling-house procedure. Section 38A conditions the unrecorded-habitation procedure on the stated residence and notification facts. Its application period runs for one year from the Deputy Commissioner’s notification. The 2016 amendment commencement mentioned in section 38A is a residence test. [Section 38](https://indiacode.gov.in/server/api/core/bitstreams/e7401747-d4f8-4e60-a453-0d4fc1dc2065/content#page=43) · [Section 38A](https://indiacode.gov.in/server/api/core/bitstreams/e7401747-d4f8-4e60-a453-0d4fc1dc2065/content#page=44)

**Lean** · `section38a_uses_a_notice_relative_application_clock` distinguishes the fixed and notice-relative clocks. It assumes the statutory readings and leaves eligibility or any applicable extension open.

### KL04. The Ramanagara notice uses the district naming provision

The May 2025 Gazette renames Ramanagara district to Bengaluru South using section 4(4A). That subsection carries references to the renamed area across other laws and instruments unless expressly provided otherwise. Section 4(4) supplies the separate authority to alter limits. [Renaming Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2025-05-26.301/pdf/#page=1) · [Sections 4(4) and 4(4A)](https://indiacode.gov.in/server/api/core/bitstreams/2b21d735-b27e-477e-ba6c-e088ba22c07f/content#page=35)

**Lean** · `the_renaming_notice_uses_the_separate_naming_power` checks the two statutory addresses and the transcribed district names.

### KL05. The Solur final recital gives the alteration section for prior publication

The September 2025 draft cites section 6 for publication and objections. The October final recital says the draft was published as required by section 4. The same final notice invokes section 4(4) for the alteration itself. Section 6 governs the prior notice procedure. [Draft](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2025-09-09.548/pdf/#page=1) · [Final notification](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2025-10-27.670/pdf/#page=1) · [Section 6](https://indiacode.gov.in/server/api/core/bitstreams/2b21d735-b27e-477e-ba6c-e088ba22c07f/content#page=35) · [Objections provision](https://indiacode.gov.in/server/api/core/bitstreams/2b21d735-b27e-477e-ba6c-e088ba22c07f/content#page=36)

**Lean** · `the_solur_final_recital_repeats_the_operative_section_for_publication` compares the operative and procedural section numbers. It leaves the legal effect of the recital discrepancy open.

### KL06. The Arakera final notice appears before the advertised objection period expires

The draft says the proposal will be considered after 30 days from Gazette publication. The final notification records that the draft was made available on 2 December 2025 and is itself dated and published on 31 December. The elapsed interval is 29 days. Section 6 addresses prior publication and consideration of objections. The reproduced Land Revenue Rules give one month as the minimum under rule 4(2). The timing comparison uses the dates and undertaking printed in these two notices. [Draft and advertised period](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2025-12-02.776/pdf/#page=1) · [Final notice and dates](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2025-12-31.9639/pdf/#page=1) · [Section 6 objection wording](https://indiacode.gov.in/server/api/core/bitstreams/2b21d735-b27e-477e-ba6c-e088ba22c07f/content#page=36) · [Rule 4(2) reprint](https://courtkutchehry-s3.s3.ap-south-1.amazonaws.com/bare_acts/karnataka-land-revenue-rules%2C-1966.pdf#page=8)

**Lean** · `the_arakera_final_notice_precedes_the_advertised_period` checks the elapsed days against the advertised period. It leaves any applicable exception or separate procedural record open.

### KL07. The name in row 3 changes between Arakera’s draft and final schedules

The draft schedule lists Basasapur. The final schedule lists Basapur in the same position. Each schedule has six entries moving from Arakera taluk to Devadurga taluk. The comparison establishes the spelling change and leaves the cadastral identity of the village open. [Draft schedule](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2025-12-02.776/pdf/#page=2) · [Final schedule](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2025-12-31.9639/pdf/#page=2)

**Lean** · `arakera_row_three_changes_spelling_between_draft_and_final` compares the two transcribed row labels.

### KL08. Six verified issues recur under multiple catalogue records

Six groups of originals are byte-identical within each group. The 16 records concern the 2023 land-grant draft, the Ramanagara renaming, the Solur draft and final notices, the 2025 land-revenue rules draft and the Arakera draft. The citation ledger preserves every source path. Matching hashes establish the shared copies. [One example](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2023-05-19.189/pdf/#page=1) · [Same issue under another entry](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2023-05-19.189/pdf/#page=1) · [Source fingerprints](data/karnataka-land-authority/sources.csv)

**Lean** · `sixteen_catalogue_records_give_six_verified_copy_groups` checks the group sizes and total. Byte equality is verified separately.

## Conversion and the amendment sequence

### KL09. The commencement notice uses a different short title for Act 02 of 2023

Section 1(1) gives Act 02 of 2023 the short title Karnataka Land Revenue (Second Amendment) Act, 2022. The January 2026 commencement notice gives the same Act number and calls it the Karnataka Land Revenue (Amendment) Act, 2023. Act 25 of 2023 has that latter short title and is the subject of the adjoining appointment. [Act 02 short title](https://indiacode.gov.in/server/api/core/bitstreams/2b21d735-b27e-477e-ba6c-e088ba22c07f/content#page=124) · [Act 02 appointment](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-01-21.9797/pdf/#page=1) · [Act 25 appointment](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-01-21.9797/pdf/#page=2)

**Lean** · `the_act02_appointment_matches_the_act_number_and_changes_the_short_title` compares the transcribed identifiers and short titles.

### KL10. Both appointments name a date before their Gazette publication

The two notices dated 6 January 2026 appear in the Gazette of 21 January. They each appoint 23 December 2025 as the commencement date, for Act 02 and Act 25 of 2023 respectively. The date comparison concerns the appointed day and the date the notices were published. [Gazette date and first appointment](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-01-21.9797/pdf/#page=1) · [Second appointment](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-01-21.9797/pdf/#page=2)

**Lean** · `both_appointments_name_a_date_before_the_gazette_issue` compares the appointed days with each other and with the publication day. It does not decide the legal effect of appointing an earlier date.

### KL11. The industrial proviso and the appointed clause substitution overlap

Act 56 of 2025 took effect in September and directs insertion of a third proviso in section 95(2)(ii) for qualifying new industries. The replacement clause in the 2023 Gazette for Act 25 ends after its second proviso. The later notice appoints 23 December 2025 for that substitution. The final rules give an application and payment procedure for the industrial category. The texts require reconciliation to read the clause after both changes. [Act 56 commencement](https://indiacode.gov.in/server/api/core/bitstreams/2b21d735-b27e-477e-ba6c-e088ba22c07f/content#page=142) · [Industrial proviso](https://indiacode.gov.in/server/api/core/bitstreams/2b21d735-b27e-477e-ba6c-e088ba22c07f/content#page=143) · [Act 25 replacement](https://kla.kar.nic.in/council/Replies/unstarred/18122024/usq1137%2818122024%29.pdf#page=4) · [End of the replacement clause](https://kla.kar.nic.in/council/Replies/unstarred/18122024/usq1137%2818122024%29.pdf#page=5) · [Appointed date](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-01-21.9797/pdf/#page=2)

**Lean** · `the_industry_insertion_precedes_the_appointed_clause_substitution` checks the order of the dates and the location of the third proviso relative to the 2023 print. It leaves the combined legal reading open.

### KL12. Section 96(1) retains a reference to omitted section 95(5)

Act 02 omits section 95(3) through (6). Section 96(1) still refers to the period in section 95(5). Act 41 of 2026 changes subsection 96(4), where it drops a similar timing limb. The separate wording in subsection (1) remains in the reviewed text. [Omission and section 96 amendments](https://indiacode.gov.in/server/api/core/bitstreams/2b21d735-b27e-477e-ba6c-e088ba22c07f/content#page=126) · [Retained subsection (1) reference](https://indiacode.gov.in/server/api/core/bitstreams/2b21d735-b27e-477e-ba6c-e088ba22c07f/content#page=78) · [Subsection (4) amendment](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11227/pdf/#page=2)

**Lean** · `the_section96_one_clock_points_to_an_omitted_subsection` tests the retained reference against the omitted subsection list. It leaves the consequences for particular proceedings open.

### KL13. Final rule 106D makes the day-30 outcome provisional

Draft rule 106D(2)(d) describes a deemed system-generated conversion order if no decision is made in 30 days. The final rule makes that outcome provisional approval with an automatic payment demand. Final rule 106D(2)(e) links the digitally signed order to valid payment of the demand. [Draft](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2025-09-17.9154/pdf/#page=17) · [Final rule](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2025-12-23.9616/pdf/#page=22)

**Lean** · `a_day_thirty_draft_order_differs_from_unpaid_final_provisional_approval` compares the literal day-30 clauses in an example with no decision and no payment. It assumes the other application conditions and leaves the effect of the draft’s separate payment wording open.

### KL14. The four-hectare exemption threshold has a Bengaluru exception

The final rule 38-D(2-A) lets the Deputy Commissioner approve or reject proposals up to four hectares. Its proviso sends all such proposals from Bengaluru Urban and Bengaluru Rural to the Government for the High Power Committee, as well as proposals exceeding four hectares in other districts. The preceding edition labels the comparable text as a draft. [Draft status](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-01-12.9740/pdf/#page=1) · [Final routes and threshold](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_d.2026-02-05.9875/pdf/#page=3)

**Lean** · `four_hectares_can_take_two_paths_under_rule38d` checks the referral rule at the four-hectare boundary and for a larger proposal. It assumes the other referral conditions are met.

## The 2026 amendment and prescribed-officer order

### KL15. The English section 96(4) substitution omits a connector

Act 41 removes the earlier section 95(5) timing limb from section 96(4). Its English replacement places “prescribed officer” directly before “in contravention,” where the previous text separated alternative grounds. The Kannada replacement also drops the timing limb. The English and Kannada quotations replace differently bounded spans of the old text. [English substitution instruction](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11227/pdf/#page=2) · [English replacement](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11227/pdf/#page=3) · [Kannada continuation](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11227/pdf/#page=6)

**Lean** · `the_section96_four_replacement_drops_the_connector_and_clock_limb` checks the presence and absence of the transcribed connector and clock reference. It leaves interpretation of the amended sentence open.

### KL16. The section 195(2) proviso identifies different individual recipients

The English proviso added by Act 41 allows the State Government to assign work by order to an officer, a group of officers or a committee on the stated terms. The authoritative Kannada text uses “ಯಾರೇ ವ್ಯಕ್ತಿಗೆ” for the individual recipient, which reads as “to any person.” The qualifier concerns the classes identified by the two texts. [English text](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11227/pdf/#page=3) · [Authoritative Kannada text](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11227/pdf/#page=6)

**Lean** · `the_two_prints_of_the_section195_proviso_name_different_individual_classes` compares the two recorded individual-recipient classes. It does not establish a power to assign a particular person under either text.

### KL17. The officer order uses inclusive and strict cutoff dates

Clause 4 uses an inclusive 7 April 2025 cutoff for rural B Khata entries and a strictly earlier registered-deed test for the specified rural property without Khata. In urban areas the inclusive 10 September 2024 date applies to existing B Khata, while the alternative refers to otherwise eligible properties that existed before that date. Each route has further conditions. [Clause 4 cutoff wording](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-09.11270/pdf/#page=4)

**Lean** · `both_khata_cutoffs_distinguish_inclusive_and_strict_date_readings` checks the date tests exactly at each cutoff. The model assumes the relevant kind of record and leaves the remaining eligibility requirements open.

### KL18. The officer order has an area cap and a finite endpoint

The 9 September English Gazette starts the order on Gazette publication. It provides for a maximum plot area of 1,000 square metres and names 31 December 2027 as the end of the powers it confers. The 24 September ordinary Gazette carries the Kannada printing with the same endpoint. The print dates are recorded separately from the order’s commencement wording. [English order and commencement](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-09.11270/pdf/#page=3) · [Area and endpoint](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-09.11270/pdf/#page=4) · [Kannada printing](https://archive.org/download/in.gazette.karnataka_d.2026-09-24.12399/12399.pdf#page=39) · [Kannada endpoint](https://archive.org/download/in.gazette.karnataka_d.2026-09-24.12399/12399.pdf#page=42)

**Lean** · `the_officer_order_has_a_finite_cap_and_two_print_dates` checks the size boundary and orders the two publication dates and the endpoint. It leaves the commencement effect of the later printing open.

### KL19. The sale-penalty exception depends on scheme regularisation

The proviso added to section 192-A table item (5) by Act 56 of 2025 requires regularisation by the Government through a special scheme. Act 41 of 2026 inserts section 197(2)(pp) for rules on identifying and prosecuting section 192-A offences. The new procedural grant and the proviso specify different acts by government. [Scheme proviso](https://indiacode.gov.in/server/api/core/bitstreams/2b21d735-b27e-477e-ba6c-e088ba22c07f/content#page=144) · [Procedural rulemaking grant](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-09-04.11227/pdf/#page=3)

**Lean** · `the_new_rulemaking_head_alone_does_not_satisfy_the_scheme_exception` checks a modeled case with the rulemaking head enacted and no scheme regularisation. It assumes the proviso is read according to its stated condition and leaves particular schemes open.

### KL20. The Special Court rules use the Land Grabbing Act’s correct identifier

The Act uses the short-title year 2011 and the enactment identifier Act 38 of 2014. The March 2026 Special Court appointment rules name the 2011 Act, give the 2014 identifier and invoke its section 18(1). The short-title and Act-number years refer to the same enactment. [Act identifier](https://prsindia.org/files/bills_acts/acts_states/karnataka/2014/2014Karnataka38.pdf#page=2) · [Rulemaking power](https://prsindia.org/files/bills_acts/acts_states/karnataka/2014/2014Karnataka38.pdf#page=8) · [Final rules](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-03-09.10028/pdf/#page=1)

**Lean** · `the_land_grabbing_short_title_and_act_identifier_have_different_years` compares the transcribed years and checks the enabling section number.

## Verification and reproduction

The ledger uses 92 selected pages across 60 listed PDF copies with 50 distinct SHA-256 hashes. It includes 108 wording checks and 11 parent section or subsection entries. The duplicate groups were compared byte for byte, and the title and Kannada wording findings were checked against the page images. The cross-Act and Global Law replays reproduced 7,030 flags across 102,255 pinned records, 1,162 cross-Act candidates and 202 enabling-authority flags. All 29 detector tests passed. All 20 new Lean theorems have no axiom dependencies and each rejected a tested change. [Source register](data/karnataka-land-authority/sources.csv) · [Wording checklist](data/karnataka-land-authority/checked-anchors.csv)

Nine authority passes have checked 7,078 of the original 19,334 previously unindexed citations. The queue retains 12,256. These counts measure address review in the pinned material. Publications beyond the inventories and unreviewed amendments remain beyond that coverage. [Expanded scope](EXPANDED-AUDIT.md)

Use the cross-Act output for India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. Save the manifest’s PDFs and their UTF-8 page text using `--- PDF N ---` markers.

```sh
python3 vulnerabilities/tools/scan_karnataka_land_authority.py \
  /path/to/cross-act-output/authority.csv /path/to/documents \
  vulnerabilities/data/karnataka-land-authority /path/to/results

lean -DwarningAsError=true vulnerabilities/lean/IndiaKarnatakaLandAuthorities.lean
```
