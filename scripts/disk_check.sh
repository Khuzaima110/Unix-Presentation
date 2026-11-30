#!/bin/bash

THRESHOLD=80
LOG_FILE="/var/lib/rockywatch/reports/disk-usage.log"

{
    echo "RockyWatch Disk Usage Report"
    echo "Date: $(date)"
    echo "-----------------------------"

    df -h --output=source,pcent,target -x tmpfs -x devtmpfs -x iso9660 |
    tail -n +2 |
    while read -r filesystem usage mountpoint; do

        usage_number=${usage%\%}

        if [ "$usage_number" -ge "$THRESHOLD" ]; then
            echo "WARNING: $mountpoint is at $usage"
        else
            echo "OK: $mountpoint is at $usage"
        fi

    done

    echo ""
} >> "$LOG_FILE"

cat "$LOG_FILE"
