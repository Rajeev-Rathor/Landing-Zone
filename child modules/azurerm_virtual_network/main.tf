resource "azurerm_virtual_network" "network" {
    for_each = var.v_networks

    name = each.value.name
    location = each.value.location
    address_space = each.value.address_space
    resource_group_name = each.value.resource_group_name
  
}