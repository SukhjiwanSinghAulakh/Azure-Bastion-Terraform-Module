resource "azurerm_bastion_host" "bastion" {
  for_each = var.bastions

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location

  sku         = each.value.sku
  scale_units = each.value.scale_units

  copy_paste_enabled     = each.value.copy_paste_enabled
  file_copy_enabled      = each.value.file_copy_enabled
  ip_connect_enabled     = each.value.ip_connect_enabled
  shareable_link_enabled = each.value.shareable_link_enabled
  tunneling_enabled      = each.value.tunneling_enabled

  ip_configuration {
    name = "bastion-ip-configuration"

    subnet_id = data.azurerm_subnet.bastion[each.key].id

    # Reuse existing Public IP
    public_ip_address_id = data.azurerm_public_ip.bastion[each.key].id
  }

  tags = each.value.tags
}