# Audit of India Code's state Act collections

The national scan identified direct Act collections with no structured section records for Assam, Odisha, Karnataka and Himachal Pradesh. This pass uses the searchable text India Code publishes alongside its PDFs. Each finding below was checked in the citing publication and against its target, amendment or commencement notice. The [Lean module](lean/IndiaStateTextAudit.lean) checks recorded section addresses, dates and wording. Those records supply the premises of the proofs. [National coverage](CONTINUING-AUDIT.md#india-code-coverage)

## Assam

### Shops and Establishment Act, 2022, references to the former criminal codes

Assam Act III of 2025 took effect on publication on 21 March 2025. Sections 24(2) and 24(4) relied on Indian Penal Code sections 21, 175 and 176. Section 24(5) named the Code of Criminal Procedure, 1973 and its section 94. Both former codes had been repealed by then. Assam Act XVII of 2026 substituted the new code names in these inspection provisions on 2 September 2026. `assam_shops_used_the_older_codes_on_publication` checks the printed citations, repeal chronology and the amended references in sections 24(2) and 24(5). Construction under the General Clauses Act, transitional savings and the new procedure code's territorial exceptions remain relevant to individual proceedings. [Original Gazette, section 1](https://indiacode.gov.in/server/api/core/bitstreams/de45a95c-9135-4e01-a958-a644c6a57169/content#page=2) · [Sections 24(2)–(3)](https://indiacode.gov.in/server/api/core/bitstreams/de45a95c-9135-4e01-a958-a644c6a57169/content#page=17) · [Sections 24(4)–(5)](https://indiacode.gov.in/server/api/core/bitstreams/de45a95c-9135-4e01-a958-a644c6a57169/content#page=18) · [2026 amendment, section 24](https://labour.assam.gov.in/sites/default/files/public_utility/THE%20ASSAM%20SHOPS%20AND%20ESTABLISHMENT%20%28Amendment%29%20Act%2C%202026_compressed.pdf#page=11) · [BNS repeal and commencement](https://www.indiacode.nic.in/handle/123456789/20062) · [BNSS commencement and territorial scope](https://www.indiacode.nic.in/bitstream/123456789/20335/1/a2023-46.pdf#page=16) · [General Clauses Act, section 8](https://www.indiacode.nic.in/bitstream/123456789/2328/1/189710.pdf#page=10)

### Shops and Establishment Act, 2022, inspection address corrected in 2026

The 2025 Gazette's section 24(5) pointed to section 24(2)(ii)(e). Section 24(2) is an unlettered public-servant provision. The search and seizure clause was section 24(3)(ii)(e). Section 24(vi) of the 2026 amendment expressly substituted the correct address. `assam_shops_amendment_fixed_the_inspection_address` checks membership of the before-and-after addresses in the printed subsection structure. [Original Gazette, subsections (2)–(3)](https://indiacode.gov.in/server/api/core/bitstreams/de45a95c-9135-4e01-a958-a644c6a57169/content#page=17) · [Original subsection (5)](https://indiacode.gov.in/server/api/core/bitstreams/de45a95c-9135-4e01-a958-a644c6a57169/content#page=18) · [2026 replacement](https://labour.assam.gov.in/sites/default/files/public_utility/THE%20ASSAM%20SHOPS%20AND%20ESTABLISHMENT%20%28Amendment%29%20Act%2C%202026_compressed.pdf#page=11)

### Shops and Establishment (Amendment) Act, 2026, section 32(ii)

Section 32(i) of the amendment inserts the name of the Bharatiya Nagarik Suraksha Sanhita, 2023 in the compounding provision and prints Central Act 46 of 2023 in the margin. Section 32(ii) expressly directs that the principal Act's side note be changed to Central Act 2 of 2023. The latter number conflicts with both the named statute and the amendment's own margin. `assam_shops_amendment_assigns_two_numbers_to_the_named_code` compares the amendment's two printed identifiers with the Union Gazette. The operative name still identifies the new code. [Assam Gazette, section 32](https://labour.assam.gov.in/sites/default/files/public_utility/THE%20ASSAM%20SHOPS%20AND%20ESTABLISHMENT%20%28Amendment%29%20Act%2C%202026_compressed.pdf#page=13) · [Union Act 46 of 2023](https://www.indiacode.nic.in/bitstream/123456789/20335/1/a2023-46.pdf#page=16)

### Shops and Establishment (Amendment) Act, 2026, section 31(i)

The original cognizance provision expressly required a complaint. The substituted subsection puts the words “made by or with the previous sanction” directly after the list of offence sections and leaves the filing object unspecified. `assam_shops_cognizance_replacement_drops_the_express_complaint` compares the words around the filing condition in the two versions. Which procedural requirements still apply is a question of construction. [2025 Gazette, principal section 31](https://indiacode.gov.in/server/api/core/bitstreams/de45a95c-9135-4e01-a958-a644c6a57169/content#page=20) · [2026 Gazette, section 31(i)](https://labour.assam.gov.in/sites/default/files/public_utility/THE%20ASSAM%20SHOPS%20AND%20ESTABLISHMENT%20%28Amendment%29%20Act%2C%202026_compressed.pdf#page=13)

### Public Procurement Act, 2017, section 55(2)

The Gazette assigns item (xxiv) to both the procedure for hearing appeals under section 38 and a later entry about bid securities and contract management. Section 38(9) addresses hearing procedure expressly and section 55(1) confers a general rulemaking power. `assam_procurement_rulemaking_label_24_names_two_topics` checks that the transcribed list returns two distinct subjects for item (xxiv). [Gazette, section 55(2)](https://indiacode.gov.in/server/api/core/bitstreams/e4aba1e3-8129-48b8-a804-ee8f547e138e/content#page=39) · [Assam Finance Department, section 38](https://finance.assam.gov.in/sites/default/files/swf_utility_folder/departments/agriculture_com_oid_2/do_u_want_2_know/The%20Assam%20public%20procurement%20Act%2C%202017%20%281%29.pdf)

## Odisha

### University of Health Sciences Act, 2021, section 2(q)

The definition of regulatory body names the former medical, Indian medicine and homoeopathy councils. The statutes that established them had been repealed on 25 September 2020, 11 June 2021 and 5 July 2021 respectively, before the Odisha Gazette published the definition on 2 November 2021. The same clause names the Dental Council of India, whose original Act was repealed later on 19 March 2026. The broad definition also includes other State and Union bodies with the stated standard-setting functions. `odisha_health_definition_names_three_acts_repealed_before_publication` checks which of the four named enactments had already been repealed at publication. [Odisha Act, section 2(q)](https://indiacode.gov.in/server/api/core/bitstreams/a01d955f-0bee-4a74-8e6a-fda91065f1fb/content#page=3) · [Medical Council repeal](https://egazette.gov.in/WriteReadData/2020/221940.pdf#page=1) · [Delhi High Court recording the Indian medicine repeal, paragraphs 7–8](https://delhihighcourt.nic.in/app/showFileJudgment/CHS22042024CW26932024_002947.pdf#page=5) · [Homoeopathy commission transition notice](https://www.nch.org.in/upload/FormationofNationalCommissionforHomoeopathyundertheNati.pdf#page=1) · [Dental repeal notification](https://egazette.gov.in/WriteReadData/2026/271095.pdf#page=1)

## Karnataka

### Seven private university Acts use the Companies Act, 1956

Karnataka Acts 15–21 of 2023 all name section 25 of the Companies Act, 1956 in the general definition of a private university. Their company-offence provisions at section 65 also incorporate the former Act's company definition and section 2(13) definition of director. The 1956 Act had been repealed since 30 January 2019. The 2013 Act has its charitable-company provision in section 8 and its director definition in section 2(34). Section 465 and the General Clauses Act address continuity of earlier licences and construction of references. `karnataka_university_acts_name_the_repealed_companies_act` checks the two numbered references and the publication date for each of the seven texts. The repeated drafting is counted once. [Repeal notification](https://www.mca.gov.in/Ministry/pdf/NotificationSection465_31012019.pdf#page=1) · [Companies Act 2013](https://www.mca.gov.in/content/dam/mca/pdf/CompaniesAct2013.pdf) · [General Clauses Act, section 8](https://www.indiacode.nic.in/bitstream/123456789/2328/1/189710.pdf#page=10)

| Karnataka Act of 2023 | Definition | Company offences |
| --- | --- | --- |
| 15, BMS | [Section 2(n)](https://indiacode.gov.in/server/api/core/bitstreams/32e8cb20-f435-425f-a0ee-244d45210749/content#page=5) | [Section 65](https://indiacode.gov.in/server/api/core/bitstreams/32e8cb20-f435-425f-a0ee-244d45210749/content#page=26) |
| 16, T. John | [Section 2(q)](https://indiacode.gov.in/server/api/core/bitstreams/04a7d97a-9d5f-467e-9cba-2e03ddfabf14/content#page=6) | [Section 65](https://indiacode.gov.in/server/api/core/bitstreams/04a7d97a-9d5f-467e-9cba-2e03ddfabf14/content#page=37) |
| 17, Rajya Vokkaligara Sangha | [Section 2(q)](https://indiacode.gov.in/server/api/core/bitstreams/5190b679-eb8d-4ef2-9b54-e114ee16547d/content#page=6) | [Section 65](https://indiacode.gov.in/server/api/core/bitstreams/5190b679-eb8d-4ef2-9b54-e114ee16547d/content#page=36) |
| 18, Sapthagiri NPS | [Section 2(n)](https://indiacode.gov.in/server/api/core/bitstreams/59d16280-928a-456a-9919-d61e4a86a9f1/content#page=5) | [Section 65](https://indiacode.gov.in/server/api/core/bitstreams/59d16280-928a-456a-9919-d61e4a86a9f1/content#page=26) · [Director definition](https://indiacode.gov.in/server/api/core/bitstreams/59d16280-928a-456a-9919-d61e4a86a9f1/content#page=27) |
| 19, G.M. | [Section 2(n)](https://indiacode.gov.in/server/api/core/bitstreams/8dfdf621-8a65-4cff-87a6-af6016d566f8/content#page=6) | [Section 65](https://indiacode.gov.in/server/api/core/bitstreams/8dfdf621-8a65-4cff-87a6-af6016d566f8/content#page=36) |
| 20, Kishkinda | [Section 2(n)](https://indiacode.gov.in/server/api/core/bitstreams/d2ee9da5-4509-4420-b270-026f8e636691/content#page=6) | [Section 65](https://indiacode.gov.in/server/api/core/bitstreams/d2ee9da5-4509-4420-b270-026f8e636691/content#page=37) |
| 21, Acharya | [Section 2(q)](https://indiacode.gov.in/server/api/core/bitstreams/edc75e62-b59a-4c73-939b-b1f0ba04f749/content#page=6) | [Section 65](https://indiacode.gov.in/server/api/core/bitstreams/edc75e62-b59a-4c73-939b-b1f0ba04f749/content#page=37) |

### Scheduled Castes and Scheduled Tribes Reservation Act, 2022, section 2(1)(f)(iii)

Karnataka Act 1 of 2023 defines a category of public sector establishment through section 617 of the Companies Act, 1956. That Act had been repealed when the Karnataka Act took deemed effect on 1 November 2022. The Companies Act, 2013 defines government company in section 2(45). `karnataka_reservation_act_uses_the_former_government_company_definition` checks the printed target, the replacement Act's identifier and the repeal date relative to the deemed commencement. The finding concerns how the state Act identifies the category. [Karnataka Act, commencement](https://indiacode.gov.in/server/api/core/bitstreams/c10a47ae-0642-40df-9800-86519abf3c76/content#page=9) · [Definition](https://indiacode.gov.in/server/api/core/bitstreams/c10a47ae-0642-40df-9800-86519abf3c76/content#page=10) · [Repeal notification](https://www.mca.gov.in/Ministry/pdf/NotificationSection465_31012019.pdf#page=1) · [Companies Act 2013, section 2(45)](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_22_29_00008_201318_1517807327856&filename=a2013-18.pdf&type=actfile#page=21)

### Greater Bengaluru Governance Act, 2024, section 2(20)

The co-ordination committee definition prints “constituted under of this Act” without a section number. Section 95 creates the committee and section 96 sets out its functions. `bengaluru_committee_definition_leaves_the_section_unprinted` compares the absent address in the definition with the location of the constituting provision. [India Code, section 2(20)](https://indiacode.gov.in/server/api/core/bitstreams/fddb33e7-b5e3-40b5-9ff1-d274de327607/content#page=21) · [Sections 95–96](https://indiacode.gov.in/server/api/core/bitstreams/fddb33e7-b5e3-40b5-9ff1-d274de327607/content#page=60)

### Greater Bengaluru Governance Act, 2024, section 2(26)

The definition of factory joins the Occupational Safety, Health and Working Conditions Code, 2020 and the Factories Act, 1948 with “and”. The municipal Act commenced on 15 May 2025. On 21 November 2025 the Union code commenced and its section 143 repealed the Factories Act. `bengaluru_factory_citations_have_no_overlapping_force` proves from those dates that the two named enactments have no overlapping period of general force from the municipal Act's commencement onward. A court can still construe the references as incorporating definitions or applying them across the transition. [India Code, section 2(26)](https://indiacode.gov.in/server/api/core/bitstreams/fddb33e7-b5e3-40b5-9ff1-d274de327607/content#page=22) · [Karnataka commencement notice](https://www.lawstoreindia.in/_files/ugd/ddc1c8_da4157f207fe4202b069962f9d25cf6d.pdf#page=1) · [Union commencement notice](https://clc.gov.in/clc/sites/default/files/mygov_17638774221.pdf#page=1) · [Union repeal and savings](https://www.indiacode.nic.in/bitstream/123456789/22041/1/a2020-37.pdf#page=74)

### Motor Transport and Other Allied Workers' Social Security and Welfare Rules, 2024, rule 1(3)

Rule 1(3) describes both cited clauses as definitions of undertakings. The parent Act's section 2(1)(f) defines individual workers, and section 2(1)(g) defines motor transport undertakings. Section 1(2) of the parent Act separately sets out the establishments and workers it covers. `karnataka_motor_rules_cite_both_worker_and_undertaking_definitions` checks the subjects reached by the two references. [Rules, rule 1(3)](https://upload.indiacode.nic.in/showfile?actid=AC_KA_71_593_00006_00006_1721281452478&filename=13_of_2024_karnataka_motor_transport_and_other_allied_rules_2024.pdf&type=rule#page=1) · [Parent Act, section 1(2)](https://indiacode.gov.in/server/api/core/bitstreams/bd448453-571b-4c92-9834-350e8e534a7f/content#page=3) · [Section 2(1)(f)–(g)](https://indiacode.gov.in/server/api/core/bitstreams/bd448453-571b-4c92-9834-350e8e534a7f/content#page=4)

### Motor Transport and Other Allied Workers' Social Security and Welfare Act, 2024, section 2(1)

Section 2(1)(f) uses the Factories Act, 1948 for a worker exclusion and section 2(1)(g) uses the Motor Transport Workers Act, 1961 for an undertaking definition. Both citations were current at publication. The Union repealed both enactments on 21 November 2025 under section 143 of the workplace safety code. `karnataka_motor_definition_citations_predate_the_two_repeals` checks the two citations and the dates on each side of the transition. The verified sources establish the parent Act's publication date. Its section 1(3) requires a separate commencement notification, which would be needed to make a claim about operation on a particular date. The Union code also contains express savings. [Karnataka Act, section 2(1)(f)–(g)](https://indiacode.gov.in/server/api/core/bitstreams/bd448453-571b-4c92-9834-350e8e534a7f/content#page=4) · [Union repeal provision](https://www.indiacode.nic.in/bitstream/123456789/22041/1/a2020-37.pdf#page=74) · [S.O. 5321(E)](https://clc.gov.in/clc/sites/default/files/mygov_17638774221.pdf#page=1)

## Himachal Pradesh

### Lokayukta Act, 2014, older criminal-law addresses

The Act defines investigation and addresses prosecution sanction by reference to the former Code of Criminal Procedure in sections 2(1)(c) and 18(1). It uses the Indian Penal Code in sections 22(2), 41(6) and 47 for judicial proceedings, good faith and public-servant status. The two codes were in force when the state Act commenced in June 2019 and were repealed on 1 July 2024. The 2022 and 2024 amendment Acts concern other sections. `himachal_lokayukta_act_names_both_repealed_criminal_codes` checks the five recorded citations and the point-in-time comparison. The replacement codes and savings govern the transition. [State Act, definition](https://indiacode.gov.in/server/api/core/bitstreams/9148c411-736d-4151-b16d-86821015363f/content#page=5) · [Sections 18 and 22](https://indiacode.gov.in/server/api/core/bitstreams/9148c411-736d-4151-b16d-86821015363f/content#page=14) · [Sections 41 and 47](https://indiacode.gov.in/server/api/core/bitstreams/9148c411-736d-4151-b16d-86821015363f/content#page=23) · [State commencement notice](https://courtbook.in/subordinate/66829f1528263b967f086c0d_eng_notification_dated_24.06.2019.pdf#page=1) · [Amendment Gazettes](https://prsindia.org/files/bills_acts/acts_states/himachal-pradesh/2015/2015HP23.pdf#page=89)

## Union

### Occupational Safety, Health and Working Conditions Code, 2020, older criminal-law addresses at commencement

Sections 34(11), 35(2) and 130 refer to Indian Penal Code sections 21, 175 or 176. Section 35(3) refers to section 94 of the Code of Criminal Procedure, 1973. Those Acts were in force on enactment in 2020. The workplace safety code first came into force on 21 November 2025, after both targets had been repealed on 1 July 2024. `union_workplace_code_started_after_repeal_of_its_criminal_code_targets` checks the printed Act years and the repeal histories at commencement. This is a transition issue shared by several provisions. General Clauses Act section 8 supplies a rule for references to re-enacted provisions, subject to its terms. [Union Gazette, section 34](https://labour.maharashtra.gov.in/sites/default/files/2026-04/the-occupational-safety-health-and-working-conditions-code-2020.pdf#page=33) · [Section 35](https://labour.maharashtra.gov.in/sites/default/files/2026-04/the-occupational-safety-health-and-working-conditions-code-2020.pdf#page=34) · [Section 130](https://labour.maharashtra.gov.in/sites/default/files/2026-04/the-occupational-safety-health-and-working-conditions-code-2020.pdf#page=64) · [Commencement](https://clc.gov.in/clc/sites/default/files/mygov_17638774221.pdf#page=1) · [General Clauses Act, section 8](https://www.indiacode.nic.in/bitstream/123456789/2328/1/189710.pdf#page=10)

## Coverage and reproduction

The 8 December 2026 catalogue check resolved all 2,096 records across four collections. It screened 1,999 text companions representing 1,923 distinct byte hashes. Of the remaining 97 records, 81 returned unusable companion text, one had a PDF without a companion and 15 lacked an original PDF in the catalogue response. The [source manifest](data/state-text-audit/sources.csv) records the selected bitstreams and hashes.

| Jurisdiction | Catalogue items | Texts screened | Provisional section bodies |
| --- | ---: | ---: | ---: |
| Assam | 1,128 | 1,043 | 3,131 |
| Odisha | 343 | 341 | 4,022 |
| Karnataka | 353 | 352 | 11,457 |
| Himachal Pradesh | 272 | 263 | 6,106 |
| Total | 2,096 | 1,999 | 24,716 |

The section selector skips the contents before the enactment and reconstructs provisional section addresses where the text contains usable headings. It indexed sections in 1,003 documents, including 369 marked partial, and treated the other 996 as whole texts. The [Global Law-derived scanner](tools/scan_snapshot.py) screens repeated labels, references to missing or omitted provisions, dated limits, old currency, publisher warnings, and form and fine defects. The [state text adapter](tools/scan_state_act_text.py) adds long Roman clause label checks, explicit same-Act targets outside the index and an exact title-and-year check using the [continuation register](data/continuation/repeal-register.csv), [PDF register](data/pdf-audit/repeal-supplement.csv) and [state and national repeal supplement](data/state-text-audit/repeal-supplement.csv). Publication and repeal chronology for confirmed cases comes from the Gazettes and commencement instruments. [Per-document coverage](data/state-text-audit/analysis.csv)

| Candidate check | Rows |
| --- | ---: |
| Repeated labels, including long Roman labels | 3,408 |
| Repealed Act title and year | 469 |
| Referenced subsection or clause absent from the extraction | 110 |
| Explicit same-Act target outside the section index | 74 |
| Old currency expressions | 67 |
| Lapsed dates or limits | 17 |
| Publisher notes | 13 |
| Older criminal codes in recent publications | 6 |
| Penalties associated with extracted placeholder provisions | 4 |
| References to extracted placeholder provisions | 2 |
| Total | 4,170 |

The publisher's line breaks and OCR can split a heading, drop a subsection label or move a margin into the body. The Himachal Pradesh Lokayukta Act's section 22(1)(vi) is visible in the published copy. Its section 53 cites the Contempt of Courts Act. Both occurrences of an apparently omitted section in the Karnataka Industrial Areas Development Act also have specific explanations. Section 25 cites the separate public-premises Act, and section 40's allowance reference reaches section 7(2), which follows an omitted subsection. [Lokayukta Act, section 22](https://indiacode.gov.in/server/api/core/bitstreams/9148c411-736d-4151-b16d-86821015363f/content#page=15) · [Section 53](https://indiacode.gov.in/server/api/core/bitstreams/9148c411-736d-4151-b16d-86821015363f/content#page=25) · [Karnataka Industrial Areas Development Act](https://indiacode.gov.in/server/api/core/bitstreams/d80545b3-e038-46a4-a469-4c09c511a3d7/content)

The [candidate ledger](data/state-text-audit/flags.csv) uses line ranges in the publisher's searchable text. A line range can outlast the actual section if an OCR heading was missed. Separate rules, notices, regional-language text, alternative editions on the same record and scanned Acts without searchable text still require coverage.

Run from the directory containing `vulnerabilities` and the pinned Global Law checkout described in [the expanded audit](EXPANDED-AUDIT.md#reproduce). Install DuckDB, PyArrow and `pypdf==7.3.1` in that environment.

```sh
python3 vulnerabilities/tools/fetch_state_act_text.py state-text-replay \
  --manifest vulnerabilities/data/state-text-audit/sources.csv
python3 vulnerabilities/tools/scan_state_act_text.py state-text-replay/sources.csv \
  state-text-replay/text vulnerabilities/tools global-law/vulnerabilities/scripts \
  state-text-replay/screen --as-of 2026-12-08 \
  --repeal-register vulnerabilities/data/continuation/repeal-register.csv \
  --repeal-register vulnerabilities/data/pdf-audit/repeal-supplement.csv \
  --repeal-register vulnerabilities/data/state-text-audit/repeal-supplement.csv
cmp state-text-replay/screen/analysis.csv vulnerabilities/data/state-text-audit/analysis.csv
cmp state-text-replay/screen/flags.csv vulnerabilities/data/state-text-audit/flags.csv
```

Each text must match its retained SHA-256. To refresh the catalogue, use `fetch_india_code.py` with the following four direct Act collections and rerun `fetch_state_act_text.py` with `--catalogues`. A later catalogue can contain different records.

| Jurisdiction | India Code collection UUID |
| --- | --- |
| Assam | `fd57fc24-15ff-463b-815d-42aaef0ebfbb` |
| Odisha | `e90d7d35-bc7b-4919-bcfc-a5c598e70333` |
| Karnataka | `960261cd-2b69-4ed0-916f-c52423f1253d` |
| Himachal Pradesh | `f086eea6-73be-425f-a857-ee690fdd7cdb` |

```sh
india_proofs="$PWD/vulnerabilities/lean"
(
  cd global-law/lean-proofs
  lake build +LegalProofs.History &&
    lake env lean -DwarningAsError=true "$india_proofs/IndiaStateTextAudit.lean"
)
```
