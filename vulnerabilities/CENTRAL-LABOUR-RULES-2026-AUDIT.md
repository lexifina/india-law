# The 2026 central labour rules and their parent Codes

This pass checks the four central rulebooks notified in May 2026 against the Labour Codes, the prescribed forms and later corrections. It records ten source-verified findings and their [Lean proofs](lean/IndiaCentralLabourRules2026.lean). The review used sources available through 9 December 2026. The July wages corrigendum changes the short title to the Wages (Central) Rules, 2026. The June social security corrigendum corrects a grade in the Hindi text. [Central labour instruments](https://www.labour.gov.in/offerings/schemes-and-services/details/labour-codes-gzNzQzMtQWa) · [Wages corrigendum](https://egazette.gov.in/WriteReadData/2026/274525.pdf) · [Social security corrigendum](https://egazette.gov.in/WriteReadData/2026/273187.pdf)

## Wages

### 1. The general wages return borrows a form with a narrower definition

Wages rule 48 requires electronic returns from every employer of an establishment to which the Wages Code applies, using the Occupational Safety, Health and Working Conditions forms. Section 2(m) of the Wages Code defines an establishment without a numerical threshold. Section 2(v) of the Occupational Safety Code ordinarily requires ten workers for a business establishment, with distinct treatment for mines, docks and notified hazardous activities. The annual return in Occupational Safety rule 74 is Form XVII. Its instructions expressly adopt the Occupational Safety Code definition. An ordinary business with five workers for which the Central Government is the appropriate government can therefore be within the wages rule's wording while outside the imported form's own definition. Reading rule 48 to borrow the form format for the broader Wages Code class could resolve that question. [Wages rule 48](https://www.labour.gov.in/static/uploads/2026/05/6eb0c35ba63b776487a025e5123b6b12.pdf#page=50) · [Wages Code, section 2](https://www.indiacode.nic.in/bitstream/123456789/15793/1/aA2019-29.pdf) · [Occupational Safety Code, section 2(v)](https://www.indiacode.nic.in/bitstream/123456789/22041/1/2020-37.pdf) · [Occupational Safety rule 74](https://www.labour.gov.in/static/uploads/2026/05/ee246f790cad0b8e99c3828f34fa09a6.pdf#page=194) · [Form XVII instructions](https://www.labour.gov.in/static/uploads/2026/05/ee246f790cad0b8e99c3828f34fa09a6.pdf#page=287)

**Lean.** `wages_imports_a_return_with_a_narrower_establishment_definition` checks the five-worker example and the ten-worker boundary. It assumes an otherwise covered business and no Occupational Safety Code threshold exception. The model checks scope in the printed texts and leaves the filing system and any interpretation of the incorporation open.

### 2. The wages appeal rule adds a claim deposit to the employer's appeal

Section 49(1) of the Wages Code permits an aggrieved person to appeal a claim order within ninety days, with late admission for sufficient cause. Rule 50(1) makes admission of an employer's appeal depend on depositing the claim amount at filing. Section 49 itself specifies the form and manner of appeal without setting a deposit. PRS Legislative Research previously raised the question whether the additional condition falls within the delegated power. The rule's expression “claim amount” also raises a question when the claim is larger than the award. [Wages rule 50 and Form III](https://www.labour.gov.in/static/uploads/2026/05/6eb0c35ba63b776487a025e5123b6b12.pdf#page=51) · [Wages Code, section 49](https://www.indiacode.nic.in/bitstream/123456789/15793/1/aA2019-29.pdf) · [PRS review](https://prsindia.org/billtrack/code-on-wages-central-rules-2026)

**Lean.** `wage_rule_adds_a_deposit_to_a_timely_employer_appeal` checks that filing on day 45 fits the Code's time limit. On a literal ₹80,000 claim, both no deposit and a ₹40,000 deposit fall short of the rule's condition. It assumes an otherwise eligible appellant and treats the original claim as the deposit base for that example.

### 3. Post-prosecution wage compounding names an administrative recipient

After prosecution has begun, Wages Code section 56(6) directs the compounding officer to notify the court where the case is pending. That notice is the stated trigger for discharge. Rule 54(5) instead directs a copy of the order to the officer appointed under section 53(1), who conducts administrative penalty enquiries, for action under section 56(6). Sending the copy to that officer supplies the step specified by the rule. The Code still requires notification of the pending court. [Wages rule 54(5)](https://www.labour.gov.in/static/uploads/2026/05/6eb0c35ba63b776487a025e5123b6b12.pdf#page=52) · [Wages Code, sections 53 and 56](https://www.indiacode.nic.in/bitstream/123456789/15793/1/aA2019-29.pdf)

**Lean.** `wage_compounding_rule_names_a_different_recipient_from_the_code` checks the two designated recipients for an offence compounded after a prosecution starts. It compares the role named by each instrument and assumes the recorded identities.

## Industrial relations

### 4. The Tribunal filing rule starts its clock before a later receipt

Industrial Relations Code section 53(6) gives a party ninety days after receiving the failed-conciliation report to apply to the Tribunal. Central rule 23(9) gives ninety days from the date of the report and refers to sub-rule (5). Rule 23(4) covers uploading and forwarding the report. Rule 23(5) addresses making it accessible on the portal. The date on a report, its publication on the portal and service by post can be different events. The earlier Bihar and Maharashtra audits found the related date-of-report problem in their own rules. [Central rule 23](https://www.labour.gov.in/static/uploads/2026/05/f05a2c220dcdec0ea9c55e84d9ff791f.pdf#page=64) · [Industrial Relations Code, section 53](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=33) · [State findings](BIHAR-LABOUR-RULES.md)

**Lean.** `conciliation_rule_cites_portal_access_and_uses_an_earlier_clock` checks both sub-rule addresses. It proves that whenever receipt occurs strictly after the report date, the rule's printed deadline comes before the Code's. It assumes those two recorded trigger events and makes no finding about when electronic access counts as receipt in a particular case.

## Social security

### 5. The ordinary gratuity notice can set payment after the statutory deadline

Section 56(2)–(3) of the Social Security Code obliges the employer to determine gratuity as soon as it becomes payable and arrange payment within thirty days from that date. The duty arises even without an application. Central rule 33(2)(a)(i) sets the latest date on an accepted-claim notice at thirty days after the employer receives the application. Rule 33(1) permits applications after entitlement arises. The two clocks allow different dates on the same claim, and section 56(4) ties interest to the Code's payment period. The employer can satisfy both by selecting a date within the statutory period where that remains possible. [Social Security rule 33](https://www.labour.gov.in/static/uploads/2026/05/49aa9b62c2125499c37399b90e969d67.pdf#page=173) · [Social Security Code, section 56](https://www.indiacode.nic.in/bitstream/123456789/16823/1/aA2020-36.pdf#page=47)

**Lean.** `gratuity_notice_can_set_payment_after_the_code_deadline` proves that whenever application receipt follows entitlement, the last date allowed by the rule's notice wording comes after the Code's last date. It checks the latest date available under the rule and assumes a later application.

### 6. The gratuity notice gives thirty days after an appeal

Central rule 33(11) allows thirty days after receipt of the original payment notice. Rule 33(12)(h) allows fifteen days following receipt of a modified notice issued to give effect to an appeal decision. Both use Form VIII. It supplies separate recitals for the original and post-appeal decisions and one thirty-day payment instruction. The modified notice can consequently give the employer a later date than the rule. The competent authority can adapt the form to reflect the applicable rule. [Original and modified notices, rule 33](https://www.labour.gov.in/static/uploads/2026/05/49aa9b62c2125499c37399b90e969d67.pdf#page=176) · [Form VIII](https://www.labour.gov.in/static/uploads/2026/05/49aa9b62c2125499c37399b90e969d67.pdf#page=215)

**Lean.** `central_gratuity_form_gives_thirty_days_after_an_appeal` uses receipt of the notice as day zero. It checks that payment on day twenty is within the printed form's period and after the modified-notice deadline in the rule. It assumes the authority uses the form without adapting the fixed payment instruction.

### 7. The final aggregator return describes the contribution cap differently

Social Security Code section 114(4) caps the contribution at five per cent of amounts paid or payable to gig and platform workers. The provisional Form XX repeats that base for the preceding year. The final Form XXI changes its caption to “liability of the aggregator” and omits the period from that field. An outstanding-balance reading would leave out amounts already paid. Rule 49(3) and section 114(4) supply the base for reconciling the two forms. The notified rate and commencement date matter independently under subsections (4) and (5). [Social Security rule 49](https://www.labour.gov.in/static/uploads/2026/05/49aa9b62c2125499c37399b90e969d67.pdf#page=191) · [Forms XX and XXI](https://www.labour.gov.in/static/uploads/2026/05/49aa9b62c2125499c37399b90e969d67.pdf#page=230) · [Social Security Code, section 114](https://www.indiacode.nic.in/bitstream/123456789/16823/1/a2020-36.pdf#page=68)

**Lean.** `balance_only_reading_of_aggregator_form_loses_paid_amounts` assumes ₹100,000 was paid during the period and no balance is outstanding. The statutory cap is ₹5,000 in the example, compared with zero under the balance-only reading. This models the cap under two readings of the field. The applicable rate and a particular liability fall outside the calculation.

## Occupational safety and working conditions

### 8. The ambulance qualification refers to the mine equipment clause

In Occupational Safety rule 55, clause (iv) requires a full-time medical practitioner to lead the ambulance room. Clause (v) describes the required qualification by pointing to clause (iii), which specifies equipment for ambulance rooms in mines. The immediately preceding appointment clause supplies the corresponding practitioner requirement. [Occupational Safety rule 55](https://www.labour.gov.in/static/uploads/2026/05/ee246f790cad0b8e99c3828f34fa09a6.pdf#page=180)

**Lean.** `ambulance_qualification_points_to_the_equipment_clause` matches the printed locator to the equipment clause and locates the appointment obligation one clause later. It assumes the transcribed clause numbers and subjects.

### 9. Medical qualification rules still name the repealed Medical Council Act

Occupational Safety rules 54, 55 and 63 retain the Indian Medical Council Act, 1956 in their qualification wording. Rules 55 and 63 specifically cite its schedules and conditions and also mention the National Medical Commission Act, 2019 as an alternative. S.O. 3263(E) repealed the 1956 Act from 25 September 2020 under section 60 of the 2019 Act. Rules 81 and 178 use the 2019 Act's framework directly. Repeal savings are material to recognition already granted, and General Clauses Act section 8 can affect references to re-enacted provisions. The issue is the continued use of the earlier legislation in requirements newly published in 2026. [Rules 54 and 55](https://www.labour.gov.in/static/uploads/2026/05/ee246f790cad0b8e99c3828f34fa09a6.pdf#page=177) · [Rule 63](https://www.labour.gov.in/static/uploads/2026/05/ee246f790cad0b8e99c3828f34fa09a6.pdf#page=185) · [Rule 81](https://www.labour.gov.in/static/uploads/2026/05/ee246f790cad0b8e99c3828f34fa09a6.pdf#page=195) · [S.O. 3263(E)](https://egazette.gov.in/WriteReadData/2020/221940.pdf#page=1) · [National Medical Commission Act, section 60](https://www.indiacode.nic.in/bitstream/123456789/15316/1/nmc_act2019.pdf#page=26)

**Lean.** `central_safety_rules_retain_a_repealed_medical_qualification_reference` checks the dates of the earlier Act's repeal and of the new rulebook, and compares the Act years named by the ambulance qualification and the mine medical officer rule. It assumes the transcribed citations and repeal notice. Recognition of any particular qualification depends on the savings and applicable rules.

### 10. The annual employer return includes a contractor's half-yearly form

Occupational Safety rule 72(5) lists Forms XVII and XVIII in the yearly return instruction for employers to which the Code applies. Rule 74 names Form XVII for the annual establishment return. Rule 98(7) and Form XVIII make that form a contractor's half-yearly return, due within thirty days after each half-year. Form XVIII requires contractor details and signature. Applying rule 72(5)'s list to an employer outside contracting work raises a scope question. Reading the form list with the specific rule and form supports applying Form XVIII only to the contractor's own half-yearly return. [Rule 72](https://www.labour.gov.in/static/uploads/2026/05/ee246f790cad0b8e99c3828f34fa09a6.pdf#page=193) · [Rule 74](https://www.labour.gov.in/static/uploads/2026/05/ee246f790cad0b8e99c3828f34fa09a6.pdf#page=194) · [Rule 98](https://www.labour.gov.in/static/uploads/2026/05/ee246f790cad0b8e99c3828f34fa09a6.pdf#page=203) · [Form XVIII](https://www.labour.gov.in/static/uploads/2026/05/ee246f790cad0b8e99c3828f34fa09a6.pdf#page=303)

**Lean.** `occupational_rule_includes_a_contractor_form_in_the_general_return` checks that rule 72(5)'s list includes Form XVIII, that the form is for a contractor, and that the yearly and half-yearly cycles differ. It assumes the printed reporting instructions and evaluates their scope independently of practice on the portal.

## Coverage and replay

The four rulebooks total 738 PDF pages. The English pass processes 380 pages and indexes 358 rules and 84 distinct form labels. It reuses the repository's [delegated-rules scanner](tools/scan_delegated_rules.py) for references to rules, forms and the parent Codes and for possible duplicate subsection labels. All 17 machine candidates have a recorded disposition. For example, the occupational safety Form XI citation resolves to rule 7(2), whose printed opening has no space between the number and the first word. External and suffixed citations explain several other flags. The findings also come from comparing adjacent clauses and forms with the Codes. This pass checks the four main rulebooks and selected related Gazette corrections. Separate schemes, detailed sectoral orders, and later notifications extend beyond the recorded coverage. [Coverage](data/central-labour-rules-2026/analysis.csv) · [Candidates](data/central-labour-rules-2026/candidates.csv) · [Dispositions](data/central-labour-rules-2026/reviewed-candidates.csv)

Use the filenames and Ministry PDFs in the [sources manifest](data/central-labour-rules-2026/sources.csv). The versioned heading indexes supply rule and form boundaries in the paginated English text. Use `pypdf` 7.3.1 and the India Law corpus at commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. Use Lean 4.35.0 with the Global Law library at `f2c98dd20ed447881b3e22f94c51c840faf89025`.

```sh
python3 vulnerabilities/tools/extract_layout_pdf_text.py downloaded-pdfs/*.pdf
python3 vulnerabilities/tools/scan_delegated_rules.py \
  vulnerabilities/data/central-labour-rules-2026/sources.csv downloaded-pdfs india-law/central/acts replay
cmp vulnerabilities/data/central-labour-rules-2026/analysis.csv replay/analysis.csv
cmp vulnerabilities/data/central-labour-rules-2026/candidates.csv replay/candidates.csv

proof="$PWD/vulnerabilities/lean/IndiaCentralLabourRules2026.lean"
(
  cd global-law/lean-proofs
  lake build +LegalProofs.History
  lake env lean -DwarningAsError=true "$proof"
)
```
