#!/usr/bin/env bash

set -u

OS_TYPE="$(uname -s)"

echo "======================================"
echo "       LINUX SECURITY AUDIT"
echo "======================================"

echo
echo "[1] Operating System"

if [ -f /etc/os-release ]; then
    . /etc/os-release
    echo "OS: ${PRETTY_NAME:-Unknown}"
elif [ "$OS_TYPE" = "Darwin" ] && command -v sw_vers >/dev/null 2>&1; then
    echo "OS: $(sw_vers -productName) $(sw_vers -productVersion)"
    echo "INFO: macOS detected; Linux-specific checks will be skipped."
else
    echo "OS: $OS_TYPE"
fi

echo
echo "[2] Current User"
id

if [ "$OS_TYPE" != "Linux" ]; then
    echo
    echo "======================================"
    echo " Linux security checks not executed."
    echo " Run this audit on an Ubuntu/Linux host."
    echo "======================================"
    exit 0
fi

echo
echo "[3] SSH Root Login Configuration"

if command -v sshd >/dev/null 2>&1; then
    sshd -T 2>/dev/null | grep -i '^permitrootlogin ' || \
        echo "REVIEW: Unable to read effective SSH configuration"
else
    echo "INFO: SSH server is not installed"
fi

echo
echo "[4] Firewall Status"

if command -v ufw >/dev/null 2>&1; then
    ufw status
else
    echo "INFO: UFW is not installed"
fi

echo
echo "[5] Failed SSH Login Attempts"

if command -v journalctl >/dev/null 2>&1; then
    journalctl -u ssh --since "24 hours ago" --no-pager 2>/dev/null |
        grep -ci "failed password" || true
else
    echo "INFO: journalctl unavailable"
fi

echo
echo "======================================"
echo "          AUDIT COMPLETED"
echo "======================================"
