resource "azurerm_linux_virtual_machine" "v_machines" {
    for_each = var.virtual_M

    name   = each.value.vm_name
    location = each.value.location
    resource_group_name = each.value.rg_name
   
      size = each.value.vm_size
      admin_username = each.value.user
      admin_password = each.value.password
      

      network_interface_ids = [
  data.azurerm_network_interface.nic_inter[each.key].id
]
 disable_password_authentication = false

    

    source_image_reference {
    publisher = each.value.image_publisher
    offer     = each.value.image_offer
    sku       = each.value.image_sku
    version   = each.value.image_version
  }

  os_disk {
  caching              = "ReadWrite"
  storage_account_type = "Standard_LRS"
}
  
}