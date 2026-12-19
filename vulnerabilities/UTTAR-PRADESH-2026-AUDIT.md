# Uttar Pradesh's 2026 Gazettes and implementing rules

This pass adds eighteen findings and [Lean proofs](lean/IndiaUttarPradesh2026Audit.lean). It covers the October legal metrology and building regulations, the enacted shops amendment and the four final State labour rulebooks. It traces the affected provisions to the current Union or State parent Act and compares the English Gazette with the Hindi text where the finding depends on translation. Sources were checked through 9 December 2026.

## Legal metrology

The Union amendments to the Legal Metrology Act took effect on 1 May 2026 under S.O. 2103(E). Uttar Pradesh published the final Enforcement Second Amendment Rules on 10 October. The 15 July Gazette was the draft of that amendment. The separate July test-centre rules were also published in draft form for comments. [Commencement](https://consumeraffairs.gov.in/public/upload/files/2026.4.27%20JV%20Act%202026%20for%20LM%20Act_1777348587.pdf#page=2) · [Final Enforcement Rules](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-10.c_202611251313565661/pdf/#page=15) · [July draft](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-07-15.c_202607181534432259/pdf/) · [July test-centre draft](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-07-15.c_202607171234531593/pdf/#page=11)

### The conversion fee gives conflicting instructions for partial years

Schedule IV item 6 describes a credit for an unexpired year or part of a year. The formula in the same row and the calculation in Form RC-Conv use full unexpired years. With six months left and a positive former annual fee, counting only completed years gives zero credit. A proportional calculation credits part of the annual fee. [Schedule IV, item 6](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-10.c_202611251313565661/pdf/#page=21) · [Conversion form](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-10.c_202611251313565661/pdf/#page=20)

`uttar_pradesh_metrology_conversion_drops_months_under_the_printed_formula` assumes six months unexpired and a positive former annual fee. It proves a positive credit under proportional treatment and zero under the full-years formula. It leaves the treatment of part-years and the assessed fee to the controlling interpretation.

### Both conversion fees refer to disciplinary rules

Schedule IV items 6 and 7 refer to Rule 12(2) and Rule 12(1), respectively. These govern revocation and suspension. Rule 28(2) supplies the early conversion procedure and points to item 6. Rule 28(3) supplies conversion after expiry and points to item 7. Form RC-Conv also points to Rule 28(2) and (3). [Rule 12](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-10.c_202611251313565661/pdf/#page=17) · [Rule 28(2)](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-10.c_202611251313565661/pdf/#page=18) · [Rule 28(3)](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-10.c_202611251313565661/pdf/#page=19) · [Conversion form](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-10.c_202611251313565661/pdf/#page=20) · [Fee items](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-10.c_202611251313565661/pdf/#page=21)

`uttar_pradesh_metrology_fee_items_point_to_disciplinary_rules` takes the printed references and checks their subjects against the two provisions that expressly impose the conversion fees.

### The Union records offence omits words that would set a minimum fine

The enacted English substitution in section 31 says the later-offence fine “shall not be fifty thousand rupees” and sets a ceiling of one lakh. Adjacent sections 34 and 35 use an express lower bound. The April corrigendum addressed other entries. The State compounding table also uses ₹50,000 for a repairer under the later-offence tier, which makes the printed amount pertinent when distinguishing compounding from sentencing. The drafting discrepancy had already been independently reported. [Enacted Union provision, item 66(J)](https://consumeraffairs.gov.in/public/upload/files/2026.4.8%20Jan%20Vishwas%20Act%202026_1777014709.pdf#page=147) · [April corrigendum](https://www.gazettetracker.com/g/CG-DL-E-22042026-271980) · [State Schedule XI](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-10.c_202611251313565661/pdf/#page=24) · [Prior review](https://indusdesk.com/legal-metrology/insights/improvement-notices-for-first-legal-metrology-offenses-from-may-1/)

`legal_metrology_records_fine_differs_between_exclusion_and_minimum` compares the literal exclusion of ₹50,000 with a reading that sets that amount as the minimum. It proves that the two readings reverse the treatment of ₹50,000 and ₹49,999. It makes no determination about sentencing or the validity of a compounding amount.

## Industrial area building regulations

### The published regulation leaves the maker's identity blank

The October Gazette leaves a blank before “Authority” in the making clause and in the title. Clause 1.1(iii) lists several industrial development authorities. Section 19 of the parent Act empowers the Authority to make regulations with prior State approval. The State's Invest UP site calls the text model regulations, and UPEIDA lists them as effective for its area. The maker's identity in the published clause is distinct from adoption or approval shown by other instruments. [Gazette, first page](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-12.c_202611261548187059/pdf/#page=1) · [Parent Act, section 19](https://www.indiacode.nic.in/bitstream/123456789/17771/3/upiadact_1976_english.pdf#page=15) · [Invest UP listing](https://invest.up.gov.in/model-building-regulations/) · [UPEIDA listing](https://upeida.up.gov.in/en/article/guidelines-policies)

`uttar_pradesh_building_gazette_leaves_the_regulation_maker_blank` takes the issuing name field in that English making clause and verifies that it contains no authority name. It does not resolve which adoption instruments apply to an individual authority.

### Certified filing and deemed sanction give different start dates

Clause 2.7.4.1 first says the applicant may commence construction after filing an application certified under Appendix 4. Its proviso describes commencement after written intimation when no decision has been communicated within sixty days. Clause 2.7.4.3 uses a sixty-day period and a further twenty-day window for written notice before treating the permit as deemed sanctioned. Project-specific exemptions and special routes can matter. The discrepancy concerns a certified application where the same application is treated as awaiting the ordinary decision. [Clauses 2.7.4.1–2.7.4.3](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-12.c_202611261548187059/pdf/#page=25)

`uttar_pradesh_building_start_clauses_differ_before_sixty_days` assumes a qualifying certified filing, uses the same application date in both readings and chooses a day before sixty days have elapsed. It checks that the filing-only reading reaches that day and the deemed-sanction reading does not.

### The plan-check and deemed-sanction clauses prescribe distinct sanctions

Clause 2.7.3.5 prescribes five years of blacklisting when a test check finds a violation in a submitted plan. Clause 2.7.4.3 prescribes a warning on a first violation and one year of blacklisting on a second for technical persons who prepared a plan in the deemed-sanction context. The same deemed-sanction plan can be submitted for approval and later checked. Deciding which rule controls matters for the person who prepared it. [Clauses 2.7.3.5 and 2.7.4.3](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-12.c_202611261548187059/pdf/#page=25)

`uttar_pradesh_building_rules_prescribe_distinct_professional_sanctions` takes the stated sanctions and assumes that the violation fits both clauses. It verifies the five-year result in the first clause and the different first- and second-violation results in the second.

## Shops and commercial establishments

### A newly covered shop can reach twenty employees after its registration clock has elapsed

Act 12 of 2026 adds an exemption for shops or commercial establishments employing fewer than twenty employees. Section 4-B(1), as substituted, requires an owner with twenty or more employees to register within six months of commencing business. It gives no separate starting event for a shop that grows from below twenty after six months. The amendment operates from the date its 2025 predecessor ordinance was promulgated and saves action taken under that ordinance. [Commencement and saving](https://indiacode.gov.in/server/api/core/bitstreams/419c5745-d1b0-4129-b8d9-53713d62eeeb/content#page=1) · [Threshold and registration](https://indiacode.gov.in/server/api/core/bitstreams/419c5745-d1b0-4129-b8d9-53713d62eeeb/content#page=2) · [Ordinance history](https://indiacode.gov.in/server/api/core/bitstreams/419c5745-d1b0-4129-b8d9-53713d62eeeb/content#page=4)

`uttar_pradesh_shop_can_reach_registration_threshold_after_the_opening_clock` takes a shop that starts below twenty and reaches twenty more than six months after opening. It checks that the coverage boundary is crossed when the opening-based clock has already elapsed. A reading that starts time on entry into coverage would use a different trigger.

## Code on Wages rules

### The form index gives four wrong sub-rule addresses

In Rule 41(1), the table sends Form IV to Rule 44(1), Form V to Rule 44(5)(i), Form VI to Rule 44(6)(i) and Form VIII to Rule 45(3). The operative rules use those respective forms in Rules 44(2), 44(1), 44(4) and 45(2). Rule 44 ends at sub-rule (4). [Form index and claims procedure](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-12.c_202609151326269096/pdf/#page=58) · [Appeal notice rule](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-12.c_202609151326269096/pdf/#page=59)

`uttar_pradesh_wages_forms_table_has_four_wrong_rule_addresses` takes the form subjects and their two sets of references. It checks the same form subjects in both lists and verifies that each table address differs from its operative address.

### The English appeal deposit proviso loses the named party

Rule 45(1) in English says “no appeal by an implied shall be admitted” without depositing the claim amount. The corresponding Hindi proviso names the employer. The main clause and section 49(1) of the Code describe an appeal by an aggrieved person. The identity of the party subject to the extra condition depends on recovering the omitted term in the English text. [Hindi rule 45](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-12.c_202609151326269096/pdf/#page=15) · [English proviso](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-12.c_202609151326269096/pdf/#page=59) · [Code, section 49](https://www.indiacode.nic.in/bitstream/123456789/15793/1/aA2019-29.pdf#page=23)

`uttar_pradesh_english_wage_appeal_proviso_loses_the_hindi_appellant` assumes the English fragment fails to identify one of the parties and that the Hindi text means employer. It checks the printed English word and the difference in the named appellant. It does not determine whether the deposit requirement is valid.

## Industrial Relations rules

### The tribunal clock uses the report date instead of receipt

Rule 46(1) allows ninety days from the date of the failed-conciliation report. Section 53(6) of the Code gives ninety days from receipt by the concerned party. Rule 45(4) allows the report to be forwarded electronically, by post or in person, so dispatch and receipt do not have to coincide. [State rules 45 and 46](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-10-16.c_202611201614442242/pdf/#page=88) · [Code, section 53](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=33)

`uttar_pradesh_tribunal_rule_starts_the_clock_before_report_receipt` assumes the party receives the report later than its date. It exhibits a filing day inside the Code's window and after the rule's deadline.

## Social Security rules

### Fixed-term gratuity uses a rounded year where the Code calls for a proportion

Rule 53(1)(a) gives an eligible fixed-term employee fifteen days' wages for every completed year or part in excess of six months. The final proviso to section 53(2) of the Union Code requires pro-rata gratuity for fixed-term employees. At exactly eighteen months, the State formula counts one year, while proportional treatment counts one and a half. [State rule 53](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609151453443154/pdf/#page=114) · [Code, section 53(2)](https://www.indiacode.nic.in/bitstream/123456789/16823/1/a2020-36.pdf#page=42)

`uttar_pradesh_fixed_term_gratuity_rounding_differs_from_pro_rata_at_eighteen_months` assumes eligible fixed-term service of eighteen months, the same daily wage and no statutory cap binding the example. In half-day wage units it checks 30 versus 45, equivalent to fifteen versus twenty-two and a half days' wages.

### The gratuity notice can name a payment date after the statutory deadline

Rule 53(2)(a)(i) directs the employer to name a payment date no later than thirty days after receiving the claim. Section 56(2) requires the employer to determine gratuity whether or not an application has been made. Section 56(3) measures the thirty days from when gratuity becomes payable. If the claim arrives later, the rule's notice date can fall after the Code's deadline. [Notice rule](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609151453443154/pdf/#page=115) · [Code, section 56](https://www.indiacode.nic.in/bitstream/123456789/16823/1/a2020-36.pdf#page=44)

`uttar_pradesh_gratuity_notice_can_set_a_date_after_the_code_deadline` assumes an application arrives after the payable date. It checks that adding thirty days to each event preserves the difference. The Code's payment duty applies independently of the later notice date.

### The construction cess appeal form cites a rule on insurance judges

Form XXXVII(A) correctly names Rule 80 for a construction cess appeal. Its cost-estimate field instead requests original documents “as per Rule 41”. Rule 41 covers appointment and service conditions of Employees' Insurance Court judges. Rule 80 and the cost field itself provide the relevant directions for an appeal. [Form XXXVII(A)](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609151453443154/pdf/#page=168) · [Rule 41](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609151453443154/pdf/#page=105) · [Rule 80](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609151453443154/pdf/#page=127)

`uttar_pradesh_cess_appeal_documents_point_to_insurance_court_judges` checks the rule addresses in the form caption and its documentary instruction against the respective subjects.

## Occupational Safety, Health and Working Conditions rules

### The site appraisal rule gives ninety days where the Code gives thirty

Rule 129 gives the site appraisal committee ninety days from receipt of a covered factory application to make a recommendation. Section 83(2) gives the committee thirty days from receipt. The State rule can govern the form of recommendation, and the Union Code supplies the deadline. [State rule 129](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609111323492100/pdf/#page=341) · [Code, section 83](https://www.indiacode.nic.in/bitstream/123456789/22041/1/a2020-37.pdf#page=51)

`uttar_pradesh_site_appraisal_rule_allows_sixty_additional_days` assumes both periods start on receipt of the same covered application. It verifies the sixty-day difference.

### Two provisions appear without their rule numbers

In the English text, the inspection-book provision after Rule 147 appears with two sub-rules and no top-level number. Rule 149 and Form 45 point to it as Rule 148. The plantation washing and related facilities provision between Rules 167 and 169 similarly lacks the top-level number 168. The headings and sequence identify the subjects despite the omitted labels. [Inspection book and Rule 149](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609111323492100/pdf/#page=351) · [Form 45](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609111323492100/pdf/#page=529) · [Plantation provision](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609111323492100/pdf/#page=357)

`uttar_pradesh_occupational_safety_has_two_unnumbered_rules` takes the two missing printed labels and the references to Rule 148 as input. It checks that the recorded targets are unnumbered and that the references agree on the intended rule.

### The inspection record margin cites a subsection that section 33 never contains

Rule 149's margin cites section 33(2)(zzq) of the Code. Section 33 contains a list of employer duties and no subsection (2). The adjacent inspection-book provision cites section 133(2)(zzq), the general entry for prescribing other matters. Rule 149's operative wording tells the inspector or medical officer to record the relevant breaches in the book. [Rule 149](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609111323492100/pdf/#page=351) · [Code, sections 33 and 133](https://www.indiacode.nic.in/bitstream/123456789/22041/1/a2020-37.pdf)

`uttar_pradesh_inspection_record_margin_points_to_an_absent_subsection` checks the two printed section numbers and the absence of subsection (2) in section 33. It does not determine the substantive power to prescribe inspection records.

### The industrial-premises renewal table points to establishment registration

The main caption of Form 36 names Rules 107(1) and 111(3) for issue and renewal of the beedi and cigar industrial-premises licence. The renewal entries on the same form refer to Rule 4, which governs establishment registration. Rule 111 supplies the renewal procedure and explicitly requires Form 36 for the renewed licence. [Form 36](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609111323492100/pdf/#page=519) · [Rule 111](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609111323492100/pdf/#page=330) · [Rule 4](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609111323492100/pdf/#page=291)

`uttar_pradesh_industrial_premises_renewal_table_points_to_establishment_registration` matches the renewal table's address to its actual subject and verifies the separate rule that governs renewal.

### The survey wage credit points to the employer's duties rather than the worker's

Rule 176(4) deems time spent by a worker undergoing an examination or furnishing information to be work time for wages and overtime. It cites sub-rule (2), which concerns the employer's provision of facilities and records. Sub-rule (3) requires the worker to undergo examination or furnish information. [Rule 176](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2026-08-27.c_202609111323492100/pdf/#page=360) · [Code, section 121](https://www.indiacode.nic.in/bitstream/123456789/22041/1/a2020-37.pdf)

`uttar_pradesh_survey_time_credit_points_to_employer_facilities` checks the subjects of the cited and applicable sub-rules. It verifies the mistaken address independently of how a wage claim would be decided.

## Coverage and reproduction

The [PDF manifest](data/uttar-pradesh-2026-review/pdf-sources.csv) pins seven Gazettes and 669 pages, including all four labour rulebooks' English page ranges. The [rule and form indexes](data/uttar-pradesh-2026-review/) cover 396 numbered rules and 150 form labels. The indexed review uses the printed sequence and checks candidate addresses against the Gazette. The PDF screen covers the schedules between the occupational-safety rules and forms. The rule and form screen skips those intervening schedules so their internal numbering does not produce false rule headings. The July metrology drafts, the parent Acts and other references support the version and authority checks. [PDF coverage](data/uttar-pradesh-2026-review/pdf-scan/analysis.csv) · [Rule and form coverage](data/uttar-pradesh-2026-review/analysis.csv) · [Rule and form candidates](data/uttar-pradesh-2026-review/candidates.csv)

Download the seven PDFs from the manifests and save them as `<document>.pdf` under `up-pdfs`. The [PDFKit extractor](tools/extract_paginated_pdf_text.swift) creates the four labour companions. PDFKit reads the beginning of Rule 130 before the continuation of Rule 128 and Rule 129 on physical page 341 of the occupational-safety rules. The preparation below restores the printed order and leaves the numbered page markers for the intervening schedules. The manifest pins the prepared companions. The shops PDF uses the project's [OCR tool](tools/ocr_pages.swift) on pages 1–4.

```sh
audit_tools=vulnerabilities/tools
audit_data=vulnerabilities/data/uttar-pradesh-2026-review
swiftc "$audit_tools/extract_paginated_pdf_text.swift" -o extract-pages
./extract-pages up-pdfs/*-rules-august.pdf up-pdfs/industrial-relations-final-october.pdf
python3 - <<'PY'
import re
from pathlib import Path

path = Path("up-pdfs/occupational-safety-rules-august.txt")
content = path.read_bytes()
start = content.index(b"--- PDF 341 ---\n") + len(b"--- PDF 341 ---\n")
end = content.index(b"--- PDF 342 ---\n", start)
split = content.index(b"\n(iv) safety measures proposed for handling of materials", start, end) + 1
content = content[:start] + content[split:end] + content[start:split] + content[end:]
pages = re.compile(rb"(?m)(^--- PDF (\d+) ---\n)(.*?)(?=^--- PDF |\Z)", re.S)
path.write_bytes(pages.sub(
    lambda page: page[1] + b"\n" if 361 <= int(page[2]) <= 467 else page[0], content
))
PY

python3 "$audit_tools/scan_delegated_rules.py" "$audit_data/rule-sources.csv" \
  up-pdfs central/acts up-rule-replay
python3 "$audit_tools/scan_state_amendment_schedules.py" "$audit_data/pdf-sources.csv" \
  up-pdfs up-pdf-replay --ocr-tool ./ocr-pages --ocr-cache up-ocr
cmp up-rule-replay/analysis.csv "$audit_data/analysis.csv"
cmp up-rule-replay/candidates.csv "$audit_data/candidates.csv"
cmp up-pdf-replay/analysis.csv "$audit_data/pdf-scan/analysis.csv"
cmp up-pdf-replay/candidates.csv "$audit_data/pdf-scan/candidates.csv"
```

The proofs use Lean 4.35.0 and the pinned Global Law `LegalProofs.History`. They check the dates, addresses, arithmetic and counterexamples after the Gazette facts are transcribed. The cases retain their stated conditions when applied to individual disputes.
