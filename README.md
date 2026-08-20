# S&P 500 Company CSV Shell Script

A shell script that downloads the S&P 500 constituents CSV and outputs:

- Company Name
- Location
- Founded Year

The results are sorted by founding year.

## Source

https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv

## Requirements

- Bash
- curl
- Python 3

## Usage

Make the script executable:

```bash
chmod +x script.sh
```

Run:

```bash
./script.sh
```

## How It Works

1. Downloads the CSV using `curl`.
2. Parses the CSV using Python's built-in `csv` module.
3. Extracts:

- Security
- Headquarters Location
- Founded
4. Handles quoted fields containing commas.
5. Extracts a four-digit founding year for sorting.
6. Sorts companies by founding year.
7. Outputs the result as CSV.


## Notes

- `set -euo pipefail` and `curl -fsSL` are used so failures exit non-zero instead of producing bad output.
- Don't commit generated `output.csv` unless requested.
