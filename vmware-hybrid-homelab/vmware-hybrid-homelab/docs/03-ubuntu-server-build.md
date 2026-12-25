# 03. Ubuntu Server build

**Goal:** build UBU01, a Linux server on the same lab network that uses DC01 for DNS.
**Time:** about 1 hour.

## Step 1. Create the VM
1. **File > New Virtual Machine > Custom**, guest OS **Ubuntu 64-bit**.
2. Name `UBU01`. 1 vCPU, 2 GB RAM, 25 GB disk (split files).
3. Network adapter: **Custom: VMnet2** (temporarily use **NAT** for the install updates, see Step 4).
4. Install **Ubuntu Server 24.04 LTS**, tick **Install OpenSSH server** when asked.
5. Create a normal user (not `root`). Snapshot: `UBU01 - fresh install`.

## Step 2. Set a static IP with netplan
Find the interface name:
```bash
ip a
```
(It is often `ens33` or `ens160`.) Edit the netplan file:
```bash
ls /etc/netplan/
sudo nano /etc/netplan/50-cloud-init.yaml
```
Use this (adjust the interface name):
```yaml
network:
  version: 2
  ethernets:
    ens33:
      dhcp4: false
      addresses: [192.168.50.20/24]
      nameservers:
        addresses: [192.168.50.10]
        search: [homelab.internal]
```
Apply it:
```bash
sudo chmod 600 /etc/netplan/50-cloud-init.yaml
sudo netplan apply
```
*Why:* a server should keep the same address. Pointing DNS at DC01 lets Linux find names in our domain.

## Step 3. Test the connection
```bash
ip a
ping -c 3 192.168.50.10
nslookup dc01.homelab.internal 192.168.50.10
```
From Windows (PowerShell on the host or DC01): `ssh youruser@192.168.50.20`.

## Step 4. Updates (needs internet)
1. Power off UBU01, set the adapter to **NAT** in VM settings, power on.
2. Switch netplan to `dhcp4: true` temporarily, or just keep the NAT address.
3. Run:
```bash
sudo apt update && sudo apt upgrade -y
```
4. Power off, set the adapter back to **VMnet2**, and restore the static config.

Snapshot: `UBU01 - updated and networked`.

## Useful beginner commands
| Task | Command |
|------|---------|
| Show IPs | `ip a` |
| Show listening ports | `ss -tulpn` |
| Check service | `systemctl status ssh` |
| Read logs | `journalctl -u ssh --since "1 hour ago"` |
| Disk space | `df -h` |

## Check you are done
- [ ] `ping 192.168.50.10` works
- [ ] `nslookup dc01.homelab.internal` returns `192.168.50.10`
- [ ] You can SSH in from Windows
- [ ] Snapshot taken
