#!/bin/sh
# Prepare the immutable inputs for run_history.py. Requires git, curl and Python 3.
set -eu
work=${1:?Pass a work directory}
mkdir -p "$work"
cd "$work"
url=https://github.com/lexifina/india-law.git
main=758a0a03fcbecc8579e061fd4681f2662a2c9506
central=0e58c76895bbc7044e5e0e957ff0032a38327c6e
ocr=f183586809b91005401094143bdbb53d8e955f3f
goa=656e507a9d9e9a7abab11d75a7551572250cbf0a
maharashtra=9ab432dfba9987a2322705c40e79b24e51599ad4
for repo in central archives corrections; do
    git init -q --bare "$repo.git"
done
git -C central.git fetch -q --no-tags "$url" "$central:refs/heads/central"
git -C archives.git fetch -q --no-tags --filter=tree:0 --depth=1100 "$url" \
    "$ocr:refs/heads/central-ocr" "$goa:refs/heads/goa" "$maharashtra:refs/heads/maharashtra"
curl --fail --silent --show-error --location "https://raw.githubusercontent.com/lexifina/india-law/$main/data/date-corrections.json" -o date-corrections.json
python3 - "$url" <<'PY'
import json, subprocess, sys
from pathlib import Path
records = json.loads(Path('date-corrections.json').read_text())['corrections']
refs = [f"{r['misdated']}:refs/heads/original-{n}" for n, r in enumerate(records)]
subprocess.run(['git', '-C', 'corrections.git', 'fetch', '-q', '--no-tags', '--filter=tree:0', '--depth=1', sys.argv[1], *refs], check=True)
PY
