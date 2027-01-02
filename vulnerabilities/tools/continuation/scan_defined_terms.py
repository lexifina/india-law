"""Scan explicit short defined terms in section files against the named Central Act's definition list."""

import argparse, json, re
from pathlib import Path
from collections import Counter, defaultdict
from scan_repeal_extension import norm, saved

# Use a common right-hand citation and inspect the local wording on its left.
CITE = re.compile(
    r"""\bclause\s*\(([a-z0-9]{1,5})\)\s+of\s+(?:sub[- ]section\s*\(1\)\s+of\s+)?section\s+(\d+[a-z]{0,3})\s+of\s+(?:the\s+)?([a-z][a-z (),'-]{1,155}?(?:Act|Code))\s*,?\s*((?:18|19|20)\d\d)""",
    re.I,
)
EXPRESSION = re.compile(
    r"""(?:["“‘'](?P<quoted>[a-z][a-z '’-]{0,55})["”’']\s+(?:shall (?:have|bear)|has|have|bears) (?:the )?(?:same )?meaning(?: as)? (?:assigned|given) to it|(?P<term>[a-z][a-z '’-]{0,60}?)\s+(?:as\s+defined|referred\s+to|within\s+the\s+meaning|as\s+specified))\s+(?:in|of|under)\s*$""",
    re.I,
)
LABEL = re.compile(
    r"""(?:^|[;:.\n—–])\s*(?:[0-9]+\s*\[\s*)?\(([a-z0-9]{1,5})\)\s*[\[\s]*(?:the\s+(?:expression|word)\s+)?["“‘]([^"”’\n]{2,65})["”’]""",
    re.I | re.M,
)


def equivalent_ending(term, defined):
    return term.endswith(defined) or term.endswith(defined + "s")


def scan(root, out):
    out.mkdir(parents=True, exist_ok=True)
    titles = defaultdict(list)
    for f in root.glob("central/acts/*/README.md"):
        title = f.open().readline().strip("# \n")
        m = re.match(
            r"(?:The\s+)?(.+?\b(?:Act|Code))\s*,?\s*((?:18|19|20)\d{2})\b", title, re.I
        )
        if m:
            titles[norm(m[1] + " " + m[2])].append(f.parent)
    labels = {}
    flags = []
    n = Counter()
    for glob in ("central/acts/*/sec-*.md", "states/*/acts/*/sec-*.md"):
        for f in sorted(root.glob(glob)):
            n["files"] += 1
            body = " ".join(
                f.read_text().partition("Notes in the official text:")[0].split()
            )
            for m in CITE.finditer(body):
                clause, sec, title, year = m.groups()
                left = body[max(m.start() - 135, 0) : m.start()]
                named = EXPRESSION.search(left)
                if named is None:
                    continue
                expr = named["quoted"] or named["term"]
                n["direct_citations"] += 1
                ds = titles[norm(title + " " + year)]
                if len(ds) != 1:
                    continue
                n["parent_resolved"] += 1
                number, suffix = re.fullmatch(r"(\d+)([a-z]*)", sec.lower()).groups()
                stem = "sec-" + number.zfill(3)
                if suffix:
                    stem += "-" + suffix
                target = ds[0] / (stem + ".md")
                if not target.is_file():
                    continue
                if target not in labels:
                    labels[target] = {
                        a.lower(): norm(b)
                        for a, b in LABEL.findall(
                            target.read_text().partition("Notes in the official text:")[
                                0
                            ]
                        )
                    }
                d = labels[target]
                if clause.lower() not in d:
                    continue
                n["target_label_extracted"] += 1
                x = norm(expr)
                candidates = [(c, t) for c, t in d.items() if equivalent_ending(x, t)]
                correct = [
                    c
                    for c, t in candidates
                    if len(t) == max((len(v) for _, v in candidates), default=0)
                ]
                if correct and clause.lower() not in correct and f != target:
                    flags.append(
                        (
                            str(f.relative_to(root)),
                            expr,
                            clause,
                            d[clause.lower()],
                            "/".join(correct),
                            str(target.relative_to(root)),
                            named[0] + m[0],
                        )
                    )
    saved(
        out / "defined_term_flags.csv",
        [
            "source",
            "expression",
            "cited_clause",
            "definition_at_cited_clause",
            "matching_clause",
            "target",
            "citation",
        ],
        flags,
    )
    n["flags"] = len(flags)
    (out / "defined_term_scope.json").write_text(json.dumps(dict(n), indent=2) + "\n")


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("root", type=Path)
    p.add_argument("out", type=Path)
    a = p.parse_args()
    scan(a.root, a.out)
