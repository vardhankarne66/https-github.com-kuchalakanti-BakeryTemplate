
resource "azurerm_kubernetes_cluster" "bakery" {
  name                = "aks-bakery-${var.environment}"
  location            = azurerm_resource_group.bakery.location
  resource_group_name = azurerm_resource_group.bakery.name
  dns_prefix          = "bakery-${var.environment}"

  kubernetes_version = var.kubernetes_version

  default_node_pool {
    name           = "system"
    node_count     = var.node_count
    vm_size        = var.node_vm_size
    vnet_subnet_id = azurerm_subnet.aks.id
  }

  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.bakery.id]
  }

  role_based_access_control_enabled = true

  oms_agent {
    log_analytics_workspace_id = azurerm_log_analytics_workspace.bakery.id
  }

  tags = var.tags
}

resource "azurerm_role_assignment" "aks_network" {
  scope                = azurerm_virtual_network.bakery.id
  role_definition_name = "Network Contributor"
  principal_id         = azurerm_user_assigned_identity.bakery.principal_id
}
