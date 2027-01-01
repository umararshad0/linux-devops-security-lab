#!/usr/bin/env bash
set -euo pipefail
for script in scripts/*/*.sh; do
    output="$(bash "$script" --help)"
    grep -q "^Usage:" <<< "$output"
done
echo "PASS: All scripts support --help."
