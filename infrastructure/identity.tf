
resource "azurerm_user_assigned_identity" "bakery" {
  name                = "id-bakery-${var.environment}"
  resource_group_name = azurerm_resource_group.bakery.name
  location            = azurerm_resource_group.bakery.location

  tags = var.tags
}
