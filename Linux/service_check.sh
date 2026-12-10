#!/bin/bash

# Ask for service name
read -p "Enter service name: " service

# Check if service exists
if ! systemctl list-unit-files --type=service --all --no-legend \
    | awk '{print $1}' | grep -Fxq "${service}.service"; then
    echo "Service '$service' does not exist!"
    exit 1
fi

# Check service status
if systemctl is-active --quiet "$service"; then
    echo "Service '$service' is running successfully!"
else
    echo "Service '$service' is NOT running!"

    # Ask whether to restart
    read -p "Do you want to restart it? (yes/no): " choice

    if [ "$choice" = "yes" ]; then
        sudo systemctl restart "$service"

        # Verify restart
        if systemctl is-active --quiet "$service"; then
            echo "Service restarted successfully!"
        else
            echo "Failed to restart service!"
        fi
    else
        echo "Service was not restarted."
    fi
fi
