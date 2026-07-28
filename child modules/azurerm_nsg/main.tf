resource "azurerm_network_security_group" "Ns_group" {
  for_each            = var.N_sg
  name                = each.value.vm_name   # <-- "name" ko "vm_name" (ya jo tfvars me name key hai) se replace karein
  location            = each.value.location
  resource_group_name = each.value.rg_name   # <-- "resource_group_name" ko "rg_name" se replace karein

  # Security rules exact same rahenge...
  security_rule {
    name                       = "Allow-HTTP"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "Allow-SSH"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "Allow-HTTPS"
    priority                   = 120
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}


#MISSING BLOCK: NSG & NIC Association
resource "azurerm_network_interface_security_group_association" "nsg_assoc" {
  for_each                  = var.N_sg
  network_interface_id      = data.azurerm_network_interface.nic_data[each.key].id
  network_security_group_id = azurerm_network_security_group.Ns_group[each.key].id
}



# resource "azurerm_network_security_group" "nsg_rg" {
#   for_each            = var.v_vms
#   name                = "nsg-${each.value.vm_name}"
#   location            = each.value.location
#   resource_group_name = each.value.rg_name

#   # Rules here...

  
#   # Security rules exact same rahenge...
#   security_rule {
#     name                       = "Allow-HTTP"
#     priority                   = 100
#     direction                  = "Inbound"
#     access                     = "Allow"
#     protocol                   = "Tcp"
#     source_port_range          = "*"
#     destination_port_range     = "80"
#     source_address_prefix      = "*"
#     destination_address_prefix = "*"
#   }

#   security_rule {
#     name                       = "Allow-SSH"
#     priority                   = 110
#     direction                  = "Inbound"
#     access                     = "Allow"
#     protocol                   = "Tcp"
#     source_port_range          = "*"
#     destination_port_range     = "22"
#     source_address_prefix      = "*"
#     destination_address_prefix = "*"
#   }

#   security_rule {
#     name                       = "Allow-HTTPS"
#     priority                   = 120
#     direction                  = "Inbound"
#     access                     = "Allow"
#     protocol                   = "Tcp"
#     source_port_range          = "*"
#     destination_port_range     = "443"
#     source_address_prefix      = "*"
#     destination_address_prefix = "*"
#   }
# }

