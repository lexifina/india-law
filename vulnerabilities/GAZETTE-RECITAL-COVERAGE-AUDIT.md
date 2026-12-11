# Gazette recital coverage and legislative authority

The earlier Gazette scan took the first recognized power recital from an opening excerpt of each file. Scanning the full text with the same per-recital parser found **16,456 additional citation occurrences** in 4,660 records. Of these, 16,292 follow a later power formula and 164 come from a first formula or citation outside the old text window. The new review traces 6,672 of those occurrences to documented Act pages, including all 112 structural flags for Acts already in the snapshot's central index. It also traces 810 rows across 10 Acts in the original first-recital queue. [Additional scan counts](data/later-gazette-recitals/scope.json) · [Checked addresses by Act](data/later-gazette-recitals/review-totals.csv) · [Original queue dispositions](data/gazette-authority-followup/authority-resolutions.csv)

The input is India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. The scanner examines the same 65,332 Gazette and regulator records as the earlier run. It identifies recognized opening formulas, applies the existing 550-character authority parser to each, and excludes the occurrences already returned by the original scan using their locations in the normalized text. It preserves separate appearances of a citation in a multi-notice issue. Some appearances reproduce earlier notices, quote an authority or occur in a draft. The counts measure recognized citation occurrences. They leave legal effect to the source review. [Original coverage and limitations](EXPANDED-AUDIT.md) · [Additional structural dispositions](data/later-gazette-recitals/structural-dispositions.csv)

The new source review distinguishes enacted wording, statutory commencement, administrative notices, draft publication, different language versions and searchable-text errors. The statute-page match identifies the relevant locator. A later amendment, the identity of the decision-maker and an independent power can affect any conclusion about an individual instrument. The source cut-off is 10 December 2026. [Sources for the later-recital review](data/later-gazette-recitals/sources.csv) · [Sources for the first-recital review](data/gazette-authority-followup/sources.csv)

## Findings in later recitals

### AR01. A September repeal notice cites an omitted Land Revenue Code section

The third notice in Chhattisgarh Gazette No.445 of 4 September 2023 cites sections 258 and 98 to repeal the 1960 rules on assessment and reassessment of urban land. Both published languages give section 98. Section 10 of Act 8 of 2023 omitted that section on publication on 24 April 2023. Section 258 supplies general rulemaking power. The notice identifies the legacy rules by their own notification number, and the legal effect of citing the omitted provision remains open. [September Gazette, printed p.890](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2023-09-04.445/pdf/#page=2) · [April Act, commencement](https://www.indiacode.nic.in/bitstream/123456789/12752/3/land_revenue.pdf#page=229) · [April Act, section 10](https://prsindia.org/files/bills_acts/acts_states/chhattisgarh/1959/ActNo20of1959CHG.pdf#page=234) · [General rulemaking power](https://prsindia.org/files/bills_acts/acts_states/chhattisgarh/1959/ActNo20of1959CHG.pdf#page=92)

**Lean** · `later_land_notice_cites_a_section_omitted_before_publication` assumes the transcribed dates and section lists. It verifies that the notice follows the omission, cites section 98 and also cites section 258, which is outside the omission list.

### AR02. The 1958 Delhi election rule cites section 56 in the image

The searchable text of G.S.R. 391 gives section 66 of the Delhi Development Act, 1957. The original Gazette image prints section 56(1) read with clause (a) of subsection (2). Section 56 is the Central Government's rulemaking power. The source is the tenth recognized recital in the issue, and the flagged number is an extraction error. [Gazette image](https://archive.org/download/in.gazette.e.1958.672/E-2098-1958-0014-94889.pdf#page=26) · [Section 56](https://indiacode.gov.in/server/api/core/bitstreams/24622c22-e771-4ec6-9999-30e61151f9a8/content#page=28)

**Lean** · `delhi_notice_matches_the_rulemaking_section_in_the_image` checks agreement between the printed section and the Act and inequality with the extracted number. The Gazette image and parent Act supply the readings.

### AR03. Several additional structural flags identify provisions present in official texts

The National Highways Act compilation contains section 8A, which supplies the power to enter development and maintenance agreements. The Coal Mines (Special Provisions) Act contains section 6(6), which covers the nominated authority's terms and conditions of service. Section 16 of the Public Examinations (Prevention of Unfair Means) Act is a Central Government rulemaking provision. Section 10A(1) of the Delimitation Act provides for deferral. These addresses account for clusters of flags from the version or coverage of the pinned section index. [National Highways Act](https://morth.gov.in/backend/documents/uploaded/1755664959_AAA1956____48.pdf#page=6) · [Coal Mines Act](https://archive.org/download/in.gazette.central.e.2015-03-30.163328/163328.pdf#page=6) · [Public Examinations Act](https://egazette.gov.in/WriteReadData/2024/252006.pdf#page=6) · [Delimitation Act](https://www.legislative.gov.in/static/uploads/2025/07/9a2896a959d2c01987cf0adafc7932d7.pdf#page=5)

**Lean** · `four_sampled_locator_flags_have_matching_enacted_addresses` checks that the four reviewed addresses are absent from the modeled index sample and present in the list transcribed from the Acts. The PDF review supplies the contents of both lists. The other structural occurrences have page-level dispositions in the ledger.

### AR04. The July 2023 GST Gazette contains two October commencement clauses

Two later notices in the 31 July issue invoke section 158A of the Central Goods and Services Tax Act and section 16(4) of the Integrated Goods and Services Tax Act. The first identifies consent-based information recipients. The second specifies the zero-rated supply refund route covered by the notice. Both appoint 1 October 2023 for operation. The official consolidated Acts identify that date for the corresponding legislative provisions. [Section 158A notification](https://egazette.gov.in/WriteReadData/2023/247740.pdf#page=3) · [Zero-rated supply notification](https://egazette.gov.in/WriteReadData/2023/247740.pdf#page=6) · [Second appointed date](https://egazette.gov.in/WriteReadData/2023/247740.pdf#page=7) · [Section 158A](https://indiacode.gov.in/server/api/core/bitstreams/a348c7f5-37ea-4e15-8d06-93ca42daf206/content#page=119) · [Section 16](https://indiacode.gov.in/server/api/core/bitstreams/c34dadd9-0609-4cd5-89c5-2f6750daa70b/content#page=17)

**Lean** · `two_july_gst_notices_operate_on_the_new_powers_start_day` compares the publication date, the modeled commencement of the statutory powers and the operative days in both notices. It assumes the dates transcribed from the Gazette and amendments. Any separate question about anticipatory rulemaking depends on the enabling law.

### AR05. Two Dindigul plan variations print subsection 32(74)

The 11 and 18 December 2019 issues both visibly print “sub-section(74)” for the Dindigul Local Planning Area. The two notices are separate variation instruments. The same page of the earlier issue prints subsection (4) in another plan notice. Section 32(4) supplies the Gazette variation power. The Dindigul notices also invoke the same 2009 delegation order. The printed first locator is wrong in both. [December 11 Gazette](https://www.stationeryprinting.tn.gov.in/gazette/2019/50_VI_1.pdf#page=3) · [December 18 Gazette](https://www.stationeryprinting.tn.gov.in/gazette/2019/51_VI_1.pdf#page=6) · [Section 32(4)](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1972/1972Tamil%20Nadu35.pdf#page=48)

**Lean** · `both_dindigul_notices_cite_an_absent_subsection` checks both printed values against the modeled section 32 list and verifies that subsection (4) is in the list. It assumes the printed transcriptions and the statutory numbering. The proof leaves the legal effect of the separate delegation citation open.

## Insurance and intermediary regulation

### AR06. The intermediary cancellation grounds print two incorrect Act numbers

Act 40 of 2025 section 40(iii) inserts the new grounds in Insurance Act section 42D(6). The Gazette margins print 4 of 1999 beside the Insurance Regulatory and Development Authority Act in clause (i) and 3 of 1956 beside the Life Insurance Corporation Act in clause (ii). The principal Acts are 41 of 1999 and 31 of 1956, and the April India Code compilation reproduces both incorrect numbers beside the correct titles. [Enacted amendment](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=15) · [IRDA Act](https://indiacode.gov.in/server/api/core/bitstreams/37b36770-7b0f-4fc7-a6c8-3d2341917dcf/content#page=1) · [LIC Act](https://indiacode.gov.in/server/api/core/bitstreams/aab48547-35d1-4ec1-9b79-5171d29068b9/content#page=1) · [April compilation](https://indiacode.gov.in/server/api/core/bitstreams/286a13a9-69c5-467f-801c-b74c4636947d/content#page=59)

**Lean** · `both_cancellation_references_have_the_wrong_act_number` pairs the two identifiers in the Gazette margins with the identifiers on the principal Acts. It verifies that both numbers differ and both years match.

### AR07. The February commencement notice excludes the common-officer amendment

S.O. 490(E) appoints 5 February 2026 for commencement of Act 40 of 2025 except section 25, which substitutes the common-officer restriction in Insurance Act section 32A. The downloadable April India Code compilation carries the earlier life-insurance wording. A separately indexed April copy prints the replacement and dates it from 5 February. [February notice](https://egazette.gov.in/WriteReadData/2026/269804.pdf#page=2) · [Section 25](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=12) · [Downloadable compilation](https://indiacode.gov.in/server/api/core/bitstreams/286a13a9-69c5-467f-801c-b74c4636947d/content#page=41) · [Indexed April copy](https://www.indiacode.nic.in/bitstream/123456789/2304/1/A1938-04.pdf#page=41)

**Lean** · `february_insurance_order_excludes_the_common_officer_amendment` uses section 25 as the exception specified in S.O. 490(E). It verifies that this notice excludes the common-officer amendment and includes section 24.

### AR08. The LIC Act application list still cites omitted section 27A

Act 40 of 2025 substitutes Insurance Act section 27 and omits sections 27A to 27D. The same amendment edits the list in LIC Act section 43(2), which still names section 27A. Section 43(2) provides for application through a Gazette direction, and subsection (3) permits directions covering other provisions and subordinate instruments. [Investment provision](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=9) · [Omissions](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=12) · [LIC application-list amendments](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=24) · [LIC Act section 43](https://indiacode.gov.in/server/api/core/bitstreams/aab48547-35d1-4ec1-9b79-5171d29068b9/content#page=40)

**Lean** · `lic_application_list_retains_an_omitted_insurance_section` uses the retained locator in LIC Act section 43(2) and the four investment sections listed for omission. It verifies that section 27A is in that list and section 27 falls outside it.

### AR09. The April heading to section 104 drops a surviving provision

Act 40 of 2025 section 60 directs the deletion of sections 27A, 27B and 27D from the heading and body of Insurance Act section 104. The April India Code heading also drops section 27. The operative sentence and the September IRDAI delegation table both name sections 27 and 27E. [Enacted deletions](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=19) · [April heading and operative text](https://indiacode.gov.in/server/api/core/bitstreams/286a13a9-69c5-467f-801c-b74c4636947d/content#page=85) · [September delegation table](https://egazette.gov.in/WriteReadData/2026/276314.pdf#page=3)

**Lean** · `insurance_heading_loses_a_section_preserved_in_the_operative_text` uses the section numbers printed in the April heading and the operative sentence. It verifies that section 27 appears in the sentence and is absent from the heading, which retains section 27E.

### AR10. The April public-company definition points to public financial institutions

Act 40 of 2025 section 3(xiv) changes the public-company cross-reference in Insurance Act section 2(16) from Companies Act section 2(72) to section 2(71). The April India Code compilation prints clause (72), and its footnote treats clause (71) as the outgoing text. The Companies Act defines public company in clause (71) and public financial institution in clause (72). [Enacted correction](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=4) · [April definition and footnote](https://indiacode.gov.in/server/api/core/bitstreams/286a13a9-69c5-467f-801c-b74c4636947d/content#page=19) · [Companies Act definitions](https://indiacode.gov.in/server/api/core/bitstreams/95902c38-5947-4457-a431-5062e234cab0/content#page=26)

**Lean** · `insurance_consolidation_points_to_the_financial_institution_clause` uses the enacted and consolidated locators and the Companies Act’s financial-institution locator. It verifies that the consolidation points to clause (72) and that the enacted locator is different.

### AR11. The repository penalty row has a blank assignee cell

Row 6 of the September IRDAI delegation notice lists penalties under clauses 48 to 53 of the 2015 insurance repository guidelines. In the Hindi and English tables, the merged assignee cell ends after row 5, and row 6 has its own blank cell. The note below the table addresses residual directions under Insurance Act section 34. [Hindi table](https://egazette.gov.in/WriteReadData/2026/276314.pdf#page=2) · [English table](https://egazette.gov.in/WriteReadData/2026/276314.pdf#page=3)

**Lean** · `repository_penalty_is_outside_the_merged_assignee_cell` uses the row boundaries visible in the Gazette. It verifies that the merged cell covers row 5 and excludes the repository penalty row.

### AR12. The delegation table describes a broader class under section 102

Row 2 of the September IRDAI notice describes the power to penalise “any person” for a listed failure. The substituted Insurance Act section 102 specifies insurers and insurance intermediaries as the subjects of that power. The table cites section 102 as the source of the delegated power. [September delegation table](https://egazette.gov.in/WriteReadData/2026/276314.pdf#page=3) · [Substituted section 102](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=18) · [Consolidated section 102](https://indiacode.gov.in/server/api/core/bitstreams/286a13a9-69c5-467f-801c-b74c4636947d/content#page=85)

**Lean** · `delegation_summary_uses_a_broader_person_class_than_section_102` reads “any person” as including a person outside the two specified statutory classes and takes the statutory list from section 102. It verifies that the summary includes that class and the statutory list excludes it.

### AR13. The superannuation exemption cites the 1961 Act after its repeal

From 5 February 2026, Insurance Act section 118(d)(i) refers to the definition of an approved superannuation fund in the Income-tax Act, 1961, and the April compilation carries that citation. The Income-tax Act, 2025 repealed the 1961 Act from 1 April 2026 and supplies the corresponding definition in section 2(10). Section 536 preserves specified approvals and earlier proceedings, and section 8 of the General Clauses Act addresses references after repeal and re-enactment subject to a contrary intention. [Amended exemption](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=23) · [February commencement](https://egazette.gov.in/WriteReadData/2026/269804.pdf#page=2) · [April compilation](https://indiacode.gov.in/server/api/core/bitstreams/286a13a9-69c5-467f-801c-b74c4636947d/content#page=99) · [April commencement](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=1) · [Successor definition](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=3) · [Repeal and savings](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=491) · [General Clauses Act section 8](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/1897.10.pdf#page=10)

**Lean** · `insurance_tax_reference_precedes_repeal_of_its_named_act` takes the named Act year from the exemption and the two dates from the commencement and repeal provisions. It verifies that the 1961 Act reference took effect before the repeal date.

### AR14. The April compilation changes the pronoun in a director’s life policy

Act 40 of 2025 section 2(b) directs changes to pronouns that refer to the insurer. In Insurance Act section 29(2), the condition concerns a policy issued to a director on his own life. The April India Code compilation changes “his” to “its” in that condition and attributes the change to section 2. [Pronoun instruction](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=2) · [Earlier wording](https://thc.nic.in/Central%20Governmental%20Acts/Insurance%20Act%2C1938.pdf#page=37) · [April wording and footnote](https://indiacode.gov.in/server/api/core/bitstreams/286a13a9-69c5-467f-801c-b74c4636947d/content#page=39)

**Lean** · `insurance_consolidation_changes_a_pronoun_referring_to_the_director` takes the director as the referent under section 29(2) and uses the insurer-only scope in section 2(b). It verifies that the pronoun changed outside the scope of that instruction.

## Chhattisgarh municipal and land law

### AR15. The October ordinance supplied authority for the January administrator recital

Municipalities Ordinance 1 of 2024 commenced on publication on 30 October. Section 4 inserted section 36(5), applying section 328 for up to six months when a municipal term expires before reconstitution. The 2 January 2025 appointment notice cites that pair. Act 3 of 2025 restated the provision on 17 January and repealed the ordinances. A parallel Corporation ordinance supplied section 20(5), read with section 423, for the 31 December 2024 Corporation notice. [Municipalities ordinance, commencement](https://khabarchalisa.com/wp-content/uploads/2024/11/filecs-1-1250004.pdf#page=4) · [Municipalities ordinance, section 4](https://khabarchalisa.com/wp-content/uploads/2024/11/filecs-1-1250004.pdf#page=6) · [2 January appointment recital](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2025-01-02.3/pdf/#page=3) · [January Act, section 15](https://prsindia.org/files/bills_acts/acts_states/chhattisgarh/2003/2003CG5.pdf#page=55) · [January Act, section 24](https://prsindia.org/files/bills_acts/acts_states/chhattisgarh/2003/2003CG5.pdf#page=60) · [Corporation ordinance, section 4](https://khabarchalisa.com/wp-content/uploads/2024/11/filecs-2-1250005.pdf#page=6) · [Corporation appointment recital](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2024-12-31.890/pdf/#page=2)

**Lean** · `municipal_ordinance_bridges_the_period_before_reenactment` assumes the October commencement, the 2 January notice date and the 17 January reenactment. It checks their sequence for the Municipalities Act.

### AR16. Balod’s administrator appointment date repeats the council’s first meeting date

Row 21 of Gazette No.3 gives 6 January 2020 for Balod Municipal Council’s first meeting and 5 January 2025 for the end of its term. Both language versions print 6 January 2020 again in the administrator appointment column. The neighboring rows with the same expiry date give 6 January 2025. The published 8 January correction concerns Gourela. The date on which Balod’s administrator took charge remains unverified. [Hindi table, printed p.6](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2025-01-02.3/pdf/#page=2) · [English table, printed 6(3)](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2025-01-02.3/pdf/#page=5) · [Gourela correction](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2025-01-08.31/pdf/#page=2)

**Lean** · `balod_appointment_column_repeats_a_date_before_term_expiry` assumes the three dates as printed. It checks that the appointment date repeats the first meeting date and precedes term expiry.

### AR17. The voter qualification provision points to the former Mayor definition

Explanation 2 to section 30 of the Chhattisgarh Municipalities Act refers to Corporation Act section 5(34-a) for the meaning of municipal area. The companion 2019 Corporation amendment placed the Mayor definition in clause (34-a) and municipal area in clause (34-b). Act 4 of 2025 omitted clause (34-a). Act 3 of 2025 removed clause (a) and added clause (e) of Municipalities section 30, leaving the explanation’s cross-reference in the text. [Municipalities amendment, Explanation 2](https://prsindia.org/files/bills_acts/acts_states/chhattisgarh/2003/2003CG5.pdf#page=19) · [Corporation definitions as amended in 2019](https://indiacode.gov.in/server/api/core/bitstreams/5fe7e8db-55a1-428b-b807-c0c6cf807776/content#page=245) · [2025 Corporation omission](https://indiacode.gov.in/server/api/core/bitstreams/5fe7e8db-55a1-428b-b807-c0c6cf807776/content#page=279) · [2025 Municipalities amendments to section 30](https://prsindia.org/files/bills_acts/acts_states/chhattisgarh/2003/2003CG5.pdf#page=52)

**Lean** · `municipal_voter_rule_points_to_the_mayor_definition` assumes the three clause addresses from the Acts. It checks that the printed reference matches the former Mayor clause and differs from the municipal area clause.

### AR18. The final Bhumiswami rules add legal heirs after the draft consultation

Chhattisgarh Gazette No.654 of 14 November 2022 published draft rules under Land Revenue Code sections 158(4) and 258 and gave readers fifteen days to object. The corpus assigns that date as `in_force` from a commencement sentence inside the draft. The same departmental file number appears in Gazette No.118 of 31 March 2023, which makes the final rules. Final rule 4(1) expressly includes the government lessee’s legal heirs among eligible applicants. [November draft, p.4](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2022-11-14.654/pdf/#page=4) · [March final rules, p.6](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2023-03-31.118/pdf/#page=6)

**Lean** · `chhattisgarh_final_land_rules_have_a_distinct_stage_and_beneficiary_text` assumes the consultation and final publication labels and the two rule 4(1) readings. It verifies the stage and applicant differences.

### AR19. The July exemption follows the replacement of the first proviso

The September 2022 exemption used the first proviso to section 59(2) for new micro and small industries. Act 10 of 2026 substituted a proviso authorising exemptions for the prevailing Industrial Development Policy and other departmental policies or schemes. It commenced on Gazette publication on 28 April 2026. The July 2026 notice expressly supersedes the 2022 notification and extends the stated relief to additional eligible uses, including logistics facilities. [September 2022 exemption](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2022-09-14.575/pdf/#page=1) · [April Act, commencement](https://prsindia.org/files/bills_acts/acts_states/chhattisgarh/1959/ActNo20of1959CHG.pdf#page=258) · [April Act, substituted proviso](https://prsindia.org/files/bills_acts/acts_states/chhattisgarh/1959/ActNo20of1959CHG.pdf#page=259) · [July 2026 superseding notice](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2026-07-03.361/pdf/#page=2)

**Lean** · `chhattisgarh_new_land_notice_follows_the_enabling_amendment` assumes the three Gazette dates. It checks that the April amendment falls between the September 2022 and July 2026 exemption notices.

## Employees’ State Insurance and Census

### AR20. The ESI exemption heading retains the earlier retrospective language

Section 91A in the India Code consolidation retains the heading “Exemptions to be either prospective or retrospective.” Section 21 of the 2010 amendment replaced the operative phrase with “prospectively,” effective 1 June 2010. The heading therefore still describes a power that the amended operative sentence narrowed. [India Code, section 91A](https://indiacode.gov.in/server/api/core/bitstreams/ed98c1e6-abc1-40f0-b101-a9142633b49c/content#page=41) · [2010 amendment](https://prsindia.org/files/bills_acts/acts_parliament/2010/the-employees-state-insurance-%28amendment%29-act%2C-2010.pdf#page=6) · [Commencement](https://prsindia.org/files/bills_acts/acts_parliament/2010/the-employees-state-insurance-%28amendment%29-act%2C-2010.pdf#page=1)

**Lean** · `esi_91a_heading_retains_the_earlier_retrospective_language` takes the recorded presence of retrospective language in the heading and its absence from the operative sentence as inputs. It checks that those two readings differ.

### AR21. Kerala published six ESI exemptions after repeal and used the former officer title

Kerala’s exemption order for the State Road Transport Corporation is dated 6 November 2025 and appeared in the Gazette on 23 December, after the Act’s repeal on 21 November. Its six notices cover one year in 2014–15 and five annual periods from October 2017 to September 2022. The conditions name an “Inspector” under section 45(1), where the 2010 amendment substituted “Social Security Officer.” The explanatory note records a High Court direction to consider the application, whose filing date remains unverified. [Kerala Gazette masthead and order](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2025-12-23.extraordinary-45299/pdf/#page=1) · [Exemption conditions](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2025-12-23.extraordinary-45299/pdf/#page=4) · [Last exemption](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2025-12-23.extraordinary-45299/pdf/#page=12) · [Explanatory note](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2025-12-23.extraordinary-45299/pdf/#page=14) · [Amended officer title](https://indiacode.gov.in/server/api/core/bitstreams/ed98c1e6-abc1-40f0-b101-a9142633b49c/content#page=21) · [Repeal commencement](https://egazette.gov.in/WriteReadData/2025/267882.pdf#page=2)

**Lean** · `esi_kerala_exemption_spans_the_repeal_and_uses_the_former_officer_title` compares the order, repeal, and Gazette dates and the two officer titles. It places repeal between the order and publication and confirms the title mismatch.

### AR22. The ESI staff draft follows the Code’s consultation procedure

Section 97(2A) of the former ESI Act exempted staff regulations under section 97(2)(xxi) from previous publication, and the 2023 staff regulations cited that exception. The November 2026 replacement draft invokes section 158 of the Code on Social Security and allows 45 days for representations. Its enclosed commencement clause refers to Gazette publication. Section 158 assigns operative effect to final publication. [Former ESI Act, section 97(2A)](https://indiacode.gov.in/server/api/core/bitstreams/ed98c1e6-abc1-40f0-b101-a9142633b49c/content#page=46) · [2023 regulations](https://egazette.gov.in/WriteReadData/2023/246696.pdf#page=50) · [2026 consultation notice](https://egazette.gov.in/WriteReadData/2026/278184.pdf#page=132) · [Draft commencement clause](https://egazette.gov.in/WriteReadData/2026/278184.pdf#page=133) · [Code, section 158](https://www.labour.gov.in/static/uploads/2025/07/b0620548445580767b5c0d18c95c26f7.pdf#page=96)

**Lean** · `esi_staff_draft_uses_the_code_previous_publication_route` takes the old staff exemption, the current previous-publication requirement, and the printed draft status as inputs. It checks the change in requirement and identifies the November notice as consultation.

### AR23. Kerala cites Census record restrictions in its public cooperation notice

Kerala’s 7 May 2026 notice invokes section 15 of the Census Act and rule 8(ii) to direct the public to furnish accurate information. Section 15 governs access to census records and their admissibility in evidence. Section 8(2) sets the duty to answer, and rule 8(ii) directs States to publish cooperation notices. [Kerala notice](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-05-07.extraordinary-48471/pdf/#page=1) · [Section 8(2) extract](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-05-07.extraordinary-48471/pdf/#page=2) · [Section 15 extract](https://egazette.servantsofknowledge.in/details/in.gazette.keralacompose.2026-05-07.extraordinary-48471/pdf/#page=4) · [Census Rules, rule 8(ii)](https://censusindia.gov.in/nada/index.php/catalog/47079/download/51325/Act_06.pdf#page=19)

**Lean** · `kerala_census_recital_cites_inspection_instead_of_answer_duty` uses the opening citation and the recorded addresses of the two statutory provisions. It checks that the cited section matches the inspection provision and differs from the section containing the duty to answer.

### AR24. The English regional Census notice shares its number with a highway notice

The 5 September 2026 regional Census notice prints 4918 in Hindi and S.O. 4729(E) in English. The English number repeats the Gazette issue number printed in the masthead. A separate highway acquisition notice dated 25 August 2026 also prints S.O. 4729(E). [Census Gazette Hindi and masthead](https://egazette.gov.in/WriteReadData/2026/276016.pdf#page=1) · [Census Gazette English](https://egazette.gov.in/WriteReadData/2026/276016.pdf#page=2) · [Highway Gazette](https://egazette.gov.in/WriteReadData/2026/275821.pdf#page=5)

**Lean** · `census_english_notification_number_also_belongs_to_a_highway_notice` compares the three printed numbers. It verifies the match with the highway notice and the difference between the Census language versions.

### AR25. Rajasthan’s houselisting notice cites section 17 and gives conflicting lead times

Both languages of Rajasthan’s 22 January Gazette cite section 17, which governs statistical abstracts. The Central houselisting notice invokes section 17A and rules 6A and 6D. Rajasthan’s English text prints rules 6(a) and 6(d) and describes self-enumeration as starting 30 days before visits. Its Hindi text uses rules 6A and 6D and describes the 15 days immediately before visits, which matches the printed dates of 1–15 May for self-enumeration and 16 May for the start of visits. [Rajasthan bilingual recital](https://egazette.servantsofknowledge.in/details/in.gazette.rajasthan_extraordinary.2026-01-22.5117220/pdf/#page=1) · [Rajasthan dates](https://egazette.servantsofknowledge.in/details/in.gazette.rajasthan_extraordinary.2026-01-22.5117220/pdf/#page=2) · [Central houselisting notice](https://egazette.gov.in/WriteReadData/2026/269171.pdf#page=2) · [Census Act, sections 17 and 17A](https://censusindia.gov.in/nada/index.php/catalog/47079/download/51325/Act_06.pdf#page=11)

**Lean** · `rajasthan_housing_census_print_uses_a_different_section_and_rule_structure` compares the printed section with the houselisting authority and the rule labels across both languages. The dated schedule comparison comes from the Gazette.

### AR26. Haryana names the State as declarant under Census Act section 3

Haryana’s July 2025 declaration and November 2026 operational notice cite section 3 and name the Haryana Government as the declarant. Section 3 assigns the declaration to the Central Government. Rules 8(i) and 8(iii) provide for State republication of the Central declaration and dates. [July Haryana declaration](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2025-07-01.Extra-Ordinary_8793-R-5-2025-5789/pdf/#page=1) · [November Haryana notice](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-11-10.Extra-Ordinary_3238-R-3-2026-6814/pdf/#page=2) · [Census Act, section 3](https://censusindia.gov.in/nada/index.php/catalog/47079/download/51325/Act_06.pdf#page=3) · [Census Rules, rule 8](https://censusindia.gov.in/nada/index.php/catalog/47079/download/51325/Act_06.pdf#page=19)

**Lean** · `haryana_recital_names_a_different_declarant_from_section_three` compares the printed State actor with the Central actor named in section 3. The comparison establishes a difference in attribution. The instruments’ validity remains open.

### AR27. Rajasthan’s questionnaire annex adds a number to S.O. 353(E)

Rajasthan’s 30 January Gazette cover notice identifies the Central houselisting questionnaire as S.O. 353(E). The English annex prints “S.O.161 353(E).” The original Central Gazette and the Dadra and Nagar Haveli and Daman and Diu republication both print S.O. 353(E). [Rajasthan cover notice](https://egazette.servantsofknowledge.in/details/in.gazette.rajasthan_extraordinary.2026-01-30.5117339/pdf/#page=1) · [English annex](https://egazette.servantsofknowledge.in/details/in.gazette.rajasthan_extraordinary.2026-01-30.5117339/pdf/#page=3) · [Central original](https://egazette.gov.in/WriteReadData/2026/269528.pdf#page=3) · [Dadra republication](https://cdnbbsr.s3waas.gov.in/s371e09b16e21f7b6919bbfc43f6a5b2f0/uploads/2026/02/20260210740224212.pdf#page=4)

**Lean** · `rajasthan_questionnaire_annex_retains_an_extra_notification_number` takes the printed lists of numbers as inputs. It checks that the annex differs from the Central list and still contains 353.

## Historical and current insurance locator checks

### AR28. Two historical Gazettes misstate the Insurance Act identifier

S.R.O. 795 of 1950 names the Insurance Act, 1938 and prints “Act IV of 1988”. S.R.O. 2631 of 1957 also names the 1938 Act and prints “1 of 1938”. Both identifiers are visible in the Gazette scans, and the principal Act is 4 of 1938. [1950 Gazette](https://archive.org/download/in.gazette.e.1950.134/E-2351-1950-0066-109196.pdf#page=1) · [1957 Gazette](https://archive.org/download/in.gazette.e.1957.754/E-2152-1957-0405-97794.pdf#page=1) · [Principal Act identifier](https://indiacode.gov.in/server/api/core/bitstreams/286a13a9-69c5-467f-801c-b74c4636947d/content#page=1)

**Lean** · `two_historical_insurance_notices_misstate_the_act_identifier` uses the two number-and-year pairs from the Gazette images and the principal Act’s identifier. It verifies that each of the two printed pairs differs from Act 4 of 1938.

### AR29. The IFSCA premium definition calls clause (13BC) a subsection

The final 2026 IFSCA premium amendment cites “sub-section (13BC)” of Insurance Act section 2. Act 40 of 2025 section 3(xii) inserted the premium definition as clause (13BC), and the number and subject identify the intended definition. The enabling recital separately gives the premium rulemaking address in section 114A(2)(zaa). [Final IFSCA amendment](https://egazette.gov.in/WriteReadData/2026/276000.pdf#page=2) · [Enacted premium definition](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=4) · [Premium rulemaking authority](https://indiacode.gov.in/server/api/core/bitstreams/286a13a9-69c5-467f-801c-b74c4636947d/content#page=97)

**Lean** · `ifsca_premium_regulation_uses_the_wrong_kind_of_locator` uses the unit labels in the regulation and the enacted amendment for the shared address (13BC). It verifies that the regulation’s subsection label differs from the Act’s clause label.

## Reproduction and remaining coverage

Fetch the pinned corpus and run the original Global Law and cross-Act commands in the [expanded audit](EXPANDED-AUDIT.md#reproduce). The existing first-recital output reproduced byte for byte. The additional scanner can then be run without modifying that ledger.

```sh
python vulnerabilities/tools/scan_additional_gazette_recitals.py \
  india-law-pinned later-recital-repro

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  later-recital-repro/additional-authority.csv documents \
  vulnerabilities/data/later-gazette-recitals later-recital-review

python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  first-recital-repro/authority.csv documents \
  vulnerabilities/data/gazette-authority-followup first-recital-review

lean -DwarningAsError=true vulnerabilities/lean/IndiaAdditionalGazetteRecitals.lean
```

Use the PDF filenames, checksums and URLs in the two source registers. Extract UTF-8 page text into adjacent files with `--- PDF N ---` markers. OCR is needed for the selected image-only Public Examinations Act and Chhattisgarh amendment pages, and the specified image-only Gazette comparisons. For printed digit, clause and table discrepancies inspect the linked page images. Source edition, date and legal classification are premises of the formal models.

The Global Law snapshot replay reproduced 7,030 candidate flags over 102,255 pinned records and passed all 29 upstream tests. The first-recital replay still produces 1,162 cross-Act candidates and 202 structural enabling-authority flags. The 29 new Lean theorems correspond to the numbered cases above. [Lean file](lean/IndiaAdditionalGazetteRecitals.lean)

The original first-recital queue now has 10,627 of 19,334 rows checked, with 8,707 open. The additional scan started a separate pool of 14,630 out-of-index occurrences. This pass matches 6,560 of that pool to checked statute pages. 8,070 additional out-of-index occurrences remain. Both measures concern the pinned material and the stated detection criteria. They leave room for further findings in other sources, in unrecognized citation forms and in the legal operation of otherwise correct addresses.

AI assisted with scanning, source review, drafting and formalization.
