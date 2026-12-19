# Fire legislation transitions in Delhi, Chandigarh, Madhya Pradesh and Assam

This pass indexes 205 numbered provisions or instructions across the selected instruments, six items in Assam’s 2026 Jan Vishwas schedule, and 25 certificate and other form headings. The catalogue includes 36 Delhi May amendment items, eight Delhi August items, 40 Chandigarh adaptation modifications and 22 final rules, and 38 Madhya Pradesh sections and 61 rules. An address scan checked 38 explicit local references in the two selected final rulebooks. A valid reference to the wrong provision can pass that scan, as Madhya Pradesh rule 48(5) illustrates. Source review goes through 10 December 2026. [Sources](data/state-fire-transitions-2026/sources.csv) · [Numbered provisions](data/state-fire-transitions-2026/numbered-provisions.csv) · [Assam schedule index](data/state-fire-transitions-2026/assam-schedule.csv) · [Forms](data/state-fire-transitions-2026/forms.csv) · [Address coverage](data/state-fire-transitions-2026/address-coverage.csv)

## Delhi

### 1. The October deferral names an effective date 53 days before its masthead

The rules styled the Delhi Fire Service (Amendment) Rules, 2025 place changes to rules 34–38 and the First and Seventh Schedules on a 90-day commencement clause. The 16 October 2026 Gazette names 24 August for its extended period. The earlier date and the later issue create a question about the treatment of applications and decisions in between. The comparison uses the 16 October masthead, while the electronic Gazette identifier is dated 17 October. [Original commencement](https://egazette.gov.in/WriteReadData/2026/272885.pdf#page=53) · [October masthead](https://egazette.gov.in/WriteReadData/2026/277257.pdf#page=1) · [Deferral](https://egazette.gov.in/WriteReadData/2026/277257.pdf#page=2)

`delhi_deferral_names_an_earlier_start_than_its_gazette` checks the two dates and the 53-day calendar difference. It leaves the legal effect of the extension on earlier decisions open.

### 2. The stated 270 days uses both printed endpoints

The deferral names 24 August 2026 through 20 May 2027 and calls it 270 days. The elapsed difference is 269 days, so including both endpoints yields 270. The May issue bears a 26 May date and an electronic identifier dated 27 May. Adding 90 calendar days to those dates produces 24 and 25 August respectively. The correct publication date and the treatment of the closing day matter to any operative-date conclusion. [May issue and commencement](https://egazette.gov.in/WriteReadData/2026/272885.pdf#page=53) · [October deferral](https://egazette.gov.in/WriteReadData/2026/277257.pdf#page=2) · [Date comparisons](data/state-fire-transitions-2026/date-comparisons.csv)

`delhi_deferral_endpoints_count_270_days_inclusively` verifies the raw calendar arithmetic and both 90-day examples. The model assumes the printed dates are the inputs to arithmetic.

### 3. The August Act and rules have separate commencement conditions

Delhi Act 9 of 2026 requires a date appointed by Gazette notification. The August rules instead depend on notification of amended Unified Building Bye-Laws under section 57(1) of the Delhi Development Act. A DDA notice dated 19 August modifies the building bye-laws’ plinth inspection provisions. Its existence alone leaves open whether it supplies the fire rules’ specified trigger, particularly because the fire rules notice is dated 28 August. The available sources did not establish the respective commencement events. [Act 9](https://delhi.gov.in/sites/default/files/centralized-cos/delhi_act_no_09_of_year_2026.pdf#page=2) · [Fire rules commencement](https://egazette.gov.in/WriteReadData/2026/275847.pdf#page=8) · [DDA plinth notice](https://egazette.gov.in/WriteReadData/2026/275626.pdf#page=8)

`delhi_act_and_august_rules_have_distinct_commencement_triggers` checks the two types of trigger and distinguishes the rules’ trigger from publication of the rules themselves.

### 4. The BIS standards changed before the May rule amendments

BIS established SP 7:2026, National Building Construction Standards 2026, and withdrew SP 7:2016, National Building Code of India 2016, on 30 April. The May fire amendments still use the title “National Building Code of India,” with language referring to change over time. The August fire amendments direct deletion or replacement of several references, subject to their separate commencement condition. The applicable edition in a given rule depends on how the instrument incorporates the standards. [BIS notice](https://egazette.gov.in/WriteReadData/2026/272177.pdf#page=2) · [May definition](https://egazette.gov.in/WriteReadData/2026/272885.pdf#page=53) · [August changes](https://egazette.gov.in/WriteReadData/2026/275847.pdf#page=8)

`bis_replaced_its_2016_edition_before_delhis_may_rules` checks the two BIS dates against the date of the May issue. It assumes those dates and leaves incorporation into the fire rules open.

### 5. The August Form J amendment repeats item 6 and cites the wrong schedule

Item 6 on page 9 amends a rule 29 reference. After item 7, page 10 prints another item 6 identifying a Form J in the Seventh Schedule of the 2026 amendment rules themselves. The May 2025 amendment instrument assigned Form J for the inspection report to the First Schedule. Its Seventh Schedule starts with qualifications and experience. The August replacement’s own caption still points to rule 35. [First item 6](https://egazette.gov.in/WriteReadData/2026/275847.pdf#page=9) · [Second item 6 and the form](https://egazette.gov.in/WriteReadData/2026/275847.pdf#page=10) · [May Form J](https://egazette.gov.in/WriteReadData/2026/272885.pdf#page=66) · [May Seventh Schedule](https://egazette.gov.in/WriteReadData/2026/272885.pdf#page=95)

`delhi_august_form_amendment_repeats_its_number_and_names_the_wrong_schedule` counts the two item 6 headings and compares the two schedule numbers.

### 6. The 2010 rules already sent renewal and annual declarations to other forms

The published 2010 rules send renewal under rule 37(1) to Form I. The First Schedule labels Form I as the grant application and Form J as renewal with a rule 37(1) caption. Rule 38(2) asks for annual declarations in Form J, while the printed declaration is Form K. Those discrepancies matter when the 2010 provisions govern a filing, including a saved application. [Rules 35–38](https://dfs.delhi.gov.in/sites/default/files/Dfs/generic_multiple_files/dfs_rules_2010.pdf#page=15) · [Form I](https://dfs.delhi.gov.in/sites/default/files/Dfs/generic_multiple_files/dfs_rules_2010.pdf#page=30) · [Form J](https://dfs.delhi.gov.in/sites/default/files/Dfs/generic_multiple_files/dfs_rules_2010.pdf#page=31) · [Form K](https://dfs.delhi.gov.in/sites/default/files/Dfs/generic_multiple_files/dfs_rules_2010.pdf#page=32)

`delhis_2010_renewal_and_annual_rules_point_to_other_forms` compares both rule references with the printed form purposes.

### 7. The auditor definition starts separately from the auditor issuance rules

The May amendment adds the Fire Safety Auditor definition to rule 2 and links it to the Seventh Schedule. The list of delayed amendments includes substituted rule 35 and both the First and Seventh Schedules, while it leaves rule 2 in the publication group. The earlier rule 35 gives issuance to the Director or a designated officer. A definition at publication and an altered power to issue certificates have separate commencement questions. [Definition and delayed items](https://egazette.gov.in/WriteReadData/2026/272885.pdf#page=53) · [Substituted rule 35](https://egazette.gov.in/WriteReadData/2026/272885.pdf#page=58) · [Earlier rule 35](https://dfs.delhi.gov.in/sites/default/files/Dfs/generic_multiple_files/dfs_rules_2010.pdf#page=15) · [October order](https://egazette.gov.in/WriteReadData/2026/277257.pdf#page=2)

`delhi_auditor_definition_and_issuance_package_are_in_different_phases` checks membership of rule 2, rule 35 and the two schedules in the printed delayed list.

## Chandigarh

### 8. The final Gazette stages the agency rules separately from the certificate rules

The May extension inserts section 55A, creating an agency licensing route. The final Chandigarh rules are in the 16 November Gazette after the September consultation. Rule 1 places rules 12–15, including agency applications and qualifications, on a 90-day delay. Rules 7 and 8 are in the general publication group. The licence application provision and the certificate procedure therefore have separate start conditions. [Section 55A](https://egazette.gov.in/WriteReadData/2026/272301.pdf#page=48) · [Final commencement](https://egazette.servantsofknowledge.in/details/in.gazette.chandigarh.2026-11-16.132_gazette_2026-16_11_2026/pdf/#page=1) · [Certificate rules](https://egazette.servantsofknowledge.in/details/in.gazette.chandigarh.2026-11-16.132_gazette_2026-16_11_2026/pdf/#page=4) · [Agency application](https://egazette.servantsofknowledge.in/details/in.gazette.chandigarh.2026-11-16.132_gazette_2026-16_11_2026/pdf/#page=6)

`chandigarh_certificate_and_agency_rules_have_different_start_phases` compares the rule groups at publication and before and once 90 full days have elapsed. It models the printed distinction without assigning an operative calendar day.

### 9. The July 2026 certificate requirement precedes publication of Form F

The May adaptation puts a yearly July certificate by a licensed agency in section 19(6). The November rules identify Form F for that requirement. July 2026 falls after the date of the extension notice and before publication of Form F in the November package. The sources establish that timing for this package. Any interim form, licensing arrangement or transitional treatment requires separate evidence. [May extension](https://egazette.gov.in/WriteReadData/2026/272301.pdf#page=42) · [July requirement](https://egazette.gov.in/WriteReadData/2026/272301.pdf#page=45) · [Form F rule](https://egazette.servantsofknowledge.in/details/in.gazette.chandigarh.2026-11-16.132_gazette_2026-16_11_2026/pdf/#page=4) · [Published Form F](https://egazette.servantsofknowledge.in/details/in.gazette.chandigarh.2026-11-16.132_gazette_2026-16_11_2026/pdf/#page=39)

`chandigarh_first_july_under_the_extended_act_precedes_the_rules_issue` checks the July window between the two recorded issue dates.

### 10. The agency compliance certificate has a separate statutory purpose

Rule 7 uses Form E for issuance of the Fire Safety Certificate. Rules 7 and 8 use Form F for the agency’s annual compliance certificate. Rule 14(v) expressly distinguishes an agency certificate from the statutory Fire Safety Certificate under sections 19 and 20. A database or case file should preserve that distinction even where both certificates concern the same building. [Forms E and F in the rules](https://egazette.servantsofknowledge.in/details/in.gazette.chandigarh.2026-11-16.132_gazette_2026-16_11_2026/pdf/#page=4) · [Rule 14](https://egazette.servantsofknowledge.in/details/in.gazette.chandigarh.2026-11-16.132_gazette_2026-16_11_2026/pdf/#page=8) · [Forms](https://egazette.servantsofknowledge.in/details/in.gazette.chandigarh.2026-11-16.132_gazette_2026-16_11_2026/pdf/#page=37)

`chandigarh_agency_compliance_certificate_differs_from_the_statutory_certificate` checks the two roles assigned to the forms.

### 11. Earlier Chandigarh certificates keep their original period under the saving

Rule 22(2)(d) expressly saves a valid certificate issued under the 1991 rules and subsisting immediately before commencement for the period for which it was issued, subject to the Act and cancellation, supersession or other legal action. The new Form E states a five-year period from issuance, with its own qualifications. The new period and the saving for earlier certificates apply to different records. [Rule 22](https://egazette.servantsofknowledge.in/details/in.gazette.chandigarh.2026-11-16.132_gazette_2026-16_11_2026/pdf/#page=11) · [New Form E](https://egazette.servantsofknowledge.in/details/in.gazette.chandigarh.2026-11-16.132_gazette_2026-16_11_2026/pdf/#page=37)

`chandigarh_savings_preserve_the_legacy_expiry_date` uses a hypothetical earlier three-year duration to compare the preserved input with the newly printed five-year duration. It assumes the earlier certificate falls within the saving.

### 12. Chandigarh and Delhi use different defaults for pending applications

Chandigarh rule 22(2)(e) calls for pending matters to be dealt with under the new rules insofar as practicable, preserving earlier acts and accrued positions. Delhi’s May and August commencement provisos instead direct that applications pending on commencement use the provisions in force at application. A shared transition rule would lose this difference. [Chandigarh saving](https://egazette.servantsofknowledge.in/details/in.gazette.chandigarh.2026-11-16.132_gazette_2026-16_11_2026/pdf/#page=11) · [Delhi May proviso](https://egazette.gov.in/WriteReadData/2026/272885.pdf#page=53) · [Delhi August proviso](https://egazette.gov.in/WriteReadData/2026/275847.pdf#page=8)

`the_delhi_and_chandigarh_pending_application_rules_use_different_defaults` compares the two defaults as printed, without deciding which previously accrued protections govern a particular case.

### 13. The Chandigarh renewal change follows the relocated classification

Base Haryana section 20(3) ties renewal duration to clauses (a) and (b) of section 18(2). Chandigarh replaces section 18, placing those groups in subsection (1), and substitutes references in section 20(3) to subsection (1) alongside a five-year renewal period. The words “of section 18” follow the phrase being substituted in the base text. Matching the amendment instruction against that full sentence preserves the target. [Relocated section 18](https://egazette.gov.in/WriteReadData/2026/272301.pdf#page=44) · [Renewal adaptation](https://egazette.gov.in/WriteReadData/2026/272301.pdf#page=45) · [Base wording](https://egazette.gov.in/WriteReadData/2026/272301.pdf#page=57)

`chandigarh_renewal_tracks_the_relocated_building_classification` checks the unchanged section number and the amended subsection number.

## Madhya Pradesh

### 14. The statewide commencement notice follows both the appointed start and the rulebook

Act 16 of 2026 was first published on 3 September. Section 1(3) requires a notification and allows distinct dates by area and provision. The 21 October Gazette invokes that provision to bring the whole Act into operation statewide from 3 September. The General Rules use their own publication date, 12 October. The printed timeline places the rulebook 39 days after the named start and nine days before publication of the appointment. [Regulation and assent](https://simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL05vdGlmaWNhdGlvbiBvZiB0aGUgTWFkaHlhIFByYWRlc2ggQWduaXNoYW1hbiBFdmFtIEFwYXRrYWxpbiBTZXZheWVuIEFkaGluaXlhbSwgMjAyNi5wZGY%3D#page=16) · [General Rules](https://egazette.servantsofknowledge.in/details/in.gazette.madhya.2026-10-12.307.Extraordinary/pdf/#page=2) · [Statewide appointment](https://egazette.servantsofknowledge.in/details/in.gazette.madhya.2026-10-21.322.Extraordinary/pdf/#page=1)

`madhya_pradesh_rules_were_published_between_the_appointed_day_and_appointment_issue` checks the three dates and intervals. It leaves legal operation during the earlier periods open.

### 15. The rules define existing buildings by the rules’ own commencement

Rule 2(1)(e) uses completion of the superstructure before commencement of the rules, subject to proof from a local body. The threshold therefore differs from a test keyed to the parent Act’s named date. Rule 42 uses the classification in the renewal assessment. [Definition](https://egazette.servantsofknowledge.in/details/in.gazette.madhya.2026-10-12.307.Extraordinary/pdf/#page=2) · [Definition continued](https://egazette.servantsofknowledge.in/details/in.gazette.madhya.2026-10-12.307.Extraordinary/pdf/#page=3) · [Renewal procedure](https://egazette.servantsofknowledge.in/details/in.gazette.madhya.2026-10-12.307.Extraordinary/pdf/#page=29) · [Parent appointment](https://egazette.servantsofknowledge.in/details/in.gazette.madhya.2026-10-21.322.Extraordinary/pdf/#page=1)

`madhya_pradesh_existing_building_definition_uses_the_rules_date` tests a hypothetical 20 September completion against both dates. It models the timing element, assuming that the proof and other conditions are supplied.

### 16. The agency licence validity clause cites the application subsection

Sub-rule 48(2) provides for a qualified-agency application. Sub-rule 48(4) describes issuance by the Director or authorised officer. Sub-rule 48(5), specifying the period of a licence from issuance, directs readers to a licence issued under sub-rule (2). [Application](https://egazette.servantsofknowledge.in/details/in.gazette.madhya.2026-10-12.307.Extraordinary/pdf/#page=34) · [Issuance and validity](https://egazette.servantsofknowledge.in/details/in.gazette.madhya.2026-10-12.307.Extraordinary/pdf/#page=35)

`madhya_pradesh_licence_validity_points_to_application_rather_than_issuance` compares the printed target with the application and issuance paragraphs.

### 17. The Act’s express jurisdiction reference names the dereliction section

Section 24 gives its Judicial Magistrate floor for an offence under section 19, the dereliction-of-duty section. The adjoining section 18 contains separate offences. Section 23 refers more broadly to penalty imposition for offences committed under the Act. The local citation explains where the express floor applies on its face. Other applicable procedural law still matters for jurisdiction. [Section 18](https://simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL05vdGlmaWNhdGlvbiBvZiB0aGUgTWFkaHlhIFByYWRlc2ggQWduaXNoYW1hbiBFdmFtIEFwYXRrYWxpbiBTZXZheWVuIEFkaGluaXlhbSwgMjAyNi5wZGY%3D#page=22) · [Section 19](https://simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL05vdGlmaWNhdGlvbiBvZiB0aGUgTWFkaHlhIFByYWRlc2ggQWduaXNoYW1hbiBFdmFtIEFwYXRrYWxpbiBTZXZheWVuIEFkaGluaXlhbSwgMjAyNi5wZGY%3D#page=23) · [Sections 23 and 24](https://simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL05vdGlmaWNhdGlvbiBvZiB0aGUgTWFkaHlhIFByYWRlc2ggQWduaXNoYW1hbiBFdmFtIEFwYXRrYWxpbiBTZXZheWVuIEFkaGluaXlhbSwgMjAyNi5wZGY%3D#page=24)

`madhya_pradesh_jurisdiction_clause_names_the_dereliction_section` checks the printed jurisdiction target against the two neighbouring offence addresses.

### 18. The appeal filing and disposal periods start at separate events

Section 25 ordinarily gives 30 days from the order to file and provides a sufficient-cause route. Rule 52(3) calls for disposal within 30 days from receipt and caps an extended period at 60 days from filing. The three event dates can differ. [Section 25](https://simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL05vdGlmaWNhdGlvbiBvZiB0aGUgTWFkaHlhIFByYWRlc2ggQWduaXNoYW1hbiBFdmFtIEFwYXRrYWxpbiBTZXZheWVuIEFkaGluaXlhbSwgMjAyNi5wZGY%3D#page=24) · [Rule 52](https://egazette.servantsofknowledge.in/details/in.gazette.madhya.2026-10-12.307.Extraordinary/pdf/#page=38) · [Outer deadline](https://egazette.servantsofknowledge.in/details/in.gazette.madhya.2026-10-12.307.Extraordinary/pdf/#page=39)

`madhya_pradesh_filing_and_disposal_clocks_measure_different_events` shows the different elapsed-day outcomes using an order on day one, filing on day ten and receipt on day twelve. It assumes those dates and leaves calendar rules and extensions open.

### 19. Pending renewal can continue a certificate past its face expiry

Rule 42(1) prescribes filing at least 60 days before expiry. Its renewal proviso continues the certificate where the issuing authority has reached no decision by expiry, until the decision arrives. A register that stops solely on the face expiry loses the pending-decision condition. [Filing time](https://egazette.servantsofknowledge.in/details/in.gazette.madhya.2026-10-12.307.Extraordinary/pdf/#page=29) · [Continuation proviso](https://egazette.servantsofknowledge.in/details/in.gazette.madhya.2026-10-12.307.Extraordinary/pdf/#page=30)

`madhya_pradesh_pending_renewal_continues_the_certificate_past_expiry` compares otherwise identical examples after face expiry, with and without a pending decision. It assumes the application is one to which the renewal proviso applies.

## Assam

### 20. The fire amendment is one of six items under an immediate commencement clause

Assam’s 2026 Jan Vishwas Act says it comes into force at once and preserves earlier acts, liabilities and proceedings as provided in section 3. The six schedule entries include the fire Act as item 4, covering sections 2, 20, 21 and 31 of Assam Act LIII of 2025. The item addresses the standards and application framework within the broader Act. [Assent and publication](https://prsindia.org/files/bills_acts/acts_states/assam/2026/Act13of2026AS.pdf#page=2) · [Commencement and savings](https://prsindia.org/files/bills_acts/acts_states/assam/2026/Act13of2026AS.pdf#page=3) · [Fire item](https://prsindia.org/files/bills_acts/acts_states/assam/2026/Act13of2026AS.pdf#page=9) · [Six-entry index](data/state-fire-transitions-2026/assam-schedule.csv)

`assam_fire_amendment_is_one_entry_in_the_immediate_2026_schedule` checks the recorded commencement clause, item number and number of scheduled entries.

### 21. Assam’s risk schedule still prints 2016 edition citations

Item 4 replaces the definition in section 2(x) with National Building Construction Standards, as revised by BIS, and uses the updated name in section 20(2). The parent Act’s Schedule I still prints NBC 2016 Part IV citations in several risk-classification rows. Item 4 amends specified sections and contains no substitution of Schedule I. How the earlier edition references are incorporated is a separate construction question. [New definition and use](https://prsindia.org/files/bills_acts/acts_states/assam/2026/Act13of2026AS.pdf#page=9) · [Remainder of item 4](https://prsindia.org/files/bills_acts/acts_states/assam/2026/Act13of2026AS.pdf#page=10) · [Printed Schedule I](https://prsindia.org/files/bills_acts/acts_states/assam/2025/Act53of2025AS.pdf#page=32) · [BIS edition notice](https://egazette.gov.in/WriteReadData/2026/272177.pdf#page=2)

`assam_retains_2016_citations_in_its_risk_schedule` compares one transcribed edition reference in the risk schedule with the revised definition.

### 22. The rewritten section 31 uses section 20(2) as its operative route

Earlier section 31 names the building bye-laws and National Building Code directly in its overriding provision. The amendment directs buildings under section 20 to the requirements of section 20(2). That substituted subsection sets out the standards reference and powers to make specified changes by notification. The amended section 31 therefore requires a reader to follow the section 20 text and relevant notices. [Former section 31](https://prsindia.org/files/bills_acts/acts_states/assam/2025/Act53of2025AS.pdf#page=18) · [Substituted section 20(2)](https://prsindia.org/files/bills_acts/acts_states/assam/2026/Act13of2026AS.pdf#page=9) · [Substituted section 31](https://prsindia.org/files/bills_acts/acts_states/assam/2026/Act13of2026AS.pdf#page=10)

`assam_section_thirty_one_uses_the_amended_section_twenty_route` checks the exact target. It assumes the transcribed reference and leaves individual notifications open.

### 23. Both Assam versions qualify pre-construction physical inspection

The two printed versions of section 21(2) both say physical inspection of the site or building occurs “if so required.” The August replacement changes how the recommendation points to the standards in section 20(2). Reading only the abbreviated OCR output would lose the qualification in the original provision. [Original section 21(2)](https://prsindia.org/files/bills_acts/acts_states/assam/2025/Act53of2025AS.pdf#page=13) · [Replacement](https://prsindia.org/files/bills_acts/acts_states/assam/2026/Act13of2026AS.pdf#page=10) · [Visual evidence](data/state-fire-transitions-2026/manual-evidence.csv)

`assam_both_versions_qualify_preconstruction_site_inspection` compares the two condition strings through a Boolean model of that qualification.

### 24. Assam’s new land-use penalty points to the preceding subsection

In item 5 of the same Act, the text inserts the new declaration and premium restriction as section 5(10) of the land reclassification law. It then adds section 8A. Both the marginal heading and section 8A(1) name section 5(9) as the contravention that triggers the penalty. Section 8A(2) separately describes the response to use without a declaration and payment. The exact operative addresses differ within the same printed page. [Assam Gazette item 5](https://prsindia.org/files/bills_acts/acts_states/assam/2026/Act13of2026AS.pdf#page=14)

`assam_land_penalty_cites_the_subsection_before_the_new_restriction` checks that both addresses are in section 5 and that the printed penalty target is one number earlier. It leaves enforcement and the treatment of any earlier obligations open.

## Reproduction

Use the pinned PDFs, with `--- PDF N ---` markers in UTF-8 text sidecars. The Assam Gazette copies, Madhya Pradesh Act, rules and one-page appointment use English page-image recognition. The remaining documents use plain PDF extraction. The MP Act section 5–7 headings on page 19 and key clauses were checked on rendered pages. The scanner verifies the source hashes and bounded anchors before comparing addresses and dates. [Source manifest](data/state-fire-transitions-2026/sources.csv) · [Checked anchors](data/state-fire-transitions-2026/checked-anchors.csv) · [Visual evidence](data/state-fire-transitions-2026/manual-evidence.csv) · [Lean proofs](lean/IndiaStateFireTransitions2026.lean)

```sh
python vulnerabilities/tools/scan_state_fire_transitions.py \
  /path/to/pinned-documents vulnerabilities/data/state-fire-transitions-2026 \
  /path/to/results
lean -DwarningAsError=true vulnerabilities/lean/IndiaStateFireTransitions2026.lean
```
