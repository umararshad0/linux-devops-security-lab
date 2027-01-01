#!/usr/bin/env bash

set -u

OS_TYPE="$(uname -s)"

echo "======================================"
echo "       SYSTEM HEALTH MONITOR"
echo "======================================"

echo
echo "[1] Operating System"
echo "$OS_TYPE"

echo
echo "[2] Hostname"
hostname

echo
echo "[3] System Uptime"
uptime

echo
echo "[4] Disk Usage"
df -h /

echo
echo "[5] Running Processes"
ps -A | wc -l

echo
echo "[6] Memory Information"

if [ "$OS_TYPE" = "Linux" ] && [ -r /proc/meminfo ]; then
    grep -E '^(MemTotal|MemAvailable|MemFree):' /proc/meminfo
elif [ "$OS_TYPE" = "Darwin" ]; then
    vm_stat
else
    echo "INFO: Memory metrics unavailable on this platform."
fi

echo
echo "======================================"
echo "       MONITORING COMPLETED"
echo "======================================"
