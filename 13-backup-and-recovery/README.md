# Module 13 — Backup and Recovery

## Overview

This module covers Linux backup and recovery practices, file-level backups, directory backups, archiving, compression, synchronization, backup integrity, recovery procedures, automation, retention policies, and disaster recovery planning.

The practical exercises use controlled test data and non-destructive operations wherever possible.

## Environment

| Component | Configuration |
|---|---|
| Operating System | Ubuntu Server 24.04.5 LTS |
| Architecture | ARM64 (aarch64) |
| Hostname | umar-server |
| User | umar |
| Virtualization | UTM on Apple Silicon Mac |
| Shell | Bash |

## Practical Roadmap

### Section 1 — Backup Fundamentals

- [x] 01. Understand backup concepts, objectives, and recovery requirements.
- [x] 02. Identify full, incremental, and differential backup strategies.
- [x] 03. Create a dedicated backup lab directory structure.
- [x] 04. Create controlled sample files for backup testing.
- [x] 05. Create a basic file-level backup using cp.
- [x] 06. Verify backup contents and file metadata.
- [x] 07. Compare source and backup files using diff.
- [x] 08. Verify backup integrity using SHA-256 checksums.

### Section 2 — File and Directory Backups

- [x] 09. Simulate accidental file deletion using controlled test data.
- [x] 10. Restore a deleted file from its backup copy.
- [x] 11. Verify recovered content and integrity.
- [x] 12. Back up multiple files into a dedicated backup directory.
- [x] 13. Back up an entire directory structure.
- [x] 14. Preserve file permissions and timestamps during copying.
- [x] 15. Use cp options to manage backup behavior safely.
- [x] 16. Verify directory backups using recursive comparisons.

### Section 3 — Archiving and Compression

- [x] 17. Create an archive using tar.
- [x] 18. List archive contents without extracting them.
- [x] 19. Extract an archive into a controlled recovery directory.
- [x] 20. Create a gzip-compressed backup archive.
- [x] 21. Create and inspect bzip2 and xz compressed archives.
- [x] 22. Compare archive sizes and compression results.
- [x] 23. Verify compressed archives before extraction.
- [x] 24. Restore files from compressed archives.

### Section 4 — Synchronization and Rsync

- [x] 25. Understand file synchronization and backup differences.
- [x] 26. Synchronize test directories using rsync.
- [x] 27. Inspect rsync output and identify copied files.
- [x] 28. Use rsync archive mode to preserve file metadata.
- [x] 29. Preview synchronization changes using dry-run mode.
- [x] 30. Synchronize updates and verify destination contents.
- [x] 31. Understand deletion behavior and safe rsync options.
- [x] 32. Test controlled recovery from a synchronized backup.

### Section 5 — Backup Integrity and Recovery

- [x] 33. Generate checksum manifests for backup files.
- [x] 34. Validate backup contents against stored checksums.
- [x] 35. Detect controlled backup corruption using checksum comparison.
- [x] 36. Restore selected files from an archive.
- [x] 37. Restore a complete directory tree into a recovery location.
- [x] 38. Verify recovered file permissions and ownership expectations.
- [x] 39. Document recovery steps and validation results.
- [x] 40. Perform a controlled backup-and-recovery drill.

### Section 6 — Automation and Retention

- [x] 41. Create a reusable Bash backup script.
- [x] 42. Add input validation and backup destination checks.
- [x] 43. Implement timestamped backup naming.
- [x] 44. Add logging and error handling to the backup script.
- [x] 45. Implement safe retention rules for old test backups.
- [x] 46. Add a dry-run option for backup and retention operations.
- [x] 47. Schedule a controlled backup using cron or a systemd timer.

### Section 7 — Testing and Documentation

- [x] 48. Test backup automation with controlled sample data.
- [x] 49. Validate backup consistency, recovery, and failure handling.
- [x] 50. Document, review, and finalize the backup and recovery procedures.

## Practical Results

Results, command examples, backup integrity checks, recovery tests, script behavior, and relevant screenshots will be documented as the exercises are completed.

## Safety and Implementation Notes

- Use controlled test data for practical exercises.
- Verify backup destinations before copying or synchronizing files.
- Avoid destructive operations on real user or system data.
- Review archive extraction paths before restoring files.
- Use checksums to validate backup integrity.
- Test recovery procedures instead of assuming backups are usable.
- Protect sensitive information and credentials in backup archives.
- Apply retention rules carefully and validate deletion targets.
- Review automation scripts before scheduling them.
- Document backup and recovery procedures clearly.

## Completion Status

- [x] Backup fundamentals and strategies completed.
- [x] File and directory backup exercises completed.
- [x] Archiving and compression completed.
- [x] Rsync and synchronization completed.
- [x] Backup integrity and recovery testing completed.
- [x] Automation, retention, testing, and documentation completed.

