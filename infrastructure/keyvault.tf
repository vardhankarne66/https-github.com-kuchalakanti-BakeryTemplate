
resource "azurerm_key_vault" "bakery" {
  name                = "kv-bakery-dev-ne-2026"
  location            = azurerm_resource_group.bakery.location
  resource_group_name = azurerm_resource_group.bakery.name
  tenant_id           = data.azurerm_client_config.current.tenant_id

  sku_name                   = "standard"
  soft_delete_retention_days = 7
  purge_protection_enabled   = false

  rbac_authorization_enabled = true

  tags = var.tags
}

data "azurerm_client_config" "current" {}
