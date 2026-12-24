
resource "azurerm_log_analytics_workspace" "bakery" {
  name                = "law-bakery-${var.environment}"
  location            = azurerm_resource_group.bakery.location
  resource_group_name = azurerm_resource_group.bakery.name

  sku               = "PerGB2018"
  retention_in_days = 30

  tags = var.tags
}
