terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.4.0"
    }
  }
}

provider "azurerm" {
  features {}
  client_id = "f300f5aa41cfa2d8f15b"
  client_secret = "kdc8Q~RZd~oGAmYvERML5WVpdco"
  tenant_id = "38dbefc3-d57f-4955-b62c-"
  subscription_id = "387407e5-94af4d37af61c732"
}

//https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/resource_group

resource "azurerm_resource_group" "appgrp" {
  name     = "app-grp"
  location = "North Europe"
}

// https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/storage_account

resource "azurerm_storage_account" "appstore400009078" {
  name                     = "appstore400009078"
  resource_group_name      = "app-grp"
  location                 = "North Europe"
  account_tier             = "Standard"
  account_replication_type = "LRS"  
}
