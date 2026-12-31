# VM inventory

| VM | OS | Role | CPU | RAM | Disk | IP |
|----|----|------|-----|-----|------|----|
| DC01 | Windows Server 2025 Standard Evaluation | Domain controller, DNS, DHCP | 4 | 6 GB | 65 GB + 40 GB backup | 192.168.50.10 |
| MEMBER01 | Windows Server 2025 Standard Evaluation | File server | 2 | 6 GB | 65 GB | 192.168.50.30 |
| UBU01 | Ubuntu Server 26.04 LTS | Linux server | 2 | 2 GB | 30 GB | 192.168.50.40 |

All on VMnet2 (host-only). Start DC01 first.
