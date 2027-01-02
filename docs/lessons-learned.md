# Lessons learned

| What happened | Cause | Fix / what I learned |
|---|---|---|
| Restriction settings were not where expected | I was under Computer Configuration | These settings are under User Configuration |
| Almost changed permissions on the wrong folder | Selected `C:\Shares` instead of `Staff` | Check the object name before clicking OK |
| H: stayed listed but showed "no permission" | The mapping remained after group removal | Check group membership, not just the drive letter |
| Host drive filled up | Virtual machines and snapshots use a lot of space | Delete old snapshots with Snapshot Manager |
| "Permission denied" reading my netplan file | File was set to mode 600 and owned by root | Use `sudo cat` |
| No paste in the Linux console | The text console has no clipboard | Manage the server over SSH |
| `dcdiag` reports a DFS Replication database error | Not yet known | **Open.** Later log entries were informational. SYSVOL and NETLOGON are still shared; a single DC has no replication partner |
| An Intune policy never reached the PC | The group was excluded, not included | Check assignments first, then sync |
| A setting was about to be deployed as Disabled | I had not switched it on | Read the review page before creating |
| `Start-ADSyncSyncCycle` was not recognised | The ADSync module was not loaded in that window | Import the module by its full path |
| Entra ID showed an old job title | The correction was probably not saved before the sync | Apply, sync, then refresh |
| A new top-level OU would have synced | The domain root was still selected | Include only the OU that should sync |
| The Azure subscriptions list was empty | I had signed in to the portal before finishing the free sign-up | Finish sign-up, then check Subscriptions |
| A screenshot showed the subscription ID | It was in the browser address bar | Check the whole picture, not only the page |
| Two accounts showed the same name, Asha Nair | Display names can repeat | Check `SamAccountName` before changing an account |
| A new file in a team folder belonged to the user's own group | A folder's group is not inherited by default | Set setgid with `chmod 2770` |
| SSH showed `disabled` while running | It is started by `ssh.socket` | Check `Active` and `TriggeredBy`, not only `enabled` |
