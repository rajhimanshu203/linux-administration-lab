#!/usr/bin/env bash
set -euo pipefail
if [[ $# -eq 0 ]]; then echo "Usage: $0 <service> [service...]"; exit 1; fi
for service in "$@"; do
  if systemctl is-active --quiet "$service"; then
    echo "OK      : $service is running"
  else
    echo "WARNING : $service is not running"
    systemctl --no-pager --full status "$service" | head -n 8 || true
  fi
done
