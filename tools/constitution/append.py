"""Adds the twelve Schedules of the Constitution of India to constitution/ as a correction commit on top of origin/main
(append-only).

    python -X utf8 tools/constitution/append.py --repo DIR --src DIR [--date ISO] [--dry-run]

What it does:

1. Reads "The Constitution of India" as on 1 May 2024 (Legislative Department, Ministry of Law and Justice) from
   --src/coi-2024.pdf, downloading it from SOURCE when missing, and checks its sha256. It is the publication the
   articles in constitution/ were taken from (commit a0c2eb50e7ee, "COI: oldest version available, 2024-05-01"),
   which left out the First to Twelfth Schedules (pages 284-381 of the PDF).
2. Extracts those pages with `pdftotext` (Xpdf; tested with 4.00) in reading order, Latin-1, as the articles were:
   the footnotes under each page, the running heads and page numbers are dropped, and so is the footnote printed on
   PDF pages 315-317 ("(Foot-note Continue)": paragraphs 3A and 3B as applied to Assam, which the Schedule's text does not
   carry). The First and Fourth Schedules are tables, so they are read with `pdftotext -table`, which keeps each row
   on its line; the First Schedule's rows are checked against the reading-order text, and where the two differ in
   word order (a row's line raised by a footnote mark) the reading-order wording is used.
3. Cleans the text as the articles were cleaned: the footnote marks "N[" and their closing "]" and the footnote
   numbers before omission stars are removed; dashes stay "--"; lines are joined into paragraphs, one per line, and
   numbered entries (Seventh, Eighth, Ninth, Eleventh and Twelfth Schedules) start their own lines. Words that the
   reading-order extraction joined across a line-end hyphen are restored (sub-section, sub-paragraph,
   Governor-General). FIXES lists the one place where the print lacks a footnote number.
4. Writes constitution/sch-01.md .. sch-12.md ("# First Schedule" and so on, then the text), adds them to
   constitution/README.md, and commits them with this script, authored by the publisher on the version's in-force
   day (2024-05-01, noon IST) and committed by Lexifina now (or at --date).

With --dry-run it writes the files and prints the commit message without committing.
"""
import argparse, hashlib, os, re, subprocess, sys, urllib.request
from collections import Counter

SOURCE = 'https://cdnbbsr.s3waas.gov.in/s380537a945c7aaa788ccfcdf1b99b5d8f/uploads/2024/07/20240716890312078.pdf'
SHA256 = '819ba7adc5e5ae4063f26c82472283ba682ddb662e5a7f864cf26984d99b26ed'
RETRIEVED = '2026-12-10'
CORRECTS = 'a0c2eb50e7ee6c2a14fe24e39eec197c76d3b045'
AUTHOR = ('Legislative Department, Ministry of Law and Justice (Government of India)',
          'legislative@legislative-gov-in.invalid')
IN_FORCE = '2024-05-01'

FIRST, LAST = 284, 381
ORD = ['First', 'Second', 'Third', 'Fourth', 'Fifth', 'Sixth', 'Seventh', 'Eighth', 'Ninth', 'Tenth', 'Eleventh',
       'Twelfth']
HEADS = re.compile(r'^\s*(\d{0,3}\s*THE CONSTITUTION OF\s+INDIA|\((' + '|'.join(ORD) + r') Schedule\))\s*$')
SCHED = re.compile(r'^(\d+\[)*(' + '|'.join(o.upper() for o in ORD) + r') SCHEDULE')
START = re.compile(r'^(\d+\[)*(\(\w{1,6}\)|\d+[A-Z]{0,2}\.|Provided|Explanation|PART |Part |LIST |List |\*|TABLE|Total|'
                   r'\[Article|\(Article|[A-Z][A-Z ,()\-]{6,}$)')
OATHS = re.compile(r'^(\d+\[)*([IVX]+|[AB])( [AB])?( Form|$)|^"|^Forms? ')  # the Third Schedule's forms
ITEMS = re.compile(r'(?<=[.\]:;]) (?=(?:\d+\[)*\d+[A-Z]{0,2}\.\]? ?(?:\d+\[)*[A-Z(])|(?<=[.\]]) (?=List I)')
ITEMISED = {7, 8, 9, 11, 12}
HYPHENS = {'subsection': 'sub-section', 'subparagraph': 'sub-paragraph', 'subparagraphs': 'sub-paragraphs',
           'GovernorGeneral': 'Governor-General'}
# The print has "9. [(1) There shall be paid ..." where the footnote number of that mark is missing, and "2-323."
# where footnote mark 2 runs into the number of paragraph 3 of the Sixth Schedule.
FIXES = [('2-323. Powers of the District Councils', '3. Powers of the District Councils'), ('9. [(1) There shall be paid to the Judges of the Supreme Court', '9. 1[(1) There shall be paid to the '
          'Judges of the Supreme Court')]


def pages(pdf, mode=None, first=FIRST, last=LAST):
    args = ['pdftotext', '-q', '-enc', 'Latin1', '-f', str(first), '-l', str(last)] + ([mode] if mode else [])
    raw = subprocess.run(args + [pdf, '-'], capture_output=True, check=True).stdout.decode('latin-1')
    out = []
    for p in raw.split('\f')[: last - first + 1]:
        body = []
        for l in p.split('\n'):
            if l.strip().startswith('______'):
                break
            body.append(l.rstrip())
        out.append([l for l in body if not HEADS.match(l)])
    return out


def strip_ends(lines):
    res = list(lines)
    while res and (not res[0].strip() or re.fullmatch(r'\s*\d{1,3}\s*', res[0])):
        res.pop(0)
    while res and (not res[-1].strip() or re.fullmatch(r'\s*\d{1,3}\s*', res[-1])):
        res.pop()
    return res


def default_lines(pdf):
    out, skipping = [], False
    for body in pages(pdf):
        for l in strip_ends(body):
            if l.startswith('(Foot-note Continue)'):
                skipping = True
            if skipping:
                if l.rstrip().endswith(('."', '".')):
                    skipping = False
                continue
            if l.strip():
                out.append(l.strip())
    return out


def split_schedules(lines):
    idx = [i for i, l in enumerate(lines) if SCHED.match(l)] + [len(lines)]
    return [lines[a:b] for a, b in zip(idx, idx[1:])]


def join(a, b):
    return a + b if re.search(r'[A-Za-z]-$', a) else a + ' ' + b


def paragraphs(lines, extra=None):
    paras = []
    for l in lines:
        if paras and not START.match(l) and not (extra and extra.match(l)):
            paras[-1] = join(paras[-1], l)
        else:
            paras.append(l)
    return paras


def unmark(text):
    """Removes the footnote marks N[ ... ] and the footnote numbers before omission stars."""
    text = re.sub(r'(?<![\w.])\d+(?=\*)', '', text)
    out, stack, i = [], [], 0
    while i < len(text):
        m = re.match(r'\d+\[', text[i:])
        if m and (i == 0 or not text[i - 1].isalnum()):
            stack.append('m')
            i += m.end()
            continue
        c = text[i]
        if c == '[':
            stack.append('p')
            out.append(c)
        elif c == ']':
            if stack and stack.pop() == 'p':
                out.append(c)
        else:
            out.append(c)
        i += 1
    if 'p' in stack:
        raise SystemExit('unclosed bracket')
    return '\n'.join(re.sub(r' {2,}', ' ', l).strip() for l in ''.join(out).split('\n'))


def table_rows(pdf, first, last, stop):
    """Lines of a pdftotext -table page range up to the line matching stop, each with its table's column split;
    the column headers ("Name  Territories") come with None."""
    res, split = [], 20
    for body in pages(pdf, '-table', first, last):
        body = [l for l in strip_ends(body) if l.strip()]
        end = [i for i, l in enumerate(body) if re.match(stop, l.strip())]
        body = body[:end[0]] if end else body
        segs, seg = [], []
        for l in body:
            if re.fullmatch(r'Name\s+(Territories|Extent)', l.strip()):
                segs += [seg, l]
                seg = []
            else:
                seg.append(l)
        for s in segs + [seg]:
            if isinstance(s, str):
                res.append((s, None))
                continue
            ind = Counter(len(x) - len(x.lstrip()) for x in s if len(x) - len(x.lstrip()) >= 12)
            split = min([k for k, v in ind.items() if v >= 2] or list(ind) or [split])
            res += [(x, split) for x in s]
        if end:
            break
    return res


def key(text):
    return re.sub(r'[\s-]', '', text)


def first_schedule(pdf, reading):
    """The First Schedule's rows: the name, then the territories, each on its own line."""
    rows, head, started = [], [], False
    for l, split in table_rows(pdf, 284, 294, r'^(\d+\[)?SECOND SCHEDULE'):
        s = l.strip()
        if split is None:
            started = True
            continue
        if not started:
            head.append(s)
            continue
        if re.match(r'^II\. THE UNION TERRITORIES', s):
            rows.append(['II. THE UNION TERRITORIES', None])
            continue
        left, right = l[:split].strip(), l[split:].strip()
        if re.match(r'^(\d+\[)*(\d+\.\]?|\*)', left):
            rows.append([left, right])
        else:
            rows[-1][0] = join(rows[-1][0], left) if left else rows[-1][0]
            rows[-1][1] = join(rows[-1][1], right) if right and rows[-1][1] is not None else rows[-1][1]
    flat = re.sub(r'\s+', ' ', ' '.join(reading))
    out = [re.sub(r'\s+', ' ', h) for h in head]
    for name, text in rows:
        if text is None:
            out.append(name)
            continue
        name, text = re.sub(r'\s+', ' ', name), re.sub(r'\s+', ' ', text).strip()
        if re.fullmatch(r'[*\s\]\[0-9]*', text):
            out.append(name + ' ' + text)
            continue
        if key(text) not in key(flat):
            # Not contiguous in reading order: either the reading order runs the name into the text (keep the
            # table's row) or the table put a line raised by a footnote mark out of place (take the reading order).
            w = text.split()
            a = flat.find(' '.join(w[:6]), max(flat.find(' '.join(name.split()[:2])), 0))
            b = flat.find(' '.join(w[-6:]), a) + len(' '.join(w[-6:]))
            span = re.sub(r'([A-Za-z])- (?=[a-z])', r'\1-', flat[a:b]) if a >= 0 and b > a else ''
            if Counter(key(span)) == Counter(key(text)):
                text = span
            elif (Counter(key(text)) - Counter(key(span))) or (Counter(key(span)) - Counter(key(text)) - Counter(key(name))):
                raise SystemExit('First Schedule row not found in reading order: ' + name)
        out += [name, text]
    return out


def fourth_schedule(pdf):
    out = []
    for l, split in table_rows(pdf, 304, 306, r'^(\d+\[)?FIFTH SCHEDULE'):
        s = re.sub(r'\s+', ' ', l.strip())
        m = re.match(r'^(.*?)\s*\.{3,}\s*([\d.\[\] *]*)$', s)
        if m:
            s = m.group(1) + ' ... ' + re.sub(r'[. ]', '', m.group(2))
        out.append(s)
    return out


def schedules(pdf):
    reading = split_schedules(default_lines(pdf))
    assert len(reading) == 12, len(reading)
    texts = []
    for n, lines in enumerate(reading, 1):
        if n == 1:
            lines = first_schedule(pdf, lines)
        elif n == 4:
            lines = fourth_schedule(pdf)
        paras = lines if n == 1 else paragraphs(lines, OATHS if n == 3 else None)
        text = '\n'.join(paras)
        for old, new in FIXES:
            text = text.replace(old, new)
        text = unmark(text)
        if n == 3:  # "do swear in the name of God" stands above "solemnly affirm", joined by a brace
            text = '\n'.join(re.sub(r'(swear in the name of God)(.*?) solemnly affirm\b', r'\1/solemnly affirm\2', p)
                             for p in text.split('\n'))
        if n in ITEMISED:
            text = ITEMS.sub('\n', text)
        for old, new in HYPHENS.items():
            text = re.sub(r'\b' + old + r'\b', new, text)
        texts.append(text.strip())
    return texts


def readme(old, sha):
    rows = ''.join(f'| {o} Schedule | [sch-{n:02d}.md](sch-{n:02d}.md) | 0 |  |\n' for n, o in enumerate(ORD, 1))
    note = (f'\nThe Schedules (sch-01.md to sch-12.md) were added on {RETRIEVED} from the same official text, '
            f'pp. 253-350 of the print, footnotes omitted (sha256 {sha}). tools/constitution/append.py recreates them.\n')
    return old.rstrip('\n') + '\n' + rows + note


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--repo', required=True)
    ap.add_argument('--src', required=True)
    ap.add_argument('--date')
    ap.add_argument('--dry-run', action='store_true')
    a = ap.parse_args()
    pdf = os.path.join(a.src, 'coi-2024.pdf')
    if not os.path.exists(pdf):
        req = urllib.request.Request(SOURCE, headers={'User-Agent': 'Mozilla/5.0'})
        with urllib.request.urlopen(req) as r, open(pdf, 'wb') as f:
            f.write(r.read())
    sha = hashlib.sha256(open(pdf, 'rb').read()).hexdigest()
    if sha != SHA256:
        sys.exit(f'sha256 mismatch: {sha}')
    d = os.path.join(a.repo, 'constitution')
    for n, text in enumerate(schedules(pdf), 1):
        with open(os.path.join(d, f'sch-{n:02d}.md'), 'w', encoding='utf-8', newline='\n') as f:
            f.write(f'# {ORD[n - 1]} Schedule\n{text}\n')
    rp = os.path.join(d, 'README.md')
    old = open(rp, encoding='utf-8').read()
    if 'sch-01.md' not in old:
        with open(rp, 'w', encoding='utf-8', newline='\n') as f:
            f.write(readme(old, sha))
    msg = f"""Correction: COI Schedules, version in force from {IN_FORCE}

The Constitution of India as on 1 May 2024 was published here with its Preamble and articles but
without its twelve Schedules. The files of this commit hold the First to Twelfth Schedules from the
same official text, cleaned as the articles were (footnotes and footnote marks omitted). It
completes {CORRECTS[:12]} ("COI: oldest version available, {IN_FORCE}").

tools/constitution/append.py recreates this commit.

Official text from the Legislative Department, Ministry of Law and Justice, retrieved {RETRIEVED},
sha256 {sha}.

Kind: correction
Kind: constitution
In-force: {IN_FORCE}
Corrects: {CORRECTS}
Reason: the twelve Schedules were missing; added from the official text
Act-path: constitution
Files: constitution/sch-01.md .. constitution/sch-12.md, constitution/README.md
Source: {SOURCE}
"""
    if a.dry_run:
        print(msg)
        return
    env = dict(os.environ, GIT_AUTHOR_NAME=AUTHOR[0], GIT_AUTHOR_EMAIL=AUTHOR[1],
               GIT_AUTHOR_DATE=f'{IN_FORCE}T12:00:00+05:30')
    if a.date:
        env['GIT_COMMITTER_DATE'] = a.date
    git = ['git', '-C', a.repo, '-c', 'user.name=Lexifina', '-c', 'user.email=india-law@lexifina.com']
    subprocess.run(git + ['add', 'constitution', 'tools/constitution/append.py'], check=True)
    subprocess.run(git + ['commit', '-q', '-F', '-'], input=msg.encode(), env=env, check=True)


if __name__ == '__main__':
    main()
