# Insurance law amendments and rollout

This audit records nineteen findings as of 9 December 2026. It follows the enacted 2025 amendments into the foreign investment, reinsurance, registration, investment reporting, sanctions and policyholder procedures. When a later instrument corrected a discrepancy, the finding gives the period or edition affected. [Enacted amendment](https://egazette.gov.in/WriteReadData/2025/268698.pdf) · [Commencement notice](https://egazette.gov.in/WriteReadData/2026/269804.pdf#page=2) · [Lean proofs](lean/IndiaInsuranceLawTransition.lean)

## Foreign ownership and reinsurance

### 1. The Insurance Act and the FEMA schedule raised the ownership ceiling on different dates

Insurance Act section 3AA took effect on 5 February 2026 and set a 100% ceiling on aggregate foreign holdings in Indian insurance companies, including portfolio holdings. The FEMA sectoral schedule still supplied a 74% ceiling. DPIIT's February press note expressly tied its policy revision to the FEMA notification. S.O. 2186(E) replaced the sectoral schedule on publication on 2 May, including the 100% insurance-company entry and the separate 20% LIC entry. The discrepancy concerns the intervening period. [Section 3AA](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=6) · [February commencement](https://egazette.gov.in/WriteReadData/2026/269804.pdf#page=2) · [Former FEMA schedule](https://egazette.gov.in/WriteReadData/2021/229165.pdf#page=3) · [DPIIT press note](https://www.dpiit.gov.in/static/uploads/2026/02/4eddf849f19d658e3a74dc32d344b5f9.pdf#page=4) · [May FEMA amendment](https://egazette.gov.in/WriteReadData/2026/272206.pdf#page=5)

**Lean.** `the_insurance_ceiling_changed_before_the_fema_ceiling` puts a 90% holding on 1 March between the two commencement dates and the two numerical ceilings. It assumes the ordinary insurance-company entry and leaves transaction-specific approvals open.

### 2. The former FEMA board and management residency conditions survived the December rules change

The December 2025 foreign-investment rules reduced the insurance-specific appointment condition to one resident Indian citizen among the chairperson, managing director and chief executive. The then-current FEMA schedule also required resident majorities among directors and key management persons. The May 2026 replacement FEMA schedule dropped the two majority tests and retained the senior-officer condition. [December rule 4](https://egazette.gov.in/WriteReadData/2025/268929.pdf#page=3) · [Former FEMA clause (d)](https://egazette.gov.in/WriteReadData/2021/229165.pdf#page=3) · [Replacement clause (d)](https://egazette.gov.in/WriteReadData/2026/272206.pdf#page=5)

**Lean.** `the_earlier_fema_residency_conditions_outlasted_the_insurance_rule` checks a January example with one resident top officer and two residents in each five-person group. It compares the printed conditions and holds any independent governance requirements fixed.

### 3. The foreign reinsurer branch eligibility rule still prints a higher funds floor

Insurance Act section 6(2), as substituted, sets a minimum net owned fund of ₹1,000 crore for the branch class in section 2C(1)(c). Regulation 4(1)(c) of the 2024 foreign reinsurer branch regulations requires ₹5,000 crore at application. The November 2026 domestic registration circular expressly excludes foreign reinsurer branches. The statutory minimum and the printed branch eligibility condition differ. [Branch class and amended section 6](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=5) · [Statutory minimum](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=6) · [Branch regulation 4](https://financialservices.gov.in/sites/default/files/Act-Policies/2026-01/IRDAI--Registration-and-operations-of-Foreign-Reinsurers-Branches-and-Lloyd-s-India--Regulations--2024.pdf#page=20) · [November circular scope](https://www.ricago.com/assets/front/base/file/file_management/8250.pdf#page=1)

**Lean.** `the_reinsurer_branch_eligibility_floor_remains_above_the_statutory_floor` checks a ₹2,000-crore applicant against both printed minima. It holds all other eligibility requirements fixed. Whether IRDAI can independently maintain the higher requirement remains a legal question.

### 4. The R2 affidavit excludes an applicant at exactly ₹5,000 crore

The branch eligibility clause accepts a fund of at least ₹5,000 crore. Regulation 5(4)(b)(iii) requires the R2 applicant to attest that section 6(2) requires a fund above ₹5,000 crore. An applicant at exactly that amount meets the branch regulation's eligibility threshold and cannot make the affidavit as worded. The amended section 6(2) now gives the different statutory minimum described above. [Branch eligibility](https://financialservices.gov.in/sites/default/files/Act-Policies/2026-01/IRDAI--Registration-and-operations-of-Foreign-Reinsurers-Branches-and-Lloyd-s-India--Regulations--2024.pdf#page=20) · [R2 affidavit](https://financialservices.gov.in/sites/default/files/Act-Policies/2026-01/IRDAI--Registration-and-operations-of-Foreign-Reinsurers-Branches-and-Lloyd-s-India--Regulations--2024.pdf#page=22) · [Amended section 6(2)](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=6)

**Lean.** `the_reinsurer_affidavit_excludes_the_exact_eligibility_floor` checks one applicant at ₹5,000 crore against the two minimums and the strict affidavit inequality. It assumes the measured fund stays at that amount between the eligibility review and R2 filing.

## Share transfers, management and investment returns

### 5. The former transferor approval threshold survived in the regulations until July

From 5 February, Insurance Act section 6A(4)(b)(iii) used a threshold above 5% of paid-up equity for transfers by the specified transferor or group. The published registration regulation 21(2) still used a threshold above 1% until it was replaced and the separate listed-insurer provision was omitted in the July Gazette. The July replacement uses 5% on the transferor side and retains distinct tests for transferees. [Former regulation 21](https://financialservices.gov.in/sites/default/files/Act-Policies/2026-01/IRDAI--Registration--capital-structure--transfer-of-shares-and-amalgamation-of-insurers--Regulations--2024.pdf#page=41) · [Amending Act section 9](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=6) · [Commencement](https://egazette.gov.in/WriteReadData/2026/269804.pdf#page=2) · [July replacement](https://egazette.gov.in/WriteReadData/2026/275002.pdf#page=23)

**Lean.** `the_act_raised_the_transferor_threshold_before_the_regulation` tests a 3% transfer on 1 April 2026 against both thresholds. It assumes a transfer for which the listed-insurer route, the transferee-side triggers and other approval requirements are irrelevant to the comparison.

### 6. The former subsequent-transfer condition compared the insurer's capital with itself

Former regulation 21(2) first tested the nominal value transferred. Its subsequent-transfer limb instead used the insurer's paid-up equity capital as the quantity that exceeds 1% of paid-up equity capital. That comparison is always satisfied for an insurer with positive paid-up capital on a literal reading. The July 2026 replacement tests the nominal value of shares intended to be transferred and omits the former sentence. [2024 regulation 21(2)](https://financialservices.gov.in/sites/default/files/Act-Policies/2026-01/IRDAI--Registration--capital-structure--transfer-of-shares-and-amalgamation-of-insurers--Regulations--2024.pdf#page=41) · [July replacement](https://egazette.gov.in/WriteReadData/2026/275002.pdf#page=23)

**Lean.** `the_earlier_subsequent_transfer_clause_compares_the_capital_with_itself` proves that every positive capital amount exceeds 1% of itself after clearing the denominator. It checks the printed quantities. It leaves the interpretation of a past transaction open.

### 7. The replacement management restriction starts a fresh one-year period

Former Insurance Act section 31A(1) barred specified arrangements for management remuneration once a year had passed from the 1950 amendment. Section 24 of the 2025 amending Act substitutes that sentence and measures a fresh year from the new commencement. The replacement changes both the covered class of arrangements and their start date. The retained provisos and separate remuneration and governance rules still need to be read for a particular appointment. [Former section 31A](https://thc.nic.in/Central%20Governmental%20Acts/Insurance%20Act%2C1938.pdf#page=38) · [Renewed one-year period](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=12) · [February commencement](https://egazette.gov.in/WriteReadData/2026/269804.pdf#page=2)

**Lean.** `the_replaced_management_restriction_starts_a_new_one_year_period` compares the old and new anniversaries at the audit date. It assumes the February 2026 commencement of section 24 and considers an arrangement falling within both printed descriptions. It leaves separate restrictions and liability for past conduct open.

### 8. The returns inventory retains the statutory reference updated in Form 6

The Act omitted section 27A. The July investment amendments specify that Form 6 in Annexure INV-III should refer to the proviso to section 27(2) in place of the earlier section 27A(5). The 2024 schedule's separate inventory of quarterly returns names Form 6 as a certificate under section 27A(5). The July amendment directs that particular substitution to the form itself. The inventory row separately continues to identify the return by the former reference. [Omission](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=12) · [Original returns inventory](https://egazette.gov.in/WriteReadData/2024/253449.pdf#page=310) · [July amendment clause 21](https://egazette.gov.in/WriteReadData/2026/275004.pdf#page=96)

**Lean.** `the_return_inventory_retains_the_form_six_reference_amended_in_july` compares the locator in the inventory with the locator the later amendment supplies for the form. It leaves the effect of using a consolidated form or a corrected filing portal open.

## Adjudication and intermediary registration

### 9. The adjudication rule listed superseded intermediary penalty addresses until November

From 5 February, Insurance Act section 105C(1) named the new section 105BA for unregistered intermediary activity in place of the references to sections 42D(8) and (9). New section 42D(8) concerns duplicate certificates and subsection (9) was omitted. The 2016 procedural rule 4(1) retained the previous penalty addresses until the final 30 November notification removed them and added section 105BA. The principal Act supplied the new authority during the interval. [Section 42D replacement](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=16) · [Sections 105BA and 105C](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=19) · [2016 procedural rule](https://financialservices.gov.in/sites/default/files/Act-Policies/2026-01/Insurance-Procedure-for-Holding-Inquiry-by-Adjudicating-Officer-Rules-2016_0.pdf#page=3) · [November correction](https://egazette.gov.in/WriteReadData/2026/278306.pdf#page=3)

**Lean.** `the_adjudication_rules_retained_the_former_penalty_addresses_until_november` checks the replacement address against the printed rule before and after the correction, with an October date as a witness. It leaves the legal treatment of particular proceedings open.

### 10. The adjudication rule cited the former Evidence Act for more than two years after its repeal

Rule 4(5) of the 2016 procedure cited the Indian Evidence Act, 1872. The Bharatiya Sakshya Adhiniyam, 2023 commenced on 1 July 2024 and repealed that Act with savings for pending matters. The procedure's citation was expressly updated on 30 November 2026. The mismatch concerns the rule as printed and newly initiated matters during that interval. [Original rule 4](https://financialservices.gov.in/sites/default/files/Act-Policies/2026-01/Insurance-Procedure-for-Holding-Inquiry-by-Adjudicating-Officer-Rules-2016_0.pdf#page=4) · [Evidence statute savings](https://www.mha.gov.in/files/whats_new_documents/250882_english_01042024.pdf#page=45) · [Commencement](https://www.mha.gov.in/files/whats_new_documents/BharatiyaSakshyaAdhiniyam_24022024.pdf#page=2) · [November correction](https://egazette.gov.in/WriteReadData/2026/278306.pdf#page=3)

**Lean.** `the_inquiry_rule_named_the_repealed_evidence_act_until_its_correction` compares the printed Act identifiers and places an October 2026 example between the commencement and the correction. It leaves the scope of the savings and the application of evidence law to a particular inquiry open.

### 11. The automatic suspension clause identifies the wrong fee schedule for common public service centres

The 2026 intermediary amendment replaces Part III of Schedule VI of the common public service centre regulations. Its automatic suspension clause tests whether the centre operator missed the time for paying the annual fee specified in Schedule VI. The amendment establishes the operator's fee and deadline in new Schedule VIII. The next paragraph also points to Schedule VIII for curing the suspension. [Suspension language](https://egazette.gov.in/WriteReadData/2026/274988.pdf#page=82) · [Cure and new fee schedule](https://egazette.gov.in/WriteReadData/2026/274988.pdf#page=83)

**Lean.** `the_public_service_centre_suspension_points_away_from_the_fee_schedule` checks the schedule numbers supplied by the suspension and fee provisions. It leaves the Authority's handling of the mistaken locator open.

### 12. The corporate-agent surcharge can depend on the approval date after a timely filing

Replacement regulation 11 provides for a ₹750 additional fee when an existing corporate agent misses the 31 January 2027 application deadline and seeks late acceptance. New Schedule VI paragraph (8) uses a different event. It includes ₹750 for registrations obtained between 31 January and 31 March 2027. A timely application approved in February is inside the schedule period. The provisions describe different tests for charging the additional fee. [Corporate agent regulation 11](https://egazette.gov.in/WriteReadData/2026/274988.pdf#page=42) · [Schedule VI paragraph (8)](https://egazette.gov.in/WriteReadData/2026/274988.pdf#page=48)

**Lean.** `a_timely_corporate_agent_application_can_receive_a_certificate_in_the_late_fee_window` places a 29 January application before the deadline and a 15 February approval inside the schedule's period. It assumes an ordinary replacement of a legacy certificate and leaves the treatment of the extra fee open.

### 13. The IFSC transition retains the former three-year expiry as a renewal trigger

Insurance Act section 42D(4A) makes intermediary registration continuous subject to annual fees until suspension or cancellation. The IFSCA November circular acknowledges the new rule and directs that new certificates have continued validity. For an existing IFSC intermediary whose three-year certificate is due for renewal, it still requires an application at that time and makes the issue of a continued certificate conditional. The circular applies until revised rules are notified. [Section 42D(4A)](https://egazette.gov.in/WriteReadData/2025/268698.pdf#page=15) · [IFSCA November circular](https://ifsca.gov.in/Common/PreviewPdf?fileName=2026_11_12_IIIO_Circular___Validity_of_CoR_20261112_0615.pdf&id=850da50e42b9c192894a42a7d2df2994#page=1)

**Lean.** `a_legacy_ifsc_certificate_can_require_an_application_at_the_previous_expiry` checks a legacy certificate reaching its printed expiry in December while annual fees have been paid and no suspension or cancellation applies. It compares the continued-validity conditions with the interim paperwork trigger and leaves the scope of the existing certificate open.

## Complaints and Ombudsman awards

### 14. The Bima Bharosa FAQ gives a 15-day resolution period instead of the circular's 14 days

IRDAI's policyholder master circular instructs insurers to resolve a grievance within 14 days of receipt. Its Bima Bharosa dashboard displays 14 days. The FAQ's resolution answer gives 15 days, even though the same FAQ refers to two weeks for escalation to the IRDAI grievance cell. [Policyholder circular](https://irdai.gov.in/documents/37343/365525/%E0%A4%AA%E0%A4%BE%E0%A4%B2%E0%A4%BF%E0%A4%B8%E0%A5%80%E0%A4%A7%E0%A4%BE%E0%A4%B0%E0%A4%95%E0%A5%8B%E0%A4%82+%E0%A4%95%E0%A5%87+%E0%A4%B9%E0%A4%BF%E0%A4%A4%E0%A5%8B%E0%A4%82+%E0%A4%95%E0%A5%87+%E0%A4%B8%E0%A4%82%E0%A4%B0%E0%A4%95%E0%A5%8D%E0%A4%B7%E0%A4%A3+%E0%A4%B8%E0%A4%82%E0%A4%AC%E0%A4%82%E0%A4%A7%E0%A5%80+%E0%A4%AE%E0%A4%BE%E0%A4%B8%E0%A5%8D%E0%A4%9F%E0%A4%B0+%E0%A4%AA%E0%A4%B0%E0%A4%BF%E0%A4%AA%E0%A4%A4%E0%A5%8D%E0%A4%B0%2C+2024+_+Master+Circular+on+Protection+of+Policyholders%27+interests+2024.pdf/2bc6a186-5c96-461b-2946-89945b9d488c?version=5.1&t=1737118636654&download=true#page=135) · [Bima Bharosa dashboard](https://bimabharosa.irdai.gov.in/Home/Dashboard) · [Bima Bharosa FAQ](https://bimabharosa.irdai.gov.in/Home/FAQ)

**Lean.** `the_portal_faq_gives_the_insurer_an_extra_day_to_resolve_the_complaint` checks a day-15 response against both stated periods. It assumes measured elapsed days from the same receipt of the complaint.

### 15. The Bima Bharosa process page suggests an Ombudsman referral before the no-reply period expires

The process page points a complainant toward the Ombudsman after 15 days without action, subject to the Ombudsman Rules. Rule 14(3)(a) allows an Ombudsman complaint after a rejection or unsatisfactory reply. For a complaint with no reply, it requires a month after the insurer or broker receives the representation. The abbreviated portal procedure can direct a complainant to the Ombudsman while that branch of the rule is still running. The Ombudsman Council's own filing checklist gives a month. [Bima Bharosa process](https://bimabharosa.irdai.gov.in/Home/OurProcess) · [Rule 14(3)](https://cioins.co.in/notification/Insurance%20Ombudsman%20Rules,%202017(%20as%20amended%20till%2009.11.2023).pdf#page=9) · [Council filing checklist](https://www.cioins.co.in/Complaint)

**Lean.** `the_portal_referral_date_can_precede_the_ombudsman_no_reply_gate` checks 20 June for a complaint registered and received on 1 June. It assumes no rejection or reply and considers an ordinary complaint under rule 14.

### 16. Dispatch starts the limitation calculation while receipt controls eligibility in a no-reply case

Rule 14(3)(a)(ii) measures the one-month wait for a reply from receipt of the representation. Rule 14(3)(b)(iii) starts the one-year limitation after the month measured from sending the written representation. A delay in delivery shortens the time remaining after the complainant becomes eligible. Rule 14(4) permits the Ombudsman to condone delay after seeking objections and recording reasons. [Rule 14(3)–(4)](https://cioins.co.in/notification/Insurance%20Ombudsman%20Rules,%202017(%20as%20amended%20till%2009.11.2023).pdf#page=9)

**Lean.** `the_ombudsman_eligibility_and_limitation_rules_use_different_postal_events` assumes dispatch on 1 June 2026, receipt on 15 June and no reply. The two corresponding one-month-plus-one-year dates are 1 and 15 July 2027. The proof places 7 July between them. It leaves condonation and how the dates are counted in a particular proceeding open.

### 17. The Ombudsman Council's checklist uses the rejection date for the one-year period

The Council's filing checklist measures one year from the date the insurer or broker rejected the complaint. Rule 14(3)(b)(i) measures it from receipt of the rejecting order. When the order dates and delivery dates differ, the checklist can give a complainant an earlier cutoff. [Council filing checklist](https://www.cioins.co.in/Complaint) · [Rule 14(3)(b)(i)](https://cioins.co.in/notification/Insurance%20Ombudsman%20Rules,%202017(%20as%20amended%20till%2009.11.2023).pdf#page=9)

**Lean.** `the_council_checklist_can_start_limitation_before_the_order_is_received` places an 8 June 2027 filing between the anniversaries of a 5 June 2026 rejection and its 12 June delivery. It assumes those facts and leaves any dispute about service or condonation open.

### 18. The Council FAQ describes a loss ceiling while the rule caps compensation

The Council's general FAQ describes the ₹50-lakh limit in terms of the loss payable under the policy. The filing checklist describes compensation sought. Rule 17(3) directs the Ombudsman to deduct amounts already paid and caps compensation, including relevant expenses. The rules address the amount of the award, while the FAQ uses that amount to explain when a complaint can be heard. In one possible case the assessed loss exceeds ₹50 lakh and the unpaid amount sought stays within the ceiling. The 2023 amendment changed the award ceiling from ₹30 lakh to ₹50 lakh. [Council FAQ, question 9](https://www.cioins.co.in/FAQs) · [Filing checklist](https://www.cioins.co.in/Complaint) · [Rule 17(3)](https://cioins.co.in/notification/Insurance%20Ombudsman%20Rules,%202017(%20as%20amended%20till%2009.11.2023).pdf#page=11) · [2023 amendment](https://cioins.co.in/notification/Insurance%20Ombudsman%28Amendment%29%20Rules%2C%202023.pdf#page=3)

**Lean.** `the_council_faqs_loss_ceiling_and_award_ceiling_classify_the_same_claim_differently` compares ₹55 lakh in assessed loss with ₹45 lakh in unpaid compensation after a ₹10-lakh payment. It assumes no additional expenses. The theorem leaves jurisdiction and the construction of the FAQ's loss terminology open.

### 19. The policyholder circular describes a 30-day appeal without a dedicated route in the operative rules

The master circular's award-compliance chapter speaks of an insurer's appeal within 30 days and excepts an insurer choosing to appeal from the ₹5,000-per-day consequence described there. Rule 17(6)–(8) provides for compliance, interest and binding effect. The 2025 consultation draft expressly proposes a dedicated appellate authority and a corresponding change to the binding-effect rule. The Council's operative rules index still identifies its text as amended through November 2023. Judicial review and any court-ordered stay have their own legal basis. [Master circular, award compliance](https://irdai.gov.in/documents/37343/365525/%E0%A4%AA%E0%A4%BE%E0%A4%B2%E0%A4%BF%E0%A4%B8%E0%A5%80%E0%A4%A7%E0%A4%BE%E0%A4%B0%E0%A4%95%E0%A5%8B%E0%A4%82+%E0%A4%95%E0%A5%87+%E0%A4%B9%E0%A4%BF%E0%A4%A4%E0%A5%8B%E0%A4%82+%E0%A4%95%E0%A5%87+%E0%A4%B8%E0%A4%82%E0%A4%B0%E0%A4%95%E0%A5%8D%E0%A4%B7%E0%A4%A3+%E0%A4%B8%E0%A4%82%E0%A4%AC%E0%A4%82%E0%A4%A7%E0%A5%80+%E0%A4%AE%E0%A4%BE%E0%A4%B8%E0%A5%8D%E0%A4%9F%E0%A4%B0+%E0%A4%AA%E0%A4%B0%E0%A4%BF%E0%A4%AA%E0%A4%A4%E0%A5%8D%E0%A4%B0%2C+2024+_+Master+Circular+on+Protection+of+Policyholders%27+interests+2024.pdf/2bc6a186-5c96-461b-2946-89945b9d488c?version=5.1&t=1737118636654&download=true#page=148) · [Rule 17](https://cioins.co.in/notification/Insurance%20Ombudsman%20Rules,%202017(%20as%20amended%20till%2009.11.2023).pdf#page=11) · [Council rules index](https://www.cioins.co.in/OmbudsmanRules2017) · [Draft appellate route](https://egazette.gov.in/WriteReadData/2025/267956.pdf#page=18)

**Lean.** `the_policyholder_circular_refers_to_an_appeal_which_the_award_rule_does_not_supply` checks the limited list of mechanisms stated in rule 17(6)–(8) against the appeal discussed in the circular and the additional mechanism proposed in the draft. It assumes the draft has yet to be notified and leaves writ jurisdiction and the effect of a particular stay open.

## Coverage and replay

The [source manifest](data/insurance-law-transition/sources.csv) identifies 31 PDFs and eight public web pages. The [PDF inventory](data/insurance-law-transition/pdf-coverage.csv) covers 285 selected pages. The [numbered inventory](data/insurance-law-transition/numbered-units.csv) covers all 95 sections of the enacted amendment, 34 registration amendment clauses, 28 investment amendment clauses across the March and July Gazettes, and both November adjudication amendment clauses. The July intermediary review includes the regulation text and schedules for the corporate-agent and common public service centre cases. The [wording replay](data/insurance-law-transition/checked-anchors.csv) checks 64 source locations. The Act was verified against the December assent Gazette. The earlier Gazette of bills and the later consultation drafts establish legislative or regulatory history.

The [pinned corpus screen](data/insurance-law-transition/corpus-coverage.csv) compared insurance-law references across 96,813 Act sections, regulator records and historical and recent Gazette texts. It recorded [507 subject matches by document](data/insurance-law-transition/corpus-mentions.csv). The review then compared the relevant text with the parent statute, editions, commencement and savings. The narrower keyword screen supplements the [earlier nationwide detector run](EXPANDED-AUDIT.md#coverage-and-detector-results). It leaves the other insurance product rules, implementation decisions and court records outside this source selection.

Use the [expanded audit instructions](EXPANDED-AUDIT.md#reproduce) to extract the pinned corpus. Save each public source under its manifest filename. The digests identify the bytes checked. Websites can change between captures. On macOS, extract selectable text and replay the five generated CSVs as follows.

```sh
swiftc vulnerabilities/tools/extract_paginated_pdf_text.swift -o extract-insurance-pdfs
./extract-insurance-pdfs insurance-sources/*.pdf
python3 vulnerabilities/tools/scan_insurance_law_transition.py \
  india-legislation insurance-sources vulnerabilities/data/insurance-law-transition insurance-results
```

Build `IndiaInsuranceLawTransition.lean` with the Global Law Lean setup in the [first audit](README.md#reproduce-the-flags). Each finding states the source facts assumed by its theorem and the legal questions left open.
