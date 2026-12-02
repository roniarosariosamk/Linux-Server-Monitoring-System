#!/usr/bin/env python3

import os
import smtplib
import ssl
from email.message import EmailMessage

# Load email credentials from environment variables
sender = os.getenv("SENDER_EMAIL")
password = os.getenv("APP_PASSWORD")
receiver = os.getenv("ALERT_EMAIL")

# Validate credentials
if not all([sender, password, receiver]):
    print("ERROR: Email credentials are missing!")
    raise SystemExit(1)

# Create email message
message = EmailMessage()

message["Subject"] = "Linux Server Monitoring - Test Alert"
message["From"] = sender
message["To"] = receiver

message.set_content("""
Hello!

This is a test email from your Linux Server Monitoring System.

Your Python SMTP email configuration is working successfully.

Server monitoring project: Linux Server Monitoring System

Regards,
DevOps Monitoring Automation
""")

try:
    print("Connecting to Gmail SMTP server...")

    context = ssl.create_default_context()

    with smtplib.SMTP("smtp.gmail.com", 587, timeout=20) as server:
        server.ehlo()
        server.starttls(context=context)
        server.ehlo()

        server.login(sender, password)

        server.send_message(message)

    print("SUCCESS: Test email sent successfully!")

except Exception as error:
    print("ERROR: Email delivery failed!")
    print("Reason:", error)
