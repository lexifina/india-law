"""Screen references to substituted provisions in the previously unscreened schedule entries."""

import argparse
import csv
import re
import sys
from pathlib import Path

from scan_jan_vishwas_omissions import NUMBER, catalogue_by_act, listed_sections, schedule_text, slug
from scan_publisher_pdfs import page_text, select_sections


AMENDED = re.compile(
    rf"^\s*(?:\([A-Z]+\)\s+)?(?:in|for)\s+sections?\s+"
    rf"({NUMBER}(?:\s*(?:,|and|to)\s*{NUMBER})*)\b",
    re.M | re.I,
)
ENFORCEMENT = re.compile(
    r"\b(?:offences?|convict\w*|cognizan[ct]\w*|imprison\w*|fines?|penalt\w*|"
    r"prosecut\w*|compound\w*|adjudicat\w*|appeals?|magistrates?|courts?)\b",
    re.I,
)


def scan(gazette, prior_index, corpus, cache, shared, output, publisher_sources):
    sys.path.insert(0, str(shared / "ingest"))
    from refscan import path_key, refs

    with prior_index.open(encoding="utf-8", newline="") as file:
        prior = {int(row["item"]): row for row in csv.DictReader(file)}
    assert sorted(prior) == list(range(1, 81))
    pending = {item for item, row in prior.items()
               if not (int(row["repository_texts_screened"]) or int(row["india_code_sections_screened"]))}
    entries = [row for row in schedule_text(gazette) if row[0] in pending]
    _, catalogue = catalogue_by_act(cache, {(year, number) for _, year, number, *_ in entries})
    if not (publisher_sources.keys() <= pending):
        raise ValueError("A supplemental PDF was supplied for an item outside the review scope")
    dirs = {path.name.replace("-", ""): path for path in (corpus / "central/acts").iterdir() if path.is_dir()}
    output.mkdir(parents=True, exist_ok=True)
    with (output / "transition-coverage.csv").open("w", encoding="utf-8", newline="") as index_file, (
        output / "transition-candidates.csv"
    ).open("w", encoding="utf-8", newline="") as refs_file:
        index = csv.writer(index_file, lineterminator="\n")
        flags = csv.writer(refs_file, lineterminator="\n")
        index.writerow(("item", "act_year", "act_number", "title", "gazette_page", "target_sections",
                        "repository_sections_screened", "catalogue_sections_screened",
                        "publisher_sections_screened", "publisher_pdf_index", "candidate_count"))
        flags.writerow(("item", "source", "source_section", "target_section", "context"))
        for item, year, number, title, page, text in entries:
            targets = {target for match in AMENDED.finditer(text) for target in listed_sections(match[1])}
            snapshot = []
            folder = dirs.get(slug(title).replace("-", ""))
            for path in sorted(folder.glob("*.md")) if folder else ():
                own = path_key(path.name)
                if own and own not in targets:
                    body = path.read_text(encoding="utf-8").split("\nNotes in the official text:", 1)[0]
                    snapshot.append((path.relative_to(corpus).as_posix(), own, body))
            structured = [(url, own, f"# Section {own}\n\n{body}")
                          for url, own, body in catalogue[year, number] if own not in targets]
            printed = []
            publisher_index = ""
            if item in publisher_sources:
                path, url = publisher_sources[item]
                sections, publisher_index = select_sections(page_text(path))
                if not sections:
                    raise ValueError(f"No parent Act sections recovered from {path}")
                for (label, suffix), (first, _, heading, lines) in sorted(sections.items()):
                    own = f"{label}{suffix}"
                    if own not in targets:
                        body = "\n".join(lines)
                        printed.append((f"{url}#page={first}", own, f"# Section {own}. {heading}\n\n{body}"))
            candidates = set()
            for source, own, body in [*snapshot, *structured, *printed]:
                for target, context, _ in refs(body):
                    if target in targets and ENFORCEMENT.search(context):
                        candidates.add((source, own, target, " ".join(context.split())))
            index.writerow((item, year, number, title, page, " ".join(sorted(targets)),
                            len(snapshot), len(structured), len(printed), publisher_index, len(candidates)))
            for candidate in sorted(candidates):
                flags.writerow((item, *candidate))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("gazette", type=Path)
    parser.add_argument("prior_index", type=Path)
    parser.add_argument("snapshot", type=Path)
    parser.add_argument("india_code_cache", type=Path)
    parser.add_argument("global_law_scripts", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--parent-pdf", nargs=3, action="append", metavar=("ITEM", "PATH", "URL"), default=[])
    args = parser.parse_args()
    sources = {int(item): (Path(path), url) for item, path, url in args.parent_pdf}
    if len(sources) != len(args.parent_pdf):
        parser.error("Supply at most one parent PDF for each item")
    scan(args.gazette, args.prior_index, args.snapshot, args.india_code_cache,
         args.global_law_scripts.resolve(), args.output, sources)


if __name__ == "__main__":
    main()
