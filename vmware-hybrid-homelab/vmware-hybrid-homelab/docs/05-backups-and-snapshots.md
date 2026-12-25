# 05. Backups and snapshots

**Goal:** be able to undo mistakes and recover the domain controller.

## Snapshots (quick undo)
- **Take:** right-click the VM > **Snapshot > Take Snapshot**.
- **Name them clearly:** `DC01 - before GPO test`, `UBU01 - before SSH changes`.
- **Restore:** **Snapshot > Snapshot Manager > Go To**.
- Keep only a few per VM; they grow large and slow the VM down.
- Never restore an old snapshot of a domain controller after you have added other domain machines, without understanding the effects (lab only; in production it needs special care).

## Real backup of the domain controller (Windows Server Backup)
```powershell
Install-WindowsFeature Windows-Server-Backup
wbadmin start systemstatebackup -backupTarget:E: -quiet
```
(`E:` is a second virtual disk you add to DC01 for backups.) System State contains the AD database.

## Offline copy of the lab
Shut down all VMs, then copy the VM folders to an external drive or another folder. Do not upload VM files to GitHub.

## Test a restore
A backup you have never restored is only a hope. Once a month:
1. Revert a snapshot or restore from backup.
2. Confirm users and DNS still work (`Get-ADUser -Filter *`, `nslookup`).
3. Record the result in `docs/lessons-learned.md`.
