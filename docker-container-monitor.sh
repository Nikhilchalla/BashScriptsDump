#!/bin/bash

# Monitor running docker containers — health, memory, restarts

ALERT_RESTART_THRESHOLD=5
ALERT_MEM_THRESHOLD=80
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

echo "Docker Container Monitor — $TIMESTAMP"
echo "======================================="

# Check if docker is running
if ! systemctl is-active --quiet docker; then
    echo "Docker is NOT running. Exiting."
    exit 1
fi

# Get all running container names
mapfile -t containers < <(docker ps --format "{{.Names}}")

if [[ ${#containers[@]} -eq 0 ]]; then
    echo "No containers currently running."
    exit 0
fi

for container in "${containers[@]}"; do
    echo -e "\n### Container: $container ###"

    # Status
    status=$(docker inspect --format "{{.State.Status}}" "$container")
    echo "Status: $status"

    # Restart count
    restarts=$(docker inspect --format "{{.RestartCount}}" "$container")
    echo "Restarts: $restarts"
    if [[ "$restarts" -ge "$ALERT_RESTART_THRESHOLD" ]]; then
        echo "ALERT: High restart count — possible crash loop!"
    fi

    # Memory usage %
    mem=$(docker stats "$container" --no-stream --format "{{.MemPerc}}" | tr -d '%')
    echo "Memory Usage: $mem%"
    if [[ "${mem%.*}" -ge "$ALERT_MEM_THRESHOLD" ]]; then
        echo "ALERT: Memory usage is above ${ALERT_MEM_THRESHOLD}%"
    fi

done