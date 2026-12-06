#!/bin/bash

# Define variables
LOG_FILE="system_report.txt"
CURRENT_USER=$(whoami)
CURRENT_DATE=$(date)

# Print terminal header
echo "=========================================="
echo "         BASIC SYSTEM AUDIT TOOL          "
echo "=========================================="
echo "Running audit for user: $CURRENT_USER"
echo "Date and Time: $CURRENT_DATE"
echo "------------------------------------------"

# Write report header to log file
echo "SYSTEM AUDIT REPORT" > $LOG_FILE
echo "Generated on: $CURRENT_DATE" >> $LOG_FILE
echo "User: $CURRENT_USER" >> $LOG_FILE
echo "------------------------------------------" >> $LOG_FILE

# 1. Check system uptime
echo "Checking system uptime..."
echo "[UPTIME]" >> $LOG_FILE
uptime >> $LOG_FILE
echo "" >> $LOG_FILE

# 2. Check memory usage
echo "Checking free memory..."
echo "[MEMORY USAGE]" >> $LOG_FILE
free -h >> $LOG_FILE
echo "" >> $LOG_FILE

# 3. Simple check for log directory
echo "Checking log directory..."
if [ -d "/var/log" ]; then
    echo "Result: /var/log directory exists on this system." >> $LOG_FILE
else
    echo "Result: /var/log directory was not found." >> $LOG_FILE
fi

# Print terminal footer
echo "------------------------------------------"
echo "Audit complete!"
echo "Report saved to: $LOG_FILE"
echo "=========================================="
