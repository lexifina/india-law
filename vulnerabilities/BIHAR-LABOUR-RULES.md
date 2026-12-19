# Bihar labour rules and later notices

This pass compares Bihar's four final labour rulebooks, their prescribed forms and selected later notifications against the Union Codes. It adds seventeen findings and [Lean theorems](lean/IndiaBiharLabourRules.lean). The four rulebooks were published and commenced on 1 July 2026. Sources were checked through 9 December 2026. [Wages Gazette 696](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/696_2_2026.pdf#page=23) · [Social security Gazette 697](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/697_2_2026.pdf#page=54) · [Industrial relations Gazette 698](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/698_2_2026.pdf#page=58) · [Occupational safety Gazette 699](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/699_2_2026.pdf#page=211)

## Wages

### Skill classification notice cites an overtime rule

S.O. 248 of 4 November 2026 classifies occupations by skill for minimum wages. Its English text cites section 6 of the Code on Wages and Bihar rule 6(3). Rule 6(3) defines overtime for a six-day workweek. Rule 4(3) is the rule requiring the State Government to notify occupations by skill category on the State Advisory Board's advice. Section 6 identifies the general wage-fixation authority. [Classification notification](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1375_2_2026.pdf#page=5) · [Wage rules, rules 4 and 6](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/696_2_2026.pdf#page=26)

`bihar_skill_classification_notice_names_the_overtime_rule` takes the two addresses and their subjects from the Gazette. It checks where the printed address leads and which nearby rule actually concerns occupation classification.

### Minimum-wage notices point to the category column for rates

The English versions of S.O. 250 and S.O. 252, both published on 4 November, direct readers to column 2 of Schedule II for minimum wage rates. In both schedules column 2 names the worker categories. In the English S.O. 250 the total rate is in the rightmost physical column labelled 5, with the preceding minimum-rate column left unnumbered. In the English S.O. 252 the total is in labelled column 6. S.O. 250 repeats the rate reference in Hindi, while the Hindi S.O. 252 uses column 2 to identify the workers whose rates are set. Both notifications call the Code on Wages Act 19 of 2019 in their preambles. Its enacted identifier is Act 29 of 2019. The named Act and the rate-column headings supply a basis for resolving these drafting errors. [Agricultural preamble](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1376_2_2026.pdf#page=1) · [English agricultural schedule](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1376_2_2026.pdf#page=3) · [General notice](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1377_2_2026.pdf#page=9) · [General schedule](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1377_2_2026.pdf#page=10) · [Hindi general preamble](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1377_2_2026.pdf#page=1) · [Code on Wages](https://www.indiacode.nic.in/bitstream/123456789/15793/1/aA2019-29.pdf#page=1)

`bihar_wage_notices_cite_the_category_column_for_the_rates` matches the printed column numbers with the table headings. It checks that the notices point to category labels and that the rate column has a different printed number in each schedule.

### The two language versions give the ₹419 rate different units

S.O. 250's agricultural Schedule II sets ₹419 for agricultural operations other than harvesting. The Hindi row describes a daily rate. The English row describes a monthly rate. The notification's own note uses 26 to convert between daily and monthly rates. Other named agricultural roles have monthly rates and harvesting has a crop-share entry. The differing units arise in the general agricultural row itself. An earlier independent review also identified this discrepancy. [Hindi schedule](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1376_2_2026.pdf#page=2) · [English schedule](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1376_2_2026.pdf#page=3) · [Conversion note](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1376_2_2026.pdf#page=4) · [Prior review](https://sankhlaco.com/library/bihar-agriculture-wages-october-2026-notification/)

`bihar_general_agricultural_wage_has_different_hindi_and_english_units` takes the printed amount, the two units, and the notice's conversion factor. It checks that the figures are identical before conversion and that the daily reading converts to ₹10,894 per month at the printed factor. Which wording an authority applies is a separate legal question.

### English wage schedule gives the wrong effective year

The heading of S.O. 252's English Schedule II says that the total rates apply from 1 October 2025. The rightmost column and note 1 both specify 1 October 2026, as does the Hindi heading. The 2025 heading is earlier than the 21 November 2025 commencement of the Code's minimum-wage fixation provision. The Gazette was published on 4 November 2026. Section 8(3) of the Code allows the notification to specify a different commencement date for rates, so the November publication and intended October 2026 effective date can coexist. The finding is the conflict between the printed years. [English table and note](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1377_2_2026.pdf#page=10) · [Hindi table](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1377_2_2026.pdf#page=2) · [Union commencement notice](https://egazette.gov.in/WriteReadData/2025/267885.pdf#page=2) · [Code, section 8](https://www.indiacode.nic.in/bitstream/123456789/15793/1/aA2019-29.pdf#page=10)

`bihar_wage_schedule_english_heading_predates_code_commencement` checks the order of the heading date and statutory commencement. It also checks the agreement of the Hindi heading with the English rate column.

### The wage appeal form cites the original claim procedure

Form III is the appeal under section 49(1) of the Code. Its caption says to see rule 41, which prescribes Form II for original claims. Rule 42 prescribes Form III for appeals. The Code section in the form's heading helps a reader recover the right procedure. [Original claim rule](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/696_2_2026.pdf#page=35) · [Appeal rule](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/696_2_2026.pdf#page=36) · [Form III](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/696_2_2026.pdf#page=41)

`bihar_wage_appeal_form_points_to_the_original_claim_rule` compares the caption with the two rule subjects and checks which rule assigns the appeal form.

## Industrial relations

### Tribunal filing clock runs from the report date

Section 53(6) of the Industrial Relations Code gives a concerned party ninety days from receiving the failed-conciliation report to apply to the Tribunal. Bihar rule 40(1) starts the ninety days on the date of the report under rule 39(4). It permits filings by registered post, speed post and other channels, while the parent period turns on when the party received the report. The same kind of timing mismatch appeared in the [Maharashtra rules](MAHARASHTRA-LABOUR-RULES.md#tribunal-filing-clock-starts-before-receipt-of-the-failed-conciliation-report). [Bihar rule 40](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/698_2_2026.pdf#page=83) · [Code, section 53(6)](https://www.indiacode.nic.in/bitstream/123456789/22040/1/a35_of_2020.pdf#page=33)

`bihar_tribunal_filing_rule_starts_its_clock_before_report_receipt` assumes a strictly later receipt day. It proves that the Code's filing window contains a day after the state rule's literal deadline. It compares the clocks independently of any decision on a real application.

### The lock-out receipt reference leads to union recognition

Rule 43(1) says when a lock-out notice is received for the purpose of rule 23(1)(a). Rule 23 concerns recognition of a trade union or federation at State level. Rule 39(1)(a) opens conciliation on notice of a strike or lock-out, and neighbouring rule 42(1) correctly uses it for a strike notice. Rule 39 itself expressly includes both notices. [Rule 23](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/698_2_2026.pdf#page=70) · [Conciliation trigger](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/698_2_2026.pdf#page=82) · [Rules 42 and 43](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/698_2_2026.pdf#page=86)

`bihar_lockout_notice_cross_reference_leads_to_union_recognition` takes the two referenced rule numbers and their subjects. It checks that the strike provision reaches conciliation and that the lock-out provision's receipt clause reaches State-level union recognition.

### The industrial complaint form turns a Code section into a rule number

Form XXV correctly identifies a complaint under section 91 of the Code and has a caption pointing to rule 58. Its body says the required number of complaint copies and annexures is prescribed under rule 91. Bihar's Industrial Relation Rules end at rule 68. Rule 58 already supplies the complaint procedure. [Rule 58](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/698_2_2026.pdf#page=92) · [Last numbered rule](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/698_2_2026.pdf#page=96) · [Form XXV](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/698_2_2026.pdf#page=124)

`bihar_industrial_complaint_form_uses_a_code_section_as_a_rule_number` checks that the form's caption is within the numbered rules and that the copy-count citation is outside them and equals the separately stated Code section.

## Social security

### Insurance appeal form leaves out a route and an appellant

Section 37(7) of the Code on Social Security allows the insured person or the Corporation to appeal a Medical Board decision directly to the Employees' Insurance Court, or first to the Medical Appeal Tribunal and then to the Court. Central rule 24 applies State forms to Court appeals from both types of decision. Bihar rule 5 likewise includes both decisions and both appellants. Its Form I is worded solely for an individual employee bringing a second appeal under section 37(7)(b) from an order under section 37(7)(a). It gives no express option for the Corporation or a direct appeal from the Board. [Code, section 37](https://www.indiacode.nic.in/bitstream/123456789/16823/1/a2020-36.pdf) · [Central rule 24](https://prsindia.org/files/bills_acts/bills_parliament/2026/Social_Security_%28Central%29_Rules_2026.pdf#page=32) · [Bihar rule 5](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/697_2_2026.pdf#page=64) · [Form I](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/697_2_2026.pdf#page=81)

`bihar_insurance_appeal_form_omits_a_route_and_an_appellant_named_by_the_rule` compares the options expressed by the rule and by the form. It leaves the Court's discretion to adapt or accept a form for a permitted appeal open.

### Gratuity payment directions have a wrong trigger and two clocks

Rule 8(11) points to sub-rule (d) of rule (5) for the finding that triggers a payment direction. Rule 5 concerns insurance appeals and the gratuity finding is in rule 8(5)(iv). The original payment direction under rule 8(11) allows thirty days, and the modified direction after appeal under rule 8(12)(viii) allows fifteen days. Both use Form XI, which prints thirty days for the original and appeal branches. Rule 8(13) ties recovery to compliance with the applicable notice. [Gratuity findings and original notice](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/697_2_2026.pdf#page=69) · [Post-appeal notice and recovery](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/697_2_2026.pdf#page=70) · [Form XI](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/697_2_2026.pdf#page=95)

`bihar_gratuity_notice_has_a_stale_trigger_and_a_longer_appeal_payment_period` compares the rule numbers for the initial finding and the durations from notice receipt. It checks that payment on day 20 fits the printed form's period and falls after the rule's date for a modified notice.

### A Social Security compounding notice cites the gratuity provision

Rule 28 uses Form XXIII for compounding under section 138 of the Code on Social Security. Form XXIII's caption points to rule 28(1), but its body invokes rule 38(1) and section 56. The rulebook ends at rule 31, and section 56 of that Code concerns gratuity. A reader can find the applicable power in the operative rule. [Rule 28](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/697_2_2026.pdf#page=77) · [End of the rules](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/697_2_2026.pdf#page=80) · [Form XXIII](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/697_2_2026.pdf#page=110) · [Code, sections 56 and 138](https://www.indiacode.nic.in/bitstream/123456789/16823/1/a2020-36.pdf)

`bihar_social_security_compounding_notice_cites_the_gratuity_section` checks the caption and the body against the range of Bihar rules and compares the cited section number with the Code's compounding power.

## Occupational safety and working conditions

### The original fee-free application window ends before the rule is published

Rule 3(10)(1) allows a fee-free registration application by a pre-existing establishment within sixty days of the Code becoming applicable to it. For an establishment covered at Union commencement on 21 November 2025, sixty calendar days ended on 20 January 2026. Bihar's rule was published on 1 July 2026. An October Gazette extended the fee concession through 31 December 2026 with stated effect from 1 July. The extension is a fee measure made under rule 93. Section 3(1) of the Code supplies a separate registration clock for new establishments. [Bihar fee rule](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/699_2_2026.pdf#page=215) · [Union commencement](https://egazette.gov.in/WriteReadData/2025/267884.pdf#page=2) · [October notification and date](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1329_2_2026.pdf#page=2) · [Extension terms](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1329_2_2026.pdf#page=3)

`bihar_original_fee_free_window_ends_before_rule_and_extension_publication` assumes applicability on commencement and uses elapsed calendar days from 21 November. It checks that the first sixty days ended before the rule existed, and that the October measure states an earlier start and a later end. Whether a particular application or fee is covered depends on its date, class and the applicable instrument.

### Existing registrants face two different update deadlines

Rule 3(3) gives an employer registered under another Central labour law six months from Code commencement to update its registration details. For an establishment already covered on 21 November 2025, that calendar date was 21 May 2026. Rule 3(10)(3) independently gives a pre-existing holder under a Central labour law sixty days from Bihar's rule publication to furnish registration particulars. That yields 30 August 2026. Both clauses can describe the same establishment. The October notice expressly addresses the fee period under rule 3(10)(1). The Union rule sets six months from the coming into force of the rules in its own version. [Bihar rule 3(3)](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/699_2_2026.pdf#page=214) · [Bihar rule 3(10)(3)](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/699_2_2026.pdf#page=216) · [Code, section 3(8)](https://www.indiacode.nic.in/bitstream/123456789/22041/1/2020-37.pdf#page=21) · [Union rule 3(6)](https://labour.maharashtra.gov.in/sites/default/files/2026-05/occupational-safety-health-and-working-conditions-central-rules-2026.pdf#page=141) · [Fee extension](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1329_2_2026.pdf#page=3)

`bihar_existing_registrants_receive_two_different_update_deadlines` assumes a pre-existing Central-law registration. It checks that the six-month deadline precedes rule publication and that the sixty-day deadline follows publication. The rule scopes, the notification and any saving determine their application to an actual holder.

### Registration certificate uses the Union cancellation form number

Section 3(3) assigns prescription of the registration certificate form and issue period to the Central Government. Central rule 3(2) uses Form III for a certificate and Form II is an application for cancellation. Bihar rule 3(1)(iii) uses Bihar Form II for the certificate, and the October State inspection checklist expressly calls for that certificate. The conditions printed on Bihar Form II also cite Bihar rule 4, which addresses appeals; the State grant rule is rule 3. The common seven-day issue period remains the same in the State and Central texts. [Code, section 3](https://www.indiacode.nic.in/bitstream/123456789/22041/1/2020-37.pdf) · [Central issue rule](https://labour.maharashtra.gov.in/sites/default/files/2026-05/occupational-safety-health-and-working-conditions-central-rules-2026.pdf#page=141) · [Central cancellation form](https://prsindia.org/files/bills_acts/bills_parliament/2026/Occupational_Safety_Rules%2C%202026.pdf#page=109) · [Bihar rule 3](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/699_2_2026.pdf#page=214) · [Bihar certificate conditions](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/699_2_2026.pdf#page=372) · [State inspection checklist](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1330_2_2026.pdf#page=3)

`bihar_registration_certificate_number_is_the_union_cancellation_form` compares the instrument-specific form numbers and the Bihar rule citation. It leaves the validity of certificates issued through the State portal to legal interpretation.

### Medical officer qualification points away from the current registers

Rule 37 requires recognised medical qualifications under the National Medical Commission Act, 2019. For registration it uses the earlier register names and clause letters (e) and (l), followed by references to sections 35, 36, 37 and 40. The current Act defines the National Register in section 2(m), the State Register in section 2(v) and establishes the system in section 31. Its express transitions address doctors registered under the earlier Indian Medical Council Act, which was repealed with effect from 25 September 2020. Those transitions and the retained recognised-qualification requirement can support a reading that follows the current registration system. [Officer rule](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/699_2_2026.pdf#page=230) · [NMC definitions](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_12_13_00022_201930_1568010505879&filename=a2019-30.pdf&type=actfile#page=4) · [Current registers](https://upload.indiacode.nic.in/showfile?actid=AC_CEN_12_13_00022_201930_1568010505879&filename=a2019-30.pdf&type=actfile#page=18) · [Repeal notification](https://egazette.gov.in/WriteReadData/2020/221940.pdf#page=1)

`bihar_medical_officer_rule_misses_the_current_register_addresses` compares the printed clause letters and section list with the current register definitions and establishment section. It also checks that repeal of the old Act preceded the Bihar rule.

### Beedi licence renewal form names an absent sub-rule

The grant portion of Form XVIII correctly points to rule 60(3). The renewal portion points to rule 63(5). Rule 63 deals with the home-worker's logbooks and has no sub-rule (5). Rule 60(5) is the grant and renewal fee table, and the State inspection checklist identifies the licence by rule 60(3). [Rule 60](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/699_2_2026.pdf#page=236) · [Rule 63](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/699_2_2026.pdf#page=237) · [Form XVIII](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/699_2_2026.pdf#page=398) · [Inspection checklist](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1330_2_2026.pdf#page=4)

`bihar_beedi_licence_form_uses_a_missing_renewal_subrule` checks that the cited renewal subdivision is absent and that the grant and renewal-fee provisions belong to the same rule as each other.

### Beedi licensing rows cover ten employees twice

The fee table in rule 60(5) says no licence is required for up to ten employees and also sets a ₹100 fee for the band starting at ten and ending at fifty. An establishment proposing exactly ten employees falls in both rows on the literal inclusive reading. Applying the table requires resolving the overlapping endpoint alongside the Code's licensing requirements. [Rule 60(5) table](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/699_2_2026.pdf#page=236) · [Code, section 74](https://www.indiacode.nic.in/bitstream/123456789/22041/1/2020-37.pdf)

`bihar_beedi_licence_table_overlaps_at_ten_employees` uses ten as a witness to both printed numerical conditions. It leaves licence liability to interpretation of the complete scheme.

## Coverage and replay

The [scan](tools/scan_delegated_rules.py) processed 354 English PDF pages across four rulebooks and indexed 240 rule headings and 93 form labels. Formatting fragments in some appendices, captions and rotated pages limit automatic coverage. Layout extraction preserved the rule numbers printed in a separate column that native text extraction had displaced. The review then checked the decisive form fields, tables and dates on the published pages. It included the later wage, registration and inspection instruments in the [notice manifest](data/bihar-labour-rules/notices.csv). [Rulebook manifest](data/bihar-labour-rules/sources.csv) · [Coverage](data/bihar-labour-rules/analysis.csv) · [53 machine leads](data/bihar-labour-rules/candidates.csv)

The machine leads include references to Rule 144(1) of the General Financial Rules, which is a separate instrument, and numbered lists inside compound rules. The full subjects of the three November wage notices differ. S.O. 248 classifies occupations, S.O. 250 covers agricultural categories and S.O. 252 covers general and piece rates. The fact that they were published on the same day supplies no conflict by itself. [Classification notice](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1375_2_2026.pdf) · [Agricultural notice](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1376_2_2026.pdf) · [General notice](https://egazette.bihar.gov.in/GazettePrinting/GazettePublished/1377_2_2026.pdf)

Use the manifest names when saving the four PDFs. This run used `pypdf` 7.3.1. Point the scanner to the pinned `central/acts` tree described in the [repository replay instructions](README.md#reproduce-the-flags).

```sh
python3 vulnerabilities/tools/extract_layout_pdf_text.py downloaded-pdfs/*.pdf
python3 vulnerabilities/tools/scan_delegated_rules.py \
  vulnerabilities/data/bihar-labour-rules/sources.csv downloaded-pdfs central/acts replay
```

Each proof checks data transcribed from cited publications. The audit continues into additional instruments and later corrections.
