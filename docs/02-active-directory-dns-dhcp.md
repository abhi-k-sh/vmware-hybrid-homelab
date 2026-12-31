# 2. Active Directory, DNS and DHCP

## Domain controller (DC01)
1. Install Windows Server 2025 (Desktop Experience) and set static IP `192.168.50.10`.
2. Add the **AD DS**, **DNS** and **DHCP** roles.
3. Promote to a domain controller for a new forest, `homelab.internal`.
4. Create a DHCP scope `192.168.50.100` to `192.168.50.200`.

![DC01 local server settings](../screenshots/02-dc01-server-manager.png)
![AD DS, DNS and DHCP roles](../screenshots/03-ad-ds-dns-dhcp-roles.png)
![DNS records](../screenshots/04-dns-records.png)
![DHCP scope](../screenshots/05-dhcp-scope.png)

## Member server (MEMBER01)
Set IP `192.168.50.30`, DNS `192.168.50.10`, then join `homelab.internal`.

![MEMBER01 joined to the domain](../screenshots/06-member01-joined.png)
