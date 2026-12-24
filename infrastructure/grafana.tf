
resource "azurerm_dashboard_grafana" "bakery" {
  name                = "grafana-bakery-${var.environment}"
  resource_group_name = azurerm_resource_group.bakery.name
  location            = azurerm_resource_group.bakery.location

  grafana_major_version = 11

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}
