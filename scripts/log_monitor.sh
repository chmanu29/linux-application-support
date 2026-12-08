#!/bin/bash

LOG_FILE="logs/application.log"
REPORT="reports/log_monitor_report.txt"

echo "===== LOG MONITORING REPORT =====" > "$REPORT"
echo "Date: $(date)" >> "$REPORT"

echo "" >> "$REPORT"
echo "===== ERROR COUNT =====" >> "$REPORT"
grep -c "ERROR" "$LOG_FILE" >> "$REPORT"

echo "" >> "$REPORT"
echo "===== WARNING COUNT =====" >> "$REPORT"
grep -c "WARNING" "$LOG_FILE" >> "$REPORT"

echo "" >> "$REPORT"
echo "===== ERROR DETAILS =====" >> "$REPORT"
grep "ERROR" "$LOG_FILE" >> "$REPORT"

echo "" >> "$REPORT"
echo "===== WARNING DETAILS =====" >> "$REPORT"
grep "WARNING" "$LOG_FILE" >> "$REPORT"

echo "Log monitoring completed!"
