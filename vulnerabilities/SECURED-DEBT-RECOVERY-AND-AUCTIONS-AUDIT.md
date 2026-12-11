# Secured-debt recovery and auctions

This pass traces enforcement under the Securitisation and Reconstruction of Financial Assets and Enforcement of Security Interest Act, 2002 (SARFAESI), the Security Interest (Enforcement) Rules, and the Recovery of Debts and Bankruptcy Act, 1993 (RDB Act). It checks notices, possession, auctions, redemption and tribunal routes against amendments and Supreme Court decisions through 9 December 2026. The Global Law checks look for competing deadlines, stale cross-references, and differences between the text of a rule and the event it regulates. The pinned nationwide scan locates candidate instruments and references. [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Source manifest](data/secured-debt-recovery-and-auctions/sources.csv)

The Lean proofs check consequences of the stated source premises. Each entry identifies the events or facts assumed in its model. [Lean module](lean/IndiaSecuredDebtRecoveryAndAuctions.lean)

## Demand, possession and access to the tribunal

### 1. The sixty-day demand period and the notice contents are independent requirements

Section 13(2) requires a written demand and allows sixty days from the date of notice before the specified enforcement measures can follow non-payment. Section 13(3) requires the notice to identify the amount and the secured assets intended to be enforced. A timer that starts at default or ignores missing details can give a misleading enforcement status. [SARFAESI Act, sections 13(2)–(4)](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=17)

**Lean.** `the_written_demand_and_sixty_day_period_are_separate_enforcement_inputs` assumes the demand remains unpaid. It checks cases before and after the period and separately tests a notice that omits the asset details.

### 2. The debt-securities proviso qualifies the usual classification condition

Ordinary section 13(2) enforcement refers to classification as a non-performing asset. The 2016 proviso disapplies that classification requirement for a borrower who raised funds by issuing debt securities. It allows the debenture trustee to enforce upon default under the stated conditions. A system using one classification gate for every covered secured debt can miss the exception. [SARFAESI Act, section 13(2) proviso](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=17) · [2016 amending Act](https://dtf.in/wp-content/files/The_Enforcement_of_Security_Interest_and_Recovery_of_Debts_Laws_and_Miscellaneous_Provisions_Amendment_Act_2016.pdf)

**Lean.** `the_debt_securities_proviso_removes_the_npa_classification_gate_for_its_own_case` fixes a qualifying default and compares ordinary and debt-securities cases with different classification status.

### 3. The 2013 amendment changed the response deadline for rejected objections

Section 13(3A) requires reasons for rejecting a representation or objection. Act 1 of 2013 replaced the earlier one-week period with fifteen days from receipt. Starting the clock on the demand-notice date answers a different question from when the creditor received the response. [SARFAESI Act, section 13(3A) and amendment note](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=17)

**Lean.** `the_2013_substitution_changed_the_rejection_reasons_deadline_from_one_week` checks a hypothetical reply twelve days after receipt against both printed periods.

### 4. Rejection of a representation does not itself trigger section 17

Section 13(3A)'s proviso and the Explanation in section 17(1) distinguish reasons for rejection or a proposed next action from a measure actually taken under section 13(4). Treating rejection as the appealable measure can send a filing down the wrong procedural route. [SARFAESI Act, section 13(3A)](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=17) · [Section 17 Explanation](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=23)

**Lean.** `a_reply_rejecting_an_objection_alone_does_not_supply_a_section17_measure` checks the modeled trigger for a rejection alone and for a qualifying enforcement measure.

### 5. Consortium agreement is measured by debt value at the record date

Section 13(9) uses at least sixty percent in value of the amount outstanding on the record date. The 2013 amendment reduced the former three-fourths threshold. The 2016 text added the Insolvency and Bankruptcy Code qualification. Simply counting creditor signatures ignores the allocation of outstanding value. [SARFAESI Act, section 13(9) and amendment notes](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=19)

**Lean.** `the_sixty_percent_consortium_threshold_uses_outstanding_value` assumes the same record date and compares support representing 60 and 59 out of 100 units of debt.

### 6. Central Registry registration supplies an independent enforcement condition

Section 26D conditions enforcement under Chapter III on registration of the security interest with the Central Registry. Evidence of the underlying mortgage, default and demand notice does not establish that separate registration condition. [SARFAESI Act, section 26D](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=31)

**Lean.** `section26d_requires_registration_for_enforcement_under_the_act` assumes Chapter III enforcement is invoked and compares a registered and an unregistered security interest under that condition.

### 7. Registered-creditor priority is qualified during insolvency or bankruptcy proceedings

Section 26E states a priority after registration. Its Explanation subjects that priority to the Insolvency and Bankruptcy Code where proceedings concerning the secured assets are pending. A priority table that records registration but has no proceeding-status field can omit the statutory qualification. [SARFAESI Act, section 26E and Explanation](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=31)

**Lean.** `during_pending_insolvency_the_section26e_priority_must_account_for_the_code` checks when the ordinary registered-priority model applies. It leaves priority within an actual insolvency proceeding to the applicable law and case record.

### 8. The two section 31 monetary exclusions use different amounts and boundaries

Section 31(h) excludes a security interest securing a financial asset not exceeding one lakh rupees. Section 31(j) separately excludes cases where the amount due is less than twenty percent of principal and interest. Using the outstanding balance as the amount for both clauses or treating the twenty-percent boundary as inclusive produces a different result. [SARFAESI Act, section 31(h) and (j)](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=34)

**Lean.** `the_two_section31_monetary_exclusions_use_different_bases_and_boundary_rules` checks one lakh and one rupee above it, and compares 19 and 20 percent of assumed principal and interest.

### 9. The possession-assistance affidavit covers procedural steps as well as default

The first proviso to section 14(1) requires an affidavit by the authorised officer. Its declarations include service and expiry of the sixty-day notice, consideration of objections and compliance with the Act and rules. A request that supplies the account status and amount alone leaves procedural declarations outstanding. [SARFAESI Act, section 14(1), first proviso](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=21)

**Lean.** `an_assistance_application_needs_more_than_an_assertion_of_default` checks three of the specified procedural declarations and shows what is missing if consideration of objections is absent.

### 10. The Magistrate's thirty- and sixty-day periods do not automatically void delayed action

Section 14 states an ordinary thirty-day period and a reasoned extension limited to an aggregate of sixty days. The Supreme Court in *C. Bright* held the time limit directory and explained that it does not make the Magistrate lose jurisdiction upon expiry. A backlog system can flag missed periods without automatically marking the application void. [SARFAESI Act, section 14(1)](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=21) · [C. Bright judgment](https://api.sci.gov.in/supremecourt/2019/46087/46087_2019_35_1501_24580_Judgement_05-Nov-2020.pdf#page=13)

**Lean.** `the_section14_time_limits_survive_without_making_late_action_void_by_itself` checks the two statutory periods and the stated consequence of delay alone under the holding.

### 11. A qualifying possession notice can be challenged before physical dispossession

In *Hindon Forge*, the Supreme Court held that a Rule 8 possession measure can support an application under section 17(1) before actual physical possession is taken. Waiting for physical dispossession in every case can overlook an earlier challengeable measure and its deadline. [Hindon Forge judgment, concluding discussion](https://api.sci.gov.in/supremecourt/2018/7145/7145_2018_Judgement_01-Nov-2018.pdf#page=69)

**Lean.** `a_rule8_possession_measure_can_be_challenged_before_physical_dispossession` compares cases with and without a qualifying Rule 8 measure while physical control is absent in both.

### 12. Section 17 offers three alternative territorial links

Section 17(1A) permits filing within the local limits where any part of the cause arose, where the secured asset is located, or where the relevant bank or financial institution account is maintained. A jurisdiction rule keyed only to the property can reject a link separately recognised by statute. [SARFAESI Act, section 17(1A)](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=23)

**Lean.** `the_section17_venue_clause_provides_three_alternative_territorial_links` assumes the other filing requirements are met. It tests each link alone and a case where none exists.

### 13. An invalid measure and an order restoring possession are distinct findings

Amended section 17(3) allows the tribunal to invalidate the measure and, where required, restore possession or management to the borrower or other qualifying applicant. It also authorises appropriate directions. Treating a finding of invalidity as a complete record of the consequential remedy can omit what the tribunal actually ordered. [SARFAESI Act, section 17(3)](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=23)

**Lean.** `invalidating_an_enforcement_measure_and_ordering_restoration_have_distinct_inputs` assumes a proper applicant and invalid measure. It compares cases with and without a finding that restoration is required.

### 14. Delayed tribunal disposal has a distinct direction procedure

Section 17(5) calls for disposal within sixty days and permits reasoned extension up to total pendency of four months. Section 17(6) separately allows a party to ask the Appellate Tribunal to direct expeditious disposal when the application remains pending beyond four months. This request addresses delay in a pending proceeding. [SARFAESI Act, sections 17(5)–(6)](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=24)

**Lean.** `continued_pendency_past_the_four_month_period_opens_a_direction_application` checks the two time periods and tests the condition of continued pendency after the outer period.

### 15. The original application and the appellate filing have different starting events

Section 17 uses forty-five days from the challenged measure. Section 18 gives thirty days from receipt of the tribunal's order to prefer the appeal. Keying both periods to the underlying enforcement date or the order date can alter which filings appear timely. [SARFAESI Act, section 17(1)](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=23) · [Section 18(1)](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=25)

**Lean.** `measuring_the_application_and_appeal_from_the_same_event_can_misstate_both_deadlines` assumes distinct measure, order and receipt days. It compares the filing results from the stipulated events.

### 16. The two appeal pre-deposit rules use different debt bases

SARFAESI section 18 uses fifty percent of the amount claimed or determined, whichever is less, for the borrower. RDB section 21 uses the amount determined under section 19 for the debtor's appeal. Both provide for written reasons to reduce the amount to no less than twenty-five percent of the applicable base. Reusing one pre-deposit calculator can apply the wrong amount. [SARFAESI Act, section 18](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=25) · [RDB Act, section 21](https://indiacode.gov.in/server/api/core/bitstreams/fa7a05f7-acd6-444b-8356-e9103fa46b36/content#page=17)

**Lean.** `the_sarfaesi_and_rdb_appeal_predeposit_formulas_use_different_debt_bases` checks examples with claimed and determined amounts of 100 and 140. It verifies the bases, before applying any tribunal-authorised reduction.

### 17. An RDB consent order has a distinct appeal exclusion

RDB section 20(1) gives an ordinary aggrieved-person appeal, but section 20(2) excludes orders made with the parties' consent. Section 20(3) separately provides a filing period and possible condonation for sufficient cause. Condonation of lateness does not supply an appeal where the consent-order exclusion applies. [RDB Act, section 20](https://indiacode.gov.in/server/api/core/bitstreams/fa7a05f7-acd6-444b-8356-e9103fa46b36/content#page=17)

**Lean.** `the_rdb_consent_order_exclusion_limits_the_general_right_of_appeal` holds aggrievement fixed and compares an ordinary order and a consent order for this route.

### 18. The caveat provision still names two omitted territorial routes

The consolidated text of section 18C still refers to sections 17A and 18B. The same consolidation marks those special routes omitted under the Jammu and Kashmir and Ladakh adaptation orders. An index built only from the caveat's identifiers can resurrect the omitted special routes in the adapted territories. [SARFAESI Act, sections 17A, 18B and 18C](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=24) · [Caveat text](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=25) · [Ladakh adaptation Gazette](https://egazette.gov.in/WriteReadData/2020/222695.pdf)

**Lean.** `the_caveat_text_still_names_the_two_routes_omitted_in_the_adapted_territories` checks the intersection of the references and territorial omissions. It concerns those two printed routes and leaves ordinary tribunal remedies intact.

### 19. A sale rule still points to the old Jammu and Kashmir property Act

The Rule 8(5) proviso reproduced by the Supreme Court names the Jammu and Kashmir Transfer of Property Act, Samvat 1977. The Fifth Schedule to the 2019 Reorganisation Act put Act XLII of that year in both Table 2 for continued application with changes and Table 3 for repeal. The October 2019 Removal of Difficulties Order expressly deleted the Table 2 entry. A sale checklist that looks up only the Rule 8(5) reference can therefore miss the repeal and its territorial savings. [Rule 8(5) as reproduced in Rajendran](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=30) · [Reorganisation Act, Table 2](https://egazette.gov.in/WriteReadData/2019/210407.pdf#page=42) · [Table 3](https://egazette.gov.in/WriteReadData/2019/210407.pdf#page=48) · [Removal of Difficulties Order, clause 2(19)](https://egazette.gov.in/WriteReadData/2019/213522.pdf)

**Lean.** `the_territorial_rule_reference_survives_the_removal_of_the_old_property_act_retention_entry` connects the reproduced rule reference, the two original entries and the subsequent deletion. It does not determine the current substantive property restrictions on a particular sale.

## Sale notices, redemption and auction payments

### 20. Possession publication and sale notice serve different functions

Rule 8(2) provides for publication of the possession notice within seven days of taking possession. Rule 8(6) separately serves a sale notice, and Rule 9(1) gives the first-sale waiting period. A file containing the possession advertisement alone does not establish the later sale notice steps. [Hindon Forge, Rule 8(2) as quoted](https://api.sci.gov.in/supremecourt/2018/7145/7145_2018_Judgement_01-Nov-2018.pdf#page=32) · [Rajendran, Rules 8 and 9](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=30)

**Lean.** `the_possession_publication_clock_does_not_replace_the_first_sale_notice_clock` checks the two periods under their stated events.

### 21. The reserve-price process calls for an approved valuation and consultation

Rule 8(5) asks the authorised officer to obtain a valuation from an approved valuer and fix the reserve price in consultation with the secured creditor. A valuation report and the reserve decision are distinct records. [Rajendran, Rule 8(5) as reproduced](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=30)

**Lean.** `the_sale_reserve_process_needs_a_valuation_and_creditor_consultation` assumes an immovable secured asset to be sold and checks both preparation conditions.

### 22. Rajendran reads service and publication as parts of one composite notice

The Court explained that the required form of giving notice changes with the mode of sale. Service and newspaper publication can occur on the same day as parts of a single notice, with affixation and uploading as required. Counting two separate notices and imposing a new thirty-day interval between them misreads the combined provisions. [Rajendran, paragraphs 157–163](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=118) · [Court's summary](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=126)

**Lean.** `simultaneous_service_and_publication_can_form_part_of_one_composite_notice` assumes simultaneous service and publication in a mode requiring them. It verifies that other applicable notice steps still have to be satisfied.

### 23. The first-sale gap runs from the latest applicable notice step

Rajendran measures the first-sale thirty-day gap against the latest applicable service, affixation or publication event. An application that picks the earliest timestamp can approve a sale date prematurely. [Rajendran, paragraphs 161–162 and summary](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=119) · [Timing summary](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=126)

**Lean.** `the_first_public_sale_gap_is_measured_from_the_latest_applicable_notice_step` stipulates all other notice requirements are satisfied by the latest of the three named events. It compares two hypothetical sale dates.

### 24. A repeated sale following a failed attempt has a separate fifteen-day floor

The proviso to Rule 9(1) uses not less than fifteen days for a subsequent sale when an earlier attempt failed and the sale must be conducted again. The officer still has to serve, affix and publish the later notice as applicable. Using the later-sale period for a first sale ignores the eligibility condition. [Rajendran, Rule 9(1) and proviso](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=32)

**Lean.** `a_subsequent_sale_after_a_failed_attempt_has_its_own_fifteen_day_minimum` checks the two periods under the assumed prior-attempt facts.

### 25. Private treaty retains written terms even without the newspaper route

The Rule 8(6) newspaper proviso addresses public tender and auction. Rule 8(8) separately requires written terms for non-public modes. Rajendran explains that the absence of newspaper publication for private treaty or quotations does not remove other notice obligations. [Rajendran, Rule 8(6)–(8)](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=31) · [Court's private-sale analysis](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=127)

**Lean.** `a_private_sale_does_not_use_the_public_newspaper_route_but_keeps_written_terms` assumes a sale under a qualifying non-public mode and tests the written-terms requirement separately.

### 26. The 2018 public notice form relies on a separate detailed website disclosure

The 2018 amendment prescribed Appendix IV-A for the public notice and substituted Rule 8(7) to require upload of detailed sale terms. That disclosure includes known encumbrances and the reserve price. A file with the short newspaper advertisement alone omits a different statutory disclosure and its evidence. [2018 Amendment Rules, rule 3 and Appendix IV-A](https://abcaus.in/wp-content/uploads/2018/10/amendment.pdf#page=2) · [Court's reproduction of the detailed disclosure](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=31)

**Lean.** `a_short_sale_advertisement_does_not_supply_the_detailed_website_disclosures` holds the advertisement present and compares cases with and without the website record.

### 27. The amended redemption wording uses a different cutoff event from the old text

The former section 13(8) referred to the date fixed for sale or transfer. The 2016 amendment refers to the date of publication of notice for the specified mode. *Celir* discussed the change, and *Rajendran* later analysed what counts as valid publication. Recording only a generic auction date can obscure which test is being applied. [Celir v. Bafna Motors judgment](https://api.sci.gov.in/supremecourt/2023/34154/34154_2023_1_1501_47088_Judgement_21-Sep-2023.pdf) · [Amended section 13(8)](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=18) · [Rajendran, publication discussion](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=127)

**Lean.** `moving_the_redemption_cutoff_from_the_sale_date_can_change_the_result_for_the_same_tender` compares a hypothetical full tender against two stipulated cutoff dates. It does not decide which enactment applies to a real loan or tender.

### 28. Rajendran used the enforcement chronology instead of the loan date alone

The borrower in Rajendran argued for the earlier redemption law because the loans predated the 2016 change. The Court rejected the loan date as the controlling event in the case and analysed when enforcement proceedings for the disputed sale were undertaken. An original finance date alone cannot settle the statutory version. [Rajendran, paragraphs 179–193](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=131) · [Consolidated amendment note](https://www.indiacode.nic.in/bitstream/123456789/2006/1/A2002-54.pdf#page=18)

**Lean.** `an_earlier_loan_date_does_not_determine_the_rule_for_a_later_enforcement_event` assumes clearly early and late enforcement dates separated by the 1 September 2016 commencement. It avoids deciding a mixed case spanning that date.

### 29. Rajendran's valid-publication analysis depends on completion of the required process

Rajendran construed section 13(8)'s publication language against the composite notice and, in its analysis of the first-sale process, used expiry of the Rule 9(1) period after giving notice in the required manner. The Court expressly called out the difference between the Act and rules where certain modes do not use a newspaper. A timestamp for the first advertisement alone can therefore select an earlier event than the Court's analysis. [Rajendran, paragraphs 170–178](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=127) · [Paragraphs 177–178](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=130)

**Lean.** `the_rajendran_publication_analysis_can_place_redemption_after_the_first_advertisement` assumes a first public sale and timely other steps by the latest notice event. It compares an illustrative full tender under the bare-advertisement date and the modeled valid-publication date.

### 30. A below-reserve sale calls for a separate consent record

Rule 9(2) ordinarily bars confirmation below reserve. Its further proviso permits the authorised officer to effect sale at the relevant price if the stated circumstances apply and both the borrower and secured creditor consent. A highest-bid record alone does not supply those consents. [Rajendran, Rule 9(2)](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=32)

**Lean.** `the_below_reserve_confirmation_proviso_requires_both_consents` stipulates a price below reserve and assumes the other circumstances for considering the proviso. It checks the two consent fields independently.

### 31. The initial quarter-price deposit includes earnest money

Current Rule 9(3) makes the initial 25 percent inclusive of earnest money and requires payment on the same day or by the next working day, as applicable. A system that subtracts the cash previously held from the security record can wrongly demand or record a second deposit for that component. [Rajendran, Rule 9(3)](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=32)

**Lean.** `the_twenty_five_percent_initial_deposit_includes_the_earnest_money` uses an assumed price of 100 and a credited earnest deposit of 10. It checks whether a further 15 completes the amount requirement.

### 32. The balance period starts at confirmation and an extension has its own conditions

Current Rule 9(4) uses fifteen days from confirmation and permits an agreed written extension within the three-month cap. The date of bidding alone does not establish the balance deadline. A file that merely records late acceptance omits the distinct writing issue. [Rajendran, Rule 9(4) as quoted](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=32) · [Shanmugavelu, applicable sale rules](https://api.sci.gov.in/supremecourt/2022/6789/6789_2022_1_1501_49985_Judgement_02-Feb-2024.pdf)

**Lean.** `the_balance_clock_starts_at_confirmation_and_the_current_extension_needs_writing_and_a_cap` assumes different bid and confirmation dates. It tests payment timing, writing and the outer extension limit separately.

### 33. Statutory forfeiture under Rule 9(5) is separate from a later sale's loss

*Shanmugavelu* treats forfeiture after the specified default as a statutory consequence and rejects treating it as ordinary damages under sections 73 and 74 of the Contract Act. The Court addresses exceptional equitable relief separately. A workflow that asks only whether a resale produced a loss omits the rule's actual trigger. [Shanmugavelu judgment, forfeiture analysis and conclusion](https://api.sci.gov.in/supremecourt/2022/6789/6789_2022_1_1501_49985_Judgement_02-Feb-2024.pdf#page=75)

**Lean.** `statutory_forfeiture_under_rule9_does_not_turn_on_a_later_sale_loss` assumes a valid sale and the stipulated payment default. It checks that a later loss does not change the modeled statutory consequence. A separately ordered exception is outside this calculation.

### 34. Issuing a sale certificate depends on confirmation and compliant payment

Rule 9(6) requires confirmation by the secured creditor and compliance with the payment terms before the authorised officer issues the sale certificate. Recording the winning bid or the confirmation alone is incomplete evidence of those conditions. [Rajendran, Rule 9(6)](https://api.sci.gov.in/supremecourt/2023/20228/20228_2023_8_1501_64472_Judgement_22-Sep-2025.pdf#page=33)

**Lean.** `a_highest_bid_or_confirmation_alone_cannot_supply_the_certification_conditions` tests confirmation and payment compliance independently.

### 35. In Vasumathi the 2010 balance payment fell outside the recorded period

The 2026 judgment applied the rules in force for the 2010 sale. The confirmed deadline was 26 March and the balance was paid on 31 March. The Court found no compliant written extension and set the sale aside. A later statutory extension cap is a separate question from what was required at the time. [Vasumathi judgment, paragraphs 28–37](https://api.sci.gov.in/supremecourt/2020/22701/22701_2020_7_1504_71830_Judgement_09-Jun-2026.pdf#page=15)

**Lean.** `the_vasumathi_balance_record_is_late_and_lacks_the_written_extension` compares the two dates and the Court's finding about the writing. It concerns the case's stated facts.

### 36. Vasumathi decided auction validity and left the limitation question open

The Court set aside the auction on the payment issue and expressly left the first issue, concerning limitation, open. A headnote or system that treats all issues listed in the judgment as answered can turn an unresolved question into a precedent. [Vasumathi judgment, paragraphs 40–50](https://api.sci.gov.in/supremecourt/2020/22701/22701_2020_7_1504_71830_Judgement_09-Jun-2026.pdf#page=22)

**Lean.** `the_vasumathi_sale_ruling_does_not_settle_the_condonation_question` checks the actual disposition and the Court's express reservation of the limitation question.

### 37. Vasumathi separately directed bidder restitution and conditional restoration

The Court directed refund to the auction purchaser with interest and separately gave the borrower-side appellant a one-time opportunity to redeem and obtain restoration after payment. Treating the order setting the auction aside as an unconditional restoration order would miss the distinct obligations. [Vasumathi judgment, paragraphs 42–46](https://api.sci.gov.in/supremecourt/2020/22701/22701_2020_7_1504_71830_Judgement_09-Jun-2026.pdf#page=20)

**Lean.** `the_vasumathi_order_separates_bidder_restitution_from_conditional_restoration` represents the two directions separately. It checks the recipients and conditions as stated in this disposition.

### 38. The April 2026 ruling examines finality in light of the operative restraints and missing steps

In *E. Muthurathinasabathy*, the Court reviewed the precise interim orders, the timing of confirmation and payment, and the fact that no sale certificate had issued. It declined to treat the auction as irreversibly completed on those facts. A record of the bid or even a purported confirmation cannot replace the case-specific enquiry into which steps lawfully took effect. [E. Muthurathinasabathy judgment, paragraphs 19–32](https://www.livelaw.in/pdf_upload/2026/04/02/1776820232026-04-01-665095-665224.pdf) · [Official Supreme Court disposition record](https://api.sci.gov.in/supremecourt/2023/17768/17768_2023_8_1501_69623_Order_01-Apr-2026.pdf)

**Lean.** `the_april_2026_decision_tests_finality_in_light_of_the_missing_sale_steps` compares completed valid steps with cases missing either of two stages. It describes the reviewed facts and assumes whatever separate statutory conditions the case requires.

## Tribunal administration and competing recovery claims

### 39. The RDB jurisdiction notice uses a twenty-lakh boundary

S.O. 4312(E) changes the notified amount in the RDB Act, and the Department of Financial Services confirms the move from ten to twenty lakh. The RDB jurisdiction threshold concerns recovery under that Act. The SARFAESI eligibility exclusions and application against measures use their own provisions. [RDB jurisdiction notification, 6 September 2018](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_2_33_00045_199351_1524048948493&filename=Notification_dated_06.09.2018_sw.pdf&type=notification#page=2) · [Department of Financial Services annual report](https://financialservices.gov.in/sites/default/files/2026-01/Annual-Report-2024-25.pdf#page=11)

**Lean.** `the_rdb_notified_minimum_includes_twenty_lakh_and_excludes_nineteen` assumes an ordinary RDB recovery claim. It checks the inclusion of the exact notified minimum.

### 40. The current e-filing rule does not use the earlier hundred-crore threshold

The 2021 amendment made e-filing mandatory at one hundred crore and above. The 2023 amendment required applicants' e-filings generally, and the substituted 2025 Rule 4 directs prescribed applicant pleadings under both the RDB and SARFAESI Acts through e-DRT. Retaining the older monetary field as the trigger would misroute later filings. [2021 amendment Gazette](https://abcaus.in/wp-content/uploads/2021/07/debt-recovery-e-filing.pdf) · [Reproduction of 2023 amendment](https://taxguru.in/corporate-law/drts-drats-e-filing-of-pleadings-applicants-mandatory.html) · [2025 substitution Gazette](https://egazette.gov.in/WriteReadData/2025/264070.pdf#page=2)

**Lean.** `the_earlier_hundred_crore_e_filing_trigger_is_absent_from_the_substituted_2025_rule` compares the former monetary cutoff with the current condition for prescribed applicant pleadings. It assumes the later filing falls under one of the named Acts.

### 41. The 2024 additional DRAT assignment identifies a limited case list

S.O. 1058(E) authorises the Mumbai Chairperson to act for DRAT Delhi for listed appeals and connected proceedings. It retains that officer's Mumbai role. A tribunal directory that applies the assignment to every Delhi appeal would extend this instrument beyond its wording. [March 2024 Gazette, S.O. 1058(E)](https://egazette.gov.in/WriteReadData/2024/252598.pdf#page=2)

**Lean.** `the_2024_additional_drat_assignment_is_tied_to_listed_matters` compares a listed appeal or connected proceeding with an unrelated appeal under this delegation.

### 42. The November 2026 SARFAESI–MPID priority question was referred to a larger bench

In *State Bank of India v. State of Maharashtra* the Court considered the earlier *National Spot Exchange* decision and referred questions about section 26E, deposits and the relationship between SARFAESI and the Maharashtra Protection of Interest of Depositors Act to an appropriate larger bench. The reasons for referral do not constitute a final larger-bench answer on priority. [National Spot Exchange, May 2025](https://api.sci.gov.in/supremecourt/2019/27021/27021_2019_8_1501_61936_Judgement_15-May-2025.pdf#page=68) · [November 2026 reference, paragraphs 128–129](https://api.sci.gov.in/supremecourt/2026/16684/16684_2026_6_1502_76392_Judgement_26-Nov-2026.pdf#page=82)

**Lean.** `the_november_2026_mpid_reference_leaves_the_priority_question_for_a_larger_bench` checks the referral and the absence of a final priority disposition in that order. It leaves any later ruling to its own record.

### 43. The MPID reference stayed a particular payment direction

Paragraph 130 stays the High Court's direction that the specific sum held by the bank be handed over to the competent authority until the larger bench decides. A case tracker that reads the interim stay as a general invalidation of MPID attachment records a materially different result. [November 2026 reference, paragraphs 130–131](https://api.sci.gov.in/supremecourt/2026/16684/16684_2026_6_1502_76392_Judgement_26-Nov-2026.pdf#page=83)

**Lean.** `the_interim_stay_concerns_the_particular_transfer_direction` represents the specific stayed direction and the absence of an order generally invalidating the attachment framework.

## Reproduction and coverage

The nationwide screen reads the pinned 96,813-text inventory. This pass uses selected consolidated laws, Gazette changes and judgments to check procedural events and source relationships. The outcome of an individual case can depend on which legal version applied, the form of sale, proof of service, the contents of interim orders and additional records.

Download the materials in [sources.csv](data/secured-debt-recovery-and-auctions/sources.csv). Extract each PDF's text beside it using physical-page delimiters `--- PDF N ---` starting at one. Layout observations cover source details inspected on the rendered pages. Run the scanner with the pinned corpus, source directory, evidence data directory and output directory.

```sh
python vulnerabilities/tools/scan_secured_debt_recovery_and_auctions.py \
  /path/to/india-corpus /path/to/sources \
  vulnerabilities/data/secured-debt-recovery-and-auctions /path/to/results
```

[Source checks](data/secured-debt-recovery-and-auctions/checked-anchors.csv) · [Numbered provisions](data/secured-debt-recovery-and-auctions/numbered-units.csv) · [Layout evidence](data/secured-debt-recovery-and-auctions/manual-evidence.csv) · [Corpus coverage](data/secured-debt-recovery-and-auctions/corpus-coverage.csv) · [Corpus hits](data/secured-debt-recovery-and-auctions/corpus-mentions.csv)
