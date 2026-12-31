# 7. Linux server (UBU01)

## Install
Ubuntu Server 26.04 LTS with OpenSSH, updated over a temporary NAT connection. Memory was set to 2 GB after the first wizard screen below.

![VM wizard](../screenshots/41-ubu01-vm-settings.png)
![Installer network screen](../screenshots/42-ubu01-network.png)
![Installer SSH screen before ticking OpenSSH](../screenshots/43-ubu01-ssh.png)
![First sign-in](../screenshots/44-ubu01-first-login.png)
![apt update](../screenshots/45-ubu01-updated.png)
![apt upgrade](../screenshots/46-ubu01-upgraded.png)
![SSH from Windows](../screenshots/47-ubu01-ssh-from-windows.png)

## Static IP and DNS
`/etc/netplan/99-lab.yaml`:
```yaml
network:
  version: 2
  ethernets:
    ens33:
      dhcp4: false
      addresses: [192.168.50.40/24]
      nameservers:
        addresses: [192.168.50.10]
        search: [homelab.internal]
```
The adapter was then moved to VMnet2 and a DNS A record added on DC01.

![netplan file](../screenshots/48-ubu01-netplan.png)
![Lab network](../screenshots/49-ubu01-lab-network.png)
![DNS record](../screenshots/50-dns-ubu01.png)
![Windows resolves ubu01](../screenshots/51-ping-ubu01.png)
![Linux resolves dc01](../screenshots/52-ubu01-ping-dc01.png)

## User, sudo and health check
```bash
sudo adduser helpdesk1
sudo usermod -aG sudo helpdesk1
uptime; free -h; df -h /; systemctl status ssh
```

![New user](../screenshots/53-ubu01-new-user.png)
![sudo rights](../screenshots/54-ubu01-sudo-rights.png)
![Health check](../screenshots/55-ubu01-health-check.png)
