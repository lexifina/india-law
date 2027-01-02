"""Replay wetland management source checks and screen notice status."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_maritime_recodification import DATE, inventory


SUBJECT = re.compile(
    r"\b(?:wetlands?|ramsar|ground[-\s]+truthing|"
    r"national\s+wetland\s+inventory|mean\s+high\s+flood\s+level)\b",
    re.I,
)
CHECKS = {
    "scope and demarcation": re.compile(
        r"\b(?:ramsar|zone\s+of\s+influence|ground[-\s]+truthing|demarcat\w+|atlas)\b", re.I,
    ),
    "permission and authority": re.compile(
        r"\b(?:wetlands?\s+authorit\w+|wise\s+use|technical\s+committee|prior\s+approval|"
        r"integrated\s+management\s+plan)\b", re.I,
    ),
    "phase and time limit": re.compile(
        r"\b(?:draft\s+notification|recommendation|brief\s+document|objections?|"
        r"from\s+the\s+date|supersession|within\s+(?:a\s+period\s+of\s+)?(?:\d+|sixty|ninety))\b", re.I,
    ),
    "review and safeguards": re.compile(
        r"\b(?:grievance\s+committee|mean\s+high\s+flood|regulated\s+activities|"
        r"prohibited\s+activities|pre[- ]existing\s+rights|encroach\w+)\b", re.I,
    ),
}
SUBJECT_FIELD = re.compile(r"^subject:\s*(.*)$", re.M)
COMPLETED_SUBJECT = re.compile(r"\b(?:declared|notified)\b", re.I)
DRAFT = re.compile(r"\bthe following draft notification which the Governor proposes to issue\b", re.I)
FINAL = re.compile(r"\bwith effect from the date of publication of this notification in the Official Gazette"
                   r".{0,100}is pleased to declare\b", re.I)


def scan(corpus, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    units = list(labelled_units(selected, data / "labelled-units.csv"))

    counts = Counter()
    mentions = []
    notices = []
    for category, path, body in inventory(corpus, SCOPES):
        counts[category] += 1
        if not SUBJECT.search(body):
            continue
        header, _, instrument = body.partition("\n---\n")
        published = DATE.search(header)
        if path.startswith("states/uttar-pradesh/gazette/") and "extraordinary" in path:
            notice = " ".join(instrument.split())
            if "zone of influence" in notice.casefold():
                draft = bool(DRAFT.search(notice))
                final = bool(FINAL.search(notice))
                if draft != final:
                    subject = SUBJECT_FIELD.search(header)
                    label = subject[1] if subject else ""
                    notices.append((path, published[1] if published else "",
                                    "draft" if draft else "final", label,
                                    "yes" if draft and COMPLETED_SUBJECT.search(label) else ""))
        for check, pattern in CHECKS.items():
            frequency = sum(1 for _ in pattern.finditer(body))
            if frequency:
                mentions.append((category, path, published[1] if published else "", check, frequency))

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages",
              "selected_page_count", "pages_with_searchable_english"), coverage)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "numbered-units.csv", ("document", "kind", "label", "pdf_page"), units)
    write_csv(output / "corpus-coverage.csv", ("category", "documents_screened"),
              [(category, counts[category]) for category, _ in SCOPES])
    write_csv(output / "corpus-mentions.csv", ("category", "source", "date", "check", "mentions"), mentions)
    write_csv(output / "state-notice-status.csv",
              ("source", "date", "instrument_wording", "corpus_subject", "draft_has_completed_subject"), notices)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    arguments = parser.parse_args()
    scan(arguments.corpus, arguments.documents, arguments.data, arguments.output)
