# Module 11 — Logs and Monitoring

## Overview

This module covers Linux logging, system monitoring, log management, and troubleshooting on Ubuntu Server 24.04.5 LTS (ARM64).

The practical exercises focus on systemd journal management, service logs, authentication events, SSH activity, kernel messages, log files, log rotation, and monitoring techniques.

A total of 50 practical tasks are planned.

## Environment

- OS: Ubuntu Server 24.04.5 LTS
- Architecture: ARM64 (aarch64)
- Hostname: `umar-server`
- User: `umar`
- Virtualization: UTM on Apple Silicon Mac
- Shell: Bash

## Learning Objectives

- Understand Linux logging architecture.
- Inspect and filter system journal entries.
- Analyze systemd service logs.
- Review authentication and SSH events.
- Inspect kernel messages.
- Understand `/var/log` structure.
- Manage log file permissions.
- Understand log rotation and retention.
- Monitor journal and log disk usage.
- Troubleshoot system and service issues.

## Practical Roadmap

### Section 1 — Logging Fundamentals

- [x] 01. Inspect the `/var/log` directory.
- [x] 02. Identify important system log files.
- [x] 03. Inspect logging-related running processes.
- [x] 04. Identify the system logging service.
- [x] 05. Review the system logging architecture.

### Section 2 — Journalctl Fundamentals

- [x] 06. Display recent system journal entries.
- [x] 07. Display journal entries from the current boot.
- [x] 08. Display journal entries from the previous boot, if available.
- [x] 09. Filter journal entries by priority.
- [x] 10. Filter journal entries by time range.
- [x] 11. Display journal entries for a specific systemd unit.
- [x] 12. Inspect journal storage usage.

### Section 3 — Systemd Service Logs

- [x] 13. Inspect the systemd journal service.
- [x] 14. Review SSH service logs.
- [x] 15. Review cron service logs.
- [x] 16. Inspect system service failures.
- [x] 17. Identify failed systemd units.
- [x] 18. Investigate a service using journalctl.

### Section 4 — Authentication and SSH Logs

- [x] 19. Locate authentication-related log files.
- [x] 20. Inspect recent authentication events.
- [x] 21. Review successful login activity.
- [x] 22. Review failed authentication attempts.
- [x] 23. Inspect SSH authentication events.
- [x] 24. Identify login history using system utilities.

### Section 5 — Kernel Logs

- [x] 25. Display kernel messages using dmesg.
- [x] 26. Filter kernel messages by priority.
- [x] 27. Inspect hardware-related messages.
- [x] 28. Review storage and filesystem messages.
- [x] 29. Investigate kernel warnings and errors.

### Section 6 — Log Files and Permissions

- [x] 30. Inspect log file sizes.
- [x] 31. Examine the syslog file, if present.
- [x] 32. Inspect authentication log permissions.
- [x] 33. Identify log file ownership.
- [x] 34. Inspect application and service logs.
- [x] 35. Identify log files consuming the most space.

### Section 7 — Log Rotation

- [x] 36. Inspect logrotate installation.
- [x] 37. Review the main logrotate configuration.
- [x] 38. Inspect individual logrotate rules.
- [x] 39. Perform a logrotate configuration check.
- [x] 40. Perform a logrotate debug run.

### Section 8 — Monitoring and Disk Usage

- [x] 41. Inspect system journal disk usage.
- [x] 42. Review journal retention settings.
- [x] 43. Monitor log growth.
- [x] 44. Inspect system resource usage.
- [x] 45. Review system activity and monitoring tools.

### Section 9 — Troubleshooting and Verification

- [x] 46. Investigate a system service warning.
- [x] 47. Analyze a failed service using journalctl.
- [x] 48. Investigate authentication-related events.
- [x] 49. Verify logging service operation.
- [x] 50. Perform a final logging and monitoring review.

## Safety Considerations

- Prioritize read-only inspection commands.
- Avoid deleting system logs during routine exercises.
- Do not expose passwords, authentication tokens, or sensitive log data.
- Review configuration changes before applying them.
- Use controlled tests when investigating logging behavior.

## Practical Results

To be updated as the 50 practical tasks are completed.

## Completion Status

- [ ] 50 practical tasks completed
- [ ] Practical results documented
- [ ] Screenshots organized
- [ ] Documentation reviewed
- [ ] Changes committed to Git
- [ ] Changes pushed to GitHub

---

**Module 11 Status: Planned**
