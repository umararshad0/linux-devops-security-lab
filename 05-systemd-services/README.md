# Module 5 — systemd Services

## Overview

This module covers practical Linux service management and monitoring using `systemd` on Ubuntu Server 24.04 LTS.

The goal was to understand how Linux starts, manages, monitors, and troubleshoots background services and processes.

## Learning Objectives

- Understand systemd and service units.
- Check service status and startup configuration.
- Start, stop, restart, and reload services.
- Inspect service dependencies and configuration files.
- Monitor system and service logs.
- Inspect processes, process ownership, and resource usage.
- Understand SSH service and socket activation.
- Monitor active users, login history, and authentication attempts.
- Verify service health and restart information.

## 1. Service Management

Commands practised:

```bash
systemctl status ssh
systemctl is-active ssh
systemctl is-enabled ssh
systemctl start <service>
systemctl stop <service>
systemctl restart <service>
systemctl reload <service>
systemctl enable <service>
systemctl disable <service>
systemctl enable --now <service>
systemctl disable --now <service>
```

## 2. Listing and Inspecting Services

```bash
systemctl list-units --type=service
systemctl list-units --type=service --state=running
systemctl list-unit-files --type=service
systemctl --failed
systemctl list-units --type=service --state=failed
systemctl cat ssh
systemctl show ssh
systemctl get-default
systemctl list-dependencies graphical.target
systemctl list-dependencies ssh
```

Important concepts:

- **enabled:** configured to start automatically.
- **disabled:** not configured for automatic startup.
- **static:** cannot be enabled directly in the usual way.
- **masked:** prevented from being started.
- **active (running):** service is currently running.
- **failed:** service encountered an error.

## 3. Logs and Troubleshooting

Used `journalctl` to inspect system and service logs.

```bash
journalctl -n 20
journalctl -u ssh -n 20
journalctl -u ssh -f
journalctl -u ssh --since today
journalctl -u ssh -p warning --since today
journalctl -p warning --since today -n 20
journalctl -p err --since today -n 20
journalctl -p crit --since today
```

Learned to filter logs by:

- Service
- Time period
- Priority level
- Authentication events

## 4. System Resource Monitoring

Commands practised:

```bash
uptime
free -h
df -h
lscpu
top
pstree -p
```

These commands help inspect system load, memory, storage, CPU information, and process hierarchy.

## 5. Process Management and Inspection

```bash
ps -u umar
ps -u labuser
ps aux
ps auxf
ps -fp <PID>
pgrep -a sshd
pgrep -u umar -a
pgrep -u umar | wc -l
pgrep -u labuser | wc -l
ps -eo user= | sort | uniq -c | sort -nr | head -10
```

Important concepts:

- PID: Process ID.
- PPID: Parent Process ID.
- UID: User ID.
- Process ownership.
- Parent and child processes.
- Process hierarchy.
- Process counts by user.

## 6. SSH Service and Socket Management

Inspected the SSH server and its systemd socket.

```bash
systemctl status ssh
systemctl status ssh.socket
systemctl cat ssh.socket
systemctl show ssh -p MainPID -p ActiveState -p SubState -p UnitFileState
systemctl show ssh -p ActiveEnterTimestamp
systemctl show ssh -p NRestarts
systemctl show ssh -p Result
```

Network inspection:

```bash
sudo ss -tulpn | grep ':22'
sudo lsof -i :22
```

Learned:

- SSH listens on TCP port 22.
- IPv4 and IPv6 listeners.
- Socket activation.
- The relationship between `ssh.socket` and `ssh.service`.
- Identifying processes using a network port.

## 7. User Sessions and Login Auditing

```bash
who
w
last -n 10
sudo lastb -n 10
```

These commands help inspect current sessions, login history, and recorded failed login attempts.

## 8. SSH Authentication Auditing

```bash
sudo journalctl -u ssh --since today
sudo journalctl -u ssh --since today | grep -c "Failed password"
sudo journalctl -u ssh --since today | grep -c "Accepted password"
sudo journalctl -u ssh --since today | grep -iE "failed|failure|invalid"
sudo journalctl -u ssh --since today | grep -E "Accepted password|Failed password"
```

Practical observation:

- Identified successful SSH logins for `umar` and `labuser`.
- Found one failed password attempt for `labuser`.
- Confirmed that a successful login followed the failed attempt.
- Learned why authentication logs are important for security monitoring.

## 9. Service Health Verification

Checked:

- Main service PID.
- Active and running state.
- Service startup timestamp.
- Restart count.
- Service execution result.
- Whether SSH is enabled at boot.

Example:

```bash
systemctl show ssh -p MainPID
systemctl show ssh -p NRestarts
systemctl show ssh -p Result
systemctl is-enabled ssh
systemctl is-enabled ssh.socket
```

## Key Takeaways

After completing this module, I can:

1. Inspect and manage Linux services with `systemctl`.
2. Understand service states and startup configuration.
3. Read and filter logs with `journalctl`.
4. Inspect processes and their relationships.
5. Monitor system resources.
6. Understand SSH service and socket behaviour.
7. Inspect active login sessions and historical logins.
8. Identify and investigate failed SSH authentication attempts.
9. Verify service health and startup behaviour.

## Learning Environment

- Operating System: Ubuntu Server 24.04 LTS
- Architecture: ARM64
- Virtualization: UTM
- Administration: SSH from macOS Terminal
- Service manager: systemd

## Module Status

**Completed — 60 practical tasks.**

Next module: **Module 6 — SSH & Remote Administration**.