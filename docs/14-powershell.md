# 14. PowerShell for daily admin work

**Goal:** use PowerShell on `DC01` to check services, find users, make a report, do helpdesk tasks and run a health check.

## Check the server
Confirmed the computer name and the evaluation activation date.

```powershell
hostname
slmgr /xpr
```

![Hostname and activation](../screenshots/130-ps-start.png)

## Commands are Verb-Noun
Checked four domain controller services and listed the commands for AD users.

```powershell
Get-Service -Name DNS, NTDS, DHCPServer, Netlogon
Get-Command -Noun ADUser
```

![Services and commands](../screenshots/131-ps-basics.png)

## Find users
Two accounts share the display name Asha Nair, so I check `SamAccountName` before changing anything.

```powershell
Get-ADUser -Filter * | Select-Object Name, SamAccountName, Enabled
Get-ADUser asha -Properties Title, Department
```

![User list and details](../screenshots/132-ps-users.png)

## Filter and export
Listed disabled accounts and saved the CloudSync users to CSV.

```powershell
Get-ADUser -Filter 'Enabled -eq $false' | Select-Object Name, SamAccountName
New-Item -ItemType Directory C:\Reports -Force
Get-ADUser -SearchBase "OU=CloudSync,DC=homelab,DC=internal" -Filter * |
    Select-Object Name, SamAccountName | Export-Csv C:\Reports\cloud-users.csv -NoTypeInformation
```

![CSV export](../screenshots/133-ps-export.png)

## Helpdesk tasks on a test account
Disabled and enabled the account, reset its password (typed into a hidden box, never stored in the command), forced a change at next sign-in and ran unlock.

```powershell
Disable-ADAccount tuser1
Enable-ADAccount tuser1
Set-ADAccountPassword tuser1 -Reset -NewPassword (Read-Host -AsSecureString "New password")
Set-ADUser tuser1 -ChangePasswordAtLogon $true
Unlock-ADAccount tuser1
```

![Helpdesk tasks](../screenshots/134-ps-helpdesk.png)

## Health check script
[health-check.ps1](../Scripts/health-check.ps1) writes service status, free space on C: and locked-out accounts to a text report.

![Script and report](../screenshots/135-ps-healthcheck.png)
