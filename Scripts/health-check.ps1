# Morning health check for DC01
$report = "C:\Reports\health-check.txt"

"Health check on $env:COMPUTERNAME - $(Get-Date)" | Out-File $report

"--- Services ---" | Out-File $report -Append
Get-Service DNS, NTDS, DHCPServer, Netlogon |
    Select-Object Name, Status | Out-File $report -Append

"--- Disk C (GB) ---" | Out-File $report -Append
Get-Volume -DriveLetter C |
    Select-Object @{n='Free';e={[math]::Round($_.SizeRemaining/1GB,1)}},
                  @{n='Total';e={[math]::Round($_.Size/1GB,1)}} |
    Out-File $report -Append

"--- Locked out accounts ---" | Out-File $report -Append
Search-ADAccount -LockedOut |
    Select-Object Name, SamAccountName | Out-File $report -Append

notepad $report
