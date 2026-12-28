# A private place for files in Azure: a storage account with one container.

resource "azurerm_storage_account" "this" {
  name                     = var.name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS" # three copies in one data centre, the cheapest choice

  allow_nested_items_to_be_public = false # nobody can make a container public
  shared_access_key_enabled       = false # people and programs sign in, there is no password to leak
  min_tls_version                 = "TLS1_2"

  blob_properties {
    versioning_enabled = var.versioning
  }

  tags = var.tags
}

resource "azurerm_storage_container" "this" {
  name                  = "files"
  storage_account_id    = azurerm_storage_account.this.id
  container_access_type = "private"
}
