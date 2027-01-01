# 11. Microsoft Intune

**Goal:** manage a Windows 11 PC from the cloud: enrol it, check it, configure it and install an app.

## Enrolment
Set **MDM user scope** to **All**, built a Windows 11 Enterprise evaluation VM (virtual TPM, NAT network) and signed in with a work account during setup.

![Automatic enrolment](../screenshots/86-auto-enrollment.png)
![VM settings](../screenshots/87-win11-vm-settings.png)
![Work account sign-in at setup](../screenshots/88-win11-setup.png)
![Signed in as the test user](../screenshots/89-win11-signed-in.png)

## Confirm the join
![Work account on the PC](../screenshots/90-work-account.png)
![Device in Intune](../screenshots/91-intune-device.png)
![Device in Entra ID](../screenshots/92-entra-device.png)

## Compliance: break, detect, fix
Policy **WIN - Basic Security** requires a firewall and antivirus. I turned the firewall off, saw the device marked **Not compliant**, then fixed it.

![Compliance policy](../screenshots/93-compliance-policy.png)
![Sync requested from Intune](../screenshots/93b-sync-requested.png)
![Not compliant](../screenshots/94-not-compliant.png)
![Compliant again](../screenshots/95-compliant-again.png)

## Configuration: Edge home page
A Settings catalog policy sets the Edge home page and shows the Home button.

![Choosing the enforced setting](../screenshots/95b-settings-picker.png)
![Policy settings](../screenshots/96-edge-policy.png)

### Two problems I fixed
**1. Home button set to Disabled.** Caught on the review page and changed to Enabled.

![Wrong value on the review page](../screenshots/96a-setting-disabled.png)

**2. Policy never reached the PC.** `edge://policy` was empty because the group was under **Excluded groups** instead of **Included groups**.

![No policies on the PC](../screenshots/96c-no-policies.png)
![Group excluded](../screenshots/96d-group-excluded.png)
![Group included](../screenshots/96b-group-included.png)
![Policy applied](../screenshots/97-edge-policy-applied.png)

## App deployment
Deployed **Company Portal** as a **Required** Microsoft Store app.

![App details](../screenshots/98-app-details.png)
![Required assignment](../screenshots/98b-app-required.png)
![Installed and signed in](../screenshots/99-company-portal.png)

## Handy commands
```powershell
dsregcmd /status
Get-NetFirewallProfile | Select Name, Enabled
Get-ItemProperty HKLM:\SOFTWARE\Policies\Microsoft\Edge
```
