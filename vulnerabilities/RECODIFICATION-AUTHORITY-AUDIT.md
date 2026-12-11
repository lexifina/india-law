# Recodification and Gazette authority

This pass checks 96 first-recital citations and 109 later occurrences from India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506` against identified Act and Gazette editions. The source review runs through 11 December 2026. A located address identifies the provision in the cited edition. Its use in a particular instrument can also depend on territory, commencement and savings. [First-recital ledger](data/recodification-citations/authority-resolutions.csv) · [Later-recital totals](data/recodification-later-citations/review-totals.csv) · [Lean proofs](lean/IndiaRecodificationAuthorities.lean)

## Probate jurisdiction and the Haryana Courts Act

### RA01. Haryana changed the short title and preserved the Punjab Act number

Haryana Act 15 of 2021 deems the short-title substitutions in its schedule effective from 1 November 1966. Section 4 preserves the Act numbers and years. The schedule includes the Punjab Courts Act, 1918, Punjab Act 6 of 1918. The 2026 amendment accordingly uses the title Haryana Courts Act, 1918 and still identifies the parent by its Punjab Act number in the marginal heading. [Deemed Haryana short title with the existing number](https://prsindia.org/files/bills_acts/acts_states/haryana/2021/Act%20No%2015%20of%202021%20Haryana.pdf#page=2) · [Punjab Courts Act in the enacted schedule](https://prsindia.org/files/bills_acts/acts_states/haryana/2021/Act%20No%2015%20of%202021%20Haryana.pdf#page=3) · [2026 Haryana title and earlier Punjab Act number](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-09-21.Extra-Ordinary_Leg-35-2026/pdf/#page=2)

**Lean** · `haryana_courts_short_title_changes_without_renumbering` checks the difference in the short titles, equality of the original identifiers and ordering of the deemed date and publication date.

### RA02. Haryana replaced two repealed succession references with the 1925 Act

The earlier section 30(2)(a) named the Indian Succession Act, 1865 and the Probate and Administration Act, 1881. Haryana Act 29 of 2026 substitutes the Indian Succession Act, 1925. The Punjab and Haryana High Court had already applied successor-law reasoning to earlier notifications in *Shubinder Singh Brar v. Geetinder Grewal*, decided 20 May 2025. The Court reproduced the earlier writ decision treating the notifications' references as referring to the 1925 Act. The Delhi High Court's published appendix still prints the older references in its edition of section 30(2)(a). [Earlier Haryana provision naming the 1865 and 1881 Acts](https://prsindia.org/files/bills_acts/acts_states/haryana/1918/1918HR6.pdf#page=15) · [Enacted substitution of the 1925 Act](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-09-21.Extra-Ordinary_Leg-35-2026/pdf/#page=2) · [High Court judgment, paragraphs 19–22](https://www.casemine.com/judgement/in/68a592115bb27d687fa4e5aa) · [Earlier references in the Delhi High Court appendix](https://delhihighcourt.nic.in/files/2024-04/courtrulefile_wav7l7ar.pdf#page=5)

**Lean** · `haryana_amendment_updates_the_acts_referenced_in_the_old_probate_clause` compares the old Act list with the substitution and verifies that the Chandigarh judgment predates the Haryana amendment. It uses the published texts and dates as inputs.

### RA03. The replacement clause retains District Judge where an earlier notification used District Delegate

The 2026 replacement still describes proceedings that cannot be disposed of by the District Judge. High Court notification 274-Gaz. of 22 June 1932 used District Delegates when naming the proceedings that authorised subordinate judges could take up. The later notification of 28 November 1995 superseded the 1932 order, according to the text reproduced in *Shubinder Singh Brar*. Section 264 of the Succession Act gives District Judges probate jurisdiction subject to its terms, and section 286 bars District Delegates from granting probate in contested cases. The two officer names therefore give different results on a literal reading in an otherwise eligible contested case. The comparison concerns the wording and leaves the scope of any current delegation to the applicable law and court orders. [District Judge wording in the replacement](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-09-21.Extra-Ordinary_Leg-35-2026/pdf/#page=2) · [High Court's published 1932 notifications](https://highcourtchd.gov.in/sub_pages/left_menu/Rules_orders/high_court_rules/vol1/Chap20partBV1.pdf#page=4) · [Judgment reproducing the superseding notification](https://www.casemine.com/judgement/in/68a592115bb27d687fa4e5aa) · [District Judge probate jurisdiction](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=75) · [District Delegate restriction on contested grants](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=79)

**Lean** · `the_judge_and_delegate_phrases_select_different_cases_on_a_literal_reading` tests the same hypothetical contested matter under each officer label. It assumes the District Judge has jurisdiction over that matter and the District Delegate is barred by section 286. It checks that the condition of being unable to dispose of the matter holds for the Delegate and fails for the Judge in that example.

### RA04. The October issue publishes the authorised Hindi translation

The 21 September English Gazette records assent to Act 29 of 2026 on 17 September. The 8 October issue records approval of the Hindi translation on 30 September and publishes it under section 4A(b) of the Haryana Official Language Act, 1969. The approval and publication dates of the translation describe later events in the publication history of the same Act. [English Gazette and assent](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-09-21.Extra-Ordinary_Leg-35-2026/pdf/#page=2) · [Hindi translation publication and approval](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2026-10-08.Extra-Ordinary_Leg-No-35-2026/pdf/#page=1)

**Lean** · `the_hindi_courts_amendment_publication_follows_the_english_gazette` orders all four recorded dates.

## Principal enactments and transitional recitals

### RA05. The special railway project definition survived repeal of the amending Act

Act 11 of 2008 inserted clause 2(37A) into the Railways Act, 1989 and deems its commencement to be 31 January 2008. The Repealing and Amending Act, 2016 lists the whole of the 2008 amending Act in its repeal schedule. The current Railways Act edition still contains the definition. The Allahabad High Court separately held that the repeal left the land-acquisition chapter inserted by that amendment in force. [2008 insertion of clause 37A](https://prsindia.org/files/bills_acts/acts_parliament/2008/the-railways-%28amendment%29-act%2C-2008.pdf#page=1) · [Repeal of Act 11 of 2008](https://indiacode.gov.in/server/api/core/bitstreams/d6428c2f-ab22-4a77-8c54-9bd849aafa1e/content#page=14) · [Repeal's saving for other enactments](https://indiacode.gov.in/server/api/core/bitstreams/d6428c2f-ab22-4a77-8c54-9bd849aafa1e/content#page=3) · [Current clause in the parent Act](https://indiacode.gov.in/server/api/core/bitstreams/8954f65e-7dc2-4347-9e30-f60c6e7a1ec4/content#page=14) · [Allahabad High Court decision, paragraph 8 onward](https://elegalix.allahabadhighcourt.in/elegalix/WebDownloadOriginalHCJudgmentDocument.do?translatedJudgmentID=2272#page=6)

**Lean** · `the_repealed_railways_amendment_and_the_surviving_parent_locator_are_distinct` checks the two recorded Act identifiers, the 2008 deemed commencement, the recorded repeal and the location of the clause in the later principal Act. The incorporation and repeal are source inputs.

### RA06. The 2026 project notices cite different Acts for the same clause

The May Gazette identifies Act 11 of 2008 in its clause 37(A) recital. A June Gazette names the 1989 parent Act and also mentions the 2008 amendment in a parenthetical. An October Gazette identifies Act 24 of 1989 directly. In the parent Act the label is section 2(37A). Tracing the insertion identifies the clause in the principal Act after repeal of the amending Act. [May Gazette cites Act 11 of 2008](https://egazette.gov.in/WriteReadData/2026/272350.pdf#page=2) · [June Gazette names the principal Act with an amendment parenthetical](https://egazette.gov.in/WriteReadData/2026/273076.pdf#page=2) · [October Gazette cites Act 24 of 1989](https://egazette.gov.in/WriteReadData/2026/277387.pdf#page=2)

**Lean** · `the_may_and_october_railway_notices_name_different_enactments` compares the May and October Act numbers with the recorded amending and principal Act identifiers.

### RA07. Bihar's magistrate notices retain both criminal-procedure addresses

The December 2025 Gazette prints High Court orders that pair section 11(3) of the Code of Criminal Procedure, 1973 with section 9(3) of the Bharatiya Nagarik Suraksha Sanhita, 2023. The new Sanhita commenced for these provisions on 1 July 2024. Its section 531(2)(a) preserves the old Code's procedure for the listed matters pending immediately before commencement. The relevant date for that saving is the pendency of the proceeding. The date of publication of a roster order records a different event. [Bihar recital uses both magistrate provisions](https://egazette.servantsofknowledge.in/details/in.gov.bih.gazette.2025-12-24.52/pdf/#page=8) · [Same paired recital on page 13](https://egazette.servantsofknowledge.in/details/in.gov.bih.gazette.2025-12-24.52/pdf/#page=13) · [Same paired recital on page 17](https://egazette.servantsofknowledge.in/details/in.gov.bih.gazette.2025-12-24.52/pdf/#page=17) · [Pendency at commencement condition](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=156) · [July 2024 commencement](https://egazette.gov.in/WriteReadData/2024/252354.pdf#page=2)

**Lean** · `the_bihar_recital_lists_both_codes_while_saving_depends_on_pendency` checks the two transcribed addresses and evaluates the modeled saving in a pending and a later-started case. The model assumes the listed procedural category and the pendency facts for each case.

### RA08. The Indian Tolls Act has a distinct numbered provision in Tamil Nadu

The December 2025 Tamil Nadu toll notice invokes section 2(2) of Central Act VIII of 1851. The central Act print gives section 2 without that numbered subdivision. Tamil Nadu Act 63 of 1997 expressly amends the Tamil Nadu text of section 2(2), including adding a further clause. The State amendment gives the numbered address its territorial basis. [State amendment to section 2](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1942/1942TN14.pdf#page=4) · [Original printed subsection 2 heading](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1942/1942TN14.pdf#page=5) · [Recent Tamil Nadu toll citation](https://www.stationeryprinting.tn.gov.in/extraordinary/2025/862_Ex_II_2_2025.pdf#page=1) · [Central Act, section 2](https://www.indiacode.nic.in/bitstream/123456789/2274/1/a1851-8.pdf#page=2)

**Lean** · `the_tamil_tolls_subsection_belongs_to_the_state_edition_of_the_same_act` checks the equality of the Act identifiers and the difference between the locators. It takes the numbered subsection in the Tamil Nadu amendment from the Gazette image.

## Reproduction and remaining coverage

Reconstruct the incoming queues using the [territorial-powers review](TERRITORIAL-POWERS-AUTHORITY-AUDIT.md#reproduction-and-pending-coverage). Download the PDFs in the source register and supply adjacent UTF-8 page text marked `--- PDF N ---`. The tolls anchor uses the visually transcribed heading on PDF page 5. The tax compilation's `/cNN` glyphs were decoded with Windows-1252 values on pages where the extractor returned numeric glyph names. [Source register](data/recodification-citations/sources.csv) · [Checked page wording](data/recodification-citations/source-checklist.csv)

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first.csv documents vulnerabilities/data/recodification-citations first-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later.csv documents vulnerabilities/data/recodification-later-citations later-review

python vulnerabilities/tools/rebuild_gazette_queue.py first \
  previous-first.csv remaining-first.csv first-review/authority-resolutions.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  previous-later.csv remaining-later.csv later-review/reviewed-occurrences.csv

lean -DwarningAsError=true vulnerabilities/lean/IndiaRecodificationAuthorities.lean
```

The first-recital queue has 16,031 of 19,334 citations checked and 3,303 open. The later-recital queue has 13,368 of 14,630 occurrences checked and 1,262 open. These figures measure the pinned corpus queues and the identified editions. The Lean proofs use the reported source facts and stated assumptions.

AI assisted with screening, research, drafting and formalization.
