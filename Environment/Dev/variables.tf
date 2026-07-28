variable "rg_group" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "v_nets" {
  type = map(object({
    name     = string
    location = string
     resource_group_name = string
        address_space = list(string)
  }))
  
}
variable "sub_net" {
  type = map(object({
    name     = string
   virtual_network_name = string
        resource_group_name = string
        address_prefixes = list(string)
  }))
  
}

variable "public_ip" {
  type = map(object({
    name     = string
    location = string
    resource_group_name = string
    allocation_method   = string
  }))
  
}

variable "card_nic" {
  type = map(object({
    nic_name        = string
    location        = string
    rg_name         = string
    subnet_name     = string
    virtual_network = string
    pip_name        = optional(string)
  }))
}
  


variable "net_peering" {
  type = map(object({
    name     = string
    source_vnet = string
        remote_vnet = string
        resource_name = string
  }))
  
}

variable "bation_host" {
type = map(object({
    name = string
        resource = string
        location = string
        pip_name = string
        virtual_network = string
        sub_name = string
        sku         = string
  }))
  
}


variable "v_vms" {
  type = map(object({
    vm_name         = string
    location        = string
    rg_name         = string
    vm_size         = string
    user            = string
    password        = string
    nic_name        = string
    image_publisher = string
    image_offer     = string
    image_sku       = string
    image_version   = string
    github_token    = string
  }))
  # sensitive = true # Isse aapka hardcoded password console output me hide rahega
}

variable "key_vault" {
  
}