terraform {
  backend "azurerm" {
    storage_account_name = "sttfstateprd1"
    container_name       = "shared"
    key                  = "terraform.tfstate"
    use_azuread_auth     = true
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16.0"
    }
  }

  required_version = ">= 1.17.0"
}
