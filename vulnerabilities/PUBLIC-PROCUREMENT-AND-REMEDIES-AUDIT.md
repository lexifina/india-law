# Central public procurement and tender remedies

This pass checks the Union General Financial Rules (GFR), the four Department of Expenditure procurement manuals, Make in India and micro and small enterprise (MSE) preferences, the May 2026 wage and debarment orders, and the November 2026 low-bid amendment. It uses the January 2026 GFR consolidation together with later directions published on the procurement circulars register through the 9 December 2026 review date. The two procurement judgments establish what the courts recorded and ordered at the time. State procurement statutes and sector-specific exemptions need their own source checks. [GFR consolidation](https://doe.gov.in/files/whats_new_documents/GFRupdatedupto31012026.pdf) · [Procurement circulars](https://doe.gov.in/en/orders-circulars/459?page=0) · [Manuals register](https://doe.gov.in/index.php/en/manuals)

The 21 findings apply Global Law’s checks for references, amendment history, scope, boundary values and procedural gaps. Each Lean theorem checks the stated consequence of a transcription or an example. The cited instruments supply the legal premises. The examples identify possible outcomes under those premises.

## Tender eligibility and purchase preference

### 1. The general global tender exception skips the exact ₹200 crore boundary

GFR Rule 161(iv)(b) uses “up to” ₹200 crore for the default restriction and “below such limit” for its case-specific approval proviso. The revised Make in India order also uses “less than” ₹200 crore when describing the approval requirement. On the printed words, exactly ₹200 crore is within the default ban and outside the express case-specific proviso. The consolidated instructions describe the approval procedure under an inclusive heading and list separate exemptions, including one for specialised research equipment. The counterexample concerns the two phrases in the general rule under the printed amount limit. [GFR Rule 161(iv)](https://doe.gov.in/files/whats_new_documents/GFRupdatedupto31012026.pdf#page=38) · [Make in India order, paragraph 3](https://www.dpiit.gov.in/static/uploads/2025/07/458478309ccf301ceb58f63d02646f42.pdf#page=3) · [Consolidated global tender instructions](https://doe.gov.in/files/circulars_document/Consolidated_instructions_Global_Tender_Enquiry_under_Rule_161_iv_2017.pdf#page=1)

**Lean.** `exactly_two_hundred_crore_is_barred_and_outside_the_printed_exception_band` applies the inclusive restriction and strict exception to ₹200 crore and checks the exception band one rupee below it.

### 2. The local-content certification requirement starts above ₹10 crore

Make in India paragraph 9(a) calls for self-certification and disclosure of where value was added. Paragraph 9(b) requires professional certification for procurements in excess of ₹10 crore, and paragraph 9(c) uses “above” ₹10 crore for its execution-stage certificate. At the exact threshold the specified independent certificates do not follow from these amount-based triggers. Paragraph 9(e) still allows independent checks by committees established by nodal ministries. [Make in India order, paragraph 9(a)–(e)](https://www.dpiit.gov.in/static/uploads/2025/07/458478309ccf301ceb58f63d02646f42.pdf#page=6)

**Lean.** `the_independent_certificate_trigger_excludes_exactly_ten_crore` compares ₹10 crore and ₹10 crore plus one rupee under the strict trigger. It assumes an otherwise covered supplier and no separate certification condition.

### 3. Executed work can finish before independent local-content verification

Paragraph 9(c) permits a professional execution certificate after completion when it cannot be provided during execution, within a time limit acceptable to the procuring entity. A reduction that changes the supplier’s category can draw a penalty of up to 10% of contract value. The same paragraph excludes termination of the awarded contract on that ground alone. False declarations can separately attract measures under paragraph 9(g). [Make in India order, paragraphs 9(c) and 9(g)](https://www.dpiit.gov.in/static/uploads/2025/07/458478309ccf301ceb58f63d02646f42.pdf#page=6)

**Lean.** `accepted_certificate_delay_can_put_verification_after_completion` assumes a permitted 15-day delay after a day-100 completion. It checks the later certification date, the penalty ceiling, and the sole-ground termination restriction in paragraph 9(c).

### 4. Publication controls when another buyer withdraws the local preference

After a procuring entity debars a supplier for violating the Make in India order, paragraphs 9(h)–(i) address the supplier’s preference at other procuring entities. The cross-entity effect runs prospectively from the specified upload and for the duration of the debarment. The local order can already be in force during the gap before upload. This comparison is about the special loss of preference and assumes there is no separate government-wide order. [Make in India order, paragraphs 9(h)–(i)](https://www.dpiit.gov.in/static/uploads/2025/07/458478309ccf301ceb58f63d02646f42.pdf#page=6) · [Publication provision](https://www.dpiit.gov.in/static/uploads/2025/07/458478309ccf301ceb58f63d02646f42.pdf#page=7)

**Lean.** `another_buyers_make_in_india_preference_changes_when_the_list_is_uploaded` uses a list upload on day 10 and expiry on day 90. It checks the effect the day before upload, on the upload date and at expiry.

### 5. The combined preference formula needs parentheses

When the lowest bidder is neither an MSE nor a Class-I local supplier, the divisible-award manuals first allocate the MSE share. The next step describes the local share as half of the tendered quantity minus the MSE allotment. The Goods Manual’s 37.5% illustration after a 25% MSE share shows that the intended base is the remainder. Reading the same words as half of the original total followed by subtraction gives 25%. The two service manuals direct the reader to worked examples to resolve the same wording. [Goods Manual, Annexure 34](https://doe.gov.in/files/circulars_document/Manual_Goods_2024.pdf#page=341) · [Non-consultancy Manual, Annexure 21](https://doe.gov.in/files/manuals_documents/MfPoNCS2025.pdf#page=265) · [Consultancy Manual, Annexure 25](https://doe.gov.in/files/circulars_document/MfPoCS_2025.pdf#page=267)

**Lean.** `the_two_readings_of_the_divisible_award_formula_give_different_quantities` fixes 200 divisible units and an initial allotment of 50. It verifies second allotments of 75 and 50 under the two readings, assuming sufficient eligible supply at the matching rate.

### 6. The services fallback tests second place in a branch about the lowest bid

The non-consultancy and consultancy annexures use L-2 in the fallback for a non-MSE, non-Class-I supplier in a non-divisible award. The preceding branches and the return to L-1 in that same fallback are framed around the lowest bidder. The Goods Manual’s counterpart uses L-1 as the fallback test. A literal L-2 test can skip that branch when L-1 belongs to neither preference group and L-2 is Class-I. This comparison concerns the branch after the earlier dual-qualified preference has been ruled out. [Non-consultancy Manual, Annexure 21](https://doe.gov.in/files/manuals_documents/MfPoNCS2025.pdf#page=265) · [Consultancy Manual, Annexure 25](https://doe.gov.in/files/circulars_document/MfPoCS_2025.pdf#page=267) · [Goods Manual, Annexure 34](https://doe.gov.in/files/circulars_document/Manual_Goods_2024.pdf#page=341)

**Lean.** `the_services_fallback_can_miss_the_lowest_bid_when_it_tests_second_place` checks that the stipulated two bids give opposite answers when the predicate is applied to first and second place.

### 7. The services annexures narrow the MSE group for one divisible award

Where the lowest bidder is Class-I and outside the MSE category, scenario 3(2) in both service annexures describes the preference recipient as an MSE outside Class-I. The Goods Manual describes eligible MSEs generally. The original MSE order applies the tender preference on MSE status and price conditions. The 2018 amendment changed the share to 25%. The narrower service wording can therefore exclude an MSE that also qualifies under the local-content policy, if read as a condition on who can receive the allotment. [Goods Manual, Annexure 34](https://doe.gov.in/files/circulars_document/Manual_Goods_2024.pdf#page=340) · [Non-consultancy Manual, Annexure 21](https://doe.gov.in/files/manuals_documents/MfPoNCS2025.pdf#page=265) · [Consultancy Manual, Annexure 25](https://doe.gov.in/files/circulars_document/MfPoCS_2025.pdf#page=267) · [MSE order, paragraph 6](https://dcmsme.gov.in/notification.pdf#page=18) · [2018 amendment](https://egazette.gov.in/WriteReadData/2018/192790.pdf#page=2)

**Lean.** `a_dual_qualified_mse_passes_the_goods_branch_but_misses_the_printed_services_group` tests one bidder group under both descriptions. It assumes the tender falls within the divisible-award scenario and the firm otherwise meets the MSE price and matching conditions.

### 8. The reserved-list scenarios omit a case-specific exception

The manuals’ concurrent-preference scenarios state the default exclusion of non-MSE bidders on reserved items. The December 2022 amendment gives the Review Committee a distinct power to consider requests from covered central bodies for a case-specific open tender for certain reserved items. The Goods Manual’s introductory policy overview still names the 2018 and 2021 amendments and describes the different exemption from the annual target. A checklist based only on the default scenario will miss the 2022 exception if it has been granted. [December 2022 MSE order, paragraph 2](https://www.dcmsme.gov.in/PPP-MSEs%20Order%2C2012%20Amendment%2C2022.pdf#page=2) · [Goods Manual, policy overview](https://doe.gov.in/files/circulars_document/Manual_Goods_2024.pdf#page=41) · [Reserved-item scenario](https://doe.gov.in/files/circulars_document/Manual_Goods_2024.pdf#page=340)

**Lean.** `a_reserved_item_can_still_be_covered_by_a_case_specific_open_tender_exemption` models the presence or absence of a valid exception and checks the effect on the reservation screen for a non-MSE. Other tender eligibility conditions still apply.

### 9. The High Court recorded a missed deadline for MSE implementation

In February 2025, the Supreme Court in *Lifecare Innovations* gave the responsible authorities 60 days to act on implementation of the reservation and annual procurement provisions, and to examine and set limits on minimum-turnover clauses. It identified a public obligation to implement the policy. In February 2026, *Digitech Call System* recorded that the authorities were understood to have yet to implement those directions, identified April 2025 as the expiry of the first period, and gave a further 60 days. The same judgment upheld the disputed tender conditions on the particular facts. The July 2026 consultancy advisory, with its file number corrected in September, separately recounts excessive qualification criteria in a sample of GeM tenders and reiterates consultancy guidance. These documents establish the recorded delay and the scope of the advisory. Later compliance with the court’s directions needs a subsequent record. [Supreme Court, paragraph 39](https://api.sci.gov.in/supremecourt/2021/26643/26643_2021_11_1501_59697_Judgement_25-Feb-2025.pdf#page=32) · [Delhi High Court, paragraphs 31–34](https://delhihighcourt.nic.in/app/showFileJudgment/59417022026CW150352025_185416.pdf#page=23) · [Consultancy advisory and corrigendum](https://doe.gov.in/files/circulars_document/Corrigendum_10092026.pdf#page=2)

**Lean.** `the_delhi_follow_up_came_after_the_month_when_the_supreme_court_period_expired` orders the dates using the High Court’s reported April 2025 expiry month, and checks the lengths of the first and renewed periods. The reported implementation status comes from the judgment.

## Internal review

### 10. An exclusionary condition can foreclose the internal route before a supplier participates

The Goods and Works Manual models require a directly affected bidder to have participated through bidding, prequalification or registration to seek internal review. A supplier that could serve the contract and is kept out before any of these steps can experience direct injury without qualifying for that route. The manuals also limit review of specified decisions such as bid participation restrictions made under government policy. Tender-specific remedies, vigilance complaints and judicial review have their own rules. [Goods Manual, paragraph 3.4(3)](https://doe.gov.in/files/circulars_document/Manual_Goods_2024.pdf#page=84) · [Works Manual, paragraph 8.4(3)](https://doe.gov.in/files/manuals_documents/Works_Manual_SE_2025.pdf#page=223)

**Lean.** `injury_from_a_tender_condition_does_not_by_itself_open_the_participant_review_route` compares a directly affected nonparticipant and a directly affected participant under the stated standing conditions.

### 11. The services models permit the tender document to change the five-day period

The non-consultancy and consultancy grievance text gives five days for review and debriefing or another period specified in the tender. The corresponding Goods and Works models print five days without that express alternative. Neither services paragraph sets a minimum for the substitute period. If a services tender sets a permissible shorter period, relying on the five-day default could lead to a late filing. [Non-consultancy Manual, paragraph 3.5(2)](https://doe.gov.in/files/manuals_documents/MfPoNCS2025.pdf#page=70) · [Consultancy Manual, paragraph 3.5(2)](https://doe.gov.in/files/circulars_document/MfPoCS_2025.pdf#page=69) · [Goods Manual, paragraph 3.4(2)](https://doe.gov.in/files/circulars_document/Manual_Goods_2024.pdf#page=84) · [Works Manual, paragraph 8.4(2)](https://doe.gov.in/files/manuals_documents/Works_Manual_SE_2025.pdf#page=223)

**Lean.** `a_day_four_application_can_fit_the_model_but_miss_a_shorter_tender_deadline` assumes a three-day tender period and the same starting event in both models. It compares a day-four filing with the default and the substitute.

### 12. A timely pre-award complaint can receive its final reply after award

The Goods and Services grievance models preserve the Tender Committee’s review during processing, allow an interim reply, and place the final response after the award declaration. Their later provision gives 30 days from receipt for closing a post-award grievance. Even a timely pre-award filing can thus be awaiting a final reply as the contract is awarded. The timing comparison leaves committee action before award and relief under other procedures open. [Goods Manual, paragraph 3.4(5)–(6)](https://doe.gov.in/files/circulars_document/Manual_Goods_2024.pdf#page=84) · [Consultancy Manual, paragraph 3.5(5)–(8)](https://doe.gov.in/files/circulars_document/MfPoCS_2025.pdf#page=70)

**Lean.** `a_timely_pre_award_complaint_can_receive_its_final_reply_after_award` uses a filing on day 3, award on day 10 and final reply on day 11, assuming the five-day model and a decision on day zero.

## Debarment, wages and low bids

### 13. The manuals’ two-year footnote points to the single-ministry track

The 2025 Works, Consultancy and Non-Consultancy manuals attach a note about a two-year limit to the quoted three-year rule for debarment across procuring entities. In the Works Manual the cited paragraph 8.7.2(3)(a) governs the single-ministry track. The service manuals print the Works numbering while their own single-ministry discussions sit in chapter 3. The amended GFR Rule 151(ii) still caps the all-entity order at three years, with the Rule 151(iii) local cap at two years. [Works Manual, paragraphs 8.7.1–8.7.2](https://doe.gov.in/files/manuals_documents/Works_Manual_SE_2025.pdf#page=231) · [Consultancy Manual, paragraph 3.8.1](https://doe.gov.in/files/circulars_document/MfPoCS_2025.pdf#page=75) · [Non-consultancy Manual, paragraph 3.8](https://doe.gov.in/files/manuals_documents/MfPoNCS2025.pdf#page=76) · [May 2026 GFR amendment](https://doe.gov.in/files/circulars_document/OM_262026i_08052026.pdf#page=2)

**Lean.** `a_thirty_month_order_fits_the_all_ministries_ceiling_but_exceeds_the_local_ceiling` compares the two duration limits for an illustrative 30-month order. A lawful all-ministry order also requires the applicable ground, process and authority.

### 14. The amended guidance directs debarment where the amended rule grants a power

Rule 151(iii), as amended on 8 May 2026, says a procuring entity may debar for the specified integrity breach or qualifying wage or social-security default. Paragraph 5(b) of the companion guidelines says firms shall be debarred upon the same determinations. Rule 151(iv) retains the reasonable opportunity to respond. Read together, the guidance instructs procuring entities how to exercise the rule’s power. The different wording matters if a buyer records a qualifying breach after process and chooses a lesser measure. [Amended Rule 151(iii)](https://doe.gov.in/files/circulars_document/OM_262026i_08052026.pdf#page=2) · [Reasonable opportunity, Rule 151(iv)](https://doe.gov.in/files/circulars_document/OM_262026i_08052026.pdf#page=3) · [Companion guideline, paragraph 5(b)](https://doe.gov.in/files/circulars_document/OM_262026ii_08052026.pdf#page=1)

**Lean.** `the_rule_power_and_the_guideline_direction_differ_on_declining_a_local_order` applies a discretionary rule and a mandatory direction to the same assumed breach and opportunity to respond. It checks the treatment of declining an order and the continued hearing requirement. It does not decide how an adjudicator would reconcile the instruments.

### 15. Repeated wage defaults and a government-wide ban are different procedural events

Rule 151(i)(b) uses more than one debarment on qualifying grounds and a requirement for the procuring entity or entities to pay wages or statutory contributions after the contractor’s default. Under amended guideline paragraph 11, GeM refers the case, the Labour Ministry checks grounds and due process, and the Department of Expenditure decides whether to issue the government-wide order. A local order can continue even when the Labour Ministry declines to recommend a wider ban. [Amended Rule 151(i)](https://doe.gov.in/files/circulars_document/OM_262026i_08052026.pdf#page=1) · [Payment and decision conditions](https://doe.gov.in/files/circulars_document/OM_262026i_08052026.pdf#page=2) · [Guideline paragraph 11](https://doe.gov.in/files/circulars_document/OM_262026ii_08052026.pdf#page=2)

**Lean.** `repeated_qualifying_wage_orders_still_need_an_expenditure_decision` checks one and two qualifying prior orders, the payment condition, and the presence or absence of the Department’s decision. It models this specific repeated-default route.

### 16. A contract’s direct-payment trigger can come after statutory wage liability

The May wage instruction says the principal employer shall pay outsourced workers directly if delay is inordinate, under terms to be included in the contract. Section 55(3) of the Occupational Safety, Health and Working Conditions Code makes the principal employer liable for an unpaid or short-paid amount when the contractor misses the prescribed period or pays short. The same instruction acknowledges section 55(3). If a contract waits longer before initiating direct payment, an applicable statutory liability can already have arisen. [Enacted Code, section 55](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content#page=44) · [Wage instruction, paragraphs 2–4](https://doe.gov.in/files/circulars_document/OM_262026_08052026.pdf#page=2) · [Direct payment, paragraph 9](https://doe.gov.in/files/circulars_document/OM_262026_08052026.pdf#page=3)

**Lean.** `the_wage_liability_trigger_can_precede_the_example_contract_direct_payment_date` assumes section 55(3) applies, the prescribed deadline is day 7, the balance remains unpaid on day 8, and the hypothetical contract initiates direct payment on day 15. It checks the order of those triggers, without assigning a legal meaning to “inordinate”.

### 17. The manuals’ integrity reference leads to the remedies provision

The 2025 manuals’ single-ministry guidance points to Rule 175(2) when describing a breach of the integrity code. Rule 175(1) identifies prohibited conduct and required disclosures. Rule 175(2) governs the response after an opportunity to be heard. The May 2026 guideline now refers to Rule 175 as a whole, which supplies both provisions when read together. The older printed address is material when a tender or decision reproduces it as the source for prohibited conduct. [Works Manual, paragraph 8.7.2](https://doe.gov.in/files/manuals_documents/Works_Manual_SE_2025.pdf#page=232) · [Consultancy Manual, paragraph 3.8.2](https://doe.gov.in/files/circulars_document/MfPoCS_2025.pdf#page=76) · [Non-consultancy Manual, paragraph 3.8.2](https://doe.gov.in/files/manuals_documents/MfPoNCS2025.pdf#page=76) · [GFR Rule 175(1)](https://doe.gov.in/files/whats_new_documents/GFRupdatedupto31012026.pdf#page=46) · [Rule 175(2)](https://doe.gov.in/files/whats_new_documents/GFRupdatedupto31012026.pdf#page=47) · [Amended guideline](https://doe.gov.in/files/circulars_document/OM_262026ii_08052026.pdf#page=1)

**Lean.** `the_manual_reference_points_to_the_measures_subrule` checks the printed subrule number against the separate addresses for integrity requirements and responsive measures.

### 18. A ban ending before contract award can still exclude an opened bid

The common debarment provisions require a bidder to be clear both on the opening date and on the contract date. The 2021 guidelines, attached to the May 2026 amendment, give that check and provide for automatic revocation on expiry. The May amendment changes paragraphs 5(b), 5(h) and 11. It leaves the two-date check in place. A single screening at award can miss the earlier exclusion even where the ban has expired. [Amendment scope](https://doe.gov.in/files/circulars_document/OM_262026ii_08052026.pdf#page=1) · [Attached 2021 guidelines, revocation and common conditions](https://doe.gov.in/files/circulars_document/OM_262026ii_08052026.pdf#page=8)

**Lean.** `a_debarment_ending_before_award_can_still_exclude_the_opened_bid` assumes an applicable order active from day 1 until day 20, bid opening on day 10, and award on day 30. It checks why the two-date rule and an award-only screen diverge.

### 19. The mandatory low-bid trigger excludes a bid exactly 30% below estimate

The introductory text of the 9 November 2026 memorandum describes a threshold of 30% below the estimate. The operative amendments use more than 30% for compulsory examination and written clarification in all four manuals. At exactly 30% a procuring entity can still seek clarification if the circumstances raise material concern. The threshold itself never supplies automatic rejection. [November amendment, paragraphs 3–5](https://doe.gov.in/files/circulars_document/OM2222026_09112026.pdf#page=1) · [Amended wording](https://doe.gov.in/files/circulars_document/OM2222026_09112026.pdf#page=2) · [Application to all four manuals](https://doe.gov.in/files/circulars_document/OM2222026_09112026.pdf#page=3)

**Lean.** `exactly_thirty_percent_below_the_estimate_is_outside_mandatory_low_bid_review` uses integer prices, an estimate of 10,000, and bids of 7,000 and 6,999. It checks only the mandatory numerical trigger.

## Allocation rounding and complaint fees

### 20. Rounding both MSE allotments up exceeds the example’s 25% pool

The MSE order caps this price preference at 25% of tendered value after the 2018 substitution. The Goods Manual’s example starts with 25 of 100 identical units for two MSE bidders who both match the winning price. It rounds both shares of 12.5 up to 13, awards the MSEs 26 units in total, and gives the lowest bidder 74. At the same matching price this exceeds the stated cap by one unit. [MSE order, paragraph 6](https://dcmsme.gov.in/notification.pdf#page=18) · [2018 amendment](https://egazette.gov.in/WriteReadData/2018/192790.pdf#page=2) · [Goods Manual, worked distribution D-1](https://doe.gov.in/files/circulars_document/Manual_Goods_2024.pdf#page=342)

**Lean.** `rounding_both_mse_shares_up_exceeds_the_published_example_pool` derives the 25-unit pool, rounds each of the two equal shares as printed, and checks the resulting 26 and 74 unit allotments.

### 21. Telecom local-content complaints carry a ₹2 lakh minimum filing cost

The general Make in India order lets nodal ministries prescribe complaint fees. The Department of Telecommunications requires an advance payment of the greater of ₹2 lakh or 1% of the value of covered locally supplied products, services or works, capped at ₹5 lakh. It forfeits the fee when the complaint is found incorrect and returns it without interest if the complaint is upheld in whole or part. Where the notified procedure applies, its floor can make filing costly even for a relatively small procurement. [Make in India order, paragraph 9(f)](https://www.dpiit.gov.in/static/uploads/2025/07/458478309ccf301ceb58f63d02646f42.pdf#page=6) · [Telecom Gazette, paragraph 8](https://egazette.gov.in/WriteReadData/2024/258138.pdf#page=14)

**Lean.** `telecom_local_content_complaints_have_a_floor_and_a_cap` computes the fee for covered values of ₹5 lakh, ₹3 crore and ₹6 crore. It assumes the notification applies to the complaint and that these are the relevant locally supplied values.

## Coverage and replay

The [manifest](data/public-procurement-and-remedies/sources.csv) pins 24 sources, including 82 selected PDF pages. The [checklist](data/public-procurement-and-remedies/source-checklist.csv) locates 59 searchable anchors. The [numbered provisions](data/public-procurement-and-remedies/numbered-units.csv) and [visual observations](data/public-procurement-and-remedies/manual-evidence.csv) index 29 provisions and record 18 observations from inspected pages. The June 2026 Works corrigendum, the July price-index direction and the April force-majeure instruction were checked for later changes to the selected provisions. [Works amendment](https://doe.gov.in/files/circulars_document/OM392026_18062026.pdf) · [Price-index direction](https://doe.gov.in/files/circulars_document/OM152026_13072026.pdf) · [Force-majeure instruction](https://doe.gov.in/files/circulars_document/OM132026_29042026.pdf)

The [corpus screen](data/public-procurement-and-remedies/corpus-coverage.csv) uses the same 96,813 pinned records as the preceding targeted passes. The [441 term matches across 270 documents](data/public-procurement-and-remedies/corpus-mentions.csv) are leads for source review. See the [nationwide audit](EXPANDED-AUDIT.md) for the wider pinned dataset and detector results.

Use the [paginated extractor](tools/extract_paginated_pdf_text.swift) to save text beside the source PDFs. Run the replay against the pinned revisions in the [audit index](README.md).

```sh
# From India Law
python3 vulnerabilities/tools/scan_public_procurement_and_remedies.py \
  /path/to/pinned-india-law /path/to/procurement-audit-sources \
  vulnerabilities/data/public-procurement-and-remedies /tmp/procurement-audit-replay

# From global-law/lean-proofs, with Lean 4.35.0
lake env lean -DwarningAsError=true \
  /path/to/india-law/vulnerabilities/lean/IndiaPublicProcurementAndRemedies.lean
```
