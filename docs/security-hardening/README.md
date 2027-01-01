# Linux Security Hardening Validator

A Bash-based, read-only Linux security auditing utility.

## Security checks

- SSH root login configuration
- SSH password authentication
- Root execution context
- Sensitive file permissions
- UFW or Firewalld status
- Automatic security update service

## Requirements

- Bash
- Linux operating system
- Standard Linux utilities
- Optional: SSH, UFW, Firewalld and systemd

## Usage

Run:

    bash scripts/security-hardening/security_hardening.sh

## Automated tests

Run:

    bash tests/security-hardening/test_security_hardening.sh

## Results

The audit reports:

- PASS: Configuration meets the check.
- FAIL: A security issue was detected.
- REVIEW: Manual inspection is recommended.

The script exits with status 1 when failures are detected.

## Safety

This utility only reads system configuration. It does not modify SSH settings, firewall rules, file permissions or update services.

Linux-specific checks are skipped on macOS.

## Privileges

Run with sudo to read SSH and firewall settings.
