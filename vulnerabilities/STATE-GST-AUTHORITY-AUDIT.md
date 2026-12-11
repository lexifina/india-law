# State GST authority audit

This pass documents 22 findings and checks through 10 December 2026. It reviews 1,467 previously unindexed citations under 24 extracted titles, mapped to 20 State or territory Act families. The review locates 1,426 section addresses in the principal texts and 40 in later legislation. It verifies one historical miscitation whose printed section was inserted later. The ledger records subsection labels and checks the particular sub-provisions discussed in the findings. [Resolution ledger](data/state-gst-authority/authority-resolutions.csv) · [Jurisdiction totals](data/state-gst-authority/authority-totals.csv) · [Parent addresses](data/state-gst-authority/parent-addresses.csv) · [Lean proofs](lean/IndiaStateGstAuthorities.lean)

The primary Act files come from the GST Council, India Code and Gazette publications. The Act title register resolves spelling and column-extraction variants explicitly. The two generic “State Goods and Services Tax Act” recitals belong to Jharkhand instruments and are identified that way in the ledger. The Union Territory GST Act is reviewed separately from the territorial legislatures' Acts. [Title register](data/state-gst-authority/families.csv) · [GST Council Act index](https://www.gstcouncil.gov.in/sgst-act)

The later legislation includes Chhattisgarh Act 17 of 2020, which inserts section 168A, and Tamil Nadu Act 1 of 2025, which inserts section 128-A. Karnataka's 2020 ordinance introduced section 168A and the enacted amendment carried it forward. The Uttar Pradesh and Telangana tax departments' annotated consolidations supply the wording for sections 158A and 168A respectively. [Chhattisgarh Act](https://egazette.servantsofknowledge.in/details/in.gazette.chhattisgarh.eo.2020-09-30.460/pdf/#page=12) · [Tamil Nadu Act](https://stationeryprinting.tn.gov.in/extraordinary/2025/11_Ex_IV_2_2025.pdf#page=2) · [Karnataka ordinance](https://prsindia.org/files/bills_acts/bills_states/bihar/2020/KA_GST_Amendment_Ordinance.pdf#page=4) · [Karnataka Act](https://gst.karnataka.gov.in/latestupdates/AmmendmentBill05112020.pdf) · [Uttar Pradesh](https://comtax.up.nic.in/gst/gstact2017English.pdf#page=190) · [Telangana](https://www.tgct.gov.in/tgportal/Docs/TGSTACT2017%28updated%29.pdf#page=171)

## Printed identifiers and Gazette extraction

### SG01. The Haryana registration notice gives the wrong Act number

Notification 19/GST-2 of 31 January 2019 names the Haryana Act and invokes section 23(2). The English recital prints “12 of 2017.” The enacted Haryana law is Act 19 of 2017. The operative notice changes wording in a prior registration exemption. [Haryana Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.haryana.2019-01-31.Extra-Ordinary_19-GST-2/pdf/#page=2) · [Principal Act](https://indiacode.gov.in/server/api/core/bitstreams/5f4592e2-fc54-405d-a15e-24a53d7e2d34/content#page=2)

**Lean** · `the_haryana_registration_notice_misstates_the_act_number` assumes the two printed numbers and verifies that they differ.

### SG02. The Rajasthan service-exemption notice gives the wrong Act number

The 19 September 2025 notice F.12(5)FD/Tax/2025-06 invokes section 11(1) and prints “12 of 2017.” The Rajasthan Act named in the same recital is Act 9 of 2017. [Exemption Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.rajasthan_extraordinary.2025-09-19.5112601/pdf/#page=1) · [Principal Act](https://indiacode.gov.in/server/api/core/bitstreams/922fd2db-256e-47ff-9fcb-495bbfbd444a/content#page=4)

**Lean** · `the_rajasthan_exemption_notice_misstates_the_act_number` checks the two transcribed Act numbers.

### SG03. Two June notices give the same wrong Jharkhand Act number

Gazette Nos. 397 and 398, published on 21 June 2017, invoke sections 23(2) and 146 of the State GST Act and cite “11 of 2017.” The Jharkhand Act is Act 12 of 2017. An August refund notice prints the correct number even though its extracted title joins two words. [Gazette 397](https://archive.org/download/in.gazette.jharkhand.2017-06-21.397/397.pdf#page=1) · [Gazette 398](https://archive.org/download/in.gazette.jharkhand.2017-06-21.398/398.pdf#page=1) · [August Gazette](https://archive.org/download/in.gazette.jharkhand.2017-08-28.586/586.pdf#page=1) · [Principal Act](https://www.gstcouncil.gov.in/sites/default/files/2024-02/jharkhand-sgst.pdf#page=158)

**Lean** · `both_jharkhand_june_recitals_give_the_same_different_act_number` assumes the two notice readings and the principal Act number. It checks the shared discrepancy.

### SG04. A 2020 Uttar Pradesh extension order cites section 148A before its insertion

Order 135 of 2020 prints section 148A and changes a date in an older notification from 15 July to 31 August 2020. The 2020 legislation supplies section 168A as the time-extension provision. Uttar Pradesh Act 8 of 2025 later inserts section 148A for track and trace. [2020 Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2020-08-07.c_202303011038223681/pdf/#page=2) · [Section 168A insertion](https://prsindia.org/files/bills_acts/acts_states/uttar-pradesh/2020/ActNo5of2020-UP.pdf#page=24) · [Section 148A insertion](https://prsindia.org/files/bills_acts/acts_states/uttar-pradesh/2020/ActNo5of2020-UP.pdf#page=94)

**Lean** · `the_up_extension_notice_names_the_later_track_and_trace_address` assumes the year of insertion and the two references. It checks the earlier Gazette date and distinct locators. It leaves the legal effect of the intended time extension open.

### SG05. A Goa circular title flag comes from a neighboring column

The original page reads “Section 168 of the Goa Goods and Services Tax Act” in the left column. “To,” appears in the addressee block of the annexed central circular in the right column. The extracted string joins it to the Goa Act title. [Goa Gazette, two-column page](https://goaprintingpress.gov.in/downloads/2425/2425-41-SII-EOG-1.pdf#page=1)

**Lean** · `the_goa_circular_image_resolves_the_neighboring_column_words` compares the transcribed tokens and checks that dropping the added word produces the original wording.

## Waiver, annual returns and data sharing

### SG06. The Delhi waiver notice announces an ordinary deadline that has already passed

The notice dated 1 December 2025 gives 31 March 2025 as the ordinary section 128A payment deadline and takes effect from 1 November 2024. Delhi's amending Act and the notification have different publication dates. The order's timing requires separate attention from any earlier central notice or information available on the common portal. [Delhi notice](https://egazette.gov.in/WriteReadData/2025/268192.pdf#page=3) · [Delhi amending Act](https://egazette.gov.in/WriteReadData/2025/265633.pdf)

**Lean** · `the_delhi_waiver_notice_postdates_its_printed_ordinary_deadline` checks the transcribed deemed start, ordinary deadline and heading date. It does not determine any taxpayer's eligibility.

### SG07. A redetermination order starts a separate waiver clock

The Delhi and Karnataka notices use the same fixed date for the ordinary case. They give the class whose tax is redetermined under section 73 following the specified section 74 process six months from issuance of the redetermination order. These dates must be matched to the respective notice and class. [Delhi table](https://egazette.gov.in/WriteReadData/2025/268192.pdf#page=3) · [Karnataka table](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2024-11-19.558/pdf/#page=2)

**Lean** · `redetermination_uses_a_separate_payment_clock` uses an illustrative month index to check that moving the order month changes the modeled deadline for that class. It uses the transcribed six-month period and fixed date.

### SG08. The Delhi annual-return citation corresponds to restored subsection numbering

Delhi's 2021 amendment substituted an unnumbered section 44. The later amendment published in January 2024 renumbers that text as subsection (1) and adds a subsection (2). The November 2025 exemption cites the first proviso to subsection (1). The 2021 publication alone would give an incomplete picture of the citation. [2021 substitution](https://law.delhi.gov.in/sites/default/files/law/centralised-cos/act_no_03_of_2021.pdf#page=4) · [Later renumbering](https://delhitradetax.delhi.gov.in/sites/default/files/dvat/public-notice/delhi_gazette_dgst_2nd_amendment_act_2024.pdf#page=7) · [2025 exemption](https://egazette.gov.in/WriteReadData/2025/267395.pdf#page=2)

**Lean** · `delhi_restored_the_subsection_number_in_the_annual_return_notice` compares the subsection lists in the two versions. It assumes the numbering from the amending texts.

### SG09. Two catalogue entries return the same Karnataka exemption Gazette

The PDF for No. 615 and the file served under archive identifier 9180 are byte-identical. Both print the same Gazette number and exemption for turnover up to ₹2 crore in the applicable year. They are two copies of one instrument. [No. 615 archive](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2025-09-20.615/pdf/#page=1) · [Second archive record](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2025-09-20.9180/pdf/#page=1)

**Lean** · `the_karnataka_return_exemption_copies_agree_and_include_the_ceiling` compares the recorded digests and verifies the printed monetary boundary. Byte equality was independently checked against the files. The monetary example assumes the other conditions are met.

### SG10. The Uttar Pradesh catalogue and operative notice give different system names

The subject in the pinned catalogue reads “Accounts Compiler.” The operative English order names “Account Aggregator” for consent-based sharing under section 158A. The difference is in the catalogue label. [Catalogue](https://github.com/lexifina/india-law/blob/758a0a03fcbecc8579e061fd4681f2662a2c9506/states/uttar-pradesh/gazette/2023/09/21/uttarpradesh-extraordinary-c-202311061549309432.md) · [Original Gazette](https://egazette.servantsofknowledge.in/details/in.gazette.uttarpradesh_extraordinary.2023-09-21.c_202311061549309432/pdf/#page=2)

**Lean** · `the_up_sharing_catalogue_and_gazette_use_different_system_names` checks the difference between the transcribed labels.

### SG11. Jharkhand's Fifth Amendment is numbered in the 2025 series and gives a 2026 commencement

Notification 20/2025 – State Tax appears in the 2 April 2026 Gazette with S.O. No. 55 dated 30 March 2026. It calls itself the Fifth Amendment Rules, 2025 and states it comes into force from 1 February 2026. The series year does not identify the effective year. [Gazette](https://simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL1ZhcmlvdXMgbm90aWZpY2F0aW9ucyB1bmRlciB0aGUgSmhhcmtoYW5kIEdvb2RzIGFuZCBTZXJ2aWNlcyBUYXggQWN0LCAyMDE3LnBkZg%3D%3D#page=24)

**Lean** · `the_jharkhand_rules_use_a_2025_series_with_a_2026_deemed_start` checks the series year and ordering of the printed dates. It does not establish how the rule applies to any actual supply.

## Karnataka's October rules and December corrections

### SG12. Two instruments use the same “Second Amendment Rules” title

Karnataka notifications 4-A/2026 and 4-B/2026 both call themselves the Karnataka GST (Second Amendment) Rules, 2026. The October Gazette sets 1 November as the general start, with specific exceptions. The 5 December Gazette sets 1 December. The notification numbers and operative amendments distinguish the instruments. [October 4-A](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-31.12828/pdf/#page=1) · [December 4-B](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-05.13133/pdf/#page=1)

**Lean** · `the_two_karnataka_second_amendments_have_different_starts` checks the shared short title and the ordering of the two commencement dates and December publication.

### SG13. December removes the October alternatives for automatic cancellation

The October rule 20(5) has the filing and payment conditions and then requires either the specified output-tax threshold or the relevant final return in GSTR-10. The December replacement retains the timely filing and payment conditions and omits those two alternatives from paragraph (5). [October rule 20(5)](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-31.12828/pdf/#page=8) · [December replacement](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-05.13133/pdf/#page=1)

**Lean** · `the_december_cancellation_rule_removes_two_october_alternatives` checks an otherwise qualifying example where neither October alternative is met. It models the two versions' express conditions for automatic cancellation.

### SG14. The December routing clauses leave a late-but-filed example unassigned

Rule 20(5) requires timely furnishing and payment for automatic cancellation. Rule 20(6) gives officer referral for the specified returns or statements that have not been furnished or amounts not paid. In a case where every required return was furnished late and all amounts have been paid, the written conditions of those two paragraphs supply neither route. [December rule 20(5)–(6)](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-05.13133/pdf/#page=1)

**Lean** · `the_two_december_routing_clauses_leave_the_late_paid_example_unassigned` checks the two predicates for that example. It assumes that filing late satisfies the fact of furnishing and leaves other powers, portal behavior and legal interpretation open.

### SG15. The earlier-date rule points to the subsection on continuing liability

Karnataka rule 20(14) cites section 29(3) for changing the cancellation date to an earlier date. Section 29(2) expressly mentions retrospective cancellation. Section 29(3) addresses liabilities that continue despite cancellation. The December corrigendum changes references from subsection (3) to (2) on original pages 10 and 11. Its instruction for page 9 addresses other wording. [Rule 20(14)](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-31.12828/pdf/#page=9) · [Section 29](https://www.gstcouncil.gov.in/sites/default/files/2024-02/karnataka-sgst.pdf#page=20) · [Corrigendum](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-05.13132/pdf/#page=2)

**Lean** · `the_earlier_date_rule_points_to_the_continuing_liability_subsection` compares the three transcribed addresses. It leaves the interpretation and operation of the rule open.

### SG16. The earlier-date procedure uses receipt and issuance for the same reply period

Rule 20(15) gives thirty days to reply from receipt of the notice. Rule 20(18) gives the no-reply branch using thirty days from issuance and refers back to paragraph (15). Those dates can differ. [Receipt wording](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-31.12828/pdf/#page=9) · [Issuance wording](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-31.12828/pdf/#page=10)

**Lean** · `receipt_and_issuance_can_give_different_reply_days_under_rule20` checks two deadlines in an example where receipt follows issuance by four days. It verifies that a reply can fall between them.

### SG17. The December corrigendum adds two grounds to the printed rule 21

The October substitution lists grounds (a) through (e). The December corrigendum adds failure to conduct business from the declared place and issuing an invoice or bill without a supply as (f) and (g). The two additions concern the text of the October replacement. [October rule 21](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-31.12828/pdf/#page=10) · [December insertion](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-05.13132/pdf/#page=2)

**Lean** · `the_corrigendum_adds_two_rule21_grounds_to_the_october_text` verifies which two labels were absent from the October list and the size of the combined list.

### SG18. The December correction aligns the cancellation form with the working-day rule

The substituted rule 22 gives seven working days to respond. The October copy of the show-cause form instead says seven days. The December instruction for original page 56 changes the form to seven working days. [Rule 22](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-31.12828/pdf/#page=11) · [October form](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-31.12828/pdf/#page=56) · [Correction](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-05.13132/pdf/#page=3)

**Lean** · `the_corrected_cancellation_form_uses_the_rules_working_day_unit` treats an unqualified day as a calendar day for the textual comparison. It checks the original difference and the corrected agreement.

### SG19. Refund sanction and payment orders have different revalidation requirements

Rule 92(4) names RFD-06 for sanction and RFD-05 for payment. The corrigendum exempts the RFD-06 sanction from revalidation and requires revalidation of RFD-05 when disbursement is outstanding after its issue year. A shared refund file can therefore contain forms with different requirements. [Rule 92(4)](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-31.12828/pdf/#page=19) · [December provisos](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-05.13132/pdf/#page=2)

**Lean** · `refund_sanction_and_payment_use_different_revalidation_rules` checks both form types for an unpaid amount after the issue year and a payment disbursed in its issue year.

### SG20. The capital-goods explanation has an incomplete commencement year

In the October rules, the effective date of the explanation following rule 89(4)(G) prints “1st day of April, 202.” The adjacent clause prints 1 April 2027. The missing digit is visible on the Gazette image. The December 5 corrigendum has no direction for original page 17. [Original Gazette image](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-31.12828/pdf/#page=17) · [December corrections](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-05.13132/pdf/)

**Lean** · `the_refund_explanation_prints_a_truncated_commencement_year` checks the digit-length difference from the transcribed values. It leaves interpretation of the intended date open.

### SG21. The refund form begins before the capital-goods formula amendment

The substituted refund form starts on 1 December 2026. The October rules give the capital-goods credit wording in rule 89(4) a 1 April 2027 start. The December corrigendum removes the blanket statement excluding capital goods from the relevant RFD-01 declarations. The form and formula have their own commencement and scope provisions. [Form start](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-31.12828/pdf/#page=70) · [Formula change](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-31.12828/pdf/#page=17) · [Declaration correction](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-12-05.13132/pdf/#page=4)

**Lean** · `the_corrected_refund_form_and_capital_goods_formula_have_separate_dates` checks the dates and models the absence of the blanket exclusion from the corrected declaration. It makes no finding about an individual credit claim.

### SG22. Deemed refund acknowledgement requires the absence of both responses

Under rule 90(3A), the ten-day default applies when the authority has neither given RFD-02 acknowledgement nor communicated deficiencies through RFD-03. When the default applies, the portal acknowledgement keeps the original filing date for the statutory clock. [Rule 90(3A)](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-10-31.12828/pdf/#page=18)

**Lean** · `the_refund_default_requires_absence_of_both_forms` assumes ten days have elapsed and checks whether the default applies for three combinations of acknowledgement and deficiency notices.

## Verification and reproduction

The checks use 294 pages of 51 checksummed PDFs. They reproduce 48 case-specific text anchors, 257 reviewed jurisdiction and section addresses and the page destinations of the 26 December corrections. The printed year in the Karnataka explanation and the Goa column ordering were also checked visually. The national replay reproduced 7,030 candidate flags across 102,255 records, 1,162 cross-Act candidates and 202 enabling-authority flags. All 29 Global Law detector tests passed. All 22 new Lean theorems have no axiom dependencies and each rejected a tested change to a premise or condition. [Wording checks](data/state-gst-authority/checked-anchors.csv) · [Source register](data/state-gst-authority/sources.csv) · [Corrigendum destinations](data/state-gst-authority/corrigendum-targets.csv)

The six Gazette authority passes have checked 5,846 of the 19,334 original unindexed rows. The queue retains 13,488 citations from the broader review. These counts concern section addresses in the screened material. Publications outside the inventories and unreviewed amendments remain beyond this evidence. [Expanded audit scope](EXPANDED-AUDIT.md)

Use the cross-Act output for India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506`. Obtain the PDFs from the manifest and create UTF-8 siblings using `--- PDF N ---` markers. Use OCR for image-only pages. Compare the generated tables with the committed data.

```sh
python3 vulnerabilities/tools/scan_state_gst_authority.py \
  /path/to/cross-act-output/authority.csv /path/to/documents \
  vulnerabilities/data/state-gst-authority /path/to/results

lean -DwarningAsError=true vulnerabilities/lean/IndiaStateGstAuthorities.lean
```
