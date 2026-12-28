# Module 6: SSH & Remote Administration

## Overview

This module covers Secure Shell (SSH), remote Linux administration, SSH key-based authentication, connection troubleshooting, authentication auditing, and secure file transfers.

**Environment:**
- Client: macOS (Apple Silicon)
- Server: Ubuntu Server 24.04.5 LTS
- SSH Client: OpenSSH 10.5p1
- SSH Server: OpenSSH 9.6p1
- Virtualization: UTM

## 1. SSH Fundamentals

Commands practiced:

- `ssh -V` — Check SSH client version.
- `sshd -V` — Check SSH server version.
- `systemctl status ssh` — Inspect SSH service status.
- `systemctl is-active ssh` — Check whether SSH is running.
- `systemctl is-enabled ssh` — Check whether SSH starts at boot.
- `ss -tulpn` — Inspect listening network services.

## 2. SSH Configuration and Security

Inspected SSH server configuration and effective settings.

Important configuration files:

- `/etc/ssh/sshd_config`
- `/etc/ssh/sshd_config.d/`
- `~/.ssh/authorized_keys`
- `~/.ssh/config`

Security settings examined:

- `PasswordAuthentication`
- `PubkeyAuthentication`
- `PermitRootLogin`
- `MaxAuthTries`
- `MaxSessions`
- `LoginGraceTime`
- `ClientAliveInterval`
- `ClientAliveCountMax`

Configuration validation:

```bash
sudo sshd -t
sudo sshd -T
```

## 3. SSH Host Keys and Fingerprints

Inspected SSH host keys and verified fingerprints.

```bash
ls -l /etc/ssh/ssh_host_*
sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub
ssh-keygen -lf ~/.ssh/id_ed25519.pub
```

Private keys must remain protected and must never be shared.

## 4. SSH Key-Based Authentication

Generated and configured an ED25519 key pair on macOS.

- Private key: `~/.ssh/id_ed25519`
- Public key: `~/.ssh/id_ed25519.pub`
- Server authorized keys: `~/.ssh/authorized_keys`

Verified secure permissions:

- `.ssh` directory: `700`
- `authorized_keys`: `600`
- Private key: `600`
- Public key: `644`

Successfully tested passwordless SSH authentication.

## 5. SSH Client Configuration

Configured a reusable SSH host alias in `~/.ssh/config`.

```sshconfig
Host ubuntu-lab
    HostName 192.168.64.6
    User umar
    IdentityFile ~/.ssh/id_ed25519
    IdentitiesOnly yes
```

Connected using:

```bash
ssh ubuntu-lab
ssh -G ubuntu-lab
```

## 6. Remote Administration

Practiced executing commands remotely.

```bash
ssh ubuntu-lab 'whoami'
ssh ubuntu-lab 'hostname'
ssh ubuntu-lab 'uptime'
ssh ubuntu-lab 'df -h'
ssh ubuntu-lab 'free -h'
ssh ubuntu-lab 'ip -br addr'
ssh ubuntu-lab 'systemctl is-active ssh'
ssh ubuntu-lab 'pgrep -a sshd'
```

Used `ssh -t` when remote sudo commands required a terminal.

## 7. SSH Monitoring and Auditing

Inspected login sessions and authentication logs.

```bash
who
last -n 10
sudo lastb -n 10
sudo journalctl -u ssh --since today
```

Reviewed successful and failed authentication attempts.

## 8. Secure File Transfers

Practiced copying files using SCP.

Mac to Ubuntu:

```bash
scp ~/ssh-transfer-test.txt ubuntu-lab:~/
```

Ubuntu to Mac:

```bash
scp ubuntu-lab:~/ssh-transfer-test.txt ~/ssh-transfer-downloaded.txt
```

Verified file integrity using SHA-256:

```bash
shasum -a 256 ~/ssh-transfer-test.txt ~/ssh-transfer-downloaded.txt
```

Both files produced the same checksum.

## 9. Rsync

Checked rsync availability on macOS and Ubuntu.

Installed rsync on Ubuntu for future synchronization exercises.

```bash
rsync --version
```

## 10. Key Learning Outcomes

- Understanding SSH client and server architecture.
- Inspecting SSH configuration and security settings.
- Generating and using ED25519 SSH keys.
- Configuring passwordless SSH authentication.
- Managing SSH client aliases.
- Executing remote Linux administration commands.
- Monitoring SSH service activity and authentication logs.
- Identifying successful and failed login attempts.
- Transferring files securely with SCP.
- Verifying file integrity using SHA-256.
- Installing and checking rsync.

## Completion Status

**Module 6: SSH & Remote Administration — 80/80 tasks completed.**

Completed using a local Ubuntu Server virtual machine and a macOS SSH client.

## Recommended SSH Hardening

These are recommendations and are not recorded results from this lab. Put overrides in `/etc/ssh/sshd_config.d/00-hardening.conf`. SSH uses the first value it reads, so the early filename matters.

- `PermitRootLogin no` blocks direct root logins.
- `PasswordAuthentication no` requires another method, so confirm key login works first.
- `KbdInteractiveAuthentication no` closes the other password prompt.
- `MaxAuthTries 3` limits attempts per connection.

Keep your current session open while applying changes:

```bash
sudo sshd -t && sudo systemctl reload ssh
sudo sshd -T | grep -Ei "permitrootlogin|passwordauthentication|kbdinteractive|maxauthtries"
```

Then confirm that a second terminal can log in.
