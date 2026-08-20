#!/usr/bin/env bash
set -euo pipefail
THRESHOLD="${1:-80}"
echo "Disk usage threshold: ${THRESHOLD}%"
df -P -x tmpfs -x devtmpfs | awk -v threshold="$THRESHOLD" 'NR > 1 { usage=$5; gsub("%","",usage); if (usage >= threshold) printf "WARNING: %s is at %s%% usage (mounted on %s)\n", $1, usage, $6 }'
