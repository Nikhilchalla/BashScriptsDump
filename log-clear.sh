#!/bin/bash

# Delete log files older than N days

LOG_DIR="/var/log/myapp"
DAYS_OLD=7
EXTENSIONS=("*.log" "*.out" "*.err")

echo "Log Cleanup — Files older than $DAYS_OLD days"
echo "==============================================="

for ext in "${EXTENSIONS[@]}"; do
    echo -e "\nSearching for $ext files..."
    
    mapfile -t old_files < <(find "$LOG_DIR" -name "$ext" -mtime +"$DAYS_OLD")

    if [[ ${#old_files[@]} -eq 0 ]]; then
        echo "No old $ext files found."
    else
        for file in "${old_files[@]}"; do
            echo "Deleting: $file"
            rm -f "$file"
        done
        echo "Deleted ${#old_files[@]} $ext file(s)."
    fi
done