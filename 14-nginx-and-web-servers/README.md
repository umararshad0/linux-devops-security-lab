# Module 14 — Nginx and Web Servers

## Overview

This module covers web server fundamentals, Nginx installation and configuration, HTTP request handling, virtual hosts, web content deployment, access controls, TLS configuration, reverse proxying, logging, troubleshooting, performance, and service hardening.

The practical exercises use controlled web content and a test environment.

## Environment

| Component | Configuration |
|---|---|
| Operating System | Ubuntu Server 24.04.5 LTS |
| Architecture | ARM64 (aarch64) |
| Hostname | umar-server |
| User | umar |
| Virtualization | UTM on Apple Silicon Mac |
| Shell | Bash |
| Web Server | Nginx |

## Practical Roadmap

### Section 1 — Web Server Fundamentals

- [x] 01. Understand web servers, HTTP, HTTPS, and client-server communication.
- [x] 02. Inspect the Linux networking environment and web server prerequisites.
- [x] 03. Check whether TCP ports 80 and 443 are available.
- [x] 04. Install Nginx using the Ubuntu package manager.
- [x] 05. Verify the installed Nginx version and package status.
- [x] 06. Inspect the Nginx systemd service.
- [x] 07. Start, stop, and reload the Nginx service safely.
- [x] 08. Verify local HTTP responses using curl.

### Section 2 — Nginx Configuration

- [x] 09. Identify the main Nginx configuration files and directories.
- [x] 10. Inspect the default Nginx configuration.
- [x] 11. Understand server blocks, directives, and configuration contexts.
- [x] 12. Validate configuration syntax using nginx -t.
- [x] 13. Inspect and understand the default document root.
- [x] 14. Create a controlled custom web document root.
- [x] 15. Deploy a custom HTML page to the web server.
- [x] 16. Configure a basic custom server block.

### Section 3 — Virtual Hosts and Content Deployment

- [x] 17. Configure a named virtual host using a test hostname.
- [x] 18. Understand the sites-available and sites-enabled directories.
- [x] 19. Enable a custom Nginx site using a symbolic link.
- [x] 20. Disable the default site when appropriate for the lab.
- [x] 21. Test virtual host routing using curl and a Host header.
- [x] 22. Configure a custom index page and index file behavior.
- [x] 23. Configure basic error pages for controlled test responses.
- [x] 24. Verify web content delivery and document root permissions.

### Section 4 — Access Control and Security

- [x] 25. Understand Nginx access controls and request restrictions.
- [x] 26. Restrict access to a controlled test location.
- [x] 27. Configure IP-based access rules for a lab endpoint.
- [x] 28. Configure basic authentication for a protected test page.
- [x] 29. Review web root permissions and ownership.
- [x] 30. Disable unnecessary information disclosure in server responses.
- [x] 31. Inspect security-related HTTP response headers.
- [x] 32. Review Nginx configuration for common security weaknesses.

### Section 5 — TLS and HTTPS

- [x] 33. Understand TLS certificates, encryption, and HTTPS.
- [x] 34. Create or use a controlled test certificate for lab purposes.
- [x] 35. Configure an HTTPS server block in the test environment.
- [x] 36. Validate TLS configuration and certificate paths.
- [x] 37. Test HTTPS connectivity and inspect certificate information.
- [x] 38. Configure HTTP-to-HTTPS redirection where appropriate.
- [x] 39. Review basic TLS protocol and cipher configuration principles.
- [x] 40. Document certificate renewal and deployment considerations.

### Section 6 — Reverse Proxy and Operations

- [x] 41. Understand reverse proxies and upstream application servers.
- [x] 42. Configure Nginx as a reverse proxy to a controlled local service.
- [x] 43. Configure and inspect proxy headers.
- [x] 44. Test upstream connectivity and proxy error handling.
- [x] 45. Inspect Nginx access and error logs.
- [x] 46. Troubleshoot common HTTP status codes and service failures.
- [x] 47. Review worker processes, connections, and basic performance settings.

### Section 7 — Testing and Documentation

- [x] 48. Perform a controlled web server configuration and service test.
- [x] 49. Validate access, content delivery, logging, and recovery from configuration errors.
- [x] 50. Document, review, and finalize the Nginx deployment.

## Practical Results

Practical results, Nginx configuration, HTTP tests, service behavior, and troubleshooting notes are documented in this module.

## Safety and Implementation Notes

- Review configuration changes before applying them.
- Validate syntax using nginx -t before reloads or restarts.
- Use controlled test content and hostnames.
- Avoid exposing the lab server directly to the public internet without appropriate security controls.
- Protect private keys and certificate material.
- Apply least-privilege permissions to web content.
- Avoid unnecessary service interruptions.
- Monitor logs when troubleshooting.
- Document configuration changes and recovery steps.

## Completion Status

- [ ] Web server fundamentals and Nginx installation completed.
- [ ] Nginx configuration and virtual hosts completed.
- [ ] Content deployment and access controls completed.
- [ ] TLS and HTTPS configuration completed.
- [ ] Reverse proxy and operational troubleshooting completed.
- [ ] Testing, documentation, and final review completed.

