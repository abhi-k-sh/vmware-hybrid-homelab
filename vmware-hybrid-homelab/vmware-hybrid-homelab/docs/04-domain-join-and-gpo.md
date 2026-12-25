# 04. Domain join, OUs, users and Group Policy

**Goal:** make the lab behave like a small company: organise accounts, join a server, apply a policy and practise daily admin tasks.
**Time:** 2-3 hours.

## Step 1. Build MEMBER01 and join it to the domain
1. Create a VM named `MEMBER01` (Server 2025, 2 vCPU, 3 GB RAM, 50 GB disk, VMnet2) as in guide 02, Step 1.
2. Set IP and DNS (the DNS server **must** be DC01):
```powershell
New-NetIPAddress -InterfaceAlias "Ethernet0" -IPAddress 192.168.50.30 -PrefixLength 24
Set-DnsClientServerAddress -InterfaceAlias "Ethernet0" -ServerAddresses 192.168.50.10
Rename-Computer -NewName MEMBER01 -Restart
```
3. Join the domain:
```powershell
Add-Computer -DomainName homelab.internal -Credential HOMELAB\Administrator -Restart
```
4. Log in as `HOMELAB\Administrator`. On DC01, confirm it appears:
```powershell
Get-ADComputer -Filter * | Select Name, DistinguishedName
```

## Step 2. Create an OU structure (on DC01)
*An OU (Organisational Unit) is a folder in AD. Policies can be applied to folders.*
```powershell
New-ADOrganizationalUnit -Name "Lab" -Path "DC=homelab,DC=internal"
foreach ($ou in "Users","Groups","Servers","Workstations") {
  New-ADOrganizationalUnit -Name $ou -Path "OU=Lab,DC=homelab,DC=internal"
}
# Move MEMBER01 into the Servers OU
Get-ADComputer MEMBER01 | Move-ADObject -TargetPath "OU=Servers,OU=Lab,DC=homelab,DC=internal"
```

## Step 3. Create users and groups (daily admin practice)
```powershell
New-ADGroup -Name "GG-IT-Support" -GroupScope Global -Path "OU=Groups,OU=Lab,DC=homelab,DC=internal"

New-ADUser -Name "Test User One" -GivenName "Test" -Surname "One" `
  -SamAccountName "tuser1" -UserPrincipalName "tuser1@homelab.internal" `
  -Path "OU=Users,OU=Lab,DC=homelab,DC=internal" `
  -AccountPassword (Read-Host -AsSecureString "Lab password") `
  -ChangePasswordAtLogon $true -Enabled $true

Add-ADGroupMember -Identity "GG-IT-Support" -Members tuser1
```

## Step 4. Practise common support tasks
| Task | Command |
|------|---------|
| Reset a password | `Set-ADAccountPassword tuser1 -Reset -NewPassword (Read-Host -AsSecureString "New")` |
| Force change at next login | `Set-ADUser tuser1 -ChangePasswordAtLogon $true` |
| Unlock an account | `Unlock-ADAccount tuser1` |
| Disable (leaver) | `Disable-ADAccount tuser1` |
| Check status | `Get-ADUser tuser1 -Properties LockedOut, Enabled, LastLogonDate` |
| See group membership | `Get-ADPrincipalGroupMembership tuser1 \| Select Name` |

Try breaking it on purpose: lock the account with wrong passwords three times, then fix it. Write what you saw in `docs/lessons-learned.md`.

## Step 5. Set a password and lockout policy
```powershell
Set-ADDefaultDomainPasswordPolicy -Identity homelab.internal `
  -MinPasswordLength 12 -ComplexityEnabled $true `
  -LockoutThreshold 5 -LockoutDuration 00:30:00 -LockoutObservationWindow 00:30:00
Get-ADDefaultDomainPasswordPolicy
```
*Why:* length and lockout limits are basic account-security controls (and relate to the Essential Eight).

## Step 6. Your first Group Policy (GPO)
Goal: lock the screen after 10 minutes of inactivity on lab servers.
1. On DC01 open **Group Policy Management** (`gpmc.msc`).
2. Right-click the **Servers** OU > **Create a GPO in this domain, and Link it here** > name `LAB - Screen Lock`.
3. Right-click it > **Edit**.
4. Go to **User Configuration > Policies > Administrative Templates > Control Panel > Personalization**.
5. Enable **Enable screen saver**, **Password protect the screen saver**, and set **Screen saver timeout** to `600`.
6. On MEMBER01 run:
```powershell
gpupdate /force
gpresult /r
```
7. Look for `LAB - Screen Lock` under applied GPOs. Screenshot it.

*Why:* this is the same workflow as real-world Group Policy: link to an OU, force an update, then verify with `gpresult`.

## Check you are done
- [ ] MEMBER01 shows in `Get-ADComputer`
- [ ] OUs created, user and group exist
- [ ] You practised reset, unlock and disable
- [ ] GPO applied and verified with `gpresult`
- [ ] Snapshots taken on DC01 and MEMBER01

## Stretch goals (later)
- Join UBU01 to the domain (`realmd` + `sssd`)
- File server share with NTFS permissions on MEMBER01
- A second GPO that maps a drive
