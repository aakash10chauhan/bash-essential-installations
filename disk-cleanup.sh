#!/bin/bash

MOUNT="/var/log"
THRESHOLD=90

USAGE=$(df -P "$MOUNT" | awk 'NR==2 {gsub("%",""); print $5}')

if [ "$USAGE" -ge "$THRESHOLD" ]; then
    echo "Disk usage is ${USAGE}%. Starting log cleanup..."

    find "$MOUNT" -type f -name "*.log" -mtime +7 -delete

    echo "Log cleanup completed."

else
    echo "Disk usage is ${USAGE}%. No cleanup required."
fi



#find "$MOUNT" -type f -name "*.log" -mtime +7 -delete
