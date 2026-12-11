"""Record the evidence level for each structural flag in the pinned snapshot."""
import argparse
import csv
import re
from collections import Counter
from pathlib import Path

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("snapshot", type=Path)
parser.add_argument("flags", type=Path)
parser.add_argument("output", type=Path)
args = parser.parse_args()
root, source, out = args.snapshot, args.flags, args.output
out.parent.mkdir(parents=True, exist_ok=True)
manual = {}
def assign(act, file, reference, outcome, reason):
    manual[(act, file, reference)] = (outcome, reason)

assign("maharashtra-tenancy-and-agricultural-lands-act-1948","sec-072-c.md","32l","verified-stale-reference","Section 72C list retained 32L after 1965 repeal; same list already includes 32K.")
assign("maharashtra-village-panchayats-act-1959","sec-026.md","25(3)(a)","verified-missing-reference","Official copy on pages 30-31; direct target is unlettered. Section 14A(a) corroborates 25(2)(a).")
assign("maharashtra-zilla-parishads-and-panchayat-samitis-act-1961","sec-111.md","9(1)(c)","verified-reused-label","Deleted 1994; April 2026 restored the letter for nominees selected only after the President's election.")
assign("maharashtra-zilla-parishads-and-panchayat-samitis-act-1961","sec-111.md","9(2)","target-present-distinct-publication","Section 9(2) covers other groups; new nominees are published under 10-1A(5).")
assign("maharashtra-recognition-of-trade-unions-and-prevention-of-unfair-labour-practices-act-1971","sec-030.md","20(7)","official-editions-disagree","Law Department prints (7); Labour Department and section 13(2) support (1).")
assign("maharashtra-employees-of-private-schools-conditions-of-service-regulation-act-1977","sec-015.md","9(1)(d)","official-editions-disagree","Older Law Department prints (b); HC copy prints (d). Supreme Court separately addresses limitation in section 9.")
assign("real-estate-regulation-and-development-act-2016","sec-084.md","53(4)(h)","corrected-by-corrigendum","2016 Gazette second corrigenda, page 35 line 15, explicitly substitutes (g).")
assign("mental-healthcare-act-2017","sec-121.md","82(2)(e)","verified-missing-reference","Section 74(2)(e) matches prescribed disqualifications and Rules use section 74(2).")
assign("sexual-harassment-of-women-at-workplace-prevention-prohibition-and-redressal-act-2013","sec-029.md","11(2)(c)","verified-missing-reference","Section 11(2) unlettered; 11(3)(c) directly supports prescribed inquiry matters.")
assign("indian-ports-act-2025","sec-077.md","16(2)","verified-target-present","Gazette prints (2); neighbouring 77(2)(b) gives the right citation but the wrong body.")
assign("maharashtra-medical-practitioners-act-1961","sec-040.md","18(3)","historical-transition","Express saving for pre-appointed-day list; section 18 later substituted. No general live defect established.")
assign("maharashtra-medical-practitioners-act-1961","sec-017.md","18(2)(a)","historical-transition","Use of 1965 cut-off in a historical entitlement; check section 18 at that earlier date.")
for f, ref in [("sec-052.md","35(1)"),("sec-052.md","41(1)"),("sec-053.md","21(1)")]:
    assign("goa-investment-promotion-and-facilitation-of-single-window-clearance-act-2021",f,ref,"verified-corpus-split","Opening marker attached to previous section; confirmed in official Goa Gazette.")
for f, ref in [("sec-021.md","(2)"),("sec-039.md","(1)"),("sec-042.md","(1)"),("sec-053.md","(1)")]:
    assign("goa-investment-promotion-and-facilitation-of-single-window-clearance-act-2021",f,ref,"verified-corpus-wrap","Wrapped reference and genuine label, confirmed against official Goa Act.")
for ref in ["3","4","6","27"]:
    assign("bombay-pleaders-act-1920","sec-002.md",ref,"historical-repeal-qualification","Old definitional exception names a repealed provision; Advocates Act sections 50 and 55-58 require historical scope.")
assign("bombay-pleaders-act-1920","sec-031.md","27","historical-repeal-qualification","Old costs provision cites repealed disciplinary procedure; see 1961 Advocates Act section 50(4)(b), (5) and savings.")
assign("constitution","art-394.md","380","historical-commencement","Original Article 394 describes commencement in 1949, when Article 380 existed.")
assign("constitution","art-354.md","272","range-endpoints-valid","Article 354 names a range 268 to 279; scanner expanded the intervening omitted number.")
assign("constitution","art-270.md","(2)","verified-corpus-wrap","The first (2). ends the sentence beginning in (1B), then the actual (2) starts.")
for a,f,r in [
("delhi-municipal-corporation-act-1957","sec-170.md","126"),("petroleum-and-natural-gas-regulatory-board-act-2006","sec-057.md","44"),("information-technology-act-2000","sec-087.md","52a"),("carriage-by-road-act-2007","sec-020.md","4(4)(d)"),("cinematograph-act-1952","sec-005-a.md","4(1)(i)"),("insolvency-and-bankruptcy-code-2016","sec-240.md","208(2)(f)"),("insolvency-and-bankruptcy-code-2016","sec-240.md","220(7)"),("insolvency-and-bankruptcy-code-2016","sec-239.md","79(13)(e)"),("insolvency-and-bankruptcy-code-2016","sec-239.md","81(3)(e)")]:
    assign(a,f,r,"previously-documented","Existing repository audit addresses this reference.")

assign("delhi-municipal-corporation-act-1957","sec-099.md","3(1a)","verified-stale-reference","Municipal fund naming clause refers to an area under the 2011 section replaced in May 2022.")
assign("maharashtra-municipal-councils-nagar-panchayats-and-industrial-townships-act-1965","sec-345-a.md","63(3)","verified-spent-transition","Section 345A(5)-(6) transition ended by 31 December 1968; later changes in committees do not generate a present conflict.")
assign("maharashtra-municipal-councils-nagar-panchayats-and-industrial-townships-act-1965","sec-105.md","114(3)","amendment-target-present","Capital-value provisions were inserted in the 2010 State Gazette; the sec-114 file ends at (2).")
assign("cinematograph-act-1952","sec-008.md","4(3)","verified-target-present","Act 12 of 2023 substituted section 4 including subsection (3) on television or other media.")
assign("central-road-fund-act-2000","sec-012.md","8(1)","verified-target-present","Original Central Road Fund Gazette labels the accounts subsection (1); OCR rendered it (i).")
for a,f,r,law in [
("bharatiya-nagarik-suraksha-sanhita-2023","sec-359.md","3(5)","Bharatiya Nyaya Sanhita, 2023"),
("black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015","sec-071.md","9(3)","Conservation of Foreign Exchange and Prevention of Smuggling Activities Act, 1974"),
("central-universities-act-2009","sec-046.md","4(1)","Uttar Pradesh State Universities Act, 1973"),
("income-tax-act-2025","sec-515.md","271(1)(ii)","Income-tax Act, 1961"),
("railways-act-1989","sec-090.md","3(3c)","Essential Commodities Act, 1955"),
("university-of-allahabad-act-2005","sec-046.md","12(2)(b)","Uttar Pradesh State Universities Act, 1973"),
("sabka-bima-sabki-raksha-amendment-of-insurance-laws-act-2025","sec-075.md","3(2)","principal Act whose section the amending Act substitutes")]:
    assign(a,f,r,"outside-same-act","Source text expressly applies to "+law+".")
assign("delhi-municipal-corporation-act-1957","sec-516.md","286","historical-transition","Saving of measures predating commencement; historically existing section 286 is named.")
assign("khadi-and-village-industries-commission-act-1956","sec-002.md","3","editorial-reference","The operative definition names section 10; section 3 references occur in amendment notes.")
assign("railways-act-1989","sec-197.md","176","range-endpoint-repealed","Section 176 is the repealed end of ranges 173-176 and 172-176; other members remain defined. Literal drafting residue; substantive effect unestablished.")
assign("indian-council-of-world-affairs-act-2001","sec-019.md","14(6)","source-file-conflation","Corpus section 19 includes later rules and regulations sections; OCR renders final subsection (d) in section 14.")
assign("indian-council-of-world-affairs-act-2001","sec-019.md","15(6)","source-file-conflation","Corpus section 19 includes later rules and regulations sections; requires official text for exact locator.")
assign("delhi-municipal-corporation-act-1957","sec-347-c.md","228","outside-same-act","The named sections 193 and 228 belong to the Indian Penal Code, not the Municipal Corporation Act.")
assign("maharashtra-police-act-1951","sec-117.md","114","range-endpoints-valid","The text specifies sections 99 to 116 inclusive. Repealed 114 lies between the two endpoints.")
def classify(row):
    path = Path(row["path"])
    key = (path.parent.name, path.name, row["reference"])
    if key in manual:
        return manual[key]
    if row["detector"] == "placeholder_ref":
        return "unresolved-placeholder", "Research governing amendment and savings; target is a placeholder in the snapshot."
    if row["detector"] == "missing_subunit":
        body = (root/row["evidence"]).read_text().split("Notes in the official text:")[0]
        labels = re.findall(r"\(([^()]+)\)",row["reference"])
        # Do not infer a parent-child relationship from isolated OCR labels.
        if path.parent.name == "constitution" and len(labels)==1:
            label = re.escape(labels[0])
            pattern = r"(?:--|—|^\s*)\(\s*"+label+r"\s*\)\s+[A-Z]"
            if re.search(pattern,body,flags=re.M|re.I):
                return "target-label-in-snapshot","Target article visibly opens with or contains the cited clause; parser missed its format."
        if all(re.search(r"\(\s*"+re.escape(l)+r"\s*\)",body,flags=re.I) for l in labels):
            return "markers-found-review-context","All printed labels occur in target snapshot text; their hierarchy, headings and amendments need contextual review."
        return "unresolved-missing-marker","Marker absent at simple text match; verify original, annotations and amended text."
    text=(root/path).read_text().split("Notes in the official text:")[0]
    lines=[s.strip() for s in text.splitlines() if s.strip()]
    ref = re.escape(row["reference"])
    starts = [(i,s) for i,s in enumerate(lines) if re.match(r"^(?:\d+\[)?"+ref,s,flags=re.I)]
    spill = [(i,s) for i,s in starts if i and re.search(r"(sub[- ]?section|clause|article|paragraph)\s*$",lines[i-1],flags=re.I) and re.match(ref+r"(?:\s+of\b|[.,;:)]|$)",s,re.I)]
    if spill and len(starts)-len(spill)<=1 and len(starts)>=2:
        return "wrapped-citation-evidence","An apparent numbered line continues the preceding reference; visible at line "+str(spill[0][0]+1)+" of nonblank text."
    number = re.match(r"sec-(0*[0-9]+)",path.name)
    if number and row["reference"].startswith("("):
        base = str(int(number[1]))
        h = re.compile(r"(?<![a-z0-9])"+base+r"[-‑]?[a-z]{1,3}\.(?=\s|$)",re.I)
        groups = []
        for pos,line in enumerate(lines):
            # An appended section number in the text need only trigger review of the boundaries.
            m=h.search(line)
            if m and ("[" in line[max(0,m.start()-3):m.start()] or m.start()==0):
                groups.append(pos)
        if any(any(i<=b for i,_ in starts) and any(i>b for i,_ in starts) for b in groups):
            return "joined-section-evidence","Repeated labels straddle a different explicit numbered section heading in this file; check text hierarchy."
    if len(starts)>=2 and all(re.fullmatch(ref+r"[.:]?",s,re.I) for _,s in starts):
        return "isolated-number-evidence","The matches contain only a parenthesised number; possible table columns, headings, or wrapped text."
    return "duplicate-needs-layout-review","A repeated paragraph label may belong to tables, multiple quoted or joined sections, or amending text."
seen=Counter()
tallies=Counter()
with source.open() as src,out.open("w",newline="") as dst:
    writer=csv.writer(dst,lineterminator="\n")
    writer.writerow(("input_row","dataset","detector","path","reference","target_or_scan_evidence","disposition","basis"))
    for n,r in enumerate(csv.DictReader(src),2):
        if r["detector"] not in ("placeholder_ref","missing_subunit","dup_label"): continue
        if r["dataset"] not in ("central/acts","states/acts","constitution"): continue
        reason=classify(r)
        writer.writerow([n,r["dataset"],r["detector"],r["path"],r["reference"],r["evidence"],*reason])
        tallies[reason[0]]+=1
print(sum(tallies.values()),tallies)
