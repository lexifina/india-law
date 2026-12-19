"""Replay the banking cross-reference audit and screen the named legacy titles."""

import argparse
from pathlib import Path
import re

from scan_legacy_company_references import COMPANY_TITLES
from scan_sector_land_acquisition import scan


BANKING_LEGACY_TITLES = re.compile(
    COMPANY_TITLES.pattern
    + r"|\bBankers[’'‘]?\s+Books\s+Evidence\s+Act(?:\s*[,.-])?\s*(?:of\s+)?1891\b"
    + r"|\b(?:Indian\s+)?Limitation\s+Act(?:\s*[,.-])?\s*(?:of\s+)?1908\b",
    re.I,
)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for parameter in ("corpus", "shared", "catalogue", "documents", "data", "output"):
        parser.add_argument(parameter, type=Path)
    scan(**vars(parser.parse_args()), pattern=BANKING_LEGACY_TITLES)
