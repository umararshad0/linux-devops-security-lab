# Module 10 — Storage and Filesystems

## Overview

This module documents hands-on storage administration and filesystem management on Ubuntu Server 24.04.5 LTS (ARM64).

The practical work covers block device inspection, disk partitions, filesystem management, mount configuration, swap administration, disk space and inode monitoring, Logical Volume Management (LVM), and storage troubleshooting.

A total of 50 practical tasks were completed to inspect, verify, and understand the storage configuration of the Ubuntu Server environment.

## Environment

| Component | Configuration |
|---|---|
| Operating System | Ubuntu Server 24.04.5 LTS |
| Architecture | ARM64 (aarch64) |
| Hostname | `umar-server` |
| User | `umar` |
| Virtualization | UTM |
| Host Machine | Apple Silicon Mac |
| Disk | `/dev/vda` |
| Disk Capacity | 30 GiB |
| Partition Table | GPT |
| Root Filesystem | ext4 |
| Storage Management | LVM |

## Learning Objectives

- Inspect block devices and disk layouts.
- Identify partitions and filesystem types.
- Understand GPT partition tables.
- Monitor filesystem capacity and inode usage.
- Inspect mounted filesystems.
- Understand persistent mounts and `/etc/fstab`.
- Inspect and manage swap space.
- Understand LVM physical volumes, volume groups, and logical volumes.
- Inspect ext4 filesystem metadata and reserved blocks.
- Analyze kernel storage messages.
- Perform basic filesystem health verification.
- Diagnose common storage-related issues.

## Practical Sections

1. Disk and block device inspection
2. Partition and partition table inspection
3. Filesystem types and usage
4. Mount points and filesystem configuration
5. Persistent mounts and `/etc/fstab`
6. Swap configuration and verification
7. Disk space and inode monitoring
8. LVM physical volume inspection
9. LVM volume group and logical volume management
10. ext4 filesystem metadata and reserved blocks
11. Storage troubleshooting and health verification

## Storage Architecture

The Ubuntu Server VM uses a 30 GiB virtual disk with a GPT partition table.

| Device | Size | Purpose |
|---|---:|---|
| `/dev/vda` | 30 GiB | Virtual disk |
| `/dev/vda1` | 1 GiB | EFI System Partition |
| `/dev/vda2` | 2 GiB | Boot partition |
| `/dev/vda3` | 26.95 GiB | LVM physical volume |

### LVM Configuration

| Component | Name | Size |
|---|---|---:|
| Physical Volume | `/dev/vda3` | 26.95 GiB |
| Volume Group | `ubuntu-vg` | 26.95 GiB |
| Logical Volume | `ubuntu-lv` | 13.47 GiB |

The root filesystem is hosted on:

`/dev/mapper/ubuntu--vg-ubuntu--lv`

Filesystem: `ext4`

Mount point: `/`

Approximately 13.47 GiB of the volume group remains unallocated and available for future logical volume expansion.

## Filesystem Configuration

The system uses the following mount configuration:

| Mount Point | Device | Filesystem |
|---|---|---|
| `/` | Ubuntu LVM logical volume | ext4 |
| `/boot` | `/dev/vda2` | ext4 |
| `/boot/efi` | `/dev/vda1` | vfat |
| Swap | `/swap.img` | swap |

Persistent mount configuration is maintained in `/etc/fstab`.

## Swap Configuration

- Swap file: `/swap.img`
- Capacity: Approximately 2.8 GiB
- Permissions: `600`
- Ownership: `root:root`
- Status: Active
- Swap usage during verification: 0

The swap file is configured in `/etc/fstab` for automatic activation during boot.

## Filesystem Verification Results

The following results were observed during the practical exercises:

| Check | Result |
|---|---|
| Root filesystem | ext4 |
| Filesystem state | Clean |
| Filesystem mount status | Read/write |
| Reserved block percentage | 5% |
| Reserved block count | 176,588 |
| Root filesystem usage | Approximately 53% |
| Available root space | Approximately 6 GiB |
| Total root inodes | 883,008 |
| Used inodes | 127,626 |
| Inode utilization | 15% |
| LVM free capacity | 13.47 GiB |

The ext4 filesystem reports journaling, extents, 64-bit support, and metadata checksums among its enabled features.

## Monitoring and Troubleshooting

Practical exercises included:

- Disk capacity and filesystem usage inspection.
- Inode utilization monitoring.
- LVM allocation and capacity checks.
- Kernel message inspection using `dmesg`.
- Storage-related journal warning checks.
- Filesystem metadata inspection using `dumpe2fs` and `tune2fs`.
- Persistent mount validation using `findmnt`.
- Swap configuration and permission verification.

### Virtualization Note

The virtual disk is exposed through Virtio in UTM.

The SMART monitoring utility was installed and tested, but the virtual device did not expose a detectable SMART device type. This is a virtualization limitation and does not establish the physical health of the host storage device.

## Key Commands and Tools

| Command / Tool | Purpose |
|---|---|
| `lsblk` | Block device inspection |
| `df` | Filesystem capacity |
| `du` | Directory disk usage |
| `fdisk` | Partition inspection |
| `parted` | Partition table inspection |
| `blkid` | Filesystem UUIDs and types |
| `findmnt` | Mounted filesystem inspection |
| `mount` | Filesystem mounting |
| `swapon` | Swap management |
| `free` | Memory and swap monitoring |
| `pvs` | LVM physical volumes |
| `vgs` | LVM volume groups |
| `lvs` | LVM logical volumes |
| `tune2fs` | ext4 filesystem configuration |
| `dumpe2fs` | ext filesystem metadata |
| `e2fsck` | ext filesystem checking |
| `iostat` | Storage I/O monitoring |
| `smartctl` | SMART device inspection |
| `journalctl` | System and kernel logs |

## Safety Considerations

- Storage inspection commands were prioritized.
- Destructive partitioning and formatting operations were avoided.
- Filesystem repair operations were not performed on the mounted root filesystem.
- Swap file permissions were verified.
- Persistent mount configuration was validated.
- LVM and filesystem changes were performed within the Ubuntu virtual machine.

## Practical Results

- [x] Disk and block device inspection
- [x] Partition and partition table inspection
- [x] Filesystem usage and inode monitoring
- [x] Mount point and `/etc/fstab` inspection
- [x] Swap configuration and verification
- [x] LVM physical volume inspection
- [x] LVM volume group inspection
- [x] LVM logical volume inspection
- [x] ext4 filesystem metadata inspection
- [x] Reserved block configuration
- [x] Storage troubleshooting and verification
- [x] 50 practical tasks completed

## Completion Status

- [x] 50 practical tasks completed
- [x] Practical results documented
- [x] Documentation reviewed
- [ ] Screenshots organized
- [ ] Changes committed to Git
- [ ] Changes pushed to GitHub

---

**Module 10 Status: Completed**

**Next Module:** Module 11 — Logs and Monitoring
