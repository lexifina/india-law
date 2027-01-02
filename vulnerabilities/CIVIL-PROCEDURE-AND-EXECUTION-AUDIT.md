# Civil procedure, service and decree execution

This pass compares Act 37 of 2025, the Code of Civil Procedure, the Limitation Act, postal regulations and selected court rules and orders. It follows summons, caveats and injunction papers through service, then tests the separate clocks and remedies in execution and selected commercial suits. The Global Law checks look for changed or obsolete cross-references, incompatible procedures and timelines that use different starting events. [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Source manifest](data/civil-procedure-and-execution/sources.csv)

The Lean entries state their source premises and model the consequences of the stated inputs. Example dates and amounts illustrate particular conditions. The operative outcome of a case can depend on other rules, applicable State or court procedures, an order, and the service and execution record. [Lean proofs](lean/IndiaCivilProcedureAndExecution.lean)

## Postal change, summons and interim orders

### 1. Postal registration changed before the civil-procedure substitutions

The Fourth Amendment Regulations introduced the new value-added registration service for Speed Post on 1 October 2025. Act 37 of 2025 subsequently changed the General Clauses Act and the CPC postal references. Its recorded date of effect is 20 December 2025. A product-change timestamp and a legal wording timestamp select different versions during the intervening period. [Postal regulations, paragraph 1](https://egazette.gov.in/WriteReadData/2025/266429.pdf#page=4) · [Act 37 of 2025, Second Schedule](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=6)

**Lean.** `the_postal_product_change_and_cpc_substitution_have_separate_dates` applies the two dates to an example between them and to the date of the statutory substitution.

### 2. Registration and proof of delivery are separate service attributes

The Post Office Regulations define registration as an addressee-specific Speed Post service. Regulation 136 separately provides for a sender's request for proof of delivery. The CPC amendments specify both attributes for caveat notice, the named postal summons route and the named direct notice of decree payment; the postal option for papers after an ex parte injunction specifies registration. A booking record with the registration add-on alone cannot establish that proof of delivery was requested. [Registration definition](https://egazette.gov.in/WriteReadData/2025/266429.pdf#page=4) · [Postal regulation 136](https://www.indiapost.gov.in/documents/documents/actsandpolicies/PORegulationAct2024.pdf) · [CPC substitutions](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=6)

**Lean.** `the_amended_postal_routes_require_different_service_attributes` assumes an otherwise qualifying Speed Post booking and compares the recorded attributes for those different procedural routes.

### 3. The general postal presumption retains its conditions and its rebuttable timing rule

Section 27 of the General Clauses Act now names speed post with registration. The service rule still requires proper addressing, pre-payment and posting, is subject to a different intention in the enactment, and uses ordinary delivery timing unless the contrary is proved. It supplies a particular evidentiary route rather than changing every rule that specifies additional process. [General Clauses Act, section 27 and its 2025 substitution](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=6)

**Lean.** `the_general_postal_presumption_depends_on_the_booking_and_rebuttal_conditions` tests the result with and without correct addressing, statutory contrary intention and rebutting evidence.

### 4. The caveator, the court and the applicant have different notice duties

Section 148A(2) directs the caveator to serve notice of the caveat by registered Speed Post with proof of delivery. Subsection (3) directs the court to serve notice on the caveator when the anticipated application is filed. Subsection (4) then requires the applicant to furnish the specified papers at the caveator's expense in the stated circumstances. Treating the dispatch by the caveator as the court's later notice misses the distinction. [CPC, section 148A](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=83) · [2025 amendment](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=6)

**Lean.** `serving_the_caveat_and_serving_notice_of_the_application_are_separate_steps` assigns the three duties by actor and checks how the assumed filing and service events activate them.

### 5. A timely application matters to the caveat's ninety-day expiry condition

Section 148A(5) ordinarily limits a caveat to ninety days from the date on which it was lodged, subject to the stated exception where the application was made before expiry. A register that automatically closes all caveats after the same elapsed time can drop a live connection to a timely application. [CPC, section 148A(5)](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=83)

**Lean.** `a_timely_application_changes_the_ninety_day_caveat_expiry_result` checks the modeled expiry after ninety days with no application and with the stated exception satisfied.

### 6. The revised postal option is one of several authorized modes of summons service

The 2025 Act replaces the postal words in Order V rule 9(3) with registered Speed Post with proof of delivery addressed to the defendant or empowered agent. The rule retains approved courier and other transmission methods provided for in the relevant rules. Applicability of a courier or electronic route depends on its own authorization. [Act 37 of 2025, Order V rule 9 substitution](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=6) · [Consolidated rule 9(3)](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=93)

**Lean.** `approved_nonpostal_summons_routes_have_their_own_authorization_conditions` distinguishes the revised postal attributes from approval of a modeled alternative.

### 7. The amendment removed the postal exception to the out-of-jurisdiction shortcut

Order V rule 9(4) disapplies rule 21 when the issuing court directs an authorized rule 9(3) mode for a defendant outside its jurisdiction. The 2025 Schedule removes the former parenthetical exception for registered post acknowledgement due. The outside-jurisdiction fact and the court's direction remain express premises. [Official omission in the Second Schedule](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=6) · [Consolidated sub-rule (4)](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=94)

**Lean.** `the_outside_jurisdiction_shortcut_retains_the_court_direction_condition` compares the former excluded postal route and the amended route with and without a court direction.

### 8. Receipt, qualifying refusal and other delivery failures have different effects

The main text of Order V rule 9(5) requires a declaration of service on the stated signed receipt or the specified refusal evidence. An article returned for another delivery failure supplies different facts. The missing-proof proviso provides a separate route with its own conditions. [CPC, Order V rule 9(5)](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=94)

**Lean.** `the_summons_rule_distinguishes_signed_receipt_refusal_and_other_returns` compares the stated signed and refusal records with a different return, independently of the missing-proof proviso.

### 9. The thirty-day missing-proof proviso is measured from issue of summons

The amended proviso to Order V rule 9(5) specifies a properly addressed and pre-paid summons duly sent with the prescribed service attributes. It allows the declaration in the stated circumstances despite absent proof of delivery within thirty days from issue. The condition is distinct from the date of booking and from a blank tracking entry without the other dispatch facts. [2025 substituted words](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=6) · [Consolidated proviso](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=94)

**Lean.** `the_missing_delivery_proof_clock_runs_from_summons_issue` uses separate dates for issue and dispatch and tests the elapsed period along with the required dispatch conditions.

### 10. Substituted service depends on a court finding and the selected mode

Order V rule 20 requires that the court be satisfied on the stated grounds before ordering substituted service. Where it orders newspaper publication, the paper must be a daily circulating in the specified locality. Choosing an advertisement without the required order or using a location-insensitive circulation check answers a different question from whether the substituted route complies. [CPC, Order V rule 20](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=95)

**Lean.** `the_newspaper_substituted_service_route_requires_both_authority_and_local_circulation` compares the court-order and local-circulation inputs for that specific route.

### 11. Substituted service has a different role in the limitation rule for an ex parte decree

Order V rule 20(2) gives ordered substituted service the effect of personal service for that rule. Article 123 of the Limitation Act says substituted service under rule 20 is not deemed due service for that Article. In the Article 123 case where summons was not duly served, the thirty days run from knowledge of the decree. Applying the order's general service effect without the Article's express qualification can pick the wrong start. [CPC, Order V rule 20(2)](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=95) · [Limitation Act, Article 123](https://indiacode.gov.in/server/api/core/bitstreams/af37573a-01d1-4093-9b71-289aa4a19a82/content#page=25)

**Lean.** `substituted_service_can_satisfy_the_service_rule_and_still_use_the_knowledge_date` compares the effect of the same service facts under the two expressly different rules.

### 12. An irregularity alone does not overcome actual notice and sufficient time

The second proviso to Order IX rule 13 prevents setting aside an ex parte decree merely because service was irregular if the defendant had notice of the hearing date and sufficient time to appear and answer. Both facts matter. The proviso addresses the irregularity ground and leaves the separate statutory grounds to their own tests. [CPC, Order IX rule 13](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=111)

**Lean.** `the_irregular_service_proviso_requires_both_notice_and_sufficient_time` assumes an irregularity-only challenge and checks the two required facts separately.

### 13. A disposed appeal and a withdrawn appeal affect the Order IX route differently

Section 96(2) provides for an appeal from an ex parte original decree. The explanation to Order IX rule 13 bars the later application where an appeal from that decree has been disposed of on a ground other than withdrawal. An appeal docket recording the same closed status for both dispositions misses the express exception. [CPC, section 96(2) and Order IX rule 13](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=111)

**Lean.** `withdrawal_and_other_disposal_have_different_effects_on_the_ex_parte_application` models the three appeal states relevant to this explanation.

### 14. Delhi's published commercial summons still illustrates the earlier postal labels

The Delhi High Court's April 2025 commercial summons form prints Speed Post and Regd. AD in its processing fields. Chapter VI's postal and electronic service routes are also quoted in a 2023 Delhi judgment. The December central amendment later spells out the postal combination it uses in Order V rule 9. Reading the earlier local materials as a current statement of the central postal attributes loses that amendment. [Delhi commercial form](https://delhihighcourt.nic.in/files/Notifications%20and%20Practice%20Directions/17787324676805e787b3b2f.pdf#page=1) · [Delhi judgment quoting Chapter VI](https://delhihighcourt.nic.in/app/showFileJudgment/CHS29082023SC1432023_203233.pdf#page=3) · [Central substitution](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=6)

**Lean.** `the_earlier_delhi_summons_labels_do_not_encode_the_amended_central_postal_attributes` compares the printed form labels with a priority set describing the amended central route. It assumes the labels are read literally.

### 15. The Delhi commercial summons cites the wrong Commercial Courts Act provision for the CPC change

The April 2025 form attributes the amendment of Order V rule 1 to section 6 of the Commercial Courts Act. Section 6 defines the jurisdiction of a Commercial Court, while section 16 and the Schedule supply the commercial CPC changes. The form's printed deadline remains stated in its body. [Delhi Annexure E form](https://delhihighcourt.nic.in/files/Notifications%20and%20Practice%20Directions/17787324676805e787b3b2f.pdf#page=1) · [Commercial Courts Act, sections 6 and 16](https://indiacode.gov.in/server/api/core/bitstreams/163af2dc-2f66-4add-a4f0-ff04a66f9555/content#page=11)

**Lean.** `the_delhi_summons_points_to_jurisdiction_instead_of_the_cpc_amendment_provision` compares the form's cited provision with the distinct statutory functions.

### 16. The Delhi form distinguishes receipt, inspection and the start of the written-statement period

On its stated inspection route the commercial summons requires an application within seven days of receipt. It deems service complete upon the specified inspection and then states thirty days for the written statement. The same form states the 120-day outer period from service. Tracking all these deadlines from first arrival of the copy can advance the modeled deadline in the inspection case. [Delhi commercial summons, later page](https://delhihighcourt.nic.in/files/Notifications%20and%20Practice%20Directions/17787324676805e787b3b2f.pdf#page=2)

**Lean.** `the_delhi_inspection_route_uses_receipt_and_completed_service_for_different_clocks` tests a timely inspection application and a later, completed inspection with separate clock starts.

### 17. An ex parte injunction needs reasons and immediate transmission of a defined packet

Order XXXIX rule 3 ordinarily requires notice before the grant. Where delay would defeat the object, its proviso requires stated reasons and immediate delivery or dispatch of the specified papers, including the application, affidavit, plaint and relied-on documents. The 2025 postal words here are registered Speed Post. Mailing only an order or using the attributes of the summons rule as a proxy leaves the actual packet test unexamined. [Order XXXIX rule 3 substitution](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=6) · [Consolidated Rule 3](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=215)

**Lean.** `the_ex_parte_injunction_packet_requires_the_reasons_and_all_named_material` assumes the stated exception applies and checks distinct reasons, dispatch and completeness inputs.

### 18. The dispatch affidavit and the injunction disposal target have unrelated clocks

The affidavit under Order XXXIX rule 3(b) is due on the day of grant or the next day. Rule 3A calls for an endeavour to dispose of the injunction application within thirty days from the date of grant and written reasons if that is not possible. The longer management target does not extend the short affidavit period. [CPC, Order XXXIX rules 3 and 3A](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=215)

**Lean.** `the_dispatch_affidavit_and_injunction_disposal_have_different_deadlines` gives both deadlines the same grant event and compares a filing in each period.

### 19. The officer's affixture return carries a separate enquiry requirement

Order V rules 17 and 19 address a process server's affixture return after the stated circumstances. If the rule 17 return is not verified by the server's affidavit the court must examine the server on oath; if it is verified the court may do so. The court then declares service or orders further service. An affidavit is a predicate for the mandatory examination distinction rather than a stand-alone declaration of service. [CPC, Order V rules 17 and 19](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=95)

**Lean.** `verification_of_the_affixture_return_changes_the_examination_requirement` assumes a rule 17 return and checks the two affidavit states.

## Payment, execution and objections

### 20. Order XXI's postal amendment concerns the separate post-payment notice

Order XXI rule 1(1) lists ways of paying money under a decree. Sub-rule (2) requires notice to the decree-holder for payments under clauses (a) and (c), which may be given through the court or by the specified direct postal method. Act 37 replaces only the postal words in the notice sub-rule. A receipt for dispatch of notice is different from a record of the payment. [Revised notice wording](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=6) · [CPC, Order XXI rule 1](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=153)

**Lean.** `the_payment_and_the_amended_direct_notice_are_distinct_execution_steps` assumes the recorded rule 1(1) category and checks when a notice is separately required and how it may be given.

### 21. Interest cessation follows different events for the specified payment routes

Under rule 1(4), interest on the amount paid under clauses (a) or (c) ceases to run from service of the sub-rule (2) notice. For the out-of-court payment under clause (b), sub-rule (5) uses the date of payment, with the separate proviso dealing with refusal or avoidance. A ledger using the deposit date across all routes can reach a different result. [CPC, Order XXI rule 1(4) and (5)](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=153)

**Lean.** `interest_cessation_depends_on_service_for_the_notified_routes` compares two ordinary routes with a common payment date and a later notice-service date, assuming the special refusal or avoidance proviso does not apply.

### 22. Out-of-court certification is distinct from asserting that payment occurred

Order XXI rule 2 provides for certification and recording of out-of-court payments and adjustments. Where the judgment-debtor invokes the rule, its evidentiary conditions apply, and sub-rule (3) limits recognition of payments or adjustments that were not certified or recorded. Article 125 gives thirty days to apply to record the adjustment or satisfaction from the date of payment or adjustment. [CPC, Order XXI rule 2](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=154) · [Limitation Act, Article 125](https://indiacode.gov.in/server/api/core/bitstreams/af37573a-01d1-4093-9b71-289aa4a19a82/content#page=25)

**Lean.** `the_payment_record_and_its_recording_deadline_are_independent_inputs` takes the recording status and event date as separate premises and checks an asserted but unrecorded payment and both sides of the thirty-day limit.

### 23. Section 47 assigns execution disputes between parties or representatives to the executing court

Questions between the parties or their representatives relating to execution, discharge or satisfaction belong in the executing court. Section 47 also assigns the question of representative status to that court and deems a purchaser at an execution sale a party for the stated purpose. A separate case label does not take such a question outside the allocation. [CPC, section 47](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=52) · [Supreme Court, Danesh Singh](https://api.sci.gov.in/supremecourt/2019/9400/9400_2019_7_1502_66935_Judgement_15-Dec-2025.pdf)

**Lean.** `section47_uses_both_the_participant_and_the_execution_issue` varies whether the case has the stated participants and an execution-related question.

### 24. The existence of an unpaid decree does not by itself supply the arrest predicates

Section 51 requires an opportunity to show cause and a recorded reason within its stated grounds before detention in execution of a money decree. Section 56 separately restricts arrest or detention of a woman in execution of a money decree. A workflow that treats an outstanding balance as the only criterion skips those conditions. [CPC, sections 51 and 56](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=55)

**Lean.** `money_decree_detention_requires_its_procedural_and_status_conditions` assumes the money-decree setting and compares the opportunity, recorded ground and statutory status inputs.

### 25. Salary protection depends on decree type and accumulated attachment

Section 60(1)(i) protects the first thousand rupees and two thirds of the remainder on the ordinary salary route. Clause (ia) provides a different protected fraction for maintenance decrees. The proviso to clause (i) adds a separate effect after a total of twenty-four months of attachment, with specific treatment where attachment was under the same decree. A cap check built solely from a salary figure can miss both differences. [CPC, section 60(1)(i) and (ia)](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=56)

**Lean.** `salary_attachment_limits_depend_on_decree_type_and_repeated_attachment` compares one proposed amount under the ordinary and maintenance caps and tests the same-decree duration limit.

### 26. A reciprocating-territory decree needs a separate satisfaction certificate

For section 44A execution, the certified copy of the qualifying superior court's decree is accompanied by a certificate of the extent of satisfaction or adjustment. The certificate is conclusive for that extent in proceedings under the section. The executing court retains the specified refusal grounds. A certified copy of the decree and the satisfaction certificate serve different functions. [CPC, sections 13 and 44A](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=51)

**Lean.** `the_reciprocating_decree_copy_and_satisfaction_certificate_are_separate_records` assumes the stated reciprocating-territory setting and checks filing completeness when either record is missing.

### 27. The show-cause notice has triggers other than elapsed time

Order XXI rule 22 expressly addresses execution applications made more than two years after decree and specified applications against legal representatives or involving a decree filed under section 44A. Its provisos and sub-rule (2) add exceptions, including the stated court-recorded reasons. A check that tests age alone can overlook other notice triggers. [CPC, Order XXI rule 22](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=158)

**Lean.** `order21_notice_can_be_required_before_the_two_year_trigger` assumes the exceptions are absent and varies age, representative status and the qualifying foreign-decree route.

### 28. An appeal, a stay order and a transferee court's temporary stay are separate facts

Order XLI rule 5 says an appeal does not itself stay execution. It supplies conditions for an appellate stay, including substantial loss, absence of unreasonable delay and security. Order XXI rule 26 separately allows the executing transferee court to stay execution for a reasonable time on sufficient cause so the debtor can seek an order from the appropriate court. [CPC, Order XLI rule 5 and Order XXI rule 26](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=219)

**Lean.** `a_filed_appeal_does_not_supply_a_stay_and_an_actual_order_does` varies appeal status and the existence of a stay within its operative window.

### 29. Possession by removal and delivery subject to occupation follow different rules

Order XXI rule 35 addresses delivery of immovable property and permits removal, if necessary, of a person bound by the decree who refuses to vacate. Rule 36 prescribes a different delivery procedure where a tenant or another entitled occupant is bound neither to relinquish the occupation nor by the decree in the relevant way. A possession warrant needs its own occupant classification. [CPC, Order XXI rules 35 and 36](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=161)

**Lean.** `the_possession_route_depends_on_the_occupants_relation_to_the_decree` compares a bound resisting occupant with a qualifying occupant entitled to remain.

### 30. The six-month attachment clock in injunction execution starts from a different event

Order XXI rule 32(3) allows eventual sale of attached property on its stated conditions when attachment has remained in force for six months. It requires continuing non-obedience and the decree-holder's application. The Supreme Court in Bhudev Mallick reproduces the rule. This is a different statutory clock from the court's six-month management direction for execution petitions. [Bhudev Mallick, rule 32 extract](https://api.sci.gov.in/supremecourt/2020/3767/3767_2020_14_46_58549_Judgement_17-Jan-2025.pdf#page=19) · [Periyammal, paragraph 74](https://api.sci.gov.in/supremecourt/2020/12765/12765_2020_13_1501_59957_Judgement_06-Mar-2025.pdf#page=76)

**Lean.** `injunction_attachment_sale_depends_on_duration_disobedience_and_application` builds the model from elapsed attachment time, continuing non-obedience and the application condition.

### 31. Mandatory and perpetual injunction execution do not share the ordinary twelve-year period

Article 135 provides a three-year period for executing a decree granting a mandatory injunction, measured from its stated event. Article 136 specifies twelve years for the ordinary execution route and a proviso excluding any limitation period for executing a decree granting a perpetual injunction. The character of the decree affects both the duration and the event used. [Limitation Act, Articles 135–136](https://indiacode.gov.in/server/api/core/bitstreams/af37573a-01d1-4093-9b71-289aa4a19a82/content#page=26)

**Lean.** `the_execution_limitation_period_branches_by_the_kind_of_decree` compares the mandatory, ordinary and perpetual categories and uses their distinct duration conditions.

### 32. The general condonation provision expressly excludes Order XXI applications

Section 5 of the Limitation Act allows admitted late appeals or applications on sufficient cause in its stated scope, and excludes applications under provisions of Order XXI of the CPC. The generic condonation check cannot be applied to an Order XXI execution application on the same statutory footing. A specific extension or another applicable rule needs its own basis. [Limitation Act, section 5](https://indiacode.gov.in/server/api/core/bitstreams/af37573a-01d1-4093-9b71-289aa4a19a82/content#page=6)

**Lean.** `section5_excludes_an_order21_application_even_if_cause_is_assumed` holds sufficient cause fixed and compares the ordinary application branch with the express exclusion.

## Execution sales and remedies

### 33. Rule 89's deposit route differs from the irregularity route

Order XXI rule 89 requires the stated deposit for the purchaser and decree-holder. A person who applies under rule 90 cannot make or prosecute the rule 89 application without withdrawing the rule 90 application under the terms of rule 89(2). Treating one application as supplying the other's deposit or withdrawal condition changes the route. [CPC, Order XXI rules 89 and 90](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=175)

**Lean.** `the_sale_deposit_route_requires_the_deposit_and_withdrawal_of_the_competing_application` takes the required amounts as premises and checks the coexistence and withdrawal conditions.

### 34. Filing the sale challenge, making its deposit and curing a clerical shortfall are separate events

Article 127 prescribes sixty days from the sale for an application to set it aside. Rule 92(2) specifies the deposit period for the rule 89 route and addresses a clerical or arithmetical deficiency made good in time fixed by the court. Its transitional proviso refers to the old thirty-day period. The transitional and clerical language should remain attached to those particular cases. [Limitation Act, Article 127](https://indiacode.gov.in/server/api/core/bitstreams/af37573a-01d1-4093-9b71-289aa4a19a82/content#page=25) · [CPC, Order XXI rule 92(2)](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=176)

**Lean.** `a_timely_sale_application_does_not_replace_the_deposit_and_its_limited_cure` compares separately timed filing and deposit with a qualifying shortfall made good under the stated order.

### 35. A rule 90 challenge needs substantial injury caused by its claimed irregularity or fraud

The rule addresses material irregularity or fraud in publishing or conducting the sale. It also requires the applicant to prove substantial injury by reason of that defect and excludes grounds that could have been taken on or before the date the proclamation was drawn up. A generic marker for any problem in the sale supplies only part of the statutory test. [CPC, Order XXI rule 90](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=175) · [Danesh Singh](https://api.sci.gov.in/supremecourt/2019/9400/9400_2019_7_1502_66935_Judgement_15-Dec-2025.pdf)

**Lean.** `the_rule90_model_requires_defect_causal_injury_and_the_preserved_ground` checks the separate premises for that challenge.

### 36. The auction purchaser has separate deposit and balance-payment conditions

Rule 84 ordinarily calls for the twenty-five percent deposit immediately after the declaration of purchase. Rule 85 requires payment of the full purchase money before the court closes on the fifteenth day after sale, subject to the stated computation. Rule 86's consequences for default are separately stated. The balance period does not provide the same period to comply with the initial deposit. [CPC, Order XXI rules 84–86](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=174)

**Lean.** `the_initial_auction_deposit_does_not_share_the_balance_payment_window` assumes the ordinary deposit route and checks the immediate deposit and both sides of the balance deadline, assuming payments on a counted day arrive before the court closes.

### 37. Confirmation and the relation-back date serve different roles

Rule 92 governs when an execution sale is made absolute, including what happens when the named set-aside applications are absent or disallowed. Section 65 deems the purchaser's title to vest from the time of sale once it has become absolute. A sale-date timestamp alone cannot establish that the confirmation condition has been met. [CPC, section 65 and Order XXI rule 92](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=176)

**Lean.** `the_title_relation_back_rule_is_conditional_on_the_sale_becoming_absolute` checks the modeled vesting date before and after the confirmation premise is satisfied.

### 38. The sale certificate describes the absolute sale rather than creating the relation-back date

Order XXI rule 94 requires a certificate specifying the property and the purchaser and says that it bears the day the sale became absolute. This certificate date and the section 65 vesting date can therefore differ. A property record that uses a single field for auction, confirmation and title effect can lose the legally relevant event. [CPC, Order XXI rule 94 and section 65](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=176)

**Lean.** `sale_certificate_date_and_relation_back_date_can_differ` fixes a sale that has become absolute and checks the two date fields.

### 39. The obstruction and dispossession routes are distinct before the common adjudication procedure

Rule 97 concerns a decree-holder or purchaser meeting resistance or obstruction. Rule 99 addresses specified dispossession of a person other than the judgment-debtor. Rule 101 puts the relevant issues in the execution adjudication, and a rule 98 or 100 order has the stated decree effect under rule 103. The underlying factual trigger matters even where some procedure is shared. [CPC, Order XXI rules 97–103](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=176)

**Lean.** `obstruction_and_dispossession_select_different_execution_applications` compares the two applicant roles and their specified triggering facts.

### 40. A transfer during the suit does not confer the ordinary third-party dispossession route by itself

Order XXI rule 102 limits the use of rules 98 and 100 for a transferee from the judgment-debtor after institution of the suit in which the decree was passed. In Danesh Singh the Supreme Court addressed the attempted separate challenge by purchasers during the suit and the allocation of their objections to the execution process. Calling every later purchaser an independent stranger can select the wrong route. [CPC, Order XXI rule 102](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=177) · [Danesh Singh](https://api.sci.gov.in/supremecourt/2019/9400/9400_2019_7_1502_66935_Judgement_15-Dec-2025.pdf)

**Lean.** `the_rule102_exception_depends_on_the_transferor_and_timing` takes the stated transferor, suit date and transfer timing as inputs and compares the specified transferee with a differently situated claimant.

### 41. Restitution depends on a changed decree and follows the statutory application route

Section 144 directs restitution on application where the statutory change to a decree or order occurs. It also bars a separate suit for relief obtainable by the application. Possession or payment under the earlier order supplies a different fact from later variation, reversal or setting aside. [CPC, section 144](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=82)

**Lean.** `restitution_requires_a_qualifying_change_and_has_its_own_application_route` assumes the benefit under the earlier order and compares whether the statutory change event is present.

## Execution monitoring and asset disclosure

### 42. Examination about property and an affidavit of assets have different statutory predicates

Order XXI rule 41(1) allows an application for oral examination or document production in the case of a money decree. Sub-rule (2) permits an order for an affidavit of assets on application where the decree remains unsatisfied for thirty days. The later court monitoring directions address use of this affidavit. An oral examination order does not by itself establish the affidavit's statutory conditions. [CPC, Order XXI rule 41](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=163) · [October 2026 direction as republished by the Uttarakhand High Court](https://cdnbbsr.s3waas.gov.in/s3bc7f621451b4f5df308a8e098112185d/uploads/2026/12/20261208901674391.pdf#page=15)

**Lean.** `the_asset_affidavit_and_oral_examination_have_distinct_statutory_conditions` assumes the money-decree setting and checks the thirty-day and application predicates independently.

### 43. The six-month execution target is a disposal direction with an extension mechanism

Paragraph 42.12 of Rahul S. Shah requires disposal within six months from filing, with an extension on reasons recorded in writing. The Supreme Court reiterated the direction and issued pendency monitoring orders in Periyammal. The direction regulates handling after filing. The Limitation Act separately regulates the time for bringing the application. [Rahul S. Shah, paragraph 42.12](https://sikkimjudicialacademy.nic.in/sites/default/files/PPTs/Rahul%20S.%20Shah%20Vs.%20Jinendra%20Kumar%20Gandhi%20and%20Ors..pdf) · [Periyammal, paragraphs 73–75](https://api.sci.gov.in/supremecourt/2020/12765/12765_2020_13_1501_59957_Judgement_06-Mar-2025.pdf#page=76)

**Lean.** `the_execution_disposal_target_uses_filing_and_written_reasons` assumes a filed execution petition and checks the elapsed disposal period and the recorded-reasons exception.

### 44. The October execution order assigns Form 16A to the wrong appendix

Paragraph 8 of the Supreme Court's order of 15 October 2026 refers to the rule 41(2) affidavit as Form No. 16A of Appendix C. The execution affidavit belongs in Appendix E. The Uttarakhand High Court's December notice reproduces the Appendix C locator. A Delhi High Court execution order directs the same affidavit using the Appendix E locator. The court direction and its form number identify the requested filing despite the appendix mismatch. [Supreme Court order reproduced in the Uttarakhand packet](https://cdnbbsr.s3waas.gov.in/s3bc7f621451b4f5df308a8e098112185d/uploads/2026/12/20261208901674391.pdf#page=15) · [Uttarakhand notice](https://cdnbbsr.s3waas.gov.in/s3bc7f621451b4f5df308a8e098112185d/uploads/2026/12/20261208901674391.pdf#page=3) · [Code Form 16A](https://indiacode.gov.in/server/api/core/bitstreams/fc9dad3f-97a9-4216-843b-934665693468/content#page=304) · [Delhi order using Appendix E](https://delhihighcourt.nic.in/app/showlogo/100018121692873408981_10840_2023.pdf/2023#page=2)

**Lean.** `the_execution_affidavit_form_matches_by_number_but_differs_by_appendix` compares the printed locator in the operative order and its reproduction with the Code's form locator.

### 45. The District Execution Cell's plan and the court's judicial order have distinct actors

The October 2026 directions call for a Cell, where formed, to prepare a plan modelled on Schedule XVI of draft Commercial Courts Rules and to place it before the executing court. The executing court then directs attachment or execution after considering it. The December Uttarakhand notice preserves the executing court's jurisdiction and places the Cell under district administrative supervision. Treating a proposed plan as a judicial attachment order would skip the assigned decision. [Supreme Court direction, paragraph 8](https://cdnbbsr.s3waas.gov.in/s3bc7f621451b4f5df308a8e098112185d/uploads/2026/12/20261208901674391.pdf#page=16) · [Uttarakhand notice, paragraphs 1–3](https://cdnbbsr.s3waas.gov.in/s3bc7f621451b4f5df308a8e098112185d/uploads/2026/12/20261208901674391.pdf#page=1)

**Lean.** `the_cell_plan_does_not_itself_supply_the_executing_courts_order` compares the actor assigned to the proposed plan and the actor assigned to the operative decision.

### 46. The Meghalaya notice uses two different years for the October execution direction

The 29 October 2026 notification opens by naming an order of 15 October 2025. It then identifies enclosures of 25 May 2026 and 15 October 2026. The reproduced October 2026 Supreme Court order requests the Member Secretary designation the notification makes. Selecting a source by the opening date alone leads to a different date than the operative record. [Meghalaya notification](https://meghalayahighcourt.nic.in/sites/default/files/news/N402.pdf#page=1) · [Dated Supreme Court direction](https://cdnbbsr.s3waas.gov.in/s3bc7f621451b4f5df308a8e098112185d/uploads/2026/12/20261208901674391.pdf#page=17)

**Lean.** `the_meghalaya_opening_date_differs_from_the_district_cell_direction_date` compares the date in the opening citation with those stated for the enclosed and signed order.

### 47. Meghalaya's plan-preparation period is separate from the disposal target

The Meghalaya notice gives the Cell fifteen days to prepare a plan after receipt of the executing court's orders and annexures. The court may allow another fifteen days on sufficient cause. The plan is to be placed before the court immediately. Uttarakhand's December notice provides the same receipt-and-extension sequence. These instructions govern an intermediate planning stage, separately from the Supreme Court's six-month disposal direction. [Meghalaya notification, functions](https://meghalayahighcourt.nic.in/sites/default/files/news/N402.pdf#page=2) · [Uttarakhand notice](https://cdnbbsr.s3waas.gov.in/s3bc7f621451b4f5df308a8e098112185d/uploads/2026/12/20261208901674391.pdf#page=3) · [Supreme Court disposal direction](https://api.sci.gov.in/supremecourt/2020/12765/12765_2020_13_1501_59957_Judgement_06-Mar-2025.pdf#page=76)

**Lean.** `the_meghalaya_plan_clock_starts_at_receipt_and_requires_court_extension` assumes an actual receipt date and checks whether a later plan is within the ordinary or court-extended period.

## Commercial procedure

### 48. Written-statement forfeiture on the commercial route depends on service

The Commercial Courts schedule sets thirty days from service for the commercial written statement and allows a reasoned extension up to 120 days with costs. Beyond that the defendant forfeits the right and the court cannot accept the statement. The trigger is the applicable service event in a suit governed by that schedule. [Commercial Courts Act schedule and section 16](https://indiacode.gov.in/server/api/core/bitstreams/163af2dc-2f66-4add-a4f0-ff04a66f9555/content#page=13) · [Delhi form's express timing text](https://delhihighcourt.nic.in/files/Notifications%20and%20Practice%20Directions/17787324676805e787b3b2f.pdf#page=2)

**Lean.** `the_commercial_written_statement_outer_limit_is_measured_from_service` tests the ordinary period, the condoned period and the outer boundary, holding the commercial setting fixed.

### 49. Initial disclosure and later reliance on an omitted document have separate predicates

The commercial Order XI disclosure requirement includes specified adverse documents, subject to its exceptions. A party seeking to rely on an omitted document in its power, possession, control or custody generally needs leave on reasonable cause; the schedule also gives the plaintiff a specific procedure for additional documents in an urgent filing. An attachment index that tracks only the documents cited in the pleading understates the disclosure duty. [Commercial Courts Act schedule, Order XI](https://indiacode.gov.in/server/api/core/bitstreams/163af2dc-2f66-4add-a4f0-ff04a66f9555/content#page=15)

**Lean.** `commercial_disclosure_and_later_reliance_use_different_conditions` compares a relevant adverse document in the party's control with the separate permission to rely on an omitted document.

### 50. Summary judgment has a post-service, pre-issues window

Commercial Order XIII-A allows a summary judgment application after service and before issues are framed. It excludes suits originally filed under the Order XXXVII summary procedure. Similar terms for the two procedures can obscure the distinct gate. [Commercial Courts Act schedule, Order XIII-A rules 1 and 2](https://indiacode.gov.in/server/api/core/bitstreams/163af2dc-2f66-4add-a4f0-ff04a66f9555/content#page=19)

**Lean.** `commercial_summary_judgment_has_service_issues_and_original_filing_gates` varies the procedural stage and original filing route.

### 51. The pre-institution mediation consequence depends on the suit's date and status

In Dhanbad Fuels the Supreme Court applied the prospective date of 20 August 2022 for Patil Automation's declaration of mandatory compliance. It distinguishes rejection on or after that date in the covered non-compliance case from the treatment of earlier, still-pending suits and earlier decided suits, subject to the stated exceptions. A single automatic rejection rule keyed only to absence of a mediation record loses the time and status distinctions. [Dhanbad Fuels, conclusions](https://api.sci.gov.in/supremecourt/2021/7937/7937_2021_12_1501_61801_Judgement_15-May-2025.pdf#page=50)

**Lean.** `the_preinstitution_mediation_check_depends_on_the_suit_date_and_status` assumes the identified exceptions do not apply and compares a later covered suit with two earlier procedural states.

### 52. The urgent-relief exception turns on the pleaded need and its threshold assessment

The July 2026 consolidation of section 12A retains the exception for a suit contemplating urgent interim relief. Dhanbad Fuels explains that a court must assess whether the relief can be contemplated from the plaintiff's standpoint and that the ultimate refusal of relief does not alone settle the threshold question. A form checkbox for urgency supplies less than the court's threshold assessment. [Section 12A consolidation](https://indiacode.gov.in/server/api/core/bitstreams/163af2dc-2f66-4add-a4f0-ff04a66f9555/content#page=10) · [Dhanbad Fuels, conclusions on the urgent route](https://api.sci.gov.in/supremecourt/2021/7937/7937_2021_12_1501_61801_Judgement_15-May-2025.pdf#page=51)

**Lean.** `the_urgent_relief_threshold_and_the_final_interim_result_are_separate_facts` uses the threshold finding as a premise and checks that the assumed later result does not itself change that premise.

### 53. The commercial appeal period and the appealable-order gate do different work

Section 13 specifies a sixty-day period and limits appeals against the identified orders to the enumerated routes. Section 8 separately bars civil revisions against interlocutory orders in a commercial matter, subject to raising the stated challenge in the appeal against the decree. A filing being within sixty days supplies a timing fact, not the appealability of that order. [Commercial Courts Act, sections 8 and 13](https://indiacode.gov.in/server/api/core/bitstreams/163af2dc-2f66-4add-a4f0-ff04a66f9555/content#page=9)

**Lean.** `the_commercial_appeal_has_independent_order_type_and_filing_time_gates` assumes the ordinary appeal window and tests the appealability predicate independently of filing time.

## Revision cross-reference

### 54. The Limitation Act's revision article still names the 1898 criminal procedure code

Article 131 sets the time period for the exercise of revision powers under the CPC or the Code of Criminal Procedure, 1898. India Code's consolidation as on 30 August 2026 prints that older criminal code. The 1973 Code repealed the 1898 Act, and the Bharatiya Nagarik Suraksha Sanhita repealed the 1973 Code with transitional savings. Reading the title as a current locator can select the wrong criminal procedure text. [Limitation Act, Article 131](https://indiacode.gov.in/server/api/core/bitstreams/af37573a-01d1-4093-9b71-289aa4a19a82/content#page=25) · [1973 Code, section 484](https://indiacode.gov.in/server/api/core/bitstreams/f40e830f-5fd8-4220-87f9-88a60b35d3de/content#page=180) · [BNSS, section 531](https://egazette.gov.in/WriteReadData/2023/250884.pdf#page=156)

**Lean.** `the_revision_limitation_entry_retains_the_first_of_two_repealed_codes` compares the printed year with the two statutory repeal links. It checks the identity of the retained reference, leaving the applicable revision procedure and savings to the case facts.

## Coverage and reproduction

The focused check pins 18 PDFs, 64 selected pages, 115 text anchors, 47 numbered units and 18 rendered-page observations. The 96,813-record pinned corpus screen supplements those focused checks by locating candidate passages. The court examples and local forms identify their own dates and jurisdictions.

Download the documents in [sources.csv](data/civil-procedure-and-execution/sources.csv). Extract PDF text alongside each original using physical-page delimiters `--- PDF N ---` starting at one. Inspect the rendered pages for the appendix locators, printed process fields and order dates. Replay the scan with the same India Law inventory and the evidence inputs.

```sh
python vulnerabilities/tools/scan_civil_procedure_and_execution.py \
  /path/to/india-corpus /path/to/sources \
  vulnerabilities/data/civil-procedure-and-execution /path/to/results
```

[Source checks](data/civil-procedure-and-execution/checked-anchors.csv) · [Numbered units](data/civil-procedure-and-execution/numbered-units.csv) · [Layout evidence](data/civil-procedure-and-execution/manual-evidence.csv) · [Corpus coverage](data/civil-procedure-and-execution/corpus-coverage.csv) · [Corpus references](data/civil-procedure-and-execution/corpus-mentions.csv)
