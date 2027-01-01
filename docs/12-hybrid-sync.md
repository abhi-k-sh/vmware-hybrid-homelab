# 12. Hybrid identity sync

**Goal:** connect on-premises Active Directory to Microsoft Entra ID, so chosen users have one identity and one password.

Tool: **Microsoft Entra Connect Sync 2.6.92.0** with **password hash sync**, installed on `DC01`. This is a lab shortcut: in production it usually has its own server, protected like a domain controller.

## Prepare DC01
Checked logs, took a snapshot, added a NAT adapter for internet access, kept DNS listening on the lab address only, and corrected the time zone.

![DFS Replication log](../screenshots/99b-dfs-log.png)
![dcdiag message](../screenshots/99c-dcdiag.png)
![Snapshot before the change](../screenshots/100-dc01-snapshot.png)
![Internet adapter settings](../screenshots/101-adapters.png)
![DNS interfaces](../screenshots/102-dns-interfaces.png)
![Temporary IE security change](../screenshots/107-ie-esc.png)
![Internet works on DC01](../screenshots/103-internet.png)
![Time zone and time source](../screenshots/109-time.png)

## Prepare Active Directory
Added the `abhihomelab.onmicrosoft.com` UPN suffix and created the `CloudSync` OU with two made-up users.

![UPN suffix](../screenshots/104-upn-suffix.png)
![CloudSync users](../screenshots/105-cloudsync-users.png)

## Install and filter
Custom install, password hash sync, and only the `CloudSync` OU selected.

![Windows Server version](../screenshots/106-version.png)
![Download](../screenshots/108-download.png)
![AD forest account](../screenshots/110-ad-forest-account.png)
![OU filtering](../screenshots/111-connect-ou-filter.png)
![Configuration review](../screenshots/112-config.png)

## Test
1. Only the two CloudSync users show **On-premises sync enabled: Yes**.
2. A synced user signed in to the cloud with the AD password.
3. A job title changed in AD appeared in Entra ID.

![Synced users](../screenshots/113-synced-users.png)
![Cloud sign-in](../screenshots/114-asha-signin.png)
![Job title in AD](../screenshots/115-ad-job-title.png)
![Delta sync](../screenshots/116-delta-sync.png)
![Job title in Entra ID](../screenshots/117-entra-job-title.png)

## Problems I fixed
**1. Sync command not recognised.** The PowerShell window had not loaded the module. I imported it first:

```powershell
Import-Module "C:\Program Files\Microsoft Azure AD Sync\Bin\ADSync\ADSync.psd1"
Start-ADSyncSyncCycle -PolicyType Delta
```

![Command not recognised](../screenshots/116b-command-error.png)

**2. Old value in the cloud.** Entra showed `IT Supports` after I corrected the title. The change was probably not saved before that sync. Apply, then sync again, fixed it.

![Old title in Entra ID](../screenshots/116c-old-title.png)

**3. Filter too wide for the future.** The domain root was still selected, so a new top-level OU would have synced. I changed it to include only `CloudSync`.

## Still open
An earlier DFS Replication database error and a `dcdiag` SystemLog message: cause not identified.
