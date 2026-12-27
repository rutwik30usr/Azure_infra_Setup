resource_group = {
  rg1 = {
    name       = "qa-rg"
    location   = "centralindia"
    managed_by = "vm_data_module"
  }


}

virtual_network = {
  vnet01 = {
    name                = "qa-vnet"
    location            = "centralindia"
    resource_group_name = "qa-rg"
    address_space       = ["10.12.0.0/16"]
  }
}

subnet = {
  snet01 = {
    name                 = "qa-frontend-snet"
    virtual_network_name = "qa-vnet"
    resource_group_name  = "qa-rg"
    address_prefixes     = ["10.12.0.0/24"]
  }

}

pip = {
  pip01 = {
    name                = "qa-pip"
    resource_group_name = "qa-rg"
    location            = "centralindia"
    allocation_method   = "Static"
  }

}

nic = {
  nic01 = {
    nic_name             = "qa-nic"
    location             = "centralindia"
    resource_group_name  = "qa-rg"
    virtual_network_name = "qa-vnet"
    subnet_name          = "qa-frontend-snet"
    pip_name             = "qa-pip"
    ip_name              = "qa-ip"
  }

}

virtual_machin = {
  vm01 = {
    name                            = "qa-vm01"
    resource_group_name             = "qa-rg"
    location                        = "centralindia"
    size                            = "Standard_D4_v5"
    admin_username                  = "adminuser"
    admin_password                  = "devops@123"
    disable_password_authentication = "false"
    nic_name                        = "qa-nic"
    # caching                         = "ReadWrite"
    # storage_account_type            = "Standard_LRS"
    # publisher                       = "Canonical"
    # offer                           = "0001-com-ubuntu-server-jammy"
    # sku                             = "22_04-lts"
    # version                         = "latest"

  }


}