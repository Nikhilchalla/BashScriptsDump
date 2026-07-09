#!/bin/bash

# Check if critical services are running

SERVICES=("nginx" "mysql" "ssh" "cron")
FAILED=()

echo "Service Health Check — $(date '+%Y-%m-%d %H:%M:%S')"
echo "===================================================="

for service in "${SERVICES[@]}"; do
    if systemctl is-active --quiet "$service"; then
        echo "$service — RUNNING"
    else
        echo "$service — STOPPED"
        FAILED+=("$service")   # collect failed ones
    fi
done

echo -e "\n--- Summary ---"
if [[ ${#FAILED[@]} -eq 0 ]]; then
    echo "All services are running fine."
else
    echo "Failed services: ${FAILED[*]}"
fi