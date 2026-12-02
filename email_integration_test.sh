#!/bin/bash

CONFIG_FILE="$HOME/.config/server-monitoring/email.conf"
ALERT_SCRIPT="$HOME/Linux-Practice/server-monitoring/send_alert.py"

# Load email credentials
source "$CONFIG_FILE"

# Email alert function
send_alert() {
    local subject="$1"
    local body="$2"

    if [ -n "$SENDER_EMAIL" ] && [ -n "$APP_PASSWORD" ] && [ -n "$ALERT_EMAIL" ]; then
        python3 "$ALERT_SCRIPT" "$subject" "$body"

        if [ $? -eq 0 ]; then
            echo "Bash-to-Python integration successful!"
        else
            echo "Email integration failed!"
            return 1
        fi
    else
        echo "Email credentials missing!"
        return 1
    fi
}

# Trigger test alert
send_alert "MONITORING INTEGRATION TEST" \
"Your Linux Server Monitoring System successfully connected Bash automation with Python email alerts."
