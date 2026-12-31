# 9. Microsoft 365

**Goal:** add a cloud side to the lab with a Microsoft 365 Business Premium trial.

## Tenant
Created a tenant and set the trial to **cancel on expiration**.

![Microsoft 365 admin center](../screenshots/65-m365-admin-center.png)
![Trial set to cancel](../screenshots/66-recurring-billing-off.png)

## Users and licences
Added three test users (Meera, Liam and Sara) and assigned a licence to each.

![Licensed users](../screenshots/67-m365-users.png)

## Security group and shared mailbox
- Security group **Cloud-Helpdesk**: Meera and Liam.
- Shared mailbox **IT Helpdesk** (`helpdesk@`): Meera and Liam.

![Group members](../screenshots/68-security-group-members.png)
![Shared mailbox members](../screenshots/69-shared-mailbox-members.png)

## Test
Meera emailed the helpdesk address, then replied from the shared mailbox. The reply arrived from **IT Helpdesk**.

![Replying from the shared mailbox](../screenshots/70-shared-mailbox-inbox.png)
![Reply received](../screenshots/71-reply-from-helpdesk.png)

## Helpdesk tasks
Reset a user's password, then blocked her sign-in and confirmed that it was refused.

![Password reset](../screenshots/72-password-reset.png)
![Blocked sign-in](../screenshots/73-sign-in-blocked.png)
