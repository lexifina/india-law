# National highway user fees and pass administration

This audit records twenty findings as of 9 December 2026. It follows the 2008 fee rules through the published 2025 and 2026 amendments, newer fee-plaza notifications, NHAI’s pass terms, and the linked vehicle-registration rules. Each [Lean theorem](lean/IndiaHighwayUserFees.lean) tests the stated provision, date, amount or filing case. [2008 rules](https://thc.nic.in/Central%20Governmental%20Rules/National%20Highways%20Fee%20%28Determination%20of%20Rates%20and%20Collection%29%20Rules%2C%202008..pdf) · [2026 amendment register in the November Gazette](https://egazette.gov.in/WriteReadData/2026/277435.pdf#page=3)

## National and concessional local passes

### 1. The annual pass FAQ limits the published statutory vehicle class

The 2025 Gazette makes an owner of a mechanical vehicle registered for non-commercial use with a valid functional FASTag eligible to obtain the national annual pass. The annual FAQ limits eligibility to non-commercial cars, jeeps and vans. A NHAI release about the 2026 rate refers to all non-commercial vehicles with valid FASTags. A chargeable non-commercial vehicle in another category therefore meets the eligibility language of the rule and falls outside the FAQ’s list. [Rule 9 annual-pass amendment](https://egazette.gov.in/WriteReadData/2025/263948.pdf#page=2) · [Annual FAQ](https://rajmargyatra.nhai.gov.in/annual-pass/resources/faqs) · [NHAI rate release](https://nhai.gov.in/nhai/sites/default/files/2026-03/NHAI_Press_Release-EN_15-03-2026.pdf#page=1)

**Lean.** `the_annual_faq_excludes_a_vehicle_class_described_by_the_rule` compares eligibility for a non-commercial vehicle outside the three named categories. It assumes the vehicle has a valid functional tag and would otherwise use a chargeable plaza. It leaves actual classification and service availability open.

### 2. The annual pass terms restrict the plaza operator

The Gazette says the national annual pass covers crossings through any fee plaza on a national highway. The implementation direction asks NHAI, NHIDCL, the Border Roads Organisation and State public works authorities to make it operational at the national highway and national expressway plazas in their jurisdiction. The current terms describe validity only at NHAI-operated plazas. This can give an operator-based eligibility answer different from the one in the rule and rollout instruction. [Annual pass rule](https://egazette.gov.in/WriteReadData/2025/263948.pdf#page=2) · [Implementation direction](https://www.morth.gov.in/sites/default/files/Amendment-NH-Toll-Fasttags.pdf#page=1) · [Annual pass terms](https://rajmargyatra.nhai.gov.in/annual-pass/terms-and-conditions)

**Lean.** `the_annual_terms_have_a_narrower_plaza_operator_scope` checks a national-highway fee plaza outside the NHAI-operated category. It assumes the plaza otherwise falls under the rule and leaves the eligible-plaza list and individual transactions open.

### 3. The annual price-revision clause still points to the former pass number

The 2025 annual pass was in Rule 9(3B), and its price-revision clause in Rule 9(3C) cited that paragraph. From 1 November 2026 those clauses became Rule 9(3C) and (3D). The renumbering leaves the internal citation to (3B) in the moved price-revision text. That address now contains the former local commercial-vehicle provision. NHAI set the FY 2026–27 national annual pass price of ₹3,075 before the renumbering. [Annual-pass clauses](https://egazette.gov.in/WriteReadData/2025/263948.pdf#page=2) · [Original local commercial provision](https://indiacode.ecourtsindia.com/rules/amendment-to-the-principal-rules-of-the-national-highways-fee-69897fbb/) · [Renumbering](https://egazette.gov.in/WriteReadData/2026/277435.pdf#page=3) · [Current price announcement](https://nhai.gov.in/nhai/sites/default/files/2026-03/NHAI_Press_Release-EN_15-03-2026.pdf#page=1)

**Lean.** `the_renumbered_annual_price_clause_still_targets_the_old_label` checks the old citation, the new statutory pass number and what moved into (3B). It treats the amendment as renumbering with no textual adjustment to the internal citation and leaves its construction and future price orders open.

### 4. The online local pass checks one address record rather than residence itself

Rule 9(3A) describes the owner residing within 20 kilometres of the plaza. The local pass FAQ tests the registered Aadhaar address through DigiLocker. A homeowner or tenant who changed residence without updating that record can satisfy the rule’s residence description and fail the online check. NHAI’s October implementation circular permits document verification at the plaza and instructs operators to follow the app’s displayed eligibility when there is a discrepancy. [Local pass rule](https://egazette.gov.in/WriteReadData/2026/277435.pdf#page=3) · [Online local pass](https://rajmargyatra.nhai.gov.in/buy-fastag-local-pass) · [Implementation circular, paragraph 4](https://hoai.in/wp-content/uploads/2026/11/NHAI-Policy-Circular-No.17.3.8-Dt.31.10.2026-Implementation-of-Provisions-relating.pdf#page=1)

**Lean.** `a_local_resident_can_miss_the_online_address_condition` checks a person whose current residence is within 20 kilometres and whose recorded address is farther away. It assumes the other conditions are satisfied and leaves the result of in-person verification open.

### 5. The local pass FAQ narrows the vehicle class for a separate entitlement

The new local annual pass provision applies to an owner of a mechanical vehicle with a valid functional FASTag registered for non-commercial use. The local FAQ limits its pass to cars, jeeps and vans, and uses that description for the monthly and annual options. This is a separate eligibility screen from the nationwide annual pass. [Rule 9(3A)](https://egazette.gov.in/WriteReadData/2026/277435.pdf#page=3) · [Local pass page and FAQ](https://rajmargyatra.nhai.gov.in/buy-fastag-local-pass)

**Lean.** `the_local_pass_screen_excludes_a_vehicle_the_local_rule_describes` assumes a local resident, a chargeable private vehicle outside the listed categories, a valid tag and no closed-system or alternative-road exclusion. It compares the published conditions and leaves actual plaza eligibility open.

### 6. The annual purchase page adds a positive wallet-balance check

The annual-pass rule names a valid functional FASTag and payment of the pass price. The purchase page expressly calls for a positive FASTag balance in addition to payment for the pass. A valid, functional tag with a zero toll-wallet balance and a successful separate pass payment meets the printed conditions in the rule for those inputs and fails the page’s added balance condition. [Annual pass rule](https://egazette.gov.in/WriteReadData/2025/263948.pdf#page=2) · [NHAI purchase page](https://rajmargyatra.nhai.gov.in/annual-pass)

**Lean.** `the_annual_purchase_screen_adds_a_wallet_balance_condition` compares the conditions for the example. It assumes the zero-balance tag remains valid and functional and leaves the payment and activation system’s handling open.

## Payment and unpaid-fee notices

### 7. A January plaza notice still describes twice the toll without the UPI exception

The November 2025 version of Rule 6(3A) allowed payment by UPI at 1.25 times the ordinary fee when a vehicle had no valid functional FASTag. A public-funded January 2026 toll notification, S.O. 31(E), printed an unqualified two-times fee for that category of vehicle. It therefore gives a different amount for a UPI payment than the rule already in force at the time. [November payment rule](https://egazette.gov.in/WriteReadData/2025/266618.pdf#page=3) · [January plaza notice, paragraph 8](https://egazette.gov.in/WriteReadData/2026/269101.pdf#page=6)

**Lean.** `the_plaza_notice_and_the_upi_rule_give_different_amounts` compares ₹200 and ₹125 for an illustrative ₹100 base fee under the two written instructions. It assumes a January 2026 UPI payment in the stated category and leaves actual collection open.

### 8. The announced digital rollout exempted jurisdictions absent from the Gazette start clause

The Third Amendment took effect on 10 April 2026 and replaced the cash-payment provision of Rule 6(3A) with the UPI option and a link to Rule 14. Its commencement clause contains no State or territory exception. The ministry’s 11 April implementation notice said the transition had not yet been implemented in Tamil Nadu, Kerala, Assam, West Bengal and Puducherry because of the Model Code of Conduct. [Third Amendment](https://egazette.gov.in/WriteReadData/2026/271540.pdf#page=2) · [Implementation notice](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2251161&lang=1&reg=1)

**Lean.** `the_digital_launch_notice_lists_a_territorial_deferral` checks the nationwide date and Kerala’s appearance in the official deferral group. It leaves later implementation and the legal basis of the temporary deferral open.

### 9. The scheduled UPI premium and the reduced notice amount differ

The April amendment sets a 1.25-times amount for a qualifying UPI toll payment. Rule 14(2B) sets a two-times e-notice amount and limits it to the ordinary toll when paid within its reduced-payment period. For the same statutory base amount, the two published schedules give different immediate and notice-based amounts. [UPI rule](https://egazette.gov.in/WriteReadData/2026/271540.pdf#page=2) · [Notice amount](https://egazette.gov.in/WriteReadData/2026/271032.pdf#page=3)

**Lean.** `the_upi_and_reduced_notice_schedules_give_different_amounts` compares the two formula outputs for a ₹100 base fee. It assumes each process’s conditions independently and leaves the amount due for an actual journey open.

### 10. The ministry and electronic Gazette give different dates for the start of the recovery amendment

The Second Amendment starts on publication. The notification and printed masthead carry 17 March 2026 and the electronic Gazette identifier carries 18 March. The ministry’s 18 March release describes the rules as in force from 17 March. The difference can matter in deciding which recovery procedure was available on 17 March. [Gazette masthead and identifier](https://egazette.gov.in/WriteReadData/2026/271032.pdf#page=1) · [Publication clause](https://egazette.gov.in/WriteReadData/2026/271032.pdf#page=3) · [Ministry release](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2242020&lang=1&reg=3)

**Lean.** `the_recovery_start_announcement_precedes_the_electronic_gazette_date` orders the two dated records. It leaves the controlling publication date and any notice’s validity open.

### 11. Service delay can use up part of the representation window

Rule 14(2A) allows service by electronic or physical means. The 72-hour period in Rule 14(2C) runs from issuance. A person served 60 hours after issuance would have twelve hours left under that clock. The drafting is consequential even when the service method itself complies with Rule 14(2A). [Service and representation provisions](https://egazette.gov.in/WriteReadData/2026/271032.pdf#page=3)

**Lean.** `service_delay_can_leave_only_twelve_hours_to_file_a_representation` computes the remaining time in the example. It assumes effective service at hour 60 and leaves extensions or relief in a particular case open.

### 12. A decision within the authority’s deadline can come after the reduced-payment period

Rule 14(2B) ends reduced payment after 72 hours from issuance. Rule 14(2D) gives the authority five days from receipt of a representation and specifies no pause for the reduced-payment period. A representation filed after one day may be rejected within the allowed decision period while the original reduced-payment period has already ended. [Payment and decision deadlines](https://egazette.gov.in/WriteReadData/2026/271032.pdf#page=3)

**Lean.** `an_on_time_representation_decision_can_follow_the_reduced_payment_deadline` checks that an hour-120 decision on a representation received at hour 24 is within the decision period and after the 72-hour cutoff. It assumes those clock rules and leaves relief and recovery in an individual case open.

### 13. The claim-expiry proviso tests disposal while the main clause also requires communication

Rule 14(2D) requires the authority to both decide and communicate the result within five days from receipt. Its proviso ends the claim if the representation was not disposed of within that time. A decision made within five days and sent later breaches the communication timetable while falling outside the proviso’s express expiry condition. [Rule 14(2D)](https://egazette.gov.in/WriteReadData/2026/271032.pdf#page=3)

**Lean.** `timely_disposal_and_late_communication_have_different_deadline_results` checks a day-four decision and day-seven communication. It leaves whether lawful disposal requires communication and the effect of late communication open.

### 14. Vehicle-service rules and the fee-posting rule have different conditions

The January 2026 motor vehicle amendment conditions a no-objection certificate, fitness certificate and national permit on there being no unpaid user fee. The March fee amendment calls for posting to VAHAN after fifteen days without payment and only when no representation is pending. The motor vehicle provisions contain no corresponding repose or pending-representation language. This matters when the status of a billed fee is still contested and an applicant needs a vehicle service. [Motor vehicle rules and Form 28](https://egazette.gov.in/WriteReadData/2026/269342.pdf#page=4) · [Fee posting condition](https://egazette.gov.in/WriteReadData/2026/271032.pdf#page=4)

**Lean.** `a_pending_representation_can_block_posting_while_the_service_text_names_unpaid_fees` compares the conditions for an unpaid charge with a timely representation pending. It assumes the motor vehicle provision is read literally and leaves how an authority should treat an unresolved claim open.

## Overloading, publication and review

### 15. A November plaza notice cites the replaced overloading subrule

The Fourth Amendment replaced Rule 10 from 15 April 2026. The replacement puts fee amounts in Rule 10(3) and has no subrule (1A). The November Tamsabad toll notice, S.O. 6269(E), still directs users to Rule 10(1A) to find the overloading fee. The notification assigns collection to the Authority. [April replacement](https://egazette.gov.in/WriteReadData/2026/271788.pdf#page=4) · [November toll notice, paragraph 6](https://egazette.gov.in/WriteReadData/2026/278045.pdf#page=7)

**Lean.** `the_november_toll_notice_points_to_the_displaced_overload_subrule` checks the printed address against the replaced provision. It leaves applicable fees for saved projects and enforcement under the Motor Vehicles Act open.

### 16. The overloading calculation points to a payment-mode provision

New Rule 10(4) points to Rule 6(3) for calculation of rates when the vehicle lacks a valid functional FASTag. Rule 6(3) designates payment through FASTag or a notified device. Rule 6(3A) separately provides the 1.25-times calculation on the Rule 4(2) fee for a qualifying UPI payment. The express reference in Rule 10(4) leaves the relationship between that premium and the overload calculation unspecified. [Overloading rules](https://egazette.gov.in/WriteReadData/2026/271788.pdf#page=4) · [Rule 6(3) text](https://egazette.gov.in/WriteReadData/2025/266618.pdf#page=3) · [Current Rule 6(3A)](https://egazette.gov.in/WriteReadData/2026/271540.pdf#page=2)

**Lean.** `the_overload_rate_reference_names_the_payment_mode_paragraph` compares the rate cross-reference with the two payment-rule addresses. It leaves the proper calculation for a particular surcharge and the effect of other legislation open.

### 17. The ministry summary drops UPI from the overloading payment methods

Rule 10(3) permits digital payment including FASTag, UPI and other electronic means notified by the Government. The ministry’s accompanying summary describes payment of the overloading fee as FASTag only. The published instructions therefore give different answers about whether UPI is an express method. [Gazette Rule 10(3)](https://egazette.gov.in/WriteReadData/2026/271788.pdf#page=4) · [Ministry summary](https://www.pib.gov.in/PressReleasePage.aspx?PRID=2251805&lang=1&reg=48)

**Lean.** `the_overload_summary_omits_a_gazetted_payment_method` checks for UPI in the two published lists. It leaves availability of digital payment at a specific plaza open.

### 18. Two official Gazette copies give different identifiers for the same GNSS amendment text

The 9 September 2024 changes to Rules 2, 6 and 9 appear as S.O. 3856(E) in Part II, Section 3(ii), and as G.S.R. 556(E) in Part II, Section 3(i). The operative instructions are substantively the same in both English copies, including the GNSS language. The later amendment notes consistently cite G.S.R. 556(E). Both records remain published, so a user searching by title and date can retrieve two identifiers for the same change. [S.O. 3856(E)](https://egazette.gov.in/WriteReadData/2024/257019.pdf#page=2) · [G.S.R. 556(E)](https://egazette.gov.in/WriteReadData/2024/257024.pdf#page=2) · [Later amendment note](https://egazette.gov.in/WriteReadData/2026/277435.pdf#page=3)

**Lean.** `the_same_gnss_amendment_has_two_published_locators` compares the two notification series and numbers. It assumes the source comparison of the operative clauses and leaves the formal publication history open.

### 19. The national pass terms describe a narrower forum than the consumer statute

The terms describe exclusive Delhi or New Delhi courts for all legal disputes relating to the national pass. Section 34(2)(d) of the Consumer Protection Act allows a qualifying District Commission complaint where the complainant resides or personally works for gain. District Commissions outside Delhi have heard toll-service complaints against NHAI. The pass wording leaves readers to distinguish an ordinary court clause from statutory consumer jurisdiction. [National pass terms](https://rajmargyatra.nhai.gov.in/annual-pass/terms-and-conditions) · [Consumer Protection Act, section 34](https://www.indiacode.nic.in/bitstream/123456789/12808/1/the_consumer_protection_act%2C_2019_no._35_of_2019_date_09.08.2019.pdf#page=17) · [Published district toll decision](https://www.casemine.com/judgement/in/69786cbf4b55a62b33a47e8c/amp)

**Lean.** `the_pass_terms_and_consumer_statute_allow_different_places` models a qualifying consumer claim brought where its complainant resides outside Delhi. It assumes the Act applies and leaves the classification of an actual dispute and legal effect of the clause open.

### 20. A driver can file a representation while the decision rule names the registered owner

Rule 14(2C) allows an owner or driver to submit a representation. Rule 14(2D) directs the decision to the registered owner. A driver who is a different person can consequently submit a representation without being the addressee named for the decision. The portal may make the result available by other means. [Rule 14(2C) and (2D)](https://egazette.gov.in/WriteReadData/2026/271032.pdf#page=3)

**Lean.** `a_driver_applicant_is_outside_the_express_decision_recipient` compares the filing and communication roles for a non-owner driver. It assumes the two people are distinct and leaves other notice channels open.

## Coverage and replay

The [source manifest](data/highway-user-fee/sources.csv) records 19 PDFs and five public web sources. The [PDF inventory](data/highway-user-fee/pdf-coverage.csv) covers 66 selected pages. The [numbered index](data/highway-user-fee/numbered-index.csv) covers 26 amending clauses. The [matched text](data/highway-user-fee/text-checks.csv) and [fee calculations](data/highway-user-fee/fee-examples.csv) record the reproducible checks. Scanned pages of the local-pass circular were checked visually.

The [corpus screen](data/highway-user-fee/corpus-coverage.csv) checked 69,900 pinned texts at India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506` and found [410 files with explicit subject references](data/highway-user-fee/corpus-mentions.csv). The narrower [fee notice screen](data/highway-user-fee/notice-candidates.csv) found two dated candidates for old fee or overloading wording, both addressed above. The earlier audit covers separate highway land-acquisition and 2021 recital findings. A candidate about continued Paytm FASTag eligibility based on the older balance-use FAQ was excluded after checking the April 2026 RBI licence cancellation. [RBI licence order announcement](https://www.rbi.org.in/scripts/BS_PressReleaseDisplay.aspx?prid=62621)

Save the sources under the manifest names and run [extract_paginated_pdf_text.swift](tools/extract_paginated_pdf_text.swift) on the PDFs to create the paginated text companions. The public application asset is read as text for the wording of the pass terms and FAQs. Run the scanner from the repository root.

```sh
python3 vulnerabilities/tools/scan_highway_user_fee.py \
  /path/to/india-corpus /path/to/highway-sources \
  vulnerabilities/data/highway-user-fee/sources.csv /path/to/results
```
