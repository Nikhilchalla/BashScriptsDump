#!/bin/bash

# Check disk usage and warn if above threshold

THRESHOLD=80
PARTITIONS=("/" "/home" "/var")

echo "Disk Usage Report — $(date '+%Y-%m-%d %H:%M:%S')"
echo "============================================"

for partition in "${PARTITIONS[@]}"; do
    usage=$(df -h "$partition" | awk 'NR==2 {print $5}' | tr -d '%')
    echo -e "\nPartition: $partition"
    echo "Usage: $usage%"

    if [[ "$usage" -ge "$THRESHOLD" ]]; then
        echo "WARNING: Disk usage is above ${THRESHOLD}%"
    else
        echo "OK: Disk usage is normal"
    fi
done