# CCGC 5502 Terraform Automation Assignment

## Student Information

**Name:** Aniket Sharma  
**Humber ID:** n01667327  
**GitHub Repository:** assignment1-n01667327  
**Course:** CCGC 5502 Automation  
**Cloud Provider:** Microsoft Azure  
**Region:** Canada Central  

---

## Project Overview

This project provisions Azure infrastructure using Terraform. The infrastructure is built from scratch using a modular Terraform architecture.

The root module calls multiple child modules for:

- Resource Group
- Networking
- Common Services
- Linux Virtual Machines
- Windows Virtual Machine
- Data Disks
- Load Balancer
- PostgreSQL Database

The assignment demonstrates Terraform automation, Azure infrastructure provisioning, remote backend configuration, parameterization, locals, outputs, scalable VM deployment, and modular code design.

---

## Project Structure

```text
assignment1-n01667327
├── providers.tf
├── backend.tf
├── main.tf
├── outputs.tf
├── README.md
└── modules
    ├── rgroup-n01667327
    ├── network-n01667327
    ├── common-n01667327
    ├── vmlinux-n01667327
    ├── vmwindows-n01667327
    ├── datadisk-n01667327
    ├── loadbalancer-n01667327
    └── database-n01667327

Terraform Root Module Files
providers.tf

This file defines the Terraform providers used in the project.

Providers used:

azurerm
null
backend.tf

This file configures the Azure remote backend for Terraform state.
terraform {
  backend "azurerm" {
    resource_group_name  = "tfstaten01667327RG"
    storage_account_name = "tfstaten01667327sa"
    container_name       = "tfstatefiles"
    key                  = "assignment1-n01667327.tfstate"
  }
}

The remote backend stores Terraform state in Azure Storage instead of keeping it locally.

main.tf

The root main.tf file defines variables, locals, and calls all child modules.

outputs.tf

The root outputs.tf file displays important resource information after deployment.

Tags Used

The following tags are applied to the Azure resources:
Assignment     = "CCGC 5502 Automation Assignment"
Name           = "aniket.sharma"
ExpirationDate = "2024-12-31"
Environment    = "Learning"

Child Modules

1. Resource Group Module
Module name:

rgroup-n01667327
This module creates the Azure resource group:

7327-n01667327-RG
The resource group name is returned to the root module as an output.

2. Network Module
Module name:

network-n01667327
This module creates:

Virtual Network

Subnet

Network Security Group

NSG association with subnet

Created resources include:

7327-n01667327-VNET
7327-n01667327-SUBNET
7327-n01667327-NSG
The NSG allows inbound traffic on the following ports:

22   - SSH for Linux
3389 - RDP for Windows
5985 - WinRM
80   - HTTP
3. Common Services Module
Module name:

common-n01667327
This module creates:

Log Analytics Workspace

Recovery Services Vault

Storage Account

The storage account is used for VM boot diagnostics and is separate from the Terraform backend storage account.

4. Linux VM Module
Module name:

vmlinux-n01667327
This module creates 3 Linux virtual machines.

Linux VM names:

7327-linux1
7327-linux2
7327-linux3
The Linux VM module uses for_each to make the code scalable.

Example:

resource "azurerm_linux_virtual_machine" "linux_vm" {
  for_each = var.linux_vm_names
}
Linux VM features:

Availability set

Public IP addresses

Network interfaces

Boot diagnostics

Network Watcher extension

Azure Monitor extension

Null provisioner for hostname display

The provisioner connects through SSH and displays the hostnames of the Linux VMs.

5. Windows VM Module
Module name:

vmwindows-n01667327
This module creates 1 Windows Server VM.

Windows VM name:

7327-win1
The Windows VM module uses count for scalability.

Example:

resource "azurerm_windows_virtual_machine" "windows_vm" {
  count = length(var.windows_vm_names)
}
Windows VM features:

Windows Server 2016

Availability set

Public IP address

Network interface

Boot diagnostics

Antimalware extension

6. Data Disk Module
Module name:

datadisk-n01667327
This module creates and attaches 4 managed data disks.

Each disk size:

10 GB
One data disk is attached to each VM.

Resources used:

azurerm_managed_disk

azurerm_virtual_machine_data_disk_attachment

7. Load Balancer Module
Module name:

loadbalancer-n01667327
This module creates a public-facing load balancer.

Load balancer name:

7327-n01667327-LB
The load balancer places all 3 Linux VM network interfaces in the backend pool.

Load balancer components:

Public IP

Frontend IP configuration

Backend address pool

Health probe

Load balancing rule

NIC backend pool associations

8. Database Module
Module name:

database-n01667327
This module creates:

Azure PostgreSQL Flexible Server

PostgreSQL database

Database name:

assignmentdb
PostgreSQL Flexible Server was used because PostgreSQL Single Server is retired in current Azure environments.

Terraform Commands Used
Initialize Terraform:

terraform init
Validate Terraform configuration:

terraform validate
Review Terraform plan:

terraform plan
Apply Terraform configuration:

terraform apply --auto-approve
Show Terraform state list with line numbers:

terraform state list | nl
Show Terraform outputs:

terraform output
Destroy infrastructure after marking:

terraform destroy --auto-approve
Outputs
The project outputs the following information:

Resource group name

Virtual network name

Subnet name

Log Analytics Workspace name

Recovery Services Vault name

Storage Account name

Linux VM hostnames

Linux VM FQDNs

Linux VM private IP addresses

Linux VM public IP addresses

Windows VM hostname

Windows VM FQDN

Windows VM private IP address

Windows VM public IP address

Load balancer name

Database server name

Database name

Azure Portal Verification
The deployed infrastructure can be verified in Azure Portal under:

7327-n01667327-RG
Resources visible in the resource group:

3 Linux VMs

1 Windows VM

Virtual Network

Subnet

Network Security Group

Storage Account

Recovery Services Vault

Log Analytics Workspace

Load Balancer

PostgreSQL Database

Managed Disks

Public IP addresses

Network Interfaces

Availability Sets

Presentation Flow
1. Project Overview
This project automates Azure infrastructure using Terraform.
The root module calls child modules for resource group, networking, common services, Linux VMs, Windows VM, data disks, load balancer, and database.

2. Backend
The project uses Azure remote backend to store Terraform state in Azure Storage.

3. Variables and Locals
Variables are used for parameterization.
Locals are used for common tags.

4. Root Module
The root module calls all child modules instead of creating all resources directly.

5. Network Module
The network module creates the VNET, subnet, NSG, and NSG rules.

6. Linux Module
The Linux VM module uses for_each to create 3 Linux VMs dynamically.

7. Windows Module
The Windows VM module uses count to create the Windows VM.

8. Data Disk Module
The data disk module creates 4 x 10GB disks and attaches them to the VMs.

9. Load Balancer Module

The load balancer module creates a public-facing load balancer and adds all Linux VMs to the backend pool.

10. Database Module

The database module provisions PostgreSQL Flexible Server and a database.

11. Terraform Commands

The following commands are shown during validation:

terraform init
terraform validate
terraform apply --auto-approve
terraform state list | nl
terraform output
12. Azure Portal

The Azure Portal is used to show the deployed resource group and all created resources.

Implementation Notes

During deployment, Azure had subscription and regional capacity restrictions for some originally requested SKUs in Canada Central.

To complete the deployment successfully, available Azure SKUs were used while keeping the same architecture and Terraform resource structure.

Changes used for successful deployment:

VM size changed to Standard_D2s_v3
Public IP and Load Balancer SKU changed to Standard
PostgreSQL Flexible Server used instead of PostgreSQL Single Server
Final Submission

Submission includes:

GitHub repository link
Video recording showing Terraform commands
Azure Portal verification

Required video commands:

terraform init
terraform validate
terraform apply --auto-approve
terraform state list | nl
terraform output
Important Note

The infrastructure should be destroyed only after the assignment has been marked to avoid unnecessary Azure cost.

terraform destroy --auto-approve
