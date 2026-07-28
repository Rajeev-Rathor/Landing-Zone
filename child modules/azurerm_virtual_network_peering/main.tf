resource "azurerm_virtual_network_peering" "peer" {
    for_each = var.pears
    name = each.value.name
    virtual_network_name = each.value.source_vnet
    remote_virtual_network_id = data.azurerm_virtual_network.v_network[each.key].id
    resource_group_name = each.value.resource_name
  
}

data "azurerm_virtual_network" "v_network" {
  for_each = var.pears
  name                = each.value.remote_vnet
  resource_group_name = each.value.resource_name
}