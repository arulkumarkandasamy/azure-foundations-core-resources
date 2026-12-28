# Session 1, Azure: read where we are, then put one free resource on the map.
# The subscription comes from the variable ARM_SUBSCRIPTION_ID, so its id is in no file.

provider "azurerm" {
  # A new subscription must allow a service before its first use. We allow only what we need.
  resource_provider_registrations = "none"
  resource_providers_to_register  = ["Microsoft.Network"]

  features {}
}

# --- Read: where am I? ---

data "azurerm_subscription" "current" {}

data "azurerm_location" "here" {
  location = var.region
}

# --- Create: an empty network. It costs nothing. ---

# In Azure every resource lives in a resource group. AWS and Google Cloud have no such rule.
resource "azurerm_resource_group" "map" {
  name     = "rg-learn-map"
  location = var.region
  tags     = var.tags
}

# A virtual network belongs to one region.
resource "azurerm_virtual_network" "map" {
  name                = "vnet-learn-map"
  resource_group_name = azurerm_resource_group.map.name
  location            = azurerm_resource_group.map.location
  address_space       = ["10.10.0.0/16"]
  tags                = var.tags
}
