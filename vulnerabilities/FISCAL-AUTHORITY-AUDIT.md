# State tax and municipal authority audit

This pass checks 80 first-recital citations and 61 later occurrences from India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506` against identified Act and Gazette editions. The source review runs through 11 December 2026. An address match identifies a provision in the cited edition. The legal effect of a notice can also depend on its date, territorial scope and the applicable savings. [First-recital ledger](data/fiscal-citations/authority-resolutions.csv) · [Later-recital totals](data/fiscal-later-citations/review-totals.csv) · [Lean proofs](lean/IndiaFiscalAuthorities.lean)

## Karnataka profession tax

### FT01. The 2026 payment extension was published after the ordinary cutoff

The 2 May 2026 order quotes the ordinary section 10(2) cutoff before 30 April for persons enrolled before the financial year. It records reported difficulty making online payments and specifies payment before 5 May for those persons in 2026–27. Section 34 authorises provisions to remove difficulties subject to consistency with the Act. The published sequence places the order after the earlier cutoff and before the extended one. It leaves the effect on individual payments to the applicable law. [Ordinary cutoff and dated May order](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-05-02.10271/pdf/#page=1) · [New cutoff in the order](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-05-02.10271/pdf/#page=2) · [Consistency limit in section 34](https://prsindia.org/acts_bills/acts_state/files/pdf/karnataka/1976/1976KR35.pdf#page=33)

**Lean** · `the_profession_tax_order_was_published_after_the_ordinary_cutoff` orders the three transcribed dates. The Gazette supplies the relevant class and the two cutoff dates.

### FT02. The department's summary permits an inclusive reading of the May date

The department's index describes the extension as running “till 5 May 2026”. The Gazette order says payment is due “before 5th day of May, 2026”. A payment dated 5 May is included under an inclusive reading of the index label and falls outside the literal before-date condition. The source comparison records the ambiguity at the boundary. [Published before-May-5 wording](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-05-02.10271/pdf/#page=2) · [Commercial Taxes Department index](https://www.gst.karnataka.gov.in/Profession.aspx)

**Lean** · `an_inclusive_may_five_reading_differs_from_the_printed_before_cutoff` tests 5 May against a strict and an inclusive comparison for the transcribed date. Treating the index wording as inclusive is a premise of the comparison.

### FT03. Deemed filing after payment and exemption from filing use different conditions

Act 22 of 2026 adds two provisos to section 10(1). One deems the return furnished after the enrolled person pays the amount owed for the year. The other authorises the Commissioner to exempt classes from furnishing a return subject to specified safeguards. The published exemption uses a class test and a supporting-document condition. The conditions for filing and the underlying tax obligation depend on their respective provisions. [Payment and notification provisos](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-03-27.10113/pdf/#page=2) · [Supporting documents condition](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-05-04.10274/pdf/#page=1)

**Lean** · `the_payment_deeming_rule_and_class_return_exemption_have_distinct_conditions` checks that payment-based deeming fails given the modeled absence of payment. The example satisfies the separate return exemption if the class and document conditions both hold. It concerns the return only.

### FT04. The return exemption carries an April date and a May publication date

The new section 10(1) provisos took effect on 1 April 2026. The Commissioner’s notification is dated 1 April and gives the return exemption immediate effect. It appears in the Gazette of 4 May. Those dates give different possible reference points for an immediate-effect clause. The audit records the dates without deciding an individual return's status between them. [April commencement of the provisos](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-03-27.10113/pdf/#page=1) · [April date and immediate effect](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-05-04.10274/pdf/#page=1) · [May publication masthead](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-05-04.10274/pdf/#page=1)

**Lean** · `the_return_exemption_notice_date_precedes_gazette_publication` checks that the printed notification date equals the provisos' effective date and that both precede the publication date.

### FT05. The hospital document requirement still points to section 12AB of the 1961 Income-tax Act

Row 7 of the exemption notice calls for documents issued under section 12AB of the Income-tax Act, 1961 for the specified charitable hospitals and nursing homes. The Income-tax Act, 2025 came into force on 1 April 2026 and repeals the earlier Act. Applications under the new registration procedure are addressed in section 332. Section 536(2)(j) continues qualifying earlier approvals and recognitions subject to consistency. A newly registered institution with documents solely under the new procedure has a different statutory address from the one printed in row 7. The effect of the saving and any construction of the reference matter in deciding which documents are accepted. [Hospital registration document in row seven](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-05-04.10274/pdf/#page=2) · [Replacement Act commencement](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=1) · [Application under the replacement Act](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=356) · [Repeal of the 1961 Act](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=491) · [Saving for compatible earlier approvals](https://egazette.gov.in/WriteReadData/2025/265620.pdf#page=492) · [Income Tax Department correspondence and transition resources](https://www.incometaxindia.gov.in/income-tax-act-202511)

**Lean** · `a_new_hospital_registration_has_a_different_address_from_the_required_document` checks that Gazette publication follows federal commencement and that the printed document address differs from the new registration address. It uses the Act and section identifiers from the sources and leaves the acceptance of any certificate open.

### FT06. The specified full-year rate totals the constitutional ceiling

Act 33 of 2025 sets the specified salary and wage category at ₹200 per month outside February and ₹300 for February. Eleven payments at the ordinary rate and one at the February rate total ₹2,500. Article 276(2) supplies the annual ceiling. The calculation assumes that the same schedule entry applies for a full year. [Schedule's monthly and February rates](https://www.datocms-assets.com/40521/1745558599-karnataka-tax-on-profession-trades-callings-and-employments-amendment-act-2025.pdf#page=2) · [Annual ceiling in Article 276(2)](https://www.legislative.gov.in/static/uploads/2025/08/b9a933fb88c0a5afba254256bc55a3f0.pdf#page=190)

**Lean** · `a_full_year_of_the_specified_salary_rates_equals_the_annual_limit` verifies the arithmetic using the two printed amounts and the ceiling.

## Municipal and State authority checks

### FT07. The numbered fire citation appears in the earlier municipal draft

The 11 July 2024 municipal draft uses section 325(1) of the Karnataka Municipalities Act, 1964. It is the same numbered citation used in the February 2025 final issue. The checked Act edition gives the Commissioner's fire-precaution notice power in an unnumbered section 325. The PDFs served under archive entries 330 and 331 have identical bytes, including the draft recital on page 3. The ledger retains the source occurrences in the corpus. [July 2024 municipal draft recital](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2024-07-11.330/pdf/#page=3) · [Same recital in the second archived copy](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2024-07-11.331/pdf/#page=3) · [February 2025 final recital](https://archive.org/download/in.gazette.karnataka_eo.2025-02-05.64/64.pdf#page=10) · [Unnumbered fire provision](https://indiacode.gov.in/server/api/core/bitstreams/709736ba-80a0-4a1f-9364-43539d124467/content#page=200) · [Earlier final-notice finding](STATE-EDITION-AUTHORITY-AUDIT.md#se13-two-karnataka-building-bye-law-issues-cite-a-numbered-subsection-absent-from-the-printed-fire-provision)

**Lean** · `the_numbered_fire_citation_already_appears_in_the_earlier_draft` compares the two Gazette dates and recorded citations. The checked Act text supplies the absence of a numbered subsection. The PDF hash comparison is a separate source check.

### FT08. Corporation bye-law publication and legislative laying have separate statutory addresses

The corporation part of the July 2024 issue cites sections 508(1)(b) and 428. Section 428 addresses publication of made rules and bye-laws. Section 508(3) requires orders made under section 508(1) to be laid before both Houses of the State Legislature. The draft Gazette identifies published wording. Whether a later order was laid depends on the legislative record. [Corporation draft invokes both provisions](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2024-07-11.330/pdf/#page=1) · [Publication of made rules and bye-laws](https://www.ielrc.org/content/e7613.pdf#page=272) · [Laying of section 508 orders](https://www.ielrc.org/content/e7613.pdf#page=322)

**Lean** · `the_corporations_act_addresses_publication_and_two_house_laying_separately` compares the statutory addresses and verifies the transcribed two-House condition.

### FT09. The Maharashtra farmers’ irrigation regime depends on an area notification

Section 1(3) of the Maharashtra Management of Irrigation Systems by Farmers Act, 2005 allows dates to be appointed for different areas and provisions. Its proviso keeps the Maharashtra Irrigation Act, 1976 applicable where the section 5 notification has yet to issue. A general commencement date alone leaves the relevant area's notification to be checked. [Territorial condition in section 1(3)](https://cdnbbsr.s3waas.gov.in/s36a4cbdaedcbda0fa8ddc7ea32073c475/uploads/2025/02/202502101792037311.pdf#page=8)

**Lean** · `a_general_commencement_does_not_apply_the_farmers_act_to_an_undelineated_area` models commencement and the section 5 territorial condition and checks that both are needed. It assumes the statutory proviso and takes the status of a particular area as an input.

### FT10. Odisha's GST repeal preserves VAT for the specified Entry 54 goods

Section 174(1) lists the Odisha Value Added Tax Act, 2004 only to the extent it relates to goods outside Entry 54 of List II. The same subsection lists the Odisha Entry Tax Act, 1999 without that goods qualification. Section 174(2) separately saves earlier acts and accrued rights and liabilities subject to its terms. The repeal scopes affect how the two old Act titles are read. [Repeal limit for Odisha VAT](https://gstcouncil.gov.in/sites/default/files/2024-02/odisha-sgst.pdf#page=130) · [Repeal listing for the Odisha Entry Tax Act](https://gstcouncil.gov.in/sites/default/files/2024-02/odisha-sgst.pdf#page=131)

**Lean** · `odisha_gst_repeal_specifies_an_entry54_exception_for_vat` evaluates the recorded VAT condition with and without Entry 54 coverage. It uses the separate listing for Entry Tax and leaves individual savings outside the modeled question.

### FT11. Haryana’s motor tax amendment expressly adds penalties and retrospective orders

The original section 16(2) provided for tax exemptions and vehicle exclusions. Act 8 of 2018 adds penalty exemptions and states that orders under the provision may operate prospectively or retrospectively. The amendment was published on 4 April 2018 with a deemed start of 23 February 2018. A separate substitution supplies 1 April 2017 as the principal Act's start. The text authorises the choice of retrospective effect through a notification under the amended power. [Original tax exemption wording](https://prsindia.org/files/bills_acts/acts_states/haryana/2016/2016HR24.pdf#page=6) · [Dated amendment and separate commencement dates](https://prsindia.org/files/bills_acts/acts_states/haryana/2016/2016HR24.pdf#page=12) · [New penalty exemption and retrospective power](https://prsindia.org/files/bills_acts/acts_states/haryana/2016/2016HR24.pdf#page=12)

**Lean** · `haryana_motor_tax_amendment_adds_penalties_and_retrospective_exemptions` orders the principal commencement, deemed amendment date and publication date and checks the recorded penalty and retrospective terms in the amendment. It leaves the terms of any individual order to its Gazette.

## Reproduction and remaining coverage

Rebuild the incoming queues using the [recodification review](RECODIFICATION-AUTHORITY-AUDIT.md#reproduction-and-remaining-coverage). Download the PDFs in the source register and supply adjacent UTF-8 page text marked `--- PDF N ---`. The 2016 Haryana motor vehicle Act uses visual transcriptions for the short levy and exemption anchors on PDF pages 4 and 6. [Source register](data/fiscal-citations/sources.csv) · [Checked page wording](data/fiscal-citations/source-checklist.csv)

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first.csv documents vulnerabilities/data/fiscal-citations first-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later.csv documents vulnerabilities/data/fiscal-later-citations later-review

python vulnerabilities/tools/rebuild_gazette_queue.py first \
  previous-first.csv remaining-first.csv first-review/authority-resolutions.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  previous-later.csv remaining-later.csv later-review/reviewed-occurrences.csv

lean -DwarningAsError=true vulnerabilities/lean/IndiaFiscalAuthorities.lean
```

The first-recital queue has 16,111 of 19,334 citations checked and 3,223 open. The later-recital queue has 13,429 of 14,630 occurrences checked and 1,201 open. The counts apply to the pinned queues and the identified editions. The proofs use the specified source facts and assumptions.

AI assisted with screening, research, drafting and formalization.
