output "where_am_i" {
  description = "The place in Azure in which this configuration works."
  value = {
    account = data.azurerm_subscription.current.display_name
    region  = data.azurerm_location.here.display_name
    zones   = data.azurerm_location.here.zone_mappings[*].logical_zone
    network = azurerm_virtual_network.map.name
    scope   = "one region"
  }
}
