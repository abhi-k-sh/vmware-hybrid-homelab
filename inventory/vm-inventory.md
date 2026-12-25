# VM inventory

| VM | OS | Role | vCPU | RAM | Disk (thin) | IP | Network |
|----|----|------|------|-----|-------------|----|---------|
| DC01 | Windows Server 2025 (Desktop Experience) | Domain controller, DNS, DHCP | 2 | 4 GB | 60 GB | 192.168.50.10 (static) | VMnet2 |
| UBU01 | Ubuntu Server 24.04 LTS | Linux server | 1 | 2 GB | 25 GB | 192.168.50.20 (static) | VMnet2 |
| MEMBER01 | Windows Server 2025 (Desktop Experience) | Domain member server | 2 | 3 GB | 50 GB | 192.168.50.30 (static) | VMnet2 |

Total: 9 GB RAM and about 135 GB of disk (thin provisioned), leaving about 11 GB RAM for the host.
Run DC01 first and keep it running whenever the other VMs are on.
