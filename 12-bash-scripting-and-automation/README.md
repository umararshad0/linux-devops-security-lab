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

- [ ] 01. Inspect the Bash environment and identify the installed Bash version.
- [ ] 02. Create a Bash script with a valid shebang.
- [ ] 03. Set executable permissions and execute a script.
- [ ] 04. Understand script execution using Bash and direct execution.
- [ ] 05. Declare variables and display their values.
- [ ] 06. Use single quotes, double quotes, and variable expansion.
- [ ] 07. Work with positional parameters and command-line arguments.
- [ ] 08. Inspect exit codes and understand command success or failure.

### Section 2 — Input, Conditions, and Loops

- [ ] 09. Read user input using read.
- [ ] 10. Validate required input and handle empty values.
- [ ] 11. Perform arithmetic operations in Bash.
- [ ] 12. Implement conditional logic using if, elif, and else.
- [ ] 13. Use file and directory condition checks.
- [ ] 14. Implement case statements for multiple choices.
- [ ] 15. Use for loops to process lists of values.
- [ ] 16. Use while and until loops with controlled conditions.

### Section 3 — Functions and Script Structure

- [ ] 17. Create and call reusable Bash functions.
- [ ] 18. Use local variables inside functions.
- [ ] 19. Return status codes from functions.
- [ ] 20. Use command substitution to capture command output.
- [ ] 21. Work with indexed arrays.
- [ ] 22. Process arrays using loops.
- [ ] 23. Split a script into logical functions and sections.
- [ ] 24. Create a reusable script usage/help function.

### Section 4 — Files, Arguments, and Process Control

- [ ] 25. Read a text file line by line safely.
- [ ] 26. Write output to files using redirection.
- [ ] 27. Append output and separate standard output from errors.
- [ ] 28. Process command-line options using getopts.
- [ ] 29. Validate file paths and command-line arguments.
- [ ] 30. Create and safely manage temporary files using mktemp.
- [ ] 31. Use traps to clean up temporary resources.
- [ ] 32. Understand pipelines and pipe exit statuses.

### Section 5 — Error Handling and Logging

- [ ] 33. Use set -e, set -u, and pipefail appropriately.
- [ ] 34. Handle failed commands without silently ignoring errors.
- [ ] 35. Check whether required commands and dependencies exist.
- [ ] 36. Create timestamped log messages.
- [ ] 37. Implement INFO, WARNING, and ERROR log levels.
- [ ] 38. Send diagnostic messages to standard error.
- [ ] 39. Add controlled debug output and inspect execution with bash -x.

### Section 6 — Linux Administration Scripts

- [ ] 40. Write a script that reports hostname, OS, kernel, and uptime.
- [ ] 41. Write a disk-usage monitoring script.
- [ ] 42. Write a memory-usage reporting script.
- [ ] 43. Check the status of selected systemd services.
- [ ] 44. Inspect running processes and report selected process information.
- [ ] 45. Build a consolidated Linux system health-check script.

### Section 7 — Automation and Reliability

- [ ] 46. Read script settings from a configuration file.
- [ ] 47. Implement dry-run behavior for a controlled operation.
- [ ] 48. Make a script safe to run repeatedly and verify idempotent behavior.
- [ ] 49. Automate a script using a systemd timer or another appropriate scheduler.

### Section 8 — Testing and Documentation

- [ ] 50. Test, validate, document, and perform a final review of the completed scripts.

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

- [ ] Bash fundamentals completed.
- [ ] Input handling and control flow completed.
- [ ] Functions and script structure completed.
- [ ] Error handling and logging completed.
- [ ] Linux administration and automation scripts completed.
- [ ] Testing, documentation, and final review completed.
