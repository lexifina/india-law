# Act title variants and dated Gazette authority

The final pass checked 176 first-recital citations and 104 later occurrences against identified Act and Gazette editions. It uses India Law commit `758a0a03fcbecc8579e061fd4681f2662a2c9506` for the citation queues. The source review runs through 11 December 2026. A located address establishes that the selected edition contains the cited provision. The legal force of an instrument can depend on additional dates, savings or other statutory powers. [First-recital ledger](data/source-variant-citations/authority-resolutions.csv) · [Later-recital totals](data/source-variant-later-citations/review-totals.csv) · [Lean proofs](lean/IndiaSourceVariantAuthorities.lean)

## Tamil Nadu building rules

### SV01. Both Gazette recitals misspell the title of Act 35 of 1972

The Gazettes of 9 and 28 October 2026 both print “Panning” in the title cited for sections 32(4) and 122 of the Tamil Nadu Town and Country Planning Act, 1971. Both supply Tamil Nadu Act 35 of 1972, which matches the parent Act, and both use the correct title elsewhere in the rules. The two spellings in the same publications can lead exact-title searches past the enabling recital. [Act title and number](https://cag.gov.in/uploads/media/tntcp-act-20200726071405.pdf#page=1) · [9 October recital](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/441_Ex_III_1a_2026.pdf#page=1) · [28 October recital](https://www.stationeryprinting.tn.gov.in/gazette/2026/43_III_1A_2026.pdf#page=2) · [General rulemaking power](https://cag.gov.in/uploads/media/tntcp-act-20200726071405.pdf#page=77)

**Lean** · `both_tamil_nadu_recitals_misspell_the_identified_act` compares the three transcribed title words and verifies that both recitals give the Act's number and year.

### SV02. The same government order appears under two notification numbers

The 9 October extraordinary issue prints SRO A-18(a)/2026. The 28 October ordinary issue prints SRO A-20/2026. Both print G.O. Ms. No. 179 dated 7 October and the heading for amendments to the Tamil Nadu Combined Development and Building Rules, 2019. The two Gazette identifiers matter when tracing the order and its publication. [Extraordinary issue and its SRO](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/441_Ex_III_1a_2026.pdf#page=1) · [Ordinary issue date](https://www.stationeryprinting.tn.gov.in/gazette/2026/43_III_1A_2026.pdf#page=1) · [Ordinary issue and its SRO](https://www.stationeryprinting.tn.gov.in/gazette/2026/43_III_1A_2026.pdf#page=2)

**Lean** · `one_tamil_nadu_order_appears_under_two_sro_numbers` checks the equality of the transcribed order number and date, the inequality of the SRO numbers, and the order of publication dates.

### SV03. The joint liability recital leaves each person's statutory elements to be established

Part XII(b) in each publication says the applicant and third-party certifier are jointly and severally liable for prosecution and punishment under section 236 of the Bharatiya Nyaya Sanhita, 2023. Section 236 addresses a materially false statement in a declaration the person made or subscribed and that a recipient is legally bound or authorised to receive as evidence. The person's own knowledge or belief is part of the offence. For example, an applicant may know a statement is false while a certifier believes it is true. The rule's joint wording can obscure which facts must be established for each person under that section. [9 October liability provision](https://www.stationeryprinting.tn.gov.in/extraordinary/2026/441_Ex_III_1a_2026.pdf#page=5) · [28 October liability provision](https://www.stationeryprinting.tn.gov.in/gazette/2026/43_III_1A_2026.pdf#page=5) · [Section 236 offence elements](https://www.mha.gov.in/files/documents/250883_english_01042024.pdf#page=66)

**Lean** · `one_declarants_knowledge_does_not_supply_the_others_section_236_elements` checks a hypothetical pair of declarations. Each person is assumed to have made or subscribed to a materially false declaration receivable by law as evidence. Only one meets the modeled knowledge-or-belief requirement. Lean verifies that only that person meets all four modeled elements. The example leaves the admissibility or legal effect of any actual certificate open.

## Historical names and commencement

### SV04. A September 2026 Karnataka rule still uses the pre-1999 mining Act title

The June 1958 Gazette uses “Regulation and Development” for Act 67 of 1957. Section 3 of Act 38 of 1999 changed the short-title wording to “Development and Regulation” from 18 December 1999. The Karnataka Gazette of 2 September 2026 uses the earlier ordering beside the same Act number in its section 15 recital. The Act number and section locate the rulemaking power despite the stale title. [Earlier title in the 1958 Gazette](https://archive.org/download/in.gazette.e.1958.884/E-2069-1958-0079-93704.pdf#page=2) · [Short-title amendment and effective date](https://indiacode.gov.in/server/api/core/bitstreams/1ae09a59-de04-4e6a-8959-a8181fc31905/content#page=6) · [Current short title and Act number](https://indiacode.gov.in/server/api/core/bitstreams/1ae09a59-de04-4e6a-8959-a8181fc31905/content#page=6) · [Karnataka section 15 recital](https://archive.org/download/in.gazette.karnataka_d.2026-09-02.11117/11117.pdf#page=16)

**Lean** · `the_post_amendment_karnataka_recital_uses_the_historical_mining_title` compares the transcribed words, dates and Act numbers. It verifies that the 2026 issue follows the amendment and uses the earlier wording and same Act number.

### SV05. The Boilers Act repeal preserves existing rules until replaced

The Boilers Act, 2025 received assent on 4 April. S.O. 1943(E) appoints 1 May 2025 for the Act's provisions to come into force. Section 45(1) repeals the 1923 Act and section 45(2)(a) continues the instruments it specifies until replacement. The Gazette citation date and any saving for the individual instrument both matter when reviewing references to the former Act. [2025 Act and assent date](https://egazette.gov.in/WriteReadData/2025/262299.pdf#page=1) · [Commencement of the Act](https://egazette.gov.in/WriteReadData/2025/262788.pdf#page=2) · [Repeal and saving of existing instruments](https://egazette.gov.in/WriteReadData/2025/262299.pdf#page=18)

**Lean** · `boilers_repeal_takes_effect_with_commencement_and_rules_have_a_saving` verifies the order of the assent and effective dates and the recorded repeal address. It takes the whole-Act commencement and the saving for prior rules from the published texts.

### SV06. Two rural employment notices share an effective date and invoke different powers

S.O. 2382(E) invokes section 1(2) of Act 36 of 2025 and appoints 1 July 2026 for the new Act to commence. S.O. 2383(E) invokes section 37(1) and appoints the same date for repeal of the Mahatma Gandhi National Rural Employment Guarantee Act, 2005 and the instruments listed in the notice. Each legal event has its own Gazette notice. [Replacement commencement under section 1(2)](https://egazette.gov.in/WriteReadData/2026/272413.pdf#page=2) · [Separate repeal under section 37(1)](https://egazette.gov.in/WriteReadData/2026/272414.pdf#page=2)

**Lean** · `two_rural_employment_notifications_use_distinct_powers_on_the_same_day` compares the transcribed dates, notification numbers and lawmaking addresses.

## Reproduction and pending coverage

Reconstruct the incoming queues using the [preceding State-edition review](STATE-EDITION-AUTHORITY-AUDIT.md#reproduction-and-pending-coverage). Download the PDFs listed in the source register and supply adjacent UTF-8 page text marked `--- PDF N ---`. The review reuses selected previously verified Act pages where the title, identifier and applicable edition support the match. It checks additional Act pages for State recruitment, planning, tax and market provisions and for selected central Acts. [Source register](data/source-variant-citations/sources.csv) · [Checked page wording](data/source-variant-citations/source-checklist.csv)

```sh
python vulnerabilities/tools/scan_gazette_authority_cohorts.py \
  previous-first.csv documents vulnerabilities/data/source-variant-citations first-review

python vulnerabilities/tools/check_additional_gazette_recitals.py \
  previous-later.csv documents vulnerabilities/data/source-variant-later-citations later-review

python vulnerabilities/tools/rebuild_gazette_queue.py first \
  previous-first.csv remaining-first.csv first-review/authority-resolutions.csv

python vulnerabilities/tools/rebuild_gazette_queue.py later \
  previous-later.csv remaining-later.csv later-review/reviewed-occurrences.csv

lean -DwarningAsError=true vulnerabilities/lean/IndiaSourceVariantAuthorities.lean
```

The first-recital queue has 15,815 of 19,334 citations checked and 3,519 open. The later-recital queue outside the index has 13,210 of 14,630 occurrences checked and 1,420 open. The figures measure the two queues in the pinned corpus. The corpus and external source registers cover a subset of Indian legislation, and the Lean models use the recorded source readings and stated facts.

AI assisted with screening, research, drafting and formalization.
