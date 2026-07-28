terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "4.80.0"
    }
  }
  backend "azurerm" {
    resource_group_name = "RT-S"
    storage_account_name = "rajeevdev"
    container_name = "rtcontainer"
    key = "resources.tfstate"
    
  }
  
  }
  provider "azurerm" {
    features {}
    
  }
