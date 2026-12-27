terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.80.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "payal_rg"
    storage_account_name = "storageaccountq1"
    container_name       = "nextops-remote-state-file"
    key                  = "dev-infra.tfstate"
  }

}

provider "azurerm" {
  features {}
}