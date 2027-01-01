#!/usr/bin/env bash

set -u

PASS=0
FAIL=0
REVIEW=0
OS_TYPE="$(uname -s)"

pass() {
    printf '[PASS] %s\n' "$1"
    PASS=$((PASS + 1))
}

fail() {
    printf '[FAIL] %s\n' "$1"
    FAIL=$((FAIL + 1))
}

review() {
    printf '[REVIEW] %s\n' "$1"
    REVIEW=$((REVIEW + 1))
}

echo "======================================"
echo "      LINUX SECURITY HARDENING"
echo "======================================"

if [ "$OS_TYPE" != "Linux" ]; then
    review "Linux-only security checks skipped on $OS_TYPE."
else
    echo
    echo "[1] SSH CONFIGURATION"

    SSH_CONFIG="/etc/ssh/sshd_config"

    if [ -r "$SSH_CONFIG" ]; then
        permit_root=$(awk '
            /^[[:space:]]*#/ {next}
            tolower($1) == "permitrootlogin" {value=tolower($2)}
            END {print value}
        ' "$SSH_CONFIG")

        password_auth=$(awk '
            /^[[:space:]]*#/ {next}
            tolower($1) == "passwordauthentication" {value=tolower($2)}
            END {print value}
        ' "$SSH_CONFIG")

        if [ "$permit_root" = "no" ]; then
            pass "SSH root login is disabled."
        elif [ -z "$permit_root" ]; then
            review "SSH PermitRootLogin is not explicitly configured."
        else
            fail "SSH root login setting is: $permit_root"
        fi

        if [ "$password_auth" = "no" ]; then
            pass "SSH password authentication is disabled."
        elif [ -z "$password_auth" ]; then
            review "SSH PasswordAuthentication is not explicitly configured."
        else
            review "SSH password authentication is enabled."
        fi
    else
        review "SSH configuration unavailable."
    fi

    echo
    echo "[2] ROOT ACCOUNT"

    if [ "$(id -u)" -eq 0 ]; then
        review "Script is running as root; audit access carefully."
    else
        pass "Script is running as a non-root user."
    fi

    echo
    echo "[3] SENSITIVE FILE PERMISSIONS"

    for file in /etc/passwd /etc/shadow /etc/ssh/sshd_config; do
        if [ -e "$file" ]; then
            permissions=$(stat -c '%a' "$file" 2>/dev/null || stat -f '%Lp' "$file" 2>/dev/null || true)

            if [ -z "$permissions" ]; then
                review "Could not inspect permissions: $file"
            elif [ "$file" = "/etc/shadow" ]; then
                if [ "$permissions" = "400" ] || [ "$permissions" = "600" ]; then
                    pass "$file permissions are restrictive ($permissions)."
                else
                    fail "$file has permissions $permissions."
                fi
            elif [ "$permissions" = "644" ] || [ "$permissions" = "600" ] || [ "$permissions" = "640" ]; then
                pass "$file permissions are acceptable ($permissions)."
            else
                review "$file has permissions $permissions; review manually."
            fi
        else
            review "$file is unavailable."
        fi
    done

    echo
    echo "[4] FIREWALL STATUS"

    if command -v ufw >/dev/null 2>&1; then
        if ufw status 2>/dev/null | grep -q "Status: active"; then
            pass "UFW firewall is active."
        else
            fail "UFW firewall is not active."
        fi
    elif command -v firewall-cmd >/dev/null 2>&1; then
        if firewall-cmd --state >/dev/null 2>&1; then
            pass "Firewalld is active."
        else
            fail "Firewalld is not active."
        fi
    else
        review "No supported firewall utility detected."
    fi

    echo
    echo "[5] AUTOMATIC SECURITY UPDATES"

    if command -v systemctl >/dev/null 2>&1; then
        if systemctl is-enabled --quiet unattended-upgrades 2>/dev/null; then
            pass "Unattended upgrades service is enabled."
        elif systemctl list-unit-files unattended-upgrades.service --no-legend 2>/dev/null | grep -q unattended-upgrades; then
            review "Unattended upgrades service is installed but not enabled."
        else
            review "Unattended upgrades service was not detected."
        fi
    else
        review "systemctl unavailable; update service check skipped."
    fi
fi

echo
echo "======================================"
echo "SECURITY HARDENING SUMMARY"
echo "PASS: $PASS"
echo "FAIL: $FAIL"
echo "REVIEW: $REVIEW"
echo "======================================"

if [ "$FAIL" -gt 0 ]; then
    exit 1
fi

exit 0
