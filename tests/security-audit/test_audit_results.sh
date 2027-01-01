#!/usr/bin/env bash
set -euo pipefail
if [ "$(uname -s)" != "Linux" ]; then
    echo "SKIP: Audit result tests need Linux."
    exit 0
fi

stubs="$(mktemp -d)"
trap 'rm -rf "$stubs"' EXIT

check() {
    printf '#!/bin/sh\necho "permitrootlogin %s"\n' "$1" > "$stubs/sshd"
    printf '#!/bin/sh\necho "Status: %s"\n' "$2" > "$stubs/ufw"
    chmod +x "$stubs/sshd" "$stubs/ufw"
    output="$(PATH="$stubs:$PATH" bash scripts/security-audit/security_audit.sh)"
    grep -q "^\[$3\] SSH root login" <<< "$output"
    grep -q "^\[$3\] UFW" <<< "$output"
}

check no active PASS
check yes inactive FAIL
echo "PASS: Audit reports PASS and FAIL correctly."
