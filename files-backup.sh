#!/bin/bash

# Backup specified directories into a timestamped archive

SOURCE_DIRS=("/etc" "/home" "/var/www")
BACKUP_DIR="/mnt/backups"
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
SUCCESS=()
FAILED=()

echo "Backup Started — $TIMESTAMP"
echo "============================="

for dir in "${SOURCE_DIRS[@]}"; do
    dir_name=$(basename "$dir")
    backup_file="$BACKUP_DIR/${dir_name}_$TIMESTAMP.tar.gz"

    echo -e "\nBacking up $dir -> $backup_file"

    if tar -czf "$backup_file" "$dir" 2>/dev/null; then
        size=$(du -sh "$backup_file" | cut -f1)
        echo "Done — Size: $size"
        SUCCESS+=("$dir")
    else
        echo "FAILED to backup $dir"
        FAILED+=("$dir")
    fi
done

echo -e "\n--- Backup Summary ---"
echo "Successful: ${#SUCCESS[@]} — ${SUCCESS[*]}"
echo "Failed:     ${#FAILED[@]} — ${FAILED[*]}"