
# Module 08 — Firewall & Linux Security

## Overview

This module covers Linux firewall administration and SSH protection on Ubuntu Server 24.04.5 LTS.

## 1. UFW Installation and Initial Checks

Installed UFW and checked its version and status.

```bash
sudo apt update
sudo apt install ufw -y
sudo ufw version
sudo ufw status verbose
```

## 2. Default Firewall Policies

Configured secure default policies:

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
```

Incoming connections are denied unless explicitly permitted. Outgoing connections are allowed.

## 3. SSH Protection

Allowed SSH before enabling the firewall to avoid losing remote access.

```bash
sudo ufw allow OpenSSH
sudo ufw enable
sudo ufw status verbose
```

Later, configured SSH rate limiting:

```bash
sudo ufw limit ssh
sudo ufw status numbered
```

Verified a fresh SSH connection from the Mac.

**Important:** Keep an existing SSH session open and verify a second connection before changing remote firewall rules.

## 4. Firewall Rule Management

Practiced adding and removing rules.

```bash
sudo ufw allow 8080/tcp
sudo ufw delete allow 8080/tcp

sudo ufw deny 9090/tcp
sudo ufw delete deny 9090/tcp

sudo ufw reject 9091/tcp
sudo ufw delete reject 9091/tcp
```

Reviewed rules:

```bash
sudo ufw status numbered
sudo ufw show added
```

## 5. Network Ports and Services

Inspected listening ports and services:

```bash
sudo ss -tulpn
sudo ss -tulpn | grep ':8000'
sudo ufw app list
sudo ufw app info OpenSSH
sudo ufw app info CUPS
```

Confirmed SSH listens on port 22. CUPS was listening only on localhost, so no external firewall rule was required.

## 6. Firewall Configuration and Logging

Reviewed firewall settings:

```bash
grep '^LOGLEVEL=' /etc/ufw/ufw.conf
grep '^IPV6=' /etc/default/ufw
sudo cat /etc/default/ufw
sudo journalctl -k --since "30 minutes ago" --no-pager | grep -i UFW
```

IPv6 firewall support was enabled. Firewall logging was set to low.

## 7. Fail2ban Installation

Installed and verified Fail2ban:

```bash
sudo apt update
sudo apt install fail2ban -y
fail2ban-client --version
sudo systemctl status fail2ban --no-pager
```

Confirmed the SSH jail was enabled:

```bash
sudo fail2ban-client status
sudo fail2ban-client status sshd
```

## 8. Fail2ban SSH Protection

Inspected the SSH jail settings:

```bash
sudo fail2ban-client get sshd maxretry
sudo fail2ban-client get sshd bantime
sudo fail2ban-client get sshd findtime
```

Observed runtime settings:

| Setting | Value |
|---|---:|
| Maximum retries | 5 |
| Detection window | 600 seconds |
| Ban duration | 600 seconds |

Five failed attempts within the ten-minute detection window can trigger a ten-minute ban.

Inspected configuration overrides:

```bash
ls -la /etc/fail2ban/
ls -la /etc/fail2ban/jail.d/
sudo cat /etc/fail2ban/jail.d/defaults-debian.conf
```

The Debian defaults used:

- `nftables` ban action
- `systemd` log backend
- SSH jail enabled

Validated the configuration:

```bash
sudo fail2ban-client -t
```

The configuration test completed successfully. An `allowipv6` warning appeared because Fail2ban automatically selected its default `auto` setting.

## 9. Final Security Verification

Checked firewall status:

```bash
sudo ufw status verbose
```

Checked Fail2ban:

```bash
sudo fail2ban-client status sshd
sudo systemctl is-enabled fail2ban
sudo systemctl is-active fail2ban
sudo systemctl status fail2ban --no-pager
```

Final observed state:

- UFW active
- Default incoming policy: deny
- Default outgoing policy: allow
- SSH port 22 rate-limited for IPv4 and IPv6
- Fail2ban enabled at boot
- Fail2ban service active
- SSH jail active
- No failed attempts or banned IPs during verification

## Key Learnings

- A firewall controls network traffic according to configured rules.
- UFW provides a straightforward interface for managing Linux firewall rules.
- SSH access should be explicitly protected before enabling a firewall.
- Rate limiting reduces repeated connection attempts.
- Fail2ban monitors authentication events and can ban offending IP addresses.
- `nftables` can enforce Fail2ban bans.
- Firewall and authentication logs are useful for troubleshooting.

## Lab Environment

- OS: Ubuntu Server 24.04.5 LTS
- Architecture: ARM64
- Virtualization: UTM / QEMU
- Firewall: UFW
- Intrusion prevention: Fail2ban
- Remote administration: OpenSSH

