provider "azurerm" {
  features {}
}

terraform {
  backend "azurerm" {

  }
}

# Reference an existing Resource Group and App Service Plan
data "azurerm_resource_group" "existing" {
  name = var.resource_group_name
}

data "azurerm_app_service_plan" "existing" {
  name                = var.app_service_plan_name
  resource_group_name = data.azurerm_resource_group.existing.name
}

resource "azurerm_linux_web_app" "webapp" {
  name                = var.web_app_name
  location            = data.azurerm_resource_group.existing.location
  resource_group_name = data.azurerm_resource_group.existing.name
  service_plan_id     = data.azurerm_app_service_plan.existing.id
  https_only          = true

  site_config {
    minimum_tls_version = "1.2"
  }
}
