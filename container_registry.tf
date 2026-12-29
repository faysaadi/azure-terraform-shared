resource "azurerm_container_registry" "shared" {
  name                = "acr${var.name_suffix}"
  resource_group_name = data.azurerm_resource_group.shared.name
  location            = data.azurerm_resource_group.shared.location
  sku                 = "Basic"
  admin_enabled       = false

  tags = merge(module.metadata.tags, { what_is_this = "Shared Container Registry" })
}
