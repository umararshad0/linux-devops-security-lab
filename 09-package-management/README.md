# Module 09 — Linux Package Management

## Overview

This module covers package management and software maintenance on Ubuntu Server 24.04 LTS (ARM64).

The practical exercises focused on APT, DPKG, package repositories, dependency management, package installation and removal, Snap, package logs, and troubleshooting.

## Environment

- OS: Ubuntu Server 24.04.5 LTS
- Architecture: ARM64 (aarch64)
- Package manager: APT 2.8.4
- Snap: 2.78
- Repository: Ubuntu Ports

## 1. APT Fundamentals

Check APT version:

```bash
apt --version
```

Display operating system information:

```bash
cat /etc/os-release
```

Inspect repository configuration:

```bash
cat /etc/apt/sources.list.d/ubuntu.sources
```

Inspect repository priorities:

```bash
sudo apt-cache policy
```

Update package indexes:

```bash
sudo apt update
```

List available upgrades:

```bash
apt list --upgradable
```

Count installed packages:

```bash
dpkg --list | grep -c '^ii'
```

## 2. Package Information

Inspect package details:

```bash
apt show curl
```

Check installed package status:

```bash
dpkg -s curl
```

Identify the package owning an executable:

```bash
dpkg -S "$(which curl)"
```

Inspect dependencies:

```bash
apt depends curl
```

Inspect reverse dependencies:

```bash
apt rdepends curl
```

List manually installed packages:

```bash
apt-mark showmanual
```

List automatically installed packages:

```bash
apt-mark showauto
```

List installed packages:

```bash
apt list --installed
```

## 3. Package Versions and Repositories

List available package versions:

```bash
apt-cache madison curl
```

Inspect installed and candidate versions:

```bash
apt-cache policy curl
```

Display package download information without downloading:

```bash
apt-get --print-uris download curl
```

## 4. Installing and Removing Packages

Install a package:

```bash
sudo apt install tree
```

Verify its version:

```bash
tree --version
```

Inspect package status:

```bash
dpkg -s tree
```

List installed package files:

```bash
dpkg -L tree
```

Inspect the manual:

```bash
man tree
```

Simulate package removal:

```bash
sudo apt remove --simulate tree
```

Remove a package:

```bash
sudo apt remove tree
```

Reinstall a package:

```bash
sudo apt install tree
```

## 5. Package Logs

Inspect APT logs:

```bash
ls -lh /var/log/apt/
```

Search installation history:

```bash
grep -i "install tree" /var/log/apt/history.log
```

Inspect recent installation output:

```bash
sudo tail -30 /var/log/apt/term.log
```

## 6. Downloading and Inspecting DEB Packages

Download without installing:

```bash
apt download jq
```

Inspect downloaded files:

```bash
ls -lh *.deb
```

Inspect package metadata:

```bash
dpkg-deb --info jq_1.7.1-3ubuntu0.24.04.3_arm64.deb
```

List archive contents:

```bash
dpkg-deb --contents jq_1.7.1-3ubuntu0.24.04.3_arm64.deb
```

Verify installation status:

```bash
dpkg -s jq
```

Calculate SHA-256 checksum:

```bash
sha256sum jq_1.7.1-3ubuntu0.24.04.3_arm64.deb
```

## 7. Package Maintenance

Check package cache size:

```bash
sudo du -sh /var/cache/apt/archives/
```

Inspect cached packages:

```bash
ls -lh /var/cache/apt/archives/
```

Simulate removal of unnecessary dependencies:

```bash
sudo apt autoremove --simulate
```

Check held packages:

```bash
apt-mark showhold
```

## 8. Snap Package Management

Check Snap version:

```bash
snap version
```

List installed Snap packages:

```bash
snap list
```

## 9. Package Troubleshooting

Check dependency consistency:

```bash
sudo apt-get check
```

Audit package installation state:

```bash
sudo dpkg --audit
```

## Key Concepts Learned

- APT manages packages and dependencies on Ubuntu.
- DPKG handles Debian package installation and package database operations.
- Repository priorities determine which package versions APT selects.
- Manual and automatic package markings affect dependency cleanup.
- `apt download` retrieves packages without installing them.
- `.deb` archives can be inspected before installation.
- Package checksums help verify file integrity.
- APT history and terminal logs help investigate package changes.
- Simulation commands help preview potentially destructive operations.
- Snap provides an alternative package management system.

## Practical Results

- Successfully inspected Ubuntu package repositories.
- Updated APT package indexes.
- Investigated package versions and dependencies.
- Installed, removed, and reinstalled `tree`.
- Downloaded and inspected the `jq` Debian package.
- Calculated a SHA-256 checksum.
- Inspected APT logs and package cache.
- Checked Snap availability.
- Verified package dependency consistency.
- Completed the DPKG audit without reported issues.

## Completion Status

**Module 09 — Package Management & Updates: Completed**

Total practical tasks: 50

Operating system: Ubuntu Server 24.04.5 LTS (ARM64)
