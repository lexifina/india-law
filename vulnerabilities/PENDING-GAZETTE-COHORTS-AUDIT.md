# High-volume Gazette citation review

This pass checks 1,022 first-recital citations and 697 later occurrences from the remaining Gazette queues against identified Act editions. It uses the highest-volume groups with source pages available for their cited provisions. The ledgers record the edition and page supporting each match. The case notes identify where the choice of edition or the original Gazette text changes the result. [First-recital dispositions](data/pending-gazette-cohorts/authority-resolutions.csv) · [Later-recital totals](data/pending-later-gazette-cohorts/review-totals.csv) · [Source manifest](data/pending-gazette-cohorts/sources.csv)

The Karnataka Education Act, 1983 was enacted as Act 1 of 1995. The queue includes printed numerals `1` and `01` for this Act number. The pinned entries with a recognized parenthetical number were checked numerically before applying the section 145 match. [Act and section evidence](data/pending-gazette-cohorts/parent-addresses.csv)

The input remains India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. The source review covers selected material through 10 December 2026. The Lean models take the source transcriptions and the roles described below as inputs. [Lean proofs](lean/IndiaPendingGazetteCohorts.lean)

## Karnataka depositor protection

### RC01. The summons provision points to the definition of electronic form

Karnataka Act 9 of 2025 adds an explanation to section 6(2)(i) of the depositor-protection Act. It includes electronic records in the documents that may be summoned and points to section 2(1)(r) and section 4 of the Information Technology Act, 2000. Section 2(1)(r) defines electronic form. Section 2(1)(t) defines electronic record. Section 4 deals with legal recognition of electronic records. The discrepancy affects how the explanation identifies its definition. [Summons explanation](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=15) · [Information Technology Act definitions](https://tdsat.gov.in/admin/introduction/uploads/INFORMATION%20TECHNOLOGY%20ACT.pdf#page=6) · [Legal recognition provision](https://tdsat.gov.in/admin/introduction/uploads/INFORMATION%20TECHNOLOGY%20ACT.pdf#page=9)

**Lean** · `depositor_summons_refers_to_form_under_the_record_label` compares the printed clause with the Act's two definition clauses. The explanation and the definition page supply the letters and their meanings.

### RC02. The inspection provision names two concepts and cites one definition

The amendment to section 4(2) adds an explanation that extends the inspection provision to electronic forms or records. It cites the same clause (r) alongside section 4 of the Information Technology Act. That clause supplies one of the two named definitions. The provision about legal recognition also deals with records. [Inspection explanation](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=14) · [Information Technology Act definitions](https://tdsat.gov.in/admin/introduction/uploads/INFORMATION%20TECHNOLOGY%20ACT.pdf#page=6) · [Legal recognition provision](https://tdsat.gov.in/admin/introduction/uploads/INFORMATION%20TECHNOLOGY%20ACT.pdf#page=9)

**Lean** · `depositor_inspection_recital_names_one_of_two_definitions` checks that the printed list of definition clauses contains the letter for electronic form and omits the letter for electronic record. The model takes the two concepts and the list from the transcribed explanation.

### RC03. The conclusive-evidence provision cites the proclamation authorization clause

New section 4(3)(ii)(e) treats a Special Court statement as conclusive evidence of publication in the manner specified in clause (i). Clause (i) authorizes the proclamation and sets the minimum time to appear. Clause (ii) gives the publication methods. The printed reference therefore leaves uncertainty about the publication steps the statement must attest to. [Authorization and publication provisions](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=14) · [Conclusive-evidence wording](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=14)

**Lean** · `depositor_proclamation_certificate_cites_issuance_clause` checks that the clause named by the certificate rule matches the authorization clause and differs from the publication clause. It assumes the statutory roles established by the surrounding text.

### RC04. The amendment increases the possible extension for the attachment application

Section 5(2) gives the competent authority 30 days from receipt of an attachment order to apply to the Special Court. The proviso allows the Revenue Department secretary to extend that period on request in qualifying cases. The 2025 amendment replaces 15 days in the proviso with 30 days. A full extension under the amended text gives 60 days in total. [Previous extension](https://indiacode.gov.in/server/api/core/bitstreams/6032442b-66a5-4430-bccd-a838d5b2a042/content#page=31) · [Substitution in the Gazette](https://archive.org/download/in.gazette.karnataka_eo.2025-01-10.21/21.pdf#page=15) · [Application deadline and proviso](https://indiacode.gov.in/server/api/core/bitstreams/6032442b-66a5-4430-bccd-a838d5b2a042/content#page=13)

**Lean** · `depositor_amendment_doubles_the_possible_attachment_extension` checks the removed and inserted periods and adds the full new extension to the initial deadline. It models the case in which the full extension is granted.

## Publication and statutory versions

### RC05. Two 2026 AIIMS notices retain the older singular Act title

Section 3 of the 2012 amending Act changed the principal Act's short title from Institute to Institutes. The July 2026 presidential nomination and the September 2026 election notice both print Institute in the principal Act's title and identify Act 25 of 1956. Their respective locators, section 7(1) and section 4(g), concern nomination of an Institute president and members elected by Parliament. [2012 short-title substitution](https://pmssy.mohfw.gov.in/files/AIIMS_Amendement_Act_2012.pdf#page=1) · [July presidential nomination](https://egazette.gov.in/WriteReadData/2026/274940.pdf#page=2) · [September election notice](https://egazette.gov.in/WriteReadData/2026/275991.pdf#page=2)

**Lean** · `two_aiims_notices_retain_the_older_title_word` compares the two printed title words with the earlier and later forms and checks the principal Act numbers. The relationship is about the identity of the printed citations.

### RC06. An India Code PDF shifts three Tamil Nadu manual-worker section numbers

The statute-book reprint places making or varying a scheme in section 4, scheme disputes in section 5, and the welfare board in section 6. One India Code PDF prints those headings as sections 3, 4 and 5, immediately after a different section 3. Its own definition of board cites section 6. The June 2025 Gazette amendment to the construction-worker welfare scheme cites section 4, which matches the scheme-making provision in the statute-book reprint. This is a discrepancy in the publisher's PDF. [Statute-book scheme provision](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1982/1982TN33.pdf#page=8) · [Statute-book disputes and board provisions](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1982/1982TN33.pdf#page=9) · [India Code scheme label](https://indiacode.gov.in/server/api/core/bitstreams/12d38323-5d49-42b9-81f7-8b833398bdbf/content#page=5) · [India Code dispute and board labels](https://indiacode.gov.in/server/api/core/bitstreams/12d38323-5d49-42b9-81f7-8b833398bdbf/content#page=6) · [Welfare scheme amendment](https://www.stationeryprinting.tn.gov.in/extraordinary/2025/274_Ex_II_1_2025.pdf#page=1)

**Lean** · `manual_worker_notice_matches_the_enacted_scheme_locator` compares the ordered section labels as printed in the two copies and the number cited by the welfare notice. It assumes the provisions are aligned by subject.

### RC07. The forest reservation condition retains an older land acquisition locator

The Tamil Nadu Forest Act's section 16 places a condition on declaration when land is elected to be acquired under section 10. The statutory text still names the Land Acquisition Act, 1870, and its associated vesting provision. The consolidation annotates the old reference with the 1894 Act. The September 2025 Highways Forest Block notice invokes section 16. This is a retained historical locator in a section used for modern declarations. [Printed acquisition condition](https://indiacode.gov.in/server/api/core/bitstreams/6e199edd-0197-46a9-aadb-a68d4e24f22c/content#page=14) · [Acquisition Act footnote](https://indiacode.gov.in/server/api/core/bitstreams/6e199edd-0197-46a9-aadb-a68d4e24f22c/content#page=11) · [2025 reservation notice](https://www.stationeryprinting.tn.gov.in/extraordinary/2025/574_Ex_II_2_2025.pdf#page=1)

**Lean** · `forest_reservation_cites_a_section_retaining_the_old_acquisition_year` matches the reservation notice to section 16 and compares the year in its text with the year in the publisher's note. Which acquisition regime governs a specific proceeding requires its own facts and applicable savings.

### RC08. Tamil Nadu's GST repeal preserves VAT for the goods in State List Entry 54

Section 174(1)(i) of the Tamil Nadu GST Act excludes State List Entry 54 goods from the repeal of the Tamil Nadu VAT Act. The Entry 54 list includes aviation turbine fuel. The October 2026 Gazette uses section 30 of the VAT Act to reduce the tax on specified sales of that fuel. The product exception matters when screening post-GST VAT references. [State repeal exception](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/2017/ActNo19of2017Tamilnadu.pdf#page=114) · [State List Entry 54](https://www.legislative.gov.in/static/uploads/2025/08/b9a933fb88c0a5afba254256bc55a3f0.pdf#page=351) · [Fuel rate notice](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/455_Ex_II_2_2026.pdf#page=1)

**Lean** · `aviation_fuel_lies_in_the_product_class_saved_by_the_state_gst_act` checks that the product in the notice belongs to the enumerated class and uses the encoded repeal exception. The theorem takes the notice's product and the constitutional list as inputs.

## Notice procedures and statutory authority

### RC09. Andhra Pradesh's master-plan section requires two publication stages

Section 15(3) of the Andhra Pradesh metropolitan-development Act requires an invitation for objections and suggestions, with fifteen days for responses. Section 15(4) governs the final modification after consideration of comments. The February 2025 Gambheeram road draft gives fifteen days and identifies the plan change as proposed. [Statutory stages](https://prsindia.org/files/bills_acts/acts_states/andhra-pradesh/2016/2016AP5.pdf#page=33) · [Gambheeram draft notice](https://archive.org/download/in.gazette.andhra_extraordinary.2025-02-24.918/918.pdf#page=1)

**Lean** · `plan_modification_has_separate_comment_and_final_publication_stages` compares the two statutory subsection numbers and the draft's response period with the statute's period. The model uses the notice's description of the development change as proposed.

### RC10. The Assam delimitation judgment addresses Gaon Panchayats alongside two other tiers

The Assam Panchayat Act uses section 5 for Gaon Panchayats, section 31 for Anchalik Panchayats and section 65 for Zilla Parishads. The Gauhati High Court considered the amended section 5 and the three-tier delimitation exercise in *W.P.(C) 5346/2024* and connected cases on 24 April 2025. The court considered the State's adjustment of existing areas in the circumstances before it and dismissed the batch. [Gaon Panchayat provision](https://cdnbbsr.s3waas.gov.in/s316026d60ff9b54410b3435b403afd226/uploads/2025/01/202501101095596502.pdf#page=14) · [Anchalik Panchayat provision](https://cdnbbsr.s3waas.gov.in/s316026d60ff9b54410b3435b403afd226/uploads/2025/01/202501101095596502.pdf#page=36) · [Zilla Parishad provision](https://cdnbbsr.s3waas.gov.in/s316026d60ff9b54410b3435b403afd226/uploads/2025/01/202501101095596502.pdf#page=58) · [Common judgment](https://orderlawstorage.blob.core.windows.net/judgements/high_court/year%3D2025/court%3D18_6/bench%3Dasghccis/GAHC010238452024_1_2025-04-24.pdf#page=195)

**Lean** · `assam_delimitation_review_preserves_three_separate_addresses` compares the modeled Gaon Panchayat address with the address considered in the common judgment, checks the three distinct tier numbers, and records the transcribed outcome. The findings and their application to those petitions come from the court.

### RC11. Haryana's monument Act places objections between two Gazette steps

Section 4(1) gives two months' notice of an intention to protect a monument or site. Section 4(2) permits objections within two months after the preliminary notification. Section 4(3) provides for a separate declaration after the period and consideration of objections. The two kinds of Gazette entry have different statutory roles. [Three stages and the time period](https://indiacode.gov.in/server/api/core/bitstreams/cccfc325-81ca-41a6-9066-7df8fc1a4cb9/content#page=3)

**Lean** · `haryana_monument_notice_stages_share_a_two_month_period` checks the subsection order and the periods stated for notice and objections. It takes the section's role assignments and two-month periods as inputs.

### RC12. The current Waqf Act omits the old property-determination address

A 2018 Telangana Gazette notice cites former section 40 of the Waqf Act for a property determination. The current consolidation records its omission by Act 14 of 2025 and still has section 65 for direct management and section 69 for administration schemes. The older citation needs the earlier edition when screened against the current contents. [Telangana notice](https://archive.org/download/in.gazette.telangana.2018-02-22.1520058383238/1520058383238.pdf#page=1) · [Former section 40](https://cdnbbsr.s3waas.gov.in/s3970c2bcc136ea3a96efd60166b154fba/uploads/2025/03/202503291113298789.pdf#page=24) · [Omission](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=26) · [Current section 65](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=36) · [Current section 69](https://indiacode.gov.in/server/api/core/bitstreams/4a8f4e2a-7796-4569-bf82-f26a761a98b6/content#page=38)

**Lean** · `waqf_edition_retains_direct_management_and_omits_the_property_locator` compares the cited section with the selected locators in the two editions. The model assumes the section sets and the reading of the notice.

### RC13. Maharashtra reserves section 33 rulemaking from Deputy Commissioner delegation

Section 10(2) allows a Deputy Commissioner to perform Commissioner functions in accordance with the specified orders. Its proviso excludes making, altering or rescinding rules under section 33. Section 37 separately allows orders for prevention of disorder. When reviewing a traffic or public-order recital, the actor, the action taken and the enabling provision each matter. [Deputy Commissioner proviso](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/01/20250131582381884.pdf#page=19) · [Commissioner rulemaking section](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/01/20250131582381884.pdf#page=40) · [Public-order section](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/01/20250131582381884.pdf#page=46)

**Lean** · `police_deputy_rulemaking_exception_names_the_rulemaking_section` checks the locator in the proviso against the rulemaking section and the separate public-order section. It takes the exclusion as a source premise. Whether an individual order amounts to making or altering a rule requires its own analysis.

## Reproduction and remaining coverage

Regenerate the previous queues using the [preceding PDF and India Code pass](INDIA-CODE-GAZETTE-AUTHORITY-AUDIT.md#reproduction-and-remaining-coverage). Fetch the PDF versions in the source manifests and save UTF-8 page text marked `--- PDF N ---` alongside each one. Selected scans use OCR where the PDF lacks text. The check on page 9 of the Tamil Nadu manual-worker statute uses a visual transcription of the headings and the opening words of subsections 6(1) and 6(3), since its text layer drops the left edge of the operative clauses.

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first.csv documents vulnerabilities/data/pending-gazette-cohorts first-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later.csv documents vulnerabilities/data/pending-later-gazette-cohorts later-review

python vulnerabilities/tools/rebuild_gazette_queue.py first \
  previous-first.csv remaining-first.csv first-review/authority-resolutions.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  previous-later.csv remaining-later.csv later-review/reviewed-occurrences.csv

lean -DwarningAsError=true vulnerabilities/lean/IndiaPendingGazetteCohorts.lean
```

The audit has checked 14,409 of 19,334 first-recital citations outside the initial index and 12,305 of 14,630 later occurrences in the separate out-of-index queue. The first retains 4,925 rows and the later retains 2,325. These are scope measures for recognized recitals from the pinned corpus. They distinguish an address check from a determination of which provision governed a particular action.

AI assisted with screening, source review, drafting and formalization.
