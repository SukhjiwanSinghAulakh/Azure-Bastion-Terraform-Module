output "bastion_ids" {
  description = "Azure Bastion Host IDs"

  value = {
    for key, bastion in azurerm_bastion_host.bastion :
    key => bastion.id
  }
}

output "bastion_names" {
  description = "Azure Bastion Host names"

  value = {
    for key, bastion in azurerm_bastion_host.bastion :
    key => bastion.name
  }
}

output "bastion_dns_names" {
  description = "Azure Bastion Host DNS names"

  value = {
    for key, bastion in azurerm_bastion_host.bastion :
    key => bastion.dns_name
  }
}

output "bastion_public_ip_ids" {
  description = "Existing Public IP IDs used by Bastion"

  value = {
    for key, pip in data.azurerm_public_ip.bastion :
    key => pip.id
  }
}