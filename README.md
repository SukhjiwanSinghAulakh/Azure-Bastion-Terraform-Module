# 🚀 Azure Bastion Host – Terraform Module

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-IaC-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Microsoft-Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Service-Azure%20Bastion-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Infrastructure-Reusable%20Module-success?style=for-the-badge" />
</p>

<p align="center">
  <b>Secure VM connectivity using Azure Bastion and Terraform Infrastructure as Code.</b>
</p>

## 📌 Repository

🔗 **GitHub:** [Azure-Bastion-Terraform-Module](https://github.com/SukhjiwanSinghAulakh/Azure-Bastion-Terraform-Module.git)

## 🏗️ Architecture Overview

This Terraform module deploys Azure Bastion in a dedicated Hub Virtual Network using an existing Standard Static Public IP.

### ✨ Features

- 🔐 Secure VM connectivity through Azure Bastion.
- 🌐 Dedicated Hub Virtual Network.
- 📡 Dedicated `AzureBastionSubnet`.
- ☁️ Existing Azure Standard Public IP integration.
- ♻️ Reusable Terraform module.
- ⚙️ Configurable Bastion Standard SKU.
- 🏷️ Custom resource tagging.
- 🛡️ No need to expose VM management ports directly to the internet.

## 🗂️ Folder Structure

```text
Azure-Bastion-Terraform-Module/
│
├── module/
│   └── Bastion/
│       ├── main.tf
│       ├── data.tf
│       ├── variable.tf
│       └── output.tf
│
└── environments/
    └── dev/
        ├── main.tf
        ├── variable.tf
        └── terraform.tfvars
```

## 📋 Prerequisites

- ✅ Azure Subscription
- ✅ Terraform CLI
- ✅ Azure CLI
- ✅ Existing Azure Resource Group
- ✅ Existing Hub Virtual Network
- ✅ Dedicated `AzureBastionSubnet`
- ✅ Existing Standard Static Public IP

## 🌐 1. Hub Virtual Network Configuration

```hcl
virtual_networks = {
  hub = {
    name                = "hub"
    resource_group_name = "dev-rg-india"
    location            = "East US"
    address_space       = ["10.3.0.0/16"]

    tags = {
      Project     = "nxtops-hub-Terraform"
      environment = "dev"
    }
  }
}
```

## 📡 2. Bastion Subnet Configuration

Azure requires the subnet name to be exactly `AzureBastionSubnet` with a minimum `/26` address prefix.

```hcl
subnets = {
  hub-bastion = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "dev-rg-india"
    virtual_network_name = "dev-vnet-hub"
    address_prefixes     = ["10.3.0.0/26"]
  }
}
```

### 🔧 Conditional Subnet Naming

```hcl
name = each.value.name == "AzureBastionSubnet" ? "AzureBastionSubnet" : "${var.environment}-subnet-${each.value.name}"
```

This preserves the exact Azure-required subnet name while maintaining the existing naming convention for other subnets.

## 🌍 3. Existing Public IP Configuration

The module uses an existing Standard Static Public IP.

```hcl
public_ips = {
  app1 = {
    name                = "dev-pip-app1"
    resource_group_name = "dev-rg-india"
    location            = "East US"
    allocation_method   = "Static"
    sku                 = "Standard"
    ip_version          = "IPv4"
  }
}
```

## 🔐 4. Bastion Configuration

Add the following configuration to `terraform.tfvars`:

```hcl
bastions = {
  app1 = {
    name                = "dev-bastion-app1"
    resource_group_name = "dev-rg-india"
    location            = "East US"

    virtual_network_name = "dev-vnet-hub"
    subnet_name          = "AzureBastionSubnet"

    # Existing Public IP
    public_ip_name = "dev-pip-app1"

    sku         = "Standard"
    scale_units = 2

    copy_paste_enabled     = true
    file_copy_enabled      = false
    ip_connect_enabled     = false
    shareable_link_enabled = false
    tunneling_enabled      = false

    tags = {
      Project     = "nxtops-hub-Terraform"
      environment = "dev"
      ManagedBy   = "Terraform"
    }
  }
}
```

## 🔗 5. Environment Module Call

In `environments/dev/main.tf`:

```hcl
module "bastion" {
  source = "../../module/Bastion"

  bastions = var.bastions

  depends_on = [
    module.subnets
  ]
}
```

## 🚀 6. Terraform Deployment

### 🔑 Azure Authentication

```bash
az login
```

### 🎯 Select Azure Subscription

```bash
az account set --subscription "<SUBSCRIPTION_ID>"
```

### ⚙️ Initialize Terraform

```bash
terraform init
```

### 🔍 Validate Configuration

```bash
terraform validate
```

### 🧹 Format Terraform Files

```bash
terraform fmt -recursive
```

### 📋 Review Deployment Plan

```bash
terraform plan
```

### 🚀 Deploy Infrastructure

```bash
terraform apply
```

## 🔎 7. Verify Bastion Deployment

```bash
az network bastion show \
  --name dev-bastion-app1 \
  --resource-group dev-rg-india \
  --output table
```

## 🖥️ 8. Connect to Azure Virtual Machines

1. Open Azure Portal.
2. Navigate to **Virtual Machines**.
3. Select the target Virtual Machine.
4. Click **Connect → Bastion**.
5. Enter VM credentials.
6. Connect securely through Azure Bastion.

## 🛡️ Important Notes

- 🔹 Subnet name must be exactly `AzureBastionSubnet`.
- 🔹 Minimum subnet size must be `/26`.
- 🔹 Standard Bastion requires a Standard SKU Static Public IP.
- 🔹 Public IP and Bastion must be in the same Azure region.
- 🔹 Existing Public IP must not be associated with another resource.
- 🔹 Hub-to-Spoke VNet peering is configured separately.
- 🔹 VM management ports do not need direct public internet exposure.

## 🧰 Technologies Used

| Technology | Purpose |
|---|---|
| ☁️ Microsoft Azure | Cloud Infrastructure |
| 🏗️ Terraform | Infrastructure as Code |
| 🔐 Azure Bastion | Secure VM Connectivity |
| 🌐 Azure VNet | Network Isolation |
| 📡 Azure Subnet | Bastion Network |
| 🌍 Azure Public IP | Bastion Connectivity |

---

## 👨‍💻 Author

**Sukhjiwan Singh**

🔗 [GitHub Profile](https://github.com/SukhjiwanSinghAulakh)

🔗 [Project Repository](https://github.com/SukhjiwanSinghAulakh/Azure-Bastion-Terraform-Module.git)

⭐ If you find this project useful, please consider giving it a star!
