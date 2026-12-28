output "name" {
  description = "Name of the storage account."
  value       = azurerm_storage_account.this.name
}

output "address" {
  description = "Web address of the files. It answers only to those who may read them."
  value       = "${azurerm_storage_account.this.primary_blob_endpoint}${azurerm_storage_container.this.name}"
}
