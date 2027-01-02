"""Screen publisher text companions and keep line coordinates for candidate review."""

import argparse
import csv
import hashlib
import re
import subprocess
import sys
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory


OCR_ENACTMENT = re.compile(r'\b((?:be\s+it|(?:is|are)\s+hereby)\s+)enact[soa]d\b', re.I)
MARGINAL_HEADING = re.compile(r'^\s*([A-Z][A-Za-z ,’\u2010\-]{3,49})\s+([1-9][0-9]{0,3}[A-Z]?)\.\s*(\([0-9Iil]+\).*|)$')
SECTION_FILE = re.compile(r'sec-0*([1-9][0-9]*)(?:-([a-z]+))?\.md$')
INLINE_FIRST_SUBSECTION = re.compile(r'(?:^|[.\-—–:])\s*((?:\[\s*)?\(1\)\s.*)$')
WRAPPED_FIRST_SUBSECTION = re.compile(r"^\s*[A-Za-z][A-Za-z ,'’]{0,65}[.\-—–:]+\s*((?:\[\s*)?\(1\)\s.*)$")
SUBSECTION_START = re.compile(r'^\s*(?:\[\s*)?\(\d+[a-z]?\)', re.I)
ROMAN_ITEM = re.compile(r'(?:^|;)\s*\(([ivxlcdm]{2,7})\)\s+(?=[A-Za-z])', re.I)
NAMED_PROCEDURE = re.compile(r'(?i)\b(?:code\s+of\s+criminal\s+procedure\s*,?\s+(?:1898|1973)|indian\s+penal\s+code\s*,?\s+1860|indian\s+evidence\s+act\s*,?\s+1872)\b')


def prepared_lines(text, normalize):
    lines = []
    for source in text.splitlines():
        line = OCR_ENACTMENT.sub(r'\1enacted', normalize(source))
        if m := MARGINAL_HEADING.fullmatch(line):
            if not re.search(r'\b(section|rule|part|chapter|act|articles?)\b', m[1], re.I):
                line = f'{m[2]}. {m[1].strip()} — {m[3]}'
        lines.append(line)
    return lines


def duplicate_roman_items(body):
    counts = Counter()
    for line in body:
        if SUBSECTION_START.match(line):
            counts.clear()
        for match in ROMAN_ITEM.finditer(line):
            label = match[1].lower()
            if 'x' in label:
                counts[label] += 1
                if counts[label] == 2:
                    yield f'({label})'


def scan(args):
    sys.path.insert(0, str(args.tools.resolve()))
    from scan_publisher_pdfs import (EXPLICIT, PROVISION_BEFORE, RELATED_DOCUMENT, key_for, normal,
                                      repeal_references, select_sections, signature)

    evidence = {}
    flags = set()
    analysis = []
    pattern, repeals = repeal_references(args.repeal_register)
    args.output.mkdir(parents=True, exist_ok=True)
    with args.manifest.open(encoding='utf-8', newline='') as stream:
        sources = sorted(csv.DictReader(stream), key=lambda row: row['source_id'])
    if len({row['source_id'] for row in sources}) != len(sources):
        raise ValueError('Source IDs must be unique')
    with TemporaryDirectory(dir=args.output) as temporary:
        root = Path(temporary)
        for name in ('central', 'constitution', 'regulators', 'states', 'union-territories'):
            (root / name).mkdir()
        for row in sources:
            if row['download_status'] != 'downloaded':
                continue
            code = row['source_id']
            jurisdiction = row['jurisdiction']
            if not re.fullmatch(r'[0-9a-f]{16}', code) or not re.fullmatch(r'[a-z][a-z-]*', jurisdiction):
                raise ValueError(f'Invalid source or jurisdiction in the manifest: {code}')
            raw = (args.text_dir / f'{code}.txt').read_bytes()
            if hashlib.sha256(raw).hexdigest() != row['sha256']:
                raise ValueError(f'Unexpected source hash: {code}')
            text = raw.decode('utf-8-sig', errors='replace')
            lines = prepared_lines(text, normal)
            sections, status = select_sections(lines) if not RELATED_DOCUMENT.search(row['title']) else ({}, 'subordinate_or_amending_document')
            analysis.append((code, jurisdiction, len(lines), len(sections), status))
            evidence[code, 'document'] = (1, len(lines))
            state = root / 'states' / jurisdiction
            if not sections:
                folder = state / 'gazette'
                folder.mkdir(parents=True, exist_ok=True)
                (folder / f'{code}.md').write_text(text, encoding='utf-8')
            else:
                folder = state / 'acts' / code
                folder.mkdir(parents=True)
                known = {f'{number}{suffix}' for number, suffix in sections}
                for (number, suffix), (start, end, title, body) in sections.items():
                    address = f'{number}{suffix}'
                    evidence[code, address] = start, end
                    # The PDF selector already retains inline subsections after a colon or em dash.
                    # The official text companions also put them after an ASCII period or hyphen.
                    if first := INLINE_FIRST_SUBSECTION.search(title):
                        if not body or body[0] != first[1]:
                            body = [first[1], *body]
                    else:
                        first_line = next((i for i, line in enumerate(body) if line.strip()), None)
                        if first_line is not None and (first := WRAPPED_FIRST_SUBSECTION.match(body[first_line])):
                            body = [first[1], *body[first_line + 1:]]
                    for label in duplicate_roman_items(body):
                        flags.add((code, address, 'duplicate_roman_item', label, ''))
                    body = '\n'.join(body)
                    (folder / f'sec-{number:03}{("-" + suffix) if suffix else ""}.md').write_text(
                        f'# Section {address}\n\n{body}\n', encoding='utf-8')
                    for match in EXPLICIT.finditer(' '.join(body.split())):
                        target = key_for(match[1])
                        if target not in known:
                            flags.add((code, address, 'explicit_target_not_indexed', target, ''))
            if pattern and row['year'].isdigit():
                count = len(lines)
                for start in range(0, count, 10):
                    window = signature(' '.join(lines[start:start + 12]))
                    for match in pattern.finditer(window):
                        entry = repeals[match[0]]
                        if entry.get('jurisdiction') not in (None, '', jurisdiction):
                            continue
                        newer = int(row['year']) >= int(entry['effective_date'][:4])
                        direct = PROVISION_BEFORE.search(window[max(0, match.start() - 85):match.start()])
                        if newer or direct:
                            locator = f'line-{start+1}'
                            evidence[code, locator] = start + 1, min(start + 12, count)
                            name = f"{entry['old_title']}, {entry['title_year']} (repeal {entry['effective_date']})"
                            flags.add((code, locator, 'repealed_act_catalogue_year' if newer else 'repealed_act_in_older_address', name, ''))
            if row['year'].isdigit() and int(row['year']) >= 2024:
                for start in range(0, len(lines), 10):
                    window = ' '.join(' '.join(lines[start:start + 12]).split())
                    mentions = {m[0] for m in NAMED_PROCEDURE.finditer(window)}
                    for mention in mentions:
                        loc = f'line-{start+1}'
                        evidence[code, loc] = start + 1, min(start + 12, len(lines))
                        flags.add((code, loc, 'criminal_code_transition', mention, ''))

        with (args.output / 'global-law.csv').open('w', encoding='utf-8', newline='') as stream:
            subprocess.run([sys.executable, str(args.tools / 'scan_snapshot.py'), str(root), str(args.global_law_scripts),
                            '--as-of', args.as_of], stdout=stream, check=True)
        with (args.output / 'global-law.csv').open(encoding='utf-8', newline='') as stream:
            for row in csv.DictReader(stream):
                source = Path(row['path'])
                match = SECTION_FILE.fullmatch(source.name)
                code = source.parent.name if match else source.stem
                section = ''.join(match.groups('')) if match else 'document'
                found = SECTION_FILE.fullmatch(Path(row['evidence']).name)
                target = ''.join(found.groups('')) if found else ''
                flags.add((code, section, row['detector'], row['reference'], target))

    with (args.output / 'analysis.csv').open('w', encoding='utf-8', newline='') as stream:
        writer = csv.writer(stream, lineterminator='\n')
        writer.writerow(['source_id', 'jurisdiction', 'text_lines', 'sections_indexed', 'status'])
        writer.writerows(analysis)
    with (args.output / 'flags.csv').open('w', encoding='utf-8', newline='') as stream:
        writer = csv.writer(stream, lineterminator='\n')
        writer.writerow(['source_id', 'section', 'check', 'reference', 'target', 'source_lines', 'target_lines'])
        for code, section, kind, reference, target in sorted(flags):
            start, end = evidence[code, section]
            other = evidence.get((code, target))
            writer.writerow([code, section, kind, reference, target, f'{start}-{end}', f'{other[0]}-{other[1]}' if other else ''])
    print(Counter(r[-1] for r in analysis), sum(r[3] for r in analysis), 'sections', len(flags), 'candidates')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('manifest', type=Path)
    parser.add_argument('text_dir', type=Path)
    parser.add_argument('tools', type=Path)
    parser.add_argument('global_law_scripts', type=Path)
    parser.add_argument('output', type=Path)
    parser.add_argument('--as-of', required=True)
    parser.add_argument('--repeal-register', type=Path, action='append', default=[])
    scan(parser.parse_args())


if __name__ == '__main__':
    main()
