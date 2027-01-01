# 10. Microsoft Entra ID

**Goal:** secure the cloud sign-in: password reset, MFA, admin roles and sign-in logs.

## Starting point
![Entra admin center overview](../screenshots/74-entra-overview.png)

## Self-service password reset
Enabled for the **Cloud-Helpdesk** group only, with one method required. A test user then reset her own password.

![SSPR enabled for one group](../screenshots/75-sspr-enabled.png)
![One method required](../screenshots/75b-sspr-methods.png)
![Authenticator setup prompt](../screenshots/76a-authenticator-setup.png)
![Registered sign-in methods](../screenshots/76-security-info.png)
![Password reset done](../screenshots/77-password-reset-done.png)

## MFA with Conditional Access
Replaced security defaults with my own policy, **CA01 - Require MFA for all users**. Ticking the replace option also added four Microsoft-managed policies.

![Turning off security defaults](../screenshots/78-security-defaults-off.png)
![Conditional Access policies](../screenshots/79-conditional-access-policy.png)
![MFA now required](../screenshots/80-mfa-required.png)

## Least privilege
Gave one user the **Helpdesk Administrator** role. She could reset another user's password but was refused access to Conditional Access.

![Role assignment](../screenshots/82-helpdesk-role.png)
![Allowed: password reset](../screenshots/83-helpdesk-reset.png)
![Refused: Conditional Access](../screenshots/84-access-refused.png)

## Sign-in logs
![Sign-in logs](../screenshots/81-sign-in-logs.png)
![Sign-in detail](../screenshots/85a-sign-in-detail.png)
![Policy result](../screenshots/85-policy-result.png)

| Code | Meaning |
|---|---|
| 0 | Success |
| 50126 | Wrong username or password |
| 50055 | Password expired, including a temporary one |
| 50140 | Paused at "Stay signed in?" |
