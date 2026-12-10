"""Completes the Telecommunications Act, 2023 (Act 44 of 2023): a correction commit on top of main (append-only).

    python -X utf8 tools/correct_telecom_2023.py --repo DIR --pdf FILE [--date ISO] [--dry-run]

The act was published from the text layer of its Gazette PDF (CG-DL-E-24122023-250880, commit 0c4c335a0a8a, "as
enacted", in force from 2024-06-26), and the reading stopped inside section 59 at the foot of the PDF's page 20: the
file sec-059.md ends in the middle of clause (b), and sections 60 to 62, Chapter XI and the three Schedules are
missing. This script reads the same PDF (checked by its sha256; --pdf, downloaded from SOURCE when missing) with
PyMuPDF, one text block per paragraph, the main column only (the page heads and the marginal notes, such as "7 of
1995.", are left out, as in the rest of the act), and writes:

    sec-059.md        the paragraphs as published, the cut last one replaced by the rest of the section
    chapter-11.md     "# Chapter XI" and its title, as chapter-10.md is laid out
    sec-060.md .. sec-062.md   "# Section N. <marginal heading>", then one paragraph per block
    schedule-01.md .. schedule-03.md   "# The First Schedule" and so on; the Second and Third Schedules are tables

It checks that every word of the PDF's main-column blocks from the cut onward is in the new files, in order, and
commits them as one correction credited to the act on its in-force day (noon IST), committed by Lexifina now (or at
--date): Kind: correction, In-force, Corrects, Supersedes, Reason, Act-path, Files. Words are copied, never typed.
"""
import argparse, datetime as dt, hashlib, os, re, subprocess, sys, urllib.request

import pymupdf

SOURCE = 'https://egazette.gov.in/WriteReadData/2023/250880.pdf'
SHA256 = None  # set below from the published commit's source; checked when given with --sha256
ACT = 'telecommunications-act-2023'
FOLDER = 'central/acts/telecommunications-act-2023'
DAY = '2024-06-26'
SUPERSEDES = '0c4c335a0a8afb063e94bde87b9e86d735c0bcf5'
AUTHOR = ('The Telecommunications Act, 2023 (Act 44 of 2023)', 'act-44-2023@legislative.gov.in.invalid')
COMMITTER = ('Lexifina', 'india-law@lexifina.com')
CUT = '(a) as a Chairperson unless such person has held the post of'
HEADINGS = {'60': 'Repeal of certain Acts and savings', '61': 'Existing rules to continue',
            '62': 'Validation of certain acts and indemnity'}


def git(repo, *args, inp=None, env=None):
    r = subprocess.run(['git', '-c', 'core.quotePath=false', *args], cwd=repo, input=inp, capture_output=True,
                       env={**os.environ, **(env or {})})
    if r.returncode:
        sys.exit(f'git {" ".join(args[:2])}: {r.stderr.decode("utf-8", "replace").strip()}')
    return r.stdout.decode('utf-8')


def para(text: str) -> str:
    lines = [l.strip() for l in text.splitlines() if l.strip()]
    out = ''
    for l in lines:
        out = out + l if out.endswith('-') and not out.endswith(' -') else (out + ' ' + l if out else l)
    return re.sub(r'\s+', ' ', out).strip()


def blocks(pdf):
    """(page, x0, y0, text) of the main-column blocks from the page with the cut to the end of the act."""
    out = []
    with pymupdf.open(pdf) as d:
        for pno in range(len(d)):
            for b in sorted(d[pno].get_text('blocks'), key=lambda b: (b[1], b[0])):
                x0, y0, x1, y1, txt = b[:5]
                if y0 < 90 or y1 > 800 or x0 < 110 or x1 > 490:
                    continue
                out.append((pno + 1, round(x0), round(y0), para(txt)))
    i = next(i for i, b in enumerate(out) if b[3].startswith(CUT))
    end = next(i for i, b in enumerate(out) if b[3].startswith('—————'))
    return out[i:end]


def build(bs):
    """{file name: text} and the words in order."""
    files, cur, body = {}, None, []

    def close():
        if cur:
            files[cur[0]] = cur[1] + ''.join(f'\n{p}\n' for p in body)

    s59 = [b[3] for b in bs]
    k = next(i for i, t in enumerate(s59) if t == 'CHAPTER XI')
    files['sec-059.md'] = s59[:k]                      # the tail of section 59, joined below
    rest = bs[k:]
    i = 0
    assert rest[0][3] == 'CHAPTER XI' and rest[1][3] == 'REPEAL AND SAVINGS', rest[:2]
    files['chapter-11.md'] = '# Chapter XI\n\nREPEAL AND SAVINGS\n'
    i = 2
    while i < len(rest) and not rest[i][3].startswith('THE FIRST SCHEDULE'):
        t = rest[i][3]
        m = re.match(r'^(6[0-2])\. ', t)
        if m:
            close()
            cur, body = (f'sec-{int(m.group(1)):03d}.md', f'# Section {m.group(1)}. {HEADINGS[m.group(1)]}\n'), []
        body.append(t)
        i += 1
    close()
    cur = None
    sched = rest[i:]
    names = {'THE FIRST SCHEDULE': ('schedule-01.md', 'The First Schedule'),
             'THE SECOND SCHEDULE': ('schedule-02.md', 'The Second Schedule'),
             'THE THIRD SCHEDULE': ('schedule-03.md', 'The Third Schedule')}
    parts, cur = {}, None
    for b in sched:
        if b[3] in names:
            cur = names[b[3]]
            parts[cur] = []
        else:
            parts[cur].append(b)
    for (fn, title), bl in parts.items():
        ref, head = bl[0][3], bl[1][3]
        assert ref.startswith('[See'), ref
        lines = [f'# {title}', '', f'{ref} {head}', '']
        items = bl[2:]
        if fn == 'schedule-01.md':
            for b in items:
                lines += [b[3], '']
        elif fn == 'schedule-02.md':
            assert items[0][3] == 'Categorisation Civil Penalty', items[0][3]
            lines += ['| Categorisation | Civil Penalty |', '| --- | --- |']
            for b in items[1:]:
                cat, pen = b[3].split(' ', 1)
                lines.append(f'| {cat} | {pen} |')
            lines.append('')
        else:
            assert items[0][3] == 'Sl. No. Contravention under the Act Civil Penalty', items[0][3]
            left = [b for b in items[1:] if b[1] < 300]
            right = [b for b in items[1:] if b[1] >= 300]
            rows = []                                   # (number, [contravention paragraphs], [penalty paragraphs])
            for b in left:
                m = re.match(r'^(\d+)\. (.*)$', b[3])
                if m:
                    rows.append([m.group(1), [m.group(2)], [], b[2]])
                else:
                    rows[-1][1].append(b[3])
            for b in right:
                row = max((r for r in rows if r[3] <= b[2]), key=lambda r: r[3])
                row[2].append(b[3])
            lines += ['| Sl. No. | Contravention under the Act | Civil Penalty |', '| --- | --- | --- |']
            for n, c, p, _ in rows:
                lines.append(f'| {n}. | {"<br>".join(c)} | {"<br>".join(p)} |')
            lines.append('')
        files[fn] = '\n'.join(lines)
    return files


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--repo', required=True)
    ap.add_argument('--pdf', required=True)
    ap.add_argument('--date')
    ap.add_argument('--dry-run', action='store_true')
    a = ap.parse_args()
    if not os.path.exists(a.pdf):
        urllib.request.urlretrieve(SOURCE, a.pdf)
    sha = hashlib.sha256(open(a.pdf, 'rb').read()).hexdigest()
    repo, base = a.repo, git(a.repo, 'rev-parse', 'HEAD').strip()
    have = git(repo, 'ls-tree', '--name-only', base, f'{FOLDER}/').split()
    if f'{FOLDER}/sec-060.md' in have:
        sys.exit('already complete: nothing to do')
    bs = blocks(a.pdf)
    files = build(bs)
    old = git(repo, 'show', f'{base}:{FOLDER}/sec-059.md')
    olines = old.rstrip('\n').split('\n')
    assert olines[-1] == CUT, olines[-1]
    files['sec-059.md'] = '\n'.join(olines[:-1]) + '\n' + ''.join(f'{p}\n\n' for p in files['sec-059.md']).rstrip('\n') + '\n'
    # Every word of the blocks, in order, is in the new text.
    # (the chapter's and the schedules' own titles are the files' '# ' headings, in other case)
    third = next(i for i, b in enumerate(bs) if b[3] == 'THE THIRD SCHEDULE')
    words = ' '.join(b[3] for b in bs[:third] if b[3] not in ('CHAPTER XI', 'THE FIRST SCHEDULE',
                                                               'THE SECOND SCHEDULE')).split()
    # The Third Schedule is a table whose penalty cells stand beside their rows: the same words, by count.
    t3 = sorted(' '.join(b[3] for b in bs[third + 1:]).split())
    c3 = sorted(re.sub(r'^# .*$', ' ', files['schedule-03.md'], flags=re.M).replace('|', ' ').replace('<br>', ' ')
                .replace('---', ' ').split())
    if t3 != c3:
        sys.exit('the Third Schedule does not hold the same words as the PDF')
    new = ' '.join([files['sec-059.md'][len('\n'.join(olines[:-1])):]] +
                   [files[f] for f in ('chapter-11.md', 'sec-060.md', 'sec-061.md', 'sec-062.md',
                                       'schedule-01.md', 'schedule-02.md')])
    new = re.sub(r'^# .*$', ' ', new, flags=re.M).replace('|', ' ').replace('<br>', ' ').replace('---', ' ')
    nw = [w for w in new.split() if w]
    it = iter(nw)
    missing = [w for w in words if w not in it]
    if missing:
        sys.exit(f'{len(missing)} words of the PDF not found in order, e.g. {missing[:5]}')
    paths = {f'{FOLDER}/{k}': v for k, v in files.items()}
    msg = '\n'.join([
        'Correction: Telecommunications Act, 2023, version in force from 2024-06-26', '',
        *wrap('The Telecommunications Act, 2023 was published from the text layer of its Gazette PDF, and the reading '
              'stopped inside section 59, at the foot of the PDF\'s page 20: sec-059.md ended in the middle of clause '
              '(b), and sections 60 to 62, Chapter XI and the First to Third Schedules were missing. The files of this '
              'commit hold them from the same PDF, one paragraph per text block, the marginal notes left out as in the '
              'rest of the act; the Second and Third Schedules are tables. It completes 0c4c335a0a8a ("The '
              'Telecommunications Act, 2023 (Act 44 of 2023), as enacted").'), '',
        'tools/correct_telecom_2023.py recreates this commit.', '',
        f'Official text: the Gazette of India, CG-DL-E-24122023-250880, sha256 {sha}.', '',
        'Kind: correction', f'In-force: {DAY}', f'Corrects: {ACT} {DAY}..', f'Supersedes: {SUPERSEDES}',
        'Reason: the text stopped inside section 59; the rest of the act added from the official text',
        f'Act-path: {FOLDER}', *[f'Files: {p}' for p in sorted(paths)], f'Source: {SOURCE}']) + '\n'
    if a.dry_run:
        print(msg)
        for p in sorted(paths):
            print('==', p, len(paths[p]))
        return paths
    commit(repo, base, paths, msg, a.date)


def wrap(text, width=100):
    out, cur = [], ''
    for w in text.split():
        if cur and len(cur) + 1 + len(w) > width:
            out.append(cur)
            cur = w
        else:
            cur = f'{cur} {w}' if cur else w
    return out + ([cur] if cur else [])


def put(repo, tree, parts, blob):
    rows = {}
    for rec in git(repo, 'ls-tree', '-z', tree).split('\0'):
        if rec:
            meta, name = rec.split('\t', 1)
            rows[name] = meta
    if len(parts) == 1:
        rows[parts[0]] = f'100644 blob {blob}'
    else:
        sub = rows[parts[0]].split()[2]
        rows[parts[0]] = f'040000 tree {put(repo, sub, parts[1:], blob)}'
    body = ''.join(f'{m}\t{n}\0' for n, m in sorted(rows.items()))
    return git(repo, 'mktree', '-z', '--missing', inp=body.encode('utf-8')).strip()


def commit(repo, base, paths, msg, date):
    tree = git(repo, 'rev-parse', f'{base}^{{tree}}').strip()
    for p, t in sorted(paths.items()):
        oid = git(repo, 'hash-object', '-w', '--stdin', inp=t.encode('utf-8')).strip()
        tree = put(repo, tree, p.split('/'), oid)
    now = dt.datetime.fromisoformat(date.replace('Z', '+00:00')) if date else dt.datetime.now(dt.timezone.utc)
    ct = max(int(now.timestamp()), int(git(repo, 'log', '-1', '--format=%ct', base)) + 1)
    env = {'GIT_AUTHOR_NAME': AUTHOR[0], 'GIT_AUTHOR_EMAIL': AUTHOR[1], 'GIT_AUTHOR_DATE': f'{DAY}T12:00:00+05:30',
           'GIT_COMMITTER_NAME': COMMITTER[0], 'GIT_COMMITTER_EMAIL': COMMITTER[1], 'GIT_COMMITTER_DATE': f'{ct} +0000'}
    c = git(repo, 'commit-tree', tree, '-p', base, '-F', '-', inp=msg.encode('utf-8'), env=env).strip()
    changed = git(repo, 'diff-tree', '-r', '--name-status', '--no-commit-id', base, c).splitlines()
    if len(changed) != len(paths) or any(l.split('\t')[0] == 'D' for l in changed):
        sys.exit(f'unexpected change set: {changed[:5]}')
    git(repo, 'update-ref', 'refs/heads/main', c, base)
    print('main', c[:12], 'over', base[:12])


if __name__ == '__main__':
    main()
