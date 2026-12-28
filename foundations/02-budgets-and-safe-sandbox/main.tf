# Session 2, Azure: a home for the sandbox, and a budget that warns before the bill does.
# The subscription comes from the variable ARM_SUBSCRIPTION_ID.

provider "azurerm" {
  resource_provider_registrations = "none"
  resource_providers_to_register  = ["Microsoft.Consumption"]

  features {}
}

data "azurerm_subscription" "current" {}

# The tags of a group are not passed on to the resources in it.
resource "azurerm_resource_group" "sandbox" {
  name     = "rg-learning-sandbox"
  location = var.region
  tags     = var.tags
}

resource "azurerm_consumption_budget_subscription" "sandbox" {
  name            = "budget-learning-sandbox"
  subscription_id = data.azurerm_subscription.current.id
  amount          = var.monthly_budget
  time_grain      = "Monthly"

  # Azure wants the first day of a month that is not in the past.
  time_period {
    start_date = formatdate("YYYY-MM-01'T'00:00:00Z", plantimestamp())
  }

  # Money already spent: a first warning, then the limit.
  notification {
    operator       = "GreaterThanOrEqualTo"
    threshold      = 50
    threshold_type = "Actual"
    contact_emails = [var.alert_email]
  }

  notification {
    operator       = "GreaterThanOrEqualTo"
    threshold      = 100
    threshold_type = "Actual"
    contact_emails = [var.alert_email]
  }

  # Money that will be spent if the month goes on like this. This is the useful one: it comes early.
  notification {
    operator       = "GreaterThanOrEqualTo"
    threshold      = 100
    threshold_type = "Forecasted"
    contact_emails = [var.alert_email]
  }

  lifecycle {
    # Without this, next month's plan would want to replace the budget.
    ignore_changes = [time_period]
  }
}
