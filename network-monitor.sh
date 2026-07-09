#!/bin/bash

# Monitor connectivity to critical hosts/services

HOSTS=("8.8.8.8" "github.com" "google.com" "your-server.com")
PORTS=("443" "80" "22")
FAILED_HOSTS=()
LOG_FILE="/var/log/network_monitor.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

echo "Network Connectivity Check — $TIMESTAMP"
echo "========================================="

# --- Ping Check ---
echo -e "\n### Ping Check ###"
for host in "${HOSTS[@]}"; do
    if ping -c 2 -W 2 "$host" &>/dev/null; then
        echo "$host — REACHABLE"
    else
        echo "$host — UNREACHABLE"
        FAILED_HOSTS+=("$host")
    fi
done

# --- Port Check ---
echo -e "\n### Port Check ###"
for port in "${PORTS[@]}"; do
    if nc -zw3 "google.com" "$port" &>/dev/null; then
        echo "Port $port — OPEN"
    else
        echo "Port $port — CLOSED"
    fi
done

# --- Summary & Logging ---
echo -e "\n### Summary ###"
if [[ ${#FAILED_HOSTS[@]} -eq 0 ]]; then
    echo "All hosts reachable."
    echo "$TIMESTAMP — ALL OK" >> "$LOG_FILE"
else
    echo "Unreachable hosts: ${FAILED_HOSTS[*]}"
    echo "$TIMESTAMP — FAILED: ${FAILED_HOSTS[*]}" >> "$LOG_FILE"
fi