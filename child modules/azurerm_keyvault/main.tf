resource "azurerm_key_vault" "k_vault" {
    for_each = var.vault
    name = each.value.name
    resource_group_name = each.value.resource_group_name
    location = each.value.location
    tenant_id =  data.azurerm_client_config.current.tenant_id
    sku_name = "standard"
    soft_delete_retention_days = 90
    purge_protection_enabled = true
    rbac_authorization_enabled = true
  
}
data "azurerm_client_config" "current" {}
