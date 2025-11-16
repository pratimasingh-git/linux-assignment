#!/bin/bash
# ---------------------------------------------------------
# Script Name: monitor_system.sh
# Purpose: Logs CPU and Memory usage at regular intervals.
# Author: Pratima Singh
# Date: 16-11-2025
# ---------------------------------------------------------

# Log file location
LOG_FILE="/home/user/system_usage.log"

# Time interval (in seconds) between logs
INTERVAL=5

echo "Starting system monitoring..."
echo "Logging every $INTERVAL seconds to $LOG_FILE"
echo "-----------------------------------------------" >> "$LOG_FILE"

while true
do
    TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
    
    # Get CPU usage
    CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
    
    # Get Memory usage
    MEM_USAGE=$(free | grep Mem | awk '{print ($3/$2)*100}')

    # Write to log file
    echo "$TIMESTAMP | CPU: ${CPU_USAGE}% | Memory: ${MEM_USAGE}%" >> "$LOG_FILE"
    
    sleep $INTERVAL
done
