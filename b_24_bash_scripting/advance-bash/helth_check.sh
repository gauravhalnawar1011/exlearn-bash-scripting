#!/usr/bin/env bash

set -euo pipefail

DISK_WARN=80
MEM_WARN=85

echo "=========================================="
echo " System Health Report - $(date '+%Y-%m-%d %H:%M:%S')"
echo " Host: $(hostname)"
echo "=========================================="

echo ""
echo "=== Disk Usage (Warning >= ${DISK_WARN}%) ==="
df -h | grep -vE '^(tmpfs|devtmpfs|udev|overlay)\b' | awk -v warn="$DISK_WARN" '
NR == 1 { printf "%-20s %6s %6s %6s %5s %s\n", "Filesystem", "Size", "Used", "Avail", "Use%", "Mounted"; next }
{
  use_pct = $(NF-1)
  gsub(/%/, "", use_pct)
  status = (use_pct + 0 >= warn) ? "[ALERT]" : "[OK]"
  printf "%-20s %6s %6s %6s %4s%% %-7s %s\n", $1, $2, $3, $4, use_pct, status, $NF
}'

echo ""
echo "=== Memory Usage (Warning >= ${MEM_WARN}%) ==="
if command -v free >/dev/null 2>&1; then
  free -h | awk -v warn="$MEM_WARN" '
  /^Mem:/ {
    total=$2; used=$3; avail=$7
  }
  /^Mem:/ && $2 ~ /[0-9]/ {
    # Calculate percentage from /proc/meminfo for exactness
    while ((getline line < "/proc/meminfo") > 0) {
      if (line ~ /^MemTotal:/) split(line, t)
      if (line ~ /^MemAvailable:/) split(line, a)
    }
    close("/proc/meminfo")
    if (t[2] > 0) {
      pct = int(((t[2] - a[2]) / t[2]) * 100)
      status = (pct >= warn) ? "[ALERT]" : "[OK]"
      printf "Total: %s | Used: %s | Available: %s | Usage: %d%% %s\n", total, used, avail, pct, status
    } else {
      printf "Total: %s | Used: %s | Available: %s\n", total, used, avail
    }
  }'
else
  echo "Memory details unavailable on this system."
fi

echo ""
echo "=== Load Average & Uptime ==="
uptime

echo ""
echo "=== Top 5 CPU Processes ==="
ps -eo pid,user,%cpu,%mem,cmd --sort=-%cpu | head -n 6

echo ""
echo "=== Top 5 Memory Processes ==="
ps -eo pid,user,%mem,%cpu,cmd --sort=-%mem | head -n 6
