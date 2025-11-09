#!/bin/bash
LOGFILE="/home/$USER/system_maintenance.log"

# Function to log and display output
log_and_display() {
    echo "$1" | tee -a "$LOGFILE"
}

while true; do
    log_and_display "===== System Maintenance Suite ====="
    log_and_display "1. Run Backup"
    log_and_display "2. Update & Cleanup"
    log_and_display "3. Monitor Logs"
    log_and_display "4. Exit"
    read -p "Choose an option [1-4]: " choice

    case $choice in
        1) bash ./backup.sh ;;
        2) bash ./update_cleanup.sh ;;
        3) bash ./log_monitor.sh ;;
        4) log_and_display "Exiting..."; exit 0 ;;
        *) log_and_display "Invalid choice! Please try again." ;;
    esac
    echo ""
done