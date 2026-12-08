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

- [ ] 01. Understand web servers, HTTP, HTTPS, and client-server communication.
- [ ] 02. Inspect the Linux networking environment and web server prerequisites.
- [ ] 03. Check whether TCP ports 80 and 443 are available.
- [ ] 04. Install Nginx using the Ubuntu package manager.
- [ ] 05. Verify the installed Nginx version and package status.
- [ ] 06. Inspect the Nginx systemd service.
- [ ] 07. Start, stop, and reload the Nginx service safely.
- [ ] 08. Verify local HTTP responses using curl.

### Section 2 — Nginx Configuration

- [ ] 09. Identify the main Nginx configuration files and directories.
- [ ] 10. Inspect the default Nginx configuration.
- [ ] 11. Understand server blocks, directives, and configuration contexts.
- [ ] 12. Validate configuration syntax using nginx -t.
- [ ] 13. Inspect and understand the default document root.
- [ ] 14. Create a controlled custom web document root.
- [ ] 15. Deploy a custom HTML page to the web server.
- [ ] 16. Configure a basic custom server block.

### Section 3 — Virtual Hosts and Content Deployment

- [ ] 17. Configure a named virtual host using a test hostname.
- [ ] 18. Understand the sites-available and sites-enabled directories.
- [ ] 19. Enable a custom Nginx site using a symbolic link.
- [ ] 20. Disable the default site when appropriate for the lab.
- [ ] 21. Test virtual host routing using curl and a Host header.
- [ ] 22. Configure a custom index page and index file behavior.
- [ ] 23. Configure basic error pages for controlled test responses.
- [ ] 24. Verify web content delivery and document root permissions.

### Section 4 — Access Control and Security

- [ ] 25. Understand Nginx access controls and request restrictions.
- [ ] 26. Restrict access to a controlled test location.
- [ ] 27. Configure IP-based access rules for a lab endpoint.
- [ ] 28. Configure basic authentication for a protected test page.
- [ ] 29. Review web root permissions and ownership.
- [ ] 30. Disable unnecessary information disclosure in server responses.
- [ ] 31. Inspect security-related HTTP response headers.
- [ ] 32. Review Nginx configuration for common security weaknesses.

### Section 5 — TLS and HTTPS

- [ ] 33. Understand TLS certificates, encryption, and HTTPS.
- [ ] 34. Create or use a controlled test certificate for lab purposes.
- [ ] 35. Configure an HTTPS server block in the test environment.
- [ ] 36. Validate TLS configuration and certificate paths.
- [ ] 37. Test HTTPS connectivity and inspect certificate information.
- [ ] 38. Configure HTTP-to-HTTPS redirection where appropriate.
- [ ] 39. Review basic TLS protocol and cipher configuration principles.
- [ ] 40. Document certificate renewal and deployment considerations.

### Section 6 — Reverse Proxy and Operations

- [ ] 41. Understand reverse proxies and upstream application servers.
- [ ] 42. Configure Nginx as a reverse proxy to a controlled local service.
- [ ] 43. Configure and inspect proxy headers.
- [ ] 44. Test upstream connectivity and proxy error handling.
- [ ] 45. Inspect Nginx access and error logs.
- [ ] 46. Troubleshoot common HTTP status codes and service failures.
- [ ] 47. Review worker processes, connections, and basic performance settings.

### Section 7 — Testing and Documentation

- [ ] 48. Perform a controlled web server configuration and service test.
- [ ] 49. Validate access, content delivery, logging, and recovery from configuration errors.
- [ ] 50. Document, review, and finalize the Nginx deployment.

## Practical Results

Results, configuration examples, HTTP test outputs, service behavior, troubleshooting notes, and relevant screenshots will be documented as the exercises are completed.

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

