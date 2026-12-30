module "metadata" {
  source      = "git::https://github.com/tech4life-labs/azure-terraform-labels.git?ref=4dccfc9bfbc84d00efe9023facfc6edc9cf81046" # v0.0.9
  environment = var.environment
}

data "azurerm_resource_group" "shared" {
  name = "rg-shared-${var.name_suffix}"
}
