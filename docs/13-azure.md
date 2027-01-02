# 13. Azure basics

**Goal:** build a small network and server in Azure, control who can touch it, then remove it so it stops costing money.

Done on an Azure free account in the same directory as the Microsoft 365 lab, in the **Australia East** region.

## Account and budget
Created the free account and a monthly budget with alerts. A budget only warns; it does not stop spending.

![Free credit](../screenshots/118-azure-free-credit.png)
![Budget](../screenshots/119-azure-budget.png)

## Network
Resource group `rg-homelab`, virtual network `vnet-lab` (`10.10.0.0/16`), subnet `snet-servers` (`10.10.1.0/24`) and network security group `nsg-servers` on that subnet. Azure keeps 5 addresses in each subnet, so a /24 offers 251.

![Subnet](../screenshots/120-azure-vnet-subnet.png)
![NSG on the subnet](../screenshots/121-azure-nsg-subnet.png)

## Virtual machine
`vm-lab01`: Windows Server 2025, B2als v2 (2 vCPU, 4 GB), with auto-shutdown.

![Deployment complete](../screenshots/122a-azure-vm-deployed.png)
![VM running](../screenshots/122-azure-vm.png)

## Remote Desktop from one address only
One inbound rule allows TCP 3389 from my own IP. Everything else from the internet is denied by default.

![RDP rule](../screenshots/123-azure-nsg-rdp-rule.png)
![Connected to the VM](../screenshots/124-azure-vm-rdp.png)

## Role-based access control
Gave the `Cloud-Helpdesk` group **Reader** on the resource group. A test member could see the VM, but stopping it was refused. Azure RBAC (resources) is separate from Entra roles (users and directory).

![Reader role](../screenshots/125-azure-rbac-reader.png)
![Stop refused](../screenshots/126-azure-rbac-denied.png)

## Storage
A Standard LRS storage account with a private blob container and one test file.

![Blob container](../screenshots/127-azure-storage-blob.png)

## Clean up
Stopped (deallocated) the VM, reviewed the resources, then deleted the resource group. `NetworkWatcherRG` remains; Azure created it.

![Resources before deletion](../screenshots/128-azure-resources.png)
![Resource group removed](../screenshots/129-azure-cleanup.png)
