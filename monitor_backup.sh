#!/bin/bash
LOG_FILE="$HOME/Linux-Practice/logs/server-monitor.log"
echo "===================================="
echo "     LINUX SERVER MONITORING"
echo "===================================="

echo ""
echo "[1] SERVER INFORMATION"

echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Uptime: $(uptime -p)"

echo ""
echo "[2] MEMORY MONITORING"

TOTAL_MEM=$(free | awk '/Mem:/ {print $2}')
AVAILABLE_MEM=$(free | awk '/Mem:/ {print $7}')

USED_PERCENT=$(( (TOTAL_MEM - AVAILABLE_MEM) * 100 / TOTAL_MEM ))

echo "Memory Usage: $USED_PERCENT%"

if [ "$USED_PERCENT" -ge 80 ]; then
    echo "[WARNING] High memory usage detected!"
    echo "[WARNING] Memory usage: $USED_PERCENT%" >> "$LOG_FILE"
else
    echo "[OK] Memory usage is normal."
fi

echo ""
echo "[3] CPU MONITORING"

CPU_USAGE=$(top -bn1 | awk -F',' '/Cpu\(s\)/ {
    for (i=1; i<=NF; i++) {
        if ($i ~ / id/) {
            gsub(/[^0-9.]/, "", $i)
            print 100 - $i
        }
    }
}')

CPU_USAGE=${CPU_USAGE%.*}

echo "CPU Usage: $CPU_USAGE%"

if [ "$CPU_USAGE" -ge 80 ]; then
    echo "[WARNING] High CPU usage detected!"
    echo "[WARNING] CPU usage: $CPU_USAGE%" >> "$LOG_FILE"
else
    echo "[OK] CPU usage is normal."
fi

echo ""
echo "[4] DISK MONITORING"

df -hP / /mnt/c /mnt/d | awk 'NR > 1 {print $5, $6}' | while read usage mount
do
    usage=${usage%\%}

    echo "Mount: $mount"
    echo "Disk Usage: $usage%"

    if [ "$usage" -ge 80 ]; then
    echo "[WARNING] High disk usage detected!"
    echo "[WARNING] Disk: $mount | Usage: $usage%" >> "$LOG_FILE"
else
    echo "[OK] Disk usage is normal."
fi

    echo ""
done

echo "========================================" >> "$LOG_FILE"
echo "SERVER MONITORING REPORT" >> "$LOG_FILE"
echo "Hostname: $(hostname)" >> "$LOG_FILE"
echo "Timestamp: $(date)" >> "$LOG_FILE"
echo "Memory Usage: $USED_PERCENT%" >> "$LOG_FILE"
echo "CPU Usage: $CPU_USAGE%" >> "$LOG_FILE"
echo "Disk Information:" >> "$LOG_FILE"
df -hP / /mnt/c /mnt/d >> "$LOG_FILE"
echo "========================================" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"
