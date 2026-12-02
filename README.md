# Linux Server Monitoring System

An automated Linux server monitoring and alerting solution built using Bash scripting and Python. It monitors system resources, records monitoring reports, and sends email notifications when resource usage exceeds configured thresholds.

## Project Overview

This project demonstrates practical Linux administration and DevOps automation through scheduled resource monitoring, threshold-based alerts, logging, and email notifications.

## Features

- Server hostname, date, and uptime monitoring.
- Memory usage monitoring.
- CPU usage monitoring.
- Disk usage monitoring for selected mount points.
- Configurable resource alert thresholds.
- Timestamped monitoring logs.
- Automated execution using Cron.
- Gmail email notifications through Python SMTP.
- Secure credential management using environment variables.

## Technology Stack

- Operating System: Ubuntu Linux (WSL)
- Scripting: Bash
- Programming: Python 3
- Email: Gmail SMTP
- Automation: Cron
- Version Control: Git and GitHub

## Project Structure

```text
server-monitoring/
├── monitor.sh
├── send_alert.py
├── email_test.py
├── email_integration_test.sh
├── monitor_backup.sh
├── .gitignore
└── README.md
```

## Monitoring Thresholds

| Resource | Alert Threshold |
|---|---:|
| Memory | 80% |
| CPU | 80% |
| Disk | 80% |

## How It Works

1. Cron executes the monitoring script every five minutes.
2. The Bash script collects system resource information.
3. Resource usage is compared against configured thresholds.
4. Monitoring reports and warnings are recorded in log files.
5. Python sends email notifications when a threshold is exceeded.

## Email Configuration

Email credentials are stored outside the project directory in a protected configuration file.

Example configuration:

```bash
export SENDER_EMAIL="your-email@gmail.com"
export APP_PASSWORD="your-gmail-app-password"
export ALERT_EMAIL="receiver@gmail.com"
```

Protect the configuration file:

```bash
chmod 600 ~/.config/server-monitoring/email.conf
```

Never upload credentials or application passwords to GitHub.

## Run the Monitoring Script

```bash
chmod +x monitor.sh
./monitor.sh
```

## Cron Automation

The monitoring script is scheduled to execute every five minutes:

```cron
*/5 * * * * /bin/bash /home/karoubuntu/Linux-Practice/server-monitoring/monitor.sh
```

## Testing

The following scenarios were tested:

- Normal resource usage.
- High memory usage alert.
- High CPU usage alert.
- High disk usage alert.
- Email notification delivery.
- Bash and Python integration.
- Production threshold verification.

All simulated alert tests were successful.

## Learning Outcomes

- Linux command-line fundamentals.
- Bash scripting and automation.
- Resource monitoring and threshold detection.
- Linux permissions and secure configuration.
- Cron job scheduling.
- Python SMTP email integration.
- Git version control.

## Future Improvements

- Dashboard for monitoring system resources.
- Historical monitoring reports and graphs.
- Configurable alert thresholds.
- Support for monitoring remote Linux servers.
- Docker-based deployment.

## Author

Ronia Rosario Sam K

B.Tech — Artificial Intelligence & Data Science

Aspiring Cloud / DevOps Engineer
