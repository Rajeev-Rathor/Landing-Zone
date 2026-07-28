data "azurerm_subnet" "frontend_subnet" {

    for_each = var.nic_card
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network
  resource_group_name  = each.value.rg_name
}

# data "azurerm_public_ip" "frontend_pip" {
#     for_each = var.nic_card
#   name                = each.value.pip_name
#   resource_group_name = each.value.rg_name
  
# }

# 1. NSG DATA BLOCK
# data "azurerm_network_security_group" "nsg_data" {
#   for_each            = var.v_vms
#   name                = "nsg-${each.value.vm_name}"
#   resource_group_name = each.value.rg_name
# }

