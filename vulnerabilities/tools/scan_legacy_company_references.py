"""Replay source checks and screen titles of superseded Indian Companies Acts."""

import argparse
from pathlib import Path
import re

from scan_sector_land_acquisition import scan


COMPANY_TITLES = re.compile(
    r"\b(?:Indian\s+)?Companies\s+Act(?:\s*[,.-])?\s*(?:of\s+)?(?:1866|1882|1913|1956)\b",
    re.I,
)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ("corpus", "shared", "catalogue", "documents", "data", "output"):
        parser.add_argument(argument, type=Path)
    scan(**vars(parser.parse_args()), pattern=COMPANY_TITLES)
