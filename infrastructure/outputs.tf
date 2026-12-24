
output "resource_group_name" {
  value = azurerm_resource_group.bakery.name
}

output "resource_group_location" {
  value = azurerm_resource_group.bakery.location
}

output "virtual_network_name" {
  value = azurerm_virtual_network.bakery.name
}

output "container_registry_login_server" {
  value = azurerm_container_registry.bakery.login_server
}

output "key_vault_name" {
  value = azurerm_key_vault.bakery.name
}

output "aks_cluster_name" {
  value = azurerm_kubernetes_cluster.bakery.name
}

output "log_analytics_workspace_name" {
  value = azurerm_log_analytics_workspace.bakery.name
}
