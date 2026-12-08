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

- [ ] 01. Understand backup concepts, objectives, and recovery requirements.
- [ ] 02. Identify full, incremental, and differential backup strategies.
- [ ] 03. Create a dedicated backup lab directory structure.
- [ ] 04. Create controlled sample files for backup testing.
- [ ] 05. Create a basic file-level backup using cp.
- [ ] 06. Verify backup contents and file metadata.
- [ ] 07. Compare source and backup files using diff.
- [ ] 08. Verify backup integrity using SHA-256 checksums.

### Section 2 — File and Directory Backups

- [ ] 09. Simulate accidental file deletion using controlled test data.
- [ ] 10. Restore a deleted file from its backup copy.
- [ ] 11. Verify recovered content and integrity.
- [ ] 12. Back up multiple files into a dedicated backup directory.
- [ ] 13. Back up an entire directory structure.
- [ ] 14. Preserve file permissions and timestamps during copying.
- [ ] 15. Use cp options to manage backup behavior safely.
- [ ] 16. Verify directory backups using recursive comparisons.

### Section 3 — Archiving and Compression

- [ ] 17. Create an archive using tar.
- [ ] 18. List archive contents without extracting them.
- [ ] 19. Extract an archive into a controlled recovery directory.
- [ ] 20. Create a gzip-compressed backup archive.
- [ ] 21. Create and inspect bzip2 and xz compressed archives.
- [ ] 22. Compare archive sizes and compression results.
- [ ] 23. Verify compressed archives before extraction.
- [ ] 24. Restore files from compressed archives.

### Section 4 — Synchronization and Rsync

- [ ] 25. Understand file synchronization and backup differences.
- [ ] 26. Synchronize test directories using rsync.
- [ ] 27. Inspect rsync output and identify copied files.
- [ ] 28. Use rsync archive mode to preserve file metadata.
- [ ] 29. Preview synchronization changes using dry-run mode.
- [ ] 30. Synchronize updates and verify destination contents.
- [ ] 31. Understand deletion behavior and safe rsync options.
- [ ] 32. Test controlled recovery from a synchronized backup.

### Section 5 — Backup Integrity and Recovery

- [ ] 33. Generate checksum manifests for backup files.
- [ ] 34. Validate backup contents against stored checksums.
- [ ] 35. Detect controlled backup corruption using checksum comparison.
- [ ] 36. Restore selected files from an archive.
- [ ] 37. Restore a complete directory tree into a recovery location.
- [ ] 38. Verify recovered file permissions and ownership expectations.
- [ ] 39. Document recovery steps and validation results.
- [ ] 40. Perform a controlled backup-and-recovery drill.

### Section 6 — Automation and Retention

- [ ] 41. Create a reusable Bash backup script.
- [ ] 42. Add input validation and backup destination checks.
- [ ] 43. Implement timestamped backup naming.
- [ ] 44. Add logging and error handling to the backup script.
- [ ] 45. Implement safe retention rules for old test backups.
- [ ] 46. Add a dry-run option for backup and retention operations.
- [ ] 47. Schedule a controlled backup using cron or a systemd timer.

### Section 7 — Testing and Documentation

- [ ] 48. Test backup automation with controlled sample data.
- [ ] 49. Validate backup consistency, recovery, and failure handling.
- [ ] 50. Document, review, and finalize the backup and recovery procedures.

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

- [ ] Backup fundamentals and strategies completed.
- [ ] File and directory backup exercises completed.
- [ ] Archiving and compression completed.
- [ ] Rsync and synchronization completed.
- [ ] Backup integrity and recovery testing completed.
- [ ] Automation, retention, testing, and documentation completed.

