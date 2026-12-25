# 02. Windows Server 2025: AD DS, DNS and DHCP

**Goal:** build DC01, the "brain" of the lab: a domain controller that also provides DNS and DHCP.
**Time:** 2-3 hours.

## Plain-English glossary
- **AD DS**: the directory of users, computers and groups.
- **Domain controller (DC)**: the server that runs AD DS and checks logins.
- **DNS**: turns names (`dc01.homelab.internal`) into IP addresses. AD will not work without it.
- **DHCP**: automatically gives IP addresses to computers.

## Step 1. Create the VM
1. VMware: **File > New Virtual Machine > Custom**.
2. Guest OS: **Windows Server 2025** (choose "Windows Server 2022" if 2025 is not listed).
3. Name: `DC01`. 2 vCPU, 4 GB RAM, 60 GB disk (**split into multiple files, not pre-allocated**).
4. Network adapter: **Custom: VMnet2**.
5. Attach the Server 2025 ISO and install **Windows Server 2025 Standard Evaluation (Desktop Experience)**.
6. Set a lab-only Administrator password.
7. Install VMware Tools (**VM > Install VMware Tools**).
8. Snapshot: `DC01 - fresh install`.

## Step 2. Rename and set a static IP
Open **PowerShell as Administrator**. First find your adapter name:
```powershell
Get-NetAdapter
```
Then (replace `Ethernet0` if yours differs):
```powershell
New-NetIPAddress -InterfaceAlias "Ethernet0" -IPAddress 192.168.50.10 -PrefixLength 24
Set-DnsClientServerAddress -InterfaceAlias "Ethernet0" -ServerAddresses 192.168.50.10
Rename-Computer -NewName DC01 -Restart
```
*Why:* a domain controller must have a fixed address, or everything that depends on it breaks. There is no gateway because the lab network has no internet.

## Step 3. Install AD DS and create the domain
```powershell
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools

Install-ADDSForest `
  -DomainName "homelab.internal" `
  -DomainNetbiosName "HOMELAB" `
  -InstallDns `
  -SafeModeAdministratorPassword (Read-Host -AsSecureString "DSRM password")
```
Type a lab-only recovery (DSRM) password when asked. The server restarts by itself. Log in as `HOMELAB\Administrator`.

*Why:* this creates a new "forest" (the top-level AD container) called `homelab.internal`. `.internal` is reserved for private networks, so it will never clash with a real website.

Snapshot: `DC01 - AD promoted`.

## Step 4. Verify AD and DNS
```powershell
Get-ADDomain
Get-ADDomainController
dcdiag /q
nslookup dc01.homelab.internal
```
`dcdiag /q` prints nothing if all is healthy. Take a screenshot of `Get-ADDomain` output for `screenshots/`.

## Step 5. Install and configure DHCP
```powershell
Install-WindowsFeature DHCP -IncludeManagementTools
Add-DhcpServerInDC -DnsName dc01.homelab.internal -IPAddress 192.168.50.10

Add-DhcpServerv4Scope -Name "LabScope" `
  -StartRange 192.168.50.100 -EndRange 192.168.50.200 `
  -SubnetMask 255.255.255.0 -State Active

Set-DhcpServerv4OptionValue -ScopeId 192.168.50.0 `
  -DnsServer 192.168.50.10 -DnsDomain homelab.internal

# Create DHCP security groups and finish the Server Manager post-install flag
netsh dhcp add securitygroups
Restart-Service dhcpserver
Set-ItemProperty -Path HKLM:\SOFTWARE\Microsoft\ServerManager\Roles\12 -Name ConfigurationState -Value 2
```
*Why:* "authorising" the DHCP server in AD stops rogue DHCP servers from handing out addresses. Clients will receive `.100-.200` plus the DNS server address.

## Step 6. Check DHCP and DNS
```powershell
Get-DhcpServerv4Scope
Get-DhcpServerv4Lease -ScopeId 192.168.50.0
Get-DnsServerZone
```

## Check you are done
- [ ] `Get-ADDomain` shows `homelab.internal`
- [ ] `dcdiag /q` shows no errors
- [ ] DHCP scope is Active and authorised
- [ ] Snapshot `DC01 - AD DNS DHCP working` taken
