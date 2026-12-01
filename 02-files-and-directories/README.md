# Files, Directories & Permissions

## Overview

This module documents practical Linux filesystem management, navigation, file operations, permissions, ownership, and access control using Ubuntu Server 24.04 LTS.

## Learning Objectives

- Navigate the Linux filesystem.
- Create, copy, move, and remove files and directories.
- Inspect file and directory contents.
- Understand Linux file permissions.
- Manage file ownership and group ownership.
- Apply permissions using symbolic and numeric modes.
- Understand users' access to files and directories.

## 1. Filesystem Navigation

Commands practiced:

- `pwd` — display the current working directory.
- `ls` — list files and directories.
- `ls -l` — display detailed file information.
- `ls -la` — include hidden files.
- `cd` — change directories.
- `find` — search for files and directories.

## 2. File and Directory Management

Commands practiced:

- `touch` — create an empty file.
- `mkdir` — create directories.
- `mkdir -p` — create nested directories.
- `cp` — copy files and directories.
- `mv` — move or rename files.
- `rm` — remove files.
- `rmdir` — remove empty directories.
- `cat` — display file contents.
- `head` — display the beginning of a file.
- `tail` — display the end of a file.

## 3. Linux Permissions

Topics practiced:

- Read (`r`), write (`w`), and execute (`x`) permissions.
- Owner, group, and other permission categories.
- Symbolic permission notation.
- Numeric permission notation.
- Understanding `chmod`.
- Understanding `chown` and `chgrp`.

Examples:

- `chmod 755 filename`
- `chmod 644 filename`
- `chmod 700 filename`
- `ls -l filename`

## 4. Users, Groups & Access

Practical exercises included:

- Inspecting file ownership.
- Creating test files and directories.
- Assigning group ownership.
- Understanding group-based access.
- Testing access restrictions.
- Working with a dedicated lab user.

## Learning Approach

Each exercise is performed in the Ubuntu Server terminal. Commands, observed outputs, explanations, and troubleshooting lessons are documented as part of the learning process.

## Goal

Develop practical confidence in Linux filesystem administration, permissions, ownership, and access control.