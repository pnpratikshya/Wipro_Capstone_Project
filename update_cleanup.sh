#!/bin/bash
LOGFILE="/home/$USER/system_maintenance.log"

# Function to log and display output
log_and_display() {
    echo "$1" | tee -a "$LOGFILE"
}

# System Update and Cleanup Script

echo "Updating system..."
sudo apt update && sudo apt upgrade -y

echo "Cleaning unnecessary files..."
sudo apt autoremove -y && sudo apt autoclean

echo "System update and cleanup completed successfully!"
