#!/bin/bash

LOG_FILE="/var/log/syslog"

echo "Monitoring log file: $LOG_FILE"

if [ -f "$LOG_FILE" ]; then

    if grep -i "error" "$LOG_FILE"; then
        echo "WARNING: Errors detected!"
    else
        echo "No errors found."
    fi

else
    echo "Log file not found!"
fi

