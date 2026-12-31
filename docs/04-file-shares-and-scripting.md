# 4. File shares, mapped drives and PowerShell

## Shares on MEMBER01

| Share | Group with Modify | Drive |
|---|---|---|
| `\\MEMBER01\Staff` | Lab-Staff | S: |
| `\\MEMBER01\Helpdesk` | Lab-Helpdesk | H: |

Share permission: Authenticated Users (Change). NTFS inheritance is disabled and access is given by group.

![Staff permissions](../screenshots/17-staff-permissions.png)
![Helpdesk permissions](../screenshots/18-helpdesk-permissions.png)

## Mapped drives by Group Policy
H: uses item-level targeting, so only Lab-Helpdesk members get it.

![Drive maps](../screenshots/19-drive-maps.png)
![Standard user drives](../screenshots/20-tuser1-drives.png)
![Helpdesk user drives](../screenshots/21-tuser2-drives.png)
![Shared files](../screenshots/22-shared-files.png)

## Bulk users with PowerShell
See [the script](../Scripts/New-LabUsers.ps1). It created five users, and a second run skipped all of them.

![Users created](../screenshots/23-bulk-users-created.png)
![Users in the OU](../screenshots/24-users-in-ou.png)
![Safe to run again](../screenshots/25-script-rerun-safe.png)
![New user gets the right drives](../screenshots/26-new-user-drives.png)
