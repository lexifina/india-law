"""Screen internal references in PDF text and retain the publisher's page numbers."""

import argparse
import csv
import hashlib
import json
import re
import subprocess
import sys
import unicodedata
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from pypdf import PdfReader
from pypdf.errors import PdfReadError


HEADING = re.compile(
    r'^\s*(?:\[\s*)?(?P<number>[1-9][0-9]{0,3})(?:[ \t-]*(?P<suffix>[A-Z]{1,2})(?![a-z]))?'
    r'(?:\s*[.\-–—:]\s*|[ \t]+)(?P<title>[A-Z\[(][^\n]{0,165})\s*$'
)
NUMBER_ONLY = re.compile(r'^\s*([1-9]\d{0,3})\s*[.:]\s*$')
SHORT_TITLE = re.compile(r'^[ \t]*(?:[1Il]\s*[.\-—:]?\s*)?(Short\s+title\b[^\n]*)', re.I)
DEFINITION_HEADING = re.compile(r'^\s*[Il|]\s*\.?\s*(Definitions?\b[.:\s]*)$', re.I)
ENACTED = re.compile(r'\b(?:be it (?:hereby )?enacted|(?:is|are) hereby enacted)\b', re.I)
EXTERNAL = re.compile(r'\b(?:of|under)\s+(?:(?:the|that|said)\s+){0,3}(?:Constitution|[A-Z][\w -]{2,70}\bAct|[A-Z][\w -]{2,70}\bCode)\b', re.I)
EXPLICIT = re.compile(r'\bsections?\s+(\d{1,4}(?:[ -]?[A-Za-z]{1,3}(?!\w))?)\s+of\s+this\s+Act\b', re.I)
DEFINES = re.compile(r'(?im)^\s*(?:\([0-9a-z]{1,4}\)\s*)?[“"\u2018]([^”"\u2019]{3,65})[”"\u2019]\s+(?:means|shall have the meaning).*?\bunder\s+(?:sub-section\s*\([^)]*\)\s+of\s+)?section\s+(\d{1,4}[a-z]?)\b')
FINALLY = re.compile(r'^\s*(?:SCHEDULE(?: [IVXLCDM0-9]+)?|STATEMENT OF OBJECTS AND REASONS|Printed at the|By order of the Governor)\s*[.:]?\s*$')
RELATED_DOCUMENT = re.compile(r'\b(?:bill|rules?|ordinance|amend(?:ment|lnent|nrent)|repeal)\b', re.I)
PROVISION_BEFORE = re.compile(r'\b(?:sections?|rules?)\s+[0-9]+[a-z]?\s+(?:of|under)\s+(?:the\s+)?$')


def normal(text):
    return unicodedata.normalize('NFKC', text).replace('\u00ad', '')


def page_text(path):
    reader = PdfReader(path)
    return [normal(page.extract_text() or '') for page in reader.pages]


def recover_pages(pdf, pages, indices, ocr_tool, cache):
    if not cache.is_file():
        result = subprocess.check_output([str(ocr_tool), str(pdf), *(str(i) for i in indices)],
                                         text=True, timeout=max(30, len(indices) * 4))
        cache.write_text(result, encoding='utf-8')
    recovered = pages.copy()
    replacements = 0
    for line in cache.read_text(encoding='utf-8').splitlines():
        item = json.loads(line)
        if item['page'] in indices and len(''.join(item['text'].split())) >= 50:
            recovered[item['page']] = normal(item['text'])
            replacements += 1
    return recovered, replacements


def signature(s):
    return re.sub(r'[^a-z0-9]+', ' ', s.lower()).strip()


def repeal_references(registers):
    entries = {}
    for path in registers:
        with path.open(encoding='utf-8', newline='') as stream:
            for row in csv.DictReader(stream):
                if row['effective_date']:
                    key = signature(f"{row['old_title']} {row['title_year']}")
                    entries[key] = row
    if not entries:
        return None, entries
    choices = '|'.join(re.escape(key) for key in sorted(entries, key=len, reverse=True))
    return re.compile(rf'\b(?:{choices})\b'), entries


def heading(line, next_line):
    if match := HEADING.fullmatch(line):
        return (int(match['number']), (match['suffix'] or '').lower()), match['title']
    if re.match(r'^\s*[A-Z][A-Za-z ,’‘\-]{6,}', next_line):
        if match := NUMBER_ONLY.fullmatch(line):
            return (int(match[1]), ''), next_line.strip()
    return None


def select_sections(pages):
    lines = [(page, line) for page, text in enumerate(pages, 1) for line in text.splitlines()]
    enact = next((i for i, (_, line) in enumerate(lines) if ENACTED.search(line)), None)
    # A contents page can have the same numbering as the statute. Require an operative preamble in this pass.
    if enact is None:
        return {}, 'no_operative_enactment'
    sections = {}
    previous = None
    number = 0
    inferred = set()
    body = lines[enact + 1:]
    for pos, (page, line) in enumerate(body):
        if previous and FINALLY.fullmatch(line) and len(sections) > 1:
            break
        following = body[pos + 1][1] if pos + 1 < len(body) else ''
        candidate = heading(line, following)
        if candidate is None and (number == 0 and pos < 20 and (match := SHORT_TITLE.match(line))):
            candidate = ((1, ''), match[1])
            inferred.add((1, ''))
        elif candidate is None and number == 1 and (match := DEFINITION_HEADING.fullmatch(line)):
            candidate = ((2, ''), match[1])
            inferred.add((2, ''))
        if candidate is not None:
            label, title = candidate
            advances = label[0] == number + 1 or label[0] == number and label[1]
            if number and number + 1 < label[0] <= number + 4:
                following_candidates = [heading(next_line, '') for _, next_line in body[pos + 1:pos + 180]]
                advances = any(h is not None and h[0] == (label[0] + 1, '') for h in following_candidates)
            if label not in sections and advances:
                previous = sections[label] = [page, page, title.strip(), []]
                number = label[0]
                heading_tail = re.search(r'(?<=[—–:])\s*((?:\[\s*)?\([\divx]+\).*)', title, re.I)
                if heading_tail:
                    previous[3].append(heading_tail[1])
                continue
        if previous is not None:
            previous[1] = page
            previous[3].append(line)
    if len(sections) < 2:
        return {}, 'fewer_than_two_section_starts'
    integers = {number for number, suffix in sections if not suffix}
    gaps = set(range(1, max(integers, default=0) + 1)) - integers
    return sections, 'partial_section_index' if gaps or inferred else 'sections_indexed'


def key_for(value):
    return value.lower().replace(' ', '').replace('-', '')


def scan(manifest, source_dir, india_tools, shared, output, as_of, registers, ocr_tool):
    evidence = {}
    analysis_rows = []
    flags = set()
    repeal_pattern, repeal_entries = repeal_references(registers)
    ocr_errors = 0
    if ocr_tool is not None:
        (output / 'ocr-cache').mkdir(exist_ok=True)
    with TemporaryDirectory(dir=output) as temporary:
        snapshot = Path(temporary)
        for component in ('central', 'constitution', 'regulators', 'states', 'union-territories'):
            (snapshot / component).mkdir()
        for row in manifest:
            if row['download_status'] != 'downloaded':
                continue
            source = row['source_id']
            if not re.fullmatch(r'[0-9a-f]{16}', source) or not re.fullmatch(r'[a-z][a-z-]*', row['jurisdiction']):
                raise ValueError(f'Invalid identifier or jurisdiction in the PDF manifest: {source}')
            pdf = source_dir / f'{source}.pdf'
            if hashlib.sha256(pdf.read_bytes()).hexdigest() != row['sha256']:
                raise ValueError(f'Unexpected PDF hash for {source}')
            try:
                pages = page_text(pdf)
            except (PdfReadError, ValueError, OSError, KeyError):
                analysis_rows.append((source, 0, 0, 0, 0, 'unreadable_pdf'))
                continue
            text_pages = sum(len(''.join(p.split())) >= 50 for p in pages)
            related = RELATED_DOCUMENT.search(row['title']) or row['catalogue_kind'].upper() == 'AMMENDMENT'
            sections, status = select_sections(pages) if not related else ({}, 'subordinate_or_amending_document')
            ocr_pages = 0
            if ocr_tool is not None and (not text_pages or not related and not sections):
                indices = list(range(len(pages) if not text_pages else min(4, len(pages))))
                cache = output / 'ocr-cache' / f"{row['sha256']}-{len(indices)}.jsonl"
                try:
                    recovered, used = recover_pages(pdf, pages, indices, ocr_tool, cache)
                except (subprocess.CalledProcessError, subprocess.TimeoutExpired):
                    ocr_errors += 1
                else:
                    rebuilt, rebuilt_status = select_sections(recovered) if not related else ({}, status)
                    if not text_pages or len(rebuilt) > len(sections):
                        pages, sections, status, ocr_pages = recovered, rebuilt, rebuilt_status, used
            if not (text_pages or ocr_pages):
                status = 'no_usable_native_text'
            analysis_rows.append((source, len(pages), text_pages, ocr_pages, len(sections), status))
            if repeal_pattern and row['year'].isdigit():
                for page, text in enumerate(pages, 1):
                    flattened = signature(text)
                    for hit in repeal_pattern.finditer(flattened):
                        entry = repeal_entries[hit[0]]
                        newer = int(row['year']) >= int(entry['effective_date'][:4])
                        reference = PROVISION_BEFORE.search(flattened[max(0, hit.start() - 80):hit.start()])
                        if newer or reference:
                            locator = f'page-{page}'
                            evidence[source, locator] = page, page
                            name = f"{entry['old_title']}, {entry['title_year']} (repeal {entry['effective_date']})"
                            kind = 'repealed_act_catalogue_year' if newer else 'repealed_act_in_older_address'
                            flags.add((source, locator, kind, name, ''))
            state = snapshot / 'states' / row['jurisdiction']
            if not sections:
                if text_pages or ocr_pages:
                    folder = state / 'gazette'
                    folder.mkdir(parents=True, exist_ok=True)
                    (folder / f'{source}.md').write_text('\n'.join(pages), encoding='utf-8')
                    evidence[source, 'document'] = 1, len(pages)
                continue
            folder = state / 'acts' / source
            folder.mkdir(parents=True)
            addresses = {}
            for (number, suffix), (first, last, title, lines) in sections.items():
                address = f'{number}{suffix}'
                evidence[source, address] = first, last
                addresses[address] = (signature(title), '\n'.join(lines))
                (folder / f'sec-{number:03}{("-" + suffix) if suffix else ""}.md').write_text(
                    f'# Section {address}\n\n' + '\n'.join(lines) + '\n', encoding='utf-8'
                )
            for source_section, (_, body) in addresses.items():
                compact = ' '.join(body.split())
                for match in EXPLICIT.finditer(compact):
                    target = key_for(match[1])
                    if target not in addresses:
                        flags.add((source, source_section, 'explicit_target_not_indexed', target, ''))
                for match in DEFINES.finditer(body):
                    term, target = signature(match[1]), key_for(match[2])
                    if len(term) < 5 or target not in addresses:
                        continue
                    tail = body[match.end():].split('\n', 1)[0]
                    if EXTERNAL.search(tail):
                        continue
                    matches = [address for address, (title, _) in addresses.items() if title == term]
                    if len(matches) == 1 and matches[0] != target:
                        flags.add((source, source_section, 'definition_title_mismatch', target, matches[0]))

        with (output / 'global-law.csv').open('w', encoding='utf-8', newline='') as stream:
            subprocess.run([sys.executable, str(india_tools / 'scan_snapshot.py'), str(snapshot), str(shared),
                            '--as-of', as_of], stdout=stream, check=True)
        address_from_file = re.compile(r'sec-0*([1-9][0-9]*)(?:-([a-z]+))?\.md$')
        with (output / 'global-law.csv').open(encoding='utf-8', newline='') as stream:
            for row in csv.DictReader(stream):
                path = Path(row['path'])
                match = address_from_file.fullmatch(path.name)
                source = path.parent.name if match else path.stem
                section = ''.join(match.groups('')) if match else 'document'
                target_match = address_from_file.fullmatch(Path(row['evidence']).name)
                target = ''.join(target_match.groups('')) if target_match else ''
                flags.add((source, section, row['detector'], row['reference'], target))

    with (output / 'analysis.csv').open('w', encoding='utf-8', newline='') as stream:
        writer = csv.writer(stream, lineterminator='\n')
        writer.writerow(['source_id', 'pdf_pages', 'pages_with_native_text', 'pages_using_ocr', 'sections_indexed', 'status'])
        writer.writerows(analysis_rows)
    with (output / 'flags.csv').open('w', encoding='utf-8', newline='') as stream:
        writer = csv.writer(stream, lineterminator='\n')
        writer.writerow(['source_id', 'section', 'check', 'reference', 'target_or_alternate', 'source_pages', 'target_pages'])
        for source, section, kind, reference, target in sorted(flags):
            start, end = evidence[source, section]
            other = evidence.get((source, target))
            writer.writerow([source, section, kind, reference, target, f'{start}-{end}', f'{other[0]}-{other[1]}' if other else ''])
    print(Counter(r[-1] for r in analysis_rows), f'{sum(r[4] for r in analysis_rows)} sections, {len(flags)} flags',
          f'{sum(r[3] for r in analysis_rows)} OCR pages used, {ocr_errors} OCR process errors')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('manifest', type=Path)
    parser.add_argument('downloads', type=Path)
    parser.add_argument('tools', type=Path)
    parser.add_argument('global_law_scripts', type=Path)
    parser.add_argument('output', type=Path)
    parser.add_argument('--as-of', default='2026-12-08')
    parser.add_argument('--repeal-register', type=Path, action='append', default=[])
    parser.add_argument('--ocr-tool', type=Path, help='optional compiled ocr_pages.swift executable')
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    with args.manifest.open(encoding='utf-8', newline='') as stream:
        scan(list(csv.DictReader(stream)), args.downloads, args.tools.resolve(), args.global_law_scripts.resolve(), args.output,
             args.as_of, args.repeal_register, args.ocr_tool.resolve() if args.ocr_tool else None)


if __name__ == '__main__':
    main()
