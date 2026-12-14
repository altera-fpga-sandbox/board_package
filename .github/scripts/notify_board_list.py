"""Send a board workflow notification from a GitHub workflow_run event."""

import json
import os
import smtplib
import ssl
from email.message import EmailMessage
from pathlib import Path


def main() -> None:
    event = json.loads(Path(os.environ["GITHUB_EVENT_PATH"]).read_text(encoding="utf-8"))
    run = event["workflow_run"]
    status = "STARTED"
    if event["action"] == "completed":
        status = "COMPLETED" if run["conclusion"] == "success" else "ERROR"

    required = ("SMTP_HOST", "SMTP_USERNAME", "SMTP_PASSWORD", "SMTP_FROM", "BOARD_EMAIL_TO")
    missing = [name for name in required if not os.getenv(name)]
    if missing:
        raise ValueError("Missing Actions secrets: " + ", ".join(missing))
    recipients = [s.strip() for s in os.environ["BOARD_EMAIL_TO"].split(",") if s.strip()]
    if not recipients:
        raise ValueError("BOARD_EMAIL_TO requires at least one address")

    message = EmailMessage()
    message["From"] = os.environ["SMTP_FROM"]
    message["To"] = "undisclosed-recipients:;"
    message["Subject"] = (
        f"[{status}] {os.environ['GITHUB_REPOSITORY']} board list "
        f"({run['head_branch']}) #{run['run_number']}"
    )
    message.set_content(
        f"Branch: {run['head_branch']}\nTrigger: {run['event']}\n"
        f"Result: {run['conclusion'] or run['status']}\nLogs: {run['html_url']}\n"
    )
    host = os.environ["SMTP_HOST"]
    port = int(os.getenv("SMTP_PORT") or "587")
    context = ssl.create_default_context()
    if port == 465:
        client = smtplib.SMTP_SSL(host, port, timeout=30, context=context)
    else:
        client = smtplib.SMTP(host, port, timeout=30)
    with client:
        if port != 465:
            client.starttls(context=context)
        client.login(os.environ["SMTP_USERNAME"], os.environ["SMTP_PASSWORD"])
        refused = client.send_message(message, to_addrs=recipients)
        if refused:
            raise RuntimeError(f"SMTP rejected {len(refused)} recipient(s)")


if __name__ == "__main__":
    main()
