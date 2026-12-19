"""Scan a pinned India-law tree. Usage: python3 cross_act_scan.py INDIA_TREE OUTPUT_DIR"""
import argparse
import csv
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

# Exact statute title, year in the short title, Act number and year, and repeal/savings evidence in the pinned corpus.
REGISTER = [
    ("Monopolies and Restrictive Trade Practices Act", 1969, 54, 1969, "competition-act-2002/sec-066"),
    ("Sick Industrial Companies (Special Provisions) Act", 1985, 1, 1986, "insolvency-and-bankruptcy-code-2016/schedule-08"),
    ("Consumer Protection Act", 1986, 68, 1986, "consumer-protection-act-2019/sec-107"),
    ("Indian Penal Code", 1860, 45, 1860, "bharatiya-nyaya-sanhita-2023/sec-358"),
    ("Code of Criminal Procedure", 1973, 2, 1974, "bharatiya-nagarik-suraksha-sanhita-2023/sec-531"),
    ("Indian Evidence Act", 1872, 1, 1872, "bharatiya-sakshya-adhiniyam-2023/sec-170"),
    ("Arbitration Act", 1940, 10, 1940, "arbitration-and-conciliation-act-1996/sec-085"),
    ("Land Acquisition Act", 1894, 1, 1894, "right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act/sec-114"),
    ("Standards of Weights and Measures Act", 1976, 60, 1976, "legal-metrology-act-2009/sec-057"),
    ("Standards of Weights and Measures (Enforcement) Act", 1985, 54, 1985, "legal-metrology-act-2009/sec-057"),
]

# The 2026 Industrial Relations amendment and the Social Security corrigendum are
# material to commencement. The directed references and exceptions are documented in review.md.
REPEAL_FAMILIES = {
    "code-on-wages-2019/sec-069": [
        ("Payment of Wages Act", 1936, 4), ("Minimum Wages Act", 1948, 11),
        ("Payment of Bonus Act", 1965, 21), ("Equal Remuneration Act", 1976, 25),
    ],
    "industrial-relations-code-2020/sec-104": [
        ("Trade Unions Act", 1926, 16), ("Industrial Employment (Standing Orders) Act", 1946, 20),
        ("Industrial Disputes Act", 1947, 14),
    ],
    "code-on-social-security-2020/sec-164": [
        ("Employee's Compensation Act", 1923, 8), ("Employees' State Insurance Act", 1948, 34),
        ("Employees' Provident Funds and Miscellaneous Provisions Act", 1952, 19),
        ("Employment Exchanges (Compulsory Notification of Vacancies) Act", 1959, 31),
        ("Maternity Benefit Act", 1961, 53), ("Payment of Gratuity Act", 1972, 39),
        ("Cine-Workers Welfare Fund Act", 1981, 33),
        ("Building and Other Construction Workers' Welfare Cess Act", 1996, 28),
        ("Unorganised Workers' Social Security Act", 2008, 33),
    ],
    "occupational-safety-health-and-working-conditions-code-2020/sec-143": [
        ("Factories Act", 1948, 63), ("Plantations Labour Act", 1951, 69), ("Mines Act", 1952, 35),
        ("Working Journalists and other Newspaper Employees (Conditions of Service) and Miscellaneous Provisions Act", 1955, 45),
        ("Working Journalists (Fixation of Rates of Wages) Act", 1958, 29),
        ("Motor Transport Workers Act", 1961, 27), ("Beedi and Cigar Workers (Conditions of Employment) Act", 1966, 32),
        ("Contract Labour (Regulation and Abolition) Act", 1970, 37),
        ("Sales Promotion Employees (Conditions of Service) Act", 1976, 11),
        ("Inter-State Migrant Workmen (Regulation of Employment and Conditions of Service) Act", 1979, 30),
        ("Cine-Workers and Cinema Theatre Workers (Regulation of Employment) Act", 1981, 50),
        ("Dock Workers (Safety, Health and Welfare) Act", 1986, 54),
        ("Building and Other Construction Workers (Regulation of Employment and Conditions of Service) Act", 1996, 27),
    ],
    "income-tax-act-2025/sec-536": [("Income-tax Act", 1961, 43)],
}
for evidence, entries in REPEAL_FAMILIES.items():
    REGISTER.extend((title, year, number, year, evidence) for title, year, number in entries)

# The former name of Act 8 of 1923 is explicit in older statutes.
TITLE_ALIASES = {"Employee's Compensation Act": ("Workmen's Compensation Act", "Employees' Compensation Act")}

SECTION = r"(?<![\w-])section\s+(\d+[a-z]{0,4})"
END_SECTION = r"\s*((?:\(\s*[0-9a-z]+\s*\)\s*)*)[,]?\s*of\s+(?:the\s+)?"
TITLE = r"([a-z][a-z()'’&,. -]{1,140}?\b(?:Act|Code|Sanhita|Adhiniyam)),?\s*((?:18|19|20)\d\d)\b"
DIRECT = re.compile(SECTION + END_SECTION + TITLE, re.I)
LEAD = re.compile(r"\b(?:in exercise of (?:the )?powers? conferred|in exercise of (?:the )?powers? vested)\b", re.I)
SUB = re.compile(r"sub[- ]?section\s*\(\s*([0-9]+[a-z]?)\s*\)\s*,?\s*of\s*$", re.I)
HISTORY = re.compile(r"\b(?:repeal(?:ed)?|savings?|anything done|pending|immediately before|as it stood|deemed to have|prior to|before the commencement)\b", re.I)
AUTHORITY_GLOBS = (
    "regulators/**/*.md", "central/gazette/**/*.md", "states/*/gazette/**/*.md", "union-territories/*/gazette/**/*.md",
)
AUTHORITY_CANDIDATES = {
    "section_absent_in_snapshot", "subsection_label_not_found_in_snapshot", "omission_marker_in_snapshot",
}


def normalized(title):
    return " ".join(re.findall(r"[a-z0-9]+", re.sub(r"^the\s+", "", title.lower())))


def stripped(raw):
    if raw.startswith("---\n"):
        raw = raw.partition("\n---\n")[2]
    raw = raw.partition("Notes in the official text:")[0]
    return " ".join(" ".join(line for line in raw.splitlines() if not line.startswith("#")).split())


def write_csv(dest, header, rows):
    with dest.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(header)
        writer.writerows(rows)


def central_titles(root):
    titles = defaultdict(set)
    for md in sorted((root / "central/acts").glob("*/README.md")):
        first = md.open(encoding="utf-8").readline().strip("# \n")
        title = re.match(r"(.+?(?:Act|Code|Sanhita|Adhiniyam))[, ]+\s*((?:18|19|20)\d\d)\b", first, re.I)
        if title:
            titles[(normalized(title[1]), title[2])].add(md.parent)
    return titles


def authority_recital(body, lead):
    return re.split(r"[;!?]|\.(?:\s|$)|\bhereby\b", body[lead.end():lead.end() + 550], maxsplit=1, flags=re.I)[0]


def authority_address(root, titles, testable, recital, match):
    section, compact, title, year = match.groups()
    dirs = titles.get((normalized(title), year), set())
    before = SUB.search(recital[:match.start()])
    short = re.match(r"\(\s*([0-9]+[a-z]?)\s*\)", compact, re.I)
    para = short[1] if short else before[1] if before else ""
    if len(dirs) != 1:
        return para, "", "parent_outside_index"
    act = next(iter(dirs))
    n, suffix = re.fullmatch(r"(\d+)([a-z]*)", section.lower()).groups()
    if act not in testable:
        testable[act] = {p.stem.removeprefix("sec-").replace("-", "").lstrip("0"): p for p in sorted(act.glob("sec-*.md"))}
    p = testable[act].get(str(int(n)) + suffix)
    target = (p or act).relative_to(root).as_posix()
    if p is None:
        return para, target, "section_absent_in_snapshot"
    text = stripped(p.read_text(encoding="utf-8"))
    if re.match(r"^(?:\d+[a-z]?\s*[.\-—:]\s*){0,2}(?:\d*\[)?\s*[\[(]?(?:repealed|omitted)\b", text, re.I):
        return para, target, "omission_marker_in_snapshot"
    if para and not re.search(r"\(\s*" + re.escape(para) + r"\s*\)", text, re.I):
        return para, target, "subsection_label_not_found_in_snapshot"
    state = "section_present_subsection_marker_present" if para else "section_present"
    return para, target, state


def main(root, out):
    out.mkdir(parents=True, exist_ok=True)
    counts = Counter()
    central = root / "central/acts"
    titles = central_titles(root)
    counts["central_parent_titles_indexed"] = sum(len(dirs) == 1 for dirs in titles.values())
    testable = {}
    reg = []
    for title, year, number, numberyear, repeal in REGISTER:
        body = stripped((central / (repeal + ".md")).read_text(encoding="utf-8"))
        if title.lower() not in body.lower() or "repeal" not in body.lower():
            raise ValueError("changed repealer source: " + repeal)
        num = rf"\((?:Act\s+(?:No\.?\s*)?)?{number}\s+of\s+{numberyear}\)"
        forms = [title, *TITLE_ALIASES.get(title, ())]
        name = "|".join(re.escape(form).replace("'", "['’]?").replace(r"\-", "[- ]") for form in forms)
        reg.append(re.compile(rf"\b(?:{name})(?:\s*,?\s*{year}\b(?:\s*{num})?|\s*{num})", re.I))

    cross = []
    for glob in ("central/acts/*/sec-*.md", "states/*/acts/*/sec-*.md", "union-territories/*/acts/*/sec-*.md", "constitution/art-*.md"):
        for path in sorted(root.glob(glob)):
            group = path.relative_to(root).parts[0]
            counts["cross_files_" + group] += 1
            raw = path.read_text(encoding="utf-8")
            body = stripped(raw)
            for entry, match_title in zip(REGISTER, reg):
                title, year, number, numberyear, repeal = entry
                if path == central / (repeal + ".md"):
                    continue
                for m in match_title.finditer(body):
                    before = body[max(0, m.start() - 120):m.start()]
                    target = re.search(SECTION + END_SECTION + "$", before, re.I)
                    if not target and not re.search(rf"\((?:Act\s+(?:No\.?\s*)?)?{number}\s+of\s+{numberyear}\)", m[0], re.I):
                        continue
                    nearby = body[max(0, m.start() - 175):m.end() + 175]
                    cross.append((path.relative_to(root).as_posix(), m.start(), m[0], target[1] if target else "", repeal, bool(HISTORY.search(nearby)), nearby))

    authority = []
    for glob in AUTHORITY_GLOBS:
        for path in sorted(root.glob(glob)):
            rel = path.relative_to(root).as_posix()
            counts["authority_files_" + rel.split("/")[0]] += 1
            with path.open(encoding="utf-8") as stream:
                raw = stream.read(40000)
            body = stripped(raw)[:12000]
            lead = LEAD.search(body)
            if not lead:
                continue
            counts["files_with_power_formula"] += 1
            # Only the first recital, bounded to the authority phrase and before the operative wording.
            recital = authority_recital(body, lead)
            matches = list(DIRECT.finditer(recital))
            if matches:
                counts["files_with_direct_authority_citation"] += 1
            for match in matches:
                para, target, state = authority_address(root, titles, testable, recital, match)
                counts[state] += 1
                authority.append((rel, match[0], para, target, state, recital.strip()))
    counts["cross_matches"] = len(cross)
    counts["cross_source_files"] = len({row[0] for row in cross})
    counts["cross_history_marked"] = sum(row[5] for row in cross)
    counts["authority_rows"] = len(authority)
    counts["repealed_titles_in_register"] = len(REGISTER)
    write_csv(out / "cross_act.csv", ["source", "body_offset", "citation", "section", "repeal_evidence_under_central_acts", "historical_word_nearby", "context"], cross)
    header = ["source", "citation", "cited_subsection", "target", "snapshot_result", "recital"]
    write_csv(out / "authority.csv", header, authority)
    write_csv(out / "authority_flags.csv", header, (r for r in authority if r[4] in AUTHORITY_CANDIDATES))
    (out / "scope.json").write_text(json.dumps(dict(sorted(counts.items())), indent=2) + "\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("india_tree", type=Path)
    parser.add_argument("out", type=Path)
    args = parser.parse_args()
    main(args.india_tree, args.out)
