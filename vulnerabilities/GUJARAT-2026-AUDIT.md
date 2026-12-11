# Gujarat's 2026 Acts and implementing rules

This pass adds thirteen source-checked findings with [Lean proofs](lean/IndiaGujarat2026Audit.lean). It covers Gujarat's enacted Uniform Civil Code, Ease of Doing Business Act and selected education, fire-safety, public-services, shops and development instruments. The supporting text is the English Gazette version. Sources were checked through 9 December 2026.

## Uniform Civil Code

Gujarat Act 15 of 2026 received Presidential assent on 17 September and was published on 1 October. Section 1(2) requires a separate Gazette appointment. No commencement notice was located through the review date. These findings concern the enacted text and the operation it prescribes upon commencement. [Enacted Code](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=2)

### Section 3 gives two definition blocks the same number

The general definitions and the definitions for Part 1 are both numbered (1). The following blocks, for Parts 2 and 3, are numbered (2) and (3). Section 386(1) and Schedule 1 refer to section 3(1)(d) for prohibited degrees. That letter occurs in the general block, so the address can be resolved by reading the clause as well as the subsection number. A reference to section 3(1) alone has two printed targets. [General definitions](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=3) · [Part 1 definitions](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=4) · [Section 386](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=89) · [Schedule 1](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=92)

`gujarat_civil_code_repeats_subsection_one_in_section_three` takes the four Gazette labels and their subjects. It finds two entries with label (1) and identifies the two groups.

### Divorce registration switches from the court's location to the marriage's location

For a decree that becomes final after commencement, section 8 names section 11(1)(a) or (b) according to the issuing court's location. An outside-Gujarat decree falls within section 8(2) if at least one party is a Gujarat resident. The clauses in section 11(1) apply according to where the marriage took place. An in-state marriage dissolved by an out-of-state court can therefore be sent to clause (b) by section 8(2) while fitting clause (a) as written. Sections 9 and 11(2), which cover decrees already final at commencement, use the issuing court in both places. [Sections 8–9](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=7) · [Section 11](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=8)

`gujarat_decree_registration_uses_two_different_location_tests` assumes a decree within section 8 and takes the two locations as inputs. It proves that opposite locations select different clause letters. A choice between registrars requires a reading of the operative text.

### The live-in filing provisions use different terms for residents living outside Gujarat

Section 1(3) extends the Code to Gujarat residents outside the state. Section 384(2) expressly gives those residents the option of submitting a live-in statement, while section 384(1) makes statements obligatory within Gujarat. Section 387(1) uses a general duty to submit and section 393(1) states the consequence of non-submission without repeating the geographic distinction. Reading the general language through the specific rule in section 384(2) preserves the express option. [Section 1](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=2) · [Sections 384 and 387](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=89) · [Section 393](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=90)

`gujarat_live_in_scope_differs_for_residents_outside_the_state` assumes covered residents in a live-in relationship outside Gujarat. It compares the express option with the unqualified wording of section 387(1). Reading the two provisions together and determining the reach of section 393 remain questions of statutory interpretation.

### The entry-date clock may already have elapsed at commencement

Section 393(1) measures more than one month from the start of the relationship. Part 3 gives no express initial grace period for relationships already in existence. Section 10(2) elsewhere in the Code expressly gives covered existing marriages one year from commencement. Article 20(1) of the Constitution governs conviction for past conduct. Section 392 also supplies a separate notice procedure with thirty days from receipt, and section 393(3) deals separately with that notice. [Marriage grace period](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=7) · [Part 3 duty](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=89) · [Notice and penalties](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=90) · [Constitution, article 20](https://www.legislative.gov.in/static/uploads/2025/08/b9a933fb88c0a5afba254256bc55a3f0.pdf#page=42)

`gujarat_live_in_entry_clock_can_elapse_before_commencement` assumes a relationship began at least two full months before the Code commenced and measures both dates in whole months. For a covered relationship still existing at commencement with no statement, the elapsed-time condition would already hold if measured from entry. The same condition fails on the first day if measured from commencement. The theorem proves the difference between the clocks.

### The succession deposit names a superseded fee Act

Section 373(1) uses the Court-Fees Act, 1870 to determine the deposit on a succession certificate or extension, retaining the old reference also found in section 379 of the Indian Succession Act, 1925. The Bombay Court-fees Act, 1959 displaced the 1870 Act for the relevant state fees in Gujarat. The Gujarat Court-fees Act, 2004 replaced the Bombay Act from 1 May 2004. Article 11 of the current fee statute's Schedule I still expressly describes certificates under Part X of the 1925 Act. A court would have to construe the new Code's reference and the reach of the current schedule when assessing a certificate under the Code. [Code, section 373](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act15of2026GJ.pdf#page=86) · [Law Commission report, repeal history](https://delhihighcourt.nic.in/files/reports/189.pdf#page=55) · [Gujarat repeal and savings](https://www.indiacode.nic.in/bitstream/123456789/4551/1/h-153_the_gujarat_court_fees_act_2004_dt21-02-2024.pdf#page=25) · [Commencement notice](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2004.202111172024541583/pdf/#page=61) · [Current fee schedule](https://www.indiacode.nic.in/bitstream/123456789/4551/1/h-153_the_gujarat_court_fees_act_2004_dt21-02-2024.pdf#page=29)

`gujarat_succession_deposit_names_a_predecessor_fee_act` takes the printed title and the two changes to the ordinary state fee law. It checks that following the replacement history leads to the 2004 Act and differs from the Code's specified Act. The amount and applicability of a fee under an interpretation of the new reference are outside the calculation.

## Business and public services

### The commencement notice consumes thirty days of a sixty-day shops clock

Gujarat Act 13 of 2026 was published on 23 September and requires a Gazette appointment. The commencement notification signed on 3 November and published on 1 December appoints 1 November. No earlier appointment publication or correction was located. The new section 6(1) of the Shops Act gives sixty days from the later of Act 13 commencement or starting business. For an establishment already operating on 1 November and required to apply under that section, thirty days of the printed period had elapsed by publication of the appointed date. Apply the statutory certificate exemptions and savings when deciding whether an existing establishment must file. [Act, section 1](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act13of2026GJ.pdf#page=2) · [Savings](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act13of2026GJ.pdf#page=3) · [Sixty-day period](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act13of2026GJ.pdf#page=4) · [Commencement Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2026-12-01.20261202161307959/pdf/)

`gujarat_shop_clock_has_elapsed_thirty_days_at_the_commencement_gazette` takes the stated commencement as the start for a covered, already operating applicant and counts elapsed calendar days. It checks the order of the appointment, signature and publication dates and that thirty of the sixty days remained upon publication. The effect of the earlier appointed date is a separate legal question.

### Automatic appeals still encounter applicant-filing language

The amended Public Services Act sections 10(2)(a) and 11(1)(a) make appeals escalate automatically on a failure to decide within the prescribed time. The November rules amend first-appeal rule 13(4) by inserting auto-escalated appeal into the applicant-filing limb of its 45-day clock. That limb supplies no date when the applicant made no separate appeal filing. The earlier deemed-appeal limb may supply a date if read to cover the new automatic route. The 2026 notification leaves second-appeal rule 15(1) describing an applicant filing within thirty days after non-decision or receipt of the order, without describing the new automatic route. The rule amendment specifies operation from its Gazette publication, 28 November, before publication of the 1 December Act 13 commencement notice. The 2013 Act's section 29 supplies a separate rulemaking power, and Gujarat General Clauses Act section 22 addresses anticipatory rules and their effect. [Act 13, first and second appeals](https://prsindia.org/files/bills_acts/acts_states/gujarat/2026/Act13of2026GJ.pdf#page=4) · [Earlier rules, rules 13 and 15](https://upload.indiacode.nic.in/showfile?actid=AC_GJ_66_141_00001_00001_1532341248996&filename=the_gujarat%28right_of_citizens_to_public_services%29_rules%2C2014.pdf&type=rule#page=4) · [Rule amendments](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2026-11-28.20261201130140602/pdf/#page=2) · [General Clauses Act, section 22](https://www.indiacode.nic.in/bitstream/123456789/8793/1/general_clauses_act.pdf#page=11)

`gujarat_auto_escalation_has_no_applicant_filing_date` assumes a missed decision deadline and an automatic appeal without a separate filing. It checks first-stage results with and without treating escalation as a deemed date, and that a second appeal can arise under the automatic route without the filing event described in rule 15. It also checks publication order. It supplies no conclusion about portal operation or validity of the rulemaking power.

### Shops rules retain ten as the threshold after the Act moves it to twenty

Gujarat Act 1 of 2026 substituted twenty for ten in sections 1(3) and 7 of the Shops Act, with effect from 16 December 2025 and savings for the ordinance it replaced. The registration threshold follows section 1(3). The published 2020 rules still direct establishments with ten or more workers to registration in Form A and those below ten to intimation in Form D. Rule 4 also sets fees for the registration class as printed. The October 2026 draft expressly proposes harmonizing the thresholds. A final replacement of these thresholds was not located in the sources checked through the review date. The Act supplies the governing classification when the rule text conflicts with it. [Act 1 of 2026](https://prsindia.org/files/bills_acts/acts_states/gujarat/2019/2019Gujarat4.pdf#page=27) · [Registration and fees](https://www.datocms-assets.com/40521/1669014702-gujarat-shops-and-establishments-rules-2020.pdf#page=2) · [Intimation](https://www.datocms-assets.com/40521/1669014702-gujarat-shops-and-establishments-rules-2020.pdf#page=3) · [October draft](https://knowledge.legalitysimplified.com/kapi/attachment/circularamendment/Gujarat%20Shops%20and%20Establishments.pdf#page=2)

`gujarat_shop_rules_and_act_route_ten_to_nineteen_workers_differently` assumes the same worker count under both texts. It proves that every count in that band selects different procedures in the amended Act and the printed rules.

## Education and fire safety

### The selection committee definition points to vacancy reporting

Gujarat Act 12 of 2026 substituted section 35 of the Secondary and Higher Secondary Education Act. The amendment commenced on 1 October. The minority-school teacher selection rules published on 26 November invoke section 35. Their rule 2(b) defines the Selection Committee by reference to rule 8, which deals with vacancy requisitions. Rule 7 is the provision constituting the committee and setting out its membership and quorum. [Amended section 35](https://prsindia.org/files/bills_acts/acts_states/gujarat/1973/1973Guj18.pdf#page=64) · [Gazette Extra 277 commencement](https://www.policyindex.ai/in/gazette/part-iv-b-extra-education-department-9c17qd) · [Definition](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2026-11-26.20261127031659802/pdf/#page=2) · [Committee](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2026-11-26.20261127031659802/pdf/#page=3) · [Requisitions](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2026-11-26.20261127031659802/pdf/#page=4)

`gujarat_teacher_committee_definition_points_to_vacancy_requisitions` assumes the Gazette's rule numbers and subjects. It resolves the cited rule to requisitions and the actual committee constitution to rule 7.

### The unqualified-candidate list points to a ranking rule

Rule 12(4) requires a list of candidates who miss the qualification criteria of rule 12(1). The cited paragraph orders ranking by marks in the Teachers Aptitude Test. Rule 6 specifies appointment eligibility and rule 10(1) separately requires minimum qualifying test marks to apply. The Scrutiny Committee can find those thresholds elsewhere in the instrument. [Rule 6](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2026-11-26.20261127031659802/pdf/#page=3) · [Rules 10 and 12](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2026-11-26.20261127031659802/pdf/#page=4)

`gujarat_unqualified_teacher_list_points_to_ranking` matches the printed reference to its subject and checks the separate addresses for eligibility and minimum test marks. It leaves individual qualifications to the relevant rules and facts.

### School registration asks for a fire document even below the fire-rule thresholds

The November amendment to education regulation 9(13) requires a valid fire-safety NOC and lists it among the documents for a school registration application. Neither clause expresses a threshold or supplies substitute evidence. The October Fire Rules' Third Schedule requires a certificate for ordinary educational buildings at nine metres or more in height or over 500 square metres cumulatively. Other triggers include assembly occupancy and certain basements. The State fire service uses Fire Safety Certificate as the current name for the document earlier called a Fire NOC. The school rule and fire schedule therefore give different document instructions for an ordinary school below both thresholds and outside the other trigger categories. [Education regulation 9(13)(10)](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2026-11-12.20261114081932872/pdf/#page=3) · [Application document list](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2026-11-12.20261114081932872/pdf/#page=4) · [Fire Rules, Third Schedule](https://gujfiresafetycop.in/ViewDocument.ashx?filepath=%2Fb87e8dce46674bfeb82bc30e17770d85%2Fgfplsmamendmentrules2026111192026105846166.pdf#page=3) · [State fire service FAQ](https://fscop.gujfiresafetycop.in/Front/FAQ.aspx)

`gujarat_school_registration_demands_fire_document_below_fire_rule_thresholds` assumes a school registration application and a building below nine metres, at most 500 square metres and outside other fire-certificate triggers. It proves that the registration document demand applies while the two ordinary educational-building triggers fail. The theorem concerns certificate scope. Applicable fire-safety standards and possible ways to substantiate compliance remain relevant.

### Fire rules and the certificate fee table split at exactly nine metres

The Fire Rules' Third Schedule starts the height-based certificate obligation at nine metres. The amended Fire Regulations' Annexure 8 gives class C2ED1 to non-residential schools above nine metres and below fifteen metres, or above 500 square metres. The next row starts at fifteen metres. Thus the rules place an ordinary non-residential school exactly nine metres high and no more than 500 square metres in scope while the specific school rows in the fee and checklist table omit it. The fee label and required checklist are the administrative points affected. [Fire Rules, Third Schedule](https://gujfiresafetycop.in/ViewDocument.ashx?filepath=%2Fb87e8dce46674bfeb82bc30e17770d85%2Fgfplsmamendmentrules2026111192026105846166.pdf#page=3) · [Fire Regulations, Annexure 8](https://gujfiresafetycop.in/uploads/GFPLSM_Amendment_Regulation_2026.pdf#page=25)

`gujarat_fire_rules_and_fee_table_split_at_exactly_nine_metres` assumes the ordinary non-residential school classification and an area no greater than 500 square metres. It compares the inclusive and exclusive height tests at nine metres and checks that the fifteen-metre rows cannot supply the missing table classification.

## Development control

### The same hospital falls under two use codes with different floor-space limits

The 25 November variation places an indoor hospital with up to twenty beds in both Mercantile-2 (M2) and Health-2 (H2) in Table 6.3. In the Ahmedabad Urban Development Authority's Residential Affordable Housing Zone 1, Table 6.2 row 9 limits M2 and three other codes to ten percent of utilised floor space index. The note does not list H2, and H2 is also absent from that row's list of prohibited codes. Which classification controls affects the floor-space calculation. Other site, road and permission requirements still apply. [Table 6.2, row 9](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2026-11-25.20261128111635271/pdf/#page=4) · [M2](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2026-11-25.20261128111635271/pdf/#page=11) · [H2](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2026-11-25.20261128111635271/pdf/#page=13)

`gujarat_rah1_hospital_use_has_two_categories_with_different_caps` assumes an indoor hospital with one to twenty beds in that zone. It proves that both use descriptions match and that an eleven-percent share fails the M2-specific cap while the H2 text supplies no such cap. A planning authority still has to determine the applicable category and conditions.

## Coverage and reproducibility

The [PDF manifest](data/gujarat-2026-review/sources.csv) pins twelve PDFs and their scanned page ranges. The amendment-schedule screen processed 263 pages and returned two disposal periods in the Code. These concern an appeal from denial of registration under section 14(2)(d) and a child custody application under section 41(1). The [section screen](data/gujarat-2026-review/ucc-state-flags.csv) indexed sections 1–398 and returned eight duplicate-label candidates. The double (1) in section 3 was present on the printed page. Six candidates were wrapped references read as fresh labels, and the remaining candidate came from the schedules after section 398. The cross-instrument review compared underlying provisions, printed table rows, commencement, and amendment and saving clauses. It checked the older deemed-appeal procedure, the 1 October commencement of Gujarat Act 12, and the October fire-rule substitutions before evaluating the later changes. [PDF coverage](data/gujarat-2026-review/analysis.csv) · [PDF flags](data/gujarat-2026-review/candidates.csv) · [Code section coverage](data/gujarat-2026-review/ucc-state-analysis.csv)

The checks cover the pinned texts and selected prior or later instruments. They leave other Gujarat Acts, Gujarati-language variants, subsequent corrigenda, and how specific authorities resolve the identified differences for further review. The PDF screen looks for explicit written patterns. It does not compare numeric table boundaries or determine the controlling version of an instrument.

For the PDF replay, save the files using the `document` values plus `.pdf` in `gujarat-pdfs`. The scanner verifies the source hashes. Use the Global Law revision pinned in the [main audit](README.md#reproduce-the-flags) for the section detector. The Code's text companion is the output of [the PDFKit extractor](tools/extract_paginated_pdf_text.swift) on the Code PDF, including page headings. Copy that text to `gujarat-state-text/a7152026e7152026.txt`.

```sh
audit_data=vulnerabilities/data/gujarat-2026-review
audit_tools=vulnerabilities/tools
python3 "$audit_tools/scan_state_amendment_schedules.py" "$audit_data/sources.csv" \
  gujarat-pdfs gujarat-pdf-replay --ocr-tool ./ocr-pages --ocr-cache gujarat-ocr-cache
cmp gujarat-pdf-replay/analysis.csv "$audit_data/analysis.csv"
cmp gujarat-pdf-replay/candidates.csv "$audit_data/candidates.csv"

python3 "$audit_tools/scan_state_act_text.py" "$audit_data/ucc-state-sources.csv" \
  gujarat-state-text "$audit_tools" global-law/vulnerabilities/scripts gujarat-text-replay \
  --as-of 2026-12-09
cmp gujarat-text-replay/analysis.csv "$audit_data/ucc-state-analysis.csv"
cmp gujarat-text-replay/flags.csv "$audit_data/ucc-state-flags.csv"
```

Use Lean 4.35.0 and Global Law's `LegalProofs.History`, as in the main audit. The models use the manually verified provision numbers, dates, classes and thresholds specified above. Calendar counts and counterexamples check those inputs independently of a court's interpretation.
