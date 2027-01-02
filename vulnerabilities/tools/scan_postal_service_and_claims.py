"""Replay the postal service and claims audit against source documents and the corpus."""

import argparse
from collections import Counter
from html.parser import HTMLParser
from pathlib import Path
import re

from scan_competition_procedure import SCOPES, check_anchors, collect_sources
from scan_cross_act import write_csv
from scan_food_safety_licensing import labelled_units
from scan_maritime_recodification import DATE, inventory
from scan_telecom_authorisation import flattened


SUBJECT = re.compile(
    r"\b(?:Post\s+Office\s+(?:Act|Rules|Regulations)|Department\s+of\s+Posts"
    r"|Speed\s+Post|International\s+Tracked\s+Packet|Gyan\s+Post|India\s+Post\s+Parcel)\b",
    re.I,
)
CHECKS = {
    "liability and compensation": re.compile(r"\b(?:compensation|indemnity|liability|damaged)\b", re.I),
    "complaints and delivery": re.compile(r"\b(?:complaints?|redressal|non-receipt|working days|delay in delivery)\b", re.I),
    "tariff and booking": re.compile(r"\b(?:postage|tariff|insured items?|registration|booked)\b", re.I),
    "repeal and amendment": re.compile(r"\b(?:repealed|superseded|shall be omitted|shall be substituted)\b", re.I),
}
PREMIUM_HOME = "next-day-home.html"


class ImageDescriptions(HTMLParser):
    def __init__(self):
        super().__init__()
        self.labels = []

    def handle_starttag(self, tag, attrs):
        if tag == "img":
            self.labels.extend(value for name, value in attrs if name == "alt" and value)


def scan(corpus, documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    descriptions = ImageDescriptions()
    descriptions.feed((documents / PREMIUM_HOME).read_text(encoding="utf-8"))
    selected[PREMIUM_HOME][None] += " " + flattened(" ".join(descriptions.labels))
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    units = list(labelled_units(selected, data / "labelled-units.csv"))

    counts = Counter()
    mentions = []
    for category, path, body in inventory(corpus, SCOPES):
        counts[category] += 1
        if not SUBJECT.search(body):
            continue
        published = DATE.search(body.split("\n---\n", 1)[0])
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


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    arguments = parser.parse_args()
    scan(arguments.corpus, arguments.documents, arguments.data, arguments.output)
