# Railways administration, passenger refunds and claims

This pass records thirteen findings as of 9 December 2026. It compares the 2025 Railways Act changes, the 2026 Jan Vishwas amendments, the passenger refund rules and guidance, and the Railway Claims Tribunal Act, rules, and appointment framework. The [Lean module](lean/IndiaRailwayAdministration.lean) checks the dates, addresses, and examples specified under each finding. [Railways amendment](https://egazette.gov.in/WriteReadData/2025/262127.pdf) · [Railways commencement](https://egazette.gov.in/WriteReadData/2025/265558.pdf) · [Claims Tribunal Act](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_1_1_00006_198754_1517807325410&filename=a1987-54.pdf&type=actfile)

## Refund rules and public guidance

### 1. The refund amendment gives a start date earlier than the electronic Gazette date

G.S.R. 41(E) states that the new refund rules take effect from 16 January 2026. The notification and masthead are dated 16 January. The electronic Gazette identifier is dated 17 January. The text changes the charge on cancellation of confirmed Vande Bharat Sleeper Express tickets and extends its reserved-ticket rules to Amrit Bharat II Express. The two dates matter for determining which rule applies to a cancellation made on 16 January. [Gazette masthead](https://egazette.gov.in/WriteReadData/2026/269409.pdf#page=1) · [Commencement and amended rules](https://egazette.gov.in/WriteReadData/2026/269409.pdf#page=3)

**Lean.** `the_refund_amendment_states_a_start_before_the_electronic_gazette_date` compares the stated start and the date in the electronic identifier. It leaves the legally controlling publication date and the handling of a particular cancellation open.

### 2. The general e-ticket help page omits the special service cutoff

The IRCTC e-ticket cancellation page gives a four-hour cutoff for confirmed reservations without describing an exception by service. The January 2026 amendment sets an eight-hour cutoff for confirmed Vande Bharat Sleeper Express tickets and applies the reserved-ticket framework to Amrit Bharat II Express. IRCTC’s separate refund guide includes both the ordinary and special service rules. A cancellation six hours before scheduled departure sits within the period described on the general help page and within the no-refund period for the special confirmed tickets. [General IRCTC help](https://contents.irctc.co.in/en/eticketCancel.html) · [IRCTC refund guide](https://contents.irctc.co.in/en/RefundCancellationRules.pdf#page=2) · [Amendment](https://egazette.gov.in/WriteReadData/2026/269409.pdf#page=3)

**Lean.** `the_generic_help_cutoff_and_sleeper_cutoff_differ_at_six_hours` checks six hours against the two cutoffs. It assumes a confirmed ticket and ordinary passenger-initiated cancellation and leaves other refund grounds open.

### 3. The announced general refund timetable differs from the public guide

The ministry’s March 2026 announcement describes replacement of the 48-, 12- and four-hour bands with 72-, 24- and eight-hour bands. Its April magazine presents the revised bands for confirmed tickets. The IRCTC public guide checked in December still gives 48, 12 and four for ordinary confirmed tickets and describes the separate January 2026 rule for the two named services. The published announcement and the public filing instructions therefore give different time bands. The announcement records the policy change, while the Gazette and any operative implementation directions determine when and where it applies. [Ministry announcement](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2244597&lang=1&reg=1) · [April magazine](https://newindiasamachar.pib.gov.in/WriteReadData/flipbook/2026/apr/2nd/English/files/basic-html/page7.html) · [IRCTC refund guide](https://contents.irctc.co.in/en/RefundCancellationRules.pdf#page=2)

**Lean.** `the_march_refund_announcement_and_general_guide_show_different_windows` compares the two published lists. It leaves the commencement and applicability of any broader rollout open.

### 4. The announcement on e-ticket refunds leaves the delay claim procedure unclear

The March announcement says the requirement to file a Ticket Deposit Receipt (TDR) for e-tickets has been removed and that refunds will be automatic on cancellation. Rule 13 and the IRCTC guide still require an e-ticket holder who skips a journey because the train is over three hours late to file a TDR before actual departure. The announcement discusses cancellations generally and leaves that special claim procedure unaddressed. [March announcement](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2244597&lang=1&reg=1) · [Rule 13](https://contents.irctc.co.in/en/Refundrule2015.pdf#page=16) · [IRCTC delay claim instructions](https://contents.irctc.co.in/en/RefundCancellationRules.pdf#page=4)

**Lean.** `the_late_train_guide_requires_a_tdr_under_the_broad_announcement` checks the delay filing condition for an e-ticket holder who skips a train delayed four hours. It models the announcement’s general wording and leaves the scope and implementation of the announced change open.

### 5. The sleeper proviso can read as requiring two alternative actions

Rule 8(4) describes online cancellation and an online TDR as alternatives for e-ticket refund processing. The January proviso to Rule 8(7) carries forward the existing denial wording and sets an eight-hour cutoff. Reading the disjunction literally makes the absence of either action sufficient for denial. A timely cancellation on its own therefore satisfies the affirmative alternatives and also matches the literal denial condition. Reading the proviso as denying refunds when neither action was taken reconciles the two. [2015 Rule 8](https://contents.irctc.co.in/en/Refundrule2015.pdf#page=14) · [January proviso](https://egazette.gov.in/WriteReadData/2026/269409.pdf#page=3) · [Alternative filing instructions](https://contents.irctc.co.in/en/RefundCancellationRules.pdf#page=3)

**Lean.** `cancelling_without_a_separate_tdr_can_match_the_provisos_denial` evaluates the two express conditions with cancellation completed and a separate TDR absent. It assumes the literal disjunction in the denial and leaves the construction of the proviso open.

## Station penalty administration

### 6. The collection rule retains the fine wording after a new penalty was created

The August 2026 amendment changes Rule 4 of the cleanliness rules from a fine to a ₹1,000 penalty, with a competent court able to impose a fine after non-payment. It changes Rule 4 alone. Rule 5’s operative text authorises railway officials to collect the fine mentioned in the rules. The Railway Board’s September circular directs the zones to arrange collection of the penalty. The preserved collection language and the amendment now use different labels for the initial payment. [Earlier rules and circular](https://vcrc.in/wp-content/uploads/2020/05/TICKET-CHECKING-RULES-COMPILED.pdf#page=40) · [Jan Vishwas amendment to section 60(3)](https://egazette.gov.in/WriteReadData/2026/271642.pdf#page=79) · [Revised Rule 4](https://egazette.gov.in/WriteReadData/2026/275735.pdf#page=2) · [September commercial circular](https://www.staffnews.in/2026/09/provision-for-imposition-of-penalty-under-the-railway-station-rules.html)

**Lean.** `the_cleanliness_collection_rule_still_names_the_court_charge_label` compares the labels used in the collection provision and in the two steps of the revised rule. It checks the textual mismatch and leaves other sources of collection authority and individual proceedings open.

## Railway Claims Tribunal procedure and appointments

### 7. The general claims application provision omits the added rates jurisdiction

The Finance Act, 2017 added section 13(1B), bringing Railways Act Chapter VII rates matters into the Tribunal’s jurisdiction, and added that category to section 15’s jurisdictional bar. Section 16(1) still describes applications by reference to sections 13(1) and 13(1A). Railways Act section 36 separately supplies a complaint route for rates matters. The general application provision in the receiving Act still omits the category that the jurisdiction and bar provisions expressly include. [2017 amendments](https://egazette.gov.in/WriteReadData/2017/175141.pdf#page=55) · [Claims Tribunal Act, sections 15–16](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_1_1_00006_198754_1517807325410&filename=a1987-54.pdf&type=actfile#page=7) · [Railways Act, sections 33–36](https://indiacode.gov.in/server/api/core/bitstreams/8954f65e-7dc2-4347-9e30-f60c6e7a1ec4/content#page=27)

**Lean.** `the_rates_class_enters_jurisdiction_and_the_bar_but_not_section16` checks the rates category against the three lists. It assumes the statutory addresses and leaves the separate Chapter VII procedure open.

### 8. The goods-claim waiting period still cites the earlier notice provision

Section 17(1) of the Claims Tribunal Act gives claims for goods loss or damage a three-month waiting period, running from notice under section 78B of the defined Railways Act, which is the 1890 Act. Rule 7(1)(e) of the procedure rules now refers to notice under section 106 of the 1989 Act. In *Union of India v. Indian Oil Corporation*, the Supreme Court identified section 106 as the successor to section 78B. The judicial reading supplies a way to apply the clause, while the statute and procedural checklist still refer to different notice provisions. [Section 17](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_1_1_00006_198754_1517807325410&filename=a1987-54.pdf&type=actfile#page=8) · [Rule 7](https://thc.nic.in/Central%20Governmental%20Rules/Railway%20Claims%20Tribunal%20%28Procedure%29%20Rules%2C%201989.pdf#page=6) · [2024 Supreme Court judgment](https://api.sci.gov.in/supremecourt/2022/11932/11932_2022_1_1502_51616_Judgement_21-Mar-2024.pdf#page=29)

**Lean.** `the_goods_waiting_clause_and_document_rule_name_different_notices` checks the two Act-and-section addresses. It assumes the transcribed references and leaves their legal equivalence and the timeliness of an actual notice open.

### 9. The passenger fare checklist asks for a goods-notice provision

Rule 7(1) applies its list of documents to claims for compensation for goods as well as refunds of fare or freight. Item (e) lists the section 106 notice without a passenger exception. Section 106’s notice provisions concern carriage of goods and refund of an overcharge on goods. Rule 10 separately recognises passenger fare claims. Reading the checklist as requiring documents applicable to the particular relief can reconcile the provisions, but the text lists a goods notice for a broader class. [Rule 7](https://thc.nic.in/Central%20Governmental%20Rules/Railway%20Claims%20Tribunal%20%28Procedure%29%20Rules%2C%201989.pdf#page=6) · [Rule 10](https://thc.nic.in/Central%20Governmental%20Rules/Railway%20Claims%20Tribunal%20%28Procedure%29%20Rules%2C%201989.pdf#page=7) · [Section 106 reproduced by the Supreme Court](https://api.sci.gov.in/supremecourt/2022/11932/11932_2022_1_1502_51616_Judgement_21-Mar-2024.pdf#page=30)

**Lean.** `the_document_checklist_includes_passenger_fare_but_section106_does_not` compares a passenger fare refund with the two textual scopes. It assumes that a fare refund is distinct from a freight overcharge.

### 10. The receipt-endorsement rule still names physical presentation and post

The 2019 amendment permits claims by email and assigns the date the Registry receives the email. It separately calls for hard copies to follow by registered post. Rule 11(1) tells the Registrar to endorse the date of presentation or receipt through post. It omits the separate email receipt event. This matters where the email and the hard copies arrive on different dates. The ministry subsequently announced the e-RCT filing portal. [2019 amendment](https://indiacode.ecourtsindia.com/rules/gsr-575-e-railway-claims-tribunal-procedure-amendment-rules-2019-be624966/) · [Rule 11](https://thc.nic.in/Central%20Governmental%20Rules/Railway%20Claims%20Tribunal%20%28Procedure%29%20Rules%2C%201989.pdf#page=7) · [e-RCT rollout](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2233083&lang=1&reg=3)

**Lean.** `the_email_receipt_is_named_in_rule5_but_not_in_rule11` checks membership of email in the expressly described channels. It treats presentation in Rule 11 as physical for this comparison and leaves the date recorded in a particular case open.

### 11. The definition of regulations still names the Railway Rates Tribunal

The 2017 Finance Act transferred Chapter VII functions to the Railway Claims Tribunal and updated the definition of Tribunal in section 2(40) of the Railways Act. Sections 33 and 48 together give that Tribunal power to make regulations. Section 2(36) still defines regulations as those made by the Railway Rates Tribunal. The earlier name remains in the general definition that readers use when interpreting the new Tribunal’s regulations. [2017 amendment, section 163](https://egazette.gov.in/WriteReadData/2017/175141.pdf#page=55) · [Railways Act section 2(36)](https://indiacode.gov.in/server/api/core/bitstreams/8954f65e-7dc2-4347-9e30-f60c6e7a1ec4/content#page=13) · [Section 2(40)](https://indiacode.gov.in/server/api/core/bitstreams/8954f65e-7dc2-4347-9e30-f60c6e7a1ec4/content#page=14) · [Section 33](https://indiacode.gov.in/server/api/core/bitstreams/8954f65e-7dc2-4347-9e30-f60c6e7a1ec4/content#page=27) · [Section 48](https://indiacode.gov.in/server/api/core/bitstreams/8954f65e-7dc2-4347-9e30-f60c6e7a1ec4/content#page=29)

**Lean.** `the_definition_of_regulations_still_names_the_old_railway_tribunal` checks the identity of the two named bodies. It assumes the section 33 and section 48 reading and leaves the continuity of earlier regulations under savings clauses open.

### 12. The public-record procedure retains the earlier evidence statute

Section 18(3)(d) of the Claims Tribunal Act makes the power to request public records subject to sections 123 and 124 of the Indian Evidence Act, 1872. The Bharatiya Sakshya Adhiniyam commenced on 1 July 2024 and repealed that Act. Its sections 129 and 130 cover affairs of State and confidential official communications. Repeal savings and the General Clauses Act can affect the operative reading. The Claims Tribunal Act still gives the old addresses. [Section 18](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_1_1_00006_198754_1517807325410&filename=a1987-54.pdf&type=actfile#page=8) · [Replacement provisions](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=37) · [Repeal and savings](https://egazette.gov.in/WriteReadData/2023/250882.pdf#page=45) · [Commencement](https://egazette.gov.in/WriteReadData/2024/252352.pdf#page=2)

**Lean.** `the_public_record_provision_still_names_the_old_evidence_addresses` compares the two statute-and-section sets. It assumes the identified successor provisions and leaves evidentiary decisions in particular cases open.

### 13. The new Vice-Chairman qualification can differ from the definition used for bench composition

The Claims Tribunal Act counts a Vice-Chairman as a Judicial Member if they possess a qualification in section 5(3). On the Indian Legal Service route, that section requires three years in Grade I. The 2026 service rule allows appointment as Vice-Chairman (Judicial) through an Indian Legal Service rank of Additional Secretary or above without specifying that duration. The Tribunal Act requires a Judicial Member on an ordinary two-member bench. On the face of the two provisions, evidence of the new rank establishes the rule’s rank condition and leaves the duration in the Act’s definition to be checked. [Definitions, composition and section 5](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_1_1_00006_198754_1517807325410&filename=a1987-54.pdf&type=actfile) · [2026 Rule 25(IV)](https://egazette.gov.in/WriteReadData/2026/276693.pdf#page=32)

**Lean.** `the_new_vice_chair_route_can_miss_the_old_judicial_member_duration` checks a hypothetical candidate who meets the new rank condition and has two years in the old grade. It assumes that service history is possible and that the candidate relies on the Indian Legal Service route. It leaves the effect of the 2026 override and the qualifications of actual appointees open.

## Coverage and replication

The [source manifest](data/railway-administration/sources.csv) records the public PDFs and guide pages used in the replay. The [PDF inventory](data/railway-administration/pdf-coverage.csv) records selected pages and selectable-text coverage. The [numbered index](data/railway-administration/numbered-index.csv) locates the selected amending provisions. The [refund-window comparison](data/railway-administration/refund-windows.csv) and [text checks](data/railway-administration/text-checks.csv) record the matches against the public documents. The page images confirm that the consolidated Rule 8 names both compensation sections and that the Bengali magazine’s revised last interval is eight hours. [2020 venue amendment](https://egazette.gov.in/WriteReadData/2020/215351.pdf#page=3) · [Consolidated Rule 8](https://thc.nic.in/Central%20Governmental%20Rules/Railway%20Claims%20Tribunal%20%28Procedure%29%20Rules%2C%201989.pdf#page=7) · [Bengali magazine](https://newindiasamachar.pib.gov.in/WriteReadData/Magazine/2026/Apr/M202604164.pdf#page=7)

The screen checked 69,900 pinned texts at India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506` and recorded 16 files with explicit subject references. The [corpus coverage](data/railway-administration/corpus-coverage.csv) gives the counts by publication group. The separate document review indexed 16 numbered amending provisions and covered 106 selected pages across 21 PDFs, alongside three HTML pages. The [earlier amendment report](AMENDMENT-REVIEW.md#railways-act-1989-section-197) addresses the section 176 references retained in section 197.

Save the documents under the manifest names. Use [extract_paginated_pdf_text.swift](tools/extract_paginated_pdf_text.swift) to make page-marked text companions to the PDFs. From the repository root, run the scanner with the pinned corpus, document directory, manifest and output directory.

```sh
python3 vulnerabilities/tools/scan_railway_administration.py \
  /path/to/india-corpus /path/to/railway-sources \
  vulnerabilities/data/railway-administration/sources.csv /path/to/results
```
