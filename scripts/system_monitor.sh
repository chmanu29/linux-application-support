#!/bin/bash

REPORT="reports/system_report.txt"

echo "===== SYSTEM HEALTH REPORT =====" > "$REPORT"
echo "Date: $(date)" >> "$REPORT"
echo "Hostname: $(hostname)" >> "$REPORT"

echo "" >> "$REPORT"
echo "===== UPTIME =====" >> "$REPORT"
uptime >> "$REPORT"

echo "" >> "$REPORT"
echo "===== MEMORY USAGE =====" >> "$REPORT"
free -h >> "$REPORT"

echo "" >> "$REPORT"
echo "===== DISK USAGE =====" >> "$REPORT"
df -h >> "$REPORT"

echo "System report generated successfully!"
