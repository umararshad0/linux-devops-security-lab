#!/usr/bin/env bash
set -euo pipefail
output="$(bash scripts/security-audit/security_audit.sh)"
grep -q "AUDIT SUMMARY" <<< "$output"
echo "PASS: Security audit prints a summary."
