#!/bin/bash

# Configurable warning thresholds (percentage or process count)
CPU_THRESHOLD=${CPU_THRESHOLD:-80}
MEMORY_THRESHOLD=${MEMORY_THRESHOLD:-80}
DISK_THRESHOLD=${DISK_THRESHOLD:-80}
PROCESS_THRESHOLD=${PROCESS_THRESHOLD:-200}

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_FILE="$SCRIPT_DIR/health-monitor.log"

# Read CPU counters, wait one second, then calculate CPU usage.
read -r _ user1 nice1 system1 idle1 iowait1 irq1 softirq1 steal1 _ < /proc/stat
idle_before=$((idle1 + iowait1))
total_before=$((user1 + nice1 + system1 + idle1 + iowait1 + irq1 + softirq1 + steal1))

sleep 1

read -r _ user2 nice2 system2 idle2 iowait2 irq2 softirq2 steal2 _ < /proc/stat
idle_after=$((idle2 + iowait2))
total_after=$((user2 + nice2 + system2 + idle2 + iowait2 + irq2 + softirq2 + steal2))

cpu_usage=$(awk -v t1="$total_before" -v t2="$total_after" \
  -v i1="$idle_before" -v i2="$idle_after" \
  'BEGIN { if (t2 == t1) print 0; else printf "%.0f", (1-(i2-i1)/(t2-t1))*100 }')

memory_usage=$(free -b | awk '/^Mem:/ {printf "%.0f", ($3/$2)*100}')
disk_usage=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')
process_count=$(ps -e --no-headers | wc -l)

{
    echo "=========================================="
    echo "System Health Report: $(date '+%Y-%m-%d %H:%M:%S')"
    echo "CPU Usage:     ${cpu_usage}%"
    echo "Memory Usage:  ${memory_usage}%"
    echo "Disk Usage (/): ${disk_usage}%"
    echo "Running Processes: $process_count"
    echo "------------------------------------------"

    alert=0

    if (( cpu_usage > CPU_THRESHOLD )); then
        echo "WARNING: CPU usage exceeds ${CPU_THRESHOLD}%"
        alert=1
    fi

    if (( memory_usage > MEMORY_THRESHOLD )); then
        echo "WARNING: Memory usage exceeds ${MEMORY_THRESHOLD}%"
        alert=1
    fi

    if (( disk_usage > DISK_THRESHOLD )); then
        echo "WARNING: Disk usage exceeds ${DISK_THRESHOLD}%"
        alert=1
    fi

    if (( process_count > PROCESS_THRESHOLD )); then
        echo "WARNING: Process count exceeds $PROCESS_THRESHOLD"
        alert=1
    fi

    if (( alert == 0 )); then
        echo "STATUS: All monitored metrics are within configured thresholds."
    fi

    echo "=========================================="
} | tee -a "$LOG_FILE"
