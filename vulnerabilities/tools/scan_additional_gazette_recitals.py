"""Screen recognized power recitals outside the first-recital Gazette scan."""

import argparse
from collections import Counter, defaultdict
import json
from pathlib import Path

from scan_cross_act import (
    AUTHORITY_CANDIDATES, AUTHORITY_GLOBS, DIRECT, HISTORY, LEAD,
    authority_address, authority_recital, central_titles, normalized, stripped, write_csv,
)


HEADER = (
    "source", "recital_number", "offset", "citation", "cited_subsection",
    "target", "snapshot_result", "why_additional", "historical_word_nearby", "recital",
)


def additional_citations(body, baseline, leads):
    """Use normalized character offsets to exclude occurrences in the baseline."""
    first = LEAD.search(baseline)
    baseline_citations = set()
    if first is not None:
        original = authority_recital(baseline, first)
        baseline_citations = {(first.end() + match.start(), match[0]) for match in DIRECT.finditer(original)}

    for number, lead in enumerate(leads, 1):
        recital = authority_recital(body, lead)
        next_lead = LEAD.search(recital)
        if next_lead is not None:
            recital = recital[:next_lead.start()]
        for match in DIRECT.finditer(recital):
            offset = lead.end() + match.start()
            if (offset, match[0]) in baseline_citations:
                continue
            coverage = "later power formula" if number > 1 else "first formula or citation outside legacy text window"
            nearby = body[max(0, lead.start() - 120):offset + len(match[0]) + 150]
            yield number, offset, recital, match, coverage, bool(HISTORY.search(nearby))


def scan(root, output):
    output.mkdir(parents=True, exist_ok=True)
    titles = central_titles(root)
    testable = {}
    totals = Counter()
    by_status = Counter()
    by_reason = Counter()
    unindexed = Counter()
    unindexed_sources = defaultdict(set)
    citations = []

    for pattern in AUTHORITY_GLOBS:
        for path in sorted(root.glob(pattern)):
            source = path.relative_to(root).as_posix()
            totals["files"] += 1
            with path.open(encoding="utf-8") as stream:
                opening = stream.read(40000)
                body = stripped(opening + stream.read())
            leads = list(LEAD.finditer(body))
            if not leads:
                continue
            totals["files_with_power_formula"] += 1
            totals["files_with_multiple_power_formulas"] += len(leads) > 1
            baseline = stripped(opening)[:12000]
            before = len(citations)
            for ordinal, offset, recital, match, reason, history in additional_citations(body, baseline, leads):
                subsection, target, status = authority_address(root, titles, testable, recital, match)
                citations.append((source, ordinal, offset, match[0], subsection, target, status, reason,
                                  history, recital.strip()))
                by_status[status] += 1
                by_reason[reason] += 1
                if status == "parent_outside_index":
                    title = normalized(f"{match[3]} {match[4]}")
                    unindexed[title] += 1
                    unindexed_sources[title].add(source)
            totals["files_with_additional_citations"] += len(citations) > before

    candidates = [row for row in citations if row[6] in AUTHORITY_CANDIDATES]
    totals.update(additional_citations=len(citations), structural_candidates=len(candidates),
                  candidate_files=len({row[0] for row in candidates}))
    write_csv(output / "additional-authority.csv", HEADER, citations)
    write_csv(output / "additional-authority-flags.csv", HEADER, candidates)
    write_csv(output / "unindexed-additional-titles.csv", ("parsed_title", "citations", "source_records"),
              ((title, count, len(unindexed_sources[title])) for title, count in sorted(unindexed.items())))
    scope = {"file_and_row_counts": dict(totals), "status_counts": dict(by_status), "coverage": dict(by_reason)}
    (output / "scope.json").write_text(json.dumps(scope, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(json.dumps(scope, sort_keys=True))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path)
    parser.add_argument("output", type=Path)
    scan(**vars(parser.parse_args()))
