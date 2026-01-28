# Failed Login Detection on Linux

## Overview
This project detects failed login attempts on a Linux system by analyzing authentication logs.

## Environment
- Ubuntu Linux
- Bash scripting

## Log Source
- `/var/log/auth.log`

## How It Works
- Reads the authentication log file
- Searches for "Failed password" entries
- Displays failed login attempts in the terminal

## Script
```bash
chmod +x failed_login.sh
sudo ./failed_login.sh
