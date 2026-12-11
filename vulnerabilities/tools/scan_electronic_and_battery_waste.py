"""Replay e-waste and battery source, inventory and product-code checks."""

import argparse
from collections import Counter
from pathlib import Path
import re

from scan_competition_procedure import check_anchors, collect_sources
from scan_delegated_rules import write_csv
from scan_public_service_delivery import index_units


PRODUCT_CODE = re.compile(r"\b(?:ITEW|CEEW|LSEEW|EETW|TLSEW|MDW|LIW)\d+\b")
II_C_HEADING = re.compile(r"\bSCHEDULE\s*[–-]\s*II C\b")


def index_product_codes(selected):
    principal = "e-waste-rules-2022.pdf"
    amendment = "e-waste-amendment-2023-07-24.pdf"
    main = [(page, selected[principal][page]) for page in range(30, 34)]
    page_ten_before, page_ten_after = II_C_HEADING.split(selected[amendment][10], maxsplit=1)
    earlier = [(9, selected[amendment][9]), (10, page_ten_before)]
    later = [(10, page_ten_after), *((page, selected[amendment][page]) for page in range(11, 14))]
    groups = (
        ("principal-I", principal, main, 106),
        ("amendment-II-B", amendment, earlier, 21),
        ("amendment-II-C", amendment, later, 85),
    )
    code_sets = []
    rows = []
    for group, document, pages, expected_count in groups:
        codes = [(code, page) for page, body in pages for code in PRODUCT_CODE.findall(body)]
        counts = Counter(code for code, _ in codes)
        if len(codes) != expected_count or any(count != 1 for count in counts.values()):
            raise ValueError(f"{group} does not have {expected_count} unique product codes")
        code_sets.append(set(counts))
        rows.extend((group, code, document, page) for code, page in codes)

    principal_codes, earlier_codes, later_codes = code_sets
    if earlier_codes & later_codes or earlier_codes | later_codes != principal_codes:
        raise ValueError("The amended product lists are not a disjoint partition of Schedule I")
    return rows


def scan(documents, data, output):
    selected, coverage = collect_sources(documents, data / "sources.csv")
    units = list(index_units(selected, data))
    anchors = list(check_anchors(selected, data / "source-checklist.csv"))
    products = index_product_codes(selected)

    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / "indexed-units.csv", ("group", "label", "document", "pdf_page"), units)
    write_csv(output / "checked-anchors.csv", ("finding", "document", "pdf_page", "label", "presence"), anchors)
    write_csv(output / "product-codes.csv", ("group", "code", "document", "pdf_page"), products)
    write_csv(output / "pdf-coverage.csv", ("document", "total_pages", "selected_pages", "selected_page_count",
              "pages_with_searchable_english"), coverage)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("documents", "data", "output"):
        parser.add_argument(name, type=Path)
    scan(**vars(parser.parse_args()))
