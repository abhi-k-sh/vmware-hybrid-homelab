# vmware-hybrid-homelab

A documented Windows Server 2025 + Ubuntu Server lab on VMware Workstation, used to practise Active Directory, DNS, DHCP and Linux administration safely.

## Problem Solved
Practising admin tasks on real systems is risky. This lab gives me an isolated environment where I can break things, take snapshots, and document what I learn. It is also the base for my other repos (PowerShell toolkit, Ubuntu hardening, Essential Eight runbooks).

> This is a learning lab, not a production design. Everything here uses lab-only names, passwords and IP addresses.

## Architecture

```mermaid
flowchart TB
    Host["Windows 11 host<br/>20 GB RAM / 512 GB SSD<br/>VMware Workstation"]
    Net(("VMnet2 host-only<br/>192.168.50.0/24"))
    DC["DC01 - Windows Server 2025<br/>AD DS + DNS + DHCP<br/>192.168.50.10"]
    MS["MEMBER01 - Windows Server 2025<br/>domain member server<br/>192.168.50.30"]
    UB["UBU01 - Ubuntu Server 24.04<br/>192.168.50.20"]
    Host --- Net
    Net --- DC
    Net --- MS
    Net --- UB
```

| Item | Value |
|------|-------|
| Domain | `homelab.internal` (NetBIOS `HOMELAB`) |
| Lab network | `192.168.50.0/24`, VMware host-only (VMnet2), VMware's own DHCP turned off |
| DHCP scope | `192.168.50.100 - 192.168.50.200` served by DC01 |
| VMs | See [inventory/vm-inventory.md](inventory/vm-inventory.md) |

## Prerequisites
- Windows PC with virtualisation enabled in BIOS/UEFI, 16 GB RAM or more (built on 20 GB RAM, 512 GB SSD)
- VMware Workstation Pro
- Windows Server 2025 evaluation ISO (Microsoft Evaluation Center)
- Ubuntu Server 24.04 LTS ISO
- Basic comfort with Active Directory concepts; everything else is explained step by step

## Usage
Follow the guides in order:

1. [Host and VMware setup](docs/01-host-and-vmware-setup.md)
2. [Windows Server: AD DS, DNS and DHCP](docs/02-windows-server-ad-dns-dhcp.md)
3. [Ubuntu Server build](docs/03-ubuntu-server-build.md)
4. [Domain join, OUs, users and GPO](docs/04-domain-join-and-gpo.md)
5. [Backups and snapshots](docs/05-backups-and-snapshots.md)

Keep notes of problems and fixes in [docs/lessons-learned.md](docs/lessons-learned.md).

## Security Considerations
- The lab network is host-only and isolated from the internet and home network; only switch a VM to NAT temporarily for updates
- Evaluation licences only; lab passwords are never reused from real accounts
- No real company names, usernames, tenants or IP ranges appear in this repo
- Take a snapshot before every major change, and check screenshots for personal data before committing them

## Skills practised
Active Directory, DNS, DHCP, Group Policy, Windows Server and Ubuntu administration, static IP and netplan, PowerShell, snapshots and backup basics.
