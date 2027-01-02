# Central Gazette editions and statutory authorities

This pass checks 76 first-recital citations and 23 later occurrences from India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. The audit compares the cited Act edition with the Gazette page and records where the original page resolves an apparent conflict. The historical cases concern the instruments at their publication dates. [First-recital ledger](data/central-edition-authority-citations/authority-resolutions.csv) · [Later-recital totals](data/central-edition-authority-later-citations/review-totals.csv) · [Lean proofs](lean/IndiaCentralAuthorityEditions.lean)

## Original pages and transcription errors

### CE01. The Banaras electoral-roll order is dated 1951 and cites section 26(4)

The pinned record gives 28 April 1961 and section 20(4). The issue cover and the page that publishes S.R.O. 191 both give 28 April 1951. The order prints section 26(4) of the Cantonments Act, 1924 and continues the existing Banaras electoral rolls until revised rolls are published under the rules. The parent Act provision remains to be checked in the applicable edition. [Gazette cover dated 28 April 1951](https://archive.org/download/in.gazette.e.1951.145/E-2312-1951-0017-108061.pdf#page=1) · [Banaras electoral-roll order cites section 26(4)](https://archive.org/download/in.gazette.e.1951.145/E-2312-1951-0017-108061.pdf#page=2) · [Pinned record](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/gazette/1961/04/28/e.1951.145.md)

**Lean** · `cantonment_catalogue_changes_both_the_publication_day_and_section` compares the recorded and printed dates and both components of the two section addresses.

### CE02. The mineral-oils notification was published in 1961

The catalogue assigns G.S.R. 1205 to 28 September 1561. The masthead and the notification both give 28 September 1961. The notification names Act 27 of 1958 and cites section 3(1). Using the catalogue date would place the notification centuries before the enactment it cites. [Original 1961 Gazette and section 3(1) recital](https://archive.org/download/in.gazette.e.1961.427/E-1934-1961-0102-86699.pdf#page=1) · [Act 27 of 1958 and section 3(1)](https://upload.wikimedia.org/wikipedia/commons/d/d2/Acts_of_the_Parliament_of_India_1958.pdf#page=138) · [Pinned record](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/central/gazette/1561/09/28/e.1961.427.md)

**Lean** · `mineral_oils_catalogue_date_reverses_the_act_and_notice_order` verifies the differing order relative to the Act's assent date.

### CE03. Three industry Gazette images restore the cited statutory addresses

The March 1955 Development Council order S.R.O. 606 cites section 6 in print. The catalogue reads section 0. The May 1957 investigation order S.R.O. 1745 and the November 1971 exemption amendment S.O. 5145 both print Act 65 of 1951. Their catalogue recitals read 85 of 1951 and 65 of 1051 respectively. The confirmed addresses are in the corresponding provisions of the Industries (Development and Regulation) Act. [Development Council order prints section 6](https://archive.org/download/in.gazette.e.1955.355/E-2212-1955-0085-101756.pdf#page=3) · [Section 6 creates Development Councils](https://www.dpiit.gov.in/static/uploads/2025/06/f9f7e4af10357751a809eb6fe1c9f39e.pdf#page=9) · [Investigation order prints Act 65 of 1951](https://archive.org/download/in.gazette.e.1957.587/E-2149-1957-0279-97546.pdf#page=1) · [Exemption order prints Act 65 of 1951](https://archive.org/download/in.gazette.e.1971.1164/E-1388-1971-0557-62522.pdf#page=1)

**Lean** · `industry_gazette_images_correct_three_transcribed_addresses` compares the Development Council section numbers and checks both printed number-year pairs against the parent Act identifier.

### CE04. The 1971 industry management-extension order prints the wrong Act year

S.O. 3251 gives the title year 1951 and section 18A(2), then prints Act 65 of 1931 in parentheses. The original page confirms that the year mismatch is in the printed order. Section 18A(2) supplies the duration provision in the identified parent Act. The effect of the extension depends on the law in force and the underlying order. [Extension order prints 65 of 1931](https://archive.org/download/in.gazette.e.1971.997/E-1387-1971-0444-62344.pdf#page=1) · [Section 18A and the duration provision](https://www.dpiit.gov.in/static/uploads/2025/06/f9f7e4af10357751a809eb6fe1c9f39e.pdf#page=18)

**Lean** · `industry_extension_notice_prints_a_mismatching_act_year` compares the number and year in the parenthetical citation with the title year and parent Act identifier.

### CE05. A 1957 postal rate notice prints the correct title and the wrong parenthetical year

S.R.O. 2943 invokes section 7 of the Indian Post Office Act, 1898 and prints 6 of 1398 in the same recital. The Department of Posts' copy gives Act 6 of 1898. A later Gazette under the same Act also gives the correct number-year pair. The first-recital queue retains the item while its parent section awaits the edition check used for that ledger. [Postal rate notice prints 6 of 1398](https://archive.org/download/in.gazette.e.1957.796/E-2152-1957-0440-97836.pdf#page=1) · [A later postal Gazette prints 6 of 1898](https://egazette.gov.in/WriteReadData/2024/251124.pdf#page=2) · [Department of Posts Act edition](https://www.indiapost.gov.in/VAS/DOP_RTI/TheIndianPostOfficeAct1898.pdf#page=5)

**Lean** · `postal_notice_title_and_parenthetical_act_year_disagree` checks the shared Act number and the discrepancy between the two printed years.

### CE06. Two company Gazettes give the correct Act year on the original page

G.S.R. 494 in 1958 cites section 594(1) for a foreign company's accounts. G.S.R. 117 in 1971 cites section 10E(2) for a Company Law Board appointment. Both original recitals identify Act 1 of 1956. The pinned recitals give 1966 and 1958 respectively. [Foreign-company accounts recital prints I of 1956](https://archive.org/download/in.gazette.e.1958.677/E-2098-1958-0019-94894.pdf#page=12) · [Company Law Board recital prints 1 of 1956](https://archive.org/download/in.gazette.e.1971.420/E-1385-1971-0013-61766.pdf#page=1) · [Companies Act identifier](https://nclt.gov.in/sites/default/files/basicpage/Companies_Act_1956.pdf#page=1)

**Lean** · `companies_gazette_images_correct_two_parenthetical_act_years` checks that both printed years match 1956 and that the two catalogue years differ.

## Regulation, commencement and statutory titles

### CE07. The 2008 gas-pipeline recital leaves out a word found in its own definition

G.S.R. 340(E) cites section 61 of the Petroleum and Natural Gas Regulatory Act, 2006 and gives the correct number, Act 19 of 2006. On the same page, regulation 2(1)(a) defines the Act using its full title, which includes “Board.” Section 61 gives the Board the regulation-making power. [Gas pipeline recital and its definition](https://archive.org/download/in.gazette.e.2008.406/E_246_2008_001.pdf#page=76) · [Statutory short title and identifier](https://www.pngrb.gov.in/pdf/Act/ACT_PNGRB.pdf#page=1) · [Section 61 regulation-making power](https://www.pngrb.gov.in/pdf/Act/ACT_PNGRB.pdf#page=32)

**Lean** · `gas_pipeline_recital_omits_board_from_the_defined_act_name` compares the two titles and checks the recital's Act identifier against the Act's identifier.

### CE08. The gas-pipeline regulations predate the separate commencement of section 16

The Supreme Court records that the Petroleum and Natural Gas Regulatory Board Act commenced generally on 1 October 2007, except for section 16. The Board published G.S.R. 340(E) in May 2008. Section 16 came into force on 15 July 2010. The judgment also describes the Delhi High Court's ruling on city or local distribution authorisations during the interval and discusses the separate operation of sections 16 and 17. The publication date and the availability of a particular authorisation power therefore require separate checks. [May 2008 pipeline regulations](https://archive.org/download/in.gazette.e.2008.406/E_246_2008_001.pdf#page=76) · [General commencement excludes section 16](https://api.sci.gov.in/supremecourt/2018/38582/38582_2018_2_1501_30394_Judgement_28-Sep-2021.pdf#page=34) · [Section 16 starts on 15 July 2010](https://api.sci.gov.in/supremecourt/2018/38582/38582_2018_2_1501_30394_Judgement_28-Sep-2021.pdf#page=35)

**Lean** · `gas_pipeline_regulations_precede_the_section16_commencement` orders the three recorded dates. The judgment supplies the legal context for the split commencement.

### CE09. Design institute instruments retain the singular short title after the amendment

Act 38 of 2019 substitutes the plural “Institutes” in the short title of Act 18 of 2014. The amendment commenced on 13 January 2020. The Ahmedabad Ph.D. ordinance published in August 2020 and the Director recruitment rules published in January 2021 still give the singular title with Act 18 of 2014. The citation comparison preserves the identity of the principal enactment across the change. [Amendment substitutes Institutes in the short title](https://www.nid.ac.in/sites/default/files/2022-01/nidactamend2019.pdf#page=3) · [Amendment commences on 13 January 2020](https://www.nid.ac.in/sites/default/files/2022-01/nidactamend2019.pdf#page=1) · [August 2020 ordinance uses the earlier title](https://egazette.gov.in/WriteReadData/2020/221361.pdf#page=9) · [January 2021 recruitment rules use the earlier title](https://egazette.gov.in/WriteReadData/2020/224127.pdf#page=4)

**Lean** · `design_instruments_postdate_the_plural_short_title` checks the date of each instrument against commencement of the amendment and compares the transcribed old and new short titles.

## Finance Act and historical duty authorities

### CE10. The Health Cess exemption moves from Bill clause 139 to Act section 141

The Finance Bill's declaration under the Provisional Collection of Taxes Act, 1931 includes clause 139. The April customs notification identifies the February exemption notification and replaces its reference to that Bill clause with section 141 of the Finance Act, 2020. The Act received assent in March. This sequence matters when reviewing references to a Bill provision given provisional effect. [Finance Bill declaration names clause 139](https://www.indiabudget.gov.in/budget2020-21/doc/Finance_Bill.pdf#page=51) · [Finance Act receives assent on 27 March](https://egazette.gov.in/WriteReadData/2020/218938.pdf#page=1) · [Enacted Health Cess provision](https://egazette.gov.in/WriteReadData/2020/218938.pdf#page=60) · [April Gazette substitutes the enacted section](https://egazette.gov.in/WriteReadData/2020/219029.pdf#page=2)

**Lean** · `health_cess_exemption_cross_reference_follows_enactment` orders the recorded February, March and April dates and checks the two statutory addresses and the Bill declaration's coverage of clause 139.

### CE11. A Finance Act corrigendum changes which sections start by notification

The Finance Act, 2020 as published on 27 March gives sections 116 to 129 and section 132 in section 1(2)(b). The 15 April corrigendum replaces that list with sections 118 to 131 and section 134. The printed change removes 116, 117 and 132 from the appointed-day list and adds 130, 131 and 134. A commencement review must account for the correction and the notifications made under that authority. [Original appointed-day list](https://egazette.gov.in/WriteReadData/2020/218938.pdf#page=1) · [Corrected appointed-day list](https://egazette.gov.in/WriteReadData/2020/219052.pdf#page=1)

**Lean** · `finance_2020_corrigendum_changes_the_appointed_day_list` computes both set differences for the printed ranges and individual section numbers.

### CE12. Protective duties under the former Tariff Act had a six-month Bill condition

The 1953 amendment to section 3A of the Indian Tariff Act, 1934 substituted the Tariff Commission in subsection (1) and rewrote subsection (3). A protective-duty notification under that power called for a Bill in Parliament by the relevant session unless the notification had been rescinded. The second proviso caused the notification to expire if the Bill failed to become law within six months of introduction. A February 1955 Gazette invokes section 3A(1) as applied to Pondicherry. The source confirms the trigger for the six-month clock. The fate of a particular notification depends on its Bill and subsequent instruments. [1953 amendment to section 3A](https://upload.wikimedia.org/wikipedia/commons/7/7e/Acts_of_the_Parliament_of_India_1953.pdf#page=8) · [Six months measured from introduction in Parliament](https://upload.wikimedia.org/wikipedia/commons/7/7e/Acts_of_the_Parliament_of_India_1953.pdf#page=9) · [February 1955 Pondicherry recital](https://archive.org/download/in.gazette.e.1955.100/E-2206-1955-0013-101257.pdf#page=6)

**Lean** · `tariff_protective_notice_has_a_six_month_bill_deadline` checks the failure-to-enact condition before and at six months in three examples. It uses the Bill's introduction as the elapsed-time origin.

## Reproduction and remaining coverage

Reconstruct the incoming queues using the [local-authority review](LOCAL-AUTHORITY-TRANSITIONS-AUDIT.md#reproduction-and-remaining-coverage). Download the source PDFs and supply adjacent UTF-8 page text marked `--- PDF N ---`. The checked excerpts on the original Gazette images and the scanned Act pages can be transcribed from the designated pages where the supplied text layer misreads a digit or omits a line. The source register gives the PDF digests and the page selector for each check. [Source register](data/central-edition-authority-citations/sources.csv) · [Checked page wording](data/central-edition-authority-citations/source-checklist.csv)

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first.csv documents vulnerabilities/data/central-edition-authority-citations first-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later.csv documents vulnerabilities/data/central-edition-authority-later-citations later-review

python vulnerabilities/tools/rebuild_gazette_queue.py first \
  previous-first.csv remaining-first.csv first-review/authority-resolutions.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  previous-later.csv remaining-later.csv later-review/reviewed-occurrences.csv
```

The audit has checked 16,441 of 19,334 first recitals and 13,573 of 14,630 later occurrences outside the original parent index. The two queues retain 2,893 and 1,057 entries. These totals apply to the pinned sources, with additional legislation and judicial decisions outside that record. [Expanded coverage](EXPANDED-AUDIT.md)
