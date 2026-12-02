#!/usr/bin/env python3

import os
import sys
import smtplib
import ssl
from email.message import EmailMessage

sender = os.getenv("SENDER_EMAIL")
password = os.getenv("APP_PASSWORD")
receiver = os.getenv("ALERT_EMAIL")

if not all([sender, password, receiver]):
    print("ERROR: Email credentials are missing!")
    sys.exit(1)

if len(sys.argv) < 3:
    print("Usage: python3 send_alert.py SUBJECT MESSAGE")
    sys.exit(1)

subject = sys.argv[1]
body = sys.argv[2]

message = EmailMessage()
message["Subject"] = subject
message["From"] = sender
message["To"] = receiver
message.set_content(body)

try:
    context = ssl.create_default_context()

    with smtplib.SMTP("smtp.gmail.com", 587, timeout=20) as server:
        server.ehlo()
        server.starttls(context=context)
        server.ehlo()
        server.login(sender, password)
        server.send_message(message)

    print("SUCCESS: Alert email sent!")

except Exception as error:
    print("ERROR: Failed to send alert:", error)
    sys.exit(1)
