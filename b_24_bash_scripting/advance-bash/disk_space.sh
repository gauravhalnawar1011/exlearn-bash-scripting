#!/usr/bin/env bash

set -euo pipefail

echo "=== Disk Space Usage ==="
df -h | grep -vE '^(tmpfs|devtmpfs|udev|overlay)\b'

echo ""
echo "=== Top CPU-Consuming Processes ==="
ps -eo pid,ppid,user,%cpu,%mem,cmd --sort=-%cpu | head -n 11
