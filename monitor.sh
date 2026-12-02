#!/bin/bash

LOG_FILE="$HOME/Linux-Practice/logs/server-monitor.log"
CONFIG_FILE="$HOME/.config/server-monitoring/email.conf"
ALERT_SCRIPT="$HOME/Linux-Practice/server-monitoring/send_alert.py"

# Load email credentials
if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
else
    echo "[ERROR] Email configuration file not found!" >> "$LOG_FILE"
fi

# Function to send email alerts
send_alert() {
    local subject="$1"
    local body="$2"

    if [ -n "$SENDER_EMAIL" ] && [ -n "$APP_PASSWORD" ] && [ -n "$ALERT_EMAIL" ]; then
        python3 "$ALERT_SCRIPT" "$subject" "$body" >> "$LOG_FILE" 2>&1

        if [ $? -ne 0 ]; then
            echo "[ERROR] Failed to send email alert!" >> "$LOG_FILE"
        fi
    else
        echo "[ERROR] Email credentials are missing!" >> "$LOG_FILE"
    fi
}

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

    send_alert "MEMORY WARNING" \
    "High memory usage detected: $USED_PERCENT% on $(hostname)"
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

    send_alert "CPU WARNING" \
    "High CPU usage detected: $CPU_USAGE% on $(hostname)"
else
    echo "[OK] CPU usage is normal."
fi

echo ""
echo "[4] DISK MONITORING"

while read usage mount
do
    usage=${usage%\%}

    echo "Mount: $mount"
    echo "Disk Usage: $usage%"

    if [ "$usage" -ge 80 ]; then
        echo "[WARNING] High disk usage detected!"
        echo "[WARNING] Disk: $mount | Usage: $usage%" >> "$LOG_FILE"

        send_alert "DISK WARNING" \
        "High disk usage detected on $mount: $usage% on $(hostname)"
    else
        echo "[OK] Disk usage is normal."
    fi

    echo ""

done < <(df -hP / /mnt/c /mnt/d | awk 'NR > 1 {print $5, $6}')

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
