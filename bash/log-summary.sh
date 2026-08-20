#!/usr/bin/env bash
set -euo pipefail
echo "===== BOOT ERRORS ====="
journalctl -b -p err --no-pager | tail -n 30
echo
echo "===== FAILED SERVICES ====="
systemctl --failed --no-pager
echo
echo "===== RECENT SSH EVENTS ====="
journalctl -u sshd --since "24 hours ago" --no-pager 2>/dev/null | tail -n 30 || true
