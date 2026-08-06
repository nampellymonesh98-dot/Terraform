variable "resource_group_name" {
  description = "The name of the existing Azure Resource Group to use."
  type        = string
}

variable "app_service_plan_name" {
  description = "The name of the existing App Service Plan to use."
  type        = string
}

variable "web_app_name" {
  description = "The name of the Azure Linux Web App to create."
  type        = string
}
