# Bank nominations and deceased-customer claims

Reviewed on 9 December 2026. This pass records 17 findings on deposit nominations, locker access, safe custody, and deceased or missing customers' claims. The [Lean module](lean/IndiaBankNominationAndDeceasedClaims.lean) checks one consequence per finding using the stated source premises. It treats statutory and regulatory wording as evidence supplied by the audit. Claim outcomes depend on the complete facts and applicable law.

## Sources and coverage

Sections 10–13 of the Banking Laws (Amendment) Act, 2025 and the Banking Companies (Nomination) Rules, 2025 took effect on 1 November 2025. The September 2025 RBI settlement directions gave banks until 31 March 2026 to implement them. The current commercial-bank settlement section applies from 1 April 2026. Its scope excludes government savings schemes administered by banks, whose claim procedures are scheme-specific. [2025 Amendment Act](https://egazette.gov.in/WriteReadData/2025/262453.pdf#page=4) · [Commencement notification](https://egazette.gov.in/WriteReadData/2025/267076.pdf#page=2) · [Nomination Rules](https://egazette.gov.in/WriteReadData/2025/267177.pdf#page=6) · [September RBI directions](https://www.rbi.org.in/Scripts/NotificationUser.aspx?Id=12901) · [Current commercial-bank directions](https://www.rbi.org.in/scripts/NotificationUser.aspx?Id=13140)

The review indexed 432 numbered nomination and claim paragraphs from seven current RBI directions. The [edition register](data/bank-nomination-and-claims/rbi-editions.csv) records the version dates and paragraph ranges. The report uses commercial-bank paragraph numbers unless it names another bank class. Central Bank of India's published 2026–27 policy supplies a specific implementation sample. The audit compared public documents. It did not submit a claim or observe a bank's decisions. [Small finance banks](https://www.rbi.org.in/scripts/BS_ViewMasDirections.aspx?id=13108) · [Payments banks](https://www.rbi.org.in/scripts/BS_ViewMasDirections.aspx?id=13089) · [Local area banks](https://www.rbi.org.in/scripts/BS_ViewMasDirections.aspx?id=13063) · [Regional rural banks](https://www.rbi.org.in/scripts/BS_ViewMasDirections.aspx?id=13039) · [Urban co-operative banks](https://www.rbi.org.in/SCRIPTS/BS_ViewMasDirections.aspx?id=13013) · [Rural co-operative banks](https://www.rbi.org.in/Scripts/BS_ViewMasDirections.aspx?id=12987) · [Central Bank of India policy listing](https://centralbank.bank.in/en/regulatory_disclosures)

## Nomination and changes

### 1. Recognising four names can leave an invalid deposit allocation

Section 45ZA(1B)(a)–(d) invalidates a simultaneous nomination that breaches the four-person cap or fails to allocate the whole deposit. Rule 2(16) tells banks to recognise the first four names on an over-limit nomination form. A form with five equal allocations fails the statutory cap. Keeping the first four preserves only 80% of the declared allocation and still fails the whole-deposit condition. The annex lists four rows and requires a total of 100%. Rule 2(16) supplies no rule for redistributing the omitted share. [Amendment Act, section 10](https://egazette.gov.in/WriteReadData/2025/262453.pdf#page=4) · [Rule 2(16)](https://egazette.gov.in/WriteReadData/2025/267177.pdf#page=7) · [Form, note (v)](https://egazette.gov.in/WriteReadData/2025/267177.pdf#page=9)

**Lean.** `recognizing_first_four_cannot_validate_five_equal_shares` checks the count and total for a submitted list with five 20% entries and for its first four entries. The model assumes the declared percentages are retained when names are dropped.

### 2. Joint-signature locker access has a different statutory trigger from the common form

Section 45ZE(1) governs the sole hirer's death or the death of all joint hirers. Section 45ZE(2) separately allows access by nominees together with surviving hirers when a joint-signature hirer dies, and subsection (3) requires the prescribed manner for both routes. Section 45ZG(1) expressly gives successive priority for nominations under section 45ZE(1). Rule 4(1) prescribes successive nomination for lockers generally. The common form names the death event in general terms and supplies one priority field. RBI paragraph 300 retains the survivor-plus-nominee route. Earlier Form SL 1A expressly named that arrangement. For two joint-signature hirers, with one alive, the documents leave the application of the new priority field to the surviving-hirer route unclear. [Banking Regulation Act, section 45ZE](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_2_11_00002_194910_1517807317779&filename=a1949-10.pdf&type=actfile#page=73) · [Amendment Act, sections 12–13](https://egazette.gov.in/WriteReadData/2025/262453.pdf#page=4) · [Rule 4](https://egazette.gov.in/WriteReadData/2025/267177.pdf#page=7) · [Nomination Form](https://egazette.gov.in/WriteReadData/2025/267177.pdf#page=9) · [Earlier Form SL 1A](https://www.federal.bank.in/documents/10180/59028/Form%20SL-1A%20Nomination%20by%20joint%20hirer%20in%20respect%20of%20safety%20locker#page=1) · [RBI paragraph 300](https://www.rbi.org.in/scripts/NotificationUser.aspx?Id=13140)

**Lean.** `joint_signature_locker_route_differs_from_the_prescribed_successive_mode` checks that one of two joint-signature hirers survives, the priority provision names only subsection (1) for lockers, and rule 4 covers the joint hire. A bank agreement and the way a valid nomination is recorded matter to access in any given case.

### 3. Successive priority leaves a death-between-entitlement-and-payment question

Section 45ZG(1)(a) makes the first nomination effective if the nominee survives the person making the nomination. Clause (b) allows the second nomination to take effect only after the first nominee's death. Section 45ZA(2) connects entitlement to the death of the sole or last depositor. Section 45ZG gives no express rule for a first nominee who survives that event and dies before the bank pays. Section 45ZA(1B)(d) expressly addresses death before receipt for simultaneous nominations. The additional question for a successive claim is whether priority is fixed when the deposit first becomes payable or reconsidered before payment. RBI's trustee language and the underlying succession rights are material to that question. [Banking Regulation Act, section 45ZA](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_2_11_00002_194910_1517807317779&filename=a1949-10.pdf&type=actfile#page=72) · [Amendment Act, sections 10 and 13](https://egazette.gov.in/WriteReadData/2025/262453.pdf#page=4) · [RBI paragraphs 270 and 284](https://www.rbi.org.in/scripts/NotificationUser.aspx?Id=13140)

**Lean.** `first_nominee_can_survive_depositor_and_die_before_any_payment` checks the timeline with depositor death on day 0, first nominee death on day 3, and the proposed payment on day 7. It records the absence of an express payment cutoff in section 45ZG as a sourced premise. The proof makes no assignment of the payment or beneficial title.

### 4. A filing acknowledgment and confirmation of a valid nomination have different conditions

Rule 2(12) requires acknowledgment of filing. The prescribed receipt can record that the form has yet to be entered in the bank's core banking system. RBI paragraphs 273–276 call for verification before acknowledgment and separately require written reasons for a rejected application within three working days. If a bank treats the acknowledgment as a single event, an application can be received without meeting the condition for that event. The rules can be read together by treating receipt and the verification or rejection decision as distinct communications. Neither provision gives a separate clock for a receipt-only acknowledgment. [Rule 2(12)](https://egazette.gov.in/WriteReadData/2025/267177.pdf#page=7) · [Acknowledgment fields](https://egazette.gov.in/WriteReadData/2025/267177.pdf#page=10) · [RBI paragraphs 273–276](https://www.rbi.org.in/scripts/NotificationUser.aspx?Id=13140)

**Lean.** `filing_can_be_acknowledgeable_without_verified_registration` compares the filing-based receipt condition and the conformity-based condition for a submitted form that fails verification.

## Choosing a settlement procedure

### 5. The lapsed share is referred to a whole-account test

Under section 45ZA(1B)(d) and RBI paragraph 270, only a deceased simultaneous nominee's unpaid portion loses its nomination. Paragraph 270 directs the bank to the rules starting at paragraph 287. The imported wording measures the aggregate payable, including interest, and refers to a deposit account with no nomination. Treating the lapsed portion as a separate claim follows the special direction. The general wording does not state how to apply its threshold and eligibility clauses when the account still has other operative nominations. A ₹20 lakh deposit with a lapsed 25% share gives a ₹5 lakh lapsed claim. Using the share and using the whole deposit put the case on different sides of the ₹15 lakh threshold. [Amendment Act, section 10](https://egazette.gov.in/WriteReadData/2025/262453.pdf#page=4) · [RBI October nomination circular](https://www.rbi.org.in/Scripts/NotificationUser.aspx?Id=12919) · [RBI paragraphs 270 and 283–290](https://www.rbi.org.in/scripts/NotificationUser.aspx?Id=13140)

**Lean.** `comparing_lapsed_share_or_whole_deposit_can_change_the_claim_route` calculates the lapsed share and checks both sides of the cutoff. The model assumes no higher bank-selected threshold and keeps unrelated eligibility conditions outside that comparison.

### 6. The opening deposit cutoff and its document route disagree at equality

Paragraph 287 limits the simplified procedure to amounts below the threshold. Paragraphs 288–289 use inclusive wording for the document route and the bar on third-party surety. Paragraph 290 addresses amounts above the threshold. The same boundary wording appears across all seven current editions. With a threshold of ₹15 lakh or ₹5 lakh, depending on bank class, a claim at the exact threshold fails the opening condition and meets the inclusive document instruction. The inclusive wording provides a textual basis for accepting an otherwise eligible claim. [Commercial-bank paragraphs 283 and 287–290](https://www.rbi.org.in/scripts/NotificationUser.aspx?Id=13140) · [Rural co-operative bank paragraphs 263 and 267–270](https://www.rbi.org.in/Scripts/BS_ViewMasDirections.aspx?id=12987) · [Seven-edition comparison](data/bank-nomination-and-claims/rbi-thresholds.csv)

**Lean.** `a_deposit_at_the_limit_fails_the_opening_test_but_meets_up_to` proves the comparison for any natural-number cutoff, including a higher cutoff chosen by a bank. Nomination status, any dispute, and any court order must be considered separately.

### 7. The simplified locker test can overlap the will procedure

Paragraph 308 requires no dispute and joins the absence of a nomination, the absence of a joint mandate, and the absence of a will with alternatives. A sole hirer who left an undisputed will and no nomination satisfies the no-nomination alternative. Paragraphs 310–311 give a specific will procedure, including discretion to dispense with probate under stated conditions. The simplified wording also reads literally as including an undisputed case with a usable nomination simply because there is no will. The heading and more specific procedures help resolve the overlap. [RBI paragraphs 299–300 and 308–312](https://www.rbi.org.in/scripts/NotificationUser.aspx?Id=13140)

**Lean.** `simplified_locker_wording_can_admit_an_undisputed_will_case` evaluates the express alternatives for a claim governed by an undisputed will with no nomination and for a claim with a nomination and no will. It checks entry conditions as printed and leaves the priority of the procedures open.

## References and forms

### 8. Rural co-operative bank disclaimers cite the affidavit annex

Paragraphs 268(5) and 289(4) both direct non-claiming heirs to Annex IX for a disclaimer. The contents table identifies Annex VIII as the disclaimer and Annex IX as the declaration or affidavit. Both operative document lists also use Annex IX for independent evidence of heirship. The two documents have different signatories and functions in those lists. [Rural Co-operative Banks directions, contents and paragraphs 268 and 289](https://www.rbi.org.in/Scripts/BS_ViewMasDirections.aspx?id=12987)

**Lean.** `rural_cooperative_disclaimer_citations_point_to_the_affidavit` matches the two citations to the documented affidavit annex and checks the mismatch against the listed disclaimer annex.

### 9. Urban co-operative bank surety cites the disclaimer annex

Paragraph 220 permits an urban co-operative bank to call for third-party surety in the above-threshold deposit route that uses heirship evidence. It cites Annex VIII. The contents table assigns the deposit bond and surety to Annex VII and assigns Annex VIII to a non-claiming heir's disclaimer. The same paragraph separately imports the disclaimer requirement through paragraph 218(5). [Urban Co-operative Banks directions, contents and paragraphs 218 and 220](https://www.rbi.org.in/SCRIPTS/BS_ViewMasDirections.aspx?id=13013)

**Lean.** `urban_cooperative_deposit_surety_citation_points_to_the_disclaimer` checks the cited annex against both form titles. Its premise is the branch in which a bank chooses to ask for surety.

### 10. Urban locker inventory cites a safeguards paragraph for its documents

Paragraph 235 makes inventory arrangements follow receipt of documents identified as coming from paragraph 234. Paragraph 234 provides safeguards concerning evidence, restraints and the trustee role. Paragraph 233 lists the signed claim form, death certificate and identity document. The neighboring paragraphs still apply. The explicit reference for when to arrange inventory points to the safeguards provision. [Urban Co-operative Banks directions, paragraphs 233–235](https://www.rbi.org.in/SCRIPTS/BS_ViewMasDirections.aspx?id=13013) · [Commercial-bank paragraphs 303–305](https://www.rbi.org.in/scripts/NotificationUser.aspx?Id=13140)

**Lean.** `urban_cooperative_inventory_cites_safeguards_in_place_of_claim_document_list` verifies the reference destination and its difference from the separately numbered document list.

### 11. Urban safe-custody routes both cite the locker inventory

Urban co-operative bank paragraphs 237 and 244 direct banks to Annex X when returning articles left in safe custody. The contents table reserves Annex X for a locker inventory and identifies Annex XI as the inventory for articles kept in safe custody. Section 45ZC(3) requires a signed inventory before the articles are returned. [Banking Regulation Act, section 45ZC](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_2_11_00002_194910_1517807317779&filename=a1949-10.pdf&type=actfile#page=73) · [Urban Co-operative Banks directions, contents and paragraphs 237 and 244](https://www.rbi.org.in/SCRIPTS/BS_ViewMasDirections.aspx?id=13013)

**Lean.** `urban_cooperative_safe_custody_routes_cite_the_locker_inventory` matches the two operative citations to the locker inventory title and verifies the listed safe-custody inventory has a different number.

### 12. Urban locker valuation cites the deposit indemnity

Paragraph 243 requires an independent valuer's locker valuation to be recorded in the bond identified as Annex VII where a bond is required. Annex VII is the deposit bond. Annex XII is the indemnity for handing over locker contents or safe-custody articles. Paragraph 243 exempts claims settled on specified legal documents from the bond requirement. [Urban Co-operative Banks directions, contents and paragraph 243](https://www.rbi.org.in/SCRIPTS/BS_ViewMasDirections.aspx?id=13013) · [Commercial-bank paragraph 313](https://www.rbi.org.in/scripts/NotificationUser.aspx?Id=13140)

**Lean.** `urban_cooperative_locker_indemnity_citation_points_to_the_deposit_bond` verifies the mismatch for claims that require the indemnity.

### 13. Payments-bank document range extends past the end of its directions

For above-threshold deposit claims using heirship evidence, payments-bank paragraph 226 cites a range starting at 224(1) and ending at 288(5). Paragraph 224 contains the document list. The directions end at paragraph 263. In the commercial-bank version, the corresponding range uses paragraph 288 for both endpoints. The payments-bank endpoint gives readers no valid provision for the end of the required list. [Payments Banks directions, paragraphs 224, 226 and 263](https://www.rbi.org.in/scripts/BS_ViewMasDirections.aspx?id=13089) · [Commercial-bank paragraphs 288 and 290](https://www.rbi.org.in/scripts/NotificationUser.aspx?Id=13140)

**Lean.** `payment_bank_document_range_ends_beyond_its_last_paragraph` checks the cited start and that the cited endpoint is greater than the last numbered paragraph.

## Timing and public bank instructions

### 14. The locker compensation clock ends at processing and contact

Paragraph 319 requires deposit settlement within 15 calendar days of receiving all required documents. Paragraph 320 requires processing a locker or safe-custody claim and contacting the claimant to arrange an inventory within that period. The ₹5,000 daily compensation in paragraph 322 refers to the paragraph 320 deadline. The inventory and handover duties remain under paragraphs 305 and 313. Those provisions do not set a date for actual access measured from delivery of a complete claim. [RBI paragraphs 305, 313 and 319–322](https://www.rbi.org.in/scripts/NotificationUser.aspx?Id=13140)

**Lean.** `timely_locker_contact_can_precede_delivery_outside_fifteen_days` assumes the bank processes and contacts on day 14 and inventories and hands over on day 45. The timeline satisfies the express contact deadline and places delivery after it. The proof is confined to the paragraph 320 clock.

### 15. Central Bank of India's online instructions narrow the published branch choice

RBI paragraph 318 allows online claimants to show originals at any branch if the bank requires verification. Central Bank of India's policy section 6.1(d) repeats that rule. In the same section, the customer portal steps direct the claimant to visit the concerned branch with originals. Reading the operational instruction as the designated branch requirement gives a different result for another branch. The policy as published gives no explanation reconciling those instructions. [RBI paragraph 318](https://www.rbi.org.in/scripts/NotificationUser.aspx?Id=13140) · [Central Bank of India policy, PDF page 17](https://centralbank.bank.in/sites/default/files/2026-06/b.Policy_for_Settlement_of_Claims_of_Deceased_Depositors_Missing_Persons_and_Return_of_Articles_in_Safe_Deposit_Lockers.pdf#page=17)

**Lean.** `online_original_verification_at_another_branch_has_different_textual_treatment` compares the any-branch rule with the designated-branch reading of the portal instruction. The witness assumes an online claim, a request for the originals, and a branch other than the one concerned.

### 16. The bank's missing-person policy includes the exact RBI default cutoff

RBI paragraph 298 describes a police-document alternative to a civil-death order for claims below ₹1 lakh, with power for a bank to fix a higher threshold. Central Bank of India's policy section 3.5(c) uses inclusive wording at ₹1 lakh, and subsection (d) places the court-order route above that amount. A claim of exactly ₹1 lakh therefore meets the stated bank cutoff and falls outside the regulator's strictly below-default wording. A higher limit validly fixed under the direction could cover the amount. [RBI paragraph 298](https://www.rbi.org.in/scripts/NotificationUser.aspx?Id=13140) · [Central Bank of India policy, PDF page 12](https://centralbank.bank.in/sites/default/files/2026-06/b.Policy_for_Settlement_of_Claims_of_Deceased_Depositors_Missing_Persons_and_Return_of_Articles_in_Safe_Deposit_Lockers.pdf#page=12)

**Lean.** `exact_missing_person_cutoff_meets_bank_policy_but_fails_rbi_default` compares the stated ₹1 lakh thresholds for a claim of that exact amount. It assumes application of the RBI default and makes no finding about any further threshold the bank has adopted.

### 17. Central Bank of India's locker affidavit assumes intestacy in a will procedure

The bank may use discretion to act on an undisputed locker will without requiring probate. Its policy section 4.2.2(a) then imports section 4.2.1(b)(iv)–(v), including the alternative of the Annex I-E affidavit when the claimant lacks a legal-heir certificate. The prescribed affidavit states that the customer died intestate and identifies the persons entitled under intestate succession. A valid will disposing of the locker defeats that premise. A legal-heir certificate or a different applicable document route may allow the claim to proceed. [Central Bank of India policy, PDF pages 14–15](https://centralbank.bank.in/sites/default/files/2026-06/b.Policy_for_Settlement_of_Claims_of_Deceased_Depositors_Missing_Persons_and_Return_of_Articles_in_Safe_Deposit_Lockers.pdf#page=14) · [Annex I-E, PDF page 40](https://centralbank.bank.in/sites/default/files/2026-06/b.Policy_for_Settlement_of_Claims_of_Deceased_Depositors_Missing_Persons_and_Return_of_Articles_in_Safe_Deposit_Lockers.pdf#page=40)

**Lean.** `bank_lockers_affidavit_cannot_truthfully_declare_intestacy_for_the_example_will` checks the incompatibility between that statement and the assumed valid will disposing of the locker. It assumes the claimant seeks to rely on the stock affidavit in the discretionary route.

## Replay

The [source manifest](data/bank-nomination-and-claims/sources.csv) pins 22 sources, including 24 selected PDF pages across six PDFs. It records the public URL, selected pages and SHA-256 for each raw source. The two section transcriptions come from the India Law corpus snapshot. The [source checklist](data/bank-nomination-and-claims/source-checklist.csv) records 68 positive and negative text tests. The [annex comparison](data/bank-nomination-and-claims/rbi-annex-checks.csv) checks 42 operative citations against the official titles in all seven contents tables. The regulator's contents tables and numbered directions supply the evidence for annex-address findings. Some directly linked RBI annex PDFs were unavailable. Finding 17 uses the published text of the bank's own affidavit.

The pass examines reference targets, document forms, numerical boundaries, eligibility conditions and deadlines. Its corpus screen reviewed 96,813 pinned records and logged 98 term matches by source and category. Term matches are leads. Confirmation uses the specific official instruments and surrounding provisions. This is a subject-specific pass within the wider Indian legislative audit. [Corpus coverage](data/bank-nomination-and-claims/corpus-coverage.csv) · [Corpus mentions](data/bank-nomination-and-claims/corpus-mentions.csv) · [Nationwide methodology and coverage](EXPANDED-AUDIT.md)

Run the commands below from the locations indicated. Use the pinned source files in a documents directory, with extracted PDF text alongside each PDF. The [paginated extractor](tools/extract_paginated_pdf_text.swift) produces the expected page separators. See the [audit index](README.md) for the pinned corpus and Lean library revisions.

```sh
# From India Law
python3 vulnerabilities/tools/scan_bank_nomination_and_claims.py \
  /path/to/pinned-india-law /path/to/bank-source-files \
  vulnerabilities/data/bank-nomination-and-claims /tmp/bank-audit-replay

# From global-law/lean-proofs, with Lean 4.35.0
lake env lean -DwarningAsError=true \
  /path/to/india-law/vulnerabilities/lean/IndiaBankNominationAndDeceasedClaims.lean
```
