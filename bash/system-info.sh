#!/usr/bin/env bash
set -euo pipefail

echo "===== SYSTEM INFORMATION ====="
echo "Hostname : $(hostname)"
echo "OS       : $(. /etc/os-release && echo "$PRETTY_NAME")"
echo "Kernel   : $(uname -r)"
echo "Uptime   : $(uptime -p)"
echo "CPU      : $(nproc) vCPU"
echo "Memory   : $(free -h | awk '/^Mem:/ {print $3 " used / " $2 " total"}')"
echo "Root FS  : $(df -h / | awk 'NR==2 {print $3 " used / " $2 " total (" $5 ")"}')"
echo
echo "===== TOP PROCESSES ====="
ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -n 6
