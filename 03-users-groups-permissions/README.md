# Linux Users, Groups & Permissions

## Overview

This module documents practical Linux user and group administration, account information, group membership, and access control using Ubuntu Server 24.04 LTS.

## Learning Objectives

- Understand Linux user and group accounts.
- Identify UIDs and GIDs.
- Distinguish primary and supplementary groups.
- Create and inspect Linux groups.
- Manage supplementary group membership.
- Inspect account and group databases.
- Apply secure user and group administration practices.

## 1. User Account Information

Commands practiced:

- `whoami` — display the current username.
- `id` — display UID, GID, and group memberships.
- `id -u` — display a user's UID.
- `id -g` — display a user's primary GID.
- `id -gn` — display a user's primary group name.
- `id -Gn` — display group names.
- `getent passwd` — query user account information.
- `getent passwd username` — inspect a specific account.

## 2. Group Administration

Commands practiced:

- `getent group` — list group information.
- `getent group groupname` — inspect a specific group.
- `sudo groupadd groupname` — create a group.
- `sudo usermod -aG groupname username` — add a user to a supplementary group.
- `groups username` — display a user's group memberships.

## 3. Practical Lab Groups

Groups created and inspected:

- `devops-lab`
- `security-lab`

Practical exercises included:

- Creating dedicated lab groups.
- Checking group IDs.
- Adding the lab user to supplementary groups.
- Adding the current user to supplementary groups.
- Verifying membership using `id` and `getent`.
- Counting group members.
- Comparing primary and supplementary groups.

## 4. Primary and Supplementary Groups

Key concepts:

- A primary group is the default group associated with a user.
- Supplementary groups provide additional group-based access.
- A user can belong to multiple supplementary groups.
- `id -gn username` displays the primary group name.
- `id -Gn username` displays all group names.

## 5. Security Practices

- Use dedicated groups to organize access.
- Verify group membership after changes.
- Avoid unnecessary privilege escalation.
- Use `sudo` only when administrative privileges are required.
- Never expose passwords or private keys in documentation.

## Learning Approach

Each exercise is performed in the Ubuntu Server terminal. Commands, observed outputs, explanations, and troubleshooting lessons are documented as part of the lab.

## Goal

Build practical Linux account administration skills and understand how users, groups, and permissions support secure system access.