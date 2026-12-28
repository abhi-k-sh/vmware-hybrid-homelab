$password = Read-Host "Temporary password" -AsSecureString
$ou = "OU=Users,OU=Lab,DC=homelab,DC=internal"

Import-Csv C:\Scripts\users.csv | ForEach-Object {
    $u = $_.Username
    if (Get-ADUser -Filter "SamAccountName -eq '$u'") {
        Write-Host "Skipped, already exists: $u"
    }
    else {
        New-ADUser -Name "$($_.FirstName) $($_.LastName)" -GivenName $_.FirstName -Surname $_.LastName -SamAccountName $u -UserPrincipalName "$u@homelab.internal" -Path $ou -AccountPassword $password -ChangePasswordAtLogon $true -Enabled $true -ErrorAction Stop
        foreach ($g in $_.Groups -split ';') { Add-ADGroupMember -Identity $g -Members $u }
        Write-Host "Created: $u"
    }
}