# Module 12 — Bash Scripting and Automation

## Overview

This module covers Bash scripting fundamentals, variables, control flow, functions, input validation, error handling, logging, system administration scripts, automation, testing, and documentation.

The practical exercises use controlled scripts and non-destructive system checks.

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

### Section 1 — Bash Fundamentals

- [x] 01. Inspect the Bash environment and identify the installed Bash version.
- [x] 02. Create a Bash script with a valid shebang.
- [x] 03. Set executable permissions and execute a script.
- [x] 04. Understand script execution using Bash and direct execution.
- [x] 05. Declare variables and display their values.
- [x] 06. Use single quotes, double quotes, and variable expansion.
- [x] 07. Work with positional parameters and command-line arguments.
- [x] 08. Inspect exit codes and understand command success or failure.

### Section 2 — Input, Conditions, and Loops

- [x] 09. Read user input using read.
- [x] 10. Validate required input and handle empty values.
- [x] 11. Perform arithmetic operations in Bash.
- [x] 12. Implement conditional logic using if, elif, and else.
- [x] 13. Use file and directory condition checks.
- [x] 14. Implement case statements for multiple choices.
- [x] 15. Use for loops to process lists of values.
- [x] 16. Use while and until loops with controlled conditions.

### Section 3 — Functions and Script Structure

- [x] 17. Create and call reusable Bash functions.
- [x] 18. Use local variables inside functions.
- [x] 19. Return status codes from functions.
- [x] 20. Use command substitution to capture command output.
- [x] 21. Work with indexed arrays.
- [x] 22. Process arrays using loops.
- [x] 23. Split a script into logical functions and sections.
- [x] 24. Create a reusable script usage/help function.

### Section 4 — Files, Arguments, and Process Control

- [x] 25. Read a text file line by line safely.
- [x] 26. Write output to files using redirection.
- [x] 27. Append output and separate standard output from errors.
- [x] 28. Process command-line options using getopts.
- [x] 29. Validate file paths and command-line arguments.
- [x] 30. Create and safely manage temporary files using mktemp.
- [x] 31. Use traps to clean up temporary resources.
- [x] 32. Understand pipelines and pipe exit statuses.

### Section 5 — Error Handling and Logging

- [x] 33. Use set -e, set -u, and pipefail appropriately.
- [x] 34. Handle failed commands without silently ignoring errors.
- [x] 35. Check whether required commands and dependencies exist.
- [x] 36. Create timestamped log messages.
- [x] 37. Implement INFO, WARNING, and ERROR log levels.
- [x] 38. Send diagnostic messages to standard error.
- [x] 39. Add controlled debug output and inspect execution with bash -x.

### Section 6 — Linux Administration Scripts

- [x] 40. Write a script that reports hostname, OS, kernel, and uptime.
- [x] 41. Write a disk-usage monitoring script.
- [x] 42. Write a memory-usage reporting script.
- [x] 43. Check the status of selected systemd services.
- [x] 44. Inspect running processes and report selected process information.
- [x] 45. Build a consolidated Linux system health-check script.

### Section 7 — Automation and Reliability

- [x] 46. Read script settings from a configuration file.
- [x] 47. Implement dry-run behavior for a controlled operation.
- [x] 48. Make a script safe to run repeatedly and verify idempotent behavior.
- [x] 49. Automate a script using a systemd timer or another appropriate scheduler.

### Section 8 — Testing and Documentation

- [x] 50. Test, validate, document, and perform a final review of the completed scripts.

## Practical Results

Results, command examples, script behavior, test outcomes, and relevant screenshots will be documented as the exercises are completed.

## Safety and Implementation Notes

- Review scripts before execution.
- Avoid destructive operations during practical exercises.
- Validate user input and command-line arguments.
- Handle errors and exit statuses explicitly.
- Protect credentials and sensitive configuration.
- Use temporary files safely and clean them up.
- Test scripts with controlled inputs before automation.
- Avoid unnecessary changes to system services or scheduled jobs.

## Completion Status

- [x] Bash fundamentals completed.
- [x] Input handling and control flow completed.
- [x] Functions and script structure completed.
- [x] Error handling and logging completed.
- [x] Linux administration and automation scripts completed.
- [x] Testing, documentation, and final review completed.
