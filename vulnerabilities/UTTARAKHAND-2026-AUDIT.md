# Uttarakhand's 2026 Jan Vishwas Act and labour rules

This pass adds nineteen findings and [Lean proofs](lean/IndiaUttarakhand2026Audit.lean). It compares all seven entries in Uttarakhand Act 3 of 2026 with the parent Acts, and screens the published wage and industrial relations rules and forms. The two labour rulebooks were published on 25 August 2026 and specify commencement on publication. The Jan Vishwas Act was published on 13 April 2026 and provides for commencement at once. It repeals the 2025 ordinance and saves actions under it. Sources were checked through 9 December 2026. [Jan Vishwas Act](https://prsindia.org/files/bills_acts/acts_states/uttarakhand/2026/Act3of2026UK.pdf#page=10) · [Wage rules](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/202609241754770724.pdf) · [Industrial relations rules](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=79)

## Jan Vishwas Act

### The automatic fine increase lacks a stated base for fine ceilings

Section 3 increases fines and penalties by ten percent of the prescribed minimum after each three-year period. Schedule item 5 gives the economically weaker sections reservation offence a fine of up to ₹40,000, without specifying a minimum. Item 6 instead gives the organic agriculture offence a stated minimum of ₹50,000. The increase can be calculated directly in the second case. The ₹40,000 ceiling alone supplies no minimum for the first case. [Adjustment clause](https://prsindia.org/files/bills_acts/acts_states/uttarakhand/2026/Act3of2026UK.pdf#page=10) · [Reservation fine](https://prsindia.org/files/bills_acts/acts_states/uttarakhand/2026/Act3of2026UK.pdf#page=13) · [Organic agriculture fine](https://prsindia.org/files/bills_acts/acts_states/uttarakhand/2026/Act3of2026UK.pdf#page=14)

`uttarakhand_jan_vishwas_increase_has_no_minimum_for_a_capped_fine` takes the limits as printed and applies the statutory ten percent to a minimum when one is specified. It verifies the ₹5,000 increase from a ₹50,000 base and the absence of a corresponding amount from the text for the ₹40,000 ceiling. It leaves the interpretation of section 3 in cases without a stated minimum to the competent authority.

### River Valley proviso joins two independently listed offences

Section 23(3)(a) of the River Valley Act covers tampering with specified markings or notices. Clause (b) covers damage to works or property of the Authority. The parent list separates those offences with “or”. The new proviso sets a special penalty for a violation of clause (a) “and” (b). Reading the proviso as requiring both clauses gives a different result for conduct that meets only one of them. Reading it as a collective reference to the two classes preserves separate coverage. The general wording in section 23(3)(d) also remains relevant. [Parent section 23](https://www.indiacode.nic.in/bitstream/123456789/3440/1/river%20velly.pdf) · [Amending schedule, item 1](https://prsindia.org/files/bills_acts/acts_states/uttarakhand/2026/Act3of2026UK.pdf#page=12)

`uttarakhand_river_valley_joint_and_individual_readings_differ` assumes that one clause is satisfied while the other is not. It proves that a conjunctive reading excludes each single-clause case and a distributive reading includes it. The theorem compares the proviso's scope under those readings.

### The organic agriculture schedule entry adds a word to the Act's title

Schedule item 6 identifies Act 8 of 2020 as the Uttarakhand Organic Agriculture Department Act, 2019. The enacted short title is the Uttarakhand Organic Agriculture Act, 2019. The year and Act number agree, and the subject and section number match the original penalty provision. Those agreements identify the target despite the title discrepancy. [Parent Act title](https://prsindia.org/files/bills_acts/acts_states/uttarakhand/2020/Act%20No.%208%20of%202020%20UKD.pdf#page=2) · [Amending schedule, item 6](https://prsindia.org/files/bills_acts/acts_states/uttarakhand/2026/Act3of2026UK.pdf#page=14)

`uttarakhand_organic_agriculture_amendment_changes_the_printed_title` compares the printed year and Act number alongside the printed short titles. It verifies identifier agreement and a title mismatch.

## Code on Wages rules

### A wage notice sends its copy to an inspector under the short-working-day provision

Rule 15 requires a copy of the notice of acts and omissions to go to the Inspector-cum-Facilitator with jurisdiction under section 10(1) of the Code. Section 10 is a single unnumbered provision on wages for less than a normal working day. Section 51(1) supplies the inspector appointment and territorial assignment power. Rule 2 itself uses section 51(1) to define the inspector. [Rule 15](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/202609241754770724.pdf#page=70) · [Rule 2 definition](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/202609241754770724.pdf#page=61) · [Code, section 10](https://www.indiacode.nic.in/bitstream/123456789/15793/1/aA2019-29.pdf#page=10) · [Code, section 51](https://www.indiacode.nic.in/bitstream/123456789/15793/1/aA2019-29.pdf#page=24)

`uttarakhand_wage_notice_points_to_an_absent_inspector_address` uses the printed address and the Code's provision structure. It verifies the absence of subsection 10(1), the subject of section 10 and the correct source of the inspector's jurisdiction.

### The two Gazette languages reverse the advisory-board quorum

The English rule 25 prohibits business **if** at least one-third of the Board and a representative from each of employers and employees attend. The Hindi rule prohibits business **unless** those conditions are met. Both versions permit adjournment where fewer than one-third attend and provide that business at the adjourned meeting is valid irrespective of attendance. The printed English condition therefore reverses the rule for a regular meeting. [Hindi text](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/202609241754770724.pdf#page=19) · [English text](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/202609241754770724.pdf#page=75) · [Adjournment proviso](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/202609241754770724.pdf#page=76)

`uttarakhand_wage_board_quorum_has_opposite_language_tests` assumes a regular meeting that meets the one-third attendance threshold and has both representatives. It proves that the English sentence bars business in that case while the Hindi sentence does not impose that bar. Legal effect and the priority of the language texts are outside the model.

### The State Board term rule cites the Central Board

Rule 32(1) measures members' two-year terms from appointment or nomination under section 42(1). That subsection constitutes the Central Advisory Board. Sections 42(4)–(7) govern the State Board and its committees, and section 42(11) provides for prescribing their terms of office. Rule 21 uses the state composition clauses. [Rule 32](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/202609241754770724.pdf#page=77) · [Code, section 42](https://www.indiacode.nic.in/bitstream/123456789/15793/1/aA2019-29.pdf#page=20)

`uttarakhand_wage_board_term_points_to_the_central_board` takes the printed subsection and the topics of the Code subsections. It resolves the citation to the Central Board and identifies the State Board and term-setting provisions.

### The nomination rule requires a spouse for a family that can consist of a dependent parent

Rule 40(1)(a) requires a nomination for wages due at death. Rule 40(1)(b) directs an employee with a family to nominate a spouse, alone or with other family members. Rule 2's family definition includes qualifying dependent parents. An employee with a qualifying dependent parent and no spouse therefore fits the condition that triggers the spouse requirement and has no spouse to nominate. Section 44(1)(b) of the Code separately handles payment when there is no nomination. [Rule 2, family](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/202609241754770724.pdf#page=60) · [Rule 40, printed page 80](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/202609241754770724.pdf#page=79) · [Code, section 44](https://www.indiacode.nic.in/bitstream/123456789/15793/1/aA2019-29.pdf#page=22)

`uttarakhand_wage_nomination_excludes_a_parent_only_family` assumes a qualifying dependent parent and no spouse. It checks that the employee has a family under the definition and that neither printed family nomination option can be satisfied.

### The wage appeal rule adds an upfront deposit

Section 49(1) of the Code permits an aggrieved person to appeal within ninety days in the prescribed form and manner. The Code contains no express appeal deposit in this section. The State rule 44(1) adds a condition for admitting the employer's appeal, requiring deposit of the claim amount with the appellate authority when filing. The Central rules for establishments under Central jurisdiction set out their own wage appeal procedure. The question for the State rule is whether the condition falls within the form-and-manner delegation. [State rule 44](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/202609241754770724.pdf#page=82) · [Code, section 49](https://www.indiacode.nic.in/bitstream/123456789/15793/1/aA2019-29.pdf#page=23) · [Central wage rules](https://labour.maharashtra.gov.in/sites/default/files/2026-05/code-on-wages-central-rules-2026.pdf)

`uttarakhand_employer_appeal_requires_a_deposit_beyond_the_code_clock` assumes a timely employer appeal and a deposit below the claim amount. It proves that the filing satisfies the statutory timing condition and fails the State rule's admission condition. It leaves the validity of the extra condition open.

### The wage-record rules use broader wording than the small-employer exception

Section 50(4) excludes employers to the extent they employ at most five persons for agriculture or domestic purposes from the ordinary register, display and wage-slip requirements. They must supply reasonable proof of payment if asked. Rules 45(3) and 46 use generally applicable language for the register and wage slip. The Code's express exception governs the register required under section 50(1) and the slip prescribed under section 50(3). [Rules 45 and 46](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/202609241754770724.pdf#page=83) · [Code, section 50](https://www.indiacode.nic.in/bitstream/123456789/15793/1/aA2019-29.pdf#page=24)

`uttarakhand_wage_record_rules_do_not_repeat_the_small_employer_exception` assumes a covered employer and a qualifying agricultural or domestic workforce of at most five. It verifies that an unqualified reading of the rules reaches the employer while the statutory duty contains the exception.

## Industrial Relation Rules

Union Act 1 of 2026 amended section 104 of the Industrial Relations Code, with effect from 21 November 2025. It continues the functioning of tribunals and statutory authorities under the repealed Acts until their counterparts under the Code become functional. The filing findings concern the procedure set out in the State rules and the Union Code. [Industrial Relations Code amendment](https://egazette.servantsofknowledge.in/details/in.gazette.central.e.2026-02-16.270186/pdf/#page=2)

### Trade-union registration paperwork cross-references the wrong schedule and rules

Rule 12(2) sends a union that has existed for more than one year to Form C's Schedule II for an assets-and-liabilities statement. Schedule II lists subjects that the union's own rules must address. Schedule III supplies the financial statement. Form D's caption names Rule 13, which issues the certificate, while the body invokes Rule 11(1) of rules dated 2025. Rule 11 of the published 2026 rules addresses inspection. Form E's caption cites section 9(2) and Rule 14 for the register. The relevant routes are section 9(3) and Rule 13(2). The operative rules give applicants and the Registrar a way to recover each address. [Rules 11–12](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=95) · [Rule 12(2)](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=96) · [Rules 13–14](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=97) · [Form C, Schedule II](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=139) · [Schedule III, Forms D and E](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=140) · [Code, section 9](https://www.indiacode.nic.in/bitstream/123456789/22040/1/A2020-35.pdf)

`uttarakhand_union_registration_paperwork_has_stale_addresses` compares the schedule subjects, the certificate body's rule and year, and the register caption's Code and State rule addresses with their operative counterparts. The model assumes the cited Gazette labels.

### The trade-union annual return points to definitions

Form G correctly identifies section 26(1) of the Code but names Rule 2(1). Rule 2 contains definitions. Rule 27(1) specifies the Form G annual return, its content and the filing date. The form caption and the operative rule lead to different places for those instructions. [Definitions](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=79) · [Rule 27](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=108) · [Form G](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=141)

`uttarakhand_trade_union_return_points_to_definitions` checks the subject of the cited rule and identifies Rule 27(1) as the annual-return rule.

### A standing-order modification form cites disciplinary proceedings in its body

Form I's caption correctly names section 35(2) and Rule 36 for an application to modify standing orders. The text of its letter invokes section 38, which regulates time limits and subsistence allowance for disciplinary proceedings. Section 38 refers to standing orders already modified under section 35, so the body and caption concern different steps. [Form I](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=143) · [Code, sections 35 and 38](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=26)

`uttarakhand_standing_order_modification_form_cites_disciplinary_proceedings` resolves the caption and body citations to their two subjects. It checks the printed addresses independently of the effect of the error on an application.

### The arbitration agreement starts the award clock from Central publication

Form K measures the agreed time for an award from publication of the agreement in the Official Gazette by the Central Government. It provides for cancellation of the reference if the award misses the period or agreed extension. Section 42(4) of the Code calls for forwarding the agreement to the appropriate Government and the conciliation officer. Section 42(5) and Rule 39 concern a separate State notification where the parties represent the required majority. The State notification and circulation of the agreement supply no date of Central publication of the agreement. [Form K](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=144) · [Rules 38–39](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=116) · [Code, section 42](https://www.indiacode.nic.in/bitstream/123456789/22040/1/A2020-35.pdf)

`uttarakhand_arbitration_form_clock_requires_central_agreement_publication` takes a State notification date and an agreed duration. It checks that the literal clock has no endpoint without a Central agreement publication date and calculates the endpoint when such a date is supplied. The model concerns the dated trigger specified in the form.

### The tribunal rule shortens the filing window and points back to itself for the report

Section 53(6) gives a concerned party ninety days from receiving the failed-conciliation report under section 53(4). Rule 41(2) instead says thirty days from the date of the report and refers to a report “under sub-rule (2)”. The filing paragraph is itself numbered (2), as reflected in Form M. The earlier numbered (2) within the conciliation procedure concerns party statements at the first meeting. The margin heading itself identifies section 53(4) as the source of the report. [Code, section 53](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=33) · [Rule 41, heading](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=117) · [Rule 41, filing window](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=120) · [Form M](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=145)

`uttarakhand_tribunal_rule_shortens_filing_and_refers_back_to_itself` assumes the report is received on or after its date. It exhibits a filing day allowed by the Code's clock and outside the rule's literal window even if the report was received the day it was made. It also checks that the rule's reference repeats its own number. The Code supplies the statutory filing path.

### The award-binding list skips other parties properly summoned

Section 57(3)(b) binds other parties summoned to appear in the proceeding unless the adjudicator records that they were summoned without proper cause. Rule 44's list moves directly from the parties to the industrial dispute to their successors and covered workers. The Code expressly includes employers and worker groups who enter through its summoned-party limb when defining the related classes. The statutory list governs the reach of an enforceable award. [Rule 44](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=122) · [Code, section 57](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=35)

`uttarakhand_award_list_omits_properly_summoned_nonparties` assumes an enforceable award and a properly summoned party outside the rule's named classes. It checks that the Code expressly includes the party and the rule's list has no corresponding entry.

### The strike notice reporting rule gives fifteen days where the Code gives five

Section 62(6) gives an employer five days to report the number of strike notices received to the appropriate authority and the conciliation officer. Rule 45(2) gives the employer fifteen days to notify the named authorities of receiving a strike notice. Rule 46(2) uses five days for notices of lock-out given by the employer. The deadline comparison concerns the same event and overlaps the reporting recipients. [Rules 45–46](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=123) · [Code, section 62](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=36)

`uttarakhand_strike_report_rule_gives_ten_more_days_than_the_code` uses the day of receipt under both texts. It verifies the ten-day difference between their deadlines. A separate state notification step can coexist with the earlier statutory report.

### The strike notice form gives five signature slots for a variable threshold

Rule 45(1) requires a notice signed by one-third of the workers where there is no registered union. Form Q instead asks for five elected representatives of the workers to sign. In an establishment of eighteen workers with no registered union, the rule calls for six worker signatures on its face. The rule and form therefore give different instructions for a workforce where one-third exceeds five. [Rule 45](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=123) · [Form Q](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=146)

`uttarakhand_strike_form_five_signatures_can_fall_short_of_one_third` assumes the no-union case, takes eighteen workers as a witness and compares the printed five signature positions with an exact one-third of that headcount. It leaves the interpretation of signatures by representatives to the authority.

### The lock-out notice cites the strike rule and the reporting subsection

Form R names Rule 45 in its caption and section 62(6) in its operative sentence. Rule 45 is the strike notice rule. Rule 46(1) prescribes Form R for lock-out notices under section 62(2). Section 62(6) concerns reporting notices already received or issued. The form describes the primary notice and points to the downstream reporting provision. [Rules 45–46](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=123) · [Form R](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=146) · [Code, section 62](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=36)

`uttarakhand_lockout_form_points_to_strike_and_reporting_provisions` checks both mistaken addresses against the State and Code provisions that govern giving the notice.

### The complaint form names a rule beyond the end of the rulebook

Form V correctly refers to section 91 of the Code and Rule 60 in its caption. Its statement about the number of copies then cites “rule 91” of the Code. The State rulebook ends at Rule 64. Rule 60(1) requires as many copies as there are opposite parties. [Rule 60](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=134) · [End of rules](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=135) · [Form V](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/20260924196250226.pdf#page=151)

`uttarakhand_complaint_form_calls_code_section_ninety_one_a_rule` verifies that Rule 91 is outside the State rulebook, Rule 60 falls within it, and section 91 is the Code's complaint provision.

## Coverage and reproduction

The [source manifests](data/uttarakhand-2026-review/) pin three Gazette PDFs and the English page ranges. The scans used OCR for 134 English pages. The rule scanner indexed 52 wage rules and nine form labels, and 64 industrial relations rules and 21 form labels. Its seventeen leads include OCR errors and wrapped lists, which were checked against the page images before verification. The published wage PDF jumps from printed page 78 to printed page 80. The Hindi edition includes wage rules 37–39. Those three rules are absent from the English scan's index. The amendment screen flagged two repeals of subsections of the reservation Act. The report's findings draw on comparisons of the actual clauses, including where a pattern scan cannot compare a number or interpret the subject of a cross-reference. [Rules coverage](data/uttarakhand-2026-review/analysis.csv) · [Rules leads](data/uttarakhand-2026-review/candidates.csv) · [Amendment coverage](data/uttarakhand-2026-review/amendment-scan/analysis.csv) · [Hindi rules 37–39](https://cdnbbsr.s3waas.gov.in/s36547884cea64550284728eb26b0947ef/uploads/2026/09/202609241754770724.pdf#page=23)

The rule and form index CSVs record reviewed one-based line numbers within each OCR page. The scanner uses those coordinates where the PDF stores text in different columns or OCR drops a margin number. The unanchored mode is retained for the earlier Bihar and Maharashtra reviews. The scan does not treat an absent OCR heading as proof that a form or provision was never enacted.

Save the PDFs in `uttarakhand-pdfs` under the names in the manifests, plus `.pdf`. Build `ocr-pages` from [the OCR source](tools/ocr_pages.swift) on macOS. Its input and output page indices are zero-based. These commands create the two companions and reproduce both scans. The blank lines for unexamined Hindi pages preserve the physical PDF numbering without importing their text into the rule screen.

```sh
audit_data=vulnerabilities/data/uttarakhand-2026-review
audit_tools=vulnerabilities/tools
mkdir -p uttarakhand-ocr
./ocr-pages uttarakhand-pdfs/wages-rules-2026.pdf $(seq 58 112) > uttarakhand-ocr/wages-rules-2026.jsonl
./ocr-pages uttarakhand-pdfs/industrial-relations-rules-2026.pdf $(seq 78 150) > uttarakhand-ocr/industrial-relations-rules-2026.jsonl
python3 - <<'PY'
import json
from pathlib import Path

for document in ("wages-rules-2026", "industrial-relations-rules-2026"):
    records = (Path("uttarakhand-ocr") / f"{document}.jsonl").read_text().splitlines()
    pages = {record["page"]: record["text"] for record in map(json.loads, records)}
    text = "".join(
        f"--- PDF {page + 1} ---\n{pages.get(page, '')}\n"
        for page in range(max(pages) + 1)
    )
    (Path("uttarakhand-pdfs") / f"{document}.txt").write_text(text)
PY

python3 "$audit_tools/scan_delegated_rules.py" "$audit_data/rule-sources.csv" \
  uttarakhand-pdfs central/acts uttarakhand-rules-replay
python3 "$audit_tools/scan_state_amendment_schedules.py" "$audit_data/amendment-sources.csv" \
  uttarakhand-pdfs uttarakhand-amendment-replay --ocr-tool ./ocr-pages --ocr-cache uttarakhand-ocr
cmp uttarakhand-rules-replay/analysis.csv "$audit_data/analysis.csv"
cmp uttarakhand-rules-replay/candidates.csv "$audit_data/candidates.csv"
cmp uttarakhand-amendment-replay/analysis.csv "$audit_data/amendment-scan/analysis.csv"
cmp uttarakhand-amendment-replay/candidates.csv "$audit_data/amendment-scan/candidates.csv"
```

Use Lean 4.35.0 with Global Law's `LegalProofs.History`, as documented in the main audit. The proofs use manually checked dates, wording and addresses. They establish consequences of those inputs. The scope of a legal remedy or duty still turns on the governing instrument and how it is read.
