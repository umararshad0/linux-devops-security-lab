# Linux Process Management

## Overview

This module documents Linux process inspection, monitoring, signals, process priority, and foreground/background job management using Ubuntu Server 24.04 LTS.

## Learning Objectives

- Understand Linux processes and process IDs (PIDs).
- Inspect running processes.
- Monitor system resource usage.
- Search for processes by name.
- Understand Linux process signals.
- Manage process priority.
- Control foreground and background jobs.

## 1. Process Inspection

Commands:

- `ps` — display process information.
- `ps aux` — display running processes.
- `ps -ef` — display processes in full format.
- `pstree` — display processes in a tree.
- `pgrep process_name` — search for processes by name.

## 2. Process Monitoring

Commands:

- `top` — monitor running processes and system resources.
- `htop` — interactive process monitoring tool.
- `free -h` — display memory usage.
- `uptime` — display system uptime and load averages.

## 3. Process Signals

Commands:

- `kill PID` — send the default termination signal.
- `kill -15 PID` — send SIGTERM.
- `kill -9 PID` — send SIGKILL.
- `pkill process_name` — send a signal to matching processes.
- `kill -l` — list available signals.

## 4. Process Priority

Commands:

- `nice` — start a process with a selected priority adjustment.
- `renice` — change the priority of an existing process.

## 5. Foreground and Background Jobs

Commands:

- `jobs` — list jobs in the current shell.
- `bg` — resume a suspended job in the background.
- `fg` — bring a background job to the foreground.
- `Ctrl + Z` — suspend the foreground job.
- `&` — start a command in the background.

## Learning Approach

Each command is practiced in the Ubuntu Server terminal. Practical examples, observed outputs, explanations, and troubleshooting notes are documented as the lab progresses.

## Goal

Develop practical skills in Linux process management, system monitoring, and workload control.
