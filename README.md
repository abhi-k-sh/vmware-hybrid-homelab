# Windows Server and Linux Home Lab

A small company network built on VMware Workstation Pro to practise system administration: Active Directory, DNS, DHCP, Group Policy, file shares, PowerShell, backup and recovery, patching, Linux, helpdesk troubleshooting, Microsoft 365, Entra ID, Intune, hybrid identity sync and Azure basics.

> This is a learning lab, not a production design. All names and addresses are lab-only.

## Network

```mermaid
flowchart TB
    Host["Windows host<br/>20 GB RAM / 512 GB SSD<br/>VMware Workstation Pro"]
    Net(("VMnet2 host-only<br/>192.168.50.0/24"))
    DC["DC01 - Windows Server 2025<br/>AD DS, DNS, DHCP<br/>192.168.50.10"]
    MS["MEMBER01 - Windows Server 2025<br/>file server<br/>192.168.50.30"]
    UB["UBU01 - Ubuntu Server 26.04 LTS<br/>SSH<br/>192.168.50.40"]
    Host --- Net
    Net --- DC
    Net --- MS
    Net --- UB
```

Cloud side: a Microsoft 365 trial tenant with `WIN11-01`, a Windows 11 VM on NAT that is Entra joined and managed by Intune. It is not joined to the local domain. `DC01` also has a NAT adapter and syncs one OU to Entra ID with Entra Connect Sync.

Azure (lab since removed): a virtual network, a network security group, one Windows Server VM, a storage account and role-based access control.

Domain: `homelab.internal` (NetBIOS `HOMELAB`). VM details: [inventory/vm-inventory.md](inventory/vm-inventory.md).

## What I did

| # | Topic | Guide |
|---|-------|-------|
| 1 | Lab network and VMs | [Setup and network](docs/01-setup-and-network.md) |
| 2 | Domain controller, DNS, DHCP, member server | [Active Directory, DNS and DHCP](docs/02-active-directory-dns-dhcp.md) |
| 3 | OUs, users, groups, password and desktop policies | [Users, groups and Group Policy](docs/03-users-groups-gpo.md) |
| 4 | Shares, permissions, mapped drives, bulk users | [File shares and scripting](docs/04-file-shares-and-scripting.md) |
| 5 | Deleted user and deleted file recovery | [Backup and recovery](docs/05-backup-and-recovery.md) |
| 6 | Account lockout, health checks, services, updates | [Monitoring and updates](docs/06-monitoring-and-updates.md) |
| 7 | Ubuntu Server, static IP, sudo, SSH | [Linux server](docs/07-linux-server.md) |
| 8 | Five troubleshooting tickets | [Helpdesk tickets](docs/08-helpdesk-tickets.md) |
| 9 | Microsoft 365 users, licences, group, shared mailbox | [Microsoft 365](docs/09-microsoft-365.md) |
| 10 | Password reset, MFA, admin roles, sign-in logs | [Microsoft Entra ID](docs/10-entra-id.md) |
| 11 | Windows 11 enrolment, compliance, policy, app deployment | [Microsoft Intune](docs/11-intune.md) |
| 12 | Entra Connect Sync, password hash sync, OU filtering | [Hybrid identity sync](docs/12-hybrid-sync.md) |
| 13 | Budget, VNet, NSG, VM, RBAC, storage, clean up | [Azure basics](docs/13-azure.md) |
| 14 | Finding users, CSV reports, account tasks, health check | [PowerShell](docs/14-powershell.md) |
| 15 | SSH, permissions, services, logs, Bash health check | [Linux admin basics](docs/15-linux-admin.md) |

Problems I hit and what I learned: [docs/lessons-learned.md](docs/lessons-learned.md).

## Scripts

[New-LabUsers.ps1](Scripts/New-LabUsers.ps1) creates users and group memberships from a CSV file.

[health-check.ps1](Scripts/health-check.ps1) reports services, disk space and locked-out accounts on `DC01`.

[health-check.sh](Scripts/health-check.sh) reports uptime, disk, memory and services on `UBU01`.

## Security habits used

- The lab network is host-only. `DC01` has a second, NAT adapter so it can sync with Entra ID.
- No passwords are stored in this repository.
- Made-up user names only.
- Admin rights given through groups.
