# State land acquisition variants

Reviewed on 9 December 2026. This pass records 19 findings in Andhra Pradesh, Gujarat, Tamil Nadu and Telangana. It compares enacted state provisions, published rules and orders, and Supreme Court judgments against the current central text. Each [Lean theorem](lean/IndiaStateLandAcquisitionVariants.lean) checks a stated comparison or example. The cited documents establish the premises.

The earlier [land acquisition audit](LAND-ACQUISITION-AND-REHABILITATION-AUDIT.md) covers the central procedure and selected Assam, Haryana and Maharashtra provisions. Several of the newly examined Acts repeat the earlier state's wording on agreed awards and payment safeguards. The findings below give separate checks of the state texts and implementation.

## Andhra Pradesh

### 1. The 2 km boundary can receive two different factors

The September 2026 substitution of Andhra rule 28(1) uses 1.05 within 2 km of an urban local body's boundary and 1.10 from 2 km to 5 km. On an inclusive reading of both descriptions, a rural parcel exactly 2 km from the boundary meets both conditions. The rule also gives 1.25 above 5 km and separately gives 1.50 for Scheduled Areas. The worked example uses a parcel outside a Scheduled Area. [Andhra Pradesh G.O.Ms.No. 584, rule 28(1)](https://egazette.servantsofknowledge.in/details/in.gazette.andhra_extraordinary.2026-09-15.672/pdf/#page=2)

**Lean.** `exactly_two_kilometres_can_match_two_andhra_rates` checks the inclusive comparison and resulting ₹1.05 crore and ₹1.10 crore for ₹1 crore of market value, before any other additions.

### 2. Two urban boundaries can put a single rural parcel in different bands

The amended rule expresses the bands by distance from the boundaries of any urban local body. A rural parcel can be 1 km from one and 4 km from another. The rule supplies no express selection step for that case. Taking the closest boundary would place this example in the first band. An office measuring from the second body's boundary would place it in the middle band. [Andhra Pradesh G.O.Ms.No. 584](https://egazette.servantsofknowledge.in/details/in.gazette.andhra_extraordinary.2026-09-15.672/pdf/#page=2) · [Central First Schedule](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=48)

**Lean.** `different_urban_bodies_can_place_the_same_parcel_in_different_bands` checks the band for each assumed distance. This example tests distinct boundaries; neither distance is itself an endpoint.

### 3. The new multiplier does not state how to treat a pending award

The published 2014 rule uses 1.25 for rural land outside Scheduled Areas. The September 2026 rule substitutes the distance bands, including 1.05 near an urban boundary. It identifies the preceding July draft and supplies no express transition for an acquisition notified earlier with its award still pending. Section 26 fixes the date of market value by reference to the preliminary notification. It does not separately state which version of a state factor applies to a pending award. The scope of any intervening or project-specific notification should be checked in an actual acquisition. [2014 rule 28](https://naredcotelangana.com/pdf/Go/2014REV_MS389-land%20acquisition%20%26%20compensation%20rules%202014PDF.pdf#page=15) · [September Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.andhra_extraordinary.2026-09-15.672/pdf/#page=1) · [Central section 26](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=25)

**Lean.** `an_award_pending_at_the_andhra_rate_change_can_have_two_factored_amounts` uses a notice on 1 August 2026 and an award on 1 October. On ₹1 crore of market value, the difference between the two calculations is ₹20 lakh before additions. Selecting the applicable factor remains a legal question.

### 4. The printed reconveyance rule can open before the amended Act

Andhra rule 34 uses five years of non-use from possession for its reconveyance procedure. Amendment Act 22 of 2018 changes section 101 to the later of five years or the period specified for establishing the project. For a project with an eight-year establishment period, the rule's printed threshold is reached before the statutory threshold. An applicable later rule or notification can affect implementation. [Andhra rule 34](https://naredcotelangana.com/pdf/Go/2014REV_MS389-land%20acquisition%20%26%20compensation%20rules%202014PDF.pdf#page=18) · [Andhra amendment, section 11](https://prsindia.org/files/bills_acts/acts_states/andhra-pradesh/2018/2018AP22.pdf#page=5)

**Lean.** `andhra_rule34_can_reach_reconveyance_before_amended_section101` checks six years of non-use against a five-year procedural threshold and an eight-year project period measured from possession.

### 5. An Andhra consent instruction points to a post-notification meeting in Scheduled Areas

For acquisition exempted from Chapters II and III, Andhra rule 19 refers to section 11(2) read with section 41 for taking consent in a Scheduled Area. Section 11(2) calls for a meeting immediately after issuance of the preliminary notification to communicate its contents. Section 41(3) requires prior consent before the notification. A separate earlier consent process can meet section 41. The section 11 meeting alone occurs too late to supply prior consent. [Andhra G.O. 562, rule 19](https://revenueacademy.in/api/uploads/1750351680_787.pdf#page=4) · [Central section 11(2)](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=18) · [Central section 41(3)](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=31)

**Lean.** `the_section11_information_meeting_cannot_itself_supply_prior_scheduled_area_consent` models notification on day 0 and an informing meeting on day 1. The witness assumes the meeting is the only consent event relied on.

### 6. The Andhra negotiated award safeguard cites the agreement rule

Rule 9 records the result of negotiations in agreement forms. Rule 10 directs the Collector to make an award under that agreement. Its proviso sets a higher compensation requirement for an award described as passed under rule 9. The mistaken address makes the safeguard depend on reading the proviso with the actual award power. [Andhra G.O. 562, rules 9–10](https://revenueacademy.in/api/uploads/1750351680_787.pdf#page=2)

**Lean.** `andhra_higher_award_proviso_cites_the_agreement_rule` identifies the cited provision as the one that records the agreement and checks that it differs from the rule that makes the award.

### 7. Record changes at payment can precede vesting on publication

Andhra section 30A vests voluntary purchase interests in the State on Gazette publication of the substance of the acquisition order. Rule 15 provides for that publication. Rule 20 instructs that revenue, registration and survey records be changed while making payment to owners. A voluntary payment before Gazette publication can therefore trigger the record direction before the statutory vesting event. The texts can be administered together by coordinating the events. [Andhra section 30A](https://prsindia.org/files/bills_acts/acts_states/andhra-pradesh/2018/2018AP22.pdf#page=4) · [Andhra G.O. 562, rule 15](https://revenueacademy.in/api/uploads/1750351680_787.pdf#page=3) · [Rule 20](https://revenueacademy.in/api/uploads/1750351680_787.pdf#page=4)

**Lean.** `record_change_at_payment_can_precede_statutory_vesting_on_publication` checks payment on day 2 and Gazette publication on day 4. A real entry made on a different date needs its own evidence.

### 8. The Andhra rules separate the landowner-consent exception from the chapter waiver

The added proviso in Andhra section 2(2) exempts projects listed in section 10A from the ordinary landowner-consent proviso. Rule 19 says a specific notification is unnecessary for that section 2(2) exception. Section 10A and the companion Andhra exemption procedure separately require a project notification in the Gazette to waive Chapters II and III, which contain assessment and food-security safeguards. A listed-category project can therefore satisfy the wording of one exception before receiving the separate chapter exemption. [Andhra amendment, sections 2–3](https://prsindia.org/files/bills_acts/acts_states/andhra-pradesh/2018/2018AP22.pdf#page=3) · [Chapter waiver procedure](https://revenueacademy.in/api/uploads/1750351680_787.pdf#page=3) · [Rule 19](https://revenueacademy.in/api/uploads/1750351680_787.pdf#page=4)

**Lean.** `an_andhra_project_can_meet_the_category_test_alone_but_lack_a_chapter_exemption_notice` assumes a project within a listed category and no Gazette chapter-waiver notice. It checks that the two conditions can diverge.

## Telangana and Gujarat

### 9. Telangana makes the industrial-corridor distance project-specific

The Telangana amendment lets the Government specify and notify the distance on either side of the designated railway lines or roads for a specific industrial corridor. Andhra Pradesh and Gujarat write a one-kilometre limit on each side into the corresponding corridor category. All three instruments require attention to the minimum land needed. Telangana's wording leaves a numerical ceiling to the project notification, giving the executive a choice the enacted Andhra and Gujarat categories constrain. [Telangana Gazette, section 10A(d)](https://prsindia.org/files/bills_acts/acts_states/telangana/2017/2017Telangana21.pdf#page=4) · [Andhra Gazette, section 10A(d)](https://prsindia.org/files/bills_acts/acts_states/andhra-pradesh/2018/2018AP22.pdf#page=3) · [Gujarat amendment, section 10A(d)](https://faolex.fao.org/docs/pdf/ind202041.pdf#page=1)

**Lean.** `an_example_telangana_notified_strip_can_exceed_the_other_statutory_corridor_limit` assumes a valid 1,500-metre Telangana notification and a parcel at that distance. It checks the parcel against that hypothetical strip and the two fixed limits. It supplies no evidence that an actual corridor uses that width.

### 10. The Telangana exemption changed survey numbers through a later Gazette publication

For the Arepally overbridge project, Telangana G.O.Rt.No. 358 substitutes survey numbers 278 and 279 for 238 and 239. The order is dated 29 June 2026 and was published on 30 July. Section 10A uses Gazette notification to grant the chapter exemption. A project file using only the earlier survey numbers or only the replacement order's signature date can therefore give a different view of the covered plots and the operative publication event. This comparison concerns the scope shown in the published amendment. [Telangana section 10A](https://prsindia.org/files/bills_acts/acts_states/telangana/2017/2017Telangana21.pdf#page=3) · [Arepally Gazette amendment](https://egazette.servantsofknowledge.in/details/in.gazette.telangana.2026-07-30.1787051227578/pdf/#page=1)

**Lean.** `telangana_replacement_names_new_plots_and_later_publication` checks that one substituted plot was absent from the two former numbers and that the order predates Gazette publication. Any acquisition action between the two dates requires its own record.

### 11. Gujarat adds compliance with Central Government directions as an urgency ground

The central version of section 40(2) restricts the urgency power to its listed purposes, including defence, national security, natural emergencies and other emergencies with parliamentary approval. Gujarat Act 12 of 2016 adds compliance with directions given by the Central Government to the State Government. This enlarges the express list beyond the types of emergency. The wording still limits the acquisition to the minimum area required. [Central section 40(2)](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=30) · [Gujarat amending section 7](https://faolex.fao.org/docs/pdf/ind202041.pdf#page=2)

**Lean.** `gujarat_explicitly_adds_a_central_direction_to_the_urgency_grounds` compares express ground membership. It assumes a Central Government direction for the example and leaves the valid use of urgency in a particular acquisition to the facts and applicable notification.

## Tamil Nadu

Act 38 of 2019 retrospectively revived the three state acquisition laws from 26 September 2013, while applying the central compensation, rehabilitation and infrastructure schedules. The Supreme Court upheld the revival in *G. Mohan Rao*. In *C.S. Gopalakrishnan* it upheld the materially different Highways procedure and left challenges to actual delay to the facts of individual acquisitions. The findings below distinguish surviving procedure, replaced compensation provisions, judicial correction and statutory drafting. [Tamil Nadu Act 38 of 2019](https://www.stationeryprinting.tn.gov.in/extraordinary/2019/451_Ex_IV_2.pdf) · [*G. Mohan Rao*](https://api.sci.gov.in/supremecourt/2020/26088/26088_2020_34_1501_28103_Judgement_29-Jun-2021.pdf#page=60) · [*C.S. Gopalakrishnan*](https://api.sci.gov.in/supremecourt/2019/42522/42522_2019_6_1501_44349_Judgement_09-May-2023.pdf#page=24)

### 12. The welfare-scheme appeal cites the solatium subsection

Section 9 of the 1978 welfare acquisition Act describes an appeal against an amount determined under section 7(2). The printed subsection (2) sets the solatium percentage. Subsection (3) directs the authority to determine an amount by order after inquiry and communicate the order to interested persons. The older text therefore supplies the wrong subsection as the appeal address. The 2019 revival imports the central compensation schedules, making the distinction between the appeal procedure and the calculation provision particularly important. [Welfare Act, sections 7–9](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1978/1978TN31.pdf#page=5) · [2019 revival, sections 2–3](https://www.stationeryprinting.tn.gov.in/extraordinary/2019/451_Ex_IV_2.pdf#page=2)

**Lean.** `welfare_appeal_points_to_the_solatium_subsection` checks that section 9's cited subsection is the solatium provision and that the inquiry order has a different subsection number.

### 13. The published welfare text retains the excised instalment clause

The published section 11(1) text prints a special lump-sum threshold of ₹2,000 and an instalment route for other amounts. The Supreme Court in *Ananthi Ammal* excised the restrictive words and held the instalment provision unconstitutional. Its surviving text requires payment in a lump sum. The statutory reproduction still prints the earlier route. The later revival judgment addressed repugnancy and the validity of the 2019 legislation. The instalment finding follows the separate judgment on payment. [Printed welfare section 11](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1978/1978TN31.pdf#page=6) · [*Ananthi Ammal*, operative order](https://indian-supreme-court-judgments.s3.ap-south-1.amazonaws.com/data/pdf/year%3D1994/english/S_1994_5_666_681_EN.pdf#page=13)

**Lean.** `printed_welfare_instalment_case_is_within_the_judicial_excision` checks a printed-threshold example of ₹6,000 and takes the Court's excision of the instalment clause as a premise.

### 14. The industrial and highway reference clauses retain the old procedural statute

Section 8 of the industrial acquisition Act and section 20 of the Highways Act name the Court as defined in the Land Acquisition Act, 1894 and send further proceedings to Part III of that Act. The 2019 revival separately imports the compensation and rehabilitation schedules of the 2013 Act. The old address remains printed in the reference procedure. Its application can depend on statutory incorporation and the repeal savings. [Industrial Act, section 8](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1999/1999TN10.pdf#page=5) · [Highways Act, section 20](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/2002/2002TN34.pdf#page=12) · [Revival provisions](https://www.stationeryprinting.tn.gov.in/extraordinary/2019/451_Ex_IV_2.pdf#page=2)

**Lean.** `industrial_and_highway_appeal_references_retain_the_older_code_year` compares the two reference clauses and the year of the imported compensation statute. The relevant forum in a real case depends on the applicable procedural provisions.

### 15. The separate highway notice lacks the central declaration deadline

The central 2013 Act ordinarily requires a declaration within 12 months of the preliminary notification, with a recorded extension process. The revived highway procedure lacks the equivalent outer period between the opportunity to show cause and the final acquisition notice. The Highways Act separately prescribes timing for some later steps. In *C.S. Gopalakrishnan*, the Supreme Court held that absence of a matching timetable did not by itself invalidate the state law and reserved challenges to particular delays. [Central section 19(7)](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=22) · [Highways section 15](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/2002/2002TN34.pdf#page=10) · [*C.S. Gopalakrishnan*, paragraphs 41–43](https://webapi.sci.gov.in/supremecourt/2019/42522/42522_2019_6_1501_44349_Judgement_09-May-2023.pdf#page=25)

**Lean.** `revived_highways_notice_has_no_matching_central_declaration_clock` compares the stated ordinary central period with the absence of that particular clock in the highway procedure. Timeliness relief and extension orders are separate inputs.

### 16. The 2021 industrial amendment removed the final notice from the reserved powers

The 2005 version of industrial acquisition section 23-A excluded final acquisition notices under section 3(1), withdrawal, and rulemaking from the powers that could be delegated to the Collector by notification. The 2021 amendment removes the first exclusion. The final notice can thus be included in a delegation notification alongside other powers. The other reservations remain in the listed text. The amended Act alone supplies delegation authority; an actual Collector's decision also requires an applicable notification. [Industrial amendments of 2005 and 2021](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1999/1999TN10.pdf#page=10)

**Lean.** `industrial_final_notice_was_removed_from_the_express_non_delegation_list` checks the before-and-after treatment of final notice and the continued reservation for withdrawal.

### 17. Welfare-scheme land can vest before the amount has been determined

Welfare Act section 5 vests the land on publication of the district Gazette acquisition notice. Section 11 directs tender after determination of the amount. The 2019 revival imports the central compensation schedules and preserves a separate acquisition procedure. It gives neither the publication event nor the determination event a common timing rule. The State can accordingly hold title during the interval while the amount is still being determined. Title vesting and physical possession remain separate questions. [Welfare sections 4–5](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1978/1978TN31.pdf#page=4) · [Welfare section 11](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1978/1978TN31.pdf#page=6) · [2019 revival, sections 2–3](https://www.stationeryprinting.tn.gov.in/extraordinary/2019/451_Ex_IV_2.pdf#page=2)

**Lean.** `welfare_vesting_event_can_precede_the_amount_determination` checks the chronology of a publication at day 0 and a determination on day 30. It assumes a valid published acquisition notice.

### 18. The printed Highways interest clause stays at 9% after the first year

Highways Act section 24 gives 9% interest on unpaid or undeposited amounts from taking possession. Central section 80 also starts at 9% and gives 15% after the first year on the remaining amount. The revival imports the central compensation schedules. The printed late-payment clauses therefore give different incentives for a balance left unpaid beyond a year. The governing rate in a particular case depends on the applicable route and legal interpretation. [Highways Act, section 24](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/2002/2002TN34.pdf#page=13) · [Central section 80](https://indiacode.gov.in/server/api/core/bitstreams/ae735011-ee30-4e36-bc1c-aef0da4b23a1/content#page=40) · [Revival section 10](https://www.stationeryprinting.tn.gov.in/extraordinary/2019/451_Ex_IV_2.pdf#page=3)

**Lean.** `two_year_simple_interest_can_differ_between_highways_and_central_payment_rules` computes ₹18,000 and ₹24,000 on a ₹1 lakh balance left unpaid for two years under the two printed rate models.

### 19. The enacted highway update supplies replacement offence addresses the industrial text still lacks

Tamil Nadu Act 48 of 2025 provides for replacing the Highway Act's references to IPC sections 175 and 176 with BNS sections 210 and 211. Its commencement clause calls for a separate appointment. The parallel industrial acquisition provision in section 7(8) still prints the old IPC addresses. The BNS had repealed the IPC in July 2024. The highway substitution helps identify the different textual version in the industrial provision. Savings and construction of references to re-enacted provisions affect how it applies. [Industrial section 7(8)](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/1999/1999TN10.pdf#page=5) · [Highway Act 48 of 2025](https://prsindia.org/files/bills_acts/acts_states/tamil-nadu/2002/2002TN34.pdf#page=26) · [BNS replacement provisions](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=60) · [Commencement](https://egazette.gov.in/WriteReadData/2024/252353.pdf#page=2)

**Lean.** `enacted_highways_reference_update_differs_from_industrial_printed_addresses` checks the two pairs of references. It tests the enacted substitution itself, without selecting the highway amendment's appointed date.

## Coverage and replay

The [manifest](data/state-land-acquisition-variants/sources.csv) pins 17 sources and 73 selected PDF pages. The [source checklist](data/state-land-acquisition-variants/source-checklist.csv) records 45 searchable-text checks. The [indexed inventory](data/state-land-acquisition-variants/numbered-units.csv) records 27 sections, rules and passages. The [visual observations](data/state-land-acquisition-variants/manual-evidence.csv) record 16 observations, including operative wording in scanned Andhra and Telangana Gazettes and a control on a misleading OCR result.

The targeted corpus screen reviewed 96,813 pinned records and retained 480 term-and-check matches across 196 documents. These are leads, distinct from the confirmed source findings. The comparison uses the cited instruments and the known jurisdiction-specific judicial readings. [Corpus coverage](data/state-land-acquisition-variants/corpus-coverage.csv) · [Corpus mentions](data/state-land-acquisition-variants/corpus-mentions.csv) · [Nationwide audit coverage](EXPANDED-AUDIT.md)

Use the raw source files and selected pages in the manifest. Save extracted PDF text next to each PDF using the [paginated extractor](tools/extract_paginated_pdf_text.swift). The [audit index](README.md) records the pinned corpus revisions.

```sh
# From India Law
python3 vulnerabilities/tools/scan_state_land_acquisition_variants.py \
  /path/to/pinned-india-law /path/to/state-land-audit-sources \
  vulnerabilities/data/state-land-acquisition-variants /tmp/state-land-audit-replay

# From global-law/lean-proofs, with Lean 4.35.0
lake env lean -DwarningAsError=true \
  /path/to/india-law/vulnerabilities/lean/IndiaStateLandAcquisitionVariants.lean
```
