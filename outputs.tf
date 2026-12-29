output "container_registry_id" {
  description = "Resource ID of the shared container registry"
  value       = azurerm_container_registry.shared.id
}

output "container_registry_login_server" {
  description = "Login server of the shared container registry"
  value       = azurerm_container_registry.shared.login_server
}
