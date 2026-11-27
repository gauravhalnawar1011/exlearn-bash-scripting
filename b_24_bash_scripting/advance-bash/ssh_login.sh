#!/usr/bin/env bash

<<COMMENT
Security suspects a brute-force SSH attack. Write a script to find the top 5 IP addresses with failed login attempts from /var/log/auth.log and flag any IP with more than 10 failures.
COMMENT


set -euo pipefail

AUTH_LOG="/var/log/auth.log"
THRESHOLD=10

if [[ ! -r "$AUTH_LOG" ]]; then
  echo "Cannot read $AUTH_LOG. Try running with sudo." >&2
  exit 1
fi

echo "=== Top Failed SSH Source IPs ==="
grep "Failed password" "$AUTH_LOG" \
  | awk '{for(i=1;i<=NF;i++) if($i=="from") print $(i+1)}' \
  | sort \
  | uniq -c \
  | sort -nr \
  | head -n 5 \
  | awk -v thresh="$THRESHOLD" '{
      flag = ($1 > thresh) ? "[BLOCK CANDIDATE]" : "[MONITOR]"
      printf "Attempts: %-6s IP: %-18s %s\n", $1, $2, flag
    }'
