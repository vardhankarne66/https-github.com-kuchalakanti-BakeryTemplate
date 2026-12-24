<<<<<<< HEAD
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }

    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.35"
    }
  }
}

=======
>>>>>>> c3e45e20b060a5f2b1adcf0945fae9d1f28a69bc
provider "azurerm" {
  features {}
}
<<<<<<< HEAD

resource "azurerm_resource_group" "bakery" {
  name     = var.resource_group_name
  location = var.location

  tags = var.tags
}

=======
>>>>>>> c3e45e20b060a5f2b1adcf0945fae9d1f28a69bc