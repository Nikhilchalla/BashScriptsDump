#!/bin/bash

# Check if users exist on the system

USERS=("root" "john" "deploy" "admin" "yourname")

echo "User Account Check"
echo "=================="

for user in "${USERS[@]}"; do
    if id "$user" &>/dev/null; then
        echo "$user — EXISTS (UID: $(id -u "$user"))"
    else
        echo "$user — NOT FOUND"
    fi
done