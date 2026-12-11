# Expanded India legislative audit

This pass extends the [first reference audit](README.md) to the five legislative trees in India Law at commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. It uses the Global Law detectors pinned at `f2c98dd20ed447881b3e22f94c51c840faf89025` and India-specific readers for dates, notices, cross-references and forms. The additional findings and [Lean theorems](lean/IndiaExpanded.lean) cover printed mismatches, dormant provisions, and defects already addressed by a court or later legislation. The source review date is 8 December 2026. [India corpus description](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/README.md) · [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md)

## Coverage and detector results

The snapshot scan read **102,255 Markdown records**. It covered 45,677 central records, 52,293 state records, 2,238 union-territory Gazette records, 1,547 regulator records and 500 Constitution records. State Acts in the corpus come from Goa and Maharashtra. Gazette records extend to 25 states and five union territories. These counts include amendments, ordinances, historical gazettes and schedules held in those trees. A file count measures corpus coverage. Gazette collections can contain historical, superseded and administrative instruments. The corpus itself supplies only part of Indian legislation and some enactments appear in a single edition. [Corpus coverage and backlog](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/README.md) · [Run totals](data/expanded-summary.json)

| Check | Input and result |
| --- | --- |
| Lapsed time limits | 2,256 date flags across the snapshot, using the Global Law parser with Indian ordinal date forms |
| Repealed placeholders and missing subdivisions | 18 placeholder flags and 423 subdivision flags over 31,974 numbered provision files in the Constitution and central and state Acts |
| Penalty references to omitted provisions | 0 candidates from Global Law's generalized dead-fine detector over the numbered files. The generalized detector covers the class of defect targeted by the German fine catalogue check |
| Duplicate numbering and form codes | 1,044 duplicate-number flags and one same-code pair on two differently numbered forms |
| Replaced currencies and publisher notes | 959 currency flags and 151 publisher-note flags. The currency screen includes annas, pice, pies and naye paise |
| Repealed Acts cited elsewhere | 1,162 occurrences in 889 files from a checked register of 40 titles, including the four labour-code repeal groups and the 1961 income-tax Act. This adapts the Spanish cross-Act repeal check |
| Missing or wrong enabling provision | 65,332 Gazette and regulator files screened. Of 26,354 recognized recital citations, 7,020 resolved to a unique indexed central title and 202 flagged a missing section file or subsection marker. The initial scan left 19,334 citations outside the parent Act index |
| Commencement before publication | 2,178 stated-date flags from texts with publication metadata. Separately, upstream trailer checks yielded 395 flags from 972 comparable archived enactments across central, Goa and Maharashtra releases |
| Deleted references | 233 candidates in Maharashtra's dated editions and zero in the earlier central archive. The Maharashtra results compare actual trees and include files removed by extraction or recodification of an edition |
| Repeal gaps, same-day changes, stale amounts and late extensions | The upstream history detectors returned zero for both compared archives. The central archive supplies additions. The state archive supplies comparison across reprints plus seven modified files labelled as enactments, traced to two different Acts grouped in one corpus folder. Coverage of enacted before-and-after changes in these runs is insufficient to rule out those defects |
| Organic-law reserve | Global Law's check concerns Spain's organic-law category. The Indian constitutional example below uses the Supreme Court's ruling on the specific transition of state tax powers |

The audit has checked 16,441 of the 19,334 first-recital citations outside the original parent index. That total includes 14,418 source-text reviews and 2,023 catalogue matches that locate a section in the captured official edition. The queue retains 2,893 rows. [PDF and catalogue review](INDIA-CODE-GAZETTE-AUTHORITY-AUDIT.md) · [Central-edition review](CENTRAL-AUTHORITY-EDITIONS-AUDIT.md)

The full-text extension found 16,456 additional occurrences, including 112 structural flags for centrally indexed Acts. The audit has checked all 112 structural flags and 13,573 of the 14,630 occurrences outside the index. The latter total includes 12,875 source-text reviews and 698 catalogue matches, with 1,057 occurrences still in that queue. [Reproducible queue reconstruction](CENTRAL-AUTHORITY-EDITIONS-AUDIT.md#reproduction-and-remaining-coverage)

Flags are candidates. The cross-Act and enabling-power checks use exact titles and subsection markers where present. The repeal register and opening-recital parser give a bounded comparison. Review checks the law at the relevant date, including re-enactment, savings and independent grants of power. The current-text run yielded 7,030 flags across its own checks. The repeal, authority and history runs have different units and overlap with those checks. [Detector descriptions](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [General Clauses Act, sections 6, 8 and 24](https://www.indiacode.nic.in/bitstream/123456789/2328/1/189710.pdf)

## Confirmed cases

### Insolvency and Bankruptcy Code, 2016, section 239(2)(g)–(i)

Three rulemaking entries cite the wrong address. The July 2026 India Code consolidation still prints all three. S.O. 4126(E) brought these entries and section 79 into force for personal guarantors to corporate debtors starting 1 December 2019. The bankruptcy rules actually made in 2019 use the corresponding substantive entries in section 79. Section 239(1) also provides general rulemaking power. [India Code, section 239](https://indiacode.gov.in/server/api/core/bitstreams/bf689ae0-08e3-47e2-92f2-1711a774254e/content#page=144) · [Section 79](https://indiacode.gov.in/server/api/core/bitstreams/bf689ae0-08e3-47e2-92f2-1711a774254e/content#page=88) · [S.O. 4126(E)](https://ibbi.gov.in/uploads/legalframwork/1fb8c2b785f35a5126c58a2e567be921.pdf#page=2) · [G.S.R. 855(E), preamble and rules 4–5](https://ibbi.gov.in/webadmin/pdf/whatsnew/2019/Nov/213963-32-73_2019-11-16%2000%3A23%3A12.pdf#page=22)

| Entry | Printed reference | Matching provision | Lean theorem |
| --- | --- | --- | --- |
| (g), prescribed relatives | Explanation (ii) to section 79(1), the tribunal definition | Explanation (ii) to section 79(2), the associate definition | `ibc239g_relative_explanation` |
| (h), dwelling value | Section 79(13)(e), inside the unlettered definition of a discharge order | Section 79(14)(e), unencumbered single dwelling unit | `ibc239h_dwelling_clause` |
| (i), other prescribed debt | Section 79(14)(f), beyond the list of excluded assets | Section 79(15)(e), other prescribed excluded debt | `ibc239i_distinguishes_two_references` |

Clause (i)'s other reference, to section 79(14)(c) for the value of ornaments, resolves correctly. The Lean proof checks both destinations in that entry.

### Insolvency and Bankruptcy Code, 2016, section 239(2)(k)

The entry for prescribed personal details in a fresh-start application points to section 81(3)(e). Subsection (3) deals with form, manner and fee in an unlettered paragraph. Subsection (4)(e) governs personal details. The 2019 commencement notice skipped the fresh-start provisions and clause (k). The proof `ibc239k_applicant_details_clause` checks the enacted numbering. The legal status here is an enacted defect with no later commencement identified in the source review. [India Code, section 81](https://indiacode.gov.in/server/api/core/bitstreams/bf689ae0-08e3-47e2-92f2-1711a774254e/content#page=90) · [Section 239](https://indiacode.gov.in/server/api/core/bitstreams/bf689ae0-08e3-47e2-92f2-1711a774254e/content#page=144) · [S.O. 4126(E)](https://ibbi.gov.in/uploads/legalframwork/1fb8c2b785f35a5126c58a2e567be921.pdf#page=2)

### Cinematograph Act, 1952, section 5A(1)(a)

The certificate provision still cites the parental-guidance proviso to section 4(1)(i). The 2023 amendment replaced section 4 and moved the proviso to section 4(2)(i), effective 11 August 2023. The amending Act updated the certificate language and removed the ten-year duration in section 5A(3). The subsection citation remained at (1). The new proviso and the certification rules supply the substantive classification mechanism. `cinematograph_old_proviso_omitted` checks the old address in the recorded history. [Ministry text, sections 4 and 5A](https://mib.gov.in/sites/default/files/2024-12/cinematograph-act-1952-incorporating-latest-amendments.pdf#page=4) · [Act 12 of 2023, sections 2, 5 and 6](https://www.indiacode.nic.in/repealedfileopen?rfilename=A2023-12.pdf#page=2) · [Commencement notice](https://egazette.gov.in/WriteReadData/2023/248022.pdf)

### Cinematograph (Certification) Rules, 2024, Forms V-A and VI-A

Rule 32 distinguishes the adult video category `V/A` from the parental-guidance category `V/UA` with a marker. In the Gazette, Forms V-A and VI-A both print `V/A` in their category fields. Their substantive endorsements give different audiences. The May 2026 amendment dealt with rules 33 and 37. `video_form_code_cannot_identify_both_classes` proves that a classification based only on the printed code cannot distinguish the two forms. [G.S.R. 214(E), Forms V-A and VI-A](https://egazette.gov.in/WriteReadData/2024/253099.pdf#page=38) · [G.S.R. 385(E), 2026 amendment](https://www.cbfcindia.gov.in/assets/pdf/Discontinuation_of_Priority_Screening.pdf#page=2)

### Airports Economic Regulatory Authority of India Act, 2008, section 17(a)

The second proviso, clause (i), describes a jurisdictional exclusion in terms of the former Monopolies and Restrictive Trade Practices Commission. The MRTP Act was repealed on 1 September 2009 and the Commission was dissolved on 14 October 2009. Competition Act section 66 directs the transfer of pending matters. Clause (iii) of the same AERA proviso separately covers Competition Act matters. The Supreme Court reproduced the citation in a 2024 standing case. `aera_reference_names_dissolved_body` verifies the separate dates and the absence of the named body in the model. [AERA Act](https://www.indiacode.nic.in/bitstream/123456789/2090/1/A2008-27.pdf) · [Competition Act, section 66](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_22_29_00005_200312_1517807324781&filename=a2003-12.pdf&type=actfile#page=44) · [Ministry answer on dates](https://www.mca.gov.in/Ministry/pdf/lok_unstarred_ques_2294_11122015.pdf#page=1) · [2024 INSC 791, footnote 14](https://api.sci.gov.in/supremecourt/2023/14927/14927_2023_1_1502_56564_Judgement_18-Oct-2024.pdf#page=9)

### Companies Act, 2013, section 230(7)(d)

Clause (d) says that a compromise agreed by creditors abates any proceedings pending before the Board for Industrial and Financial Reconstruction. The special repeal and abatement provisions dissolved the Board and ended its pending proceedings on 1 December 2016. Section 230(7) commenced on 15 December 2016. The class of proceedings described by clause (d) was already empty when it took effect. The separate statutory routes for NCLT referrals and qualifying schemes govern those matters. `companies230_cannot_reach_pending_bifr_case` verifies the timing of the named forum and the clause. [India Code, section 230](https://indiacode.gov.in/server/api/core/bitstreams/95902c38-5947-4457-a431-5062e234cab0/content#page=152) · [S.O. 3568(E) and S.O. 3569(E)](https://ibbi.gov.in/uploads/order/30c7ecda59640aad1b6800448f6b88a6.pdf#page=13) · [S.O. 3677(E), item 8](https://www.mca.gov.in/Ministry/pdf/commencementnotif_08122016.pdf#page=2) · [Supreme Court, *Zenith Infotech*, paragraph 3](https://api.sci.gov.in/jonew/judis/44593.pdf#page=2)

### National Highways Act, 1956, section 3(1) in six English recitals

Six 2021 corrigenda print section 3(1) in their English recitals. Section 3 has lettered clauses. The Hindi text identifies section 3A(1) in five notices and section 3(a) in S.O. 665(E). This is one recurring drafting error in six instruments. `highways_corrigendum_language_locators` uses S.O. 663(E) as the bilingual witness. Whether a notice has substantive authority depends on the actual statutory power and facts of the particular case. [National Highways Act, sections 3 and 3A](https://www.indiacode.nic.in/bitstream/123456789/1651/1/AAA1956____48.pdf#page=2) · [Supreme Court on incorrect recitals](https://api.sci.gov.in/supremecourt/2016/20301/20301_2016_6_1503_56387_Judgement_16-Oct-2024.pdf#page=28)

| English Gazette recital | Hindi citation |
| --- | --- |
| [S.O. 663(E)](https://egazette.gov.in/WriteReadData/2021/225142.pdf#page=2), [664(E)](https://egazette.gov.in/WriteReadData/2021/225145.pdf#page=3), [666(E)](https://egazette.gov.in/WriteReadData/2021/225147.pdf#page=2), [667(E)](https://egazette.gov.in/WriteReadData/2021/225148.pdf#page=2) and [1082(E)](https://egazette.gov.in/WriteReadData/2021/225765.pdf#page=2) | Section 3A(1) |
| [S.O. 665(E)](https://egazette.gov.in/WriteReadData/2021/225146.pdf#page=2) | Section 3(a) |

### Companies Act, 2013, section 245(1)

The class-action provision directs members and depositors to subsection (2) for their numerical thresholds. Subsection (2) concerns auditors' liability. Subsection (3) and NCLT Rule 84 supply the applicant thresholds. Clause 72 of the Corporate Laws (Amendment) Bill, 2026 as introduced proposes changing the cross-reference to subsection (3). `class_action_threshold_reference_matches_only_proposal` checks the two subjects and the proposed repair against the dated consolidation. [India Code, section 245](https://indiacode.gov.in/server/api/core/bitstreams/95902c38-5947-4457-a431-5062e234cab0/content#page=163) · [Gazette, NCLT Rule 84](https://www.mca.gov.in/Ministry/pdf/AmendmentRules1_08052019.pdf#page=2) · [Introduced Bill, clause 72](https://sansad.in/getFile/BillsTexts/LSBillTexts/Asintroduced/as%20intro3232026122530PM.pdf?source=legislation#page=29)

## Historical and judicially resolved cases

- **Gujarat VAT Act section 84A.** Gujarat Act 10 of 2018, gazetted on 6 April 2018, claimed effect from 1 April 2006. In the assessment examined by the Supreme Court, the three-year revision deadline was 30 March 2016. A revision notice issued on 1 September 2018. In *Tirumala Constructions*, the Supreme Court upheld invalidation of the amendment because the retrospective date could not restore the relevant legislative competence after the 1 July 2017 GST transition. `gujarat_vat_84a_dates_straddle_gst_cutoff` checks the order of those dates. The judgment supplies the competence ruling. [Gujarat consolidated Act, section 84A](https://commercialtax.gujarat.gov.in/vatwebsite/download/GUJARAT_VAT_ACT_2003.pdf#page=67) · [Supreme Court, paragraphs 110–116](https://indian-supreme-court-judgments.s3.ap-south-1.amazonaws.com/data/pdf/year%3D2023/english/2023_15_141_212_EN.pdf#page=67) · [Supreme Court's 2024 application](https://api.sci.gov.in/supremecourt/2022/32328/32328_2022_14_11_57766_Order_10-Dec-2024.pdf#page=23)
- **Code on Social Security, 2020, section 60(4).** The printed age condition limited adoptive mothers' twelve-week benefit to adoption of a child under three months. On 17 March 2026 the Supreme Court in *Hamsaanandini Nanduri* held the age condition unconstitutional and directed that it be read out. `adoption_age_gate_excludes_three_months_and_above` holds other eligibility requirements fixed and checks the age gate before and after the court's construction. [India Code, section 60](https://www.indiacode.nic.in/bitstream/123456789/16823/1/a2020-36.pdf#page=47) · [2026 INSC 246, paragraphs 166–168](https://api.sci.gov.in/supremecourt/2021/18032/18032_2021_7_1502_69584_Judgement_17-Mar-2026.pdf#page=99)
- **Code of Civil Procedure, 1908, section 89(2)(c)–(d).** The published clauses transpose the labels for judicial settlement and mediation. In *Afcons Infrastructure* the Supreme Court directed that the labels be interchanged. `afcons_interchanges_two_procedures` verifies the two mappings. Section 59 and the Fourth Schedule to the Mediation Act, 2023 provide for replacement text. The source review found no notification commencing section 59. The August 2026 order established the Mediation Council under section 31. [Supreme Court, paragraph 16](https://www.api.sci.gov.in/jonew/judis/36579.pdf#page=17) · [Mediation Act, Fourth Schedule](https://www.indiacode.nic.in/bitstream/123456789/19637/1/A2023-32.pdf#page=26) · [2023 commencement](https://egazette.gov.in/WriteReadData/2023/249277.pdf#page=2) · [2026 establishment order](https://egazette.gov.in/WriteReadData/2026/275840.pdf#page=2)
- **Narcotic Drugs and Psychotropic Substances Act, 1985, section 27A.** The 2014 amendment relettered the cited definition from section 2(viiia) to section 2(viiib). The original reference in section 27A persisted until an ordinance and then Act 48 of 2021 corrected it. The Act expressly deems the correction effective from 1 May 2014. `ndps_renumbering_and_repair` checks the two addresses and the distinction between the publication and deemed dates. [Official consolidated Act and amendment history](https://www.cbn.gov.in/pdf/NDPS_Act_and_Rules_1985-%28updated_2025%29.pdf#page=19) · [Gazette, Act 48 of 2021](https://egazette.gov.in/WriteReadData/2021/232262.pdf#page=1)
- **Industrial Relations Code, 2020, section 104(1).** S.O. 5320(E) commenced the Code on 21 November 2025. A December removal-of-difficulties order recorded that the commencement notice had omitted specific mention of the three repealed enactments. S.O. 465(E) named the three Acts in February, and Act 1 of 2026 rewrote the repeal trigger to use the Code's commencement date, deemed effective from 21 November 2025. The new section 104(1A) expressly continues existing statutory bodies until the corresponding bodies under the Code are functional. `industrial_relations_repeal_clarification_is_retrospective` checks the omission in the first notice and the order of the later clarification and statutory repair. [S.O. 5320(E)](https://egazette.gov.in/WriteReadData/2025/267883.pdf#page=2) · [December order](https://egazette.gov.in/WriteReadData/2025/268334.pdf#page=2) · [S.O. 465(E)](https://egazette.gov.in/WriteReadData/2026/269764.pdf#page=2) · [Act 1 of 2026](https://www.labour.gov.in/static/uploads/2026/02/91ef39e2096112f8b798e6c45c732e2f.pdf#page=1)
- **Income-tax Act, 2025, section 352(4), table row 6(b).** The as-enacted table cited section 12(1)(ac) of the Income-tax Act, 1961. The Gazette corrigendum of 30 January 2026 corrects that reference to section 12A(1)(ac). `income_tax_table_reference_fixed_before_commencement` checks the change in the locator and that the corrigendum was published before the 2025 Act's general commencement on 1 April 2026. [Act 30 of 2025, section 1](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=1) · [Corrigendum](https://egazette.gov.in/WriteReadData/2026/269669.pdf#page=2)
- **Payment of Gratuity Act, 1972, employee definition.** The 1997 extension to educational institutions left teachers outside the former definition as construed by the Supreme Court. Act 47 of 2009 broadened it expressly from 3 April 1997. In *Independent Schools' Federation* the Supreme Court upheld the retrospective cure and discussed section 13A's protection for historical acts or omissions that became punishable only because of the amendment. `gratuity_teacher_definition_cure` checks the older and amended classifications for an otherwise eligible teacher and the ordering of the enacted and deemed dates. The history detector's flag records deliberate retroactivity. [Act 47 of 2009](https://egazette.gov.in/WriteReadData/2009/E_54_2010_003.pdf) · [Supreme Court, paragraphs 8–10 and 13](https://api.sci.gov.in/supremecourt/2012/6035/6035_2012_12_1501_37783_Judgement_29-Aug-2022.pdf#page=8)

## Findings from rebuttal

- **Deliberate retroactivity.** The National Council for Teacher Education (Amendment) Act, 2019 expressly validates specified institutions and courses with effect from 17 August 1995. Its date flag records the legislature's stated validation date. [Act 2 of 2019, sections 1–3](https://ncte.gov.in/WebAdminFiles/RecentAnnouncement/NCTE%20AMENDMENT%20ACT-%2011%20Jan%2C%202019.pdf)
- **Apparent Income-tax deadline conflict.** Rows 4 and 5 of section 352(4) describe rejection and cancellation separately. Section 332(7)(b)(ii) requires the relevant order after modified objects to do both. The order supplies a common date under the specified pathway. [Income Tax Department, 2026 consolidation](https://www.incometaxindia.gov.in/documents/d/guest/income_tax_act_2025_as_amended_by_fa_act_2026-pdf#page=434)
- **Corpus date errors.** The pinned corpus assigns a 1939 date to its version of the State Bank of India (Subsidiary Banks) Act, 1959, whose official Act is dated 10 September 1959. The Maharashtra Shops and Establishments Act, 2017 has a 2012 initial date in the corpus. The Gazette commencement notification appoints 19 December 2017. These belong to the corpus date review. [SBI Act copy](https://sbi.bank.in/documents/13958/14399/270323-SBI_CTB_R10.pdf/d7af6cfe-7a29-d599-293d-fa1b733861e4#page=118) · [Maharashtra commencement notice](https://portal.mcgm.gov.in/irj/go/km/docs/documents/Services/Shops%20%26%20Establishments/SHOP%20ACT/GR%2019.12.2017%20impliment%20by%20BMC%20%26%20Restt%20%26%20BAR%20wine%20shop.pdf#page=4)
- **Corpus extraction gaps.** Fifty-five authority rows named sections 46 or 47 of FEMA, whose numbered files in the pinned corpus stop at section 17. India Code prints both authorities. Seven Maharashtra deletion flags point to section 133 of the Co-operative Societies Act. The publisher's reprint prints the section, and the pinned corpus embeds it in the file for section 131. [FEMA, sections 46–47](https://indiacode.gov.in/server/api/core/bitstreams/8024e4a4-c5b7-4f53-9326-0f9591087b39/content#page=21) · [Maharashtra reprint, sections 133–134](https://old-lj.maharashtra.gov.in/Site/Upload/Acts/Co_operative_Societes_Reprint_2020_30062021.pdf#page=124)

## Reproduce

Run from a directory containing `vulnerabilities/`. Obtain the pinned Global Law checkout as shown in the [first audit](README.md#reproduce-the-flags). Download only the specified trees from the India Law commit.

```sh
git init --bare expanded-india.git
git -C expanded-india.git remote add origin https://github.com/lexifina/india-law.git
mkdir -p india-legislation expanded-results
while read -r tree directory; do
  git -C expanded-india.git fetch --no-tags origin "$tree" || exit 1
  git -C expanded-india.git archive --prefix="$directory/" "$tree" | tar -xf - -C india-legislation
done <<'TREES'
453ad2b182c930b6cac936dfbc2b5844834d9e96 central
137056fbe79599e670ed982b2950b9105027130e constitution
33a4fafcb640a8e4189434bfe9d3d0f345cf44fd regulators
2a5ce2273e5ae7f36a050f34c0a8a7d2f4cda623 states
c3da1f3a26e1827eb67c1814189e9f3d5e5e01f0 union-territories
TREES

python3 -m pip install duckdb pyarrow
python3 vulnerabilities/tools/scan_snapshot.py india-legislation global-law/vulnerabilities/scripts \
  --as-of 2026-12-08 > expanded-results/snapshot.csv 2> expanded-results/snapshot.json
python3 vulnerabilities/tools/scan_cross_act.py india-legislation expanded-results/cross-act

sh vulnerabilities/tools/history/prepare_history.sh expanded-results/history
python3 vulnerabilities/tools/history/run_history.py global-law expanded-results/history
python3 vulnerabilities/tools/history/run_state_history.py global-law expanded-results/history --fetch
```

To build the two Lean modules with Global Law's pinned Lean toolchain, run the following from the same directory. The reported statutes, Gazette dates and judgments supply the proof inputs.

```sh
git -C global-law sparse-checkout add lean-proofs/law
india_proofs="$PWD/vulnerabilities/lean"
(
  cd global-law/lean-proofs
  lake build +LegalProofs.History &&
    lake env lean -DwarningAsError=true "$india_proofs/IndiaReferences.lean" &&
    lake env lean -DwarningAsError=true "$india_proofs/IndiaExpanded.lean"
)
```
