# 5. Backup and recovery

## Deleted user
Enabled the **AD Recycle Bin**, deleted a user and restored the account from **Deleted Objects**.

![Enable Recycle Bin](../screenshots/27-recycle-bin-enabled.png)
![Deleted user](../screenshots/28-deleted-user.png)
![Restored user](../screenshots/29-user-restored.png)

## Deleted file
Added a second virtual disk, installed **Windows Server Backup**, backed up System State and `C:\Scripts`, deleted `users.csv` and recovered it.

![Backup completed](../screenshots/30-backup-completed.png)
![File deleted](../screenshots/31-file-deleted.png)
![File restored](../screenshots/32-file-restored.png)

**Limit:** both virtual disks are on the same physical drive, so this is practice, not real protection.
