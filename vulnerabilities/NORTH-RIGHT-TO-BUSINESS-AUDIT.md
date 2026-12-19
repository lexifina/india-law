# Business approvals in Punjab, Chandigarh and Haryana

This pass checks all 19 sections of the Punjab Right to Business Act, 2020, its six-section 2021 amendment and 13-section 2025 amendment, and the eight 2025 rules and six forms. It checks all 15 Chandigarh modifications in both Gazette languages, the ten approval-table rows each in Punjab and Chandigarh, and all 21 sections and 13 scheduled services of the Haryana Right to Business Act, 2026. It also traces the committee roles, newer Gazette notices and central laws referenced by those texts. The review uses officially published instruments and separately identifies the policy and draft material. The evidence extends through 10 December 2026. [Punjab Acts](https://prsindia.org/files/bills_acts/acts_states/punjab/2020/Act1of2020PB.pdf) · [Punjab rules and forms](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf) · [Chandigarh extension](https://egazette.gov.in/WriteReadData/2026/274038.pdf) · [Haryana Act](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf) · [Coverage index](data/north-right-to-business/indexed-units.csv)

The comparisons follow Global Law's reference, amendment and transition checks, with separate review of approval clocks, the prescribed forms and schedule references. A physical PDF page is the locator in the evidence tables. Each Lean result uses source-read labels or a stated hypothetical case. [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Lean proofs](lean/IndiaNorthRightToBusiness.lean)

## Punjab

### 1. The MSME cross-reference points to the general definition of enterprise

Amended Punjab §2(h) refers to MSMEs as defined in §2(e) of the central Micro, Small and Medium Enterprises Development Act, 2006. Clause (e) defines enterprise. Classification into micro, small and medium resides in §7. The central 2026 amendment revised §7(1) and retained §2(e) as the general definition. The replacement took effect on 15 October 2026. [Punjab amendment](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=3) · [Original central Act](https://www.dcmsme.gov.in/msmed2006.pdf) · [2026 central amendments](https://egazette.gov.in/WriteReadData/2026/275448.pdf#page=2) · [Commencement](https://egazette.gov.in/WriteReadData/2026/277080.pdf#page=2)

`the_punjab_msme_reference_points_to_the_general_enterprise_definition` compares the printed address with the two central functions. It assumes the cross-reference is followed to its literal address.

### 2. The large-enterprise limb requires a Punjab fixed-capital limit

Punjab §2(h) allows large enterprises up to a notified fixed-capital investment limit that includes land, building and plant and machinery. The 2025 central notification uses both investment in plant and machinery or equipment and annual turnover to classify medium enterprises. The Punjab investment policy describes approvals for units investing up to ₹125 crore, while the statutory large-enterprise limb asks for its own notified limit. Neither a plant-only comparison nor the policy figure alone identifies the fixed-capital cap required by that limb. [Punjab amendment](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=3) · [Central classification notification](https://msmedi-chennai.gov.in/GARMS_Admin/basictools/images/MSME%20GazetteNotification-S.O-no-1364-E-dated-21.03.2025-Revised-Definition.pdf#page=2) · [Punjab industry policy](https://static.investindia.gov.in/s3fs-public/2026-03/punjab_industrial_policy_2026.pdf#page=9)

`a_punjab_large_enterprise_limit_is_a_distinct_input_from_msme_classification` tests the central 2025 criteria and a hypothetical Punjab fixed-capital figure of ₹150 crore. It takes the Punjab notification as an input to deciding large-enterprise eligibility.

### 3. The deemed certificate keeps an MSME cessation condition

Form IV says a deemed certificate becomes void if the enterprise ceases to be an MSME. Form III names cessation of the entity through a merger, split, demerger or acquisition and omits the size-transition condition. An existing MSME could move into the large-enterprise category covered by amended §2(h) where a notified cap applies. The forms can treat that size transition differently. [Form III](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=30) · [Form IV](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=33) · [Eligibility amendment](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=3)

`the_deemed_punjab_form_has_an_additional_msme_cessation_condition` checks a continuing entity that moves from MSME status into a hypothetically eligible large-enterprise category. It applies the printed conditions as form predicates and assumes the size transition occurs after issuance.

### 4. The real-estate exclusion and the fast-track location test concern different things

Punjab §2(ga) excludes Real Estate Projects as eligible enterprises. Section 10(1) includes eligible enterprises situated in Real Estate Projects in the five-working-day location group. The §2(l) definition refers to the project itself, including certain exempted projects. An eligible tenant operating at a project site and the project as applicant have different status under a reading that distinguishes applicant and location. [Eligibility and project definition](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=3) · [Location deadlines](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=4)

`the_real_estate_exclusion_and_fast_location_apply_to_different_facts` checks the exclusion and location predicates separately. It assumes which entity applies and whether its site is in a project.

### 5. The 2025 amendment changes two of the four application clocks

The 2021 amendment, published as Punjab Act 1 of 2022, set working-day periods of three and five inside parks for new and existing enterprises, and fifteen and twenty outside. Act 14 of 2025 changes the inside-new figure to five and the outside-expansion figure to eighteen. The unchanged numerical periods apply in their amended location and eligibility context. [Earlier periods](https://prsindia.org/files/bills_acts/acts_states/punjab/2020/Act1of2020PB.pdf#page=12) · [Current periods](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=4)

`the_punjab_2025_deadline_changes_two_of_the_four_cases` tests the four pairs of working-day counts. The model treats the qualifying fast location and the applicant's status as given for each period.

### 6. The clearance-report requirement differs between the general filing rule and the document list

Rule 3(1) describes filing the Declaration of Intent with a Circle Revenue Officer report across Forms I, II, I(E) and II(E). Rule 5(viii) expressly limits the report to Forms II and II(E), with a three-month currency requirement. Rule 4 separately lists the report with the latter forms. A portal requiring the report for every filing would follow the general wording and apply a different condition from the specific document list. [General filing rule](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=2) · [Procedures](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=3) · [Document list](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=6)

`the_general_cro_report_requirement_is_broader_than_the_document_list` finds the two extra forms in the general-rule reading. It assumes the Rule 3(1) report phrase is read as applying to every named form.

### 7. The deemed certificate's fee deadline can expire before the rule's demand notice

Rule 3(3) allows the department to raise an additional fee demand for Form I or I(E) within thirty days after issuance, and allows the applicant sixty days from the notice to pay. Form IV says to pay any balance fee within fifteen days of the deemed certificate's issuance. A demand raised twenty days after deemed issuance falls within the rule's notice window and after the form's payment deadline. [Fee rule](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=3) · [Deemed certificate Form IV](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=33)

`a_later_punjab_fee_notice_can_follow_the_deemed_forms_payment_deadline` evaluates days 15, 20, 30 and 80 in a case where Rule 3(3) applies to deemed issuance.

### 8. The time to pay a pre-issue fee demand can run past the decision deadline

On Form II or II(E), a fee shortage notice is to be raised before the certificate issues, and the rules allow sixty days to pay it. The parent Act gives fifteen or eighteen working days to decide the application. Rule 4(3) adds automatic acknowledgment where the stipulated decision period expires. The instruments require completeness and fees before issuance, so it matters whether an outstanding fee leaves the filing incomplete or affects the clock on a filing already taken up. [Pre-issue fee rule](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=3) · [Automatic acknowledgment](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=4) · [Parent decision period](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=4) · [Completeness](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=29) · [Statutory fees](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=36)

`a_preissue_punjab_fee_notice_can_have_a_later_endpoint_than_the_decision_clock` tests a demand five days into a hypothetical running decision period. It treats the modeled working days as calendar days for that comparison and assumes the decision clock continues.

### 9. The regular-approval filing cutoff comes six months before certificate expiry

The certificate acts as an approval for three years and six months under §8(1). Section 8(7) directs the holder to apply to obtain regular approvals within three years of certificate issue. Forms III and IV repeat the three-year filing rule. Rule 5(vi) ties the continued use of the original norms and fees to seeking regular approvals within the period stipulated by the Act. [Section 8(1)](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=29) · [Section 8(7)](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=30) · [Fee lock-in](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=5) · [Form IV](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=33)

`the_punjab_regular_application_cutoff_precedes_certificate_expiry` checks the six-month separation and a month-39 case, using elapsed months after issuance. The form's still-valid period and the timely application predicate are separate.

### 10. The revocation rule states a six-month boundary that the Act leaves unstated

Punjab §11(1) directs revocation on the stated grounds after an opportunity to be heard. Rule 4(4) adds a six-month period, written reasons and notification to the State Government, and expressly covers deemed certificates. The rule gives no explicit starting event for that period in the same sentence. [Principal revocation provision](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=31) · [Rule 4(4)](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=4)

`the_punjab_revocation_rule_adds_an_express_six_month_boundary` compares the two express time filters at six and seven elapsed months. The elapsed interval is supplied by the example, and other limitation rules or interpretations remain open.

### 11. Transfer and the survival of the certificate holder are separate questions

Rule 5(ix) lets the District Nodal Agency consider and approve a project transfer after issue of the certificate. Forms III and IV say the certificate becomes void where the enterprise ceases to exist following a merger, split, demerger or acquisition. A transaction that ends the original holder needs a separate certificate-status determination even if an approval to transfer the project is obtained. [Transfer rule](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=6) · [Form III](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=30) · [Form IV](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=33)

`a_punjab_transfer_and_the_transferors_continued_existence_are_separate_conditions` uses an agency-approved transfer and assumes the original entity ceases to exist. It checks the transfer and form predicates independently.

### 12. A 2026 departmental procedure cites business rules dated 2021

The Water Resources Department's September 2026 photography-permission procedure names the Punjab Right to Business Rules, 2021 in its deemed-approval passage. The verified rule chain is the 2020 Rules, amended in 2022, and the replacement 2025 Rules, whose rule 8 repeals the 2020 Rules with savings. The department cites a year outside that verified chain. [Photographic permission procedure](https://archive.org/download/in.gazette.punjabdsa.2026-09-04.92422/92422.pdf#page=3) · [2020 Rules](https://avantiscdnprodstorage.blob.core.windows.net/legalupdatedocs/10299/July_2020_Punjab_Industries_and_Commerce_Dept_Punjab_Right_to_Business_Rules_2020.pdf#page=1) · [2022 amendment](https://avantiscdnprodstorage.blob.core.windows.net/legalupdatedocs/19123/SEP162022_PUNJAB.pdf#page=1) · [2025 repeal and saving](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20Rules%2C%202025.pdf#page=8)

`the_photography_sop_rules_year_differs_from_the_rules_in_the_verified_chain` checks the four printed years. It uses the specific verified rule series and leaves other valid sources of delegated authority open.

### 13. The photography procedure uses a separate deeming test

The procedure sets a seven-day departmental clock and bars deemed approval while a proposed rejection is being reviewed. Its deemed-approval passage is qualified by whether an applicable law or policy supports deeming. Photography permission is outside the listed services in the Punjab Act's approval table. The departmental timeline alone cannot identify a certificate under the Right to Business Act. [Procedure and hold](https://archive.org/download/in.gazette.punjabdsa.2026-09-04.92422/92422.pdf#page=3) · [Punjab approval table](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=5)

`the_photography_sop_clock_is_separate_from_the_punjab_certificate_schedule` tests the table, the boundary at seven departmental days and the proposed-rejection hold. It assumes the departmental deemed route otherwise applies.

### 14. The Punjab appeal text describes rejection by a different actor from the processing provision

Section 10 allocates the streamlined certificate decision to the District Nodal Agency. Section 6(1)(c) refers to State Nodal Agency appeals against that agency's orders. Section 12(a), however, describes a Declaration of Intent rejected by the competent authority. The July 2026 appointment identifies the State Nodal Agency separately from a deciding district body. The notice, the first-instance decision and the statutory eligibility for appeal matter independently. [Sections 6 and 10](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=28) · [Section 10 decision](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=30) · [Appeal trigger](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=31) · [Continued appeal text](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=32) · [State Nodal Agency notice](https://archive.org/download/in.gazette.punjabdsa.2026-07-15.91879/91879.pdf)

`the_punjab_appeal_and_application_clauses_use_different_rejection_actor_labels` compares the named actors. It treats their statutory functions as separate inputs and leaves the identity of the decision-maker in a particular case open.

### 15. The general Punjab override and a central-law exemption have different predicates

The 2025 amendment broadens the definition of law to include Parliament's enactments. The general override in §18(1) still addresses Punjab laws. Section 16 supplies a path for a central-law exemption where another law empowers the Government or an authority and the exemption operates subject to that law. The approval table also includes Water and Air Act services, which makes the distinction operationally relevant. [Definition and scope](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=3) · [Sections 16–18](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=33) · [Water and Air services](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=5)

`central_exemption_requires_more_than_the_punjab_general_override` tests the separate power and consistency conditions as supplied inputs. It checks the general override only at the level of the named legal categories.

## Chandigarh

### 16. The Bureau and the digital route depend on separate implementation steps

S.O. 3604(E) gives the adapted Act a Gazette-publication commencement. Adapted §3(1) directs the Administrator to establish the Chandigarh Bureau of Enterprise and Investment by a further Gazette notification. Adapted §7 and new §10A require a designated portal to file and process declarations. These are distinct activation facts. The Gazette heading is dated 2 July and the electronic identifier carries 3 July. [Extension](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=19) · [Bureau and filing provisions](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=20) · [Digitisation](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=21)

`the_chandigarh_approval_route_has_constitution_and_portal_dependencies` checks the modeled route when the commencement, Bureau notification and portal designation inputs are present or missing. It leaves the occurrence and legal effect of individual implementation instruments as factual inputs.

### 17. The English revenue-report substitution adds a notification condition

The English §2(ca) change inserts the equivalent competent authority notified by the Chandigarh Administration. Hindi inserts the equivalent competent authority of the Administration without the word for notified in the corresponding phrase. The existing clause already refers to the notified Circle Revenue Officer in the Punjab route. The two insertions state the Chandigarh equivalent's qualification differently. [English change](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=19) · [Hindi change](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=2) · [Attached Punjab clause](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=25)

`the_chandigarh_revenue_authority_edit_states_an_extra_english_condition` checks an equivalent authority without a notification on the stated English and Hindi readings. It treats the legal powers to designate the officer as a separate question.

### 18. The Hindi pollution substitution names a different Punjab body from the borrowed text

English modification 2(d) replaces the Punjab Pollution Control Board with the Chandigarh Pollution Control Committee. Hindi names a Punjab Pollution Control Committee as the source phrase. Hindi §18(3) of the attached act uses the word for Board and retains PPCB. A literal match against the borrowed Hindi phrase therefore has the wrong source name. The replacement approval table itself names Chandigarh's committee. [English modification](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=19) · [Hindi modification](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=2) · [Borrowed Hindi §18(3)](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=18) · [Chandigarh table](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=22)

`the_chandigarh_hindi_pollution_substitution_names_a_different_body_from_its_source_text` checks exact body identity in the two readings. The model tests literal matching of the printed names.

### 19. Chandigarh makes a zoning-dependent exception for miniplexes

Punjab §2(ga) excludes miniplexes. Chandigarh adds a proviso covering a miniplex in a zone designated for commercial or entertainment use under the notified master plan. The localized qualification depends on the zoning of the particular premises. [Punjab categories](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=3) · [Chandigarh proviso](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=19)

`the_chandigarh_miniplex_exception_depends_on_local_designation` tests commercial, entertainment and neither-zone inputs. The model assumes a miniplex and holds other eligibility facts fixed.

### 20. The new table changes both row references used for separate clearances

Punjab §18(3) points to rows 8 and 9 of its §18(2) table for pollution and forest services. Chandigarh replaces subsection (2) with a table where pollution, forest and electricity are numbered 7, 8 and 9 respectively. The adaptation gives no corresponding edit to the numbers in subsection (3). A reader using the inherited references reaches forest and electricity. [Original Punjab rows and separate clearance](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=5) · [Borrowed §18(3)](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=35) · [Chandigarh rows 7–9](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=21) · [Table continuation](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=22)

`replacing_the_chandigarh_table_changes_both_inherited_separate_approval_targets` resolves rows 8 and 9 against the two tables. It applies the published §18(2) substitution and reads the §18(3) numbers as retained.

### 21. A certificate may be issued before an environmental or forest clearance required for construction

The inherited §§18(4)–(5) provide for a certificate subject to obtaining applicable environmental or forest clearance before starting construction. Chandigarh's table row 8 is for a no-forest-land NOC. The latter service and forest clearance for diversion on forest land concern different premises conditions. [Environmental condition](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=35) · [Forest condition](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=36) · [Replacement forest service](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=22)

`a_certificate_can_be_issued_conditionally_while_construction_requires_further_clearance` tests the construction prerequisite with both clearances modeled separately. Whether each clearance is required comes from the example's premises.

### 22. Chandigarh specifies automatic issuance of deemed approvals

New §10A(3) requires those deemed approvals to be issued and visible automatically through the Chandigarh portal. Haryana §9(3) instead gives the district body a three-day period after deeming to issue its certificate. The two systems therefore specify different issuance events. [Chandigarh portal duty](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=21) · [Haryana issuance clause](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=3)

`chandigarh_and_haryana_assign_deemed_certificate_issuance_differently` compares the roles assigned to issuance. It assumes deemed approval has already arisen under the applicable statute.

### 23. The Chandigarh appeal goes to a notified authority and the inspection grievance stays with the Bureau

Chandigarh modification 12 substitutes the notified Appellate Authority in §12(a). Under the general adaptation of the District Nodal Agency, the inspection-grievance receiver under §12(b) becomes the Bureau. Modification 6 removes §§5–6, which included Punjab's State Nodal Agency and its appeal function. A notified appeal authority and a portal grievance to the Bureau call for different locators and records. [General substitution](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=19) · [Omission of §§5–6](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=20) · [Appeal edit](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=21) · [Borrowed inspection grievance](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=32)

`the_chandigarh_rejection_and_inspection_routes_reach_different_offices` checks the two assigned destinations and the earlier Punjab appeal role. It assumes the global District Nodal Agency substitution applies to §12(b).

### 24. Chandigarh retains rulemaking and removes the Punjab laying provision

Punjab §14(1) grants Gazette rulemaking power. Section 14(2) provides for laying the rules before the Punjab legislature and a modification procedure. Chandigarh modification 14 omits the latter subsection while leaving the rulemaking power. [Punjab §14](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=32) · [Modification 14](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=21)

`the_chandigarh_extension_retains_rulemaking_and_omits_the_punjab_laying_subsection` checks the set of surviving subsection labels. The test concerns the express procedure in the adapted Act.

### 25. The Chandigarh factory row has an unspecified notification trigger

Row 4 applies the Punjab Factory Rules until rules under the Occupational Safety, Health and Working Conditions Code are notified. The same row uses a ten-worker factory licence description with an OSH Code qualification. The Chandigarh Administration described its July 2026 rules as a draft. The table does not identify which notified rule instrument brings the fallback text to an end. [Chandigarh factory row](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=21) · [Chandigarh Administration draft notice](https://chdpr.gov.in/press/4587)

`the_chandigarh_factory_row_has_a_notification_dependent_end` checks the result of the table's stated condition before and after notification. The relevant final notification is an input to the test.

### 26. The construction-worker row names a repealed Act and lacks the nearby transition wording

Chandigarh row 6 lists registration under the Building and Other Construction Workers (Regulation of Employment and Conditions of Service) Act, 1996. The OSH Code repeals that Act and the Factories Act subject to statutory savings. The same Chandigarh table expressly conditions its factory-rules reference on notification of rules under the Code. A retained registration step may depend on the Code's savings or a successor rule. [Rows 4 and 6](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=21) · [OSH Code §143](https://indiacode.gov.in/server/api/core/bitstreams/3a7333e5-1f94-4f64-aff7-be67c0e63435/content) · [Code commencement instrument](https://egazette.gov.in/WriteReadData/2025/267884.pdf?file=267884.pdf)

`the_chandigarh_construction_row_names_a_repealed_act_without_the_factory_rows_qualifier` checks the named Act against the repeal list and compares the express table qualifications. It leaves the outcome for a saved registration procedure open.

## Haryana

### 27. Haryana eligibility requires Udyam registration and a manufacturing MSME

Haryana §2(f) limits eligibility to new or expanding manufacturing MSMEs registered on Udyam. Amended Punjab §2(h) includes a separate large-enterprise limb tied to a notified limit. An otherwise eligible service firm or a firm outside the Udyam condition has a different status under the express Haryana provision. [Haryana definition](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=2) · [Punjab definition](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=3)

`haryana_eligibility_requires_all_three_enterprise_conditions` supplies the three predicates independently and tests the conjunction. The model assumes the applicant is new or seeking an expansion.

### 28. The literal forwarding language can reach an express district rejection

Haryana §9(1) calls for a certificate or rejection within fifteen working days. Subsection (2) directs forwarding when the certificate has not been granted within that period. A literal reading can include express rejections, while §13(1) gives a separate appeal against a district rejection. Reading subsection (2) as addressing only files on which the district failed to decide would distinguish the routes. [Sections 9(1)–(2)](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=3) · [District rejection appeal](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=4)

`the_literal_haryana_forwarding_trigger_can_include_a_district_rejection` compares the two trigger readings with an expressly rejected application and with a pending file. It supplies the district disposition and assumes the first period has elapsed.

### 29. The district working-day clock and the deputy decision clock are distinct

The district has fifteen working days. After forwarding, §9(3) specifies ten days for the Deputy Chief Executive Officer to decide. Deeming is attached to the second stage's failure to decide. The provisions prescribe how forwarding is to occur through rules, and the first period alone does not complete that sequence. [Haryana §9](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=3)

`the_first_haryana_deadline_alone_does_not_generate_deemed_approval` checks the forwarding condition and the nine- and ten-day points in the deputy stage. The example supplies the elapsed deputy time separately from the working-day district clock.

### 30. The express three-day certificate deadline is stated for deemed approval

Section 9(3) allows the Deputy Chief Executive Officer to approve or reject. If the officer fails to decide, the application is deemed approved and the district must issue a certificate within three days of that deemed approval. The clause supplies no parallel three-day trigger for an affirmative deputy decision. The district's general issuing function remains in §6(b). [Haryana §§6 and 9](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=3)

`the_haryana_three_day_certificate_clock_is_express_for_the_deemed_branch` checks where the express clock is stated. It assumes §9(3) is read according to its printed deeming condition.

### 31. A deemed approval can arrive before the moratorium begins

Haryana §2(h) starts the 36-month moratorium at certificate issuance, and §9(3) permits three days between deemed approval and issue of the certificate. A file may therefore qualify for deemed approval while the issuance event that starts the moratorium is still pending. [Moratorium definition](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=2) · [Deemed issuance](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=3)

`deemed_approval_can_precede_the_start_of_the_haryana_moratorium` uses deemed approval on day ten of the deputy stage and issuance on day thirteen. It assumes the certificate actually issues at the end of the permitted interval.

### 32. The Haryana inspection routes state different safeguards

The proviso to §10(1) requires the head's order, written reasons, a minimum Joint Director rank and prior notice to the district chair for a complaint inspection. Section 10(2) expressly requires the head and written reasons for own-motion inspections and lists particular matters such as unauthorized construction and safety. Its text contains no express repeat of the rank or notice predicates. Section 10(3) gives the online inspection report a common 48-hour clock. [Haryana §10](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=4)

`the_two_haryana_inspection_subsections_state_different_express_conditions` checks the stated predicates for each subsection with a listed-issue example. Applying general safeguards across both routes remains a question of construction.

### 33. The general appeal function and the deputy-rejection route name different decision-makers

Haryana §5(c) assigns deciding an appeal filed under §13 to the State Nodal Agency, the Empowered Executive Committee under §3. Section 13(1) sends a district rejection there. Section 13(2) instead names the Chief Executive Officer of the Haryana Enterprises Promotion Centre for a deputy rejection. The older institutional Act places committee and officer functions in separate provisions. Both rejection routes use thirty days from rejection. [Haryana nodal roles](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=3) · [Section 13 appeals](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=4) · [Institutional Act](https://indiacode.gov.in/server/api/core/bitstreams/340dcfbe-b69d-454f-9ba9-67fdb30776e5/content#page=4)

`haryana_section_13_routes_deputy_rejections_differently_from_district_rejections` compares the specific destinations with the general appeal function. It distinguishes the committee's statutory capacity from an individual officer's role.

### 34. The express rejection appeals do not list revocation

Haryana §12(1) authorizes revocation by the district after a hearing. Section 13 lists district and deputy rejection orders under §9, and contains no express appeal from a §12 revocation. Section 14 separately concerns grievances by an enterprise having a valid certificate. Revocation raises a distinct remedy question. [Haryana §§12–14](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=4)

`the_haryana_rejection_appeals_do_not_list_the_revocation_provision` compares the expressly enumerated addresses. It assumes §12(1) is the basis of the modeled order and leaves other remedies open.

### 35. A pending application meets a filing deadline and fails an obtaining deadline

Punjab §8(7) requires application for all regular approvals by year three within a certificate period of three years and six months. Haryana §11 calls for initiating the approval process during the 36-month moratorium and ensuring approvals have been obtained by its end. Haryana §12(3) directs the competent authority to act on a failure to obtain approval once the moratorium expires. An application still pending with the authority at month 36 therefore meets a different predicate in each scheme. [Punjab §8(7)](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=30) · [Haryana §§11–12](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=4)

`a_pending_application_and_an_obtained_approval_meet_different_deadline_tests` uses a month-35 filing and compares it with the Haryana status at month 36. It assumes no grant has been made and leaves the treatment of administrative delay open.

### 36. Two Haryana approval rows have broken service labels

The Fire Department row uses (h) for its first service and then (ii). The State Pollution Control Board row uses (i) and then (j). Both irregular labels are visible in the printed Gazette. The service names remain readable and support an ordinal identification independently of the labels. [Haryana schedule](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=6)

`two_haryana_schedule_rows_break_the_roman_service_labels` compares each pair with the ordinary roman pattern. The inputs are the printed labels and do not assign legal effect to the layout error.

### 37. The Haryana schedule names central consent Acts under a state-law override

The Haryana definition of approval and the overriding provision refer to State laws. The schedule expressly lists consent under the central Water and Air Acts and gives categories of industries for those services. The separate Haryana notice records adoption of the central Water Act amendment with effect from 31 August 2026, before publication of the Haryana Right to Business Act in September. The relevant central consent requirements and applicable exceptions still need to be checked by service and category. [Definition](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=2) · [State-law override](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=5) · [Consent services](https://investharyana.in/content/pdfs/Haryana_Right_to_Business_Gazette.pdf#page=6) · [Haryana Water Act adoption](https://archive.org/download/in.gazette.haryana.2026-11-24.Ordinary_S-O-58-C-A-6-1974-2026/Ordinary_S-O-58-C-A-6-1974-2026.pdf#page=3) · [Central Water consent exemptions](https://egazette.gov.in/WriteReadData/2024/258622.pdf)

`the_haryana_consent_schedule_names_central_acts_outside_the_state_law_override` checks the two law categories and the order of the adoption and publication months. It assumes the consent in question is governed by the scheduled central enactment.

## Punjab fire-act title in the Chandigarh attachment

### 38. The attachment gives the original Punjab fire entry a different statutory title

The 2025 Punjab amendment's table and Act 12 of 2024 name the Punjab Fire and Emergency Service Act, 2024. The consolidated Punjab text attached to the Chandigarh notification instead prints Punjab Fire Prevention and Fire Safety Act, 2024. The operative Chandigarh table separately substitutes the Haryana fire statute as extended there. The underlying service in each Punjab edition is an application for a fire NOC, and the Punjab fire statute treats safety approvals under its own provisions as a distinct requirement. [Enacted Punjab fire title](https://prsindia.org/files/bills_acts/acts_states/punjab/2024/Act12of2024PB.pdf#page=2) · [Punjab fire approval provision](https://prsindia.org/files/bills_acts/acts_states/punjab/2024/Act12of2024PB.pdf#page=44) · [Original Punjab table](https://www.gmdicrupnagar.org/img/The%20Punjab%20Right%20to%20Business%20%28Amendment%29%20Act%2C%202025.pdf#page=5) · [Attachment table](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=34) · [Operative Chandigarh table](https://egazette.gov.in/WriteReadData/2026/274038.pdf#page=21)

`the_punjab_fire_title_changes_in_the_attachment` checks the title in the original amendment and the attachment against the title of the enacted Fire Act. The comparison concerns the source identification in the attached version of Punjab law.

## Reproduction

Use the pinned PDFs and UTF-8 text sidecars with `--- PDF N ---` physical page markers. The scanner checks all items in the source and coverage indexes. English OCR supplies the image-only form pages and the scanned Punjab table, policy and central Act passages. The visual log records direct page checks, including the approval tables and printed form terms. [Source manifest](data/north-right-to-business/sources.csv) · [Checked passages](data/north-right-to-business/checked-anchors.csv) · [Visual checks](data/north-right-to-business/manual-evidence.csv) · [Lean module](lean/IndiaNorthRightToBusiness.lean)

```sh
python vulnerabilities/tools/scan_north_right_to_business.py \
  /path/to/pinned-documents vulnerabilities/data/north-right-to-business \
  /path/to/results
lean -DwarningAsError=true vulnerabilities/lean/IndiaNorthRightToBusiness.lean
```
