resource_group = {
  rg1 = {
    name       = "RG-Dev"
    location   = "centralindia"
    managed_by = "vm_data_module"
  }

  rg2 = {
    name       = "RG-QA"
    location   = "eastus"
    managed_by = "data_module_vm"
  }
}



virtual_network = {
  vnet01 = {
    name                = "vnet01"
    location            = "centralindia"
    resource_group_name = "aks01"
    address_space       = ["10.11.0.0/16"]
  }
  vent02 = {
    name                = "vnet02"
    location            = "eastus"
    resource_group_name = "aks02"
    address_space       = ["10.12.0.0/16"]
  }
}

subnet = {
  snet01 = {
    name                 = "frontend_snet"
    virtual_network_name = "vnet01"
    resource_group_name  = "aks01"
    address_prefixes     = ["10.11.0.0/24"]
  }
  snet02 = {
    name                 = "backend_snet"
    virtual_network_name = "vnet02"
    resource_group_name  = "aks02"
    address_prefixes     = ["10.12.0.0/24"]
  }
}

pip = {
  pip01 = {
    name                = "pip01"
    resource_group_name = "aks01"
    location            = "centralindia"
    allocation_method   = "Static"
  }
  pip02 = {
    name                = "pip02"
    resource_group_name = "aks02"
    location            = "eastus"
    allocation_method   = "Static"
  }
}

nic = {
  nic01 = {
    nic_name             = "vm-01"
    location             = "centralindia"
    resource_group_name  = "aks01"
    virtual_network_name = "vnet01"
    subnet_name          = "frontend_snet"
    pip_name             = "pip01"
    ip_name              = "vikas01"
  }
  nic02 = {
    nic_name             = "vm-02"
    location             = "eastus"
    resource_group_name  = "aks02"
    virtual_network_name = "vnet02"
    subnet_name          = "backend_snet"
    pip_name             = "pip02"
    ip_name              = "vikas02"
  }
}

virtual_machin = {
  vm01 = {
    name                            = "strimflix-vm01"
    resource_group_name             = "aks01"
    location                        = "centralindia"
    size                            = "Standard_D4_v5"
    admin_username                  = "adminuser"
    admin_password                  = "devops@123"
    disable_password_authentication = "false"
    nic_name                        = "vm-01"
    # caching                         = "ReadWrite"
    # storage_account_type            = "Standard_LRS"
    # publisher                       = "Canonical"
    # offer                           = "0001-com-ubuntu-server-jammy"
    # sku                             = "22_04-lts"
    # version                         = "latest"

  }

  vm02 = {
    name                            = "chatui-vm02"
    resource_group_name             = "aks02"
    location                        = "eastus"
    size                            = "Standard_D4_v5"
    admin_username                  = "adminuser"
    admin_password                  = "devops@123"
    disable_password_authentication = "false"
    nic_name                        = "vm-02"
    # caching                         = "ReadWrite"
    # storage_account_type            = "Standard_LRS"
    # publisher                       = "Canonical"
    # offer                           = "0001-com-ubuntu-server-jammy"
    # sku                             = "22_04-lts"
    # version                         = "latest"
  }
}