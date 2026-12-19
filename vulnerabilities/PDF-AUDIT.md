# Audit of legislation published as PDFs

India Code’s Nagaland collection listed 246 Acts and returned no structured section records in the [national screen](CONTINUING-AUDIT.md#india-code-coverage). This pass reads the PDFs linked by the state publisher and compares flagged passages with official Gazettes, parallel statutes and court records. The [Lean module](lean/IndiaPdfAudit.lean) checks dates, addresses and short passages transcribed from those sources.

## Findings

### Nagaland Flood Plain Zoning Act, 2025, sections 17(1) and 23

The valuation provision refers to section 23 of the Land Acquisition Act, 1894. The payment provision refers to sections 31 through 35 of that same Act. Section 114 of the 2013 acquisition Act repealed the 1894 Act when the replacement took effect on 1 January 2014. `flood_compensation_citations_name_the_repealed_act` checks both printed Act identifiers against the repeal history at the date of the 2025 Gazette. The Flood Plain Zoning Act requires a separate commencement notification. The construction of an incorporated provision and the operation of any savings are questions of law. [State Gazette, sections 17 and 23](https://nagaland.gov.in/storage/actRules/NSTFcr5heOyQp8uUHMxiNj4SXDpqQfXTBMsAc97q.pdf#page=7) · [2013 Act, section 114](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_18_43_00003_201330_1517807327433&type=actfile&filename=a2013-30.pdf#page=46) · [Commencement of the 2013 Act](https://www.indiacode.nic.in/indiacode/handle/123456789/2121?view_type=browse)

### Nagaland Flood Plain Zoning Act, 2025, omissions in the compensation clauses

Section 17(1) prints “not exceeding between” where the Central Water Commission’s model and the Rajasthan and Uttarakhand Acts specify a difference between two valuations. Section 23 has the fragment “award under sub-application” where the Uttarakhand provision identifies the award made under section 18(2) and states how an application under section 20 affects payment. The printed Nagaland section 18(2) is the one that confers the award power. `flood_compensation_clauses_omit_model_text` checks the missing term and award locator. The omissions are visible on the Gazette pages. [State Gazette, section 17](https://nagaland.gov.in/storage/actRules/NSTFcr5heOyQp8uUHMxiNj4SXDpqQfXTBMsAc97q.pdf#page=7) · [Section 23](https://nagaland.gov.in/storage/actRules/NSTFcr5heOyQp8uUHMxiNj4SXDpqQfXTBMsAc97q.pdf#page=8) · [Central Water Commission model](https://cwc.gov.in/sites/default/files/3-non-structural-aspects-flood-management-india.pdf#page=77) · [Uttarakhand text](https://www.greentribunal.gov.in/sites/default/files/news_updates/PART-IV%20OF%20AFFIDAVIT%20BY%20R-1%20CS%2C%20GOVT.%20OF%20UTTARAKHAND%20IN%20OA%20NO.%20417%20of%202022%20NIRANJAN%20BAGCHI%20VS%20STATE%20OF%20UTTARAKHAND.pdf#page=265)

### Nagaland Anatomy Act, 2024, sections 3(2) and 4(3)

Section 4(3) identifies the police officer by section 174 of the Code of Criminal Procedure, 1898. The state’s 1974 amendment had already replaced references to the 1898 Code in its Rules for Administration of Justice and Police with references to the 1973 Code. Section 3(2) also retains section 21 of the Indian Penal Code, which was still in force when the Anatomy Act was published on 15 June 2024. The Bharatiya Nyaya Sanhita repealed that Code on 1 July 2024 and provides a public-servant definition in section 2(28). `anatomy_act_prints_two_older_code_citations` checks the code identifiers and the timing of the public-servant reference. The Bharatiya Nagarik Suraksha Sanhita has a Nagaland-specific application clause. Local procedural rules and savings matter to the operation of the referral. [Official Gazette, sections 3 and 4](https://nagaland.gov.in/storage/actRules/B9X03g6NQOUjJuhKFTUSOcW10dl3aNGzTW0y3OVa.pdf#page=2) · [1974 Act, sections 3 and 8](https://nagaland.gov.in/storage/PostFiles/The-Rules-for-Administration-of-Justice-and-Police-in-Nagaland-%28Amendment%29-Act%2C-1974.pdf#page=2) · [BNS and commencement](https://www.indiacode.nic.in/indiacode/handle/123456789/20062) · [BNSS, section 1(2)](https://www.indiacode.nic.in/bitstream/123456789/21180/1/bharatiya_nagarik_suraksha_sanhita%2C_2023_1723877824_66c049c04ad7c_%281%29.pdf#page=16)

### Nagaland Municipality Disclosure Act, 2011, section 2

The published definition of municipality cites sections 8 and 20 of the Nagaland Municipal Act, 2001. The 2001 Act was repealed in March 2023. The replacement enacted in November 2023 uses the same section numbers to constitute Municipal and Town Councils. `disclosure_definition_keeps_the_former_act_name` checks the retained Act identifier and the matching section numbers. Section 24 of the state Interpretation and General Clauses Act supplies a default for references to re-enacted provisions unless a different intention appears. [Disclosure Act, section 2](https://www.indiacode.nic.in/bitstream/123456789/15160/1/the_nagaland_municipality_disclosure_act_2011.pdf#page=1) · [Repeal Gazette](https://nagaland.gov.in/storage/actRules/tUSc3gI9x2Oac7mxyMZZ3IpW1oc7e4nXPL63NOH8.pdf#page=1) · [Replacement Act](https://www.indiacode.nic.in/bitstream/123456789/19832/1/act_no.9_of_2023.pdf) · [Interpretation Act, section 24](https://nagaland.gov.in/storage/PostFiles/The-Nagaland-Interpretation-and-General-Clauses-Act%2C-1978.pdf#page=13)

### Nagaland municipal elections between the 2023 enactments

The 29 March 2023 Gazette repealed the 2001 Municipal Act at once and authorised continued administration of urban local bodies by administrators as notified until a new Act was enacted. On 17 April the Supreme Court treated the repeal as a breach of the undertaking concerning the election process. The replacement Act was passed, assented to and notified on 9 November. The Court recorded completion of the election process in its July 2024 order. `municipal_repeal_order_precedes_replacement_publication` checks where the April order falls between the two Gazette dates. [Repeal Act and transitional proviso](https://nagaland.gov.in/storage/actRules/tUSc3gI9x2Oac7mxyMZZ3IpW1oc7e4nXPL63NOH8.pdf#page=1) · [17 April 2023 order](https://api.sci.gov.in/supremecourt/2012/26940/26940_2012_2_8_43591_Order_17-Apr-2023.pdf#page=2) · [11 December 2023 order recording the new Act](https://api.sci.gov.in/supremecourt/2012/26940/26940_2012_2_29_49020_Order_11-Dec-2023.pdf#page=2) · [23 July 2024 order](https://api.sci.gov.in/supremecourt/2012/26940/26940_2012_4_9_53780_Order_23-Jul-2024.pdf)

### Nagaland Municipal Act, 2023, section 143(2)

The additional savings clause directs that sections 22 and 26 of the state Interpretation and General Clauses Act apply to the repeal of the 2001 Act. Section 22 addresses the effects of repeal. Section 26 addresses expiration after a period or contingency. `municipal_repeal_saving_also_cites_the_expiration_rule` checks those subjects against the references. The clause expressly applies both sections, and its effect can involve incorporation of the expiry protections into the repeal. [Municipal Act, section 143](https://nagaland.gov.in/storage/PostFiles/NL%20Municipal%20Act%202023.pdf#page=71) · [Interpretation Act, sections 22–26](https://nagaland.gov.in/storage/actRules/KAc3WTVHmW8r58qJZfCX9oFU2AEMsaldIRsaq4MG.pdf#page=7)

### Nagaland Weights and Measures (Enforcement) Act, 1968, section 44

The state provision on tolerable measurement errors is made subject to rules under Central Act 89 of 1956. Central Act 60 of 1976 repealed that Act. The Legal Metrology Act, 2009 in turn repealed the 1976 Act when the 2009 Act took effect on 1 April 2011. `weights_and_measures_tolerance_rule_names_superseded_act` checks the printed Act identifier against both successors. The repeal and re-enactment rules and the current metrology framework matter when construing the reference. [State Act, section 44](https://www.indiacode.nic.in/bitstream/123456789/11040/1/the_nagaland_weights_and_measures_enforcement_act_1968.pdf#page=14) · [Legislative Department repeal index](https://www.legislative.gov.in/static/uploads/2026/03/6120f2b30278c05b292d2d55dd1667c1.pdf#page=50) · [Legal Metrology Act, section 57](https://legalmetrology.nagaland.gov.in/documents/10/legalmetrology_act_2009.pdf#page=18) · [Commencement record](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2263113&lang=1&reg=3)

### Nagaland Agricultural Produce and Livestock Marketing Act, section 89(5)

Act 4 of 2020, published with a short title ending in 2017, says that section 115(4)–(8) of the Code of Criminal Procedure, 1973 applies to certain searches. Section 115 is unnumbered and concerns personal attendance. Section 100(4)–(8) contains the like-numbered search safeguards. `marketing_search_rule_cites_subsections_absent_from_section_115` checks the printed range against both provisions. The government later announced general rules under section 145. The state Act and the relevant territorial and transitional provisions govern the interaction with subsequent procedure law. [State Gazette, section 89(5)](https://nagaland.gov.in/storage/actRules/2rEd0DnieEqcqeuVPxNFeWluJ9ORPzGyEPD2pxsP.pdf#page=48) · [1973 Code, section 115](https://www.indiacode.nic.in/bitstream/123456789/21613/1/the_code_of_criminal_procedure%2C_1973.pdf#page=62) · [Section 100](https://www.indiacode.nic.in/bitstream/123456789/21613/1/the_code_of_criminal_procedure%2C_1973.pdf#page=55) · [Rules announcement](https://ipr.nagaland.gov.in/niis-news/agriculture-department-informs)

### Nagaland Medical Council Act, 2014, section 31(2)(e) and (g)

Section 12 provides fees and allowances for members of the Executive Committee. The specific rulemaking item in section 31(2)(e) excludes those members. Clause (g) refers staffing conditions to section 14(3), which addresses who acts during a temporary registrar vacancy. `medical_council_rulemaking_items_have_mismatched_scope` checks both differences. The Act separately gives the Government a general rulemaking power in section 31(1). [Act, section 12](https://nagaland.gov.in/storage/actRules/h4oOSdr87EFIOrtWDXK9g1SI9xoo1jklXi1AazRN.pdf#page=9) · [Section 14(3)](https://nagaland.gov.in/storage/actRules/h4oOSdr87EFIOrtWDXK9g1SI9xoo1jklXi1AazRN.pdf#page=10) · [Section 31](https://nagaland.gov.in/storage/actRules/h4oOSdr87EFIOrtWDXK9g1SI9xoo1jklXi1AazRN.pdf#page=19)

### Nagaland Medical Council Act, 2014, section 14(1) and Medical Council Rules, rule 3

The registrar qualification and the general registration rule both point to schedules of the Indian Medical Council Act, 1956. The Union repealed that Act on 25 September 2020 under section 60 of the National Medical Commission Act, 2019. `medical_qualification_citations_name_the_repealed_act` checks the two citations and the dated repeal. The 2019 Act retains specified earlier recognitions and provides for transition to new standards. [State Act, section 14(1)](https://nagaland.gov.in/storage/actRules/h4oOSdr87EFIOrtWDXK9g1SI9xoo1jklXi1AazRN.pdf#page=9) · [Rule 3](https://www.indiacode.nic.in/bitstream/123456789/15182/1/the_nagaland_medical_council_act_2014.pdf#page=22) · [Repeal notification](https://egazette.gov.in/WriteReadData/2020/221940.pdf#page=1) · [National Medical Commission Act, sections 60–61](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_12_13_00022_201930_1568010505879&filename=a2019-30.pdf&type=actfile#page=29)

## Published bill lead

Item 3 in the published introduction of the Nagaland Jan Vishwas Bill, 2026 proposes to amend section 31 of the Nagaland Finance (Sales Tax) Act, 1967. The item identifies that enactment as Act 10. Section 61 inserted by Act 3 of 1971 expressly repealed Act 10, preserving its operation for earlier levy, assessment and collection. The separately numbered Nagaland Sales Tax Act, 1967 is Act 11. The official text verified here is the introduced bill. The final schedule and its commencement require independent evidence. [Official Bill publication](https://govtpress.nagaland.gov.in/wp-content/uploads/2026/04/31-March-_compressed.pdf#page=53) · [Schedule, item 3](https://govtpress.nagaland.gov.in/wp-content/uploads/2026/04/31-March-_compressed.pdf#page=58) · [1971 repeal and savings](https://www.indiacode.nic.in/bitstream/123456789/11032/1/the_nagaland_sales_tax_2nd_ammendment_act_1971.pdf#page=2)

## PDF coverage and candidate review

The Nagaland portal listed 348 PDF links on 8 December 2026. Of these, 345 returned PDFs, representing 341 distinct byte hashes. The three broken links were duplicate entries for instruments whose other links returned PDFs. The downloaded documents contain 4,596 pages, including Bills, amendment Acts and subordinate instruments. [State catalogue](https://nagaland.gov.in/act-rules) · [Source manifest with hashes and download status](data/pdf-audit/sources.csv)

The screen used native PDF extraction and applied local OCR text on 77 pages of 13 documents. It built a provisional index of 3,125 section bodies in 130 documents. The 96 partial indexes include inferred or skipped headings, and even a consecutive index can end before the last section in a document. The other 215 documents were screened as whole texts. [Per-document extraction coverage](data/pdf-audit/analysis.csv)

| Candidate check | Rows |
| --- | ---: |
| Repeated labels | 331 |
| Referenced subsections or clauses absent from the extracted section | 33 |
| Exact quoted title and year of a repealed Act | 49 |
| Express same-Act reference outside the extracted section index | 6 |
| Old currency expressions | 2 |
| Total | 421 |

The repeal matcher uses the earlier [register](data/continuation/repeal-register.csv) and a [PDF audit supplement](data/pdf-audit/repeal-supplement.csv). It records named Acts in documents dated to the repeal year or later, plus explicit provision citations detected in earlier documents. Historical discussion, repeal instruments and saved references can appear among the candidates. The other checks reuse the Global Law-derived [snapshot scanner](tools/scan_snapshot.py). Referencing dates and rule-making powers can require reading a separate instrument. [Candidate rows with PDF page ranges](data/pdf-audit/flags.csv)

Section 73 of the Nagaland Municipal Act illustrates a false duplicate. A line beginning with `(1)` continues a reference inside subsection (2) across a line break. In the Medical Council Act, the print marks section 14(3) with a closing parenthesis only. The subsection exists and concerns a vacancy, which is why the separate subject mismatch in section 31(2)(g) depends on reading the published target. [Municipal Act, section 73](https://prsindia.org/files/bills_acts/acts_states/nagaland/2023/Act9of2023Nagaland.pdf#page=44) · [Medical Council Act, section 14(3)](https://nagaland.gov.in/storage/actRules/h4oOSdr87EFIOrtWDXK9g1SI9xoo1jklXi1AazRN.pdf#page=10)

## Reproduction

Start in a directory containing `vulnerabilities` and the pinned `global-law` checkout described in [the expanded audit](EXPANDED-AUDIT.md#reproduce). Use that environment’s DuckDB and PyArrow dependencies and install `pypdf==7.3.1`. The OCR step uses macOS PDFKit and Vision. The native-text pass can run on its own by omitting `--ocr-tool`.

```sh
mkdir -p pdf-audit-results
python3 vulnerabilities/tools/fetch_pdf_sources.py vulnerabilities/data/pdf-audit/sources.csv \
  pdf-audit-results/downloads
swiftc vulnerabilities/tools/ocr_pages.swift -o pdf-audit-results/ocr-pages
python3 vulnerabilities/tools/scan_publisher_pdfs.py vulnerabilities/data/pdf-audit/sources.csv \
  pdf-audit-results/downloads vulnerabilities/tools global-law/vulnerabilities/scripts \
  pdf-audit-results/screen --as-of 2026-12-08 --ocr-tool pdf-audit-results/ocr-pages \
  --repeal-register vulnerabilities/data/continuation/repeal-register.csv \
  --repeal-register vulnerabilities/data/pdf-audit/repeal-supplement.csv
```

The scanner checks each expected PDF against the retained SHA-256. If an official file changes, the archived hash identifies which edition the published page references came from. Run the proofs with Global Law's pinned Lean toolchain.

```sh
india_proofs="$PWD/vulnerabilities/lean"
(
  cd global-law/lean-proofs
  lake build +LegalProofs.History &&
    lake env lean -DwarningAsError=true "$india_proofs/IndiaPdfAudit.lean"
)
```
