"""Gives six articles of the Constitution of India their own files: a correction commit on top of main (append-only).

    python -X utf8 tools/constitution/split_articles.py --repo DIR [--date ISO] [--dry-run]

constitution/ holds the Constitution of India as on 1 May 2024 (Legislative Department, Ministry of Law and Justice),
one file per article (commit a0c2eb50e7ee, "COI: oldest version available, 2024-05-01"). Splitting that text into
articles missed six headings, and each of those articles stayed inside the file of the article before it:

    243I   in art-243-h.md    a heading line the split did not read (the letter I)
    243O   in art-243-n.md    the same (the letter O)
    243ZI  in art-243-zh.md   mid-line, its number spaced out by the PDF's text layer ("2 4 3 ZI .")
    243ZO  in art-243-zn.md   a heading line (the letter O)
    371B   in art-371-a.md    mid-line, after the last sentence of article 371A
    371-I  in art-371-h.md    mid-line, printed "371-I"

This script cuts each file at that heading: the text before it stays in the article's own file, and the text from the
heading to the end of the file becomes the new article's file (art-243-i.md, art-243-o.md, art-243-zi.md,
art-243-zo.md, art-371-b.md, art-371-i.md), headed "# Art. <number>" as the others are. A cut inside a line splits the
line there. No word is changed, added or left out, except that "2 4 3 ZI ." is written "243ZI.", as the print has it.

It commits the twelve files as one correction (Kind: correction, Corrects: constitution 2024-05-01.., read by
tools/on.py), authored by Lexifina at noon IST on the version's day and committed by Lexifina now (or at --date), and
then a documentation commit with the rows for the six articles in constitution/README.md and this script. With
--dry-run it prints what it would do. A second run finds nothing to split and stops.
"""
import argparse, datetime as dt, os, re, subprocess, sys

ACT, FOLDER, DAY = 'constitution', 'constitution', '2024-05-01'
AUTHOR = ('Lexifina', 'india-law@lexifina.com')
SUPERSEDES = 'a0c2eb50e7ee6c2a14fe24e39eec197c76d3b045'
# parent file, the heading as the text holds it, the new article's number, its file, the heading it is written with
SPLITS = [
    ('art-243-h', '243I. Constitution of Finance Commission', '243I', 'art-243-i', '243I.'),
    ('art-243-n', '243O. Bar to interference by courts', '243O', 'art-243-o', '243O.'),
    ('art-243-zh', '2 4 3 ZI . Incorporation of co-operative societies', '243ZI', 'art-243-zi', '243ZI.'),
    ('art-243-zn', '243ZO. Right of a member to get information', '243ZO', 'art-243-zo', '243ZO.'),
    ('art-371-a', '371B. Special provision with respect to the State of Assam', '371B', 'art-371-b', '371B.'),
    ('art-371-h', '371-I. Special provision with respect to the State of Goa', '371-I', 'art-371-i', '371-I.'),
]
NOTE = ('Checked on 10 December 2026 against the Constitution of India as on 1 May 2026 (Legislative Department, '
        'sha256 4c8e93689ec245e26db08e22b5ff3ad645c98736f0e5b7c8b6638acd7861f85b): its Preamble and articles read as '
        'the 2024 text does, apart from footnote marks, the heading "Saving of Certain Laws" before article 31, and '
        'one slip of the print (article 320(3) loses the words "Commission, as the case may be, shall be consulted--" '
        'at a page break). No amendment came into force between the two editions, so the version in force from '
        '2024-05-01 is also the text of 1 May 2026.')
REASON = 'six articles filed inside the preceding article\'s file: the text split did not read their headings'


def git(repo, *args, inp=None, env=None):
    r = subprocess.run(['git', '-c', 'core.quotePath=false', *args], cwd=repo, input=inp, capture_output=True,
                       env={**os.environ, **(env or {})})
    if r.returncode:
        sys.exit(f'git {" ".join(args[:2])}: {r.stderr.decode("utf-8", "replace").strip()}')
    return r.stdout.decode('utf-8')


def split(text: str, anchor: str, number: str, heading: str) -> tuple[str, str]:
    """(the parent's text, the new article's text)."""
    if text.count(anchor) != 1:
        sys.exit(f'{anchor[:30]!r}: found {text.count(anchor)} times')
    i = text.index(anchor)
    before, after = text[:i], text[i:]
    if before and not before.endswith('\n'):
        if not before.endswith(' '):
            sys.exit(f'{anchor[:30]!r}: not at a word boundary')
        before = before.rstrip(' ') + '\n'
    if anchor.startswith('2 4 3 ZI .'):
        rest = heading + after[len('2 4 3 ZI .'):]
    else:
        rest = after
    return before, f'# Art. {number}\n' + (rest if rest.endswith('\n') else rest + '\n')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--repo', required=True)
    ap.add_argument('--date', help='committer time (ISO, UTC); default now')
    ap.add_argument('--dry-run', action='store_true')
    a = ap.parse_args()
    repo = a.repo
    base = git(repo, 'rev-parse', 'HEAD').strip()
    have = set(git(repo, 'ls-tree', '--name-only', base, f'{FOLDER}/').split())
    if any(f'{FOLDER}/{new}.md' in have for _, _, _, new, _ in SPLITS):
        sys.exit('already split: nothing to do')
    files, labels = {}, {}
    for parent, anchor, number, new, heading in SPLITS:
        text = git(repo, 'show', f'{base}:{FOLDER}/{parent}.md')
        own, art = split(text, anchor, number, heading)
        files[f'{FOLDER}/{parent}.md'] = own
        files[f'{FOLDER}/{new}.md'] = art
        labels[new] = f'Art. {number}'
        # Every word of the parent is in the two files (243ZI's number aside).
        joined = (own.rstrip('\n') + ' ' + art.split('\n', 1)[1]).replace('243ZI.', '2 4 3 ZI .')
        if joined.split() != text.split():
            sys.exit(f'{parent}: the split changes the words')
    lines = [f'Correction: COI, version in force from {DAY}', '',
             *wrap('The Constitution of India as on 1 May 2024: six articles stood inside the file of the article '
                   'before them, because the text split did not read their headings: 243I (in art-243-h.md), 243O '
                   '(art-243-n.md), 243ZI (art-243-zh.md), 243ZO (art-243-zn.md), 371B (art-371-a.md) and 371-I '
                   '(art-371-h.md). Each now has its own file; the article\'s own file keeps its text. No word is '
                   'changed, added or left out; the number of article 243ZI, which the text layer of the PDF spaces '
                   'out as "2 4 3 ZI .", is written as printed.'), '',
             *wrap('The history is not re-sorted: a0c2eb50e7ee keeps its text as first published, and readers apply '
                   'this commit to the days in its Corrects range (tools/on.py). tools/constitution/split_articles.py '
                   'recreates it.'), '',
             'Kind: correction', f'In-force: {DAY}', f'Corrects: {ACT} {DAY}..', f'Supersedes: {SUPERSEDES}',
             f'Reason: {REASON}', f'Act-path: {FOLDER}', *[f'Files: {p}' for p in sorted(files)]]
    msg = '\n'.join(lines) + '\n'
    readme = git(repo, 'show', f'{base}:{FOLDER}/README.md')
    rows = readme.rstrip('\n').split('\n')
    head = next(i for i, l in enumerate(rows) if l.startswith('| --- |'))
    table = {re.search(r'\[([^\]]+)\.md\]', l).group(1): l for l in rows[head + 1:] if l.startswith('| ')}
    tail = [l for l in rows[head + 1:] if not l.startswith('| ')]
    for new, label in labels.items():
        table[new] = f'| {label} | [{new}.md]({new}.md) | 0 |  |'
    readme2 = '\n'.join(rows[:head + 1] + [table[k] for k in sorted(table)] + tail) + '\n'
    if a.dry_run:
        print(msg)
        for p in sorted(files):
            print(p, len(files[p]), repr(files[p][:70]))
        print('README rows', len(table))
        return
    # Trees are edited directly (git mktree): the repository holds too many files for a whole-tree index.
    def put(tree: str, parts: list[str], blob: str) -> str:
        rows = {}
        for line in git(repo, 'ls-tree', '-z', tree).split('\0'):
            if line:
                meta, name = line.split('\t', 1)
                rows[name] = meta
        if len(parts) == 1:
            rows[parts[0]] = f'100644 blob {blob}'
        else:
            sub = rows.get(parts[0])
            if sub and sub.split()[1] != 'tree':
                sys.exit(f'{parts[0]} is not a folder')
            empty = git(repo, 'mktree', inp=b'').strip()
            rows[parts[0]] = f'040000 tree {put(sub.split()[2] if sub else empty, parts[1:], blob)}'
        body = ''.join(f'{meta}\t{name}\0' for name, meta in sorted(rows.items()))
        return git(repo, 'mktree', '-z', inp=body.encode('utf-8')).strip()

    def count(tree: str, folder: str) -> int:
        return len(git(repo, 'ls-tree', '-r', '--name-only', tree, '--', folder).splitlines())

    now = dt.datetime.fromisoformat(a.date.replace('Z', '+00:00')) if a.date else dt.datetime.now(dt.timezone.utc)
    ct = max(int(now.timestamp()), int(git(repo, 'log', '-1', '--format=%ct', base)) + 1)

    def commit(paths: dict, message: str, author_date: str, parent: str, when: int) -> str:
        tree = git(repo, 'rev-parse', f'{parent}^{{tree}}').strip()
        for path, t in sorted(paths.items()):
            oid = git(repo, 'hash-object', '-w', '--stdin', inp=t.encode('utf-8')).strip()
            tree = put(tree, path.split('/'), oid)
        e = {'GIT_AUTHOR_NAME': AUTHOR[0], 'GIT_AUTHOR_EMAIL': AUTHOR[1], 'GIT_AUTHOR_DATE': author_date,
             'GIT_COMMITTER_NAME': AUTHOR[0], 'GIT_COMMITTER_EMAIL': AUTHOR[1], 'GIT_COMMITTER_DATE': f'{when} +0000'}
        return git(repo, 'commit-tree', tree, '-p', parent, '-F', '-', inp=message.encode('utf-8'), env=e).strip()

    top0 = git(repo, 'ls-tree', base)
    n0c, n0t = count(base, FOLDER), count(base, 'tools')
    c1 = commit(files, msg, f'{DAY}T12:00:00+05:30', base, ct)
    with open(__file__, encoding='utf-8') as fh:
        me = fh.read()
    note = NOTE
    docs = {f'{FOLDER}/README.md': add_note(readme2, note), 'tools/constitution/split_articles.py': me}
    dmsg = ('Constitution: README rows for articles 243I, 243O, 243ZI, 243ZO, 371B and 371-I\n\n'
            + '\n'.join(wrap('The six articles the correction before this one gave their own files are listed in '
                             'constitution/README.md; tools/constitution/split_articles.py makes that correction. '
                             + note)) + '\n\nKind: documentation\n')
    c2 = commit(docs, dmsg, f'{ct + 1} +0000', c1, ct + 1)
    # Only constitution/ and tools/ changed, by the files named: 6 new articles and this script.
    changed = git(repo, 'diff-tree', '-r', '--name-status', base, c2).split('\n')
    changed = [l for l in changed if l]
    if count(c2, FOLDER) != n0c + 6 or count(c2, 'tools') != n0t + 1 or len(changed) != 14 \
            or any(l.split('\t')[0] == 'D' for l in changed) \
            or [l.split('\t')[1] for l in git(repo, 'ls-tree', c2).splitlines()] != \
               [l.split('\t')[1] for l in top0.splitlines()]:
        sys.exit(f'unexpected tree: {len(changed)} changes, {count(c2, FOLDER)} in {FOLDER}')
    git(repo, 'update-ref', 'refs/heads/main', c2, base)
    print('main', c2[:12], 'over', base[:12])


def add_note(readme: str, note: str) -> str:
    rows = readme.split('\n')
    i = next(i for i, l in enumerate(rows) if l.startswith('| Provision'))
    return '\n'.join(rows[:i] + wrap(note) + [''] + rows[i:])


def wrap(text: str, width: int = 100) -> list[str]:
    out, cur = [], ''
    for w in text.split():
        if cur and len(cur) + 1 + len(w) > width:
            out.append(cur)
            cur = w
        else:
            cur = f'{cur} {w}' if cur else w
    return out + ([cur] if cur else [])


if __name__ == '__main__':
    main()
