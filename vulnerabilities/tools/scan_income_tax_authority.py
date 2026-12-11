"""Replay Income-tax Act authority and repeal checks on the pinned Gazette corpus."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_central_gazette_authority import CITATION
from scan_competition_procedure import check_anchors, collect_sources, csv_records
from scan_cross_act import normalized, stripped, write_csv


TRANSITION = "2026-04-01"
ACT_1961 = re.compile(r"\bIncome[- \u2011]tax\s+Act\s*,?\s*1961\b", re.I)
ACT_2025 = re.compile(r"\bIncome[- \u2011]tax\s+Act\s*,?\s*2025\b", re.I)
NUMBER = re.compile(r"[\s,]*\(\s*(?:Act\s+|No\.\s*)*(\d+\s+of\s+\d{4})\s*\)", re.I)
SECTION_10_46 = re.compile(r"\bsection\s*10\s*\(\s*46\s*\)", re.I)
START_WORDS = re.compile(r"proceedings initiated (on (?:or )?after) the 1(?:st)? April,?\s+2026", re.I)


def tax_addresses(authorities, registry):
    sections = {row["section"]: row for row in csv_records(registry)}
    for row in csv_records(authorities):
        path = row["source"]
        if row["snapshot_result"] != "parent_outside_index" or not path.startswith("central/gazette/"):
            continue
        citation = row["citation"]
        parsed = CITATION.fullmatch(citation.strip())
        if not parsed or normalized(parsed[2]) != "income tax act 1961":
            continue
        section = parsed[1].upper()
        subsection = row["cited_subsection"].upper()
        entry = sections[section]
        if subsection and subsection not in entry["subsections"].split():
            raise ValueError(f"Unreviewed subsection {section}({subsection}) in {path}")
        _, found, rest = row["recital"].partition(citation)
        if not found:
            raise ValueError(f"Missing citation in recital in {path}")
        identifier = NUMBER.match(rest)
        act_number = " ".join(identifier[1].split()) if identifier else ""
        role = entry["result"]
        if section == "206C" and subsection == "1H":
            role = "subsection ceased to apply from 1 April 2025"
        yield (path, citation, section, subsection, entry["subject"], entry["document"], entry["pdf_pages"],
               role, act_number)


def post_repeal(corpus):
    months = Counter()
    mentions = []
    for path in sorted((corpus / "central/gazette/2026").glob("*/*/*.md")):
        year, month, day = path.parts[-4:-1]
        date = "-".join((year, month, day))
        if date < TRANSITION:
            continue
        months[date[:7]] += 1
        body = stripped(path.read_text(encoding="utf-8"))
        old_mentions = len(ACT_1961.findall(body))
        if not old_mentions:
            continue
        start = START_WORDS.search(body)
        wording = start[1].lower() if start else ""
        mentions.append((path.relative_to(corpus).as_posix(), date, old_mentions, len(ACT_2025.findall(body)),
                         bool(SECTION_10_46.search(body)), wording))
    return mentions, months


def scan(authorities, corpus, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    resolutions = list(tax_addresses(authorities, data / "parent-addresses.csv"))
    mentions, months = post_repeal(corpus)
    mention_counts = Counter(date[:7] for _, date, *_ in mentions)
    counts = Counter((row[2], row[3], row[7]) for row in resolutions)
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "authority-resolutions.csv", ("source", "citation", "section", "subsection", "subject",
              "document", "pdf_pages", "address_result", "recital_act_number"), resolutions)
    write_csv(output / "authority-group-totals.csv", ("section", "subsection", "result", "mentions"),
              ((*key, count) for key, count in sorted(counts.items())))
    write_csv(output / "post-repeal-mentions.csv", ("source", "catalogue_date", "old_act_mentions",
              "new_act_mentions", "old_section_10_46_mention", "proceeding_start_wording"), mentions)
    write_csv(output / "monthly-coverage.csv", ("month", "records_screened", "old_act_mention_records"),
              ((month, count, mention_counts[month]) for month, count in sorted(months.items())))
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("authorities", "corpus", "documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()))
