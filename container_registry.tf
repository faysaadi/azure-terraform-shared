resource "azurerm_container_registry" "shared" {
  #checkov:skip=CKV_AZURE_139:Turning off public access needs the Premium tier. Pulling images still needs a login
  #checkov:skip=CKV_AZURE_163:Scanning images needs Microsoft Defender
  #checkov:skip=CKV_AZURE_164:Needs the Premium tier
  #checkov:skip=CKV_AZURE_165:Needs the Premium tier
  #checkov:skip=CKV_AZURE_166:Needs the Premium tier
  #checkov:skip=CKV_AZURE_167:Needs the Premium tier
  #checkov:skip=CKV_AZURE_233:Needs the Premium tier
  #checkov:skip=CKV_AZURE_237:Needs the Premium tier

  name                = "acr${var.name_suffix}"
  resource_group_name = data.azurerm_resource_group.shared.name
  location            = data.azurerm_resource_group.shared.location
  sku                 = "Basic"
  admin_enabled       = false

  tags = merge(module.metadata.tags, { what_is_this = "Shared Container Registry" })
}
