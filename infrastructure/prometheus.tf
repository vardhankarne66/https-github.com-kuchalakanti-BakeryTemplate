
resource "azurerm_monitor_workspace" "bakery" {
  name                = "amw-bakery-${var.environment}"
  resource_group_name = azurerm_resource_group.bakery.name
  location            = azurerm_resource_group.bakery.location

  tags = var.tags
}
