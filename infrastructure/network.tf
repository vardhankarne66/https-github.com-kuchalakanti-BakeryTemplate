
resource "azurerm_virtual_network" "bakery" {
  name                = "vnet-bakery-${var.environment}"
  address_space       = var.vnet_address_space
  location            = azurerm_resource_group.bakery.location
  resource_group_name = azurerm_resource_group.bakery.name

  tags = var.tags
}

resource "azurerm_subnet" "aks" {
  name                 = "snet-bakery-aks"
  resource_group_name  = azurerm_resource_group.bakery.name
  virtual_network_name = azurerm_virtual_network.bakery.name
  address_prefixes     = var.aks_subnet_address_prefix
}

resource "azurerm_network_security_group" "bakery" {
  name                = "nsg-bakery-${var.environment}"
  location            = azurerm_resource_group.bakery.location
  resource_group_name = azurerm_resource_group.bakery.name

  tags = var.tags
}

resource "azurerm_subnet_network_security_group_association" "aks" {
  subnet_id                 = azurerm_subnet.aks.id
  network_security_group_id = azurerm_network_security_group.bakery.id
}
