# Jammu and Kashmir and Ladakh adaptation audit

The source replay covers the English portions of 12 adaptation orders from 2020 and four corrigenda from 2021. Eight Gazette issues contain the orders, including four issues that each carry a central-law order followed by a separate state-law order. The text screen checks differing Act years and compounding terminology. A separate screen searches the pinned central Act section files for retained territorial construction language. The findings use the Gazette, later statutes and published consolidations as of 10 December 2026. [Verified order boundaries](data/territorial-adaptations/checked-orders.csv) · [Screening results](data/territorial-adaptations/order-signals.csv) · [Central Act screen](data/territorial-adaptations/territorial-reference-candidates.csv)

## Findings and checks

### 1. Two Panchayati Raj provisions point past the end of the named criminal procedure code

S.O. 3654(E) substitutes the title of the 1973 Code of Criminal Procedure for the Samvat code. The Jammu and Kashmir Law Department’s consolidation prints section 562 of the 1973 Code in section 6(1)(i), the exception to disqualification after conviction, and in section 61, the discharge after admonition provision. The 1973 Code ends at section 484. Editorial notes point to section 360, which addresses probation and admonition. BNSS section 401 supplies the later national address, and section 531 governs repeal and pending matters. Section 6(1)(i) separately names the Probation of Offenders Act. [Adaptation order](https://egazette.gov.in/WriteReadData/2020/222521.pdf#page=42) · [Section 6(1)(i)](https://law.jk.gov.in/jklawData/StaActs/Panchayati%20Raj%20Act%2C%201989.pdf#page=18) · [Section 61 and editorial note](https://law.jk.gov.in/jklawData/StaActs/Panchayati%20Raj%20Act%2C%201989.pdf#page=53) · [1973 Code section 360](https://indiacode.gov.in/server/api/core/bitstreams/f40e830f-5fd8-4220-87f9-88a60b35d3de/content#page=141) · [BNSS section 401](https://egazette.gov.in/WriteReadData/2023/250883.pdf#page=124) · [BNSS section 531](https://egazette.gov.in/WriteReadData/2023/250883.pdf#page=156)

`both_panchayat_probation_locators_exceed_the_named_codes_last_section` checks the two printed locators against the last section of the named Code and records the two successive addresses for admonition. The model compares the printed references and the corresponding provisions.

### 2. Ladakh’s two society-name powers refer to an unlisted section 3A

Section 12A(1) of the Ladakh adaptation of the Societies Registration Act, 1860 uses section 3A to identify reasons to refuse a name change. Section 12A(4) uses the same section when directing an already registered society to change its name. The general Act proceeds from section 3 to section 4. The Ladakh schedule adjusts those sections and inserts sections 4A–4C. The section 3A for Haryana in the India Code consolidation carries a separate state amendment label. The Emblems and Names Act also supplies a separate registration restriction within its own scope. [Ladakh amendments to sections 3 and 4](https://egazette.gov.in/WriteReadData/2020/222742.pdf#page=7) · [Ladakh section 12A](https://egazette.gov.in/WriteReadData/2020/222742.pdf#page=8) · [General and state Act text](https://upload.indiacode.nic.in/view-casepdf?id=AC_CEN_22_0_00011_186021_1523266592429&type=act#page=7) · [Emblems and Names Act section 4](https://www.indiacode.nic.in/bitstream/123456789/1896/1/A1950-12.pdf#page=4)

`both_ladakh_name_powers_refer_to_an_unlisted_3a` checks that both powers point to the same absent local label using the transcribed registration sections.

### 3. The English sales-promotion adaptation gives 1996 as the Act year

Item 9 of S.O. 3465(E) labels the Sales Promotion Employees Act, 1976 as Act 11 of 1996 in English. The Hindi entry, the enacted Act and the corresponding Ladakh entry give Act 11 of 1976. The entry inserts a compounding provision, so the identifier affects which Act a reader attaches it to. The later workplace safety Code expressly lists the 1976 Act for repeal. [Jammu and Kashmir English](https://egazette.gov.in/WriteReadData/2020/222257.pdf#page=15) · [Jammu and Kashmir Hindi](https://egazette.gov.in/WriteReadData/2020/222257.pdf#page=8) · [Original Act](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_6_6_00005_197611_1517807318663&filename=a1976-11.pdf&type=actfile#page=2) · [Ladakh counterpart](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=71)

`english_jammu_kashmir_sales_identifier_differs_from_the_enacted_act` compares the four source transcriptions.

### 4. The English Contract Labour provisions use “persecution” for the proceeding trigger

Both adaptations insert section 25A into the Contract Labour (Regulation and Abolition) Act, 1970. Their English text uses “persecution” for the proceeding that may have been instituted before an application to compound. The Jammu and Kashmir Hindi version uses the word for prosecution. The difference concerns the procedural trigger for applying before or after proceedings begin. [Jammu and Kashmir English](https://egazette.gov.in/WriteReadData/2020/222257.pdf#page=10) · [Jammu and Kashmir Hindi](https://egazette.gov.in/WriteReadData/2020/222257.pdf#page=4) · [Ladakh English](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=63)

`both_contract_labour_orders_print_the_different_english_word` checks the two English readings against the word used in the Hindi version.

### 5. The workplace safety Code changes the effect of an earlier compounding

The adapted Contract Labour provisions bar compounding for offences of the same nature after more than three occasions. The Occupational Safety, Health and Working Conditions Code section 114(5) has a different bar for a second or subsequent occurrence within three years where the person was earlier compounded or convicted. A second offence can pass the old count condition and meet the new repeat bar. Each mechanism has its own covered offences and other requirements. [Earlier territorial rule](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=63) · [Code section 114](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content#page=60)

`an_earlier_compounding_can_bar_the_second_osh_offence` tests that example and a case outside the modeled three-year window.

### 6. Repeal and savings determine the residual effect of the labour adaptations

The workplace safety Code commenced on 21 November 2025. Section 143 lists the Contract Labour and Sales Promotion Employees Acts among the repealed Acts and carries forward earlier instruments within its compatibility conditions. Section 143 also preserves the operation of section 6 of the General Clauses Act in relation to repeal. The earlier wording can remain relevant to a saved case or instrument. [Commencement notice](https://egazette.gov.in/WriteReadData/2025/267884.pdf#page=1) · [Repeal list](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content#page=74) · [Savings](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content#page=75)

`osh_repeal_follows_the_adaptations_and_saves_qualified_actions` compares the dates and tests the modeled continuation conditions for an earlier action.

### 7. Ladakh’s original pharmacy clock had run for 296 days by publication

The Ladakh pharmacy provision was published on 23 October 2020 and measured its one-year application period from 1 January 2020. There were 70 calendar days from publication to the first anniversary. The Jammu and Kashmir counterpart started on 31 October 2020, 26 days after that order’s publication. Parliament subsequently supplied a fresh one-year period. [Ladakh application window](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=70) · [Jammu and Kashmir application window](https://egazette.gov.in/WriteReadData/2020/222257.pdf#page=14) · [2023 amendment](https://egazette.gov.in/WriteReadData/2023/248103.pdf#page=1)

`ladakh_pharmacy_window_had_seventy_days_to_its_anniversary_at_publication` checks those calendar differences. The calculation compares dates and leaves questions about receipt or the legal treatment of the final day to the governing procedure.

### 8. The pharmacy amendment admits a previously excluded class of applicants

The 2020 provisions joined entry in the former register and possession of the prescribed qualification with “and.” Act 29 of 2023 uses “or” and keeps an application and fee condition. The Bill’s statement identifies the ambiguity for people who held or were completing the qualification without registration, and the Jammu and Kashmir Pharmacy Council records representations from those missing the earlier cutoff. [2020 wording](https://egazette.gov.in/WriteReadData/2020/222257.pdf#page=14) · [Bill’s explanation](https://egazette.gov.in/WriteReadData/2023/247847.pdf?file=247847.pdf#page=30) · [Enacted amendment](https://egazette.gov.in/WriteReadData/2023/248103.pdf#page=1) · [Council’s implementation notice](https://jkpc.in/pdf/jkpc28aug23.pdf#page=1)

`qualification_without_registration_passes_only_the_new_gate` holds the application and fee requirements fixed and tests how the change affects a person with the qualification and no legacy registration.

### 9. The pharmacy changes reuse section 32C with different dates and criteria

The Jammu and Kashmir order directs insertion after section 32. The Ladakh order and Parliament’s 2023 amendment direct insertion after section 32B. All use the label 32C. India Code’s consolidated print includes the earlier territorial texts and the parliamentary section. The Council’s June 2024 notice processes applications under the 2023 amendment. A lookup of section 32C therefore needs the edition and operative date to identify the application requirement. [Jammu and Kashmir order](https://egazette.gov.in/WriteReadData/2020/222257.pdf#page=14) · [Ladakh order](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=70) · [Parliamentary amendment](https://egazette.gov.in/WriteReadData/2023/248103.pdf#page=1) · [India Code consolidation](https://www.indiacode.nic.in/bitstream/123456789/1364/1/A1948-08.pdf#page=17) · [2024 processing notice](https://jkpc.in/pdf/jkpc24june24_1.pdf#page=1)

`parliament_reuses_the_pharmacy_label_after_both_older_anniversaries` compares the labels and verifies that the two old anniversaries preceded the new Act.

### 10. Both territories omit Census Act section 2A despite its place in the base print

The Census Commissioner’s consolidation displays section 2A in the central text and records the Jammu and Kashmir omission. A footnote directs readers to the Ladakh order. The two source orders each expressly omit section 2A in the respective territory. A search for the clause in the base text alone can return the historic construction rule as if it applied locally. [Census consolidation](https://censusindia.gov.in/nada/index.php/catalog/47079/download/51325/Act_06.pdf#page=2) · [Jammu and Kashmir omission](https://ibbi.gov.in/uploads/legalframwork/a6a99b56c0e71108ceabff90aef5af8e.pdf#page=37) · [Ladakh omission](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=51)

`census_base_text_does_not_restore_the_two_omitted_territorial_clauses` applies the transcribed territorial omissions even when the base print contains the text.

### 11. The Metropolitan Region Development amendment originally gave the General Clauses Act the wrong year

The amendment to section 3(3) of the Jammu and Kashmir Metropolitan Region Development Authorities Act names the General Clauses Act, 1897 and originally gives its identifier as Act 10 of 1987. S.O. 2665(E) changes that identifier to Act 10 of 1897. The July 2021 correction supplies the address for a current reference audit. [Original schedule](https://egazette.gov.in/WriteReadData/2020/222257.pdf#page=134) · [Corrigendum](https://egazette.gov.in/WriteReadData/2021/228071.pdf#page=4)

`metro_corrigendum_restores_the_general_clauses_act_year` compares the two Gazette identifiers.

### 12. The municipal council-seat correction moves the omission from subsection (8) to (5)

The 2020 amendment to section 8 of the Jammu and Kashmir Municipal Corporation Act directs both occurrences of the Legislative Council phrase to be removed from subsection (8). The 2021 corrigendum changes the locator to subsection (5). The Law Department’s consolidation prints the two omissions in subsection (5), the provision addressing when a councillor’s seat becomes vacant on holding another office. [Original schedule](https://egazette.gov.in/WriteReadData/2020/222257.pdf#page=93) · [Corrigendum](https://egazette.gov.in/WriteReadData/2021/228071.pdf#page=4) · [Consolidated subsection (5)](https://law.jk.gov.in/jklawData/StaActs/Municipalcororationact-2000.pdf#page=40)

`municipal_corrigendum_points_to_the_consolidated_subsection` checks the original, corrected and consolidated addresses.

### 13. The Panchayati Raj age amendment originally pointed to the fine-recovery section

The Fourth Order originally puts the instruction to substitute eighteen years for fifteen years at section 62. That section is headed Recovery of fines. Section 61 is the youthful-discharge provision. S.O. 2666(E) corrects the age-amendment address to section 61, and the Law Department consolidation prints eighteen years in that section. The separate section 562 reference survives in the same consolidation. [Original age instruction](https://egazette.gov.in/WriteReadData/2020/222521.pdf#page=55) · [Corrigendum](https://egazette.gov.in/WriteReadData/2021/228071.pdf#page=5) · [Sections 61 and 62](https://law.jk.gov.in/jklawData/StaActs/Panchayati%20Raj%20Act%2C%201989.pdf#page=54)

`panchayat_age_corrigendum_moves_the_locator_from_recovery_to_discharge` checks which provision each version addresses.

### 14. A later upload corrects the model notice’s Ladakh bifurcation date

The March 2025 Ladakh societies circular’s main text gives 31 October 2019. The first posted copy of the annexed model notice gives 31 October 2010. The other published copy of the same numbered circular gives 31 October 2019 in that model. The 2019 removal-of-difficulties order also records 31 October 2019 as the appointed day. [First posted template](https://cdnbbsr.s3waas.gov.in/s395192c98732387165bf8e396c0f2dad2/uploads/2025/03/202503101464121478.pdf#page=3) · [Other posted template](https://cdnbbsr.s3waas.gov.in/s395192c98732387165bf8e396c0f2dad2/uploads/2025/03/20250319700801882.pdf#page=3) · [Appointed day in the Gazette](https://www.mha.gov.in/files/documents/AnnexureC16022026.pdf#page=5)

`reissued_societies_template_uses_the_appointed_day` checks the two dates against the Gazette’s appointed day.

### 15. Both model notices give the parent Reorganisation Act the wrong year

Both annexed model notices call the Act containing the Fifth Schedule the Jammu and Kashmir Reorganization Act 2020. The signed circular correctly names the Jammu and Kashmir Reorganisation Act, 2019. Table 3 of its Fifth Schedule lists the local Societies Registration Act. The 2020 instrument cited separately in the same notices is the adaptation order. [Parent Act and schedule](https://egazette.gov.in/WriteReadData/2019/210407.pdf#page=48) · [Main circular](https://cdnbbsr.s3waas.gov.in/s395192c98732387165bf8e396c0f2dad2/uploads/2025/03/202503101464121478.pdf#page=1) · [Revised template](https://cdnbbsr.s3waas.gov.in/s395192c98732387165bf8e396c0f2dad2/uploads/2025/03/20250319700801882.pdf#page=3)

`both_societies_templates_keep_the_wrong_reorganisation_act_year` compares the templates’ year with the enacted year.

### 16. Ladakh’s societies circular and the deeming provision use different triggers

Paragraph 6(2) of S.O. 3805(E) carries qualifying registrations forward under the corresponding central law unless superseded by qualifying later action. The 2025 circular asks previously registered societies to apply for re-registration by 31 December 2025 and describes cancellation of earlier registrations. The circular’s model notice acknowledges the supersession condition. The validity and effect of an alleged superseding step matter to whether the deeming clause continues to operate in a particular case. [Savings paragraph](https://egazette.gov.in/WriteReadData/2020/222742.pdf#page=6) · [Circular’s application and cancellation wording](https://cdnbbsr.s3waas.gov.in/s395192c98732387165bf8e396c0f2dad2/uploads/2025/03/202503101464121478.pdf#page=2) · [Model notice’s reference to the savings](https://cdnbbsr.s3waas.gov.in/s395192c98732387165bf8e396c0f2dad2/uploads/2025/03/20250319700801882.pdf#page=4)

`the_deeming_rule_tests_supersession_and_the_circular_specifies_a_separate_date` fixes a covered registration and checks both values of the supersession premise alongside the circular’s date.

### 17. The Pharmacy Council’s June 2024 notice cites the Gazette issue number as the Act number

The June public notice reports progress under section 32C and identifies the amendment as Act No. 31 dated 15 August 2023. The Gazette masthead gives issue No. 31. The enacted amendment’s own heading gives Act No. 29 of 2023. Readers who search by the number in the notice can be directed to the wrong Act. [Council notice](https://jkpc.in/pdf/jkpc24june24_1.pdf#page=1) · [Gazette masthead and Act heading](https://egazette.gov.in/WriteReadData/2023/248103.pdf#page=1)

`pharmacy_council_notice_uses_the_gazette_issue_number_as_the_act_number` compares the printed number in the notice with both numbers on the Gazette page.

### 18. Two territorial amendments give different wrong identifiers for the Indian Contract Act

The Jammu and Kashmir tenancy adaptation replaces the former contract statute in section 30 with the Indian Contract Act, 1872 and gives its identifier as Act 9 of 1882. The Ladakh adaptation of the Co-operative Societies Act uses Act 21 of 1860 for the Indian Contract Act in section 17(1)(a)(i), on a member’s capacity to contract. The central Contract Act is Act 9 of 1872. Act 21 of 1860 is the Societies Registration Act, the subject of a nearby substitution. The Jammu and Kashmir Tenancy Act, 2025 contains a repeal of the 2012 Act and saves the cases and other proceedings pending at commencement. [Jammu and Kashmir tenancy substitution](https://static.pib.gov.in/WriteReadData/userfiles/218978.pdf#page=84) · [Ladakh co-operative substitution](https://egazette.gov.in/WriteReadData/2020/222695.pdf#page=155) · [Indian Contract Act heading](https://indiacode.gov.in/server/api/core/bitstreams/e7571d39-11a7-4a2c-86e3-c515ae43e617/content#page=10) · [Societies Registration Act identity](https://egazette.gov.in/WriteReadData/2020/222742.pdf#page=6) · [Tenancy repeal and savings](https://prsindia.org/files/bills_acts/acts_states/jammu-and-kashmir/2025/Act4of2025JK.pdf#page=23)

`tenancy_and_cooperative_amendments_print_two_wrong_contract_identifiers` checks both mismatches and the equality between the Ladakh identifier and the Societies Registration Act’s identifier.

## Reproduction

Use the pinned India Law corpus from the [expanded audit](EXPANDED-AUDIT.md#reproduce) and the PDF bytes listed in the source manifest. Each PDF has a UTF-8 text sidecar with `--- PDF N ---` physical-page markers. The reviewer checked the indicated printed pages where a language version, a table or a scanned notice mattered. The linked Law Department consolidations in findings 1, 12 and 13 were read through the publisher. The [Lean module](lean/IndiaTerritorialAdaptations.lean) uses the source readings as its inputs.

```sh
python vulnerabilities/tools/scan_territorial_adaptations.py \
  /path/to/india-corpus /path/to/pinned-documents \
  vulnerabilities/data/territorial-adaptations /path/to/results
lean -DwarningAsError=true vulnerabilities/lean/IndiaTerritorialAdaptations.lean
```

[Pinned PDFs](data/territorial-adaptations/sources.csv) · [Text anchors](data/territorial-adaptations/checked-anchors.csv) · [Visual readings](data/territorial-adaptations/manual-evidence.csv) · [Central section-file coverage](data/territorial-adaptations/corpus-coverage.csv)
