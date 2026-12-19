# State decriminalisation amendments

This pass checks the enacted English texts of Karnataka Act 61 of 2025, Madhya Pradesh Act 1 of 2025 and Sikkim Act 22 of 2025. It adds nine findings and [Lean theorems](lean/IndiaDecriminalisationReview.lean). Each Act requires an appointment by Gazette notification. The commencement dates for the amendments discussed here remain unverified as of 8 December 2026. The proof inputs describe the changes as enacted and the conclusions about amended legislation apply once the relevant changes commence. [Karnataka commencement and savings](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act61of2025KA.pdf#page=3) · [Madhya Pradesh commencement and savings](https://mpvidhansabha.nic.in/Bill%202025/ACT%20No%201%20of%202025.pdf#page=11) · [Sikkim commencement](https://www.sikkim.gov.in/uploads/Gazette/467_20260213.pdf#page=1)

## Karnataka

### Market payment penalty loses a named fine and its daily unit

Section 118A(2) of the Karnataka Agricultural Produce Marketing (Regulation and Development) Act, 1966 penalises a commission agent who fails without reasonable cause to pay a seller as required by section 78(2)(c). The earlier text sets a prison term of up to six months and an express fine of up to twice the price. Act 61 changes the term to three months and attaches twice the price to the words “or with both” without naming an initial fine in that limb. The same substitution removes the express per-day unit for the further fine and specifies amounts by offence number. The price multiplier permits a reading in which “both” still means prison and a fine. The replacement leaves the court to infer that pairing. [Earlier section 118A(2)](https://www.indiacode.nic.in/bitstream/123456789/7126/1/27_of_1966_%28e%29.pdf#page=118) · [Gazette, section 4(2)(b)](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act61of2025KA.pdf#page=6) · [India Code consolidation](https://www.indiacode.nic.in/bitstream/123456789/8125/1/27_of_1966.pdf#page=119)

`karnataka_market_payment_clause_loses_named_fine_and_daily_amount` takes the sanctions and units printed in the earlier and replacement text. It checks that the former clause expressly supplies a two-times-price fine and a daily figure, and that the replacement supplies the multiplier for “both” and drops the separate daily figure. The calculation of any actual fine depends on the construction of the amended sentence.

### Tourism registration escalation cites a warning unavailable in the referenced clause

The replacement section 8(5) of the Karnataka Tourism Trade (Facilitation and Regulation) Act, 2015 permits escalating sanctions after an initial penalty or warning under section 8(4). The Gazette prints “warming” in the position where a warning would make sense. Section 8(4) supplies an offence with a fine of up to ₹10,000 upon conviction. It supplies no warning procedure. A court fine may satisfy the penalty limb of the new trigger. The separate warning limb still lacks a procedure at the address it cites. [Principal Act, sections 8(3)–(5)](https://prsindia.org/files/bills_acts/acts_states/karnataka/2015/2015KR21.pdf#page=8) · [Enacted trigger](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act61of2025KA.pdf#page=6)

`karnataka_tourism_escalation_cites_a_clause_with_no_warning` assumes the ordinary correction of “warming” to “warning.” It checks that the warning appears in the escalation trigger and is absent from the encoded sanctions at the cited subsection. The force of a warning under another source is a separate question.

### Tourist-site imprisonment clause omits a term

Section 24(8) of the Tourism Trade Act previously allowed a prison term of three months to three years among the sanctions for its specified conduct. Act 61 substitutes a prescribed penalty. New section 24(12) calls for considering imprisonment as a last resort for especially serious conduct and refers to definitions in the Act or rules. Section 24(12) sets no minimum or maximum term. The adjacent provision on suspension supplies a term for licensing sanctions. [Gazette, section 6(5)](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act61of2025KA.pdf#page=11) · [India Code consolidation, section 24](https://indiacode.gov.in/server/api/core/bitstreams/074f83b8-0716-4d66-a2ce-bfc6a51db4fd/content#page=16)

`karnataka_tourist_site_custody_has_no_stated_term` takes the former and enacted sanction lists as inputs. It checks that section 24 previously stated the custody bounds, that the amended list still mentions custody and that it supplies no numeric custody bounds. The legality of prescribing a term elsewhere and the meaning of the triggering conduct require separate analysis.

### Ordinary municipal fines point to the subject column

Section 431(1) of the Karnataka Municipal Corporations Act, 1976 uses the **third column** of Schedule XI to find the maximum ordinary fine. The previous table grouped the section and subsection addresses in its first numbered column, leaving monetary amounts in column 3. Act 61 replaces Schedule XI with a table that explicitly numbers section, subsection, subject and penalty as columns 1, 2, 3 and 4. Its separate amendment of section 431 targets subsection (2). Reading subsection (1) against the replacement’s printed numbering lands on the description of the conduct. The penalty heading and the amount beside each row give a reader a basis for construing the reference as a numbering error. [Former section 431 and table headings](https://uncomplycate.com/wp-content/uploads/2025/08/Karnataka-Decriminalisation-Amendment-of-Provisions-Act-2025-August182025.pdf#page=127) · [Gazette, section 11(2)–(3) and Schedule XI](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act61of2025KA.pdf#page=15)

`karnataka_ordinary_penalty_amount_reference_now_points_to_subject` checks the statutorily named column against the four printed column labels. It finds the subject in column 3 and the amount in column 4. The model is specific to the explicit numbering of Schedule XI.

### Ordinary municipal plumber penalty names the sewer-contents provision

The Schedule XI row for failing to disclose the name of a licensed plumber pairs section 240(2) with section 223. Section 240(2) applies section 218 to drain work, and section 218(2) is the duty to disclose the plumber's name. Section 223 instead restricts what may be passed into sewers. The earlier schedule carried the same error. Act 61 republishes it with a printed penalty of ₹1,000, previously ₹100. Section 240(2) itself and the row's subject identify the substantive duty. [Enacted row](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act61of2025KA.pdf#page=17) · [Earlier row](https://www.ielrc.org/content/e7613.pdf#page=347) · [Sections 218, 223 and 240](https://www.legitquest.com/act/karnataka-municipal-corporations-act-1976/6E85)

`karnataka_municipal_plumber_row_cites_the_sewer_contents_section` checks the printed section and subsection of the row and compares its added citation with the section that the parent provision actually incorporates. It leaves the effect of the correct primary address and subject for legal interpretation.

### Continuing municipal sewer penalty names a water-supply section

The replacement Schedule XII places the ₹500 continuing-breach entry for interference with the flow of sewer contents under section 219. Section 219 concerns water-supply works. Section 223(1)(a) describes introducing matter likely to interfere with the free flow of sewer contents. Schedule XI separately uses section 223 for its sewer-contents row. The old Schedule XII already had the mismatch. Section 431(2) keys liability to the listed statutory addresses and treats the subject descriptions as informational. That makes the number significant even when the description helps identify the likely intended row. [Section 431(2) and explanation](https://www.ielrc.org/content/e7613.pdf#page=273) · [Enacted ordinary rows](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act61of2025KA.pdf#page=16) · [Enacted continuing row](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act61of2025KA.pdf#page=25) · [Earlier Schedule XII](https://www.legitquest.com/act/karnataka-municipal-corporations-act-1976/6E85)

`karnataka_continuing_sewer_penalty_points_to_water_supply` takes the three rows and their subject descriptions. It checks that the continuing entry has the water-supply number, shares the sewer-contents subject with a different ordinary entry and carries ₹500. This result concerns that row alone.

## Madhya Pradesh

### Co-operative inquiry penalty loses its special recovery route

Before substitution, section 59-A(2) of the Madhya Pradesh Co-operative Societies Act, 1960 expressly allowed the Registrar to apply to a Magistrate to recover an inquiry penalty as if the Magistrate had imposed the fine. A 2010 Gazette amendment had already increased the ceiling from ₹5,000 to ₹50,000. Item 3(1) of Act 1 of 2025 substitutes the whole subsection. It retains the Registrar's penalty and the ₹50,000 ceiling and omits the Magistrate recovery sentence. Section 85 still provides general execution routes for Registrar orders. [Earlier section 59-A(2)](https://prsindia.org/files/bills_acts/acts_states/madhya-pradesh/1961/ActNo.17of1961MadhyaPradesh.pdf#page=55) · [Earlier increase](https://prsindia.org/files/bills_acts/acts_states/madhya-pradesh/2010/Madhya%20Pradesh%20Act%20No.%202%20of%202010.pdf#page=8) · [Enacted item 3(1)](https://mpvidhansabha.nic.in/Bill%202025/ACT%20No%201%20of%202025.pdf#page=12) · [Section 85](https://prsindia.org/files/bills_acts/acts_states/madhya-pradesh/1961/ActNo.17of1961MadhyaPradesh.pdf#page=73)

`mp_cooperative_inquiry_keeps_cap_and_drops_special_recovery` compares the penalty ceiling and the express recovery mechanism before and after substitution. It proves the loss of that mechanism within section 59-A(2). Collection through other statutory routes, including section 85, is outside that comparison.

## Sikkim

### Breeding licence subsection gives a penalty only for repeats

The substituted section 12(4) of the Sikkim Preservation of Rabies-Free State Act, 2017 requires a licence for commercial breeding of dogs and cats and prohibits owners from breeding them indiscriminately. Its express penalty of ₹6,000–₹10,000 starts on the second occurrence. The adjacent subsections expressly price first offences for their distinct duties. Union rules independently require registration of dog-breeding establishments. The first-occurrence gap concerns the penalty set out by section 12(4) itself. [Gazette, item 3(A)](https://www.sikkim.gov.in/uploads/Gazette/467_20260213.pdf#page=4) · [Union Dog Breeding and Marketing Rules, rule 3](https://awbi.gov.in/uploads/regulations/163310016236Dog%20Breeding%20and%20Marketing%20English.pdf#page=2)

`sikkim_breeding_subsection_sets_a_penalty_only_from_second_occurrence` takes the occurrence count and printed penalty range. It checks that the encoded subsection supplies no penalty for occurrence one and that it supplies the range for every occurrence from two onward. Applying other provisions, including the Union registration regime, requires its own facts and analysis.

### Livestock contraventions retain their cognizable classification after removal of prison

Item 4 substitutes a fixed fine of ₹5,000 for the earlier prison-or-fine sanctions in section 17 of the Sikkim Livestock and Livestock Products Control Act, 1985. Section 19 expressly classifies all offences under that Act as cognizable and bailable despite ordinary criminal procedure. Part II of the Bharatiya Nagarik Suraksha Sanhita, 2023 First Schedule gives fine-only offences the ordinary classification of non-cognizable and bailable, and section 5 preserves special law. The enacted amendment retains that special criminal-procedure classification alongside the reduced punishment. [Gazette, item 4](https://www.sikkim.gov.in/uploads/Gazette/467_20260213.pdf#page=5) · [Sikkim Code, principal Act](https://hcs.gov.in/hcs/sites/default/files/rules/sikkimcodevol2.pdf#page=904) · [BNSS, section 5](https://www.indiacode.nic.in/bitstream/123456789/20340/1/bnss%2C_2023.pdf#page=16) · [BNSS, First Schedule](https://www.indiacode.nic.in/bitstream/123456789/20340/1/bnss%2C_2023.pdf#page=219)

`sikkim_livestock_fine_only_clause_retains_special_cognizability` takes the new punishment and the classifications printed in the two laws. It checks the absence of prison in the replacement and the difference between the state classification and the ordinary central classification. The special provision matters to the use of criminal procedure, whose requirements for individual actions need separate application.

## Coverage and rebuttal checks

The [manifest](data/decriminalisation-review/sources.csv) pins the three Gazette scans by hash. The English review ranges cover 47 pages, with OCR used on 17. The [omission, appeal deadline and earlier code-name screen](tools/scan_state_amendment_schedules.py) recorded [four leads](data/decriminalisation-review/candidates.csv). Review also compared complete replacement clauses, checked the column numbers and selected rows in both Karnataka municipal schedules, and checked same-day and later amendments to the parent corporation Act. The [coverage results](data/decriminalisation-review/analysis.csv) count pages rather than statutory provisions. [Karnataka Act 65 of 2025](https://simpliance.in/download/file/dXBsb2Fkcy9nb3Z0bm90aWZpY2F0aW9uL25vdGlmaWNhdGlvbi1vbi10aGUta2FybmF0YWthLW11bmljaXBhbC1jb3Jwb3JhdGlvbnMtKGFtZW5kbWVudCktYWN0LTIwMjUucGRm) · [Karnataka Act 28 of 2026](https://egazette.servantsofknowledge.in/details/in.gazette.karnataka_eo.2026-04-10.10162/)

- The old Karnataka tourism brand-use clause referred to subsection (1) for the initial sanction. The substitution in section 26(4) corrects the reference to subsection (2). The closing words of that section occupy the next Gazette page. [Earlier section 26](https://prsindia.org/files/bills_acts/acts_states/karnataka/2015/2015KR21.pdf#page=15) · [Corrected address](https://prsindia.org/files/bills_acts/acts_states/karnataka/2025/Act61of2025KA.pdf#page=12)
- Madhya Pradesh's sections 170 and 171 deal with toll or cess. The same parent Act supplies separate inspection and recovery powers in sections 169 and 188. The omissions alone establish removal of the two specified provisions. [Gazette, item 5(2)](https://mpvidhansabha.nic.in/Bill%202025/ACT%20No%201%20of%202025.pdf#page=16) · [Parent Act](https://indiacode.gov.in/server/api/core/bitstreams/e13cb633-ab82-4ce4-a65e-bece32c1b051/content#page=78)
- The Madhya Pradesh planning department's consolidation records the omission of section 77(2) and retains the safeguards for entry in section 77(1). The deletion concerns the obstruction offence. [Planning department consolidation](https://mptownplan.gov.in/otherfiles/adhiniyam18032025E.pdf#page=54)
- The Sikkim Gazette image confirms the complete amount in the replacement livestock penalty across a line break. The OCR result ended the sentence before “thousand.” [Sikkim Gazette, item 4](https://www.sikkim.gov.in/uploads/Gazette/467_20260213.pdf#page=5)

To replay the scan, download the sources to one directory under their manifest names with a `.pdf` extension. Supply the OCR command described in the [regional amendment review](REGIONAL-AMENDMENT-REVIEW.md#coverage-and-review).

```sh
python vulnerabilities/tools/scan_state_amendment_schedules.py \
  vulnerabilities/data/decriminalisation-review/sources.csv downloaded-pdfs replay \
  --ocr-tool /path/to/ocr-pages --ocr-cache ocr-cache
```

Lean evaluates the rule data transcribed from these publications. The coverage figures describe this pass and leave further enactments, corrections, commencement instruments and delegated legislation open for review.
