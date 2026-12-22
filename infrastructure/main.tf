
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "bakery" {
  name     = "rg-bakery-dev-ne"
  location = "North Europe"

  tags = {
    project     = "bakery"
    environment = "development"
    managed_by  = "terraform"
  }
}
