
#!/usr/bin/env bash
set -euo pipefail

input_file="${INPUT_HTML:-SOCR Data PD BiomedBigMetadata - SOCR.html}"
output_file="${OUTPUT_CSV:-SOCR_PD_BiomedBigMetadata.csv}"

python3 - "$input_file" "$output_file" <<'PY'
import argparse
import csv
import re
from html.parser import HTMLParser


class TableParser(HTMLParser):

    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.stack = []
        self.tables = []

    def handle_starttag(self, tag, attrs):

        if tag == "table":
            classes = dict(attrs).get("class", "").split()

            self.stack.append({
                "is_wikitable": "wikitable" in classes,
                "rows": [],
                "row": None,
                "cell": None,
            })
            return

        if not self.stack:
            return

        table = next(reversed(self.stack))

        if not table["is_wikitable"]:
            return

        if tag == "tr":
            table["row"] = []

        elif tag in ("td", "th"):
            table["cell"] = []

        elif tag == "br" and table["cell"] is not None:
            table["cell"].append(" ")

    def handle_data(self, data):

        if self.stack:
            table = next(reversed(self.stack))

            if table["is_wikitable"] and table["cell"] is not None:
                table["cell"].append(data)

    def handle_endtag(self, tag):

        if not self.stack:
            return

        if tag == "table":
            finished = self.stack.pop()

            if finished["is_wikitable"]:
                self.tables.append(finished["rows"])

            return

        table = next(reversed(self.stack))

        if not table["is_wikitable"]:
            return

        if tag in ("td", "th") and table["cell"] is not None:

            value = re.sub(
                r"\s+", " ",
                "".join(table["cell"])
            ).strip()

            if table["row"] is not None:
                table["row"].append(value)

            table["cell"] = None

        elif tag == "tr" and table["row"] is not None:

            if table["row"]:
                table["rows"].append(table["row"])

            table["row"] = None

    def handle_startendtag(self, tag, attrs):
        self.handle_starttag(tag, attrs)
        self.handle_endtag(tag)


cli = argparse.ArgumentParser()
cli.add_argument("input_file")
cli.add_argument("output_file")
args = cli.parse_args()

parser = TableParser()

with open(args.input_file, errors="replace") as source:
    parser.feed(source.read())


header = None
data_source_rows = []

for rows in parser.tables:

    if not rows:
        continue

    candidate_header, *candidate_data = rows

    if (
        "Cases" in candidate_header
        and "L_caudate_ComputeArea" in candidate_header
        and "Time" in candidate_header
    ):
        header = candidate_header
        data_source_rows = candidate_data
        break


if header is None:
    raise SystemExit(
        "Could not find the SOCR Data Table. "
        "Check that the original HTML was saved completely."
    )


data_rows = []

for row in data_source_rows:

    if not row or row == header:
        continue

    if len(row) != len(header):
        raise SystemExit(
            "A table row has a different number of cells than "
            "the header. The HTML may be truncated or edited."
        )

    data_rows.append(row)


with open(args.output_file, "w", newline="") as target:

    writer = csv.writer(target)

    writer.writerow(header)
    writer.writerows(data_rows)


print(f"CSV created: {args.output_file}")

PY

