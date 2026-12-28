output "budget" {
  description = "Name of the budget, to find it in Cost Management."
  value       = azurerm_consumption_budget_subscription.sandbox.name
}
