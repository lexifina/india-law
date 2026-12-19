"""Index mediation and MSMED commencement and screen linked Gazette texts."""

import argparse
import csv
from datetime import datetime
import hashlib
import re
from pathlib import Path

from scan_civil_aviation_transition import EXTERNAL, SCOPES, index_units
from scan_cross_act import write_csv
from scan_delegated_rules import read_pages
from scan_maritime_recodification import DATE, excerpt, inventory


MEDIATION = "mediation-act.pdf"
MSMED = "msmed-amendment-2026.pdf"
BIHAR = "bihar-council-rules-2026.pdf"
SUBJECT = re.compile(
    r"\bMediation\s+Act\s*,?\s*2023\b|\bMediation\s+Council\s+of\s+India"
    r"|Small\s+and\s+Medium\s+Enterprises\s+Development\s*\(Amendment\)"
    r"\s+Act\s*,?\s*2026\b|\bEnterprises\s+Facilitation\s+Council\s+Rules\b",
    re.I,
)
SECTION_RANGE = re.compile(r"(?<![-\w])sections?\s+(\d+)(?:\s+to\s+(?:section\s+)?(\d+))?", re.I)
ACT_REFERENCE = re.compile(r"(?<![-\w])sections?\s*(\d+)(?!\w)", re.I)
SCHEDULE = re.compile(r"\bTHE ([A-Z]+) SCHEDULE\s*$")
CORRIGENDUM = re.compile(
    r'^\(([ivx]+)\) at page (\d+), line (\d+), for "([^"]+)", read "([^"]+)";?\.?\s*$', re.M,
)


def section_numbers(text):
    result = set()
    for start, end in SECTION_RANGE.findall(text):
        result.update(range(int(start), int(end or start) + 1))
    return result


def commencement_register(mediation_notice, msmed_notice):
    med_body = mediation_notice.split("namely:", 1)[1].split("[F.", 1)[0]
    med = dict.fromkeys(section_numbers(med_body), "2023-10-09")
    msmed = {}
    marker = re.compile(r"\([ab]\)\s+the\s+(\d{1,2})(?:st|nd|rd|th)\s+(\w+),\s+(\d{4})")
    tail = msmed_notice.split("hereby appoints", 1)[1].split("[F.", 1)[0]
    chunks = list(marker.finditer(tail))
    if len(chunks) != 2:
        raise ValueError("The MSMED appointment notice does not have two dated parts")
    for i, chunk in enumerate(chunks):
        date = datetime.strptime(" ".join(chunk.groups()), "%d %B %Y").date().isoformat()
        end = chunks[i + 1].start() if i + 1 < len(chunks) else len(tail)
        for section in section_numbers(tail[chunk.end():end]):
            msmed[section] = date
    return med, msmed


def live_reference_candidates(pages, headings, commenced):
    addresses = [(int(label), page, line) for _, _, label, page, line in headings]
    for (number, first, start), (_, last, stop) in zip(addresses, addresses[1:]):
        if number not in commenced:
            continue
        lines = []
        for page in range(first, last + 1):
            current = pages[page].splitlines()
            lines.extend(current[start - 1 if page == first else 0:stop - 1 if page == last else None])
        body = " ".join(" ".join(lines).split())
        if number == 52:
            # September corrigendum, item (i), corrects this section number.
            body = body.replace("cost of mediation under sub-section (1) of section 26;",
                                "cost of mediation under sub-section (1) of section 25;")
        for match in ACT_REFERENCE.finditer(body):
            target = int(match[1])
            if target in commenced or EXTERNAL.match(body[match.end():match.end() + 120]):
                continue
            yield (number, target, first, "number outside Act" if not 1 <= target <= 65 else "no appointment",
                   excerpt(body, match.start(), match.end()))


def scan(corpus, documents, manifest, output):
    with manifest.open(encoding="utf-8", newline="") as stream:
        records = list(csv.DictReader(stream))
    papers, coverage = {}, []
    for record in records:
        name = record["document"]
        path = documents / name
        if hashlib.sha256(path.read_bytes()).hexdigest() != record["sha256"]:
            raise ValueError(f"Unexpected PDF bytes: {name}")
        pages = read_pages(path.with_suffix(".txt").read_text(encoding="utf-8"))
        first, last = int(record["first_page"]), int(record["last_page"])
        papers[name] = pages
        coverage.append((name, record["date"], len(pages), first, last,
                         sum(bool(pages[n].strip()) for n in range(first, last + 1))))
    med, msmed = commencement_register(papers["commencement-2023.pdf"][2], papers["msmed-commencement-2026.pdf"][2])
    as_of = "2026-12-09"
    scope = ((MEDIATION, "section", 1, 19, 65, 1), (MSMED, "section", 1, 8, 17, 2),
             (BIHAR, "rule", 10, 21, 17, 1))
    headings, register = [], []
    for name, kind, first, last, count, first_substantive in scope:
        rows, _ = index_units(name, papers[name], kind, first, last, count)
        headings.extend(rows)
        if name == MEDIATION:
            references = list(live_reference_candidates(papers[name], rows, med))
        if name != BIHAR:
            appointed = med if name == MEDIATION else msmed
            register.extend((name, number, date, "in force" if date and date <= as_of
                             else "future date" if date else "no date identified")
                            for number in range(first_substantive, count + 1)
                            for date in [appointed.get(number, "")])
    schedule_names = set()
    for page in range(19, 31):
        for line, body in enumerate(papers[MEDIATION][page].splitlines(), 1):
            if match := SCHEDULE.search(body):
                title = match[1].title()
                schedule_names.add(title)
                headings.append((MEDIATION, "schedule", title, page, line))
    if len(schedule_names) != 10:
        raise ValueError(f"Incomplete Mediation Act schedule index: {sorted(schedule_names)}")
    amendments = [
        (58, "Third", "Indian Contract Act, 1872"),
        (59, "Fourth", "Code of Civil Procedure, 1908"),
        (60, "Fifth", "Legal Services Authorities Act, 1987"),
        (61, "Sixth", "Arbitration and Conciliation Act, 1996"),
        (62, "Seventh", "Micro, Small and Medium Enterprises Development Act, 2006"),
        (63, "Eighth", "Companies Act, 2013"),
        (64, "Ninth", "Commercial Courts Act, 2015"),
        (65, "Tenth", "Consumer Protection Act, 2019"),
    ]
    corrections = CORRIGENDUM.findall(papers["act-corrigenda-2023.pdf"][3])
    if len(corrections) != 10:
        raise ValueError("Expected ten Mediation Act corrigenda in the Gazette")
    patterns = tuple((category, glob.replace("202[456]", "202[3456]")) for category, glob in SCOPES)
    counts = dict.fromkeys((category for category, _ in patterns), 0)
    mentions = []
    for category, path, text in inventory(corpus, patterns):
        counts[category] += 1
        matched = list(SUBJECT.finditer(text))
        if matched:
            front = text.split("\n---\n", 1)[0]
            date = match[1] if (match := DATE.search(front)) else ""
            first = matched[0]
            mentions.append((category, path, date, len(matched), excerpt(text, first.start(), first.end())))
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "headings.csv", ("document", "kind", "label", "pdf_page", "line"), headings)
    write_csv(output / "commencement.csv", ("document", "section", "appointed_date", "status_on_2026_12_09"),
              register)
    write_csv(output / "dependent-amendments.csv", ("section", "schedule", "target_act", "appointed_date"),
              ((number, schedule, act, med.get(number, "")) for number, schedule, act in amendments))
    write_csv(output / "corrigenda.csv", ("entry", "act_page", "act_line", "printed", "corrected"), corrections)
    write_csv(output / "live-section-references.csv", ("source_section", "target_section", "source_first_pdf_page",
                                                        "target_status", "context"), references)
    write_csv(output / "pdf-coverage.csv", ("document", "date", "pdf_pages", "first_page", "last_page",
                                            "pages_with_extracted_text"), coverage)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"), counts.items())
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "match_count", "first_context"),
              mentions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("corpus", "documents", "manifest", "output"):
        parser.add_argument(argument, type=Path)
    args = parser.parse_args()
    scan(args.corpus, args.documents, args.manifest, args.output)
