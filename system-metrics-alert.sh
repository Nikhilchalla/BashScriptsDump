#!/bin/bash

# Collect CPU, Memory, Disk metrics and alert if thresholds breached

CPU_THRESHOLD=85
MEM_THRESHOLD=80
DISK_THRESHOLD=75
PARTITIONS=("/" "/var" "/home")
ALERTS=()
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

echo "System Metrics Report — $TIMESTAMP"
echo "====================================="

# --- CPU Usage ---
cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | tr -d '%us,')
echo -e "\nCPU Usage: $cpu_usage%"
if [[ "${cpu_usage%.*}" -ge "$CPU_THRESHOLD" ]]; then
    echo "ALERT: CPU above ${CPU_THRESHOLD}%"
    ALERTS+=("CPU:${cpu_usage}%")
fi

# --- Memory Usage ---
mem_usage=$(free | awk 'NR==2 {printf "%.0f", $3/$2*100}')
echo "Memory Usage: $mem_usage%"
if [[ "$mem_usage" -ge "$MEM_THRESHOLD" ]]; then
    echo "ALERT: Memory above ${MEM_THRESHOLD}%"
    ALERTS+=("MEM:${mem_usage}%")
fi

# --- Disk Usage ---
echo -e "\nDisk Usage:"
for partition in "${PARTITIONS[@]}"; do
    disk_usage=$(df -h "$partition" | awk 'NR==2 {print $5}' | tr -d '%')
    echo "  $partition — $disk_usage%"
    if [[ "$disk_usage" -ge "$DISK_THRESHOLD" ]]; then
        echo "  ALERT: $partition above ${DISK_THRESHOLD}%"
        ALERTS+=("DISK($partition):${disk_usage}%")
    fi
done

# --- Final Alert Summary ---
echo -e "\n====== Alert Summary ======"
if [[ ${#ALERTS[@]} -eq 0 ]]; then
    echo "All systems healthy."
else
    echo "ALERTS TRIGGERED: ${#ALERTS[@]}"
    for alert in "${ALERTS[@]}"; do
        echo "  !! $alert"
    done
fi