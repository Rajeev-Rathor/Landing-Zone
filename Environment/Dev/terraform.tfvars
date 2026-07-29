rg_group = {
    rg1 = {  
    name = "rg-apple"
    location = "centralindia"
}
rg2 = {
    name = "rg-mango"
     location = "centralindia"
}
}

v_nets = {

    vn1 = {
        name = "v-mango"
        location = "centralindia"
        address_space = ["10.0.0.0/16"]
        resource_group_name = "rg-mango"
    }
    vn2 = {
        name = "v-apple"
        location = "centralindia"
        address_space = ["10.1.0.0/16"]
        resource_group_name = "rg-mango"
} 

vn3 = {
        name = "v-banana"
        location = "centralindia"
        address_space = ["10.2.0.0/16"]
        resource_group_name = "rg-apple"
} 
}
sub_net = {
    sbnt1 = {
        name = "frontend_subnet"
        virtual_network_name = "v-mango"
        resource_group_name = "rg-mango"
        address_prefixes = ["10.0.0.0/26"]
    }

    # sbnt2 = {
    #     name = "Azureapplicationgateway"
    #     virtual_network_name = "v-mango"
    #     resource_group_name = "rg-mango"
    #     address_prefixes = ["10.0.0.64/26"]
    # }
    sbnt3 = {
        name = "AzureBastionSubnet"
        virtual_network_name = "v-mango"
        resource_group_name = "rg-mango"
        address_prefixes = ["10.0.0.128/26"]
    }
sbnt4 = {
        name = "backend_subnet"
        virtual_network_name = "v-mango"
        resource_group_name = "rg-mango"
        address_prefixes = ["10.0.0.192/26"]
    }

    sbnt5 = {
        name = "sub_banana"
        virtual_network_name = "v-banana"
        resource_group_name = "rg-apple"
        address_prefixes = ["10.2.0.0/16"]
    }

}
public_ip = {
    
    pip1 = {
        name = "frontend_ip"
        location = "Norway East"
        resource_group_name = "rg-mango"
        allocation_method = "Static"
    }
#     
#     pip2 = {
#         name = "backend_ip"
#         location = "Norway East"
#         resource_group_name = "rg-mango"
#         allocation_method = "Static"
#     }

pip3 = {
        name = "pip-bastion-ip1"
        location = "centralindia"
        resource_group_name = "rg-mango"
        allocation_method = "Static"
    }

    # pip4 = {
    #     name = "pip-bastion-ip2"
    #     location = "centralindia"
    #     resource_group_name = "rg-mango"
    #     allocation_method = "Static"
    # }

}

card_nic  = {
    nic_1 = {
        nic_name = "f-nic"
        location = "centralindia"
        rg_name = "rg-mango"
        subnet_name = "frontend_subnet"
        virtual_network = "v-mango"
        # pip_name = "frontend_ip"

    }
    nic_2 = {
        nic_name = "b-nic"
        location = "centralindia"
        rg_name = "rg-mango"
        subnet_name = "backend_subnet"
        virtual_network = "v-mango"
        # pip_name = "backend_ip"

    }
}

net_peering  = {

    peers1 = {
        name = "N1-N2"
        source_vnet = "v-apple"
        remote_vnet = "v-mango"
        resource_name = "rg-mango"
       

    }
    peers2 = {
        name = "N2-N1"
        source_vnet = "v-mango"
        remote_vnet = "v-apple"
        resource_name = "rg-mango"
      

    }
    
}

bation_host  = {
    bastion_h1 = {
        name = "bastion_host1"
        resource = "rg-mango"
        location = "centralindia"
        pip_name = "pip-bastion-ip1"
        virtual_network = "v-mango"
        sub_name = "AzureBastionSubnet"
        sku = "Standard"

    }

    #  bastion_h2 = {
    #     name = "bastion_host2"
    #     resource = "rg-mango"
    #     location = "centralindia"
    #     pip_name = "pip-bastion-ip2"
    #     virtual_network = "v-mango"
    #     sub_name = "Azurebastionsubnet"
    #     sku = "Standard"
        
    # }
}

v_vms =   {
    vm1 = {
        vm_name = "frontend-vm"
        location = "centralindia"
        rg_name = "rg-mango"
        vm_size = "Standard_D2_v4"
        user = "devopsuser"
        password = "Rajeev@8540"
        nic_name = "f-nic"

     image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts"
    image_version   = "latest"
     github_token = "ghp_123456789012345678901234567890123456"
   
    }

    vm2 = {
        vm_name = "backend-vm"
        location = "centralindia"
        rg_name = "rg-mango"
        vm_size = "Standard_D2_v4"
        user = "devopsuser"
        password = "Rajeev@8540"
        nic_name = "b-nic"
       

    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts"
    image_version   = "latest"
     github_token = "ghp_123456789012345678901234567890123456"
   
    }

}
key_vault = {
    key_v1 = {
        name    = "dev-vault"
        location = "centralindia"
        resource_group_name = "rg-mango"
    }

    key_v2 = {
        name    = "dev-vault2"
        location = "centralindia"
        resource_group_name = "rg-mango"
    }

}

