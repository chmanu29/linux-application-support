#!/bin/bash

SERVICE="cron"

echo "===== SERVICE MONITORING ====="
echo "Checking service: $SERVICE"

if systemctl is-active --quiet "$SERVICE"
then
    echo "STATUS: $SERVICE is RUNNING"
else
    echo "WARNING: $SERVICE is NOT RUNNING"
fi
