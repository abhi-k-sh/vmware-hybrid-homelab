# Bulk user creation

`New-LabUsers.ps1` reads `users.csv`, creates each user in `OU=Users,OU=Lab` and adds them to their groups.

- Run it on the domain controller, with both files in `C:\Scripts`.
- It asks for a temporary password, so no password is stored in the script.
- Users must change the password at first sign-in.
- Users that already exist are skipped, so it is safe to run again.

```powershell
cd C:\Scripts
.\New-LabUsers.ps1
```

All names are made up.
