#!/usr/bin/env bash

set -u

if [ "${1:-}" = "--help" ]; then
    echo "Usage: bash scripts/security-monitoring/system_monitor.sh [--help]"
    echo "Report system health."
    exit 0
fi

CPU_THRESHOLD="${CPU_THRESHOLD:-80}"
MEMORY_THRESHOLD="${MEMORY_THRESHOLD:-80}"
DISK_THRESHOLD="${DISK_THRESHOLD:-80}"

OS_TYPE="$(uname -s)"
WARNINGS=0

for value in "$CPU_THRESHOLD" "$MEMORY_THRESHOLD" "$DISK_THRESHOLD"; do
    if ! [[ "$value" =~ ^([1-9][0-9]?|100)$ ]]; then
        echo "Invalid threshold: $value (use 1-100)" >&2
        exit 2
    fi
done

info() {
    printf '[INFO] %s\n' "$1"
}

check_threshold() {
    local name="$1"
    local value="$2"
    local threshold="$3"

    if [ "$value" -ge "$threshold" ]; then
        printf '[WARNING] %s is %s%% (threshold: %s%%)\n' \
            "$name" "$value" "$threshold"
        WARNINGS=$((WARNINGS + 1))
    else
        printf '[OK] %s is %s%%\n' "$name" "$value"
    fi
}

echo "======================================"
echo "       SYSTEM HEALTH MONITOR"
echo "======================================"

echo
echo "[1] SYSTEM INFORMATION"
info "Operating system: $OS_TYPE"
info "Hostname: $(hostname)"
info "Current user: $(id -un)"
uptime

echo
echo "[2] CPU UTILIZATION"

if [ "$OS_TYPE" = "Linux" ] && [ -r /proc/stat ]; then
    read -r _ u n s i w irq softirq steal _ < /proc/stat
    idle1=$((i + w))
    total1=$((u + n + s + i + w + irq + softirq + steal))

    sleep 1

    read -r _ u n s i w irq softirq steal _ < /proc/stat
    idle2=$((i + w))
    total2=$((u + n + s + i + w + irq + softirq + steal))

    delta_total=$((total2 - total1))
    delta_idle=$((idle2 - idle1))

    if [ "$delta_total" -gt 0 ]; then
        cpu=$((100 * (delta_total - delta_idle) / delta_total))
        check_threshold "CPU usage" "$cpu" "$CPU_THRESHOLD"
    else
        info "CPU measurement unavailable."
    fi
else
    info "CPU percentage measurement currently supports Linux only."
fi

echo
echo "[3] MEMORY UTILIZATION"

if [ "$OS_TYPE" = "Linux" ] && [ -r /proc/meminfo ]; then
    memory_total=$(awk '/^MemTotal:/ {print $2}' /proc/meminfo)
    memory_available=$(awk '/^MemAvailable:/ {print $2}' /proc/meminfo)

    if [ -n "$memory_total" ] && [ "$memory_total" -gt 0 ]; then
        memory_used=$((memory_total - memory_available))
        memory_percent=$((100 * memory_used / memory_total))
        check_threshold "Memory usage" "$memory_percent" "$MEMORY_THRESHOLD"
    else
        info "Memory measurement unavailable."
    fi
elif [ "$OS_TYPE" = "Darwin" ]; then
    vm_stat
else
    info "Memory metrics unavailable."
fi

echo
echo "[4] DISK UTILIZATION"

disk_percent=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

if [[ "$disk_percent" =~ ^[0-9]+$ ]]; then
    check_threshold "Root filesystem usage" "$disk_percent" "$DISK_THRESHOLD"
else
    info "Disk measurement unavailable."
fi

echo
echo "[5] PROCESS MONITORING"

process_count=$(ps -A -o pid= | wc -l | tr -d ' ')
info "Running processes: $process_count"

echo
echo "[6] SYSTEM SERVICE MONITORING"

if command -v systemctl >/dev/null 2>&1; then
    for service in ssh sshd cron; do
        if systemctl list-unit-files "${service}.service" --no-legend 2>/dev/null |
            grep -q "${service}.service"; then
            if systemctl is-active --quiet "$service"; then
                info "$service service is active."
            else
                printf '[WARNING] %s service is not active.\n' "$service"
                WARNINGS=$((WARNINGS + 1))
            fi
        fi
    done
else
    info "systemctl unavailable; service checks skipped."
fi

echo
echo "[7] AUTHENTICATION LOG MONITORING"

if command -v journalctl >/dev/null 2>&1; then
    if logs=$(journalctl --since "24 hours ago" --no-pager 2>/dev/null); then
        failed_logins=$(grep -ci "failed password" <<< "$logs" || true)
        info "Failed password events in the last 24 hours: $failed_logins"
    else
        info "Unable to read authentication logs."
    fi
else
    info "journalctl unavailable; authentication log check skipped."
fi

echo
echo "======================================"
echo "MONITORING SUMMARY"
echo "Warnings: $WARNINGS"
echo "======================================"

if [ "$WARNINGS" -gt 0 ]; then
    exit 1
fi

exit 0
