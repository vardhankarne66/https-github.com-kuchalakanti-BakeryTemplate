
resource "azurerm_recovery_services_vault" "bakery" {
  name                = "rsv-bakery-${var.environment}"
  location            = azurerm_resource_group.bakery.location
  resource_group_name = azurerm_resource_group.bakery.name

  sku = "Standard"

  soft_delete_enabled = true

  storage_mode_type = "LocallyRedundant"

  tags = var.tags
}
