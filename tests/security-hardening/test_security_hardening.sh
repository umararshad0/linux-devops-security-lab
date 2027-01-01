#!/usr/bin/env bash

set -euo pipefail

SCRIPT="scripts/security-hardening/security_hardening.sh"

echo "Testing security hardening..."

bash -n "$SCRIPT"

# Exit status 1 means findings were reported, which depends on the host.
status=0
output="$(bash "$SCRIPT")" || status=$?

if [ "$status" -gt 1 ]; then
    echo "FAIL: Script exited with status $status"
    exit 1
fi

for section in \
    "LINUX SECURITY HARDENING" \
    "SECURITY HARDENING SUMMARY" \
    "PASS:" \
    "FAIL:" \
    "REVIEW:"
do
    if ! grep -q "$section" <<< "$output"; then
        echo "FAIL: Missing output: $section"
        exit 1
    fi
done

if [[ "$(uname -s)" == "Darwin" ]]; then
    grep -q "Linux-only security checks skipped on Darwin" <<< "$output"
fi

if [[ "$(uname -s)" == "Linux" ]]; then
    stubs="$(mktemp -d)"
    trap 'rm -rf "$stubs"' EXIT
    printf '#!/bin/sh\necho "permitrootlogin yes"\necho "passwordauthentication no"\n' > "$stubs/sshd"
    printf '#!/bin/sh\nexit 1\n' > "$stubs/ufw"
    chmod +x "$stubs/sshd" "$stubs/ufw"
    output="$(PATH="$stubs:$PATH" bash "$SCRIPT" || true)"
    grep -q "FAIL.*root login setting is: yes" <<< "$output"
    grep -q "REVIEW.*Unable to read UFW status" <<< "$output"
fi

echo "PASS: Security hardening output validated."
echo "PASS: Script syntax validated."
