#!/usr/bin/env bash

set -u

if [ "${1:-}" = "--help" ]; then
    echo "Usage: bash scripts/security-audit/security_audit.sh [--help]"
    echo "Read-only Linux security audit."
    exit 0
fi

PASS_COUNT=0
FAIL_COUNT=0
REVIEW_COUNT=0
INFO_COUNT=0

report_result() {
    local status="$1"
    local message="$2"

    printf '[%s] %s\n' "$status" "$message"

    case "$status" in
        PASS) PASS_COUNT=$((PASS_COUNT + 1)) ;;
        FAIL) FAIL_COUNT=$((FAIL_COUNT + 1)) ;;
        REVIEW) REVIEW_COUNT=$((REVIEW_COUNT + 1)) ;;
        INFO) INFO_COUNT=$((INFO_COUNT + 1)) ;;
    esac
}

print_summary() {
    echo
    echo "========== AUDIT SUMMARY =========="
    echo "PASS: $PASS_COUNT"
    echo "FAIL: $FAIL_COUNT"
    echo "REVIEW: $REVIEW_COUNT"
    echo "INFO: $INFO_COUNT"
    echo "==================================="
}

OS_TYPE="$(uname -s)"

echo "======================================"
echo "       LINUX SECURITY AUDIT"
echo "======================================"

echo
echo "[1] Operating System"

if [ -f /etc/os-release ]; then
    . /etc/os-release
    report_result PASS "Operating system: ${PRETTY_NAME:-Unknown}"
elif [ "$OS_TYPE" = "Darwin" ] && command -v sw_vers >/dev/null 2>&1; then
    report_result INFO "Operating system: $(sw_vers -productName) $(sw_vers -productVersion)"
    report_result INFO "macOS detected; Linux checks will be skipped."
else
    echo "OS: $OS_TYPE"
fi

echo
echo "[2] Current User"
report_result PASS "Current user: $(id -un)"

if [ "$OS_TYPE" != "Linux" ]; then
    echo
    echo "======================================"
    report_result INFO "Linux security checks were not executed on this platform."
    print_summary
    echo "======================================"
    exit 0
fi

echo
echo "[3] SSH Root Login Configuration"

SSHD_BIN="$(command -v sshd || echo /usr/sbin/sshd)"
if [ ! -x "$SSHD_BIN" ]; then
    report_result INFO "SSH server is not installed"
elif ! settings="$("$SSHD_BIN" -T 2>/dev/null)"; then
    report_result REVIEW "Unable to read effective SSH configuration"
elif grep -qx "permitrootlogin no" <<< "$settings"; then
    report_result PASS "SSH root login is disabled"
else
    report_result FAIL "SSH root login is not fully disabled"
fi

echo
echo "[4] Firewall Status"

if ! command -v ufw >/dev/null 2>&1; then
    report_result INFO "UFW is not installed"
elif ! status="$(ufw status 2>/dev/null)"; then
    report_result REVIEW "Unable to read UFW status (try sudo)"
elif grep -q "Status: active" <<< "$status"; then
    report_result PASS "UFW is active"
else
    report_result FAIL "UFW is not active"
fi

echo
echo "[5] Failed SSH Login Attempts"

if ! command -v journalctl >/dev/null 2>&1; then
    report_result INFO "journalctl unavailable"
elif logs="$(journalctl -u ssh -u sshd --since "24 hours ago" --no-pager 2>/dev/null)"; then
    count="$(grep -ci "failed password" <<< "$logs" || true)"
    report_result INFO "Failed password events visible to this user: $count"
else
    report_result REVIEW "Unable to read SSH logs"
fi

echo
echo "======================================"
echo "          AUDIT COMPLETED"
print_summary
echo "======================================"
