#!/bin/bash

THRESHOLD=80

echo "===== DISK MONITORING REPORT ====="

df -h | awk 'NR>1 {print $5, $6}' | while read usage mount
do
    usage=${usage%\%}

    echo "Mount: $mount"
    echo "Disk Usage: $usage%"

    if [ "$usage" -ge "$THRESHOLD" ]; then
        echo "WARNING: Disk usage is above threshold!"
    else
        echo "STATUS: Disk usage is normal."
    fi

    echo "-------------------------"
done
