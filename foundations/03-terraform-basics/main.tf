# Session 3, Azure: provider, resource, module. The subscription comes from the variable ARM_SUBSCRIPTION_ID.

provider "azurerm" {
  resource_provider_registrations = "none"
  resource_providers_to_register  = ["Microsoft.Storage"]
  storage_use_azuread             = true # sign in to storage as yourself, not with a key

  features {}
}

# Storage names are unique in the whole world. Six random characters make a clash unlikely.
resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

resource "azurerm_resource_group" "demo" {
  name     = "rg-learn-terraform"
  location = var.region
  tags     = var.tags
}

module "bucket" {
  source = "./modules/private_bucket"

  name                = "learntf${random_string.suffix.result}"
  resource_group_name = azurerm_resource_group.demo.name
  location            = azurerm_resource_group.demo.location
  tags                = var.tags
}
