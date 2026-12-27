module "azurerm_resource_group" {
  source = "../../module/01_azurerm_resource_group"
  rgs    = var.resource_group
}

module "azurerm_virtual_network" {
  source     = "../../module/02_azurerm_virtural_network"
  vnet       = var.virtual_network
  depends_on = [module.azurerm_resource_group]
}

module "azurerm_subnet" {
  source     = "../../module/03_azurerm_subnet"
  subnets    = var.subnet
  depends_on = [module.azurerm_virtual_network]
}

module "azurerm_public_ip" {
  source     = "../../module/04_azurerm_public_ip"
  pip        = var.pip
  depends_on = [module.azurerm_subnet]
}

module "azurerm_network_interface" {
  source     = "../../module/05_azurerm_network_interface"
  nics       = var.nic
  depends_on = [module.azurerm_public_ip, module.azurerm_subnet]
}

module "azurerm_virtual_machin" {
  source     = "../../module/06_azurerm_virtual_machin"
  vms        = var.virtual_machin
  depends_on = [module.azurerm_network_interface]
}