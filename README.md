Failed Login Detection on Linux

Overview

This project uses a Bash script to identify failed login attempts by analyzing Linux authentication logs. It demonstrates a basic security monitoring technique used in SOC environments to investigate authentication failures and identify potentially suspicious login activity.

Objectives

- Identify failed login attempts from authentication logs.
- Extract relevant log entries for investigation.
- Understand how authentication logs support security monitoring.
- Build a foundation for detecting repeated login failures and potential brute-force activity.

Environment

- Operating System: Ubuntu Linux
- Scripting Language: Bash
- Log Source: "/var/log/auth.log"
- Permissions: Root or sudo access may be required to read authentication logs.

Log Source

The script analyzes "/var/log/auth.log", which commonly records authentication-related events on Ubuntu systems.

It searches for entries containing "Failed password", a message commonly associated with unsuccessful SSH login attempts.

Note: The log path and message format may vary depending on the Linux distribution and authentication service configuration.

How It Works

1. Reads the authentication log file.
2. Searches for entries containing "Failed password".
3. Displays matching entries in the terminal.
4. Allows an analyst to review the available evidence for further investigation.

Script Execution

Make the script executable:

chmod +x failed_login.sh

Run it with the required permissions:

sudo ./failed_login.sh

Investigation Workflow

When failed login entries are identified, an analyst can:

- Review the timestamps of the failed attempts.
- Identify the source IP address and attempted username, when available.
- Check whether failures occurred repeatedly within a short period.
- Correlate the findings with successful logins and other authentication events.
- Determine whether further investigation is necessary.

Detection Limitations

- The script searches for a specific log message and may miss authentication failures recorded in other formats.
- It does not currently count attempts by source IP address or username.
- It does not establish whether an attack occurred.
- It does not generate alerts or automatically block IP addresses.

Repeated failed logins may indicate brute-force activity, but they can also result from mistyped passwords or legitimate configuration issues.

Future Improvements

- Count failed attempts by source IP address.
- Identify usernames targeted by repeated failures.
- Add a configurable threshold for suspicious activity.
- Generate a structured report containing timestamps, usernames, and source IP addresses.
- Add sample log data and test cases to validate detection logic.

Security Relevance

Failed login monitoring is a fundamental security monitoring task. This project demonstrates basic log analysis and provides a starting point for investigating suspicious authentication activity in a Linux environment.