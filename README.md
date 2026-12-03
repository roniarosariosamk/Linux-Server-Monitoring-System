# 🖥️ Linux Server Monitoring System

<p align="center">   <strong>An Automated Linux Monitoring and Email Alerting Solution</strong>   <br>   Built using Bash, Python, Cron and Gmail SMTP. </p>

<p align="center">   <img src="screenshots/project-architecture.png" width="850" alt="Project Architecture"> </p>

## 📌 Project Overview

Linux Server Monitoring System is an automated monitoring and alerting solution that tracks system resource utilization, records monitoring reports, and sends email notifications when resource usage exceeds configured thresholds.

This project demonstrates practical Linux administration, Bash scripting, Python integration, scheduled automation, and system monitoring.

## ✨ Key Features

- 🖥️ Server hostname, date and uptime monitoring.
- 🧠 Memory utilization monitoring.
- ⚙️ CPU utilization monitoring.
- 💾 Disk utilization monitoring.
- 🚨 Threshold-based warning detection.
- 📧 Automated email alerts using Gmail SMTP.
- 📝 Timestamped monitoring logs.
- ⏰ Automated execution using Cron.
- 🔐 Protected email credentials using environment variables.

## 🛠️ Technology Stack

| Technology   | Purpose                   |
| ------------ | ------------------------- |
| Ubuntu Linux | Operating environment     |
| Bash         | Monitoring automation     |
| Python 3     | Email notification system |
| Gmail SMTP   | Email delivery            |
| Cron         | Scheduled execution       |
| Git          | Version control           |
| GitHub       | Source code hosting       |

## 🏗️ Project Structure

```text
server-monitoring/
├── monitor.sh
├── send_alert.py
├── email_test.py
├── email_integration_test.sh
├── monitor_backup.sh
├── screenshots/
│   ├── project-architecture.png
│   ├── server-monitoring-output.png
│   ├── email-alert-memory.png
│   ├── email-alert-cpu.png
│   └── email-alert-disk.png
├── .gitignore
└── README.md
```

## 📊 Monitoring Thresholds

| Resource | Threshold |
| -------- | --------: |
| Memory   |       80% |
| CPU      |       80% |
| Disk     |       80% |

## 🔄 How It Works

1. Cron triggers `monitor.sh` every five minutes.
2. Bash collects system information and resource utilization.
3. Resource usage is compared against configured thresholds.
4. Monitoring reports and warnings are recorded in log files.
5. When a threshold is exceeded, Bash invokes the Python alert script.
6. Python connects to Gmail SMTP and sends an email notification.

## 📸 Project Screenshots

### 1. Server Monitoring Output

![Server Monitoring Output](screenshots/server-monitoring-output.png)

### 2. Memory Warning Email

![Memory Warning Email](screenshots/email-alert-memory.png)

### 3. CPU Warning Email

![CPU Warning Email](screenshots/email-alert-cpu.png)

### 4. Disk Warning Email

![Disk Warning Email](screenshots/email-alert-disk.png)

## 🚀 Installation and Execution

### Prerequisites

- Ubuntu Linux
- Bash
- Python 3
- Gmail account with an App Password

### Clone the Repository

```bash
git clone https://github.com/roniarosariosamk/Linux-Server-Monitoring-System.git

cd Linux-Server-Monitoring-System
```

### Configure Email Credentials

Create the configuration directory:

```bash
mkdir -p ~/.config/server-monitoring
nano ~/.config/server-monitoring/email.conf
```

Add your own credentials:

```bash
export SENDER_EMAIL="your-email@gmail.com"
export APP_PASSWORD="your-gmail-app-password"
export ALERT_EMAIL="receiver@gmail.com"
```

Protect the credentials:

```bash
chmod 600 ~/.config/server-monitoring/email.conf
```

**Security:** Never commit your actual email credentials or Gmail App Password to GitHub.

### Run the Monitoring Script

```bash
chmod +x monitor.sh
./monitor.sh
```

### Configure Cron Automation

Edit the Cron schedule:

```bash
crontab -e
```

Add:

```cron
*/5 * * * * /bin/bash /home/karoubuntu/Linux-Practice/server-monitoring/monitor.sh
```

The script will execute every five minutes while the Linux environment is running.

## 🧪 Testing and Validation

The following scenarios were successfully tested:

- Normal resource monitoring.
- Memory threshold warning.
- CPU threshold warning.
- Disk threshold warning.
- Gmail email notification delivery.
- Bash and Python integration.
- Production threshold verification.

All simulated alert tests successfully triggered the expected email notifications.

## 📚 Key Learning Outcomes

- Linux administration and command-line operations.
- Bash scripting and automation.
- Resource utilization monitoring.
- Conditional statements and functions.
- Linux file permissions.
- Cron scheduling.
- Python SMTP integration.
- Secure credential management.
- Git and GitHub workflow.

## 🔮 Future Improvements

- Real-time monitoring dashboard.
- Historical performance analytics.
- Configurable thresholds.
- Remote Linux server monitoring.
- Docker-based deployment.
- Cloud monitoring integration.

## 👩‍💻 Author

**Ronia Rosario Sam K**

B.Tech — Artificial Intelligence & Data Science

Aspiring Cloud / DevOps Engineer

[GitHub](https://github.com/roniarosariosamk)
