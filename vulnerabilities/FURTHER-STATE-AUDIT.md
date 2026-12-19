# Further state and territory audit

This pass continues the [four-state text audit](STATE-TEXT-AUDIT.md) across the remaining direct India Code collections that reported no structured section records. It also scans the original PDFs recovered for the previous pass and checks selected newer Gazette texts. The [17 new Lean theorems](lean/IndiaStateTextContinuation.lean) check addresses, subject labels, dates and inequalities transcribed from the cited sources. The formal results use those transcriptions as inputs. Each finding describes the statutory wording and any relevant amendment, savings provision or limitation on its application.

## Arunachal Pradesh

### Municipal Corporation Act, 2019, section 239

The heading and text of section 239 point to section 240 when describing streets laid out contrary to the Corporation's orders. Section 240 concerns notices to carry out work on existing private streets and the recovery of the cost of work done in default. The layout sanction and restriction on making a street contrary to the Corporation's orders appear in section 238. The corresponding Delhi provisions place this reference in section 314 and point it to the layout provision in section 313. `arunachal_street_demolition_reference_points_to_maintenance` checks the subjects associated with the printed reference and the layout provision. [State Gazette, sections 238–239](https://ulb.arunachal.gov.in/pdf/acts/Municipal%20Act%202019_compressed_compressed.pdf#page=61) · [Section 240](https://ulb.arunachal.gov.in/pdf/acts/Municipal%20Act%202019_compressed_compressed.pdf#page=62) · [Delhi Act, sections 313–314](https://upload.indiacode.nic.in/showfile?actid=AC_DL_64_788_00006_00006_1592991819290&filename=a1957-66.pdf&type=actfile#page=95)

### Municipal Corporation Act, 2019, section 245(3)

The exception to section 245(1) points to section 238(1)(c), which lists the proposed level, direction and width of streets in a layout application. Section 250(1)(c) addresses temporary street erections. The corresponding exception in the Delhi Act points to its temporary-erections clause, section 325(1)(c). `arunachal_street_erection_exception_points_to_layout_details` checks the two distinct subjects and the printed address. The independent permission requirement in section 250 still applies according to its terms. [State Gazette, section 238](https://ulb.arunachal.gov.in/pdf/acts/Municipal%20Act%202019_compressed_compressed.pdf#page=61) · [Section 245](https://ulb.arunachal.gov.in/pdf/acts/Municipal%20Act%202019_compressed_compressed.pdf#page=63) · [Section 250](https://ulb.arunachal.gov.in/pdf/acts/Municipal%20Act%202019_compressed_compressed.pdf#page=64) · [Delhi Act, section 320](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_5_5_00028_195766_1517807321857&filename=a1957-66.pdf&type=actfile#page=110) · [Delhi Act, section 325](https://www.indiacode.nic.in/bitstream/123456789/1410/1/a1957-66.pdf#page=111)

## Goa

### Shops and Establishments Act, 2025, original section 40

The original compensation provision used a conjunctive reference to sections 6 and 7. The ordinary headcount rules in sections 1(3), 6 and 7 placed registration at twenty or more workers and intimation below twenty. `goa_original_compensation_condition_has_no_common_headcount` proves that no headcount satisfies both original conditions at once. The original text commenced on 16 November 2026. The 20 November amendment extended the replacement compensation text to every establishment and named the Code on Social Security, 2020 in its body. The theorem holds the printed thresholds fixed. Section 4 permits targeted extensions by notification, and a court could read the conjunction as referring collectively to both categories. [Original sections 1, 6 and 7](https://goaprintingpress.gov.in/downloads/2526/2526-26-SI-EOG-3.pdf#page=5) · [Original section 40](https://goaprintingpress.gov.in/downloads/2526/2526-26-SI-EOG-3.pdf#page=11) · [Parent Act commencement](https://goaprintingpress.gov.in/downloads/2627/2627-33-SI-EOG-3.pdf#page=2) · [2026 replacement, item 4(Q)](https://egazette.servantsofknowledge.in/details/in.goa.egaz.2627-25.SI/2627-25-SI-EOG-1/pdf/#page=11) · [Amendment commencement](https://goaprintingpress.gov.in/downloads/2627/2627-34-SI-EOG-1.pdf#page=1)

### Shops and Establishments Act, 2025, section 6(5)

The late renewal fee is triggered by expiry of the period specified in subsection (3). That subsection concerns deemed **initial registration** after the period in subsection (2). Subsection (4) gives the deadline for applying to renew a certificate. `goa_renewal_late_fee_points_to_initial_registration` checks the two subjects against the printed subsection number. The 2026 amendment contains a separate instruction about section 6, discussed below. [Goa Gazette, section 6](https://goaprintingpress.gov.in/downloads/2526/2526-26-SI-EOG-3.pdf#page=5)

### Ease of Doing Business Act, 2026, schedule item 4(E)

The amendment directs the omission of “Clause (i)” in section 6 of the Shops and Establishments Act. The printed section has numbered subsections and lettered clauses (a)–(e) in subsection (1). `goa_registration_omission_has_no_literal_target` proves that the printed inventory lacks the specified label and contains a numbered subsection (1). The status of the registration requirement depends on how the omission direction is construed. [Original section 6](https://goaprintingpress.gov.in/downloads/2526/2526-26-SI-EOG-3.pdf#page=5) · [Omission instruction, item 4(E)](https://egazette.servantsofknowledge.in/details/in.goa.egaz.2627-25.SI/2627-25-SI-EOG-1/pdf/#page=10)

### Ease of Doing Business Act, 2026, schedule item 4(Q)

The replacement section 40 retains the Employees' Compensation Act, 1923 in its heading. Its operative sentence applies the compensation provisions of the Code on Social Security, 2020. By the time the Shops Act commenced, section 164 of the Union code had repealed the 1923 Act. `goa_replaced_compensation_heading_keeps_the_older_act` checks the two identifiers and the dated sequence. The operative sentence expressly names the Code. [Replacement section 40](https://egazette.servantsofknowledge.in/details/in.goa.egaz.2627-25.SI/2627-25-SI-EOG-1/pdf/#page=11) · [Code on Social Security, section 164](https://www.indiacode.nic.in/bitstream/123456789/16823/1/a2020-36.pdf) · [S.O. 5319(E)](https://www.labour.gov.in/static/uploads/2025/12/b602569a9cd014c49d91472b6a22b24c.pdf#page=2) · [Corrigendum](https://egazette.gov.in/WriteReadData/2025/268694.pdf#page=2)

### Shops and Establishments Rules, 2026, rule 4

The Act and rules started on 16 November. The then-current section 7 covered establishments with fewer than twenty workers. Rule 4 prescribed the commencement-intimation form for establishments with fewer than ten employees. The amendment that brought section 7 to the lower threshold started on 20 November. `goa_intimation_rules_started_before_the_statutory_threshold_changed` checks the chronology and shows that a headcount from ten to nineteen is in the original statutory band and outside the rule's band. The comparison assumes a headcount that is the same under the two descriptions. It concerns the general thresholds, with transitional registrations and specific orders subject to their own terms. [Act, section 7](https://goaprintingpress.gov.in/downloads/2526/2526-26-SI-EOG-3.pdf#page=5) · [Rules 1 and 4](https://goaprintingpress.gov.in/downloads/2627/2627-33-SI-EOG-2.pdf#page=2) · [Parent Act commencement](https://goaprintingpress.gov.in/downloads/2627/2627-33-SI-EOG-3.pdf#page=2) · [Amended section 7](https://egazette.servantsofknowledge.in/details/in.goa.egaz.2627-25.SI/2627-25-SI-EOG-1/pdf/#page=10) · [Amendment commencement](https://goaprintingpress.gov.in/downloads/2627/2627-34-SI-EOG-1.pdf#page=1)

### Hoardings Act, 2025, Schedules II and III

Schedule II uses the Aircraft Act, 1934 to identify the authority for an aviation clearance. Schedule III also names the Indian Penal Code, 1860 among the laws relevant to prohibited displays. Both Acts had been repealed by the time Goa published this Act on 24 October 2025. `goa_hoarding_schedules_name_two_codes_already_repealed` checks those dates and both named instruments. The aviation repealer preserves compatible clearances and subordinate instruments. Schedule III's wording separately refers to applicable prohibitions. The hoardings Act provides for appointed commencement. [Goa Gazette, Schedule II, A(ii)(5)](https://goaprintingpress.gov.in/downloads/2526/2526-30-SI-EOG-1.pdf#page=17) · [Schedule III item (t)](https://goaprintingpress.gov.in/downloads/2526/2526-30-SI-EOG-1.pdf#page=20) · [Aviation repeal provision](https://upload.indiacode.nic.in/view-casepdf?id=AC_CEN_36_0_000010_202416_1738131525716&type=act#page=18) · [Aviation commencement](https://egazette.gov.in/WriteReadData/2024/259757.pdf#page=2) · [Penal Code repeal](https://www.indiacode.nic.in/bitstream/123456789/20062/1/a2023-45.pdf#page=108)

### Hoardings Act, 2025, section 13(i)

The exemption for displays mandated or permitted by Parliament's legislation names the Defence of India Act, 1962. That Act expired on 10 July 1968 under its emergency-duration clause. `goa_hoardings_exemption_names_the_expired_emergency_act` checks the named instrument and the time between expiry and publication. The Defence Act expressly saves specified past matters. The Goa exemption separately reaches displays authorized by other parliamentary legislation. [Goa Gazette, section 13](https://goaprintingpress.gov.in/downloads/2526/2526-30-SI-EOG-1.pdf#page=9) · [Defence of India Act, section 1(3)](https://www.indiacode.nic.in/SpentActFileOpenServlet?sfilename=A1962-51.pdf#page=3) · [Official account of expiry](https://thc.nic.in/Central%20Governmental%20Acts/Enemy%20Property%20Act%2C%201968.pdf#page=3)

## Andhra Pradesh

### Inland Waterways Authority Act, 2023, section 28

The acquisition provision offers the Land Acquisition Act, 1894 as a named route alongside the 2013 replacement. The older Act had been repealed on 1 January 2014, more than nine years before publication of the Andhra Pradesh Act. `andhra_waterways_acquisition_lists_a_repealed_act` checks the two named Acts and the chronology. Section 28 also supplies a general corresponding-law route and refers to negotiation. Savings and the construction of an incorporated reference require separate assessment. [Andhra Pradesh Gazette, section 28](https://prsindia.org/files/bills_acts/acts_states/andhra-pradesh/2023/Act18of2023AP.pdf#page=16) · [Union repeal provision](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_18_43_00003_201330_1517807327433&filename=a2013-30.pdf&type=actfile#page=46) · [Supreme Court recording the repeal date](https://api.sci.gov.in/supremecourt/2018/14699/14699_2018_13_1501_31116_Judgement_10-Nov-2021.pdf#page=3)

### Inland Waterways Authority Act, 2023, section 29

The jurisdiction limits name the Major Port Trusts Act, 1963 and the Inland Vessels Act, 1917, repealed respectively on 3 November 2021 and 7 June 2022. Section 29 also names the Indian Ports Act, 1908, which was still in force at publication and was repealed on 1 April 2026. `andhra_waterways_savings_name_two_acts_repealed_before_enactment` checks which of the three were already repealed when the Andhra Pradesh Act was published. Each Union successor includes savings. Section 85 of the 2025 Ports Act also protects continuing offices and provides for construction of documents referring to the old Act. [Andhra Pradesh Gazette, section 29](https://prsindia.org/files/bills_acts/acts_states/andhra-pradesh/2023/Act18of2023AP.pdf#page=16) · [Major Port Authorities commencement and repeal](https://www.ipa.nic.in/WriteReadData/Links/Gazette%20Notification%20MPA%20Act%202021%2C%20Date%20of%20effect%20and%20its%20Rulesa0a58632-131c-44f6-9022-f6f49e8cfe0d.pdf#page=1) · [Inland Vessels repeal and commencement](https://www.indiacode.nic.in/bitstream/123456789/17048/1/aA2021-24.pdf#page=47) · [Ports repeal and savings](https://www.indiacode.nic.in/bitstream/123456789/22358/1/a2025-27.pdf#page=28) · [Ports commencement](https://shipmin.gov.in/sites/default/files/Indian%20Ports%20Act%2C%202025%20shall%20come%20into%20force.pdf#page=1)

## Karnataka

### Land Reforms Act, 1961, Schedule I Part B

The land-equivalence formula specifies B-class and C-class rates for values above and below eight annas. Neither band explicitly assigns a multiplier at exactly eight annas. Section 2(35A) expressly includes that value in the A-class base unit, which supplies an answer for that class. `karnataka_land_equivalence_bands_leave_fifty_paise_outside_both` checks the two strict comparisons and the inclusive A-class definition. The proof concerns the printed rates and assumes the statutory equivalence of eight annas and fifty paise. It leaves the construction of the formula for an actual holding to the applicable law. [India Code, section 2(35A)](https://indiacode.gov.in/server/api/core/bitstreams/e7401747-d4f8-4e60-a453-0d4fc1dc2065/content#page=32) · [Schedule I Part B](https://indiacode.gov.in/server/api/core/bitstreams/e7401747-d4f8-4e60-a453-0d4fc1dc2065/content#page=93)

### Industrial Areas Development Act, 1966, section 26

Section 26 distinguishes premises and tenancies of the Board from premises let to the Board by reference to the Karnataka Rent Control Act, 1961. The Karnataka Rent Act, 1999 repealed that Act when its repeal provision commenced on 31 December 2001. `karnataka_board_tenancy_exclusion_names_the_repealed_act` checks the printed Act identity and the repeal date. Section 70(3) of the replacement expressly applies the Karnataka General Clauses Act's reference-construction and subordinate-instrument provisions. [Industrial Areas Act, section 26](https://www.indiacode.nic.in/bitstream/123456789/7148/1/18%20of%201966%20%28E%29.pdf#page=11) · [Rent Act, section 70](https://www.indiacode.nic.in/bitstream/123456789/7810/1/34_of_2001_%28e%29.pdf#page=53) · [Commencement notice](https://www.indiacode.nic.in/bitstream/123456789/7810/1/34_of_2001_%28e%29.pdf#page=57)

## Assam

### Tea Plantations Provident Fund Scheme Act, 1955, section 10(1)

The original wording cites section 230 of the Indian Companies Act, 1913. Assam Act IX of 1976 replaced that address with section 530 of the Companies Act, 1956. The Assam fund's published consolidation still prints the 1956 address, although that Act was repealed on 30 January 2019. `assam_tea_fund_priority_points_to_the_repealed_1956_act` checks the original and substituted locators and the repeal chronology. Section 10(2) supplies a separate first-charge rule. Company winding-up and insolvency priority also depend on the applicable Union statutes and savings. [Assam fund, section 10 and amendment notes](https://atppf.nic.in/pfscheme.html) · [1976 amendment, section 4](https://indiacode.gov.in/server/api/core/bitstreams/13ce1787-9aca-43a0-8a71-5bc577123171/content#page=3) · [Companies Act repeal notice](https://www.mca.gov.in/Ministry/pdf/NotificationSection465_31012019.pdf)

### Tea Plantations Provident Fund Scheme Act, 1955, section 7AA(1)

The Gazette that inserted the section identifies the Code of Criminal Procedure, 1973 in its cognizability provision. The fund's website prints the 1898 Code in the same provision while attributing it to the 1976 amendment. The 1973 Code was itself repealed on 1 July 2024. `assam_tea_cognizability_texts_name_different_former_codes` checks the two printed years and the later repeal date. Construction of the special provision involves the replacement code's savings and territorial application. [1976 Gazette, amendment section 3](https://indiacode.gov.in/server/api/core/bitstreams/13ce1787-9aca-43a0-8a71-5bc577123171/content#page=3) · [Fund's published section 7AA](https://atppf.nic.in/pfscheme.html) · [Replacement code and commencement](https://www.indiacode.nic.in/bitstream/123456789/20335/1/a2023-46.pdf#page=16)

### Assam Backward Classes Commission and Tea Fund public-servant provisions

Section 16 of the Backward Classes Commission Act, 1993 and section 9(3) of the Tea Plantations Provident Fund Scheme Act, 1955 deem the specified officials public servants by reference to section 21 of the Indian Penal Code, 1860. The Code was repealed on 1 July 2024 and the Bharatiya Nyaya Sanhita, 2023 defines public servant in section 2(28). `assam_commission_and_tea_inspectors_name_the_former_definition` checks the two addresses, the replacement address and the repeal date. This recurring reference is counted once. Construction of the references and savings remains a legal question. [Commission Act, section 16](https://www.indiacode.nic.in/bitstream/123456789/14785/1/the_assam_backward_classes_commission_act%2C_1993._0.pdf#page=6) · [Tea Fund Act, section 9(3)](https://prsindia.org/files/bills_acts/acts_states/assam/1955/1955Assam10.pdf#page=4) · [New definition](https://www.indiacode.nic.in/handle/123456789/20062) · [Repeal](https://www.indiacode.nic.in/bitstream/123456789/20062/1/a2023-45.pdf#page=108)

## Manipur

### Unified Trade, Shop and Establishment Licensing Act, 2026, Schedule III Part B

The annual-turnover table prints serial number 4 for both the Medium and Large categories. The two rows have different turnover bands, which Part D uses to assign different fees. `manipur_turnover_schedule_repeats_row_four` verifies that the printed row number alone identifies two categories. Part C and Part D supply rates by category name. [Manipur Gazette, Schedule III Part B](https://egazettemanipur.mn.gov.in/OPENFILE1.aspx?ID=224%2FEG%2F2026-27%2F25-09-2026+%28E.G.%29+&etype=SPECIAL#page=13) · [Part D](https://egazettemanipur.mn.gov.in/OPENFILE1.aspx?ID=224%2FEG%2F2026-27%2F25-09-2026+%28E.G.%29+&etype=SPECIAL#page=14)

## Source review and coverage

India Code's copy of the Bharatiya Nagarik Suraksha Sanhita in Goa lists the application and guidelines provisions in its arrangement as sections 289 and 291. Page 103's actual printed headings are sections 290 and 292. The Union criminal-law primer confirms 289–291. The discrepancy accounts for several flags from the Goa edition. Its underlying Union provisions must be checked using the enacted Union numbering. The published Bihar University of Health Sciences Act separately defines the old Medical Council and the National Medical Commission. The old name's appearance in its definition list alone establishes little about the operative jurisdiction of either body. [Goa copy, arrangement](https://indiacode.gov.in/server/api/core/bitstreams/ea9f4460-c2a4-4b17-a806-34221f5512c8/content#page=9) · [Goa copy, body](https://indiacode.gov.in/server/api/core/bitstreams/ea9f4460-c2a4-4b17-a806-34221f5512c8/content#page=103) · [Ministry comparison table](https://bprd.mha.gov.in/uploads/pdf/Primar%20on%20New%20Criminal%20Laws.pdf#page=123) · [Bihar Act](https://indiacode.gov.in/server/api/core/bitstreams/dba29dfa-78e1-4bc1-9441-be997f5e04df/content)

A repeated label flagged in the West Bengal State Council of Higher Education Act came from OCR. The Gazette image prints clause (xxi) for educationists and clause (xxii) for the scientist. The amended text in the Bihar Jan Vishwas Act also shows why substitution wording needs review. The schedule quotes the former Code of Criminal Procedure while identifying words to be replaced. [West Bengal Gazette image, section 4](https://indiacode.gov.in/server/api/core/bitstreams/e08d2460-c0b9-4eb0-a576-ae28c93c094a/content#page=5) · [Bihar Gazette, replacement provision](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/303_2_2026.pdf#page=24) · [Selected 2026 Gazette sources](data/state-text-continuation/recent-gazettes.csv)

The PDF recovery pass retrieved original PDFs for 82 records that lacked usable text in the previous four-state screen. It read 308 pages, including 298 using local OCR. It indexed 60 provisional sections and generated 20 review flags. For example, the Assam Health Infrastructure and Services Development Fund Act explicitly numbers section 7(1) on its Gazette page. The candidate pointing to a missing subsection came from extraction. [Recovery manifest](data/state-text-continuation/recovered-pdfs-sources.csv) · [PDF analysis](data/state-text-continuation/recovered-pdfs-analysis.csv) · [PDF candidate flags](data/state-text-continuation/recovered-pdfs-flags.csv) · [Assam Gazette, page 3](https://indiacode.gov.in/server/api/core/bitstreams/dc31f906-fcf9-4aa9-8132-7228ad2d3a38/content#page=3)

The [catalogue inventory](data/state-text-continuation/catalogues.csv) covers all 3,138 records in the 13 additional direct collections identified by the structured-section inventory. The [item manifest](data/state-text-continuation/sources.csv) records 2,949 screened companion texts representing 2,886 distinct hashes. The remaining records comprise 134 records whose bundle metadata listed no original PDF and 55 that returned unusable companion text.

| Jurisdiction | Catalogue items | Companion texts screened | Provisional section bodies |
| --- | ---: | ---: | ---: |
| Andhra Pradesh | 256 | 256 | 6,701 |
| Arunachal Pradesh | 149 | 137 | 2,515 |
| Bihar | 334 | 332 | 3,269 |
| Chhattisgarh | 523 | 403 | 4,815 |
| Dadra and Nagar Haveli and Daman and Diu | 228 | 224 | 5,285 |
| Goa | 184 | 183 | 5,659 |
| Ladakh | 64 | 63 | 1,243 |
| Lakshadweep | 3 | 0 | 0 |
| Manipur | 224 | 182 | 972 |
| Mizoram | 114 | 114 | 207 |
| Sikkim | 126 | 124 | 842 |
| Tripura | 131 | 129 | 2,917 |
| West Bengal | 802 | 802 | 11,561 |
| Total | 3,138 | 2,949 | 45,986 |

The scan reused the current-text checks in the [Global Law methodology](https://github.com/lexifina/global-law/tree/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts). The upstream section-key reader recognised 45,985 of the provisional section bodies for numbered-reference checks. The [additional repeal register](data/state-text-continuation/repeal-supplement.csv) supplies Gazette dates for the three port and vessel statutes, the Karnataka Rent Control Act and two state repeals. The [analysis](data/state-text-continuation/analysis.csv) gives the provisional indexing status per source. Some publisher records are amending instruments, older editions or translated drafts.

| Candidate check | Rows |
| --- | ---: |
| Repeated labels | 13,922 |
| Repealed Act title and year | 1,075 |
| Referenced subdivision missing from the extraction | 240 |
| Express same-Act address absent from the index | 96 |
| Older criminal codes in recent documents | 2 |
| Lapsed dates and limits | 41 |
| Publisher notes | 27 |
| Repealed or omitted provisions | 3 |
| Penalty references | 5 |
| Old currency expressions | 49 |
| Total | 15,460 |

The [candidate ledger](data/state-text-continuation/flags.csv) uses line ranges in the retained companion bytes. A candidate needs examination in the citing text and its target before it can establish a drafting defect. Coverage remains open for Gazette notices, subordinate legislation, regional-language text, scans lacking searchable companions, and editions outside these catalogues.

## Reproduce the text audit

Run from the directory containing `vulnerabilities` and the pinned Global Law checkout described in [the expanded audit](EXPANDED-AUDIT.md#reproduce). The manifest pins the companion bytes by SHA-256. `--collection SLUG=UUID` can also select an Act collection cached with `fetch_india_code.py`.

```sh
data=vulnerabilities/data/state-text-continuation
python3 vulnerabilities/tools/fetch_state_act_text.py checkpoint-replay \
  --manifest "$data/sources.csv"
python3 vulnerabilities/tools/scan_state_act_text.py checkpoint-replay/sources.csv \
  checkpoint-replay/text vulnerabilities/tools global-law/vulnerabilities/scripts \
  checkpoint-replay/screen --as-of 2026-12-08 \
  --repeal-register vulnerabilities/data/continuation/repeal-register.csv \
  --repeal-register vulnerabilities/data/pdf-audit/repeal-supplement.csv \
  --repeal-register vulnerabilities/data/state-text-audit/repeal-supplement.csv \
  --repeal-register "$data/repeal-supplement.csv"
cmp checkpoint-replay/screen/analysis.csv "$data/analysis.csv"
cmp checkpoint-replay/screen/flags.csv "$data/flags.csv"
```

## Reproduce the recovered PDF scan

Use the pinned environment from [the PDF audit](PDF-AUDIT.md#reproduction). OCR uses macOS PDFKit and Vision.

```sh
data=vulnerabilities/data/state-text-continuation
mkdir -p pdf-recovery
python3 vulnerabilities/tools/fetch_pdf_sources.py "$data/recovered-pdfs-sources.csv" pdf-recovery/downloads
swiftc vulnerabilities/tools/ocr_pages.swift -o pdf-recovery/ocr-pages
python3 vulnerabilities/tools/scan_publisher_pdfs.py "$data/recovered-pdfs-sources.csv" \
  pdf-recovery/downloads vulnerabilities/tools global-law/vulnerabilities/scripts \
  pdf-recovery/screen --as-of 2026-12-08 --ocr-tool pdf-recovery/ocr-pages \
  --repeal-register vulnerabilities/data/continuation/repeal-register.csv \
  --repeal-register vulnerabilities/data/pdf-audit/repeal-supplement.csv \
  --repeal-register vulnerabilities/data/state-text-audit/repeal-supplement.csv
cmp pdf-recovery/screen/analysis.csv "$data/recovered-pdfs-analysis.csv"
cmp pdf-recovery/screen/flags.csv "$data/recovered-pdfs-flags.csv"
```

## Verify the Lean statements

Run the proof file with Lean 4.35.0.

```sh
india_proofs="$PWD/vulnerabilities/lean"
(
  cd global-law/lean-proofs
  lake build +LegalProofs.History &&
    lake env lean -DwarningAsError=true "$india_proofs/IndiaStateTextContinuation.lean"
)
```
