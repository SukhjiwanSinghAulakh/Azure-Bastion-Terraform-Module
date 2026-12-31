variable "bastions" {
  description = "Azure Bastion Host configurations"

  type = map(object({

    name                = string
    resource_group_name = string
    location            = string

    virtual_network_name = string
    subnet_name          = string

    public_ip_name = string

    sku         = optional(string, "Standard")
    scale_units = optional(number, 2)

    copy_paste_enabled     = optional(bool, true)
    file_copy_enabled      = optional(bool, false)
    ip_connect_enabled     = optional(bool, false)
    shareable_link_enabled = optional(bool, false)
    tunneling_enabled      = optional(bool, false)

    tags = optional(map(string), {})
  }))
}