module "resource_group" {
    source = "../../child modules/azurerm_resource_group"
    rgs = var.rg_group

  
}

module "Vnet" {
    depends_on = [ module.resource_group ]
    source = "../../child modules/azurerm_virtual_network"
    v_networks = var.v_nets
  
}

module "sbnt1" {
    depends_on = [ module.Vnet ]
    source = "../../child modules/azurerm_subnet"
    s_net = var.sub_net
  
}

module "azure_public_ip" {
    depends_on = [ module.resource_group ]
    source = "../../child modules/azurerm_public_ip"
    
  pip_ip = var.public_ip
}

module "n-card" {
    depends_on = [ module.azure_public_ip,module.sbnt1 ]
    source = "../../child modules/azurerm_nic_card"
    nic_card = var.card_nic
  
}

module "vnet_peering" {
    depends_on = [ module.Vnet,module.resource_group ]
    source = "../../child modules/azurerm_virtual_network_peering"
pears = var.net_peering   
}

module "bast_host" {
    depends_on = [ module.azure_public_ip,module.sbnt1 ]
    source = "../../child modules/azurerm_bastion"
  bast_host = var.bation_host
}

module "v_machines" {
    depends_on = [ module.n-card ]
    source = "../../child modules/azurerm_virtual_machine"
    virtual_M = var.v_vms
  
}

module "azurerm_nsg" {
  source     = "../../child modules/azurerm_nsg"
  N_sg       = var.v_vms   # <-- Parent tfvars ka data child module ko pass ho gaya!

  depends_on =   [ module.n-card ]

}

module "kv_vault" {
    source = "../../child modules/azurerm_keyvault"
depends_on = [ module.resource_group ]
vault = var.key_vault
  
}