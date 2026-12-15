# Module 15 — DevOps Tools

## Overview

This module covers essential DevOps tools and workflows, including Git, version control, CI/CD fundamentals, containerization, Docker, infrastructure automation, configuration management, deployment practices, monitoring integrations, and operational tooling.

The practical exercises use controlled repositories, test environments, and non-destructive workflows.

## Environment

| Component | Configuration |
|---|---|
| Operating System | Ubuntu Server 24.04.5 LTS |
| Architecture | ARM64 (aarch64) |
| Hostname | umar-server |
| User | umar |
| Virtualization | UTM on Apple Silicon Mac |
| Shell | Bash |
| Version Control | Git |
| Containerization | Docker |
| Automation | Bash and CI/CD tooling |

## Practical Roadmap

### Section 1 — Git and Version Control

- [x] 01. Inspect Git installation and configuration.
- [x] 02. Understand repositories, commits, branches, and remotes.
- [x] 03. Initialize a controlled Git repository.
- [x] 04. Configure repository identity and basic Git settings.
- [x] 05. Track files and create an initial commit.
- [x] 06. Inspect changes using git status and git diff.
- [x] 07. Use branches for isolated development work.
- [x] 08. Merge a controlled branch and resolve a simple conflict.

### Section 2 — GitHub Workflow

- [x] 09. Understand local and remote repository relationships.
- [x] 10. Configure a GitHub remote for a test repository.
- [x] 11. Push commits to a remote repository.
- [x] 12. Clone a remote repository into a clean working directory.
- [x] 13. Pull remote changes and synchronize local work.
- [x] 14. Create and review a pull request workflow.
- [x] 15. Use issues and repository documentation to track work.
- [x] 16. Apply a professional repository structure and README format.

### Section 3 — Build and Deployment Fundamentals

- [x] 17. Understand build, test, release, and deployment stages.
- [x] 18. Create a controlled application or deployment test project.
- [x] 19. Automate basic validation using a Bash script.
- [x] 20. Define repeatable build and test commands.
- [x] 21. Understand CI pipeline triggers and workflow execution.
- [x] 22. Create a basic GitHub Actions workflow.
- [x] 23. Run automated checks on repository changes.
- [x] 24. Inspect pipeline output and troubleshoot failed checks.

### Section 4 — Containers and Docker

- [x] 25. Understand containers, images, registries, and Docker architecture.
- [x] 26. Inspect container runtime prerequisites and system resources.
- [x] 27. Install Docker using a suitable supported method.
- [x] 28. Verify Docker installation and runtime status.
- [x] 29. Run a controlled test container.
- [x] 30. Inspect container processes, logs, and exit status.
- [x] 31. Build a simple Docker image from a Dockerfile.
- [x] 32. Run a custom container and inspect its behavior.

### Section 5 — Container Operations

- [x] 33. Manage container lifecycle and restart behavior.
- [x] 34. Understand container networking and port mapping.
- [x] 35. Deploy a controlled web service inside a container.
- [x] 36. Inspect container resource usage and runtime configuration.
- [x] 37. Use environment variables for controlled application settings.
- [x] 38. Understand persistent volumes and container data storage.
- [x] 39. Use Docker Compose to define a simple multi-service environment.
- [x] 40. Validate service connectivity and controlled container recovery.

### Section 6 — Automation and Configuration Management

- [x] 41. Understand infrastructure automation and configuration management.
- [x] 42. Write a reusable deployment automation script.
- [x] 43. Apply input validation, error handling, and logging to automation.
- [x] 44. Understand Ansible fundamentals, inventory, and playbooks.
- [x] 45. Inspect and execute a controlled Ansible task or playbook.
- [x] 46. Understand idempotency and repeatable infrastructure changes.
- [x] 47. Document deployment variables, dependencies, and configuration.

### Section 7 — Testing and Documentation

- [x] 48. Test a controlled Git, CI, or container workflow end to end.
- [x] 49. Validate automation behavior, error handling, and deployment results.
- [x] 50. Document, review, and finalize the DevOps tooling workflow.

## Practical Results

Practical results, Git workflows, CI pipeline output, container operations, automation scripts, and troubleshooting notes are documented.

## Safety and Implementation Notes

- Use controlled repositories and test environments.
- Review scripts and workflow definitions before execution.
- Protect credentials, access tokens, and private keys.
- Avoid committing secrets or sensitive configuration to Git.
- Use trusted container images and review Dockerfile instructions.
- Validate automation before applying it to production systems.
- Avoid unnecessary changes to host networking or system services.
- Monitor logs and resource usage during container exercises.
- Document dependencies, configuration, and recovery steps.

## Completion Status

- [ ] Git fundamentals and repository workflows completed.
- [ ] GitHub collaboration and CI/CD completed.
- [ ] Build and deployment automation completed.
- [ ] Docker fundamentals and container operations completed.
- [ ] Configuration management and infrastructure automation completed.
- [ ] Testing, documentation, and final review completed.

