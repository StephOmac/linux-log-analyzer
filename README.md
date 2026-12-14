# Linux Log Analyzer

A simple Bash-based tool for analyzing Linux log files.

## Features

- Checks whether a log file exists.
- Checks whether a log file is empty.
- Checks whether a log file is readable.
- Counts ERROR messages.
- Counts WARNING messages.
- Counts INFO messages.
- Groups identical error entries.
- Generates an analysis report.

## Requirements

- Linux
- Bash
- grep
- sort
- uniq

## How to Run

1. Clone or download this repository.
2. Open the project directory.
3. Run:

   bash analyzer.sh

4. Enter the path to the log file when prompted.

Example:

   logs/sample.log

## Output

The script generates a report at:

logs/analysis_report.txt

## Project Structure

linux-log-analyzer/
├── analyzer.sh
├── README.md
└── logs/
    ├── sample.log
    └── empty.log

## Author

Stephen Omachonu
