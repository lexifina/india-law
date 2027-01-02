"""Extract paginated text from PDFs while preserving their printed columns."""

import argparse
from pathlib import Path

from pypdf import PdfReader


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdfs", nargs="+", type=Path)
    args = parser.parse_args()
    for path in args.pdfs:
        pdf = PdfReader(path)
        with path.with_suffix(".txt").open("w", encoding="utf-8", newline="\n") as target:
            for number, page in enumerate(pdf.pages, 1):
                target.write(f"--- PDF {number} ---\n")
                target.write(page.extract_text(extraction_mode="layout", layout_mode_space_vertically=False))
                target.write("\n")
        print(f"{path.name}: {len(pdf.pages)} pages")


if __name__ == "__main__":
    main()
