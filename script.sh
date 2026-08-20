#!/usr/bin/env bash
set -euo pipefail

URL="https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv"

curl -fsSL "$URL" | python3 -c '
import sys
import csv
import re

reader = csv.DictReader(sys.stdin)
writer = csv.writer(sys.stdout)

writer.writerow(["Company Name", "Location", "Founded"])

def get_sort_year(year_str):
    match = re.search(r"\b(1\d{3}|20\d{2})\b", year_str)
    return int(match.group(1)) if match else 9999

rows = []

for row in reader:
    name = row.get("Security", "").strip()
    location = row.get("Headquarters Location", "").strip()
    founded = row.get("Founded", "").strip()

    rows.append(
        (get_sort_year(founded), name, location, founded)
    )

rows.sort(key=lambda x: (x[0], x[1]))

for _, name, location, founded in rows:
    writer.writerow([name, location, founded])
'