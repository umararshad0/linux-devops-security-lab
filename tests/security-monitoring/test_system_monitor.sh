#!/usr/bin/env bash

set -euo pipefail

SCRIPT="scripts/security-monitoring/system_monitor.sh"

echo "Testing system monitor..."

bash -n "$SCRIPT"

# Exit status 1 means findings were reported, which depends on the host.
status=0
output="$(bash "$SCRIPT")" || status=$?

if [ "$status" -gt 1 ]; then
    echo "FAIL: Script exited with status $status"
    exit 1
fi

for section in \
    "SYSTEM INFORMATION" \
    "CPU UTILIZATION" \
    "MEMORY UTILIZATION" \
    "DISK UTILIZATION" \
    "PROCESS MONITORING" \
    "SYSTEM SERVICE MONITORING" \
    "AUTHENTICATION LOG MONITORING" \
    "MONITORING SUMMARY"
do
    if ! grep -q "$section" <<< "$output"; then
        echo "FAIL: Missing section: $section"
        exit 1
    fi
done

echo "PASS: All monitoring sections are present."
echo "PASS: System monitor syntax is valid."

status=0
CPU_THRESHOLD=abc bash "$SCRIPT" >/dev/null 2>&1 || status=$?
[ "$status" -eq 2 ]
echo "PASS: Invalid thresholds are rejected."
