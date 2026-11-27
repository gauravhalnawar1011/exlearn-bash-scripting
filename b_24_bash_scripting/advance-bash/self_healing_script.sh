#!/usr/bin/env bash
<<COMMENT
Interview Question: "A critical service (e.g., nginx) crashes occasionally in production. Write a cron-ready script that checks if it is running, restarts it if down, and logs the incident."
COMMENT

set -euo pipefail

SERVICE="nginx"
LOG_FILE="/var/log/service_watchdog.log"

if systemctl is-active --quiet "$SERVICE"; then
  exit 0
fi

echo "[$(date '+%Y-%m-%d %H:%M:%S')] ALERT: $SERVICE is down. Attempting restart..." >> "$LOG_FILE"

if systemctl restart "$SERVICE"; then
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: $SERVICE restarted." >> "$LOG_FILE"
else
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] CRITICAL: Failed to restart $SERVICE." >> "$LOG_FILE" >&2
  exit 1
fi
