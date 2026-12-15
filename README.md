# Linux Administration & DevOps Security Lab

A practical Linux administration and security repository documenting system configuration, server operations, network management, security controls, and DevOps-related workflows using Ubuntu Server.

The repository contains structured technical modules, command references, configuration examples, execution results, troubleshooting procedures, and documented infrastructure exercises performed in a virtual Linux environment.

## Environment

| Component | Configuration |
|---|---|
| Operating System | Ubuntu Server 24.04.5 LTS |
| Architecture | ARM64 (aarch64) |
| Virtualization | UTM |
| Host Machine | macOS |
| Remote Administration | SSH |
| Shell | Bash |

## Technical Roadmap

The repository is organized into 15 modules covering Linux system administration, security, storage, automation, and DevOps tooling.

| # | Module | Status |
|---|---|---|
| 01 | Linux Fundamentals | Completed |
| 02 | Files and Directories | Completed |
| 03 | Users, Groups and Permissions | Completed |
| 04 | Process Management | Completed |
| 05 | systemd and Services | Completed |
| 06 | SSH and Remote Administration | Completed |
| 07 | Networking | Completed |
| 08 | Firewall and Linux Security | Completed |
| 09 | Package Management | Completed |
| 10 | Storage and Filesystems | Completed |
| 11 | Logs and Monitoring | Completed |
| 12 | Bash Scripting and Automation | Completed |
| 13 | Backup and Recovery | Partially Completed |
| 14 | Nginx and Web Servers | Completed |
| 15 | DevOps Tools | Completed |

## Technical Coverage

### 01. Linux Fundamentals

- System information and identification.
- Linux command-line operations.
- User and group identity.
- Filesystem navigation.
- Essential Linux administration commands.

### 02. Files and Directories

- File and directory management.
- Permissions and ownership.
- Numeric and symbolic permissions.
- Hard links and symbolic links.
- File discovery using `find`.
- Filtering, sorting, and counting files.

### 03. Users, Groups and Permissions

- User and group administration.
- UID and GID investigation.
- Primary and supplementary groups.
- Login shells and home directories.
- Password and account management.
- User and group inventory.

### 04. Process Management

- Process inspection and monitoring.
- Process IDs and signals.
- Process priorities.
- Foreground and background jobs.
- Process management commands.

### 05. systemd and Services

- systemd service management.
- Unit files and service configuration.
- Service status inspection.
- Service troubleshooting.
- Boot-time service configuration.
- Journal inspection.

### 06. SSH and Remote Administration

- SSH server configuration.
- SSH key-based authentication.
- Remote server administration.
- SSH security configuration.
- Connectivity troubleshooting.

### 07. Networking

- Network interface configuration.
- IP address investigation.
- Routing and DNS inspection.
- Connectivity testing.
- Network troubleshooting.

### 08. Firewall and Linux Security

- UFW installation and configuration.
- Incoming and outgoing firewall rules.
- SSH access protection.
- Fail2ban installation and configuration.
- Firewall and security verification.

### 09. Package Management

- APT and DPKG operations.
- Package installation and removal.
- Repository configuration.
- Dependency management.
- Package version inspection.
- Package logs and troubleshooting.
- Snap package management.

### 10. Storage and Filesystems

- Disk and partition inspection.
- Filesystem and storage management.
- Mounting and unmounting storage.
- Disk space and inode monitoring.
- Swap and LVM fundamentals.
- Storage troubleshooting.

### 11. Logs and Monitoring

- System logs and journal analysis.
- Log inspection and filtering.
- Resource and process monitoring.
- Service and system diagnostics.
- Troubleshooting using system evidence.

### 12. Bash Scripting and Automation

- Bash scripting fundamentals.
- Variables, conditions, loops, and functions.
- Exit codes and input validation.
- Automation scripts and scheduled tasks.
- Script testing and troubleshooting.

### 13. Backup and Recovery

- Backup fundamentals and file-level backups.
- Archive creation, compression, and verification.
- Backup integrity checks and recovery procedures.
- Advanced rsync and automated retention exercises remain outstanding.

### 14. Nginx and Web Servers

- Nginx installation and configuration.
- Server blocks and virtual hosts.
- Access controls and web server security.
- TLS and HTTPS configuration.
- Reverse proxy operations and troubleshooting.

### 15. DevOps Tools

- Git and GitHub workflows.
- Build and validation scripts.
- GitHub Actions CI pipeline.
- Docker images, containers, networking, and volumes.
- Docker Compose and Ansible fundamentals.
- Deployment automation and end-to-end validation.

## Repository Structure

```text
linux-devops-security-lab/
├── 01-linux-fundamentals/
│   └── README.md
├── 02-files-and-directories/
│   └── README.md
├── 03-users-groups-permissions/
│   └── README.md
├── 04-process-management/
│   └── README.md
├── 05-systemd-services/
│   └── README.md
├── 06-ssh-remote-administration/
│   └── README.md
├── 07-networking/
│   └── README.md
├── 08-firewall-linux-security/
│   └── README.md
├── 09-package-management/
│   └── README.md
├── 10-storage-and-filesystems/
│   └── README.md
├── 11-logs-and-monitoring/
│   └── README.md
├── 12-bash-scripting-and-automation/
│   └── README.md
├── 13-backup-and-recovery/
│   └── README.md
├── 14-nginx-and-web-servers/
│   └── README.md
├── 15-devops-tools/
│   └── README.md
├── .gitignore
└── README.md
```

Each module maintains its own README with practical exercises, commands, configuration examples, results, and troubleshooting notes.

## Documentation Standards

Practical exercises are documented using a consistent technical structure:

1. **Objective** — The administrative task or system configuration being addressed.
2. **Commands and Tools** — Linux commands and utilities involved.
3. **Implementation** — Configuration and execution procedures.
4. **Results** — Observed command output and system behavior.
5. **Technical Explanation** — Description of the configuration and its effect.
6. **Troubleshooting** — Errors encountered, diagnostic steps, and resolutions.

This structure provides a consistent reference for system administration procedures and configuration changes.

## Project Objectives

The repository focuses on developing and documenting capabilities in:

- Linux server administration.
- User, group, and permission management.
- Process and service operations.
- SSH and remote system administration.
- Linux networking and firewall configuration.
- Server security and access controls.
- Storage and filesystem management.
- Bash automation and operational scripting.
- Backup, monitoring, and recovery procedures.
- DevOps tools and infrastructure workflows.

## Project Status

Modules 01–12 and 14–15 have completed their core practical work and documentation.
Module 13 contains verified backup, archive, integrity, and recovery exercises;
advanced rsync and automated backup-retention exercises remain outstanding.

The repository contains 15 structured modules. Documentation and Git finalization
are being completed as the final repository milestone.

## Author

**Umar Arshad**

GitHub: [umararshad0](https://github.com/umararshad0)

Repository: [linux-devops-security-lab](https://github.com/umararshad0/linux-devops-security-lab)
