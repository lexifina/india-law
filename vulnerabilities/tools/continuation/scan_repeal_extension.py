"""Use Python 3.9+ to run: python3 scan_repeal_extension.py INDIA_ROOT OUTDIR."""

import argparse
import csv
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

# The section 2 charging provisions expressly repeal these schedules in full.
SCHEDULES = [
    (
        2019,
        31,
        "Second",
        58,
        "2019-08-08",
        "https://www.indiacode.nic.in/bitstream/123456789/11956/1/a2019____31.pdf",
    ),
    (
        2023,
        37,
        "Third",
        76,
        "2023-12-17",
        "https://www.indiacode.nic.in/bitstream/123456789/19719/1/A202337.pdf",
    ),
    (
        2025,
        37,
        "Second",
        71,
        "2025-12-20",
        "https://www.indiacode.nic.in/bitstream/123456789/22046/1/A2025-37.pdf",
    ),
]
# Day refers to commencement of the repeal. Keep unresolved telecom timing distinct.
MODERN = [
    (
        "Aircraft Act",
        1934,
        "Bharatiya Vayuyan Adhiniyam 2024 s43",
        "2025-01-01",
        "https://egazette.gov.in/WriteReadData/2024/259352.pdf#page=16",
        "https://egazette.gov.in/WriteReadData/2024/259757.pdf",
    ),
    (
        "Press and Registration of Books Act",
        1867,
        "Press and Registration of Periodicals Act 2023 s22",
        "2024-03-01",
        "https://prgi.gov.in/sites/default/files/2024-02/press_and_registration_of_periodicals_act_2023_0.pdf#page=8",
        "https://prgi.gov.in/en/about-us/prp-act-2023",
    ),
    (
        "Indian Post Office Act",
        1898,
        "Post Office Act 2023 s16",
        "2024-06-18",
        "https://www.indiacode.nic.in/indiacode/handle/123456789/20064",
        "https://egazette.gov.in/WriteReadData/2024/254753.pdf",
    ),
    (
        "Indian Ports Act",
        1908,
        "Indian Ports Act 2025 s85",
        "2026-04-01",
        "https://egazette.gov.in/WriteReadData/2025/265616.pdf",
        "https://egazette.gov.in/WriteReadData/2026/271229.pdf",
    ),
    (
        "Indian Bills of Lading Act",
        1856,
        "Bills of Lading Act 2025 s6",
        "2025-09-10",
        "https://egazette.gov.in/WriteReadData/2025/264940.pdf",
        "https://egazette.gov.in/WriteReadData/2025/266038.pdf",
    ),
    (
        "Indian Carriage of Goods by Sea Act",
        1925,
        "Carriage of Goods by Sea Act 2025 s12",
        "2025-09-10",
        "https://egazette.gov.in/WriteReadData/2025/265333.pdf",
        "https://egazette.gov.in/WriteReadData/2025/266033.pdf",
    ),
    (
        "Boilers Act",
        1923,
        "Boilers Act 2025 s45",
        "2025-05-01",
        "https://egazette.gov.in/WriteReadData/2025/262299.pdf",
        "https://egazette.gov.in/WriteReadData/2025/262788.pdf",
    ),
    *[
        (
            n,
            y,
            "Immigration and Foreigners Act 2025 s36",
            "2025-09-01",
            "https://egazette.gov.in/WriteReadData/2025/262300.pdf",
            "https://egazette.gov.in/WriteReadData/2025/265834.pdf",
        )
        for n, y in [
            ("Passport (Entry into India) Act", 1920),
            ("Registration of Foreigners Act", 1939),
            ("Foreigners Act", 1946),
            ("Immigration (Carriers' Liability) Act", 2000),
        ]
    ],
    *[
        (
            n,
            y,
            "Telecommunications Act 2023 s60",
            "",
            "https://dbnstaging.dbn.gov.in/documents/acts-rules/telecommunications-act-2023.pdf#page=22",
            "https://trai.gov.in/sites/default/files/2025-02/Letter_to_Secy_MIB_21022025.pdf",
        )
        for n, y in [
            ("Indian Telegraph Act", 1885),
            ("Indian Wireless Telegraphy Act", 1933),
        ]
    ],
]
SCHEDULE_TITLE = re.compile(
    r"\bThe ((?:(?!\bThe\s)[^\n])*?\bAct),?\s+((?:18|19|20)\d{2})\b"
)
ACT_YEAR = re.compile(r"\bact\s+((?:18|19|20)\d{2})\b")
NONWORD = re.compile("[^a-z0-9]+")
PROVISION = re.compile(
    r"\b(?:section|sections|article)\s+\d+[a-z]{0,4}(?:\s*\w{1,3})?\s+of\s+(?:the\s+)?$",
    re.I,
)
HIST = re.compile(
    r"\b(?:repeal(?:ed)?|savings?|prior to|before the commencement|immediately before|as it stood|pending|previously)\b"
)
DATE = re.compile(r'(?m)^(?:issued|published): "(\d{4}-\d{2}-\d{2})"')


def norm(s):
    return NONWORD.sub(" ", s.lower()).strip()


def saved(path, header, rows):
    with path.open("w", encoding="utf-8", newline="") as out:
        w = csv.writer(out, lineterminator="\n")
        w.writerow(header)
        w.writerows(rows)


def main(root, out):
    out.mkdir(exist_ok=True, parents=True)
    register = []
    skip = set()
    for year, no, stop, expect, date, url in SCHEDULES:
        p = next(
            (root / f"central/amending-acts/{year}").glob(
                f"{no}-repealing-and-amending-act-*.md"
            )
        )
        blob = (
            p.read_text()
            .split("# The First Schedule", 1)[1]
            .split(f"# The {stop} Schedule", 1)[0]
        )
        rows = SCHEDULE_TITLE.findall(blob)
        if len(rows) != expect:
            raise ValueError(f"Unexpected schedule size for {p}: {len(rows)}")
        for title, oldyear in rows:
            register.append(
                (
                    title,
                    int(oldyear),
                    f"Repealing and Amending Act {year} s2",
                    date,
                    url,
                    url,
                    "express cross-reference saving s4",
                )
            )
        skip.add(p)
        skip.update(
            (root / f"central/acts/repealing-and-amending-act-{year}").glob("*.md")
        )
    for title, year, law, date, url, commence in MODERN:
        register.append(
            (
                title,
                year,
                law,
                date,
                url,
                commence,
                "specific savings apply" if date else "no verified repeal commencement",
            )
        )
    saved(
        out / "repeal_register.csv",
        [
            "old_title",
            "title_year",
            "repeal_law",
            "effective_date",
            "law_url",
            "commencement_url",
            "qualification",
        ],
        register,
    )
    byyear = defaultdict(list)
    for row in register:
        title, year = row[0:2]
        byyear[str(year)].append((norm(title + " " + str(year)), row))
    for v in byyear.values():
        v.sort(key=lambda pair: -len(pair[0]))
    counts = Counter()
    hits = []
    patterns = [
        "central/acts/*/sec-*.md",
        "central/acts/*/schedule-*.md",
        "states/*/acts/*/sec-*.md",
        "states/*/acts/*/schedule-*.md",
        "union-territories/*/acts/*/sec-*.md",
        "union-territories/*/acts/*/schedule-*.md",
        "constitution/art-*.md",
        "constitution/schedule-*.md",
        "regulators/**/*.md",
        "central/gazette/**/*.md",
        "states/*/gazette/**/*.md",
        "union-territories/*/gazette/**/*.md",
    ]
    for pat in patterns:
        for p in sorted(root.glob(pat)):
            if p in skip or p.name == "README.md":
                continue
            rel = p.relative_to(root).as_posix()
            counts["files/" + pat] += 1
            raw = p.read_text(encoding="utf-8")
            date = ""
            if raw.startswith("---\n"):
                meta, sep, raw = raw[4:].partition("\n---\n")
                md = DATE.search(meta)
                date = md[1] if md else ""
            body = norm(
                " ".join(
                    line
                    for line in raw.partition("Notes in the official text:")[
                        0
                    ].splitlines()
                    if not line.startswith("#")
                )
            )
            for m in ACT_YEAR.finditer(body):
                for term, row in byyear.get(m[1], []):
                    start = m.end() - len(term)
                    if (
                        start < 0
                        or not body.startswith(term, start)
                        or start > 0
                        and body[start - 1] != " "
                    ):
                        continue
                    title, _, law, effective, *_ = row
                    timing = (
                        "commencement_unverified"
                        if not effective
                        else "undated_provision"
                        if not date
                        else "before_repeal"
                        if date < effective
                        else "on_or_after_repeal"
                    )
                    context = body[max(0, start - 140) : m.end() + 140]
                    hits.append(
                        (
                            rel,
                            date,
                            title,
                            row[1],
                            effective,
                            timing,
                            bool(PROVISION.search(body[max(0, start - 90) : start])),
                            bool(HIST.search(context)),
                            m.end(),
                            context,
                        )
                    )
                    counts["rows/" + timing] += 1
                    break
    saved(
        out / "repeal_hits.csv",
        [
            "source",
            "instrument_date",
            "old_title",
            "title_year",
            "repeal_date",
            "timing",
            "section_immediately_before",
            "historical_cue",
            "normalized_end_offset",
            "context",
        ],
        hits,
    )
    counts["registered_titles"] = len(register)
    counts["verified_distinct_title_years"] = len(
        {(r[0], r[1]) for r in register if r[3]}
    )
    counts["hit_files"] = len({r[0] for r in hits})
    counts["hit_title_years"] = len({(r[2], r[3]) for r in hits})
    (out / "scope.json").write_text(
        json.dumps(dict(sorted(counts.items())), indent=2) + "\n"
    )


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("root", type=Path)
    ap.add_argument("out", type=Path)
    a = ap.parse_args()
    main(a.root, a.out)
