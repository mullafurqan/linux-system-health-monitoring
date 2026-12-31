
#!/bin/bash

# Linux System Health Monitoring Script

CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80
PROCESS_THRESHOLD=200

LOG_FILE="/home/furqan_mulla/system_health.log"

# Create log file
touch "$LOG_FILE"

# Logging function
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

echo "======================================"
echo "       SYSTEM HEALTH MONITOR"
echo "======================================"

log_message "SYSTEM MONITORING STARTED"

# CPU Monitoring
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
CPU_USAGE=${CPU_USAGE%.*}

echo "CPU Usage: $CPU_USAGE%"
log_message "CPU Usage: $CPU_USAGE%"

if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
    log_message "ALERT: High CPU Usage!"
fi

# Memory Monitoring
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

echo "Memory Usage: $MEMORY_USAGE%"
log_message "Memory Usage: $MEMORY_USAGE%"

if [ "$MEMORY_USAGE" -gt "$MEMORY_THRESHOLD" ]; then
    log_message "ALERT: High Memory Usage!"
fi

# Disk Monitoring
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Disk Usage: $DISK_USAGE%"
log_message "Disk Usage: $DISK_USAGE%"

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    log_message "ALERT: High Disk Usage!"
fi

# Process Monitoring
PROCESS_COUNT=$(ps -e --no-headers | wc -l)

echo "Running Processes: $PROCESS_COUNT"
log_message "Running Processes: $PROCESS_COUNT"

if [ "$PROCESS_COUNT" -gt "$PROCESS_THRESHOLD" ]; then
    log_message "ALERT: High Process Count!"
fi

log_message "SYSTEM MONITORING COMPLETED"

echo "======================================"
echo "Monitoring Completed!"
echo "Log File: $LOG_FILE"
echo "======================================"

