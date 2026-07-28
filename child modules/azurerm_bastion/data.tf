data "azurerm_subnet" "bast_sub" {

    for_each = var.bast_host
  name                 = each.value.sub_name
  virtual_network_name = each.value.virtual_network
  resource_group_name  = each.value.resource
}

data "azurerm_public_ip" "bast_pip" {
    for_each = var.bast_host
  name                = each.value.pip_name
  resource_group_name = each.value.resource
  
}
