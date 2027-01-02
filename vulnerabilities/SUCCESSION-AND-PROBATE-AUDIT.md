# Succession, wills and probate

This pass traces the 2025 omissions in the Indian Succession Act, the proof of wills and the available grants. It also checks intestate distribution under the Hindu Succession Act and selected Goa and Uttarakhand provisions. The sources distinguish the enacted Gazette, a consolidated text, a court's operative disposition and a procedure or form. The Global Law checks locate obsolete provisions, cross-references, incompatible proxies and dated transitions. [Global Law methodology](https://github.com/lexifina/global-law/blob/f2c98dd20ed447881b3e22f94c51c840faf89025/vulnerabilities/scripts/README.md) · [Source manifest](data/succession-and-probate/sources.csv)

Each Lean entry states the inputs taken from the cited legal text or court record and the modeled consequence it checks. A particular estate can require proof of dates, domicile, relationships, property source, prior grants and the governing jurisdiction. [Lean proofs](lean/IndiaSuccessionAndProbate.lean)

## The 2025 transition and representative title

### 1. A consolidated exemption list still prints the omitted section 213 reference

The Second Schedule to Act 37 of 2025 removes the section 213 reference from section 3(1) and omits section 213 itself. India Code's consolidation as on 19 June 2026 still prints the bracketed reference in section 3(1) while its footnote records the omission. Parsing body text alone produces a delegated exemption target the amendment deleted. [Enacted Schedule](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=7) · [India Code consolidation](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=17)

**Lean.** `the_printed_exemption_list_retains_the_deleted_section213_target` compares the June body list with an application of the two enacted omissions.

### 2. The certificate restriction now has a single statutory target

The same amendment removes section 213 and probate wording from section 370(1) and omits clause (b) of the securities definition in section 370(2). The consolidation's footnote attributes the clause (b) omission to section 2 of Act 37, while section 3 gives effect to the Second Schedule. The surviving restriction points to section 212 and letters of administration. Its Indian Christian proviso remains. A legacy certificate checklist can carry across both the former probate gate and a deleted class of securities. [Enacted Schedule](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=7) · [Section 370(1)](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=91) · [Section 370(2) note](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=92)

**Lean.** `the_certificate_gate_after_2025_uses_section212_and_its_surviving_exception` varies the prior probate and surviving section 212 conditions, checks the Indian Christian proviso, and compares the printed and enacted schedule locators.

### 3. The former section 213 bar was class-specific

Former section 213 addressed establishing a right as executor or legatee. The former subsection (2) limited the rule by the maker and will class, with exceptions for Muhammadan and Indian Christian wills and a separate Parsi rule. Act 37 of 2025 omits that provision with effect from 20 December 2025 as recorded in the consolidation. Case dates and the basis of the claimed right matter when reading a judgment about former law. [Omission and date note](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=67) · [December order discussing the former requirement](https://indian-high-court-judgments.s3.ap-south-1.amazonaws.com/data/pdf/year%3D2026/court%3D1_12/bench%3Djammuhc/JKHC020073772026_1_2026-12-02.pdf#page=12)

**Lean.** `the_former_probate_bar_depends_on_the_legal_version_and_will_class` takes the applicability of the old class conditions as an input and checks how the omission changes this particular bar.

### 4. The printed India definition and the Jammu and Kashmir extension point in different directions

The 2019 Reorganisation Act's Fifth Schedule extends the Indian Succession Act as a whole. Section 2(cc) of the June 2026 consolidation still defines India using an exclusion for the former State of Jammu and Kashmir. In December 2026 the Jammu and Kashmir and Ladakh High Court applied the Succession Act's section 213 transition. A territorial index needs the extending instrument and the context of each use of the printed definition. [Reorganisation Act, Table 1, entry 50](https://egazette.gov.in/WriteReadData/2019/210407.pdf#page=39) · [Printed definition](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=17) · [December High Court order](https://indian-high-court-judgments.s3.ap-south-1.amazonaws.com/data/pdf/year%3D2026/court%3D1_12/bench%3Djammuhc/JKHC020073772026_1_2026-12-02.pdf#page=13)

**Lean.** `the_succession_definition_still_differs_from_the_whole_act_extension` represents the printed territorial exclusion and the separately enacted extension. It checks their divergence without deciding the effect of the definition on a particular estate.

### 5. A quoted judicial passage misidentifies the amending Act

The December High Court judgment reproduces a passage from the earlier mutation judgment in *Rakesh Kumar*. Its passage cites Act 39 of 2025 as the source of the omission. The Gazette identifies Act 37 of 2025 as the amending Act, and Act 39 of 1925 as the principal Act. Looking up the amendment solely by the quoted Act number sends the reader to the wrong enactment. [Quoted passage](https://indian-high-court-judgments.s3.ap-south-1.amazonaws.com/data/pdf/year%3D2026/court%3D1_12/bench%3Djammuhc/JKHC020073772026_1_2026-12-02.pdf#page=13) · [Gazette title and enactment number](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=1) · [Second Schedule](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=7)

**Lean.** `the_reproduced_omission_citation_has_the_wrong_amending_act_number` compares the quoted number and year with the enacted amending and principal Act identities.

### 6. The December revision order leaves title and the merits of possession open

In *Surinder Chopra* the High Court refused to treat pending probate as a statutory bar to the pleaded claim for protection of possession. It upheld the order allowing the matter to proceed and directed the trial court to determine the suit independently. The order concerns the sufficiency of the plaint and the request to protect possession. [Judgment, paragraphs 28–34](https://indian-high-court-judgments.s3.ap-south-1.amazonaws.com/data/pdf/year%3D2026/court%3D1_12/bench%3Djammuhc/JKHC020073772026_1_2026-12-02.pdf#page=12) · [Operative order](https://indian-high-court-judgments.s3.ap-south-1.amazonaws.com/data/pdf/year%3D2026/court%3D1_12/bench%3Djammuhc/JKHC020073772026_1_2026-12-02.pdf#page=18)

**Lean.** `the_chopra_revision_leaves_further_proceedings_and_title_distinct` checks the records of the disposition and distinguishes allowing the case to proceed from deciding title.

### 7. Debt recovery through court has its own representative-title condition

Section 214(1) applies to the entry of a debt decree and to execution against the deceased's debtor. It lists alternative representative documents, with debt-specific conditions for specified certificates. Under subsection (2), rent, revenue and profits payable for land used for agricultural purposes are excluded from this definition of debt. The condition survived omission of section 213. [Section 214](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=68)

**Lean.** `the_debt_recovery_document_gate_applies_at_decree_and_execution` models decree and execution for a covered debt and compares a listed representative document with an insufficient record.

### 8. Section 214 names certificate provisions in a repealed enactment

Section 214(1)(ii) names sections 31 and 32 of the Administrator-General's Act, 1913. Section 64 of the Administrators-General Act, 1963 repeals that Act, and the functional certificate provisions in the 1963 Act are sections 29 and 30. The successor-reference rule in section 8 of the General Clauses Act applies where a provision is repealed and re-enacted, subject to a contrary intention. Historical grants and the successor provisions therefore require attention. [Section 214(1)(ii)](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=68) · [Administrators-General Act, 1963](https://bombayhighcourt.gov.in/bhc/libweb/legislation/acts/ActNo1963.45.pdf) · [General Clauses Act](https://bombayhighcourt.gov.in/bhc/libweb/legislation/actc/1897.10.pdf)

**Lean.** `the_certificate_reference_requires_a_successor_mapping_when_section8_applies` compares the printed and successor locators and assumes a corresponding re-enactment and no contrary intention for the example.

### 9. Executor commission still depends on a rate referenced by the old Act's name

Section 309 ties the maximum commission or agency charge to the rate fixed for the Administrator-General but names the 1913 Act. Section 391(iv) also preserves that Act by name. The 1963 Act both repeals the earlier Act and provides for Administrator-General fees. A rate lookup needs the applicable rules in force, as well as the historical text. [Section 309](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=83) · [Section 391](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=96) · [1963 Act](https://bombayhighcourt.gov.in/bhc/libweb/legislation/acts/ActNo1963.45.pdf)

**Lean.** `both_older_administrator_general_references_point_to_the_repealed_act` compares the printed Act identities with the repeal entry. It leaves the applicable rate and recoverable amount to the governing instruments.

### 10. The domicile rules in Part II have an application gate

Within Part II, section 5 uses the Indian location of immovable property and the deceased's domicile at death for movable property. Section 4 first removes specified classes of deceased persons from Part II. An estate analysis can reach the wrong choice-of-law rule by starting at section 5 regardless of whose succession is in issue. [Sections 4 and 5](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=18)

**Lean.** `the_part_ii_gate_precedes_the_property_specific_choice_of_law` takes statutory coverage of Part II as a premise and varies the property type and the domicile.

## Execution, evidence and testamentary procedure

### 11. Schedule III and section 57 determine which testamentary provisions apply

Section 57 applies the provisions listed in Schedule III to specified classes of Hindu, Buddhist, Sikh and Jaina wills and codicils. It distinguishes the former territorial classes from the remaining class and uses different dates. Its proviso states that marriage does not revoke the wills or codicils covered by section 57, while section 69 states the general marriage rule with a power-of-appointment exception. [Sections 57–58](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=27) · [Section 69](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=31)

**Lean.** `marriage_has_a_different_revocation_effect_when_section57_applies` takes membership in the covered will class or the qualifying power-of-appointment exception as a premise.

### 12. Two attesting witnesses need a witness-to-testator connection, not simultaneous attendance

Section 63(c) requires two or more attesting witnesses. Each must have seen the signature or mark placed in the prescribed way or received the relevant personal acknowledgement, and each must sign in the testator's presence. The witnesses may attend separately. [Section 63](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=29)

**Lean.** `separate_attestations_can_meet_the_unprivileged_will_rule` assumes the other execution requirements and checks two valid attestations made separately against a pair with one missing witness condition.

### 13. Registration is optional for a will and has a different role from attestation evidence

The Registration Act lists wills among optionally registrable documents and allows presentation at any time. Bharatiya Sakshya Adhiniyam section 67 expressly limits its registered-document attestation shortcut to documents other than wills. A registered will with an available competent attesting witness therefore still follows the witness route when section 67 applies. [Registration Act, sections 18 and 27](https://indiacode.gov.in/server/api/core/bitstreams/68fce2b6-753d-4b78-8552-27a40a4336fe/content) · [BSA section 67](https://indiacode.gov.in/server/api/core/bitstreams/fa0f7526-d871-41f2-a644-2a42952211f5/content#page=31)

**Lean.** `registering_a_will_does_not_activate_the_registered_document_evidence_shortcut` fixes witness availability and compares the shortcut for a different registered document with the expressly excluded will.

### 14. A missing attesting witness and a witness who denies execution call for different evidence

BSA section 68 specifies proof of the handwriting of an attesting witness and of the executing person's signature if an attesting witness cannot be found. Section 70 permits other evidence where the called witness denies execution or fails to recollect it. Treating an unavailable witness as if the witness had given adverse evidence changes the applicable proof route. [BSA sections 68 and 70](https://indiacode.gov.in/server/api/core/bitstreams/fa0f7526-d871-41f2-a644-2a42952211f5/content#page=31)

**Lean.** `an_unavailable_attesting_witness_and_an_adverse_witness_have_distinct_evidence_routes` fixes the category of document and tests the different witness states.

### 15. The evidence transition depends on a proceeding pending at commencement

BSA section 170(2) keeps the old Evidence Act for the listed applications, inquiries, proceedings and appeals pending immediately before the BSA came into force on 1 July 2024. The date an older will was executed supplies a different fact from the status of a proceeding at commencement. [BSA commencement note](https://indiacode.gov.in/server/api/core/bitstreams/fa0f7526-d871-41f2-a644-2a42952211f5/content#page=10) · [Section 170](https://indiacode.gov.in/server/api/core/bitstreams/fa0f7526-d871-41f2-a644-2a42952211f5/content#page=51)

**Lean.** `the_evidence_saving_uses_pendency_at_commencement` assumes a covered kind of proceeding and compares two cases with the same document date and different pendency facts.

### 16. The oral privileged-will route has both a status and a later survival condition

Sections 65–66 restrict privileged wills to specified military, air or maritime circumstances and age. A qualifying oral will becomes null at the expiration of one month after the testator, still alive, ceases to be entitled to make a privileged will. Written privileged wills have their own execution rules. [Sections 65–66](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=30)

**Lean.** `a_privileged_oral_will_has_a_distinct_post_service_expiry` assumes a valid oral privileged will at making and tests whether the later statutory expiry condition is met.

### 17. Writing an alteration and revoking an unprivileged will have different formal requirements

Section 70 recognizes prescribed revocation instruments and intentional destruction by the testator or by someone acting in the required presence and by direction. Section 71 generally requires alterations after execution to be executed in the prescribed manner, with a separate qualification where the original words or meaning cease to be apparent. A visible handwritten addition alone does not establish equivalent execution. [Sections 70–71](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=31)

**Lean.** `intentional_revocation_and_an_unattested_visible_alteration_use_distinct_tests` assumes a previously valid unprivileged will and checks the intentional-destruction and visible-alteration cases.

### 18. Final probate orders retain a defined conclusive effect

BSA section 35 treats a final probate judgment of a competent court as relevant and conclusive proof of the legal character or absolute entitlement it declares, within the terms of that provision. An interlocutory procedural order and a judgment deciding only an inter-party issue have different predicates. Omission of the old condition in section 213 did not remove the provision governing the evidentiary effect of a grant. [BSA section 35](https://indiacode.gov.in/server/api/core/bitstreams/fa0f7526-d871-41f2-a644-2a42952211f5/content#page=23) · [2025 Schedule](https://egazette.gov.in/WriteReadData/2025/268699.pdf#page=7)

**Lean.** `a_final_competent_probate_order_and_a_procedural_order_have_different_effects` tests the finality, competence and absolute entitlement inputs for this evidence rule.

### 19. A Bombay testamentary filing with missing heir addresses still has a procedural notice path

The Bombay Original Side notice of 9 April 2026 sets out steps for a filing that says heirs' whereabouts are unknown. Depending on the facts it calls for a statement of the likely locality or publication in one of the stated areas. The notice was issued after the 2025 omission. [Bombay High Court notice](https://bombayhighcourt.gov.in/bhc/notification/download/eyJpdiI6Iklya0FNL0JrRGRuR2hSS09NbEdSVEE9PSIsInZhbHVlIjoibkpEVElNOEYzR3lXYm9vUVVpTnJ5dz09IiwibWFjIjoiOWYzYWMxOTRhYWY5NGIzM2RkZTNlY2NkYjkxMzBkMjc1YzBiM2RhNGZiM2VjYWE1MTQ1OWU2YjUzZGI3YTZlOSIsInRhZyI6IiJ9)

**Lean.** `unknown_heir_whereabouts_can_be_addressed_by_the_notice_alternatives` assumes the notice applies and checks the alternative ways it records for addressing unknown whereabouts.

### 20. The power to dispose of estate property can still depend on court permission

Section 307(2) describes covered categories and restrictions. An executor facing a restriction in the will may obtain an order from the court that granted probate. An administrator requires previous court permission for specified dispositions of immovable property and leases exceeding five years. Bombay Original Side Form 121 reproduces these conditions in the form of grant. [Section 307](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=82) · [Bombay Form 121](https://bombayhighcourt.gov.in/bhc/libweb/bhcrule/OSRules/forms/No.121.pdf)

**Lean.** `a_covered_administrator_needs_leave_for_the_specified_long_lease` assumes the restrictions apply and checks the five-year boundary and the presence of permission.

## Grants, administration and recovery

### 21. The executor and residuary legatee routes provide different grants

Section 222 limits probate to an executor appointed by the will, expressly or by necessary implication. In stated circumstances such as the absence of an executor or an executor who refuses to act, section 232 allows a universal or residuary legatee to prove the will and obtain letters of administration with it annexed. [Sections 222 and 232](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=70)

**Lean.** `a_residuary_legatee_without_an_executor_can_have_a_different_grant` compares an appointed acting executor with the eligible residuary legatee when the will appoints no executor.

### 22. Relation back does not cure acts that diminish an intestate estate

Section 227 establishes a probated will from the testator's death and validates the executor's intermediate acts as executor. Sections 220 and 221 give letters their relation-back effect but withhold validation from intermediate acts by the administrator tending to diminish or damage the intestate estate. Applying one validation rule to both grants loses that limit. [Sections 220–221 and 227](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=70)

**Lean.** `administration_relation_back_does_not_validate_an_act_damaging_the_estate` distinguishes the relation-back rule from the validation predicate for an intermediate act.

### 23. Issuance of a grant leaves a revocation route for just cause

Under section 263, a grant of probate or letters can be revoked or annulled for just cause. Substantive defects, material concealment and failure to comply with qualifying inventory or account duties are among the listed grounds. A grant's existence and the availability of a revocation remedy are separate facts. [Section 263](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=74)

**Lean.** `an_existing_grant_can_be_subject_to_revocation_for_a_listed_ground` assumes a grant and checks how a substantive defect or material concealment changes the modeled just-cause condition.

### 24. A will proved abroad uses an authenticated-copy route

Section 228 allows letters of administration with a copy annexed where a will has been proved and deposited in a competent court beyond the limits of the State and a properly authenticated copy is produced. Producing an unauthenticated copy supplies a different premise from that stated route. [Section 228](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=70)

**Lean.** `the_outside_state_will_route_requires_proof_deposit_and_authentication` varies authentication and proof of deposit while holding the competent-court premise fixed.

### 25. District probate jurisdiction is subject to the local authorisation rule in specified cases

Section 264(1) confers district jurisdiction. Subsection (2) retains a State authorisation condition for specified classes of persons beyond the named towns, except in section 57 cases. Omission of section 213 does not remove this separate allocation of power to receive an application. [Section 264](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=75)

**Lean.** `the_local_probate_authorisation_gate_depends_on_section57_and_case_class` takes the local area, deceased-person class and State authorisation as premises and checks the exception for a section 57 case.

### 26. The inventory and the estate account have separate statutory clocks

Section 317 calls for an inventory within six months and an account within one year from the grant. The granting court can appoint further time. Treating the annual account deadline as the inventory deadline postpones an earlier statutory filing. [Section 317](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=84)

**Lean.** `inventory_and_account_have_different_deadlines_from_the_grant` fixes the grant event and compares a filing at month nine with the two ordinary deadlines and a modeled extension.

### 27. A contentious probate matter takes the form of a suit under a specific rule

Section 295 makes a contentious proceeding take the form of a regular suit as nearly as may be. It identifies the applicant as plaintiff and the opponent as defendant. The change in form is conditional on contention and operates within the probate jurisdiction. [Section 295](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=81)

**Lean.** `the_contentious_probate_rule_assigns_suit_roles_only_when_contention_exists` varies whether the matter is contentious and checks how the participants are assigned procedural roles.

### 28. The certificate forum turns first on the deceased's ordinary residence

Section 371 gives the grant power to the District Judge for the place where the deceased ordinarily resided at death. Location of any part of the property supplies the alternative where the deceased had no fixed place of residence at death. A property location alone can select the wrong forum for someone with a fixed residence. [Section 371](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=92)

**Lean.** `the_property_based_certificate_forum_is_a_fallback_for_no_fixed_residence` uses the two statutory connecting facts and compares a competing property location with the deceased's residence.

### 29. A summary certificate determination does not settle title for a later suit

Section 373 permits a certificate based on prima facie best title when hard factual or legal questions cannot be resolved in the summary proceeding. Section 387 preserves trial of the same question in a later suit or proceeding and accountability for payments received. Treating the certificate decision as conclusive on ownership loses this distinction. [Section 373](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=92) · [Section 387](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=95)

**Lean.** `prima_facie_certificate_entitlement_can_coexist_with_later_title_litigation` assumes a summary certificate was granted and checks its effect on the modeled availability of a later merits action.

### 30. Certificate protection is scoped to specified debts and securities

Section 381 makes the certificate conclusive against the debtors or persons liable on securities that it specifies and protects good-faith dealings with the holder. Section 376 provides for extension of a certificate to other debts or securities. A certificate issued for one debt therefore does not by itself supply the stated protection for another. [Section 376](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=93) · [Section 381](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=94)

**Lean.** `good_faith_certificate_protection_requires_the_debt_to_be_listed` assumes the holder and certificate meet the other conditions and compares listed, extended and unlisted debts.

### 31. A later probate or administration grant supersedes a certificate and permits substitution

Section 215 deems an estate grant to supersede a previously issued certificate within its terms. In pending proceedings on a relevant debt or security, the grantee can apply to take the certificate holder's place. Treating supersession as an automatic party substitution would conflate two procedural events. [Sections 215–216](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=68)

**Lean.** `the_later_grant_supersedes_the_certificate_and_substitution_requires_an_application` assumes the relevant estate and debt match and checks supersession and substitution separately.

### 32. An invested inferior court changes the first appeal destination

Section 384 ordinarily sends covered certificate appeals from the District Judge to the High Court. Where an inferior court has been invested with the relevant function under section 388, the corresponding appeal goes to the District Judge under section 388(2). An appeals table needs to retain the issuing court and the source of its jurisdiction. [Sections 384 and 388](https://indiacode.gov.in/server/api/core/bitstreams/41509b2e-8cd2-4c49-ade6-828777492d8c/content#page=95)

**Lean.** `the_first_certificate_appeal_follows_the_issuing_court_route` assumes an appealable certificate order and checks the different recipients for the two authorized issuing courts.

## Intestate succession under the Hindu Succession Act

### 33. Scheduled Tribe exclusion and a remedy in a particular tribal succession are different questions

Section 2(2) excludes members of Scheduled Tribes unless the Central Government otherwise directs by notification. In *Ram Charan*, the Supreme Court resolved a particular succession by the applicable accrued statutory rights and principles of justice, equity and good conscience. The case involved an asserted custom and a separately saved legal basis. Applying the general Hindu Succession Act simply because a tribal woman inherited in that case would skip the application rule. [Hindu Succession Act, section 2](https://indiacode.gov.in/server/api/core/bitstreams/08b1e3ba-8e9d-4022-8cb7-b0b2ac577f3e/content#page=5) · [*Ram Charan*, paragraphs 13–23](https://api.sci.gov.in/supremecourt/2023/3486/3486_2023_13_1501_62514_Judgement_17-Jul-2025.pdf#page=9)

**Lean.** `the_scheduled_tribe_application_gate_is_separate_from_other_succession_law` assumes the individual falls within section 2 apart from the exclusion and distinguishes a Central notification from a remedy under another applicable law.

### 34. A father's death before the 2005 reform is not by itself a daughter-coparcener exclusion

*Vineeta Sharma* holds that the amended section 6 confers coparcenary status on a daughter by birth, including daughters born before the amendment. Rights under the substituted provision may be claimed from 9 September 2005, subject to the protected transactions. The father need not have been alive on that date. [*Vineeta Sharma*, conclusions](https://api.sci.gov.in/supremecourt/2018/32601/32601_2018_33_1501_23387_Judgement_11-Aug-2020.pdf#page=120)

**Lean.** `the_daughter_coparcenary_rule_does_not_require_the_father_to_be_alive_in_2005` assumes the applicable Mitakshara coparcenary and holds other saving conditions fixed while varying the father's survival.

### 35. The saved-partition date and the evidence of an oral partition are separate gates

Section 6(5) protects qualifying pre-20 December 2004 partitions and defines partition by registered deed or court decree. *Vineeta Sharma* permits a strictly exceptional oral-partition finding where contemporary public documents establish what amounts to a final partition. Mere oral evidence does not supply that exception. [Section 6(5)](https://indiacode.gov.in/server/api/core/bitstreams/08b1e3ba-8e9d-4022-8cb7-b0b2ac577f3e/content#page=8) · [*Vineeta Sharma*, paragraphs 126–129](https://api.sci.gov.in/supremecourt/2018/32601/32601_2018_33_1501_23387_Judgement_11-Aug-2020.pdf#page=117)

**Lean.** `the_saved_partition_requires_the_date_and_the_appropriate_evidence` checks the statutory date alongside formal evidence or an assumed judicially established exceptional partition.

### 36. A pre-reform Class I entitlement can have an independent legal basis

In May 2026 the Supreme Court distinguished a daughter's Class I share in a male Hindu's interest that devolved under the old law from additional coparcenary rights under the 2005 amendment. The deceased died in 1985, and the prior entitlement rested on the former section 6 proviso read with section 8. A protected partition under section 6(5) does not by itself answer that separate claim. [Supreme Court judgment of 15 May 2026](https://api.sci.gov.in/supremecourt/2024/44819/44819_2024_11_1502_71181_Judgement_15-May-2026.pdf#page=26)

**Lean.** `a_saved_partition_does_not_erase_an_independent_accrued_class_i_share` assumes an already accrued share under the former law and checks that it remains available in the modeled case even when the new coparcenary basis is absent.

### 37. Section 10 counts a group of widows and each predeceased child's branch as units

Section 10 gives the widow or widows together one share, each surviving child and the mother each one share, and each branch of a predeceased son or daughter one share between them. The internal division within a branch then uses a further rule. A headcount of living individuals produces a different denominator. [Sections 9–10](https://indiacode.gov.in/server/api/core/bitstreams/08b1e3ba-8e9d-4022-8cb7-b0b2ac577f3e/content#page=10)

**Lean.** `class_i_unit_shares_group_widows_and_predeceased_child_branches` assumes an intestate man with listed Class I heirs and compares the group-based denominator with an individual count.

### 38. A restricted instrument needs the section 14 classification before its effect can be inferred

Section 14(1) addresses the enlargement of a Hindu woman's property to full ownership. Section 14(2) concerns property acquired by specified instruments whose terms prescribe a restricted estate. The Supreme Court's *Tej Bhan* reference identifies conflicting approaches to the relationship between a pre-existing maintenance right and a restricted testamentary disposition. It referred reconciliation to a larger bench. [Hindu Succession Act, section 14](https://indiacode.gov.in/server/api/core/bitstreams/08b1e3ba-8e9d-4022-8cb7-b0b2ac577f3e/content#page=11) · [*Tej Bhan* reference](https://api.sci.gov.in/supremecourt/2013/35761/35761_2013_13_1501_57855_Judgement_09-Dec-2024.pdf#page=20)

**Lean.** `a_section14_reference_does_not_itself_resolve_the_restricted_estate_case` assumes the judgment's reference posture and keeps the disputed pre-existing-right classification as an input.

### 39. The default female-intestacy order can prefer the husband's heirs over the parents

Under section 15(1), the children and husband form the first entry. The husband's heirs form the second and the parents the third. For property governed by the default rule, the existence of an entitled heir in the second entry matters even where the deceased woman's parents are alive. The asset-source exceptions in subsection (2) can change the applicable route. [Sections 15 and 16](https://indiacode.gov.in/server/api/core/bitstreams/08b1e3ba-8e9d-4022-8cb7-b0b2ac577f3e/content#page=11)

**Lean.** `the_default_female_intestacy_order_tests_entries_before_counting_heirs` assumes subsection (1) applies, then compares a case with eligible husband's heirs against one where the first two entries are empty.

### 40. The inherited-property exceptions depend on both source and descendants

Section 15(2)(a) sends property inherited from either parent to the father's heirs if the specified children and descendants of predeceased children are absent. Clause (b) similarly sends property inherited from the husband or father-in-law to the husband's heirs under its condition. Independently acquired property uses the default route under the central text. [Section 15(2)](https://indiacode.gov.in/server/api/core/bitstreams/08b1e3ba-8e9d-4022-8cb7-b0b2ac577f3e/content#page=11)

**Lean.** `the_inherited_source_and_descendant_facts_select_the_section15_route` varies the property source and the presence of a qualifying descendant while holding the Hindu Succession Act's applicability fixed.

### 41. Kerala's additional clause uses the predeceased son's heirs

The June 2026 consolidation prints Kerala Act 17 of 2016 as adding section 15(2)(c). For property inherited by a female Hindu from her predeceased son, the State clause sends it to that son's heirs. Its text differs from the central clauses, including the conditions they expressly state about descendants. The central and Kerala routes need separate entries. [Hindu Succession Act, Kerala amendment note](https://indiacode.gov.in/server/api/core/bitstreams/08b1e3ba-8e9d-4022-8cb7-b0b2ac577f3e/content#page=12)

**Lean.** `the_kerala_rule_routes_property_inherited_from_a_predeceased_son_to_his_heirs` assumes the Kerala clause applies and compares the modeled route under the central text and the State provision.

### 42. Section 16 uses a deemed death point for inherited-property heirs

Section 16 Rule 3 determines the relevant heirs as if the property had been the named person's and that person had died intestate immediately after the woman's death. The simulation date matters where a relevant relative survives the original source of inheritance but dies before the woman. [Section 16 Rule 3](https://indiacode.gov.in/server/api/core/bitstreams/08b1e3ba-8e9d-4022-8cb7-b0b2ac577f3e/content#page=12)

**Lean.** `the_section16_fiction_selects_heirs_at_the_womans_death_sequence` compares survival at the source's actual death with survival at the model's deemed succession point. It treats the relation and ordering facts as premises.

### 43. Recent Supreme Court dispositions on section 15 left the validity question open

In November 2025 the Court declined to entertain the merits of a public-interest challenge to section 15(1)(b) and left the question open. On 30 April 2026 it separately disposed of one petition in terms of a settlement and dismissed *Savita Singhal* after the petitioner's death. Those entries document individual dispositions. [November 2025 order](https://api.sci.gov.in/supremecourt/2020/14292/14292_2020_5_21_66023_Order_19-Nov-2025.pdf#page=11) · [April 2026 orders](https://api.sci.gov.in/supremecourt/2022/4719/4719_2022_4_37_70690_Order_30-Apr-2026.pdf#page=15)

**Lean.** `these_section15_dispositions_do_not_record_a_constitutional_merits_ruling` compares the three operative records with the modeled predicate for a decision on constitutional validity.

### 44. Co-heirs generally take separately, subject to specified distribution rules

Section 19 provides that where multiple heirs succeed together they take per capita, subject to an express exception elsewhere in the Act, and as tenants-in-common. Branch distribution under sections 10 and 16 supplies such structured divisions. A system that defaults to joint tenancy or treats equal headcounts as overriding a branch rule changes the statutory form of receipt. [Section 19](https://indiacode.gov.in/server/api/core/bitstreams/08b1e3ba-8e9d-4022-8cb7-b0b2ac577f3e/content#page=13) · [Section 10](https://indiacode.gov.in/server/api/core/bitstreams/08b1e3ba-8e9d-4022-8cb7-b0b2ac577f3e/content#page=10)

**Lean.** `co_heir_receipt_and_a_branch_override_are_distinct_distribution_facts` checks the default distribution mode, the tenancy mode and whether an express branch rule governs division.

### 45. Disqualification under section 25 triggers a deemed predecease

Section 25 disqualifies a person who commits or abets murder from inheriting the murdered person's property or other property in furtherance of the succession involved. Section 27 treats a disqualified person as having died before the intestate. Removing only the person's name can miss what the applicable heir-order rule does with a predeceased relative. [Sections 25–27](https://indiacode.gov.in/server/api/core/bitstreams/08b1e3ba-8e9d-4022-8cb7-b0b2ac577f3e/content#page=13)

**Lean.** `the_disqualification_model_applies_the_deemed_predecease` takes a section 25 disqualification as established and checks whether an actual survivor is treated as having predeceased the intestate.

### 46. Section 26 distinguishes a convert's descendants by birth and status at succession

Section 26 addresses children born after conversion and their descendants who would inherit from Hindu relatives. Its exception examines whether those descendants are Hindus when succession opens. A check based on conversion in the family alone applies too broadly. [Section 26](https://indiacode.gov.in/server/api/core/bitstreams/08b1e3ba-8e9d-4022-8cb7-b0b2ac577f3e/content#page=13)

**Lean.** `post_conversion_descendant_disqualification_has_a_status_exception` fixes the relationship to the Hindu relative and varies the triggering birth condition and status at succession.

### 47. A child in the womb has a conditional claim dating back to death

Section 20 treats a child who was in the womb when the intestate died and is subsequently born alive as inheriting as if born before the death. The interest then vests with effect from the date of death. The provision uses both a timing fact and a later live-birth condition. [Section 20](https://indiacode.gov.in/server/api/core/bitstreams/08b1e3ba-8e9d-4022-8cb7-b0b2ac577f3e/content#page=13)

**Lean.** `a_child_in_the_womb_inherits_from_the_death_date_if_born_alive` assumes the child is otherwise entitled and tests both the factual condition and the effective date of vesting.

## Goa and Uttarakhand

### 48. The Goa judgment turns on domicile and the applicable succession regime

In *Jose Paulo Coutinho* the Supreme Court held that the applicable Goan civil succession law governed the rights of succession to the Indian property outside Goa in the circumstances of the case. It described the Portuguese Civil Code there as an Indian local law and discussed the reserved share. Classifying the estate solely by the location of a specific parcel misses the decision's domicile premise. [Supreme Court, *Jose Paulo Coutinho*](https://api.sci.gov.in/supremecourt/2008/32704/32704_2008_13_1501_16758_Judgement_13-Sep-2019.pdf)

**Lean.** `the_coutinho_succession_model_keeps_domicile_separate_from_asset_location` assumes the decision's domicile and regime predicates and checks an Indian asset outside Goa.

### 49. Goa's 2023 spouse-priority amendment has a deemed date and protects crystallised rights

The 2022 Gazette inserted the surviving spouse after descendants in section 52. The 2023 Gazette substitutes the order, places the spouse before ascendants, and includes a deemed commencement on 21 December 2016. It expressly addresses pending cases and appeals and preserves rights already crystallised before the enactment. The commencement fiction and the saving both affect version selection. [2022 Act](https://goaprintingpress.gov.in/downloads/2223/2223-23-SI-EOG-1.pdf#page=4) · [2023 Act, sections 1–3](https://goaprintingpress.gov.in/downloads/2324/2324-23-SI-EOG-3.pdf#page=12)

**Lean.** `goa_spouse_priority_in_a_pending_case_respects_crystallised_rights` assumes a case within the dated amendment and compares pending cases with and without an already crystallised right.

### 50. Goa's declaration of heirship is conditional on the inventory requirement

Under the substituted section 346(1), a Special Notary's declaration can prove heirship where the succession is open and a mandatory inventory proceeding is unnecessary. The amended section 319 also identifies specific failures under section 346 that require rejection. Act 19 of 2024 was brought into force on 15 October 2024. [2024 Act, sections 2 and 3](https://goaprintingpress.gov.in/downloads/2425/2425-24-SI-EOG-1.pdf#page=2) · [Commencement notification](https://goaprintingpress.gov.in/downloads/2425/2425-28-SI-OG-0.pdf#page=2)

**Lean.** `the_goa_notarial_heirship_route_depends_on_the_absence_of_mandatory_inventory` assumes compliance with the stated application requirements and varies whether an inventory is mandatory.

### 51. Goa's publication and certified-copy clocks do not extinguish every later challenge

Section 346(16) requires Gazette publication of an extract within fifteen days. It requires additional newspaper publication when the inheritance exceeds ten lakh rupees. Subsection (18) directs issue of a certified copy within thirty days of publication if no suit notice has been received, while subsection (19) preserves a later challenge within the applicable limitation period. [2024 Act, section 346(16)–(19)](https://goaprintingpress.gov.in/downloads/2425/2425-24-SI-EOG-1.pdf#page=4)

**Lean.** `the_goa_copy_deadline_and_the_deed_challenge_period_are_independent` assumes publication and checks the copy deadline, the newspaper-publication boundary and the separate challenge within limitation.

### 52. The Uttarakhand Code uses a resident-based extension and preserves specified exclusions

Sections 1 and 2 extend the Code throughout Uttarakhand and to residents outside its territory. The Code excludes Scheduled Tribes and persons or groups whose customary rights are protected under Part XXI of the Constitution. The notified commencement is 27 January 2025. A property or place-of-death lookup alone supplies an incomplete application test. [Uttarakhand Code, sections 1 and 2](https://ucc.uk.gov.in/server/file/uploads/shared-files/ucc-acts-en-final.pdf#page=22) · [Commencement notice](https://cdnbbsr.s3waas.gov.in/s3bc7f621451b4f5df308a8e098112185d/uploads/2025/03/202503251968624380.pdf)

**Lean.** `uttarakhand_code_coverage_tests_residency_and_protected_status_separately` assumes the named commencement and varies residence, location and excluded status.

### 53. Registered succession records have a separate cancellation authority in Uttarakhand

The 2026 amendment inserts section 390A, giving the Registrar General the power to cancel registrations relating to succession and the other specified subjects. The authority concerns cancellation of the registration. It is separate from the underlying power to register a testamentary instrument and from an order deciding the title of heirs. The same Act saves acts done under the corresponding 2026 Ordinance provision. [2026 amendment, sections 19 and 21](https://ucc.uk.gov.in/api/media/file/ucc_amendment6.pdf#page=13)

**Lean.** `the_uttarakhand_succession_cancellation_authority_is_separate_from_registration` checks the assigned actor, opportunity to be heard and the treatment of a corresponding act done under the Ordinance.

### 54. Uttarakhand's original online rule treats registration and testator-only declarations differently

Rule 14(2)(a) of the 2025 Rules allows the testator or an authorised person to register a will or codicil online. It reserves the listed online statements of revocation, revival and last-will declaration to the testator. A workflow that grants the same permissions for each operation can misapply the original rule. [Uttarakhand Rules, rule 14(2)(a)](https://ucc.uk.gov.in/server/file/uploads/shared-files/ucc-rules-2025-en.pdf#page=82)

**Lean.** `the_original_uttarakhand_online_rule_distinguishes_registration_from_revocation` compares the named actors for ordinary registration and the testator-only actions in the published rule.

## Certificate amounts in published consolidations

### 55. A court-hosted reprint retains an old certificate amount

The Maharashtra Government reprint hosted by the Bombay High Court shows ten lakh rupees for the covered estate value in section 29(1) of the Administrators-General Act, 1963, but still prints fifty thousand rupees for the value receivable under the certificate. Act 34 of 1999 replaced every fifty-thousand occurrence in that section with two lakhs, and Act 33 of 2012 replaced every two-lakh occurrence with ten lakhs. India Code prints ten lakhs in both places. The discrepancy is in the reprint. [Court-hosted reprint, section 29](https://bombayhighcourt.gov.in/bhc/libweb/legislation/acts/ActNo1963.45.pdf#page=13) · [1999 enactment, section 2](https://egazette.servantsofknowledge.in/details/in.gazette.gujarat.2000.202112160909118594/pdf/#page=40) · [2012 enactment, section 2](https://prsindia.org/files/bills_acts/acts_parliament/2012/the-administrators-general-%28amendment%29-act%2C-2012.pdf#page=1)

**Lean.** `the_certificate_reprint_keeps_a_superseded_amount_in_its_second_threshold` applies the two universal substitutions to the two original occurrences, compares the resulting and printed figures, and tests an amount between the retained and amended limits.

### 56. Uttarakhand replaced Widow with Spouse in the Class I list

The original Code printed Widow at item 3 of Class I in Schedule 2. The January 2026 Ordinance substituted Spouse. Section 20 of the enacted April amendment makes the same substitution. An index using the original Schedule entry can therefore omit a qualifying surviving spouse. [Original Schedule 2](https://prsindia.org/files/bills_acts/acts_states/uttarakhand/2024/Act3of2024UK.pdf#page=189) · [January Ordinance](https://ucc.uk.gov.in/api/media/file/UCC%20Amendment%202026-1.pdf#page=12) · [April Act, section 20](https://ucc.uk.gov.in/api/media/file/ucc_amendment6.pdf#page=14)

**Lean.** `the_uttarakhand_schedule_replaced_widow_with_spouse` checks the exact label in the old and amended Class I entry. It takes other inheritance conditions as separate facts.

## Reproduction and coverage

The nationwide screen reads 96,813 pinned legislative texts to locate related material. The focused pass checks selected pages in 28 PDFs, including enacted Gazettes, current consolidations, reported case dispositions and court forms. The headings and premises identify the specific years and jurisdictions checked. The models address those source conditions rather than the merits of an unmodeled estate.

Download the documents in [sources.csv](data/succession-and-probate/sources.csv). Extract PDF text beside each original, with physical-page delimiters `--- PDF N ---` starting at one. Inspect the handwritten, scanned and tabular items against the rendered pages noted in the layout evidence. Run the scanner with the pinned corpus, source directory, evidence directory and output directory.

```sh
python vulnerabilities/tools/scan_succession_and_probate.py \
  /path/to/india-corpus /path/to/sources \
  vulnerabilities/data/succession-and-probate /path/to/results
```

[Source checks](data/succession-and-probate/checked-anchors.csv) · [Numbered units](data/succession-and-probate/numbered-units.csv) · [Layout evidence](data/succession-and-probate/manual-evidence.csv) · [Corpus coverage](data/succession-and-probate/corpus-coverage.csv) · [Corpus references](data/succession-and-probate/corpus-mentions.csv)
