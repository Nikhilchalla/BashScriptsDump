#!/bin/bash

# Simulate a basic deployment pipeline

APP_DIR="/var/www/myapp"
BRANCH="main"
LOG_FILE="/var/log/deploy.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
STEPS=("git_pull" "run_tests" "restart_service")
FAILED_STEP=""

log() {
    echo "$1"
    echo "$TIMESTAMP — $1" >> "$LOG_FILE"
}

git_pull() {
    log "Pulling latest code from $BRANCH..."
    cd "$APP_DIR" || return 1
    git pull origin "$BRANCH"
}

run_tests() {
    log "Running tests..."
    # replace with your actual test command
    bash test.sh
}

restart_service() {
    log "Restarting application service..."
    systemctl restart myapp
    systemctl is-active --quiet myapp && log "Service restarted successfully."
}

# --- Run pipeline step by step ---
log "Deployment Started"
echo "===================="

for step in "${STEPS[@]}"; do
    log "Running step: $step"
    if ! $step; then                     # calls the function by name
        FAILED_STEP="$step"
        log "FAILED at step: $FAILED_STEP — Deployment aborted."
        exit 1
    fi
    log "Step $step — DONE"
done

log "Deployment Completed Successfully"