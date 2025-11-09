#!/bin/bash
LOGFILE="/home/$USER/system_maintenance.log"

# Function to log and display output
log_and_display() {
    echo "$1" | tee -a "$LOGFILE"
}

# Automated Backup Script
SOURCE="/home/$USER/Documents"
DEST="/home/$USER/backup"
DATE=$(date +%Y-%m-%d)
FILENAME="backup_$DATE.tar.gz"

mkdir -p "$DEST"

if tar -czf "$DEST/$FILENAME" "$SOURCE" 2>/dev/null; then
    log_and_display "Backup successful: $DEST/$FILENAME"
else
    log_and_display "Backup failed!"
fi