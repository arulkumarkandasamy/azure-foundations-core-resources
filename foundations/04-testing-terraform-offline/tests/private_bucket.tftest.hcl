# Offline: the provider is a stand-in. No sign-in, no cost, nothing is created.
mock_provider "azurerm" {
  # The stand-in invents ids. Azure ids have a fixed form that the provider checks, so we give one.
  mock_resource "azurerm_storage_account" {
    defaults = {
      id                    = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-test/providers/Microsoft.Storage/storageAccounts/learntest"
      primary_blob_endpoint = "https://learntest.blob.core.windows.net/"
    }
  }
}

variables {
  name                = "learntest"
  resource_group_name = "rg-test"
  location            = "westeurope"
}

run "private_by_default" {
  assert {
    condition     = azurerm_storage_account.this.allow_nested_items_to_be_public == false
    error_message = "Public containers must be impossible."
  }

  assert {
    condition     = azurerm_storage_account.this.shared_access_key_enabled == false
    error_message = "The account must not accept keys."
  }

  assert {
    condition     = azurerm_storage_container.this.container_access_type == "private"
    error_message = "The container must be private."
  }
}

run "keeps_old_versions" {
  assert {
    condition     = azurerm_storage_account.this.blob_properties[0].versioning_enabled
    error_message = "Versioning must be on unless somebody turns it off."
  }
}

run "versioning_can_be_turned_off" {
  variables {
    versioning = false
  }

  assert {
    condition     = azurerm_storage_account.this.blob_properties[0].versioning_enabled == false
    error_message = "versioning = false must turn it off."
  }
}

run "address_is_built_from_the_account" {
  assert {
    condition     = output.address == "https://learntest.blob.core.windows.net/files"
    error_message = "The address must be the account's address and the container's name."
  }
}

# This run passes only when Terraform refuses the name.
run "a_hyphen_in_the_name_is_refused" {
  command = plan

  variables {
    name = "learn-test"
  }

  expect_failures = [var.name]
}
