#!/usr/bin/env bash
set -euo pipefail
status=0
output="$(DISK_THRESHOLD=1 bash scripts/security-monitoring/system_monitor.sh)" || status=$?
grep -q "^\[WARNING\] Root filesystem usage" <<< "$output"
[ "$status" -eq 1 ]
echo "PASS: Crossing a threshold raises a warning."
