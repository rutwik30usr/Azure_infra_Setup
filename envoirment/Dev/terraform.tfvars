resource_group = {
  rg1 = {
    name       = "dev-rg"
    location   = "centralindia"
    managed_by = "vm_data_module"
  }

}

virtual_network = {
  vnet01 = {
    name                = "dev-vnet"
    location            = "centralindia"
    resource_group_name = "dev-rg"
    address_space       = ["10.11.0.0/16"]
  }
}

subnet = {
  snet01 = {
    name                 = "dev-frontend-snet"
    virtual_network_name = "dev-vnet"
    resource_group_name  = "dev-rg"
    address_prefixes     = ["10.11.0.0/24"]
  }
  
}

pip = {
  pip01 = {
    name                = "dev-pip"
    resource_group_name = "dev-rg"
    location            = "centralindia"
    allocation_method   = "Static"
  }

}

nic = {
  nic01 = {
    nic_name             = "dev-nic"
    location             = "centralindia"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    subnet_name          = "dev-frontend-snet"
    pip_name             = "dev-pip"
    ip_name              = "dev-ip"
  }
 
}

virtual_machin = {
  vm01 = {
    name                            = "dev-vm01"
    resource_group_name             = "dev-rg"
    location                        = "centralindia"
    size                            = "Standard_D4_v5"
    admin_username                  = "adminuser"
    admin_password                  = "devops@123"
    disable_password_authentication = "false"
    nic_name                        = "dev-nic"
    # caching                         = "ReadWrite"
    # storage_account_type            = "Standard_LRS"
    # publisher                       = "Canonical"
    # offer                           = "0001-com-ubuntu-server-jammy"
    # sku                             = "22_04-lts"
    # version                         = "latest"

  }

}