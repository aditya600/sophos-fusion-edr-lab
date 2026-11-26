#!/bin/bash

set -e

LOG_DIR="./lab_logs"
REPORT_FILE="$LOG_DIR/system_audit.log"

mkdir -p "$LOG_DIR"

echo "Starting Linux Lab Audit..." > "$REPORT_FILE"
date >> "$REPORT_FILE"

echo "--- System Kernel & OS ---" >> "$REPORT_FILE"
uname -a >> "$REPORT_FILE"
cat /etc/os-release >> "$REPORT_FILE" 2>/dev/null || true

echo "--- CPU & Memory Info ---" >> "$REPORT_FILE"
lscpu | grep "Model name" >> "$REPORT_FILE" 2>/dev/null || true
free -h >> "$REPORT_FILE"

echo "--- Disk Usage ---" >> "$REPORT_FILE"
df -h >> "$REPORT_FILE"

echo "--- Network Interfaces ---" >> "$REPORT_FILE"
ip addr show >> "$REPORT_FILE" 2>/dev/null || ifconfig >> "$REPORT_FILE"

echo "--- Active Processes ---" >> "$REPORT_FILE"
ps aux --sort=-%mem | head -n 15 >> "$REPORT_FILE"

echo "--- Environment Variables ---" >> "$REPORT_FILE"
printenv | sort >> "$REPORT_FILE"

chmod 640 "$REPORT_FILE"
echo "Audit complete. Report saved to $REPORT_FILE"
