"""Index the telecom authorisation Gazettes and check addresses and commencement."""

import argparse
import csv
from datetime import datetime
import hashlib
import re
from pathlib import Path

from scan_civil_aviation_transition import EXTERNAL, SCOPES as AVIATION_SCOPES, index_units
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, excerpt, inventory
from scan_oilfields_transition import address_screen


ACT = "telecom-act-2023.pdf"
SCOPES = tuple((category, glob.replace("202[456]", "202[3456]")) for category, glob in AVIATION_SCOPES)
RULEBOOKS = {
    "migration-rules-2026.pdf": 9,
    "captive-rules-2026.pdf": 62,
    "miscellaneous-rules-2026.pdf": 78,
    "principal-rules-2026.pdf": 82,
    "radio-rules-2026.pdf": 15,
    "network-rules-2026.pdf": 65,
}
APPOINTMENTS = (
    ("commencement-june-2024.pdf", "2408"),
    ("commencement-july-2024.pdf", "2623"),
    ("commencement-2026.pdf", "3368"),
    ("commencement-august-2026.pdf", "4616"),
)
SCHEDULE = re.compile(r"^\s*(?:S\. No\. |THE )?(?:(FIRST|SECOND|THIRD) )?SCHEDULE(?: ([A-C]))?\s*$")
LETTERED_SCHEDULE = re.compile(r"\bSchedule[ -]+([A-C])\b", re.I)
ACT_REF = re.compile(
    r"\b(?:(?:clause\s*\(([a-z])\)\s+of\s+)?sub-sections?\s+"
    r"(\(\d+\)(?:\s*(?:,|and|or)\s*\(\d+\))*)\s+of\s+)?section\s+(\d+)\b(?:\s*\((\d+)\))?"
    r"|\bChapter VIII of the Act\b", re.I,
)
PARENT_SUFFIX = re.compile(r" (?:of the Act\b|(?:and|or) sub-section \(\d+\) of section \d+ of the Act\b)", re.I)
SUBSECTION = re.compile(r"(?m)^(?:\d+\.\s+)?\((\d+)\)")
CLAUSE = re.compile(r"(?m)^\s*\(([a-z])\)")
SUBJECT = re.compile(
    r"\bTelecommunications\s+Act\s*,?\s*2023\b|\bTelecommunications\s*\(\s*"
    r"(?:Authorisation for|Terms and Conditions for Migration|Radio Equipment Possession Authorisation)", re.I,
)


def flattened(body):
    return " ".join(re.sub(r"\bsub-\s*\n\s*section", "sub-section", body).split())


def commencement(papers):
    dates = {}
    appoint = re.compile(r"hereby appoints the (\d{1,2})(?:st|nd|rd|th) (?:day of )?([A-Za-z]+),? (\d{4})", re.I)
    for name, number in APPOINTMENTS:
        body = flattened("\n".join(papers[name].values()))
        appointment = appoint.search(body)
        if not appointment or f"S.O. {number}(E)" not in body:
            raise ValueError(f"Cannot locate appointment in {name}")
        day = datetime.strptime(" ".join(appointment.groups()), "%d %B %Y").date().isoformat()
        provisions = body[appointment.end():].split("shall come into force", 1)[0].split("provisions of ", 1)[1]
        if provisions.startswith("sections "):
            spans = re.findall(r"(\d+)(?: to (\d+)|\(([a-z])\))?", provisions)
            for start, end, letter in spans:
                for section in range(int(start), int(end or start) + 1):
                    dates[section, letter] = (day, name)
        else:
            section = int(re.search(r"\bof section (\d+)\b", provisions)[1])
            for subunit in re.findall(r"sub-section \((\d+)\)", provisions):
                dates[section, subunit] = (day, name)
    if len(dates) != 47:
        raise ValueError(f"Recovered {len(dates)} appointment entries")
    return dates


def numbered_units(pages, headings):
    for current, following in zip(headings, headings[1:] + [None]):
        _, _, label, first, start = current
        last, end = following[3:] if following else (max(pages), None)
        for page in range(first, last + 1):
            lines = pages[page].splitlines()
            yield label, page, "\n".join(lines[start - 1 if page == first else 0:end - 1 if page == last and end else None])


def parent_references(name, pages, headings):
    for label, page, lines in numbered_units(pages, headings):
        body = flattened(lines)
        for match in ACT_REF.finditer(body):
            clause, before, section, after = match.groups()
            tail = body[match.end():match.end() + 120]
            if section and (EXTERNAL.match(tail) or re.match(r" of the Indian Penal Code\b", tail, re.I)
                            or (name != ACT and not PARENT_SUFFIX.match(tail))):
                continue
            for subunit in re.findall(r"\d+", before or "") or [after or ""]:
                yield label, page, section, subunit, clause, excerpt(body, match.start(), match.end())


def section32_clauses(pages, headings):
    body = "\n".join(lines for label, _, lines in numbered_units(pages, headings) if label == "32")
    parts = SUBSECTION.split(body)[1:]
    return {(subunit, clause) for subunit, text in zip(parts[::2], parts[1::2]) for clause in CLAUSE.findall(text)}


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        sources = list(csv.DictReader(stream))
    papers, spans, publication_dates, coverage = {}, {}, {}, []
    for source in sources:
        name = source["document"]
        path = documents / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != source["sha256"]:
            raise ValueError(f"Unexpected PDF bytes: {name}")
        pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
        first, last = int(source["first_page"]), int(source["last_page"])
        selected = {page: pages[page] for page in range(first, last + 1)}
        papers[name], spans[name] = selected, (first, last)
        publication_dates[name] = source["electronic_gazette_date"]
        coverage.append((name, len(pages), first, last, sum(bool(body.strip()) for body in selected.values())))

    dates = commencement(papers)
    register = []
    for section in range(1, 63):
        subunits = {3: tuple("123456789"), 59: tuple("abcde")}.get(section, ("",))
        for subunit in subunits:
            day, notice = dates.get((section, subunit), ("", ""))
            provision = f"{section}({subunit})" if subunit else str(section)
            register.append((provision, day, notice, "appointed" if day else "no appointment located"))

    headings, reference_totals, address_flags, phase_flags = [], [], [], []
    for name, count in [(ACT, 62), *RULEBOOKS.items()]:
        first, last = spans[name]
        pages = papers[name]
        indexed, subunits = index_units(name, pages, "section" if name == ACT else "rule", first, last, count)
        headings.extend(indexed)
        checked_clauses = 0
        for label, page, section, subunit, clause, context in parent_references(name, pages, indexed):
            if name != ACT and section == "32" and clause:
                checked_clauses += 1
                if (subunit, clause) not in clauses32:
                    address_flags.append((name, page, "section", section, f"({subunit})({clause})",
                                          "missing clause", context))
            start_date = dates.get((int(label), ""), ("", ""))[0] if name == ACT else publication_dates[name]
            if not start_date:
                continue
            reason = "no appointment located"
            if section:
                section_number = int(section)
                if section_number > 62:
                    continue
                target_date, _ = dates.get((section_number, ""), dates.get((section_number, subunit), ("", "")))
                if target_date:
                    if target_date <= start_date:
                        continue
                    reason = f"appointed later, on {target_date}"
                if not subunit and any(point[0] == section_number for point in dates):
                    continue
            address = f"{section}({subunit})" if subunit else section or "Chapter VIII"
            phase_flags.append((name, label, page, address, reason, context))
        schedules = set()
        for page, body in pages.items():
            for line_number, line in enumerate(body.splitlines(), 1):
                if match := SCHEDULE.fullmatch(line):
                    label = match[1] or match[2] or "unnumbered"
                    headings.append((name, "schedule", label, page, line_number))
                    schedules.add(label)
        if name == ACT:
            parent = {row[2] for row in indexed}
            clauses32 = section32_clauses(pages, indexed)
            if ("1", "b") not in clauses32:
                raise ValueError("Section 32(1)(b) was not indexed")
            continue
        counts, flags = address_screen(pages, first, last, {str(n): labels for n, labels in subunits.items()},
                                        parent, schedules)
        for page, body in pages.items():
            body = flattened(body)
            for mention in LETTERED_SCHEDULE.finditer(body):
                counts["schedule"] += 1
                label = mention[1].upper()
                if label not in schedules:
                    flags.append((page, "schedule", label, "", "missing schedule",
                                  excerpt(body, mention.start(), mention.end())))
        reference_totals.extend((name, kind, count) for kind, count in counts.items())
        reference_totals.append((name, "section 32 clause", checked_clauses))
        address_flags.extend((name, *flag) for flag in flags)

    scope = dict.fromkeys((name for name, _ in SCOPES), 0)
    mentions = []
    for category, source, text in inventory(corpus, SCOPES):
        scope[category] += 1
        hits = list(SUBJECT.finditer(text))
        if hits:
            date = DATE.search(text.split("\n---\n", 1)[0])
            mentions.append((category, source, date[1] if date else "", len(hits),
                             excerpt(text, hits[0].start(), hits[0].end())))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "headings.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "pdf-coverage.csv", ("document", "pdf_pages", "first_page", "last_page",
                                            "pages_with_extracted_text"), coverage)
    write_csv(output / "commencement.csv", ("provision", "appointed_date", "source", "status"), register)
    write_csv(output / "phase-candidates.csv", ("document", "citing_unit", "pdf_page", "target", "check",
                                                "context"), phase_flags)
    write_csv(output / "address-coverage.csv", ("document", "kind", "addresses_screened"), reference_totals)
    write_csv(output / "address-candidates.csv", ("document", "pdf_page", "kind", "label", "subunit", "check",
                                                  "context"), address_flags)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), scope.items())
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "mentions", "first_context"), mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(argument, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
