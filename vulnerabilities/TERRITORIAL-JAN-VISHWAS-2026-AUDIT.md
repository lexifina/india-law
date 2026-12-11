# Territorial Jan Vishwas regulations of December 2026

This pass indexes all 62 schedule entries in Regulations 19–22 of 2026, published on 9 December for Andaman and Nicobar Islands, Dadra and Nagar Haveli and Daman and Diu, Lakshadweep, and Ladakh. It screens each amendment block for references to expressly omitted sections and for adjudication, appeal and recovery references. Selected candidates were checked against the principal Acts, earlier Gazettes and the printed pages. The four commencement clauses require appointment by the Administrator and allow different dates for different enactments. The sources reviewed through 10 December 2026 contain no such appointment or corrigendum for these regulations. [Indexed schedule](data/territorial-jan-vishwas-2026/schedule-coverage.csv) · [Reference signals](data/territorial-jan-vishwas-2026/reference-signals.csv) · [Regulation sources](data/territorial-jan-vishwas-2026/sources.csv)

The same-entry reference screen returns one apparent survivor of an omission. The Andaman religious buildings amendment both omits section 12 and expressly removes the surviving reference from section 11(1). The signal comes from the quoted wording being replaced. [Andaman item 12](https://egazette.gov.in/WriteReadData/2026/278569.pdf#page=17)

## Findings and checks

### 1. Ladakh uses the maximum penalty as the revision base even when a minimum exists

Ladakh section 3(a) takes ten per cent of the maximum where a minimum is specified. Section 3(b) also uses the maximum for maximum-only penalties. The three companion regulations use the minimum for the first branch and the maximum for the second. The Union Jan Vishwas Act, 2026 uses the minimum as its comparator. The proviso gives an enactment’s own revision mechanism priority. For the ₹5,000–25,000 range printed in the Lakshadweep defacement amendment, the two bases would produce increments of ₹500 and ₹2,500 if applied to the same range. [Ladakh section 3](https://egazette.gov.in/WriteReadData/2026/278572.pdf#page=2) · [Andaman and Nicobar section 3](https://egazette.gov.in/WriteReadData/2026/278569.pdf#page=2) · [Dadra and Nagar Haveli and Daman and Diu section 3](https://egazette.gov.in/WriteReadData/2026/278570.pdf#page=2) · [Lakshadweep section 3](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=2) · [Union comparator](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=2) · [Source of the example range](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=9)

`ladakh_uses_the_maximum_for_a_range_where_its_siblings_use_the_minimum` checks the two printed bases and the resulting increments using the same inputs. The model compares the amounts of the increases.

### 2. The appointment of one amendment date leaves other items subject to their own dates

Each regulation permits the Administrator to appoint different commencement dates for amendments to different scheduled enactments. Section 3 measures the first three-year revision interval from commencement. A record that substitutes publication or another item’s appointment can put a penalty regime into operation too soon. [Andaman and Nicobar commencement](https://egazette.gov.in/WriteReadData/2026/278569.pdf#page=2) · [Dadra and Nagar Haveli and Daman and Diu commencement](https://egazette.gov.in/WriteReadData/2026/278570.pdf#page=1) · [Lakshadweep commencement](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=1) · [Ladakh commencement and revision](https://egazette.gov.in/WriteReadData/2026/278572.pdf#page=2)

`publication_and_one_scheduled_appointment_do_not_start_every_amendment` uses an example with two separately appointed items and checks commencement before and on each date.

### 3. The schedules order ten whole repeals and retain savings for earlier matters

The four schedules contain five whole repeals in Andaman and Nicobar Islands, two in Dadra and Nagar Haveli and Daman and Diu, three in Lakshadweep, and amendments only in Ladakh. The savings clauses preserve the listed past acts, acquired rights and liabilities, and associated proceedings. Whole repeal at commencement and the treatment of a saved case therefore require separate inputs. [Schedule inventory](data/territorial-jan-vishwas-2026/schedule-coverage.csv) · [Andaman and Nicobar savings](https://egazette.gov.in/WriteReadData/2026/278569.pdf#page=2) · [Dadra and Nagar Haveli and Daman and Diu savings](https://egazette.gov.in/WriteReadData/2026/278570.pdf#page=2) · [Lakshadweep savings](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=2) · [Ladakh savings](https://egazette.gov.in/WriteReadData/2026/278572.pdf#page=2)

`the_four_schedules_order_ten_whole_repeals_subject_to_savings` checks the total and models preservation where the case falls within the savings clause.

### 4. The printed Ladakh municipal appeal starts after clause (c)

The Gazette inserts paragraph (d) after clause (c) in municipal section 244(1). The PDF text layer extracts the predecessor as `(F)`. The original printed page and the Law Department’s existing list of clauses (a) to (c) resolve the apparent missing insertion point. Proposed section 279A(2) also identifies the new clause (d) as the appeal address for recovery. [Printed instruction and recovery provision](https://egazette.gov.in/WriteReadData/2026/278572.pdf#page=27) · [Principal section 244(1)](https://law.jk.gov.in/jklawData/StaActs/municipalact2000.pdf#page=145) · [Visual reading](data/territorial-jan-vishwas-2026/manual-evidence.csv)

`municipal_penalty_appeal_follows_the_printed_clause_c` checks that the printed predecessor is in the transcribed list and that the extracted character is absent from it.

### 5. Ladakh’s municipal disqualification points to the substantive code for a preventive order

Municipal section 16(1)(f) concerns a person ordered to give security for good behaviour. The December instruction changes the referenced code to the Bharatiya Nyaya Sanhita. The corresponding procedure is in Chapter IX of the Bharatiya Nagarik Suraksha Sanhita, including sections 127–129. The two titles direct a reader to different laws. [Amending instruction](https://egazette.gov.in/WriteReadData/2026/278572.pdf#page=19) · [Principal condition](https://indiacode.ecourtsindia.com/jammu-kashmir-municipal-act-2000/section/16/) · [Official criminal procedure concordance](https://www.ncrb.mha.gov.in/uploads/SankalanPortal/SectionTableBNSS.html)

`the_municipal_security_clause_names_the_other_criminal_code` compares the code selected by the amendment with the code containing the preventive security procedure.

### 6. The Ladakh nuisance amendment drops the counterpart to former section 84

Municipal section 162 addresses a person who permits a nuisance by someone under their control to whom the listed general exceptions apply. The earlier list names sections 82, 83 and 84. The amendment replaces those three numbers with Bharatiya Nyaya Sanhita sections 20 and 21. Section 22 is the corresponding provision on an act by a person of unsound mind. The amended list no longer expressly names that class of person under the keeper’s control. [Previous section 162](https://indiacode.ecourtsindia.com/jammu-kashmir-municipal-act-2000/section/162/) · [Ladakh substitution](https://egazette.gov.in/WriteReadData/2026/278572.pdf#page=23) · [Official section concordance](https://bprd.mha.gov.in/uploads/pdf/Annexure-3%28B%29IO_handbook_new_laws_%281%29.pdf#page=9)

`the_nuisance_substitution_leaves_section_twenty_two_out_of_its_list` compares the full set of corresponding addresses with the shorter list actually printed. The model tracks the municipal provision’s express cross-references.

### 7. The Ladakh municipal amendment deletes the express suspension for specified appeals

Existing section 245 expressly suspends enforcement and related prosecutions while an appeal against an order of the kind specified in sections 111, 128 and 237 is pending. The December instruction omits section 245 and adds a penalty appeal in section 244. For an appeal governed by the new text, the new address supplies the appeal route. The former express suspension must be considered through the savings clause or any separate applicable power. [Existing sections 244 and 245](https://law.jk.gov.in/jklawData/StaActs/municipalact2000.pdf#page=146) · [Amendment and omission](https://egazette.gov.in/WriteReadData/2026/278572.pdf#page=27) · [Savings](https://egazette.gov.in/WriteReadData/2026/278572.pdf#page=2)

`municipal_appeal_route_and_old_express_suspension_have_different_destinations` identifies the two sections and checks the omission in the modeled amended text.

### 8. The Andaman gambling forfeiture clause changes its stated trigger

Former section 12 tied forfeiture or destruction of seized property to conviction under the regulation. Its replacement authorises a Sub-Divisional Magistrate to make the order in connection with a contravention, attempt or abetment. Section 13 separately provides adjudication of penalties under sections 3 to 6 and an opportunity to be heard. The express forfeiture trigger changes, so the order and hearing route require attention apart from any monetary penalty. [Former section 12](https://indiacode.gov.in/server/api/core/bitstreams/d7a2f1a5-e5c5-43bb-8c9d-546540a23aba/content#page=7) · [New section 12](https://egazette.gov.in/WriteReadData/2026/278569.pdf#page=4) · [Section 13 adjudication](https://egazette.gov.in/WriteReadData/2026/278569.pdf#page=5)

`the_gambling_forfeiture_section_changes_its_stated_trigger` checks the conviction premise for the older text and the specified contravention premise for the substituted text.

### 9. The Andaman seized-property return clause prints “severely”

Former section 12 gives the decision-maker discretion to return property to the person appearing severally entitled to it. The new provision gives the return power to the Sub-Divisional Magistrate and prints “severely” in the phrase describing entitlement. The printed word matters in the clause used to identify a recipient of seized property. [Former return wording](https://indiacode.gov.in/server/api/core/bitstreams/d7a2f1a5-e5c5-43bb-8c9d-546540a23aba/content#page=7) · [Replacement wording](https://egazette.gov.in/WriteReadData/2026/278569.pdf#page=4)

`the_amended_gambling_return_clause_changes_severally_to_severely` compares the transcribed words.

### 10. Lakshadweep repeats an omission already made in 1969

The December regulation instructs readers to omit section 120 of the 1965 Land Revenue and Tenancy Regulation. The Schedule to the 1969 computation-of-limitation regulation already omitted section 120 of that same enactment. The 1969 regulation took effect at once. An updated history needs both instructions to date the gap correctly. [1969 commencement](https://www.legislative.gov.in/static/uploads/2025/06/efa543f8ef2e8d257b9d57d2bddb5770.pdf#page=3) · [1969 omission](https://www.legislative.gov.in/static/uploads/2025/06/efa543f8ef2e8d257b9d57d2bddb5770.pdf#page=4) · [2026 omission](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=4)

`the_lakshadweep_land_revenue_omission_repeats_the_1969_address` compares the two addresses and years.

### 11. The Lakshadweep repeal list preserves the separate monsoon limitation regulation

Regulation 1 of 1969 supplies a monsoon exclusion for qualifying limitation periods that expire during the defined period. The December repeal row dated 1969 identifies Regulation 5 of 1969 on plant diseases and pests. A search by year alone can assign the wrong repeal to the monsoon rule, alongside the repeat omission in the land revenue regulation. [1969 monsoon rule](https://www.legislative.gov.in/static/uploads/2025/06/efa543f8ef2e8d257b9d57d2bddb5770.pdf#page=4) · [Complete Lakshadweep schedule](data/territorial-jan-vishwas-2026/schedule-coverage.csv) · [Plant diseases repeal](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=4)

`the_repeal_list_keeps_the_monsoon_limitation_regulation_outside_it` checks the two separate identifiers against the complete repeal list in this schedule.

### 12. Two Lakshadweep schedule entries use section 120 for different Acts

The land revenue omission belongs to Regulation 6 of 1965. The cross-references in the amended co-operative disqualification and sanction text point to section 120 of the Co-operative Societies Regulation 4 of 2022. Within the schedule, matching on section number alone would incorrectly assign the land revenue omission to the co-operative provision. [Land revenue omission](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=4) · [Co-operative disqualification](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=6) · [Co-operative sanctions](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=7) · [Co-operative principal text](https://egazette.gov.in/WriteReadData/2022/238924.pdf#page=51)

`the_land_revenue_omission_and_cooperative_conduct_are_different_provisions` checks equality of the section label and inequality of the complete regulation-and-section addresses.

### 13. The Lakshadweep co-operative adjudicator list matches the civil clauses

The replacement section 121(2) retains criminal treatment for clauses (c), (g), (h), (r) and (w). Section 121A names the other nineteen clauses in that subsection for the Registrar’s civil adjudication. Clause (x) groups three underlying conduct labels from section 120 within one sanction clause. Checking the two lists by sanction-clause address confirms the coverage. [Substituted sanctions](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=7) · [Later clauses](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=8) · [Section 121A jurisdiction](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=9)

`lakshadweep_cooperative_registrar_list_matches_the_civil_clauses` checks the remaining nineteen labels after removing the five retained criminal labels from (a) through (x).

### 14. Lakshadweep’s defacement amendment updates both the burden rule and the appeal route

Former section 9 refers to prosecution for an offence under section 6. The substituted text refers to proceedings for a contravention of section 6 and keeps the issue of written consent. The accompanying new section 11A sends an appeal against the adjudicating officer’s order under section 11 to the designated authority. [Former burden and cognizance text](https://egazette.gov.in/WriteReadData/2022/241247.pdf#page=3) · [Revised burden](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=9) · [New adjudication and appeal](https://egazette.gov.in/WriteReadData/2026/278571.pdf#page=10)

`lakshadweep_defacement_amends_the_burden_and_points_appeals_to_the_new_adjudicator` checks both addresses as a control for the conversion of procedure.

### 15. The Dadra and Nagar Haveli and Daman and Diu co-operative amendment uses the existing Tribunal route

The December regulation adds an adjudicating officer under section 130A and inserts that section in the existing Tribunal list under section 136(3). The principal regulation measures an appeal under subsection (3) from communication of the order and prescribes two months. The new section 130A recovery text points to the same subsection (3). [Principal appeal provision](https://egazette.gov.in/WriteReadData/2024/257603.pdf#page=68) · [New adjudication, appeal and recovery](https://egazette.gov.in/WriteReadData/2026/278570.pdf#page=45)

`dadra_cooperative_tribunal_list_includes_the_inserted_adjudicator` checks the new list entry and the transcribed period that governs the existing appeal route.

### 16. The Dadra and Nagar Haveli and Daman and Diu shops amendments retain the separate accident offence

The amendments to the adapted Gujarat shops Act direct civil penalties for section 29 and the obstruction and record violations under section 32. They insert company contravention liability and the sections 32A–32B adjudication and appeal route. Section 30 on a contravention leading to serious injury or death remains a separate conviction provision in the underlying Act. The existing criminal procedure has continuing work in that branch. [Adapted principal section 30](https://indiacode.ecourtsindia.com/gujarat-shops-establishments-regulation-employment-conditions-services-act/section/30/) · [2026 amendments](https://egazette.gov.in/WriteReadData/2026/278570.pdf#page=40) · [New adjudication and appeal](https://egazette.gov.in/WriteReadData/2026/278570.pdf#page=42)

`dadra_shops_changes_civil_procedure_beside_the_retained_accident_section` checks the civil substitutions and the appeal’s destination alongside the separate accident address.

## Reproduction

The source manifest pins the four Gazette issues and the selected comparison documents. Supply a UTF-8 text sidecar for each PDF with `--- PDF N ---` physical-page markers. Use plain extraction for the four covers and the BNS comparison document. Use layout extraction for the remaining pages. The visual evidence records readings of the typeset pages where extraction is unreliable. The Lean module takes the source readings as inputs. [Sources](data/territorial-jan-vishwas-2026/sources.csv) · [Visual evidence](data/territorial-jan-vishwas-2026/manual-evidence.csv) · [Lean proofs](lean/IndiaTerritorialJanVishwas2026.lean)

```sh
python vulnerabilities/tools/scan_territorial_jan_vishwas.py \
  /path/to/pinned-documents vulnerabilities/data/territorial-jan-vishwas-2026 \
  /path/to/results
lean -DwarningAsError=true vulnerabilities/lean/IndiaTerritorialJanVishwas2026.lean
```
