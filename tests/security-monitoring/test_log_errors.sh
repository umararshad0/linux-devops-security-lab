#!/usr/bin/env bash
set -euo pipefail
stubs="$(mktemp -d)"
trap 'rm -rf "$stubs"' EXIT
printf '#!/bin/sh\nexit 1\n' > "$stubs/journalctl"
chmod +x "$stubs/journalctl"
output="$(PATH="$stubs:$PATH" bash scripts/security-monitoring/system_monitor.sh || true)"
grep -q "Unable to read authentication logs" <<< "$output"
echo "PASS: Log read errors are reported."
