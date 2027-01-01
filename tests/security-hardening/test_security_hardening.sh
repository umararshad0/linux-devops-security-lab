#!/usr/bin/env bash

set -euo pipefail

SCRIPT="scripts/security-hardening/security_hardening.sh"

echo "Testing security hardening..."

bash -n "$SCRIPT"

output="$(bash "$SCRIPT")"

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

echo "PASS: Security hardening output validated."
echo "PASS: Script syntax validated."
