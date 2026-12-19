# Local authority transitions and Gazette citations

This pass checks 88 first-recital citations and 43 later occurrences from India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. The review covers selected publications from Chhattisgarh, Goa, Karnataka, Maharashtra, Odisha, Punjab and Telangana. Each address is recorded against the identified edition. The cases below compare the operative text, the relevant amendment and the Gazette recital where available. [First-recital ledger](data/local-authority-citations/authority-resolutions.csv) · [Later-recital totals](data/local-authority-later-citations/review-totals.csv) · [Lean proofs](lean/IndiaLocalAuthorityTransitions.lean)

## Bengaluru property-tax recovery

### LT01. The March 2024 amendment moved the recovery powers to section 156

As enacted, section 148 contained the express powers to recover by distraint and to attach a bank account or immovable property where sufficient distraint could not be made. Karnataka Act 17 of 2024 was published on 7 March 2024 and came into force at once. It omitted section 148 and inserted the recovery powers in section 156(4) and (5), alongside changes to the demand and appeal provisions. The section 156 citations in the March draft recovery forms fit that sequence. The subsequent repeal and saving of earlier rules under the Greater Bengaluru Governance Act involve a separate transition. [Original section 148 governs demand and recovery](https://prsindia.org/files/bills_acts/acts_states/karnataka/2020/Act53of2020Karnataka.pdf#page=54) · [Act 17 of 2024 was published on 7 March and commenced at once](https://prsindia.org/files/bills_acts/acts_states/karnataka/2020/Act53of2020Karnataka.pdf#page=141) · [Amendment omits section 148](https://prsindia.org/files/bills_acts/acts_states/karnataka/2020/Act53of2020Karnataka.pdf#page=144) · [Amendment moves the recovery language into section 156](https://prsindia.org/files/bills_acts/acts_states/karnataka/2020/Act53of2020Karnataka.pdf#page=145) · [Later municipal transition](KARNATAKA-SERVICES-AND-GOVERNANCE-AUDIT.md)

**Lean** · `bbmp_draft_uses_the_section_that_received_the_recovery_power` compares the amendment and draft publication dates and the three section numbers. It takes the date and statutory allocation from the named editions.

### LT02. Two March draft forms give the wrong year for their own rules

The draft movable-property warrant and immovable-property attachment form both refer to the property-tax rules as Rules 2023. The August final Gazette identifies the March publication as the draft of the Rules, 2024. The corresponding final forms both say Rules 2024. These are templates printed in the draft and final instruments. [Draft movable-property warrant refers to Rules 2023](https://archive.org/download/in.gazette.karnataka_d.2024-03-19.7087/7087.pdf#page=77) · [Draft immovable-property form refers to Rules 2023](https://archive.org/download/in.gazette.karnataka_d.2024-03-19.7087/7087.pdf#page=82) · [August Gazette recites the March draft and makes Rules 2024](https://archive.org/download/in.gazette.karnataka_eo.2024-08-12.389/389.pdf#page=1) · [Final movable-property warrant says Rules 2024](https://archive.org/download/in.gazette.karnataka_eo.2024-08-12.389/389.pdf#page=45) · [Final immovable-property form says Rules 2024](https://archive.org/download/in.gazette.karnataka_eo.2024-08-12.389/389.pdf#page=53)

**Lean** · `bbmp_final_forms_correct_the_draft_rule_year` checks that both draft form bodies give a different year from the stated short title and that both final forms give that short-title year.

### LT03. The electronic service route retains an affixture requirement

Rule 8(1) provides for direct service and a recorded acknowledgment. Rule 8(4) requires affixture where direct service could not be made and email was used. Rule 8(5) requires affixture following electronic messaging. Rule 9(1) measures the thirty-day period for distraint from service of the demand and addresses stays granted by the appellate authorities. An electronic delivery record alone leaves the affixture step unverified in that route. [Rule 8 requires affixture after electronic service](https://archive.org/download/in.gazette.karnataka_eo.2024-08-12.389/389.pdf#page=9) · [Rule 9 measures thirty days from service](https://archive.org/download/in.gazette.karnataka_eo.2024-08-12.389/389.pdf#page=9)

**Lean** · `bbmp_electronic_service_route_includes_affixture` compares electronic service with and without affixture and the direct-service example. Its direct-service input represents proper direct service under rule 8(1). The model focuses on the stated service steps.

## Goa municipal and investment powers

### LT04. The 1969 corrigendum explains the two identifiers for the Municipalities Act

The July 1969 original Gazette correction identifies the May publication of the Goa, Daman and Diu Municipalities Act, 1968. It replaces Act No. 16 of 1968 with Act No. 7 of 1969. An India Code consolidation still prints the earlier identifier. The November 2026 section 298 recital uses the corrected identifier and the same short-title year. The correction supplies the documentary link between those readings. [Consolidated edition prints the original number](https://indiacode.gov.in/server/api/core/bitstreams/7667eace-438a-40a1-823a-07dfcdadb421/content#page=10) · [Series I No. 15 dated 10 July 1969](https://archive.org/download/in.goa.egaz.6970-15.SI/6970-15-SI-OG.pdf#page=1) · [Corrigendum No. LD/2/27/N-22-69](https://archive.org/download/in.goa.egaz.6970-15.SI/6970-15-SI-OG.pdf#page=5) · [Corrected Act number on the next page](https://archive.org/download/in.goa.egaz.6970-15.SI/6970-15-SI-OG.pdf#page=6) · [November 2026 section 298 recital uses Act 7 of 1969](https://archive.org/download/in.goa.egaz.2627-34.SII/2627-34-SII-OG.pdf#page=51)

**Lean** · `goa_administrator_recital_uses_the_corrected_municipal_act_number` checks the number-year pair in the 2026 recital against the pair printed in the corrigendum and the original pair it replaces.

### LT05. A Goa investment-area declaration has two draft publication requirements

Under section 42 of the Goa Investment Promotion and Facilitation of Single Window Clearance Act, a notified area can also be subject to a declaration that specified local building-control and revenue provisions cease to apply. The associated compensation period for the local authorities is at least five years. Before issuing a subsection (1) notification, the Government must publish the proposal in the Gazette and in at least one non-English newspaper circulating in the area. The objection period is one month from Gazette publication. Subsection (3) sets a condition on issuing the final notification where objections are made. [Declaration and local-authority provisions](https://indiacode.gov.in/server/api/core/bitstreams/b1f69a7e-8547-4699-8360-463f15f8156b/content#page=15) · [Newspaper publication and objection period](https://indiacode.gov.in/server/api/core/bitstreams/b1f69a7e-8547-4699-8360-463f15f8156b/content#page=16)

**Lean** · `goa_investment_declaration_has_two_publication_requirements` checks five examples under the modeled publication, time and objection conditions. It treats a valid objection as one that the Government has found sufficient and valid and assumes that the other substantive conditions are met.

## State enabling powers and territorial scope

### LT06. The Chhattisgarh excise rules use the immediate-force exception

The State Act's India Code source is an edition headed Madhya Pradesh Excise Act, 1915. Its section 62(3) lists the clauses that require previous publication and includes clause (f). The proviso permits rules without previous publication where the State Government considers immediate force necessary. The November 2024 Chhattisgarh notification invokes clauses (f), (g) and (h) and expressly cites that proviso. Its recital identifies the exception the Government relied on. The conditions for a specific instrument depend on the Chhattisgarh law in force and the Government's decision. [Previous publication and the immediate-force proviso](https://indiacode.gov.in/server/api/core/bitstreams/7b3b6499-dcf3-4ca7-986a-64e60196a784/content#page=38) · [November 2024 notice invokes the proviso](https://archive.org/download/in.gazette.chhattisgarh.eo.2024-11-18.716/716.pdf#page=2)

**Lean** · `chhattisgarh_excise_proviso_changes_the_draft_requirement_for_clause_f` tests the printed clause list and the stated exception for clause (f). It uses clause (g) as an example outside that list.

### LT07. Maharashtra's City of Bombay exclusion contains a delegation exception

Section 1(2) of the Maharashtra Land Revenue Code excludes Chapter XVI in the City of Bombay with seven individually named exceptions. General rulemaking under section 328 appears in that chapter. The exception list expressly includes section 330A, which provides for delegation by Gazette notification. An order under section 330A still depends on the application of the particular power delegated and the conditions on the authority exercising it. [City of Bombay exceptions in section 1(2)](https://bombayhighcourt.gov.in/bhc/libweb/legislation/acts/1966.41.pdf#page=19) · [Section 328 general rulemaking](https://bombayhighcourt.gov.in/bhc/libweb/legislation/acts/1966.41.pdf#page=100) · [Section 330A delegation by notification](https://bombayhighcourt.gov.in/bhc/libweb/legislation/acts/1966.41.pdf#page=104)

**Lean** · `maharashtra_city_scope_distinguishes_general_rulemaking_and_delegation` tests section 328 and section 330A against the list of exceptions in the printed section.

### LT08. The Telangana Panchayat Act's notified-area exclusion cites a repealed Act

Section 1(2)(c) in the reviewed Telangana Panchayat Raj Act, 2018 excludes areas declared under section 389A of the Telangana Municipalities Act, 1965. Section 299 of the 2019 Municipalities Act repeals that earlier Act. The saving in section 299(3) can continue earlier compatible notifications that have neither lapsed nor been superseded. Resolving a specific area's status therefore requires its designation and any later orders. [Notified-area exclusion points to section 389A](https://thc.nic.in/Central%20Governmental%20Acts/Telangana%20Panchayat%20Raj%20Act%2C%202018..pdf#page=20) · [Section 299 repeals both predecessor Acts](https://indiacode.gov.in/server/api/core/bitstreams/0981f9f8-6e27-437b-80fb-fff2017f60c1/content#page=218) · [Saving for consistent instruments](https://indiacode.gov.in/server/api/core/bitstreams/0981f9f8-6e27-437b-80fb-fff2017f60c1/content#page=219)

**Lean** · `telangana_notified_area_exception_names_the_repealed_municipal_act` checks the recorded 389A address and the presence of its parent Act's year in the two-entry repeal list. The enactment titles supply the identity match.

### LT09. Odisha's joint tax appointment rests on two separate section 3 provisions

The November 2019 Gazette appoints the same officers for GST and VAT. It cites sections 3 and 5 of the GST Act and section 3(2) of the VAT Act. The GST section lists classes of officers and separately deems VAT officers appointed under GST. The VAT section provides for appointments to assist the Sales Tax Commissioner. The Gazette states that the appointments take effect as officers assume charge. The authority for a particular assessment still depends on the applicable tax, jurisdiction and appointment. [VAT appointments to assist the Commissioner](https://blinkvisa.com/blog/wp-content/uploads/2022/07/The-Orissa-Value-Added-Tax-Act-2004.pdf#page=17) · [GST appointment and power provisions](https://gstcouncil.gov.in/sites/default/files/2024-02/odisha-sgst.pdf#page=16) · [State-tax officer powers and delegation](https://gstcouncil.gov.in/sites/default/files/2024-02/odisha-sgst.pdf#page=17) · [November 2019 dual appointment cites both Acts](https://archive.org/download/in.gazette.odisha.2019-11-06.2123/2123.pdf#page=1)

**Lean** · `odisha_joint_appointment_recital_uses_two_statutory_addresses` compares the Act identifiers, verifies that the section numbers coincide and checks the VAT subsection cited in the recital.

### LT10. The factory-linked Punjab close-day proviso prints the earlier Factories Act

The first proviso to section 10(1) of the Punjab Shops and Commercial Establishments Act allows an establishment attached to a factory to follow the factory's substituted close day on the conditions specified by the Factories Act, 1948. The second proviso separately empowers the Government to fix a close day by notification for classes of establishments. The Occupational Safety, Health and Working Conditions Code names the Factories Act in its repeals and commenced on 21 November 2025. The factory-linked cross-reference requires checking the applicable successor, construction and saving provisions. [Factory-linked proviso and independent power to fix the close day](https://prsindia.org/files/bills_acts/acts_states/punjab/1958/1958PB15.pdf#page=15) · [Safety Code repeal includes the Factories Act](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content#page=74) · [November 2025 appointed date for the Safety Code](https://egazette.gov.in/WriteReadData/2025/267884.pdf#page=1)

**Lean** · `punjab_factory_linked_close_day_points_to_the_repealed_factories_act` compares the printed Factory Act identifier with the Code's repeal entry and records the separate State close-day power in the same subsection.

## Reproduction and remaining coverage

Reconstruct the incoming queues using the [planning-authority review](PLANNING-AUTHORITY-AUDIT.md#reproduction-and-remaining-coverage). Download the registered PDF versions and supply adjacent UTF-8 page text marked `--- PDF N ---`. The Punjab Act's pages 15 and 25 were inspected visually because the PDF supplies those pages as images. Transcribe the checked clauses or use optical character recognition and verify it against the images. [Source register](data/local-authority-citations/sources.csv) · [Checked page wording](data/local-authority-citations/source-checklist.csv)

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first.csv documents vulnerabilities/data/local-authority-citations first-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later.csv documents vulnerabilities/data/local-authority-later-citations later-review

python vulnerabilities/tools/rebuild_gazette_queue.py first \
  previous-first.csv remaining-first.csv first-review/authority-resolutions.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  previous-later.csv remaining-later.csv later-review/reviewed-occurrences.csv
```

Of the citations outside the original parent index, 16,365 of 19,334 first recitals and 13,550 of 14,630 later occurrences have now been checked. The respective queues retain 2,969 and 1,080 entries. These totals measure review of the pinned sources. They leave uncaptured legislation, local instruments and other law outside those totals. [Expanded coverage](EXPANDED-AUDIT.md)
