resource "azurerm_bastion_host" "bastion_host" {
    for_each = var.bast_host
    
    name = each.value.name
    resource_group_name = each.value.resource
    location = each.value.location
    sku = each.value.sku
    tunneling_enabled      = true
  shareable_link_enabled = true

 ip_configuration {

    name = "configuration"
    subnet_id = data.azurerm_subnet.bast_sub[each.key].id
    public_ip_address_id = data.azurerm_public_ip.bast_pip[each.key].id
 }
}

