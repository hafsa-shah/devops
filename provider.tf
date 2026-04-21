terraform {
    backend "azurerm" {
      resource_group_name = "cloudrg12"
      container_name = "blobbeauty1"
      key = "hafsa.tfstate"
        storage_account_name = "storage23v2"

    }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.69.0"
    }
  }
}

provider "azurerm" {
  features {

  }
}