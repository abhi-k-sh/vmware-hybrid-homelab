# 01. Host and VMware setup

**Goal:** prepare your PC, download the installers, and create an isolated lab network.
**Time:** about 1 hour (most of it downloading).

## What you are building
A VM is a "computer inside your computer". We will run three of them on one isolated virtual network so nothing touches your home network or the internet by accident.

## Step 1. Check virtualisation is on
1. Open **Task Manager > Performance > CPU**.
2. Look for **Virtualization: Enabled**. If it says Disabled, turn on Intel VT-x / AMD-V (SVM) in your BIOS/UEFI.

*Why:* without it VMs are very slow or will not start.

## Step 2. Download installers
| File | Where |
|------|-------|
| Windows Server 2025 ISO (evaluation, 180 days) | Microsoft Evaluation Center |
| Ubuntu Server 24.04 LTS ISO | ubuntu.com/download/server |
| VMware Workstation Pro | Broadcom support portal (free for personal use) |

Keep ISOs in a folder such as `D:\ISOs`. Do not commit ISOs to GitHub.

## Step 3. Create the lab network (VMnet2)
1. In VMware: **Edit > Virtual Network Editor > Change Settings** (run as administrator).
2. **Add Network > VMnet2**.
3. Set type to **Host-only**.
4. **Untick "Use local DHCP service"** (our Windows server will hand out addresses instead).
5. Subnet IP `192.168.50.0`, mask `255.255.255.0`. Apply.

*Why:* host-only means the VMs can talk to each other (and your PC) but not to the internet. Turning off VMware's DHCP stops it fighting with our own DHCP server.

## Step 4. Folder and naming habits
- Store VMs on the SSD in `D:\VMs\<VM name>` (or `C:\VMs`).
- Use the names from [inventory/vm-inventory.md](../inventory/vm-inventory.md): DC01, UBU01, MEMBER01.

## Step 5. Snapshot rule
Take a snapshot **before** each big change and name it clearly, for example `DC01 - before AD promotion`. See [05-backups-and-snapshots.md](05-backups-and-snapshots.md).

## Check you are ready
- [ ] Virtualization shows Enabled
- [ ] Both ISOs downloaded
- [ ] VMnet2 exists, host-only, DHCP off
- [ ] At least 150 GB free on the SSD
