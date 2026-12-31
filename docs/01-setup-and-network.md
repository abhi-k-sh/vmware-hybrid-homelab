# 1. Setup and network

**Goal:** an isolated network where mistakes are safe.

## Steps
1. In VMware: **Edit > Virtual Network Editor > Change Settings**.
2. Add **VMnet2** as **Host-only**, subnet `192.168.50.0/24`.
3. Turn **off** VMware's DHCP, so DC01 can provide it.
4. Take a snapshot before each major change.

![VMnet2 host-only network](../screenshots/01-vmnet2-network.png)
