data "azurerm_network_interface" "nic_inter" {
    for_each = var.virtual_M
  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
}