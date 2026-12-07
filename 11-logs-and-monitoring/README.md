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

- [ ] 01. Inspect the `/var/log` directory.
- [ ] 02. Identify important system log files.
- [ ] 03. Inspect logging-related running processes.
- [ ] 04. Identify the system logging service.
- [ ] 05. Review the system logging architecture.

### Section 2 — Journalctl Fundamentals

- [ ] 06. Display recent system journal entries.
- [ ] 07. Display journal entries from the current boot.
- [ ] 08. Display journal entries from the previous boot, if available.
- [ ] 09. Filter journal entries by priority.
- [ ] 10. Filter journal entries by time range.
- [ ] 11. Display journal entries for a specific systemd unit.
- [ ] 12. Inspect journal storage usage.

### Section 3 — Systemd Service Logs

- [ ] 13. Inspect the systemd journal service.
- [ ] 14. Review SSH service logs.
- [ ] 15. Review cron service logs.
- [ ] 16. Inspect system service failures.
- [ ] 17. Identify failed systemd units.
- [ ] 18. Investigate a service using journalctl.

### Section 4 — Authentication and SSH Logs

- [ ] 19. Locate authentication-related log files.
- [ ] 20. Inspect recent authentication events.
- [ ] 21. Review successful login activity.
- [ ] 22. Review failed authentication attempts.
- [ ] 23. Inspect SSH authentication events.
- [ ] 24. Identify login history using system utilities.

### Section 5 — Kernel Logs

- [ ] 25. Display kernel messages using dmesg.
- [ ] 26. Filter kernel messages by priority.
- [ ] 27. Inspect hardware-related messages.
- [ ] 28. Review storage and filesystem messages.
- [ ] 29. Investigate kernel warnings and errors.

### Section 6 — Log Files and Permissions

- [ ] 30. Inspect log file sizes.
- [ ] 31. Examine the syslog file, if present.
- [ ] 32. Inspect authentication log permissions.
- [ ] 33. Identify log file ownership.
- [ ] 34. Inspect application and service logs.
- [ ] 35. Identify log files consuming the most space.

### Section 7 — Log Rotation

- [ ] 36. Inspect logrotate installation.
- [ ] 37. Review the main logrotate configuration.
- [ ] 38. Inspect individual logrotate rules.
- [ ] 39. Perform a logrotate configuration check.
- [ ] 40. Perform a logrotate debug run.

### Section 8 — Monitoring and Disk Usage

- [ ] 41. Inspect system journal disk usage.
- [ ] 42. Review journal retention settings.
- [ ] 43. Monitor log growth.
- [ ] 44. Inspect system resource usage.
- [ ] 45. Review system activity and monitoring tools.

### Section 9 — Troubleshooting and Verification

- [ ] 46. Investigate a system service warning.
- [ ] 47. Analyze a failed service using journalctl.
- [ ] 48. Investigate authentication-related events.
- [ ] 49. Verify logging service operation.
- [ ] 50. Perform a final logging and monitoring review.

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
