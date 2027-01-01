# Linux System Health Monitoring

A Bash-based Linux monitoring utility.

## Features
- CPU utilization monitoring
- Memory utilization monitoring
- Disk usage monitoring
- Running process count
- Systemd service checks
- Failed SSH login event monitoring
- Configurable resource thresholds

## Requirements
- Bash
- Standard Linux utilities
- Linux /proc filesystem
- systemd and journalctl for optional checks

## Usage

Run:

    bash scripts/security-monitoring/system_monitor.sh

## Custom thresholds

    CPU_THRESHOLD=90 MEMORY_THRESHOLD=85 DISK_THRESHOLD=90 bash scripts/security-monitoring/system_monitor.sh

## Tests

    bash tests/security-monitoring/test_system_monitor.sh

The utility is intended as a lightweight monitoring tool, not a replacement for production monitoring platforms.
