# 🖥️ Linux Server Monitoring System

<p align="center">
  <strong>An Automated Linux Monitoring and Email Alerting Solution</strong>
  <br>
  Built using Bash, Python, Cron, Gmail SMTP and AWS EC2.
</p>

<p align="center">
  <img src="screenshots/project-architecture.png" width="850" alt="Project Architecture">
</p>

## 📌 Project Overview

Linux Server Monitoring System is an automated monitoring and alerting solution that tracks system resource utilization, records monitoring reports, and sends email notifications when resource usage exceeds configured thresholds.

The project was initially developed and tested in Ubuntu Linux using WSL and subsequently deployed on an AWS EC2 Ubuntu server.

It demonstrates practical Linux administration, Bash scripting, Python integration, scheduled automation, cloud deployment and infrastructure monitoring.

## ✨ Key Features

- 🖥️ Server hostname, date and uptime monitoring.
- 🧠 Memory utilization monitoring.
- ⚙️ CPU utilization monitoring.
- 💾 Disk utilization monitoring.
- 🚨 Threshold-based warning detection.
- 📧 Automated email alerts using Gmail SMTP.
- 📝 Timestamped monitoring logs.
- ⏰ Automated execution using Cron.
- 🔐 Protected email credentials.
- ☁️ Deployment on AWS EC2 Ubuntu.

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Ubuntu Linux | Operating environment |
| Bash | Monitoring automation |
| Python 3 | Email notification system |
| Gmail SMTP | Email delivery |
| Cron | Scheduled execution |
| Git | Version control |
| GitHub | Source code hosting |
| AWS EC2 | Cloud server deployment |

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
|---|---:|
| Memory | 80% |
| CPU | 80% |
| Disk | 80% |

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

## ☁️ AWS EC2 Deployment Screenshots

The Linux Server Monitoring System was successfully deployed and tested on an AWS EC2 Ubuntu instance.

### 1. AWS EC2 Instance Details

![AWS EC2 Instance Details](screenshots/aws/aws-ec2-instance-details.png)

### 2. Live Server Monitoring on AWS

![AWS Server Monitoring Output](screenshots/aws/aws-server-monitoring-output.png)

### 3. Cron Job Configuration

![AWS Cron Schedule](screenshots/aws/aws-cron-schedule.png)

### 4. Automated Cron Execution Logs

![AWS Cron Execution Logs](screenshots/aws/aws-cron-execution-logs.png)

### 5. AWS Email Alert Integration

![AWS Email Alert](screenshots/aws/aws-email-alert.png)
## ☁️ AWS EC2 Deployment

The monitoring system was deployed on an AWS EC2 Ubuntu instance to demonstrate real-world cloud server monitoring.

### AWS Infrastructure Details

| Component | Configuration |
|---|---|
| Cloud Provider | Amazon Web Services |
| Service | Amazon EC2 |
| Operating System | Ubuntu Server 26.04 LTS |
| Instance Type | t3.micro |
| AWS Region | Asia Pacific (Sydney) |
| Region Code | ap-southeast-2 |
| Root Storage | 8 GiB gp3 EBS |
| Monitoring | Bash and Python |
| Automation | Cron |

### AWS Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[AWS EC2 Ubuntu Instance]

    C --> D[Bash Monitoring Script]
    D --> E[CPU Monitoring]
    D --> F[Memory Monitoring]
    D --> G[Disk Monitoring]

    E --> H[Threshold Validation]
    F --> H
    G --> H

    H --> I[Monitoring Logs]
    H --> J[Python Email Alert Script]

    J --> K[Gmail SMTP]
    K --> L[Email Notification]

    M[Cron Scheduler] --> D
```

### Deployment Steps

1. Created an Ubuntu EC2 instance in AWS.
2. Connected to the instance using EC2 Instance Connect.
3. Installed Git.
4. Cloned the GitHub repository.
5. Adapted the monitoring script for the EC2 Linux environment.
6. Configured protected email credentials.
7. Tested email notification delivery.
8. Executed the monitoring script.
9. Configured Cron for automatic execution every five minutes.
10. Verified scheduled execution through Cron system logs.

### EC2 Security Configuration

The EC2 security group was configured using the principle of least privilege to restrict inbound network access.

| Setting | Configuration |
|---|---|
| Security Group | launch-wizard-1 |
| Protocol | TCP |
| Port | 22 (SSH) |
| Source | AWS-managed EC2 Instance Connect prefix list |
| Prefix List ID | `pl-0e1bc5673b8a57acc` |
| Connection Method | AWS Console – EC2 Instance Connect |

**Security measures:**
- SSH access is restricted to the AWS-managed EC2 Instance Connect prefix list.
- Unnecessary IPv6 SSH access was removed.
- No unrestricted SSH access (`0.0.0.0/0`) is configured.
- The configuration follows the principle of least privilege.
- Email credentials are stored outside the Git repository.
- Gmail App Passwords are never committed to GitHub.

### AWS Cron Automation

The EC2 monitoring script is scheduled using Cron.

Cron configuration:

```cron
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
*/5 * * * * /bin/bash /home/ubuntu/Linux-Server-Monitoring-System/monitor.sh
```

This executes the monitoring script every five minutes.

To verify the schedule:

```bash
crontab -l
```

To inspect Cron execution logs:

```bash
sudo journalctl -t CRON --since "30 minutes ago" --no-pager
```

To inspect monitoring reports:

```bash
tail -n 30 logs/server-monitor.log
```

### AWS Email Alert Configuration

Email credentials are stored separately from the application.

Configuration location:

```text
~/.config/server-monitoring/email.conf
```

Protect the configuration file:

```bash
chmod 600 ~/.config/server-monitoring/email.conf
```

The Python alert script uses Gmail SMTP to send notifications when monitoring thresholds are exceeded.

### EC2 Instance Management

The EC2 instance can be managed through the AWS Management Console.

**To start the instance:**

1. Open the AWS EC2 console.
2. Select the `linux-server-monitor` instance.
3. Choose Instance state.
4. Select Start instance.

**To stop the instance:**

1. Open the AWS EC2 console.
2. Select the `linux-server-monitor` instance.
3. Choose Instance state.
4. Select Stop instance.

Stopping the instance preserves its attached EBS storage, but storage charges may continue. The public IPv4 address may change after restarting.

## 🧪 Testing and Validation

The following scenarios were successfully tested:

- Normal resource monitoring.
- Memory threshold warning.
- CPU threshold warning.
- Disk threshold warning.
- Gmail email notification delivery.
- Bash and Python integration.
- Production threshold verification.
- AWS EC2 monitoring execution.
- Cron-based automatic execution.
- Cron execution verification through system logs.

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
- AWS EC2 deployment.
- Cloud server administration.
- Automated infrastructure monitoring.

## 🔮 Future Improvements

- AWS CloudWatch integration.
- CloudWatch alarms and dashboards.
- Amazon SNS notifications.
- Real-time monitoring dashboard.
- Historical performance analytics.
- Configurable monitoring thresholds.
- Remote Linux server monitoring.
- Docker-based deployment.
- Infrastructure as Code using Terraform.

## 👩‍💻 Author

**Ronia Rosario Sam K**

B.Tech — Artificial Intelligence & Data Science

Aspiring Cloud / DevOps Engineer

[GitHub](https://github.com/roniarosariosamk)
