
resource "azurerm_container_registry" "bakery" {
  name                = "acrbakerydevne2026"
  resource_group_name = azurerm_resource_group.bakery.name
  location            = azurerm_resource_group.bakery.location

  sku           = var.acr_sku
  admin_enabled = false

  public_network_access_enabled = true

  tags = var.tags
}
