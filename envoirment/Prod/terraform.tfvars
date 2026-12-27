resource_group = {
  rg1 = {
    name       = "prod-rg"
    location   = "centralindia"
    managed_by = "vm_data_module"
  }


}



virtual_network = {
  vnet01 = {
    name                = "prod-vnet"
    location            = "centralindia"
    resource_group_name = "prod-rg"
    address_space       = ["10.13.0.0/16"]
  }

}

subnet = {
  snet01 = {
    name                 = "prod-frontend-snet"
    virtual_network_name = "prod-vnet"
    resource_group_name  = "prod-rg"
    address_prefixes     = ["10.13.0.0/24"]
  }

}

pip = {
  pip01 = {
    name                = "prod-pip"
    resource_group_name = "prod-rg"
    location            = "centralindia"
    allocation_method   = "Static"
  }

}

nic = {
  nic01 = {
    nic_name             = "prod-nic"
    location             = "centralindia"
    resource_group_name  = "prod-rg"
    virtual_network_name = "prod-vnet"
    subnet_name          = "prod-frontend-snet"
    pip_name             = "prod-pip"
    ip_name              = "prod-ip"
  }

}

virtual_machin = {
  vm01 = {
    name                            = "prod-vm01"
    resource_group_name             = "prod-rg"
    location                        = "centralindia"
    size                            = "Standard_D4_v5"
    admin_username                  = "adminuser"
    admin_password                  = "devops@123"
    disable_password_authentication = "false"
    nic_name                        = "prod-nic"
    # caching                         = "ReadWrite"
    # storage_account_type            = "Standard_LRS"
    # publisher                       = "Canonical"
    # offer                           = "0001-com-ubuntu-server-jammy"
    # sku                             = "22_04-lts"
    # version                         = "latest"

  }


}