#!/bin/bash

DATE=$(date +%F)
TIME=$(date +%T)

REPORT_FILE="logs/analysis_report.txt"

mkdir -p logs

read -p "Enter a log file path: " LOG_FILE_PATH

if [ ! -f "$LOG_FILE_PATH" ]; then
	echo "Error: File does not exist"
	exit 1

elif [ ! -s "$LOG_FILE_PATH" ]; then
	echo "Error: File is empty"
	exit 1

elif [ ! -r "$LOG_FILE_PATH" ]; then
	echo "Error: File cannot be read"
	exit 1

else
	echo "The file exists."
	echo "LOG ANALYSIS REPORT" > "$REPORT_FILE"
	echo "Date: $DATE" >> "$REPORT_FILE"
	echo "Time: $TIME" >> "$REPORT_FILE"
	echo "Log file analyzed: $LOG_FILE_PATH" >> "$REPORT_FILE"

	ERROR_COUNT=$(grep "ERROR" "$LOG_FILE_PATH" | wc -l)
	echo "Total errors: $ERROR_COUNT." >> "$REPORT_FILE"

	WARNING_COUNT=$(grep "WARNING" "$LOG_FILE_PATH" | wc -l)
	echo "Total warnings: $WARNING_COUNT." >> "$REPORT_FILE"

	INFO_COUNT=$(grep "INFO" "$LOG_FILE_PATH" | wc -l)
	echo "Total info messages: $INFO_COUNT." >> "$REPORT_FILE"

	echo "Most frequent errors:" >> "$REPORT_FILE"
	grep "ERROR" "$LOG_FILE_PATH" | sort | uniq -c >> "$REPORT_FILE"
	echo "Analysis completed succesfully." >>  "$REPORT_FILE"
	echo "Analysis completed. Report saved to $REPORT_FILE"
fi

