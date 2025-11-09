#!/bin/bash
LOGFILE="/home/$USER/system_maintenance.log"

# Function to log and display output
log_and_display() {
    echo "$1" | tee -a "$LOGFILE"
}

# Log Monitoring Script

LOGFILE="/var/log/syslog"
ALERTFILE="/home/$USER/log_alerts.txt"

grep -i "error\|warning\|fail" "$LOGFILE" > "$ALERTFILE"

if [ -s "$ALERTFILE" ]; then
    echo "Alerts found! Check $ALERTFILE for details."
else
    echo "No alerts found in logs."
fi
