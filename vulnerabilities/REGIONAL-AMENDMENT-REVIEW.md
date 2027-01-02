# Regional amendment review

This pass checks six enacted state Jan Vishwas schedules against principal Acts, delegated rules and commencement notices. It adds eight findings with [Lean statements](lean/IndiaRegionalAmendmentReview.lean). The source review is dated 8 December 2026.

## Gujarat

### Agricultural produce markets rulemaking and section 59(3)

Gujarat Act 12 of 2025 changes the agricultural produce markets provision that authorises penalties for breaching rules. The replacement names a list of sections under which the rules must have been made. It includes sections 72 and 75 and every section from 111 to 123. The principal Act's numbering ends at section 64. Section 59 still contains the general rulemaking grant. Item 2 of the schedule identifies the correct principal Act by title and number, so the out-of-range references arise inside its replacement text. The appointed commencement of Gujarat Act 12 remains unverified in this pass.

`gujarat_market_rule_references_exceed_principal_act_numbering` assumes the printed list and the verified upper bound of the parent Act's numbering. It checks which fifteen references exceed that bound. It leaves open which rulemaking sources the legislature intended and how the remaining references operate. [2025 Gazette, item 2(3)](https://uncomplycate.com/wp-content/uploads/2025/10/Gujarat-Jan-Vishwas-Amendment-of-Provisions-Act-2025-SEP232025.pdf#page=6) · [Principal Act, sections 62–64](https://cpahmedabad.gujarat.gov.in/Upload/KHETUTPADAN15092023.pdf#page=41) · [2020 amendments to section 59](https://prsindia.org/files/bills_acts/acts_states/gujarat/1964/1964GJ20.pdf#page=102) · [Gazette commencement clause](https://uncomplycate.com/wp-content/uploads/2025/10/Gujarat-Jan-Vishwas-Amendment-of-Provisions-Act-2025-SEP232025.pdf#page=1)

## Haryana

### Apartment declaration penalty and the referenced deadline

The substituted section 24A(1) exposes an owner to a penalty of ten to fifty lakh rupees for failing to **file** a declaration within the period specified in section 2 of the Haryana Apartment Ownership Act, 1983. The cited proviso to section 2 requires the owner to **execute and register** the declaration within ninety days of the specified certificate. Section 13(4) separately requires the manager or board of managers to send certified copies, and rule 7 supplies a form for that duty. An administrative order reproduced in a Supreme Court judgment uses filing as shorthand when describing the section 2 requirement. The new penalty's wording leaves room for that reading and for a reading that treats filing as a separate act.

`haryana_declaration_penalty_borrows_deadline_for_different_action` checks the transcribed actors, acts and deadline. It verifies that section 24A imports the owner's registration clock for wording framed as filing, and that the separate certified-copy duty belongs to a different statutory actor. The encoding makes no determination about a particular declaration or penalty. [Haryana Gazette, item 21](https://investharyana.in/content/pdfs/Haryana_Jan_Vishwas_Act_Gazette.pdf#page=13) · [Section 2 reproduced in Supreme Court judgment](https://api.sci.gov.in/supremecourt/2020/20041/20041_2020_2_1501_67588_Judgement_20-Jan-2026.pdf#page=49) · [Principal Act, section 13](https://prsindia.org/files/bills_acts/acts_states/haryana/1983/1983HR10.pdf#page=12) · [Rule 7](https://upload.indiacode.nic.in/showfile?actid=AC_HR_67_103_00007_00007_1748862486632&filename=haryana_apartment_ownership_rules%2C_1987_.pdf&type=rule#page=2)

## Madhya Pradesh

### Motor tax tokens and omitted section 12

Schedule item 11 omits section 12 of the Madhya Pradesh Motoryan Karadhan Adhiniyam, 1991. The Transport Department activated this item on 23 January 2026. The published Madhya Pradesh rules' definition of token still points to section 12(10), and rule 9(1) describes the form of the token required by section 12(1)(a). The compiled rules consulted reproduce the original Madhya Pradesh notification. India Code indexes that copy under Chhattisgarh. The repeal notice and proof concern the Madhya Pradesh parent Act. A successor to either Madhya Pradesh rule was not verified in this pass.

`mp_token_rules_cite_subdivisions_of_the_omitted_section` takes the printed references and the notified omission as source facts. It checks that both rule addresses name subdivisions of the same removed section. An independently authorised document, later amendment or saving provision can matter to the treatment of an actual token. [Enacted omission](https://mpmandiboard.in/images/files/2027_12.11.25_0001.pdf#page=25) · [Transport Department commencement Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.madhya.2026-01-23.19.Extraordinary/) · [Original rules, definition](https://upload.indiacode.nic.in/showfile?actid=AC_CG_61_1084_00002_00002_1556177296624&filename=chhattisgarh_motor_vehicle_taxation_rule1991_date_18.12.1991.pdf&type=rule#page=1) · [Original rules, rule 9](https://upload.indiacode.nic.in/showfile?actid=AC_CG_61_1084_00002_00002_1556177296624&filename=chhattisgarh_motor_vehicle_taxation_rule1991_date_18.12.1991.pdf&type=rule#page=7)

### Fisheries Act compounding schedule

Item 1 directs omission of section 8 of the Madhya Pradesh Fisheries Act, 1948, which provides for compounding. The Act's Schedule identifies the listed offences as compoundable under section 8. Item 1 amends the offence and penalty provisions, with the Schedule left outside its changes. Once that item commences, the Schedule's heading will still refer to the omitted power. A separate commencement notice for item 1 was not verified in this pass.

`mp_fisheries_schedule_retains_reference_to_removed_compounding_power` checks that the old Schedule names the section removed by the enacted instruction and that the Schedule itself is retained in the model. The result describes the enacted text and its effect on that reference upon commencement. [2025 Gazette, item 1](https://mpmandiboard.in/images/files/2027_12.11.25_0001.pdf#page=16) · [Original Schedule](https://prsindia.org/files/bills_acts/acts_states/madhya-pradesh/1948/1948MP8.pdf#page=7) · [Staggered commencement provision](https://mpvidhansabha.nic.in/Bill%202025/ACT%20No%2015%20of%20%202025.pdf#page=14)

## Maharashtra

### Profession tax composition and Form XX

Item 6 of Maharashtra Act 56 of 2025 deletes sections 20, 21 and 23 of the profession tax Act. The default commencement rule in section 5(1)(ii) of the Maharashtra General Clauses Act makes the publication of assent on 31 December 2025 the operative day. In the Tax Department's published rule compilation, rule 27B gives the Commissioner the Form XX intimation procedure for composition money accepted under section 23. The procedure refers to the omitted provision. This pass verified the published wording and located no later rule amendment addressing the reference. The amendment's savings remain relevant to earlier proceedings.

`maharashtra_profession_tax_intimation_depends_on_removed_section` takes the rule's exact form designation and statutory target. It checks that the Form XX procedure in rule 27B depends on a section named in the deletion list. The theorem supplies no conclusion about composition previously undertaken or the collection of tax and administrative penalties. [Assent and publication](https://prsindia.org/files/bills_acts/acts_states/maharashtra/2025/Act56of2025MH.pdf#page=2) · [Deletion](https://prsindia.org/files/bills_acts/acts_states/maharashtra/2025/Act56of2025MH.pdf#page=9) · [Default commencement rule](https://www.indiacode.nic.in/bitstream/123456789/20056/1/the_maharashtra_general_clauses_act..pdf#page=10) · [Tax Department rules, rule 27B](https://mahagst.gov.in/public/uploads/mvatservices/1760342379Maharashtra%20Profession%20Tax%20Rules%2C%201975%20_OCR.pdf#page=23)

### Shop and establishment appeals and noncompliance

Section 31B of the Maharashtra Shops and Establishments (Regulation of Employment and Conditions of Service) Act, 2017, allows sixty days from receipt of an adjudication order to file an appeal and sixty days from filing for the authority to dispose of it. Subsection (5) separately provides for criminal punishment after ninety days of noncompliance with the applicable order. The text can therefore reach the original order's ninety-day threshold while a timely appeal is still awaiting decision, if the original order stays operative during the appeal.

`maharashtra_shops_order_deadline_can_arrive_during_timely_appeal` checks an example with same-day receipt, filing on day 55 and decision on day 105. Both appeal clocks are satisfied, with the decision after the original order's compliance deadline. The legal significance depends on a stay and on which order is operative. Those questions remain outside the arithmetic. [Enacted section 31B](https://prsindia.org/files/bills_acts/acts_states/maharashtra/2025/Act56of2025MH.pdf#page=11)

## Rajasthan

### Collector rank in the Stamp Act penalty provision

Act 4 of 2026 adds section 83(4) to the Rajasthan Stamp Act, 1998. Its authorised English text bars imposition of a Chapter VII penalty by an officer at or above Collector rank. The Hindi text contains the same pair of negations. The earlier Jan Vishwas ordinance used the same formulation. A clause meant to set a rank floor would need to put the prohibition on the below-Collector band. The actual wording instead excludes the Collector and more senior officers. The subsection is a prohibition, so the remaining rank band gains no appointment or power simply from being outside it.

`rajasthan_stamp_act_bars_collector_and_higher_ranks_in_both_texts` takes the two printed rank comparisons and treats higher rank as larger. It proves that every rank at or above Collector falls inside the expressed prohibition in both versions. Appointment authority or a corrective construction requires separate legal analysis. [English Act, section 83(4)](https://prsindia.org/files/bills_acts/acts_states/rajasthan/2026/Act4of2026RJ.pdf#page=38) · [Hindi Gazette](https://prsindia.org/files/bills_acts/acts_states/rajasthan/2026/Act4of2026RJ.pdf#page=17) · [Earlier ordinance](https://prsindia.org/files/bills_acts/bills_states/rajasthan/2025/Ord2of2025RJ.pdf#page=33)

## Tripura

### Repealed private-markets legislation and retained references

Tripura Act 12 of 2025, published on 4 November with immediate commencement, lists the Tripura Markets Act, 1979, for repeal. The Market Rules' licence application still names section 3 of that Act. Section 6(2) of the separate Tripura Agricultural Produce Markets Act, 1980, still expresses the boundary of its scheme as an exclusion from the 1979 Act. The 2025 saving preserves certain earlier actions and treatment of enactments incorporated or referred to elsewhere. This finding is the continued presence of the references to the older licensing regime.

`tripura_market_licence_and_produce_exclusion_name_repealed_act` takes the repeal date and the source identity of the two citations. It checks that both target Tripura Act 10 of 1979 after its repeal. It leaves the effect of the savings and any applicable new licensing regime to legal interpretation. [Tripura repeal schedule](https://prsindia.org/files/bills_acts/acts_states/tripura/2025/Act12of2025TR.pdf#page=4) · [Commencement and savings](https://prsindia.org/files/bills_acts/acts_states/tripura/2025/Act12of2025TR.pdf#page=3) · [Licence application rule](https://thc.nic.in/Tripura%20State%20Lagislation%20Acts/The%20Tripura%20Markets%20Act%2C%201979..pdf#page=3) · [Produce Markets Act, section 6(2)](https://www.indiacode.nic.in/bitstream/123456789/18207/1/the_tripura_agricultural_produce_mrkets_act_1980_with_amendments.pdf#page=10)

## Coverage and review

The schedule screen covered 116 English pages across six enacted Gazettes, with OCR on 22 pages. The eighteen candidates are wording prompts for review. For example, the Madhya Pradesh Gazette omits subsection (3) of sections 79 and 80 of the agricultural markets law. The lexical output starts at the later word “Section” in those instructions. The Gazette confirms the narrower omission. In the Gujarat co-operative society amendment, the two supposedly mismatched clause letters name an offence in section 147 and its different corresponding penalty label in section 148. The 2013 amendment explicitly paired those labels. Haryana's municipal tables likewise share section numbers 191 and 258 across the fine and penalty tables. Each occurrence names a different subsection. [Coverage and candidate data](data/regional-amendment-review/analysis.csv) · [Madhya Pradesh wording](https://mpmandiboard.in/images/files/2027_12.11.25_0001.pdf#page=22) · [Gujarat amendment establishing the co-operative labels](https://soco.bank.in/pdf/govt/guj/Amendment%20inGujarat%20Co-Op%20Societies%20ACT%202008.pdf#page=9) · [Haryana penalty tables](https://investharyana.in/content/pdfs/Haryana_Jan_Vishwas_Act_Gazette.pdf#page=26)

The targeted Tripura repeal pass reprocessed 129 text companions for 131 catalogue entries and indexed 2,917 provisional sections. Its one title-match flag is a rate-of-interest reference inside the Agricultural Debtors Relief Act, which the same 2025 schedule also lists for repeal. The 1979 Agricultural Indebtedness Relief Act had already repealed that 1975 Act to the extent of overlapping subject matter. The remaining-reference finding above came from checking the separate agricultural markets Act and the original market rules. [Repeal entries](data/regional-amendment-review/tripura-repeals.csv) · [Targeted title match](data/regional-amendment-review/tripura-repeal-matches.csv) · [Co-listed repeals](https://prsindia.org/files/bills_acts/acts_states/tripura/2025/Act12of2025TR.pdf#page=4)

## Reproduction

Use the PDF copies and the page ranges from the [Gazette manifest](data/regional-amendment-review/sources.csv). Store each PDF as `<document>.pdf` and use the OCR executable described in the [PDF recovery instructions](FURTHER-STATE-AUDIT.md#reproduce-the-recovered-pdf-scan).

```sh
data=vulnerabilities/data/regional-amendment-review
python3 vulnerabilities/tools/scan_state_amendment_schedules.py \
  "$data/sources.csv" regional-pdfs regional-replay \
  --ocr-tool pdf-recovery/ocr-pages --ocr-cache regional-ocr-cache
cmp regional-replay/analysis.csv "$data/analysis.csv"
cmp regional-replay/candidates.csv "$data/candidates.csv"
```

For the Tripura cross-reference pass, select the Tripura rows from the [earlier companion manifest](data/state-text-continuation/sources.csv), keeping its header. Run the [earlier text scan](FURTHER-STATE-AUDIT.md#reproduce-the-text-audit) on those companions using `--repeal-register "$data/tripura-repeals.csv"`. Compare the header and the `repealed_act` rows from its flags file with `$data/tripura-repeal-matches.csv`.

Run the [Lean file](lean/IndiaRegionalAmendmentReview.lean) with Lean 4.35.0 and the Global Law checkout from the previous review.

```sh
proof="$PWD/vulnerabilities/lean/IndiaRegionalAmendmentReview.lean"
(
  cd global-law/lean-proofs
  lake build +LegalProofs.History &&
    lake env lean -DwarningAsError=true "$proof"
)
```
