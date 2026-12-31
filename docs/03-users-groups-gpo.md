# 3. Users, groups and Group Policy

## Structure
An OU called **Lab** with **Users**, **Groups**, **Servers** and **Workstations** inside it.

![OU structure](../screenshots/07-ou-structure.png)
![Test users](../screenshots/08-users.png)
![Group members](../screenshots/09-group-members.png)

## Password and lockout rules (Default Domain Policy)

| Setting | Value |
|---|---|
| Minimum length | 10, with complexity |
| Maximum / minimum age | 90 days / 1 day |
| History | 24 passwords |
| Lockout | 5 wrong attempts, 15 minutes |

![Password policy](../screenshots/11-password-policy.png)
![Lockout policy](../screenshots/12-lockout-policy.png)
![Weak password refused](../screenshots/13-weak-password-refused.png)

## Desktop restrictions
GPO **Lab - Desktop Restrictions**, linked to `Lab > Users`: blocks Control Panel and Settings, and removes Run.

![GPO linked](../screenshots/14-gpo-linked.png)
![Restriction settings](../screenshots/15-restriction-settings.png)
![Restriction working](../screenshots/16-restriction-working.png)
